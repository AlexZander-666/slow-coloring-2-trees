#!/usr/bin/env bash
# Primary computation and certificate regeneration. No network. No external data.
set -euo pipefail
cd "$(dirname "$0")"
ref="$PWD"
umask 077
export OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
if [ -f SHA256SUMS ]; then sha256sum -c --quiet SHA256SUMS; fi
work="$(mktemp -d "$ref/computation-XXXXXX")"
echo "Fresh directory: $work"
export TMPDIR="$work"
cp table.cpp mincheck.cpp second.cpp makecases.cpp control.py steps.py compare.py boundary.py generate.py emit.py verify_finite.py "$work"
cd "$work"
mkdir -p formal/Slow39
python3 --version
g++ -dumpfullversion
for p in table mincheck second makecases; do
  g++ -O3 -std=c++17 -Wall -Wextra -Werror "$p.cpp" -o "$p"
done
./table >table.log
./mincheck >mincheck.log 2>minima.log
./second >second.log
cmp table.log mincheck.log
python3 -IB control.py >control.log
python3 -IB compare.py >compare.log
python3 -IB steps.py >steps.log
python3 -B -s -E boundary.py --from-game >independent.log
for log in table mincheck minima second control compare steps independent; do
  cmp "$log.log" "$ref/$log.log"
done
python3 -IB generate.py >generate.log
cmp generate.log "$ref/generate.log"
python3 -IB emit.py
python3 -IB verify_finite.py >finite.log
cmp finite.log "$ref/finite.log"
cmp formal/layers.txt "$ref/formal/layers.txt"
for p in cases/*.json formal/Slow39/Layer*.lean; do cmp "$p" "$ref/$p"; done
cat compare.log steps.log independent.log finite.log
echo 'PASS. Primary table, second solver, game controls, all witnesses and all Lean certificate sources agree.'
