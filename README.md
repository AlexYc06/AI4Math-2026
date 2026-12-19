# AI for Math｜三维 Euler 与 Navier–Stokes 爆破的审计和定量研究

《人工智能与数学》期末大作业。项目经过前沿问题调研、中期形式化审计和期末数学研究三个阶段。

## 期末研究 · 2026-12-19

**奇点附近的能量、临界范数的增长与最小周期。** 在三维无外力 NS 全空间解以给定速率靠近离散自相似剖面的条件下，我们推导两个临界范数的增长系数，给出单帧观测的误差界，比较 Euler 与 NS 终值的局部能量，并研究旋转对周期识别的影响。上游证书尚未由本项目复算，PDE 推导有待独立审阅。

**期末论文**　[离散自相似 Navier–Stokes 爆破的临界范数渐近式](final/paper/trust_chain_audit.pdf) · [中文源码](final/paper/trust_chain_audit.tex)

**English paper**　[Critical norm asymptotics near discretely self-similar Navier–Stokes blow-up](final/paper/trust_chain_audit_en.pdf) · [LaTeX source](final/paper/trust_chain_audit_en.tex)

[期末总览](final/) · [演示文稿](final/slides/talk.pdf) · [讲稿](final/演讲稿.md) · [研究日志 25](ns_euler_readability/25_期末研究_终值与增长系数.md) · [研究日志 26](ns_euler_readability/26_期末研究_最小周期的可辨识性.md) · [实验](final/experiment/) · [Lean](final/lean/)

## 阶段一：问题调研

针对当下 AI for Math 的进展做了一轮检索与整理，产出三份文档。

| 文件 | 内容 |
|---|---|
| [`01_数学问题清单.md`](01_数学问题清单.md) | 按 20 个研究领域分类的前沿问题，约 200 条，每条给出问题陈述、当前状态、研究价值与 AI 可切入点 |
| [`02_可行性评估.md`](02_可行性评估.md) | 六维评分框架；30 个候选的量化打分与分级；5 个可直接执行的项目方案（含 16 周里程碑）；风险清单与学术规范 |
| [`03_黎曼猜想突破的意义.md`](03_黎曼猜想突破的意义.md) | 2026 年 11 月黎曼猜想 Lean 验证的事实核查、证明技术轮廓、理论意义与应用意义、12 个被带动的研究方向 |

## 阶段二：形式化审计

选题为「三维 Euler 与 Navier–Stokes 有限时间爆破的证明可读化」，阅读一手材料后转向**信任链审计**：核查两份 Lean 4 形式化各自覆盖了什么。

索引：[`ns_euler_readability/00_研究计划.md`](ns_euler_readability/00_研究计划.md)

### 方法

把从原始问题到数值证据的过程分成五个环节（原始问题、论文定理、Lean 命题、Lean 证明、证书数据），每个环节标一个等级：

- **M** 机器验证（内核与独立内核均通过）
- **C** 计算验证（区间算术可复现）
- **R** 需人阅读两份文本作比较
- **N** 缺少材料

据此把待核断言编号为 $G_1$ 至 $G_9$。

### 一个案例与两条发现

**压力梯度如何控制？** 中期[笔记 21](ns_euler_readability/21_后续研究_压力梯度的再判定.md) 识别出自相似方程中的时间导数组合，但直接以局部速度界控制时间导数，论证不够充分。期末[报告第 4 节](final/paper/trust_chain_audit.pdf) 由全空间衰减、温和解公式与 Leray 投影核的近远分解，得到 $|\nabla q|\lesssim(1+|y|)^{-3}$。

**发现一：两份不同的证明。** Euler 论文的 Corollary 8.3 引用周期情形的 Beale–Kato–Majda 判据完成证明；Lean 版本不使用该判据，改用涡量下界在相邻激活时刻之间积分，并为此证明了一条时间区间下界的估计。两者结论相同、路径不同。详见 [`09_G7判定与G9闭合.md`](ns_euler_readability/09_G7判定与G9闭合.md)。

**发现二。** 对 Euler 的 42 个节点抽样比对其中 16 个，未发现语义差异；所有差异都落在五种形态里（常数显式化、量化次序显式化、补存在性、证明内部式子升为结论、形式相同而常数不同）。

### 一处容易误解之处

Lean 仓库说明提到「从弱剖面到光滑剖面这一步不在任何 statement 文件中」。库中存在内容正是这一步的定理，它只是没有被提升为 statement。**形式化验证的边界在接口，不在证明。**

### 命题比对

第一轮比对 11 个，随后[追加 5 个高风险节点](ns_euler_readability/22_G6抽样12_16_高风险节点.md)。第一轮记录见 [`17_G6总体判定.md`](ns_euler_readability/17_G6总体判定.md)。

## 中期成果呈现

| 形式 | 文件 | 规格 |
|---|---|---|
| 数学论文 | [`midterm/paper/trust_chain_audit.pdf`](midterm/paper/trust_chain_audit.pdf) | 11 页，xelatex + ctexart |
| 幻灯片 | [`midterm/slides/talk.pdf`](midterm/slides/talk.pdf) | 8 页，ctexbeamer |
| 演讲稿 | [`midterm/slides/演讲稿.md`](midterm/slides/演讲稿.md) | 约 1100 字，5 分钟 |

编译方式：

```bash
cd midterm\paper  && xelatex trust_chain_audit.tex   # 需运行 2-3 次
cd midterm\slides && xelatex talk.tex
```

## Lean 环境

[工具链测试工程](lean_env/README.md) 用于旧版离线实验。期末引理使用另一套版本，见 [Lean 复核说明](final/lean/README.md)。

## 说明

- 本仓库只包含文档、源码与编译产物，**不包含** Lean 工具链、Mathlib 以及第三方仓库的 Lean 源码，这些可由 [`ns_euler_readability/01_来源与文献清单.md`](ns_euler_readability/01_来源与文献清单.md) 中记录的地址与 SHA-256 重新取得。
- `ns_euler_readability/sources/` 下收录的论文 PDF 与仓库说明文件，版权归原作者所有，仅作研究引用。
