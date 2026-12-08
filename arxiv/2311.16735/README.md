# Estimates of size of cycle in a predator-prey system II (`arXiv:2311.16735v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Niklas L. P. Lundström and Gunnar J. Söderbacka, *Estimates of size of cycle in a predator-prey system II* (`arXiv:2311.16735v1`).

## Formalization Notes

The notes below record verified mathematical discrepancies found during Lean 4 formalization of `Estimates_II_2023_11_final.tex` (`arXiv:2311.16735v1`, strictly up to `\end{document}` at line 3209).

### 1. Lemma 1 / Lemma 3.1 (`th:minimal-lemma`, Eq. (3.1), lines 1059–1064)

- **Source location**: `Estimates_II_2023_11_final.tex` (`arXiv:2311.16735v1`), Lemma 1 / Lemma 3.1 (`th:minimal-lemma`), Eq. (3.1) (`eq:sminest`, lines 1059–1064).
- **Source statement**: For a trajectory $T^*$ starting at $(u, \lambda^*)$ with $u > h(\lambda^*)$ and $\lambda^* \le \lambda$, Eq. (3.1) states:
  $$\lambda^* \exp\!\left(-\frac{1}{m \lambda^*}(u - a - a \ln(u/a)) - 1\right) < s_u < \lambda^* \exp\!\left(-\frac{1}{m \lambda^*}(u - a - h(\lambda^*) \ln(u/a))\right).$$
- **Note**: In the proof (line 1095), the Lyapunov-like function $U_H(x, s) = \frac{1}{m}(x - H \ln x) + s - \lambda \ln s$ uses $\lambda$ rather than $\lambda^*$ as the logarithmic coefficient on $s$ so that its time derivative along the ODE simplifies to $U_H'(t) = (h(s) - H)(s - \lambda)$. Integrating from $s = \lambda^*$ to $s = s_u$ yields
  $$\frac{1}{m \lambda}(u - h(s_u) - H \ln(u / h(s_u))) = \ln(\lambda^* / s_u) - \frac{\lambda^* - s_u}{\lambda}.$$
  Consequently, the denominator in both exponents is $m\lambda$ rather than $m\lambda^*$, and the $-1$ offset in the lower bound comes from $(s_u - \lambda^*)/\lambda > -\lambda^*/\lambda$. When $\lambda^* = \lambda$ (the case used in Statements 2–3 and Theorem A), both forms are identical. When $\lambda^* < \lambda$, replacing $m\lambda$ by $m\lambda^*$ makes the upper bound exponentially too small and false.
- **Lean counterexample**: `Papers.arxiv_2311_16735.Params.counterexample_lemma3_1_unrepaired` in [Region23.lean](Papers/arxiv_2311_16735/Region23.lean) constructs `p` with `a = 1/20`, `λ = 1/20`, `m = 1` (satisfying `IsSmallParam`), `λ^* = 1/50 < λ`, and `u = 1/2 > h(λ^*)`, and proves that the forward ODE crossing `(p.forwardFlow lam_star u t₂).1` strictly violates the literal upper bound in Eq. (3.1).
- **Formalized statement**: `Papers.arxiv_2311_16735.Params.lemma3_1_smin_repaired` in [Region23.lean](Papers/arxiv_2311_16735/Region23.lean) proves the sharp corrected estimate with denominator `m * λ` and lower-bound offset `- lam_star / lam`:
  `lam_star * exp(-(u - a - a ln(u/a)) / (m λ) - λ^*/λ) < s_u < lam_star * exp(-(u - a - h(λ^*) ln(u/a)) / (m λ))`.
  Specialization at `λ^* = λ` (`sminLowerRepaired_self`) yields Statements 2–3 and Theorem A unchanged.

## Source & Attribution

- **Title**: *Estimates of size of cycle in a predator-prey system II*
- **Author(s)**: Niklas L. P. Lundström, Gunnar J. Söderbacka
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.16735 (`arXiv:2311.16735v1`); arXiv math.DS (2023-11-28)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Target source**: `Estimates_II_2023_11_final.tex` (`arXiv:2311.16735v1`, strictly up to `\end{document}` at line 3209).
- **Scope & boundary notes**:
  - Every mathematical definition, lemma, remark, Statements 1–4, and **Theorem A** (existence of a non-constant periodic positive solution under `(**)` plus universal two-sided extrema estimates for every periodic positive solution in the open positive quadrant) in the compiled paper is formalized. Informal heuristic canard motivation in Section 1.1 and numerical simulation plots in Sections 2.1, 3.1, and 4.1 contain no theorem statements.
  - Trajectory lemmas referencing system `(*)` (Eq. (1.1), whose standing assumption is `a, λ, m > 0` and `2λ + a < 1`) are stated on `Params`; in particular, `m > 0` is also required for `m^m` and `x^{M/m}` in Lemma 4.2 and for predator dynamics `x' = m(s - λ)x`, while standalone scalar functions (`etaHat1`, `etaHat2`, `x1Simp`, `barEta`) are defined for `m ≥ 0`.
  - Background uniqueness of the limit cycle (cited in the introduction from Cheng 1981) is not needed for Theorem A and is outside the paper's proofs; Theorem A is proved universally for every periodic positive solution in `(0, ∞)²`.
  - See `## Formalization Notes` for **Lemma 1 / Lemma 3.1** (`th:minimal-lemma`) in the off-diagonal case `λ^* < λ`; Theorem A uses `λ^* = λ`, where both bounds agree.

## Module Overview

- `Papers/arxiv_2311_16735/`: top-level public export module.
- `Papers/arxiv-2311.16735/System.lean`: Eqs. (1.1)–(1.3), Rosenzweig–MacArthur rescaling, global positive-quadrant flow, Regions 1–4, Lyapunov function `W_λ`, and `s_max > 1 - a - λ`.
- `Papers/arxiv-2311.16735/PhaseCrossings.lean`: phase-plane crossings across all four regions (`crossRegion1`–`crossRegion4`).
- `Papers/arxiv-2311.16735/CycleDecomposition.lean`: Jordan-curve decomposition of any periodic positive solution into a four-phase cycle `(t₀, t₁, t₂, t₃, t₄)`.
- `Papers/arxiv-2311.16735/Region1.lean`: Lemma 2.1, Remark 2.2 (including the `(a, λ) → (0, 0)` limit `m + 1 / 2`), Eq. (2.1), Lemma 2.3, unstable-manifold remark, and Statement 1.
- `Papers/arxiv-2311.16735/Region23.lean`: Amended Lemma 3.1, counterexample to the literal `λ^*` denominator for `λ^* < λ`, and Statements 2–3 (using `PaperLib/Analysis/SpecialFunctions/LotkaVolterraIntegral.lean` for Lemma 3.2).
- `Papers/arxiv-2311.16735/Region4Barrier.lean`: Lemma 4.4 (`le:lemma18`), Lemma 4.5 (`le:lemma20`), Lemma 4.6 (`le:lemma21`), and Region 4 Lyapunov barriers.
- `Papers/arxiv-2311.16735/Region4Monotonicity.lean`: Lemma 4.7 (`le:lemma19`), monotonicity of the `η`-functionals, and reduction to boundary parameters.
- `Papers/arxiv-2311.16735/Region4CaseBounds.lean`: Lemma 4.1 (`le:step1`), `etaHat1`/`etaHat2` estimates, and rigorous Taylor bounds.
- `Papers/arxiv-2311.16735/Region4Step2.lean`: Lemma 4.2 (`le:step2`), proving both finite-time crossing existence and the lower bound on `s₄` for all `0 < M ≤ s_γ < 1`.
- `Papers/arxiv-2311.16735/Region4Lemma43.lean`: Lemma 4.3 (`le:toppen`) Items (A)–(C) monotonicity and unimodality of `α₁, α₂, α₃` for both `etaHat1` and `etaHat2`.
- `Papers/arxiv-2311.16735/Region4Statement.lean`: Uniform bound `α(m) < 0.2` on `(0, ∞)` and Statement 4.
- `Papers/arxiv-2311.16735/Main.lean`: Poincaré return continuity via Grönwall's inequality, existence of a periodic positive solution under standard Lean axioms, Theorem A, and concrete parameter witnesses.

## Source Correspondence

| Source Item | Lean Identifier | Module | Status | Scope / Notes | Formalization note? | Axioms |
|---|---|---|---|---|---|---|
| Eqs. (1.1)–(1.3), `(*)`–`(**)` | `Params`, `Params.IsSmallParam`, `Params.ofRosenzweigMacArthur`, `Params.IsPeriodicPositiveSol` | `System.lean` | Exact | Global flow & invariance (`a, λ, m > 0`) | No | Standard |
| Theorem A | `Params.theoremA`, `Params.theoremA_of_isPeriodicPositiveSol`, `Params.exists_isPeriodicPositiveSol_of_isSmallParam` | `Main.lean` | Exact | Existence + universal bounds for every periodic orbit | No | Standard |
| Statement 1 | `Params.CycleCrossings.statement1`, `Params.statement1` | `Region1.lean` | Exact | `\check x < x_1 < \hat x` | No | Standard |
| Lemma 2.1 (`th:uppis`) | `Params.lemma2_1_uppis` | `Region1.lean` | Exact | Upper barrier via `U_H` / rational barrier | No | Standard |
| Remark 2.2 (`re:better`) & Eq. (2.1) | `Params.remark2_2_better`, `Params.xmaxUpperBetter_lt_xmaxUpper`, `Params.tendsto_xmaxUpperBetter_zero`, `Params.tendsto_xmaxUpper_zero`, `Params.xmaxSimple`, `Params.xmaxUpper_lt_xmaxSimple` | `Region1.lean` | Exact | Sharper upper bound, `(a, λ) → (0, 0)` limit `m + 1/2`, & linear bound | No | Standard |
| Lemma 2.3 (`le:lemma2`) & unstable manifold remark | `Params.lemma2_3_lower`, `Params.remark_unstable_manifold` | `Region1.lean` | Exact | Lower bound `xmaxLower` & `(1, 0)` unstable manifold bound | No | Standard |
| Lemma 1 / Lemma 3.1 (`th:minimal-lemma`) | `Params.lemma3_1_smin_repaired`, `Params.lemma3_1_xmin`, `Params.counterexample_lemma3_1_unrepaired` | `Region23.lean` | Repaired | Repaired `m λ` denominator; exact at `λ^* = λ` | Yes | Standard |
| Lemma 3.2 (`le:julelemma`) | `Real.lvRatio_chain_lt`, `Real.lvSubRoot_mul_bounds`, `Real.sub_mul_log_eq_bounds`, `Real.strictAntiOn_lvRatioApprox₁_mul`, `Real.strictAntiOn_lvRatioApprox₂_mul` | `LotkaVolterraIntegral.lean` (`PaperLib`) | Exact | Lotka–Volterra auxiliary integral bounds | No | Standard |
| Statements 2 & 3 | `Params.CycleCrossings.statement2`, `Params.CycleCrossings.statement3` | `Region23.lean` | Exact | `s_min` and `x_min` two-sided bounds | No | Standard |
| Lemma 4.1 (`le:step1`) | `Params.CycleCrossings.lemma4_1_step1` | `Region4CaseBounds.lean` | Exact | Region 4 `s = 0.7` entry bound `< \hat\eta_1, \hat\eta_2` | No | Standard |
| Lemma 4.2 (`le:step2`) | `Params.lemma4_2_step2`, `Params.exists_crossing_lemma4_2_step2` | `Region4Step2.lean` | Exact | Crossing existence & exit bound `s_4 > 1 - α(m)` for all `0 < M ≤ s_γ < 1` | No | Standard |
| Lemma 4.3 (`le:toppen`) & `α < 0.2` | `Params.alpha3_strictMonoOn`, `Params.alpha3_strictAntiOn`, `Params.alpha3_le_exp_exp_neg_one`, `Params.alpha1_etaHat1_small_anti`, `Params.alpha1_etaHat1_large_anti`, `Params.alpha2_etaHat1_small_mono`, `Params.alpha2_etaHat1_modal`, `Params.alpha1_etaHat2_small_anti`, `Params.alpha1_etaHat2_large_anti`, `Params.alpha2_etaHat2_small_mono`, `Params.alpha2_etaHat2_modal`, `Params.alphaProd_etaHat1_lt_one_fifth`, `Params.alphaProd_etaHat2_lt_one_fifth` | `Region4Lemma43.lean`, `Region4Statement.lean` | Exact | Items (A)–(C) for both `etaHat1` & `etaHat2` + 9-interval check | No | Standard |
| Lemma 4.4 (`le:lemma18`) | `Params.lemma4_4_crossing` | `Region4Barrier.lean` | Exact | Region 4 crossing at `s_γ` under `η < (1 - k) h(s_γ)` | No | Standard |
| Lemma 4.5 (`le:lemma20`) | `Params.lemma4_5_barrier_lt`, `Params.lemma4_5_reg4B_lt` | `Region4Barrier.lean` | Exact | Lower/upper barrier estimates via `B(s)` | No | Standard |
| Lemma 4.6 (`le:lemma21`) | `Params.lemma4_6_exit` | `Region4Barrier.lean` | Exact | Barrier exit crossing before `x = (1 - k) h(s)` | No | Standard |
| Lemma 4.7 (`le:lemma19`) | `Params.lemma4_7_barEta_mono`, `Params.barEta_mono_box`, `Params.etaHat1_lt` | `Region4Monotonicity.lean`, `Region4CaseBounds.lean` | Exact | Monotonicity in `(a, λ)` & explicit `η` bounds | No | Standard |
| Statement 4 | `Params.CycleCrossings.statement4` | `Region4Statement.lean` | Exact | Return `0.8 < s_4 < 1` under `IsSmallParam` | No | Standard |
