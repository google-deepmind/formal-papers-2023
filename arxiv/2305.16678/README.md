# Formalization of `arXiv:2305.16678` (Walsh-Function Approximation of SVFIEs)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Numerical Approximation of Stochastic Volterra-Fredholm Integral Equation using Walsh Function*
- **Author(s)**: Prit Pritam Paikaray, Sanghamitra Beuria, Nigam Chandra Parida
- **Copyright**: Copyright © 2023 Prit Pritam Paikaray, Sanghamitra Beuria, Nigam Chandra Parida (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.16678 (`arXiv:2305.16678v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, construction, lemma, theorem, and repaired result from the compiled source
(`main.tex`) is formalized strictly inside `namespace Papers.arxiv_2305_16678`
using canonical shared carriers (`TauCeti.Probability.IsFilteredPreBrownianReal`,
`hB.itoIntegral`, `gluedWienerProcess`, `ProbabilityTheory.gronwall_linear_Ioc`,
`intervalIntegral.sq_integral_le_sub_mul_integral_sq`, and `Mathlib` `Lp` / Bochner product
integrals). All theorems, repairs, and counterexamples compile with zero `sorry`s strictly under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external
megatheorems.

Where literal printed claims require repair (see [Formalization Notes](#formalization-notes)), both standard-Lean-axiom
counterexamples and sharp repaired theorems are verified:
- **Lemma 3.3 (`main.tex:204-206`)**: `walshIntMatrixPaper_counterexample` shows that `P = (1/h) M`
  fails at `m = 2`, while `P = (h/2) M` (`bpfIntMatrix`, `walshIntMatrix`) gives exact midpoint
  integration (`integral_bpfVec_dyadicMidpoint`, `integral_walshVec_dyadicMidpoint`).
- **Theorems 5.1 & 5.2**: `theorem_5_1_dyadic_endpoint_counterexample`
  and `theorem_5_2_dyadic_endpoint_counterexample` show the pointwise bound fails at `t = 0` under
  `sgn(0) = 0`; sharp bounds are proved on non-dyadic subintervals, `a.e.`, in `L²`, and in `L²(P)`.
- **Theorem 5.3 (`main.tex:331-485`)**: `theorem_5_3_counterexample` refutes convergence without a
  Fredholm contraction condition (`x = 1`, `x_m = 0`, `k = 1`), and `theorem_5_3_repaired_interval` /
  `theorem_5_3_repaired` / `theorem_5_3_asymptotic` / `theorem_5_3_volterra` establish `O(h²)`
  mean-square convergence under the Fredholm–Volterra contraction condition `q < 1`, jointly
  witnessed by `theorem_5_3_nonvacuity_witness`.

## Module Map

Package modules: [`Papers/arxiv_2305_16678/`](Papers/arxiv_2305_16678/)

| Module | Sections / Source Items | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2305_16678/Defs.lean) | Defs 2.1, 2.2, 3.1; matrices; Eq. `\label{Eq:Ram}`; `L²(P)` norm | `signReal`, `rademacher`, `walsh`, `walshVec`, `walshApprox`, `walshApprox2D`, `blockPulse`, `bpfVec`, `walshMatrix`, `bpfIntMatrix`, `walshIntMatrix`, `bpfStochIntMatrix`, `walshStochIntMatrix`, `IsSVFIESolution`, `l2Norm` |
| [`WalshProperties.lean`](Papers/arxiv_2305_16678/WalshProperties.lean) | Sec. 2 orthonormality & completeness; Sec. 3 Thm 3.2, `T_W` identities, BPF identities; Eqs. `\label{Eq:2}`–`\label{Eq:3}` | `walsh_on_dyadicIoo`, `integral_walsh_mul_walsh`, `hasSum_sq_walshCoeff`, `blockPulse_mul_of_ne`, `sum_blockPulse_eq_one`, `bpfVec_outer_mulVec`, `bpfVec_quadForm`, `integral_blockPulse_mul`, `walshMatrix_transpose`, `walshMatrix_mul_transpose`, `walshVec_eq_walshMatrix_mulVec_bpfVec`, `walshApprox_eq_dotProduct`, `walshApprox2D_eq_quadForm`, `walshApprox_eq_dyadic_avg`, `walshApprox2D_eq_dyadic_avg` |
| [`OperationalMatrix.lean`](Papers/arxiv_2305_16678/OperationalMatrix.lean) | Sec. 3 Lemma 3.3 & Lemma 3.4 | `walshIntMatrixPaper_counterexample`, `integral_blockPulse_dyadicMidpoint`, `integral_bpfVec_dyadicMidpoint`, `integral_walshVec_dyadicMidpoint`, `integral_walshApprox_dyadicMidpoint`, `itoIntegral_blockPulse_dyadicMidpoint`, `itoIntegral_walshVec_dyadicMidpoint` |
| [`LinearSystem.lean`](Papers/arxiv_2305_16678/LinearSystem.lean) | Sec. 4 Eqs. `\label{Laxman}`, `\label{Krishna}` | `itoIntegral_walshApprox_dyadicMidpoint`, `integral_walshVec_outer_T_mulVec`, `integral_walshVec_outer_T_mulVec_dyadicMidpoint`, `itoIntegral_walshVec_outer_T_mulVec_dyadicMidpoint`, `lsvfie_discretized_equiv_linearSystem`, `lsvfie_discretized_integral_equiv_linearSystem` |
| [`ErrorBounds.lean`](Papers/arxiv_2305_16678/ErrorBounds.lean) | Sec. 5 Thm 5.1 & Thm 5.2 | `theorem_5_1_dyadic_endpoint_counterexample`, `theorem_5_1_pointwise_of_mem_Ioo`, `theorem_5_1_ae`, `theorem_5_1_l2`, `theorem_5_1_stochastic`, `theorem_5_2_dyadic_endpoint_counterexample`, `theorem_5_2_pointwise_of_mem_Ioo`, `theorem_5_2_ae`, `theorem_5_2_l2`, `theorem_5_2_stochastic` |
| [`ConvergenceBounds.lean`](Papers/arxiv_2305_16678/ConvergenceBounds.lean) | Sec. 5 error decomposition, Itô slice & Fredholm–Volterra bounds | `sq_add_four_le`, `kernel_mul_error_sq_le`, `itoIntegral_sq_le_of_slice_bound`, `fredholm_integral_error_sq_le`, `volterra_integral_error_sq_le`, `expected_error_pointwise_ineq` |
| [`Convergence.lean`](Papers/arxiv_2305_16678/Convergence.lean) | Sec. 5 Thm 5.3 counterexample, Gronwall repairs, Volterra corollary, witness | `theorem_5_3_counterexample`, `theorem_5_3_repaired_interval`, `theorem_5_3_repaired`, `theorem_5_3_asymptotic`, `theorem_5_3_volterra`, `theorem_5_3_nonvacuity_witness` |
| [`Examples.lean`](Papers/arxiv_2305_16678/Examples.lean) | Sec. 6 Examples 1–2 formulations, bounds & zero-noise baselines | `example1K`, `example1K₁`, `example1K₂`, `example1FDet`, `example1F`, `example1SVFIE`, `example1_kernel_bounds`, `example1FDet_lipschitz`, `example1_det_exact_solution`, `example1_det_isSVFIESolution`, `example2K`, `example2K₁`, `example2K₂`, `example2FDet`, `example2F`, `example2SVFIE`, `example2_kernel_bounds`, `example2FDet_lipschitz`, `example2_det_exact_solution`, `example2_det_isSVFIESolution` |

- **Section 6 numerical experiments (`Examples.lean`)**: `Examples.lean` formalizes the exact
  mathematical formulations, kernel Lipschitz/supremum bounds, deterministic forcing Lipschitz
  bounds, and zero-noise exact baseline solutions (`x(t) = t²` with `s = 1` in Example 1, and
  `x(t) = cos(t)` in Example 2); Tables 1–2 and Figures 1–2 in Section 6 report Matlab 2013a
  numerical comparisons for those two systems.

## Formalization Notes

This document records mathematical statement discrepancies identified while formalizing
Prit Pritam Paikaray, Sanghamitra Beuria, and Nigam Chandra Parida, *Numerical Approximation of
Stochastic Volterra-Fredholm Integral Equation using Walsh Function* (`arXiv:2305.16678`,
`main.tex`), together with the corresponding counterexample theorems
and sharp repairs proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Lemma 3.3: Scaling Factor in the BPF Operational Matrix of Integration (`main.tex:204-206`)

- **Statement discrepancy**: Lemma 3.3 (`main.tex:204-206`) writes the deterministic Block Pulse
  operational matrix of integration as `P = (1 / h) M`, where `h = 1 / m` (`m = 2^k`) and `M` has
  `1` on the diagonal, `2` strictly above the diagonal, and `0` below. Because each subinterval has
  width `h`, integrating a constant basis function up to its midpoint gives width `h / 2` and up to
  later subintervals gives width `h`; the classical operational matrix is `P = (h / 2) M = (1 / (2 m)) M`.
- **Counterexample theorem (`Papers.arxiv_2305_16678.walshIntMatrixPaper_counterexample`,
  `OperationalMatrix.lean`)**: For `m = 2` (`k = 1`, `h = 1 / 2`) at the first dyadic midpoint
  `η₀ = 1 / 4`, the `0`-th entry of `Λ_paper W(η₀)` with `P = (1 / h) M` evaluates to `2`, whereas
  `∫₀^{1/4} w₀(s) ds = 1 / 4`.
- **Repaired formalization (`OperationalMatrix.lean`)**: Defining `bpfIntMatrix m` with prefactor
  `h / 2 = 1 / (2 m)` yields exact midpoint integration `∫₀^{η_j} Φ(s) ds = P Φ(η_j)`
  (`integral_bpfVec_dyadicMidpoint`), `∫₀^{η_j} W(s) ds = Λ W(η_j)` (`integral_walshVec_dyadicMidpoint`),
  and `∫₀^{η_j} f_m(s) ds = m Fᵀ P Φ(η_j)` (`integral_walshApprox_dyadicMidpoint`).

### 2. Theorems 5.1 & 5.2 (`\label{fin}`, `main.tex:287-304`): Dyadic Endpoints under `sgn(0) = 0`

- **Statement discrepancy**: Definition 2.1 (`main.tex:72-78`) defines `sgn(0) = 0`, so every
  Rademacher function `r_i` (`i ≥ 1`) vanishes at `t = 0` (and more generally `r_i(r / 2^k) = 0`
  whenever `i ≥ k`, while `r_i` need not vanish at `r / 2^k` for `1 ≤ i < k`). Consequently, every
  Walsh function `w_n` (`n ≥ 1`) vanishes at `t = 0` (`walsh_zero_eval_pos_order`), and for any
  `m = 2^k`, `f_m(0) = c₀ = ∫₀¹ f(s) ds` does not converge to `f(0)` as `h → 0` when `f` is
  non-constant. The same phenomenon occurs at `k_m(0, 0) = c₀₀`.
- **Counterexample theorems (`Papers.arxiv_2305_16678.theorem_5_1_dyadic_endpoint_counterexample`,
  `Papers.arxiv_2305_16678.theorem_5_2_dyadic_endpoint_counterexample`, `ErrorBounds.lean`)**:
  For the `1`-Lipschitz function `f(t) = t` (`f ∈ L²([0, 1))`) and kernel `k(s, t) = s`,
  `|f(0) - f_m(0)| = 1 / 2` and `|k(0, 0) - k_m(0, 0)| = 1 / 2` for every `k : ℕ`.
- **Repaired formalization (`ErrorBounds.lean`)**: Pointwise bounds `|f(t) - f_m(t)| ≤ C h` and
  `|k(x, y) - k_m(x, y)| ≤ √2 L h` hold on every open dyadic cell `(j / 2^k, (j + 1) / 2^k)` and
  `(a / 2^k, (a + 1) / 2^k) × (b / 2^k, (b + 1) / 2^k)` (`theorem_5_1_pointwise_of_mem_Ioo`,
  `theorem_5_2_pointwise_of_mem_Ioo`), hence almost everywhere (`theorem_5_1_ae`, `theorem_5_2_ae`),
  in `L²([0, 1))` / `L²([0, 1)²)` (`theorem_5_1_l2`, `theorem_5_2_l2`), and in `L²(P)` for
  stochastic processes (`theorem_5_1_stochastic`, `theorem_5_2_stochastic`).

### 3. Theorem 5.3 (`main.tex:331-485`): Fredholm Contraction Condition and Proof Integral Bounds

- **Statement and proof discrepancy**: Theorem 5.3 (`main.tex:331-337`) asserts
  `‖x(t) - x_m(t)‖₂² = O(h²)` solely under Lipschitz regularity and uniform boundedness of
  `x, k, k₁, k₂`, without any smallness condition on the Fredholm kernel `k`. Without a Fredholm
  contraction assumption, uniqueness and approximation convergence fail even for deterministic
  constant equations (`x(t) = ∫₀¹ x(s) ds`, where both `x = 1` and `x = 0` are solutions). In addition:
  1. The theorem statement (`main.tex:332`) references `\eqref{Eq:Ram}` (on `[0, 1)`), while the
     proof (`main.tex:347`) switches to `[α, β]`.
  2. Throughout `main.tex:388, 394, 402, 411, 422, 428, 434, 445-447`, the integrand error
     `|x(s) - x_m(s)|` is printed as `|x(t) - x_m(t)|`.
  3. Line `main.tex:421` writes `2 (β - α) (√2 L h σ)²` instead of `2 (β - α)² (√2 L h σ)²` from
     Cauchy–Schwarz on `[α, β]`, and line `main.tex:454-455` merges the fixed-interval Fredholm
     integral `∫_α^β` into the Volterra upper limit `∫₀ᵗ` before applying Gronwall's inequality.
- **Counterexample theorem (`Papers.arxiv_2305_16678.theorem_5_3_counterexample`,
  `Convergence.lean`)**: On the filtered Wiener space
  `(ℕ → C(unitInterval, ℝ), stdWienerInfinitePi, gluedWienerProcess)` with `f = 0`, `k = 1`,
  `k₁ = 0`, `k₂ = 0`, exact solution `x = 1`, and approximate solution `x_m = 0`, every Lipschitz
  and boundedness hypothesis holds (`C = L = L₁ = L₂ = 0`, `σ = ρ = 1`, `ρ₁ = ρ₂ = 0`), `x` solves
  `\label{Eq:Ram}`, `x_m` solves both the Walsh-approximated SVFIE and the algebraic system
  `\label{Krishna}`, yet `‖x(t) - x_m(t)‖₂² = 1` for every `t ∈ [0, 1)` and every `m = 2^k`.
- **Repaired formalization (`ConvergenceBounds.lean`, `Convergence.lean`)**:
  Under joint measurability, uniform `L²(P)`-boundedness of `x - x_m` on `[0, 1)`, Brownian Itô
  integrability, and the Fredholm–Volterra contraction condition
  `q := 14 (β - α)² (ρ + √2 L h)² exp(14 ((ρ₁ + √2 L₁ h)² + (ρ₂ + √2 L₂ h)²)) < 1`,
  closing the Fredholm integral after applying linear Gronwall iteration (`gronwall_linear_Ioc`)
  yields the explicit `O(h²)` mean-square bound `‖x(t) - x_m(t)‖₂² ≤ (R₁ / (1 - q)) exp(R_Volt t)`
  on `[α, β] ⊆ [0, 1]` (`theorem_5_3_repaired_interval`), on `[0, 1]` (`theorem_5_3_repaired`), and
  uniformly in `k` (`theorem_5_3_asymptotic`). In the pure-Volterra specialization (`k = 0`), `q = 0 < 1`
  holds unconditionally (`theorem_5_3_volterra`), and `theorem_5_3_nonvacuity_witness` confirms joint
  satisfiability of all hypotheses on a nontrivial Brownian motion with `x = 1 ≠ 0` and `k = 1/5 ≠ 0`.

### 4. Notational Conventions in Sections 2–4 and 6

- **Walsh coefficient vector normalization (`main.tex:114, 160, 171`)**: Equation `\label{Eq:2}`
  defines `F_i = ∫_{ih}^{(i+1)h} f(s) ds` (`bpfSubintVec`), so `f_m(t) = Fᵀ T_W W(t)`. The BPF
  integration displays at `main.tex:160, 171` write `Fᵀ P Φ(t)` and `Fᵀ P_S Φ(t)` with BPF
  cell-averages `m F`, corresponding to `m · Fᵀ P Φ(η_j)` and `m · Fᵀ P_S Φ(η_j)` in
  `integral_walshApprox_dyadicMidpoint` and `itoIntegral_walshApprox_dyadicMidpoint`. Similarly,
  `\label{Eq:2}` and `\label{Eq:3}` (`main.tex:108, 123`) write `f(t)` and `k(s, t)` for their
  `m`-term Walsh projections `f_m(t)` and `k_m(s, t)`.
- **Midpoint evaluation of `∫₀ᵗ Φ(τ) dB(τ) = P_S Φ(t)` (`main.tex:163`)**: Since `P_S Φ(t)` is
  piecewise constant on dyadic subintervals while the Itô integral is a continuous martingale, exact
  `P`-a.s. equality holds at the dyadic midpoints `t = η_j` (`itoIntegral_blockPulse_dyadicMidpoint`).
- **Missing transpose in `\label{Eq:Final1}` (`main.tex:276, 281`)**: Display `\label{Eq:Final1}`
  prints `(I - m K) Xᵀ` without the transpose on `K`, while the resulting system `\label{Krishna}`
  (`main.tex:281`) uses the transposed matrix `(I - m Kᵀ) X` proved in
  `lsvfie_discretized_equiv_linearSystem`.
- **Unbound parameter `s` in Example 1 (`main.tex:492`)**: The deterministic forcing `f(t)` prints
  `sin(s + t)` with `s` unbound; `Examples.lean` retains the parameter `s_param : ℝ` in
  `example1FDet` and proves that `s_param = 1` recovers the zero-noise exact solution `x(t) = t²`
  (`example1_det_exact_solution`).
