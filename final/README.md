# 期末报告（final）

本文件夹存放《人工智能与数学》的**期末报告**。中期成果在 [`../midterm/`](../midterm/)。

| 文件 | 内容 |
|---|---|
| `paper/trust_chain_audit.pdf` | 数学论文，13 页，xelatex + ctexart |
| `slides/talk.pdf` | 幻灯片，14 页，ctexbeamer（16:9） |
| `演讲稿.md` | 约 2500 字，12 分钟，含时间分配 |

## 相对中期报告的改动

1. **G4 撤回。** 中期报告把「形式化要求 $|\nabla q|\le C(1+|y|)^{-3}$」判为缺口。期末前重算发现该界由 Euler 变量下的内部估计推出，形式化的假设与论文 (1.3) 等价（证明见 `ns_euler_readability/21_后续研究_压力梯度的再判定.md`）。论文第 7 节与教案均据此重写。
2. **G6 抽样从 11 个扩至 16 个。** 原高风险 5 节点（`theorem_5_6`、`lemma_5_8`、`proposition_5_11`、`proposition_8_1`、`proposition_8_4`）已比对完毕，仍为零处语义不同。
3. **后续问题扩为 9 条**，并新增第 8 节「定量推论与新的问题」：由 Theorem 1.1 推出三条局部估计（局部 $L^p$ 与 $L^\infty$ 下界、能量与拟涡能的分布、谱截断），完整证明见 [`../ns_euler_readability/23_期末研究_定量推论与新问题.md`](../ns_euler_readability/23_期末研究_定量推论与新问题.md)。

## 结构

- 论文：引言 / 方法与判定体系 / 两个证明的架构 / 审计结果 / 命题保真度抽样（16/42）/ Corollary 8.3 的定量刻画 / 压力梯度案例 / 结论与后续方向
- 幻灯片：结果与动机 / 方法 / 两条链 / 九条缺口 / 命题忠实 / 压力梯度案例（2 页）/ 证明分叉 / 边界与未决 / 后续问题

## 复现

```powershell
cd paper
xelatex trust_chain_audit.tex   # 运行 2–3 次
cd ..\slides
xelatex talk.tex
```

审计台账见 `ns_euler_readability/05_审计清单.md`（当前 v1.4）。
