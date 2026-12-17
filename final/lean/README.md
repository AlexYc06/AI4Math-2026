# Lean 4 验证

本文件夹存放期末四条结论相关的 Lean 4 形式化。当前**已完成缩放引理与自相似主项的恒等式**，四条命题本身尚未在 Lean 中证明。

## 已完成

`Scaling.lean`（Lean 4.35.0-rc4 + Mathlib，编译通过，无 `sorry`）：

```lean
theorem scaling_ball (f : (Fin 3 → ℝ) → ℝ) (a R : ℝ) (ha : 0 < a) :
    ∫ x in Metric.ball (0 : Fin 3 → ℝ) (R / a), f (a • x)
      = (a ^ 3)⁻¹ * ∫ y in Metric.ball (0 : Fin 3 → ℝ) R, f y

theorem selfsim_scaling (W : (Fin 3 → ℝ) → ℝ) (τ : ℝ) (hτ : 0 < τ) (p : ℝ) :
    ∫ x in Metric.ball (0 : Fin 3 → ℝ) (2 * Real.sqrt τ),
        |(τ ^ (-(1 / 2 : ℝ))) * W ((Real.sqrt τ)⁻¹ • x)| ^ p
      = τ ^ (-(p / 2) + 3 / 2) * ∫ y in Metric.ball (0 : Fin 3 → ℝ) 2, |W y| ^ p
```

第一条是球上变量替换；第二条是自相似场 $u^*(x)=\tau^{-1/2}W(x/\sqrt\tau)$ 的 $L^p$ 主项（命题 A–D 中反复使用的缩放步骤）。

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
| 1 | 缩放引理与自相似主项（球上的 $L^p$ 变量替换） | ✅ 已证（`Scaling.lean`） |
| 2 | 局部 Hölder / Sobolev 估计 | 部分可用：Mathlib 已有 Gagliardo–Nirenberg–Sobolev（`eLpNorm_le_eLpNorm_fderiv`），但要求紧支撑或支集有界；全空间 $\dot H^1\subset L^6$ 需补 |
| 3 | 命题 A：$p>3$ 的 $L^p$ 下界与 $\|u\|_{L^\infty}\gtrsim\tau^{-1/2}$ | 待证 |
| 4 | 命题 B：局部能量 $O(\tau^{1/2})$、局部拟涡能 $\asymp\tau^{-1/2}$、集中性、总耗散 | 待证 |
| 5 | 命题 C：Fourier 高频衰减 | 待证（需 Fourier 变换与 $L^1$ 导数估计） |
| 6 | 命题 D：测度收敛 | 待证 |

## 接入原论文形式化的障碍

- 论文的形式化（`navier-stokes` 仓库）钉在 Lean 4.33.1，本地没有该版本工具链与 Mathlib 缓存。
- 其 `Theorem 1.1` 的陈述在 `CellLayerChallenge.lean` 等文件中；若要用它作为输入，需要先取得该仓库及其 Mathlib。
- 本文件夹的 `Scaling.lean` 是独立文件，不依赖该仓库。

## 结论

可以写。可行的做法是：把 Theorem 1.1 的结论当作假设，在 Lean 中证明四条命题（第 2–6 块）；缩放部分已完成并编译通过。完整的、从 NS 方程到四条命题的端到端验证，需要先补齐全空间 Sobolev 嵌入与 Fourier 衰减工具，并接入原仓库的 4.33.1 环境。
