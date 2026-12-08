# Formalization of `arXiv:2303.03016v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Viacheslav V. Saenko, *"The calculation of the probability density of a strictly stable law at large $X$"*, `arXiv:2303.03016v1` (`https://arxiv.org/abs/2303.03016`, `math.PR`, submitted 2023-03-06).

Every definition, property, lemma, theorem, corollary, and remark in the compiled LaTeX source (`pdf_x2inf_eng.tex`) is formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers inside `namespace Papers.arxiv_2303_03016`, with all proofs verified under standard Lean axioms. Where literal statements in the source fail for specific boundary regimes or asymptotic rates, this formalization proves explicit counterexamples alongside sharp repaired versions that support all main theorems.

## Source & Attribution

- **Title:** The calculation of the probability density of a strictly stable law at large $X$
- **Author:** Viacheslav V. Saenko
- **Copyright:** © 2023 the author(s)
- **Source:** `arXiv:2303.03016v1` — https://arxiv.org/abs/2303.03016
- **License:** CC BY 4.0 — https://creativecommons.org/licenses/by/4.0/ ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer:** Provided as-is without warranties and without limitation of liability per CC BY 4.0 Section 5.
- **Adaptation:** AI-generated Lean 4 formalization translating and formalizing the mathematical definitions, statements, and proofs into Lean 4. No endorsement by the original author is implied.

## Module Overview

- **Public umbrella:** [`Papers/arxiv_2303_03016/`](Papers/arxiv_2303_03016/)
- **Reusable library extraction:** `PaperLib/Analysis/SpecialFunctions/GammaRotatedIntegral.lean` — Bateman rotated Gamma integrals on open sectors (`-π/2 < β < π/2`, `Re γ > 0`) and critical imaginary rays (`β = ±π/2`, `0 < Re γ < 1`).
- **Paper modules (`Papers/arxiv_2303_03016/`):**
  - `Defs.lean` — Parameterization C characteristic function (`eq:CF_formC`), identification with `TauCeti.Probability.stableMeasure` (including Cauchy `α = 1` and Gaussian `α = 2, θ = 0` specializations), Fourier-inversion density `stdStableDensity`, contour integrands, and power-series partial sums (`eq:g_NInf`, `eq:R_NInf`).
  - `Inversion.lean` — `L¹` integrability of the characteristic function, density characterization, Property `\ref{prop:Inversion}` (`eq:InversionFormula`), Appendix Lemma `\ref{lem:Inverse}` (`eq:InverseFormula`), and arc majorization (`eq:I_GammaR`).
  - `ArcBounds.lean` — Lemma `\ref{lem:I_GammaR}` (Cases 1–6), Item 3 counterexample, and sharp repairs for `1 < α ≤ 2`.
  - `CauchyCase.lean` — Appendix Theorem `\ref{theorem:SSL_pdf}` Item 3 (`eq:g(x)_a=1` and Dirac endpoints `θ = ±1`), Schaum's multiple-angle sine formula, exact `n`-th derivatives of `(y² + 2 y cos φ + 1)⁻¹`, and Remark `\ref{remark:pdf_a1}` (`|x| > 1`).
  - `ContourDeformation.lean` — Lemma `\ref{lem:LoopInt}` (`eq:loopInt_eq`, Items 1–3), rotated-ray density formulas (`eq:pdfExpan_tmp1`, `eq:varphi0`), and counterexamples for Items 4–5.
  - `PowerSeriesExpansion.lean` — Complex exponential Taylor remainder bound on `Re w ≤ 0`, uniform-in-`x` remainder estimates across `0 < α < 1`, `α = 1`, and `1 < α ≤ 2`, Theorem `\ref{theor:pdfExpansion}` (`cobounded ℝ` asymptotic and `paperRemainderBound` estimates), and counterexample to universal `x > 0` validity of `eq:R_NInf`.
  - `ZolotarevIntegral.lean` — Appendix Theorem `\ref{theorem:SSL_pdf}` Item 2 (`g(0, α, θ)`) and Item 1 (Zolotarev integral `eq:g(x)_int` with `eq:U_func`), plus positivity of `stdStableDensity`.
  - `ConvergenceAndThreshold.lean` — Stirling root and remainder limits (`eq:RN_term`, `eq:lim_RN`), Corollary `\ref{corol:pdfCoverg}` (all three `α` regimes, the `x ≠ 0` domain guard / `x → 0` pole behavior, and extremal-asymmetry behavior), threshold coordinates `x_ε^N` (`eq:x_eps_eq`, `eq:x_eps_pdf_lim`) and explicit `x_{ε,1}^N`, plus non-vacuity witnesses.

## Formalization Notes

All main theorems of the paper are proved under their valid hypotheses (`theor:pdfExpansion`, `corol:pdfCoverg`, `theorem:SSL_pdf`, `lem:Inverse`, `prop:Inversion`, `remark:pdf_a1`, and threshold coordinates); no downstream theorems are omitted. Numerical plots and empirical error curves (`fig:fig_a07`, `fig:fig_a1`, `fig:fig_a13`, `fig:pdfIntegrand`, `fig:pdf_x2inf`) are outside formal theorem claims.

1. **Lemma `\ref{lem:I_GammaR}`, Item 3 (`pdf_x2inf_eng.tex:72-73, 150-156`, `arXiv:2303.03016v1`):**
   - Literally claims `I(Γ_R) → 0` for `1 < α ≤ 2` whenever `R → ∞, x → ∞, R / x → ∞` on `[-π/(2α) - π/2*θ + ε, π/(2α) - π/2*θ]`.
   - Negated by `Papers.arxiv_2303_03016.not_tendsto_arcIntegral_item3_counterexample` (`ArcBounds.lean`, taking `α = 2, θ = 0, ε = π/12, x_n = (n+1)^2, R_n = (n+1)^3`, where `‖I(Γ_R)‖ → ∞` by `tendsto_norm_arcIntegral_item3_counterexample`).
   - Sharp repairs (`tendsto_arcIntegral_item3_nonneg`, `tendsto_arcIntegral_item3_rpow_growth`, `tendsto_arcIntegral_item3_fixed_x`) prove `I(Γ_R) → 0` on `φ ≥ 0`, under `(R/x)^α / R → ∞`, or for fixed `x > 0`.

2. **Lemma `\ref{lem:LoopInt}`, Items 4–5 (`pdf_x2inf_eng.tex:283-284`, `arXiv:2303.03016v1`):**
   - Literally claims `eq:loopInt_eq` holds on `0 + ε ≤ φ ≤ π - ε` (`τ/x ≈ 1`) and `0 ≤ φ ≤ π` (`τ/x → 0`) for all `0 < α ≤ 2`.
   - Negated by `Papers.arxiv_2303_03016.not_integrableOn_loopInt_rhs_gt_one` (`1 < α ≤ 2`, `φ = π/2 - π/2*θ`), `Papers.arxiv_2303_03016.not_integrableOn_loopInt_rhs_pi_one` (`α = 1`, `φ = π`), `Papers.arxiv_2303_03016.not_tendsto_loopInt_rhs_two_zero` (`α = 2, θ = 0, φ = π/2`, improper integral diverges), and `Papers.arxiv_2303_03016.loopInt_ne_at_two_zero_pi` (`α = 2, θ = 0, φ = π`, both integrals converge on `(0, ∞)` yet are unequal).
   - Fixed-`x` Items 1–3 (`loopInt_eq_item1`, `loopInt_eq_item2_of_le`, `loopInt_eq_item2_of_gt`, `loopInt_eq_item3`) suffice for `theor:pdfExpansion` and `theorem:SSL_pdf`.

3. **Theorem `\ref{theor:pdfExpansion}` remainder bound `\ref{eq:R_NInf}` for all `x > 0` (`pdf_x2inf_eng.tex:371-374, 439-440`, `arXiv:2303.03016v1`):**
   - The statement displays `eq:R_NInf` for `x > 0` (and uses it unconditionally for `|x| ≥ x_ε^N`).
   - Negated as a universal bound for all `x > 0` by `Papers.arxiv_2303_03016.not_forall_pos_abs_sub_le_paperRemainderBound` (`PowerSeriesExpansion.lean`, witness `paperRemainderBound_lt_abs_sub_at_one_witness` at `α = 1, θ = 99/100, x = 101/100, N = 1`) and `Papers.arxiv_2303_03016.not_forall_thresholdCoord_abs_sub_le` (`ConvergenceAndThreshold.lean`).
   - Proved eventually as `|x| → ∞` (`cobounded ℝ`) in `eventually_abs_sub_stableSeriesPartial_le_paperRemainderBound` and `eventually_abs_sub_le_eps_of_thresholdCoord_le`.

4. **Corollary `\ref{corol:pdfCoverg}` and `\ref{eq:lim_RN}` (`pdf_x2inf_eng.tex:467-478, 518-520`, `arXiv:2303.03016v1`):**
   - **Item 1 (`x ≠ 0` domain guard, `pdf_x2inf_eng.tex:467-470, 535-539`):** Combines the `x > 0` and `x < 0` expansions into `|x| ^ (-(α n + 1))` "for all `x`" without explicitly stating the domain guard `x ≠ 0`, even though `|x| ^ (-(α n + 1))` has a pole (is singular/undefined) at `x = 0`. For `0 < α ≤ 1` and `|θ| < 1`, the `n = 1` term diverges to `+∞` as `x → 0` along `x ≠ 0` (`Papers.arxiv_2303_03016.tendsto_stableSeriesTerm_one_nhdsNE_zero`, `Papers.arxiv_2303_03016.tendsto_stableSeriesPartial_two_nhdsNE_zero`), whereas `stdStableDensity α θ 0` is finite (`stdStableDensity_zero_eq`). The formalization enforces `x ≠ 0` (`summable_stableSeriesTerm_of_lt_one`, `tendsto_stableSeriesPartial_of_lt_one`, `hasSum_stableSeriesTerm_of_lt_one`).
   - **Item 3 convergence wording and extremal case (`pdf_x2inf_eng.tex:475-478`):** Literally writes "the series (`eq:g_NInf`) is convergent at `N → ∞`" (a wording slip for "divergent", as proved at line 552); negated by `Papers.arxiv_2303_03016.not_forall_one_lt_summable` and `Papers.arxiv_2303_03016.not_summable_stableSeriesTerm_of_one_lt`. At the extremal asymmetry `thetaStar θ x = 2 / α - 1` (including `α = 2, θ = 0`, for `x ≠ 0`), every series term vanishes identically while `stdStableDensity α θ x > 0` (`Papers.arxiv_2303_03016.not_tendsto_stableSeriesPartial_extremal`, `Papers.arxiv_2303_03016.not_tendsto_stableSeriesPartial_gaussian`).
   - **Remainder limit `\ref{eq:lim_RN}` at `α = 1, x = 1` (`pdf_x2inf_eng.tex:518-520`):** Dropping `(α N)^α` in the second Stirling term gives `2 / π`; in fact `paperRemainderBound 1 1 N = (N + 2) / π → ∞` (`Papers.arxiv_2303_03016.paperRemainderBound_one_one`, `Papers.arxiv_2303_03016.not_tendsto_paperRemainderBound_one_one_two_div_pi`).

5. **Minor display typos:**
   - `pdf_x2inf_eng.tex:58`: `g^+(z, α, θ)` omits `i` in `exp{-i (π/2) α θ}`; all subsequent equations use the intended imaginary factor.
   - `pdf_x2inf_eng.tex:116`: `\frac{\pi}{\theta}` appears for `\frac{\pi}{2}\theta`.
   - `pdf_x2inf_eng.tex:663`: evaluates at `x = 0` (meaning `y = 0`) with `(1 - θ)` (meaning `(1 + θ)`).
   - `pdf_x2inf_eng.tex:840-848`: Lemma `\ref{lem:Inverse}` requires non-degenerate `(α, θ) ≠ (1, ±1)` for density representations (since `(1, ±1)` gives Dirac masses at `±1`, noted as `x ± 1` at line 873).
