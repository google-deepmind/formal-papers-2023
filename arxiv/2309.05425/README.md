# Formalization of `arXiv:2309.05425v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Y. V. Semenova and S. G. Solodky, *On optimal recovering high order partial derivatives of bivariate functions*, `arXiv:2309.05425v1` (`Leg_r,0__Ver6.tex`).

## Formalization Notes

All items below refer to compiled text in `Leg_r,0__Ver6.tex` (`arXiv:2309.05425v1`).

### 1. Theorem 5.1 (`\label{Th5.1}`, L1098–1105) — omitted `r ≤ N` hypothesis

- **Source statement (`arXiv:2309.05425v1`, L1098–1105)**: Assumes `1 ≤ s < ∞`, `\mu_1 > 2r - 1/s + 3/2`, `1 ≤ p ≤ ∞`, and `N ≥ (\delta / \widetilde{c})^{-1/(\mu_1 + 1/s - 1/p)}`, and concludes `R^{(r,0)}_{N,\delta}(L^{\overline{\mu}}_{s,2}, C, \ell_p) ≥ (\overline{c}/2) N^{-\mu_1 + 2r - 1/s + 3/2}`.
- **Note**: In the proof construction (`f_1`, L981–999), the benchmark frequency set is drawn from `N + r ≤ k ≤ 3N + r`, and the norm bound `k^{s\mu_1} ≤ 4^{s\mu_1} N^{s\mu_1}` (L999–1000) implicitly uses `3N + r ≤ 4N`, i.e., `r ≤ N`. Without `r ≤ N`, for large `δ` (or small `N` satisfying the stated threshold) the stated inequality can fail when `1 ≤ N < r`: if `r` is sufficiently large relative to `N = 1`, every function in the smoothness unit ball has `‖f^{(r,0)}‖_C` strictly below `(\overline{c}/2) N^{-\mu_1 + 2r - 1/s + 3/2}`, so the trivial zero algorithm on the empty domain has worst-case error strictly smaller than the claimed lower bound.
- **Counterexample**: `Papers.arxiv_2309_05425.not_th5_1_without_r_le_N` in `Papers/arxiv_2309_05425/GalerkinCounterexamples.lean` proves that at `r = 5`, `N = 1`, `s = 2`, `\mu_1 = \mu_2 = 400`, `p = 2`, and `\delta = 1/2`, all stated hypotheses of Theorem 5.1 hold while `minGalerkinRadiusC 5 1 (1 / 2) 2 400 400 2 < ENNReal.ofReal ((overlineC 5 2 400 / 2) * (1 : ℝ) ^ (-400 + 2 * 5 - 1 / 2 + 3 / 2))`.
- **Amended formalization**: `Papers.arxiv_2309_05425.le_minGalerkinRadiusC_of_le` in `Papers/arxiv_2309_05425/GalerkinLowerBounds.lean` adds the explicit hypothesis `hrN : r ≤ N`. The asymptotic transfer `le_minGalerkinRadiusC_of_asymptotic_N` and the optimality results in Theorem 5.2 remain unaffected for sufficiently small `δ`, since `N ≍ δ^{-1/\beta}` enforces `r ≤ N`.

### 2. Theorem 5.3 (`\label{Th5.4}`, L1165–1172) — omitted `r ≤ N` hypothesis

- **Source statement (`arXiv:2309.05425v1`, L1165–1172)**: Assumes `1 ≤ s < ∞`, `\mu_1 > 2r - 1/s + 1/2`, `1 ≤ p ≤ ∞`, and `N ≥ (\delta / \widetilde{c})^{-1/(\mu_1 + 1/s - 1/p)}`, and concludes `R^{(r,0)}_{N,\delta}(L^{\overline{\mu}}_{s,2}, L_2, \ell_p) ≥ \overline{\overline{c}} N^{-\mu_1 + 2r - 1/s + 1/2}`.
- **Note**: As in Theorem 5.1, the proof (L1176–1248) relies on the `f_1, f_2` construction using `k ≤ 3N + r ≤ 4N` (requiring `r ≤ N`) as well as `1 ≤ N / 2` when `2 ≤ r`. Without `r ≤ N`, at `N = 1 < r` and sufficiently large `r`, the norm `‖f^{(r,0)}‖_{L_2}` on the smoothness unit ball is smaller than `\overline{\overline{c}} N^{-\mu_1 + 2r - 1/s + 1/2}`.
- **Counterexample**: `Papers.arxiv_2309_05425.not_th5_4_without_r_le_N` in `Papers/arxiv_2309_05425/GalerkinCounterexamples.lean` proves that at `r = 5`, `N = 1`, `s = 2`, `\mu_1 = \mu_2 = 400`, `p = 2`, and `\delta = 1/2`, all stated hypotheses of Theorem 5.3 hold while `minGalerkinRadiusL2 5 1 (1 / 2) 2 400 400 2 < ENNReal.ofReal (overlineC2 5 2 400 * (1 : ℝ) ^ (-400 + 2 * 5 - 1 / 2 + 1 / 2))`.
- **Amended formalization**: `Papers.arxiv_2309_05425.le_minGalerkinRadiusL2_of_le` in `Papers/arxiv_2309_05425/GalerkinLowerBounds.lean` adds `hrN : r ≤ N`. The asymptotic transfer `le_minGalerkinRadiusL2_of_asymptotic_N` and Theorems 5.4–5.5 hold for sufficiently small `δ`.

## Source & Attribution

- **Title**: *On optimal recovering high order partial derivatives of bivariate functions*
- **Author(s)**: Y. V. Semenova, S. G. Solodky
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.05425 (`arXiv:2309.05425v1`); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: All compiled definitions, lemmas, propositions, theorems, corollaries, and Remark 4.5 across Sections 1–5 of `Leg_r,0__Ver6.tex` (`arXiv:2309.05425v1`) are formalized on canonical spaces (`PaperLib.Analysis.SpecialFunctions.SphericalHarmonics.Legendre`, `TauCeti.Analysis.InnerProductSpace.PolynomialCompleteness`, `TauCeti.Analysis.InnerProductSpace.L2.Pi`, `TauCeti.Analysis.MeanInequalities`, Mathlib `Lp` and `ContinuousMap` spaces).
- **Section 5 hypothesis repair**: Theorems 5.1 and 5.3 omit the range condition `r ≤ N` in `arXiv:2309.05425v1`; the amended theorems `le_minGalerkinRadiusC_of_le` and `le_minGalerkinRadiusL2_of_le` include `r ≤ N`, accompanied by compiling counterexamples for `1 ≤ N < r` (`not_th5_1_without_r_le_N` and `not_th5_4_without_r_le_N`; see `## Formalization Notes`). Theorems 5.2, 5.4, 5.5, 5.6, 5.7, and 5.8 hold for small `δ` because their asymptotic budgets `N ≍ δ^(-1/β)` and `N ≍ δ^(-1/β) log(1/δ)` enforce `r ≤ N`.
- **Section 6 boundary**: Section 6 (*Computational experiments*, Tables 1–3 and Figures `\label{Fig2}`–`\label{Fig3}`, whose `.eps` figure files are absent from the source distribution) presents MATLAB numerical experiments with zero mathematical theorems, propositions, lemmas, or corollaries, and is outside the formal scope.

## Module Map

All declarations live strictly in `namespace Papers.arxiv_2309_05425` under `Papers/arxiv_2309_05425/`.

| Module | Mathematical Content & Source Correspondence |
|:--- |:--- |
| `LegendrePoly.lean` | Function spaces `L2Interval`, `L2Square`, `ContinuousSquare`, embedding `toL2SquareCLM`, orthonormal Legendre polynomials `legendreON`, Rodrigues formula (`legendreON_eq_rodrigues`), boundary derivative formulas at `t = 1`. |
| `LegendreBasis.lean` | 1D/2D orthonormal Hilbert bases `legendreIntervalBasis` and `legendreSquareBasis`, Fourier–Legendre coefficients `flCoeff`, Parseval identity, coordinate-swap linear isometries `swapL2Square` and `swapContinuousSquare`. |
| `MullerFormula.lean` | Iterated Müller formula: `mullerCoeff`, closed-form product formula, polynomial upper bounds, benchmark lower bounds, and uniform bounds on `[-1, 1]`. |
| `DiscreteEstimates.lean` | Positive floor weights `underlineNat`, extended reciprocal exponent `invExponent`, finite power-sum integral comparisons, and infinite tail `p`-series bounds. |
| `HyperbolicCross.lean` | Hyperbolic cross domains `hyperbolicCross` (`\Gamma_{n,\gamma}`) and `hyperbolicCrossY` (`\Gamma_{n,\gamma}^{(0,r)}`), cardinality bounds for `γ > 1` and `γ = 1`, finite/infinite Hölder and `\ell^p \hookrightarrow \ell^q` inequalities. |
| `SmoothnessClass.lean` | Sequence space `SeqLp`, `\ell_p` perturbation condition `IsPerturbedCoeff`, anisotropic smoothness class `MemSmoothnessClass`, norm `smoothnessNorm`, slice norms, and master `k`-tail Hölder estimate. |
| `TruncationOp.lean` | Legendre derivative tensors, partial derivative series `partialDerivL2` and `partialDerivC`, `(0, r)` counterparts, `galerkinInfo`, and truncation operators `truncationHC_L2`, `truncationHC_C`, `truncationHCY_*`. |
| `GalerkinInfo.lean` | IBC worst-case errors `algoErrorL2`, `algoErrorC`, `algoErrorYL2`, `algoErrorYC`, minimal Galerkin information radii `minGalerkinRadius*` (including equivalence `minGalerkinRadius*_eq_iInf_ge` with restricting `Ω` to `[r, ∞) × [0, ∞)` / `[0, ∞) × [r, ∞)`), two-point lower-bound reductions, and `(0, r)` coordinate-swap symmetry. |
| `L2Approximation.lean` | Section 3 row-wise `L²(Q)` convergence of `f^{(r,0)}`, remainder decomposition `\Delta_1 + \Delta_2`, Lemma 3.1, and Lemma 3.2. |
| `L2ErrorBounds.lean` | Section 3 Lemma 3.3, Theorem 3.4, Corollary 3.5, Theorem 3.6, Corollary 3.7, Remark 4.5 `L²` case, and non-vacuity witness. |
| `UniformErrorBounds.lean` | Section 4 `C(Q)` convergence of `f^{(r,0)}`, Lemma 4.1, Lemma 4.2, Theorem 4.3, Corollary 4.4, Remark 4.5 `C` case, and non-vacuity witness. |
| `GalerkinLowerBounds.lean` | Section 5 benchmark constants `cTilde`, `overlineC`, `overlineC2`, amended Theorems 5.1 and 5.3 with `r ≤ N`, and asymptotic lower-bound transfers. |
| `GalerkinOptimality.lean` | Section 5 order-optimality Theorems 5.2, 5.4, 5.5, `(0, r)` counterparts 5.6–5.8, and joint non-vacuity witness. |
| `GalerkinCounterexamples.lean` | Explicit compiling counterexamples (`not_th5_1_without_r_le_N`, `not_th5_4_without_r_le_N`) demonstrating necessity of `r ≤ N` in Theorems 5.1 and 5.3. |
