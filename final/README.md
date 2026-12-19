# 期末研究｜奇点附近的能量、临界范数的增长与最小周期

本轮更新于 2026-12-19。中期的 [Euler 与 NS 信任链审计](../midterm/) 继续保留。期末论文研究三维全空间中趋近离散自相似剖面的有限能量解，求出两个临界积分的增长系数，并分析观测误差与周期识别。

| 材料 | 用途 |
|---|---|
| [中文论文](paper/trust_chain_audit.pdf) · [LaTeX 源码](paper/trust_chain_audit.tex) | 离散自相似 Navier–Stokes 爆破的临界范数渐近式 |
| [English paper](paper/trust_chain_audit_en.pdf) · [LaTeX source](paper/trust_chain_audit_en.tex) | Critical norm asymptotics near discretely self-similar Navier–Stokes blow-up |
| [演示文稿](slides/talk.pdf) · [Beamer 源码](slides/talk.tex) | 14 页主讲，3 页答辩备用 |
| [逐页讲稿](演讲稿.md) | 约 12 分钟，有时间分配和追问提示 |
| [可复现实验](experiment/) | 无散旋流、12 组积分结果、三维网格观测工具 |
| [Lean 4 验证](lean/) | 两个缩放引理、几何误差求和与立方误差传递 |
| [研究日志](../ns_euler_readability/25_期末研究_终值与增长系数.md) | 问题、纠错、文献定位、证据边界与待做项 |

## 论文导读

中英文全文共用章节、定理、公式和表格编号。定理 2.1 汇总两个增长公式。第 3–6 节给出证明，第 7 节讨论没有指定收敛速率时仍然成立的结论。第 8–9 节研究单时刻观测和局部能量。命题 10.1 证明固定终时、中心与坐标后的渐近剖面唯一性，命题 11.1 给出检验最小周期的充分条件。第 12 节说明适用范围、未决问题和 AI 参与的工作。

Both editions use the same numbering. Start with Theorem 2.1 for the main asymptotics and Theorem 7.2 for the weaker convergence assumption. Table 1 tests the sampling rule on a synthetic field. Propositions 10.1 and 11.1 distinguish uniqueness of the profile from identification of its least period.

## 主讲结构

| 页码 | 研究内容 |
|---|---|
| 1–4 | 研究背景、学生与 AI 在提问中的分工、剖面与缩放假设 |
| 5–6 | 终时速度的极限与两类解的小球能量 |
| 7–10 | 临界三次积分的增长系数和取样误差 |
| 11–12 | 半周期旋转对观测的影响和最小周期的判据 |
| 13–14 | AI 复核案例、验证范围、结论与未决问题 |
| 15–17 | 答辩备用的假设、文献、空间频谱和周期检验 |

[研究记录 26](../ns_euler_readability/26_期末研究_最小周期的可辨识性.md) 说明为何旋转不变的积分不能单独判定速度场的最小周期。原剖面的时间谐波仍缺少可靠下界。

## 临界量的增长

令 $\delta=\sqrt{1-t}$，$s=-2\log\delta$，$\lambda=e^{S/2}$。剖面每隔 $S$ 个相似时间单位重复一次，允许整体旋转。令 $F$ 是剖面解在终时的极限。对所有 $r>0$，同一个完整尺度周期给出相同的正数

$$
M=\int_{r<|x|<\lambda r}|F(x)|^3\,dx .
$$

在报告第 2 节列出的全空间假设下，推导得到

$$
\|u(t)\|_3^3=\frac{M}{S}s+P_3(s)+C_3+O((1-t)^\kappa).
$$

$P_3$ 是有界周期函数，可能为常数。三次积分每隔一个周期增加约 $M$。对未知周期也给出多环带估计。相应的频率系数用加权带能量定义，通常不能与 $M$ 混用。

| 追问 | 结果与位置 |
|---|---|
| Q5 能否排除任意高的尖峰？ | 利用方程两次热平滑，证明峰值跟踪。第 7 节进一步定位唯一终时奇点 |
| Q6 终时是否有确定的速度场？ | 有强 $L^2$ 左终值及分解，见第 4 节。未证明过奇点延拓唯一 |
| Q7 如何求出临界增长系数？ | 第 5 节的周期增量与常数项 |
| Q8 什么意义下有中间谱？ | 第 6 节给移动频带积分及 $\dot H^{1/2}$ 范数平方展开，不涉及单频点逐点值 |
| 没有幂速率还能知道什么？ | 第 7 节证明两个斜率均保留，附慢变误差模型 |
| 数据不完整如何观测？ | 第 8 节给出半径、位移、网格与噪声的误差界 |
| Euler 和 NS 是否留下相同尺度的能量？ | 第 9 节分别得到 $O(r^3)$ 和 $\asymp r$，以及 Euler 局部能量变化的时间上界 |

## 证据边界

- [NS 作者仓库](https://github.com/tristanbuckmaster/navier-stokes) 的说明区分剖面存在性证书与从剖面推出爆破的命题。项目未独立复算上游证书。全空间输入来自[项目中的预印本](../ns_euler_readability/sources/ns_paper.pdf) (1.2)–(1.6) 和温和解构造。环面上的局部误差估计 (1.7) 不直接提供这些结论。
- [Barker–Prange 作者版](https://prange.perso.math.cnrs.fr/papers/quantconc.pdf) 的定理 A、推论 1.1 已有相关对数阶结果。这里重点核算精确系数、余项和观测误差。未声称文献首创。
- 偏微分方程的推导为纸笔证明，仍值得独立审阅。脚本不使用证书数据。历史稿保存在 [c0e9bd7](https://github.com/AlexYc06/AI4Math-2026/tree/c0e9bd77bd3ff3a938f19fbc613c16eccb9374a5/final)。

## 复现

在仓库根目录用 PowerShell 运行以下命令。两版论文均用 XeLaTeX 和 TeX Gyre Pagella 字体，中文版另需 ctex 和 Windows 中文字体。Lean 环境另见上表。

The English edition builds independently with XeLaTeX and TeX Gyre Pagella. Run the English command twice from `final/paper` to resolve references.

```powershell
Push-Location final/paper
xelatex -halt-on-error trust_chain_audit.tex
xelatex -halt-on-error trust_chain_audit.tex
xelatex -halt-on-error trust_chain_audit_en.tex
xelatex -halt-on-error trust_chain_audit_en.tex
Pop-Location
Push-Location final/slides
xelatex -halt-on-error talk.tex
xelatex -halt-on-error talk.tex
Pop-Location
python final/experiment/shell_test.py --check
python final/experiment/grid_shell.py --self-test
```
