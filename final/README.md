# 期末报告（final）

本文件夹存放《人工智能与数学》的**期末报告**。中期成果在 [`../midterm/`](../midterm/)。

| 文件 | 内容 |
|---|---|
| `paper/trust_chain_audit.pdf` | 数学论文，13 页。标题：三维 Navier–Stokes 有限时间爆破：从形式化审计到定量读数 |
| `slides/talk.pdf` | 幻灯片，14 页，以文字说明为主、公式从简 |
| `演讲稿.md` | 约 2400 字，12 分钟，以文字讲技术路线与意义 |

## 期末的新内容

由 NS 论文 Theorem 1.1 的定量结论（$u-u^*_1$ 在 $\dot H^1$ 中为 $O(\tau^{\kappa-1/4})$，$\kappa<\frac14$，$\tau=1-t$）推出四条局部估计，证明只用缩放、Sobolev/Hölder 与三角不等式。完整证明见 [`../ns_euler_readability/23_期末研究_定量推论与新问题.md`](../ns_euler_readability/23_期末研究_定量推论与新问题.md)。

| 编号 | 内容 |
|---|---|
| 命题 A | $p\in(3,6]$：$\|u(t)\|_{L^p(B_{2\sqrt\tau})}\ge c_p\tau^{-1/2+3/(2p)}$；从而 $\|u(t)\|_\infty\ge c\tau^{-1/2}$ |
| 命题 B | 能量 $\int_{B_{\rho\sqrt\tau}}|u|^2\le C_\rho\tau^{1/2}$；拟涡能 $\int_{B_{R\sqrt\tau}}|\nabla u|^2\asymp\tau^{-1/2}$；固定半径外占比 $\to0$；总耗散有限 |
| 命题 C | 谱截断：$|\xi|\ge\tau^{-1/2}$ 时 $|\hat u|\le C_m\tau^{1+m/2}|\xi|^{-m}$ |
| 命题 D | 缩放后的拟涡能测度弱收敛到 $|\nabla W|^2dy$，能量测度趋于零 |

核心技巧是**剖面比较原理**；$L^3$ 缩放不变，所以 $p=3$ 给不出速率（初版曾写错，已更正）。

## 九个新问题

Q1 假设最小化；Q2 周期 $S$ 与旋转角 $2\pi/19$ 的可变性；Q3 旋转离散自相似剖面是否存在；Q4 临界阈值 $\Lambda=\inf\{\|u_0\|_{\dot H^{1/2}}:u_0\text{ 爆破}\}$ 是否取到；Q5 $\tau^{1/2}\|u\|_\infty$ 是否有上界；Q6 爆破时刻的弱极限与 Leray–Hopf 延拓；Q7 $\|u\|_{L^3}$ 的发散速率；Q8 中间波数能谱；Q9 是否存在 Type II 爆破解。

## 相对中期报告的改动

1. **G4 撤回**：压力梯度的衰减界由 Euler 变量下的内部估计推出，形式化假设与论文 (1.3) 等价。
2. **G6 抽样 11→16**：原先标为高风险的 5 个节点已比对，仍为零处语义不同。
3. **幻灯片与讲稿完全重写**：不再沿用中期的审计主线，改为「定量读数 → 方法 → 新问题」。

## 复现

```powershell
cd paper
xelatex trust_chain_audit.tex   # 运行 2–3 次
cd ..\slides
xelatex talk.tex
```

审计台账见 `ns_euler_readability/05_审计清单.md`（当前 v1.4）。
