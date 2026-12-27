# Minimum slow-coloring cost of 2-trees at nontriangular offsets

Bowen Zuo and Xiaojuan Luo. East China University of Science and Technology.

For n ≥ 2 and r = n − 2 nontriangular, every n-vertex 2-tree has sum-color cost at least r + 3 + 2τ(r). The book attains this bound. Here τ(r) is the greatest j ≥ 0 with j(j+1)/2 ≤ r. This answers the second part of Ireland's Question 7.2.

* Article [PDF](paper/main.pdf), SHA-256 3ba54e85aa8078cb207d2fe3bad84235102a9e1f9fc34724ef7bad7a2e63340a. [LaTeX](paper/main.tex), SHA-256 f432eac9ca38da377a360ffbb8dafe8d6516e9dcb8eae8d08c71cdf5a4c20aa8.
* Source commit S is `ee6f1170bda27021dac0345a5a90e114241019c4`. See [the lower bound](proof/formal/Slow39/Finish.lean) and [the book formula](proof/formal/Slow39/Join.lean).
* Verification commit V is `3f8c7c52ca48cb15729b1a347cc57c5dcfe72f95`. See [the build record](proof/evidence/run.json), [types and axioms](proof/evidence/records.json) and [the replay](proof/evidence/kernel.log). The source and evidence paths below are the intended repository references. Their availability is separate from the local checks.
* Slow39.ireland_second
  https://github.com/AlexZander-666/slow-coloring-2-trees/blob/ee6f1170bda27021dac0345a5a90e114241019c4/formal/Slow39/Finish.lean
* Slow39.star_baseline
  https://github.com/AlexZander-666/slow-coloring-2-trees/blob/ee6f1170bda27021dac0345a5a90e114241019c4/formal/Slow39/Join.lean
* Slow39.minimum and Slow39.task39
  https://github.com/AlexZander-666/slow-coloring-2-trees/blob/ee6f1170bda27021dac0345a5a90e114241019c4/formal/Slow39/Attain.lean
* Both proof obligations
  https://github.com/AlexZander-666/slow-coloring-2-trees/blob/3f8c7c52ca48cb15729b1a347cc57c5dcfe72f95/evidence/run.json

[Definition map](MAPPING.md) and [reproduction](proof/README.md). No claim is made about uniqueness, all k, or the minimum at triangular offsets.

由 Bowen Zuo 提供思路、决策和方法，AI 负责撰写代码等工作。
