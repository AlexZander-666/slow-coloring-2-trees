# Minimum slow-coloring cost of 2-trees at nontriangular offsets

Bowen Zuo and Xiaojuan Luo (corresponding author), East China University of Science and Technology.

For a 2-tree of order n, put r = n − 2 and let τ(r) be the largest nonnegative j such that j(j+1)/2 ≤ r. If r is nontriangular, the least possible sum-color cost is r + 3 + 2τ(r). The book attains this bound. This answers the second part of [Ireland, Question 7.2](https://hexagonmath.org/pdf/2612.07336v1). The book formula itself is due to Mahoney, Puleo and West, [Theorem 1.10, v2](https://arxiv.org/pdf/1507.06513v2).

Read paper/main.pdf or run pdflatex twice on main.tex in paper/. Verify the top-level checksum manifest before rebuilding. In proof/, follow README.md. The finite data support positive certificates checked in Lean. The supplemental histograms are separate computations. The project checks all local modules and reuses version-pinned external build caches.

The file proof/evidence/run.json identifies the source commit. The adjacent records.json contains each audited type and axiom list. The kernel replay and compilation transcripts, machine-readable timings, version data and SHA-256 digests are in that directory. The proof uses no external score table. INDEX.md identifies the frozen objects.

由 Bowen Zuo 提供思路、决策和方法，AI 负责撰写代码等工作。
