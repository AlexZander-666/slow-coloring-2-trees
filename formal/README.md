# 二树慢染色的 Lean 工程

核心入口为 `Task39.lean`，它只导入 `Slow39.Spec`，用原题的显式类型检查五个结论。定理 `Slow39.task39` 使用原变量 n，`Slow39.minimum` 使用 r，并把所有二树的分数与显式构造的星型二树比较。独立审查用 `Audit39.lean`，另导入定义、证书及编号的反控。由 Bowen Zuo 提供思路、决策和方法，AI 负责撰写代码等工作。

## 本地离线复建

本目录需要 Lean 4.33.1 和已经编译、与 `lake-manifest.json` 对应的 9 个 Git 依赖检出。将环境变量 `PKGROOT` 设为含有这些仓库的目录。若不设置，脚本取本目录下的 `.lake/packages`。工作目录中可以不存在任何本项目的构建对象。使用下列命令。

```sh
python3 -IB rebuild.py
```

程序新建唯一的 `build-*` 子目录，仅复制源码、构建锁和检查脚本。它核查外部 Git 的 HEAD 和已跟踪文件，按导入关系串行编译，命令为 `lean -j1 -DwarningAsError=true -o 模块.olean 模块.lean`。逐一调用 `leanchecker -v 模块全名`，拒绝复放名单含前缀歧义的项目。它不依赖本项目预编译文件，不写外部 Git 工作树，不执行下载。外部依赖来自预编译缓存，未对其全库冷建。保留源文件前后散列、版本、完整命令、每条输出和退出码。可见 `evidence/result.json` 时才完成核验。

`audit_source.py` 从源码中带名的声明及六条补充定义方程、构造子或字段生成 `Audit39.lean`。`read_audit.py` 要求每个实际名称、顺序、类型段和传递公理列表都能读取，并把完整输出与 `audit.sha256` 比对。只允许 `propext`、`Classical.choice` 和 `Quot.sound` 中的项。对换行、漏项、错序、截断、异常公理、类型和定义变异分别做对照。完整输出一致表示记录可复现，独立的语义审查另行进行。

## 题面与声明的对应

|题面或证明义务|正式声明及检查内容|
|---|---|
|任意图与未染诱导图|与点类型 V 同一个环境中的 `SimpleGraph V`、`Finset V`。状态只按集合差删点，固定原邻接。V 可任意大，相关点集有限。|
|二树的全量构造|Rules 的 `Two.base` 以相邻的两个点开始。`Two.grow` 要求新点不在旧集中，两个指定端点在旧集中并且相邻，对每个旧点给出邻接当且仅当等于某一端。|
|非空标记及非空独立应手|Rules 的 `marks`、`Free`、`Legal`、`replies`、`mem_marks`、`mem_replies`。未要求应手为极大集或单点。|
|Ireland 式 (1) 与严格终止|Rules 的 `score.eq_1` 和 `Legal.lt`，Game 的 `score_empty`。Spec 的 `GameValue` 分别写出先固定标记对一切应手、对每个标记存在应手。`valueOK` 与 `GameValue.unique` 证明该规格定义的值唯一。|
|三角阈值及非三角参数|Rules 的 `tri` 和 `tau`，Arithmetic 的 `tri_ge`、`le_tau`、`tri_tau`、`off_triangle`，Spec 的 `tau_interval`。\(t_j\ge j\) 说明搜索至 r 足够。参数含 0，未删去边界条件。|
|星型二树的实际值与存在|Join 的 `Fan.lower`、`Fan.upper`、`book_eq`、`star_baseline`。Attain 的 `star` 在 \(\mathrm{Fin}(r+2)\) 上取编号 0 和 1 为两核心，`star_is_book` 和 `attained` 对一切 r 有效。|
|分块与删后承诺|Game 的 `push`、`sub_score`、`pack`、`extra_mono`。直接用已证的块分值合并，等价于纸证用划分下界。没有假定任意余图仍是二树。|
|两端及连通余图|Connected 的 `Linked.lower`、`Two.oneDown`，Tips、Canopy、Prune 的 `Two.pair`、`Two.frame`、`Two.removeGroup`、`wideGain`、`edgePush`。同时允许组的部分消耗和全部消耗。|
|临界阶入口与任意阶|Arithmetic、Cases 的 `smallPairs`、`allPairs`、`critical`，Arms 的 `makeEnds` 和 Branches 的 `Ends.marked`、`Ends.afterSide`、`lowerAll`。数值分支允许较宽的有限例外，全部由后续定理负责。|
|有限局与编码的桥|Label 的 `Labelled.add`、Masks 的 `Labelled.sdiff`、Cert 的 `Cert.sound`、Perm 的 `relabel`。编号必须在范围内单射且覆盖原图，每一对邻接等价。证明树每次用同一个标记。|
|有限构造链全覆盖|Reach 的 `link`、`useRow`、`row`、`high`、`universal`，37 个 Layer 模块逐项交给内核。Short 的 `smallDone`、`thirteen`、`tenCase`、`twelveCase` 都已消除证书前提。|
|18 点余下分支|Attach 的 `Attached.retains`、`Attached.nonPlain`，Shapes 的 `twoArms`、`untouchedArm`、`bookPlain`，Finish 的 `Attached.qScore`、`Ends.five`、`Ends.twoTwo`、`remnantDone`。此处 `Plain` 只是书图的必要条件。|
|原问题结论|Finish 的 `all_orders`、`ireland_second`、`result`，Attain 的 `minimum`、`task39`，Spec 的 `anyValue`。没有尚待提供的 Small、Remnant 或其他数学前提。|

英文稿第 3 节使用正向证书，对前 13 阶及 18 阶所需的分类下界负责。补充文件 table.log、second.log 等的精确直方图、同构类总数、有标号计数和第二个求值程序仅作对照。Lean 主定理不依赖生成器正确性。

Rules 与 Spec 中的式 (1) 指 Ireland 原文总分递推。英文稿第 2 节式 (1) 是等价的超额递推。因 I ⊆ M ⊆ U 且 s(U) ≥ |U|，从总分减去 |U| 正得到 |M|−|I|+e(U∖I)，没有自然数截断。
