# Definitions and coverage

Ireland's Question 7.2, second part only. Source [v1](https://hexagonmath.org/pdf/2612.07336v1) and [author's TeX](https://github.com/dylanireland/slow-coloring-k-trees/blob/c88435031cfe20d1ff9ea1686033e8ff8d42e32e/paper.tex#L515) at the December 24, 2026 commit. The first part, other k and a classification of all minimizers are outside this statement.

| Article | Lean objects in the Slow39 namespace | Check |
|---|---|---|
| §1, construction | Rules, Two.base and Two.grow | Fixed SimpleGraph on any ambient type with decidable equality, finite vertex set. A fresh vertex is adjacent among old vertices precisely to the two ends of an old edge. Classical decidable equality suffices. |
| §1, offsets and equality | Rules, Arithmetic, Join, Attain | tri at every natural including zero, tau_interval in Spec, off_triangle, star_baseline, star_is_book and attained. The star is on Fin (r+2) with two specified universal vertices. The book equality also holds at excluded offsets. |
| §2, game | Rules, Game, Spec | Empty value zero. marks and replies enumerate all and only nonempty marks and nonempty independent subsets. Legal.lt ensures descent. GameValue.lister and .painter retain the order of moves. valueOK and GameValue.unique identify score for all induced positions, including the empty position. |
| §2, disjoint blocks and connected graphs | Game, Connected | pack, extra_mono and Linked.lower. Blocks are subsets in the original graph. There is no condition on the rest of the graph. |
| §3, certificates | Label, Masks, Cert, Perm, Reach, 37 Layer files, Short | Local.Cert.sound carries the same mark across response branches. Edge-extension permutations preserve both edges and nonedges. Local.universal starts at an edge. smallDone, tenCase, twelveCase and thirteen remove the finite inputs. |
| §§4–5 | Tips, Canopy, Prune, Arms, Branches, Arithmetic, Cases, Attach, Shapes, Finish | Two.frame, wideGain, Ends.marked, allPairs, untouchedArm and Attached.qScore close the two-group induction. Plain is only a necessary property of books. The last two inputs to lowerAll are discharged using smallDone and remnantDone. |
| Theorem 1 | Finish, Attain, Spec and Task39 | all_orders, ireland_second, minimum, task39 and anyValue. The exported lower bound has no certificate or classification hypothesis. Task39.lean tests five types by direct assignment. |

The full audit records the named declarations in Audit39.lean. The third-party cache is outside the local replay scope. There is no formal assertion about exact frequency counts from the two diagnostic solvers.
