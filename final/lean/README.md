# Lean 4 验证

本文件夹存放期末四条结论相关的 Lean 4 形式化。当前**只完成了缩放引理**，四条命题本身尚未在 Lean 中证明。

## 已完成

`Scaling.lean`：

```lean
theorem scaling_ball (f : (Fin 3 → ℝ) → ℝ) (a R : ℝ) (ha : 0 < a) :
    ∫ x in Metric.ball (0 : Fin 3 → ℝ) (R / a), f (a • x)
      = (a ^ 3)⁻¹ * ∫ y in Metric.ball (0 : Fin 3 → ℝ) R, f y
```

这是命题 A--D 推导中反复使用的缩放步骤：把半径 $\sqrt{\tau}$ 的球换成半径 $1$ 的球，幂次按 $a^{-3}$ 变化。它在 Lean 4.35.0-rc4 + Mathlib（本地 `_lean/mathlib4`）中编译通过，无 `sorry`。

## 编译方式

本地使用的工具链与 Mathlib：

- Lean：`..\..\..\lean_experiment\vendor\lean-v4.35.0-rc4\bin\lean.exe`（上级目录 `ai4math/lean_experiment`）
- Mathlib：`..\..\_lean\mathlib4\.lake\build\lib\lean`（以及各 package 的 build 目录）

```powershell
$base = 'E:\Coding\Deepseek harness\ai4math\problem_search\_lean\mathlib4'
$paths = @("$base\.lake\build\lib\lean")
$paths += Get-ChildItem "$base\.lake\packages" -Directory |
          ForEach-Object { "$($_.FullName)\.lake\build\lib\lean" } |
          Where-Object { Test-Path $_ }
$env:LEAN_PATH = $paths -join ';'
& 'E:\Coding\Deepseek harness\ai4math\lean_experiment\vendor\lean-v4.35.0-rc4\bin\lean.exe' Scaling.lean
```

（Mathlib 是用 4.35.0-rc4 预编译的 olean；用 4.36 会报 `incompatible header`。）

## 四条命题的形式化路线

设 $\tau=1-t$、$y=x/\sqrt{\tau}$。四条命题只依赖下列假设：

1. $u$ 在 $[0,1)\times\mathbb R^3$ 上光滑；
2. $\|\nabla u(t)\|_{L^2}\asymp\tau^{-1/4}$，$\|\nabla(u-u^*)\|_{L^2}\lesssim\tau^{\kappa-1/4}$；
3. $W$ 的衰减：$|W|\lesssim(1+|y|)^{-1}$，$|\nabla^m W|\lesssim(1+|y|)^{-1-m}$。

分解为下面几块（按依赖顺序）：

| 块 | 内容 | 现状 |
|---|---|---|
| 1 | 缩放引理（球上的 $L^p$ 变量替换） | ✅ 已证（`Scaling.lean`） |
| 2 | Hölder / Sobolev 局部估计：$\|e\|_{L^p(B_R)}\lesssim R^{1/2}\|\nabla e\|_{L^2}$ | 部分可用（Mathlib 有 Hölder；三维 Sobolev 嵌入需补） |
| 3 | 命题 A：$p>3$ 的 $L^p$ 下界与 $\|u\|_{L^\infty}\gtrsim\tau^{-1/2}$ | 待证 |
| 4 | 命题 B：局部能量 $O(\tau^{1/2})$、局部拟涡能 $\asymp\tau^{-1/2}$、集中性、总耗散 | 待证 |
| 5 | 命题 C：Fourier 高频衰减 | 待证（需 Fourier 变换与 $L^1$ 导数估计） |
| 6 | 命题 D：测度收敛 | 待证 |

## 接入原论文形式化的障碍

- 论文的形式化（`navier-stokes` 仓库）钉在 Lean 4.33.1，本地没有该版本工具链与 Mathlib 缓存（下载在 `releases.lean-lang.org` 与 GitHub release assets 两跳上失败）。
- 其 `Theorem 1.1` 的陈述在 `CellLayerChallenge.lean` 等文件中；若要用它作为输入，需要先取得该仓库及其 Mathlib。
- 本仓库的 `Scaling.lean` 是独立文件，不依赖该仓库。

## 结论

可以写。可行的做法是：把 Theorem 1.1 的结论当作假设，在 Lean 中证明四条命题（第 2–6 块）；缩放部分已开始并编译通过。完整的、从 NS 方程到四条命题的端到端验证，需要先补齐 Mathlib 缺的三维 Sobolev 嵌入与 Fourier 衰减工具，并接入原仓库的 4.33.1 环境。
