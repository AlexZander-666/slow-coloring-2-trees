# Slow coloring of 2-trees

Bowen Zuo and Xiaojuan Luo, East China University of Science and Technology.

For every 2-tree on n vertices, put r = n − 2. If r is nontriangular, the minimum sum-color cost is r + 3 + 2τ(r), where τ(r) is the largest nonnegative j with j(j+1)/2 ≤ r. A book with r pages attains the minimum. This addresses the second part of [Ireland, Question 7.2](https://hexagonmath.org/2612.07336v1). We make no claim of uniqueness.

## Reproduction

In a fresh copy run

```sh
sha256sum -c --quiet SHA256SUMS
python3 -IB verify_finite.py
bash reproduce.sh
```

Python 3.10+ suffices for the first proof check. The last command also requires Bash, g++ with C++17 support and cmp. It independently regenerates the positive certificates, checks them against the recorded files, regenerates 37 Lean layers and compares two exact solvers on orders 2 through 12. The exact histograms are diagnostic only. Files in cases/ are data for the independent Python check. The Lean proofs use kernel-checked terms.

## Formal proof

Use Lean 4.33.1 and the nine dependency checkouts in formal/lake-manifest.json with their Lean build caches. Put them in formal/.lake/packages or set PKGROOT to the absolute path to that package directory. Use a fresh writable copy with Git and the toolchain on PATH.

```sh
cd formal
python3 -IB rebuild.py
```

This builds all local modules from source, then replays each module with leanchecker. See build-*/evidence/result.json, operations.jsonl and build-Audit39.log in that evidence directory. External packages use prebuilt objects at checked revisions. The trusted axioms are limited to propext, Classical.choice and Quot.sound. The verification does not rebuild third-party dependencies.

Rules defines Two, Legal, score and Book. Spec proves the max-min specification and its uniqueness. The closing results are Slow39.ireland_second and Slow39.star_baseline, with the explicit attaining graph in Slow39.minimum and the n-variable statement in Slow39.task39. Task39.lean checks their types. The positive certificates enter through Cert, Reach and Short. Finish eliminates the remaining cases without caller-supplied classification hypotheses.

由 Bowen Zuo 提供思路、决策和方法，AI 负责撰写代码等工作。
