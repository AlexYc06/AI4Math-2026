# Lean 4 验证范围

本轮使用 Lean 4.35.0-rc4 和 Mathlib 提交 `25e572b8074098af3f09d4cb2a4231cbdc584534`。仓库保留源码，不提交工具链和依赖缓存。

| 文件与声明 | 覆盖范围 |
|---|---|
| [Scaling.lean](Scaling.lean) · `scaling_ball` | 三维欧氏球上的换元 |
| 同文件 · `selfsim_scaling` | 标量剖面的 $L^p$ 积分缩放恒等式，可将标量取为速度模长 |
| [Shells.lean](Shells.lean) · `phase_offset` | 若每步增量与 $m$ 相差至多 $Cq^n$，则减去 $nm$ 后与一个常数的差至多 $Cq^n/(1-q)$ |
| 同文件 · `cube_error` | 两个非负观测范数相差至多 $\varepsilon$ 时，立方误差的显式上界 |

旧版 `Fin 3 → ℝ` 的默认范数为最大范数。本轮改用 `EuclideanSpace ℝ (Fin 3)`，以使球与正文一致。几何误差引理通过上下界的单调性和实数完备性证明。对报告第 5 节应用时，固定起始相位，取 $a_n=J(s+nS)$、$m=M$、$q=e^{-S}$。Lean 引理以单步误差为假设。剖面存在、PDE 估计、周期函数的连续性和终值非零未在 Lean 中验证。

## 复核方式

在已配置上述版本的 Mathlib 项目中运行 `lake env lean <文件绝对路径>`。若已有预编译 Mathlib，也可在仓库根目录设置两个环境变量 `MATHLIB_ROOT` 和 `LEAN_EXE`，分别指向 Mathlib 根目录和匹配的 Lean 可执行文件，然后直接读取缓存。

```powershell
$base = $env:MATHLIB_ROOT
$paths = @("$base\.lake\build\lib\lean")
$paths += Get-ChildItem "$base\.lake\packages" -Directory |
    ForEach-Object { "$($_.FullName)\.lake\build\lib\lean" } |
    Where-Object { Test-Path -LiteralPath $_ }
$env:LEAN_PATH = $paths -join ';'
& $env:LEAN_EXE final/lean/Scaling.lean
& $env:LEAN_EXE final/lean/Shells.lean
```

两文件本轮均编译通过。将 `#print axioms Ai4Math.声明名` 放在相应源码末尾可复核公理依赖。四个声明均只列出 `propext`、`Classical.choice` 和 `Quot.sound`，未使用 `sorry`。本次没有重建原论文的 Lean 仓库。
