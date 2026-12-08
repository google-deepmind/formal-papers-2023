# Formalization of `arXiv:2301.02017`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Anatoly Serdyuk and Tetiana Stepaniuk, *"Uniform approximations by Fourier sums on the sets of convolutions of periodic functions of high smoothness"*.

## Source & Attribution

- **Title**: *Uniform approximations by Fourier sums on the sets of convolutions of periodic functions of high smoothness*
- **Author(s)**: Anatoly Serdyuk, Tetiana Stepaniuk
- **Copyright**: Copyright © 2023 Anatoly Serdyuk, Tetiana Stepaniuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02017 (`arXiv:2301.02017v1`, submitted 2023-01-05; no minor version suffix staged in `arXiv:2301.02017`); arXiv math.CA
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all 18 compiled statements from `main.tex` (4 theorems, 2 lemmas, and 12 corollaries) together with the best-possibility limit `\eqref{LimitCase_BestPossibility}`. Every theorem and lemma is proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.

Two statements in the source manuscript require minor repairs documented with genuine-carrier Lean 4 counterexamples in [Formalization Notes](#formalization-notes) and [Errata.lean](Papers/arxiv_2301_02017/Errata.lean):

1. **Theorem 2 (`\eqref{Theorem2Eq}`)**: `theorem2_eq` and `theorem2` add the sharp tail non-degeneracy hypothesis `0 < ψ n → ∃ k : ℕ, n < k ∧ 0 < ψ k` (disproved without it by `erratum_theorem2_eq_counterexample` when `ψ 1 = 1` and `ψ k = 0` for `k ≥ 2`).
2. **Theorem `\ref{Theorem_Lebesgue_Inequality_M}` (`\eqref{Theorem_Lebesgue_Inequality_M_Ineq1}`)**: `theorem_lebesgue_inequality_M_ineq` and `theorem_lebesgue_inequality_M` correct the swapped parameter upper bounds to `0 ≤ ξ₃ ≤ 1 / π` and `0 ≤ ξ₄ ≤ 4 / (3 * π)` (the swapped bounds are disproved by `erratum_lebesgue_M_swapped_counterexample`).

## Mathematical Carriers

All definitions and theorems are formulated directly on canonical `Mathlib` and `PaperLib` carriers inside `namespace Papers.arxiv_2301_02017`:

- **Domain & function spaces**: `AddCircle (2 * Real.pi)` (unnormalized circle measure `2π`), continuous periodic functions `C(AddCircle (2 * Real.pi), ℝ)`, and integrable periodic functions `Lp ℝ 1 (volume : Measure (AddCircle (2 * Real.pi)))`.
- **Fourier sums & trigonometric approximation**: `fourierPartialSum` built via `AddCircle.circlePartialSum`, canonical real trigonometric polynomial subspace `AddCircle.realTrigPolySubspace` (with modes `AddCircle.realFourierCos` / `AddCircle.realFourierSin` from `PaperLib.Analysis.Approximation.HaarSubspace`, bridged to `AddCircle.trigPolySubspace` and `Real.TrigPoly`), and best $L_1$ error `bestL1TrigError` via `Metric.infDist`.
- **Convolutions & smoothness classes**: `psiBetaKernel`, `psiBetaTailKernel`, `psiBetaIntegral`, `IsPsiBetaDeriv`, `psiBetaL1Set` ($C^\psi_\beta L_1$), `psiBetaUnitBall` ($C^\psi_{\beta, 1}$), `kolmogorovNikolskyFourier`, `generalizedPoissonSeq`, `dAlembertClass` ($\mathcal{D}_q$), `smoothClassM` ($\mathfrak{M}$), `smoothClassMAlpha` ($\mathfrak{M}^\alpha$), `lambdaChar`, and `alphaChar`.

## Section-to-Module Map

| Source section / item | Lean module | Key declarations |
| :--- | :--- | :--- |
| Section 1 | [Defs.lean](Papers/arxiv_2301_02017/Defs.lean) | `fourierPartialSum`, `bestL1TrigError`, `IsPsiBetaDeriv`, `psiBetaUnitBall`, `kolmogorovNikolskyFourier`, `dAlembertClass`, `smoothClassM` |
| Section 2 | [KernelNorms.lean](Papers/arxiv_2301_02017/KernelNorms.lean) | `kernelI1`, `kernelI2`, `kernelI3`, `lemma_norm` |
| Section 2 | [IntegralRepr.lean](Papers/arxiv_2301_02017/IntegralRepr.lean) | `sub_fourierPartialSum_eq_integral`, `integral_trigPoly_mul_psiBetaTailKernel_eq_zero`, `norm_sub_fourierPartialSum_le_kernelI1_mul_bestL1TrigError` |
| Section 2 | [Duality.lean](Papers/arxiv_2301_02017/Duality.lean) | `exists_unitBall_zeroMean_integral_ge`, `sSup_integral_unitBall_zeroMean_eq` |
| Section 2 | [MainTheorems.lean](Papers/arxiv_2301_02017/MainTheorems.lean) | `theorem2_ineq_sharp`, `theorem2_ineq`, `theorem2_eq`, `theorem2`, `theorem1` |
| Section 3 | [AnalyticClasses.lean](Papers/arxiv_2301_02017/AnalyticClasses.lean) | `cor1_uniform`, `cor1_asymptotic`, `cor1`, `cor01`, `cor2`, `stepanets_serdyuk_lemma1`, `corDq` |
| Section 4 (, , , –, `\eqref{LimitCase_BestPossibility}`) | [SmoothClasses.lean](Papers/arxiv_2301_02017/SmoothClasses.lean) | `lemma_estimate_integral_psi`, `theorem2_M`, `theorem2_M_asymptotic`, `cor00`, `cor3`, `cor4`, `cor5`, `limitCase_bestPossibility` |
| Section 5 | [LebesgueInequalities.lean](Papers/arxiv_2301_02017/LebesgueInequalities.lean) | `corollary_r_gt_one`, `corollary_r_eq_one`, `theorem_lebesgue_inequality_M`, `corollary_r_lt_one`, `corollary_Dq` |
| Source discrepancy counterexamples | [Errata.lean](Papers/arxiv_2301_02017/Errata.lean) | `erratum_theorem2_eq_counterexample`, `erratum_lebesgue_M_swapped_counterexample` |
| Export root | [Papers/arxiv_2301_02017/](Papers/arxiv_2301_02017/) | Public re-export of all paper modules |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2301_02017'
```

## Formalization Notes

Source: Anatoly Serdyuk and Tetiana Stepaniuk, *"Uniform approximations by Fourier sums on the sets of convolutions of periodic functions of high smoothness"*, `arXiv:2301.02017` (`main.tex`, submitted 2023-01-05; no minor version suffix staged).

This file records the two compiled statements in `main.tex` whose exact inequalities require a side condition or corrected parameter bounds, together with Lean 4 counterexamples in [Errata.lean](Papers/arxiv_2301_02017/Errata.lean) (under standard Lean axioms) and sharp repaired formalizations.

---

### 1. Non-degeneracy condition for equality in `\eqref{Theorem2Eq}` (Theorem `\ref{theorem2}`)

- **Source location**: `main.tex`, lines 263–282.
- **Source statement**: For every nonnegative sequence $\psi(k) \ge 0$ with $\sum_{k=1}^\infty k\psi(k) < \infty$, every $\beta \in \mathbb{R}$, every $n \in \mathbb{N}$ ($n \ge 1$), and every $f \in C^\psi_\beta L_1$, there exists $\mathcal{F} \in C^\psi_\beta L_1$ with $E_n(\mathcal{F}^\psi_\beta)_{L_1} = E_n(f^\psi_\beta)_{L_1}$ satisfying
  $$
  \|\mathcal{F} - S_{n-1}(\mathcal{F})\|_C = \left(\frac{1}{\pi}\sum_{k=n}^\infty \psi(k) + \frac{\xi}{n}\sum_{k=1}^\infty k\psi(k+n)\right) E_n(f^\psi_\beta)_{L_1}, \qquad -2 \le \xi \le 0.
  $$
- **Discrepancy**: When $\psi(n) > 0$ and $\psi(k) = 0$ for all $k > n$, the tail remainder sum $\sum_{k=1}^\infty k\psi(k+n)$ is zero, so `\eqref{Theorem2Eq}` requires
  $$
  \|\mathcal{F} - S_{n-1}(\mathcal{F})\|_C = \frac{1}{\pi}\psi(n)\, E_n(f^\psi_\beta)_{L_1}.
  $$
  However, for $\psi(1) = 1$, $\psi(k) = 0$ ($k \ge 2$), $\beta = 0$, $n = 1$, and $\varphi(t) = \cos t$ (so $f(x) = \frac{1}{\pi}\int_{-\pi}^\pi \cos(x - t)\varphi(t)\,dt \in C^\psi_0 L_1$ has $E_1(\varphi)_{L_1} > 0$), the tail kernel reduces to $\Psi_{0,1}(t) = \cos t$. Because $|\cos(x_0 - t)| = 1$ holds only on a null set of $t$, any $\Phi \in L_1$ attaining $E_1(\Phi)_{L_1} = \|\Phi - c\|_1 > 0$ satisfies strict inequality
  $$
  \|\mathcal{F} - S_0(\mathcal{F})\|_C = \frac{1}{\pi} \left|\int_{-\pi}^\pi (\Phi(t) - c)\cos(x_0 - t)\,dt\right| < \frac{1}{\pi} \int_{-\pi}^\pi |\Phi(t) - c|\,dt = \frac{1}{\pi} E_1(\Phi)_{L_1}.
  $$
  Note that this edge case sits outside the paper's asymptotic regime of rapidly decaying positive sequences (where $\psi(k) > 0$ for all $k$). When $\psi(n) = 0$, equality holds even if the tail vanishes, either identically (if $\psi(k) = 0$ for all $k \ge n$, giving $0 = 0$) or because $\sum_{k=1}^\infty k\psi(k+n) > 0$ (if some $k > n$ has $\psi(k) > 0$).
- **Lean counterexample**: `Papers.arxiv_2301_02017.erratum_theorem2_eq_counterexample` in [Errata.lean](Papers/arxiv_2301_02017/Errata.lean).
- **Sharp repair**: Add the hypothesis `0 < ψ n → ∃ k : ℕ, n < k ∧ 0 < ψ k` (equivalently, `∑_{k=1}^∞ k ψ(k+n) > 0` whenever `ψ(n) > 0`). Under this condition, `theorem2_eq` and `theorem2` in [MainTheorems.lean](Papers/arxiv_2301_02017/MainTheorems.lean) hold verbatim.

---

### 2. Swapped upper bounds on $\xi_3$ and $\xi_4$ in `\eqref{Theorem_Lebesgue_Inequality_M_Ineq1}`

- **Source location**: `main.tex`, lines 1650–1660.
- **Source statement**: For $\psi \in \mathfrak{M}$ with $\alpha(t) \downarrow 0$, $\lambda(t) \uparrow \infty$, and $\alpha(n) < 1/4$, line 1660 states
  $$
  \|f - S_{n-1}(f)\|_C \le \psi(n)\lambda(n)\left(\frac{1}{\pi} + \frac{\xi_3}{\lambda(n)} + \xi_4 \alpha(n)\right) E_n(f^\psi_\beta)_{L_1}
  $$
  with $0 \le \xi_3 \le \frac{4}{3\pi}$ and $0 \le \xi_4 \le \frac{1}{\pi}$.
- **Discrepancy**: In the derivation combining `\eqref{Theorem2Ineq1}` with `\eqref{Sum_psi(k)}`,
  $$
  \frac{1}{\pi}\sum_{k=n}^\infty \psi(k) = \psi(n)\lambda(n)\left(\frac{1}{\pi} + \frac{\Theta_4/\pi}{\lambda(n)} + \frac{\Theta_5}{\pi}\alpha(n)\right), \qquad 0 \le \Theta_4 \le 1,\; 0 \le \Theta_5 \le \frac{4}{3},
  $$
  the terms $\frac{1}{\pi}$ and $\frac{4}{3\pi}$ are swapped in line 1660: $\xi_3 = \Theta_4/\pi \in [0, \frac{1}{\pi}]$ and $\xi_4 = \Theta_5/\pi \in [0, \frac{4}{3\pi}]$. Because $\frac{1}{\pi} < \frac{4}{3\pi}$, the tighter upper bound $\frac{1}{\pi}$ on $\xi_4$ fails when $\lambda(n)$ is large and $\alpha(n)$ is close to $\frac{1}{5}$.
- **Lean counterexample**: `Papers.arxiv_2301_02017.erratum_lebesgue_M_swapped_counterexample` in [Errata.lean](Papers/arxiv_2301_02017/Errata.lean), verified on the smooth convex function $\psi(t) = \exp(-5\ln t - 10^{-5}(\ln t)^2) \in \mathfrak{M}$ at $n = 1000$, $\beta = 0$ (where $\alpha(1000) < 1/4$), constructed explicitly with a concentrated zero-mean function $\varphi \in L_1$.
- **Sharp repair**: Swap the bounds on $\xi_3$ and $\xi_4$ to $0 \le \xi_3 \le \frac{1}{\pi}$ and $0 \le \xi_4 \le \frac{4}{3\pi}$, as formalized in `theorem_lebesgue_inequality_M` in [LebesgueInequalities.lean](Papers/arxiv_2301_02017/LebesgueInequalities.lean).
