# Sharp Convergence Rates for Matching Pursuit (`arXiv:2307.07679v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jason M. Klusowski and Jonathan W. Siegel, *"Sharp Convergence Rates for Matching Pursuit"* (`arXiv:2307.07679v3`).

## Formalization Notes

The following minor statement discrepancies and typographical slips were identified in the compiled LaTeX source `matching-pursuit.tex` (`arXiv:2307.07679v3`) during formalization:

1. **Omitted infinite-dimensionality and nonvanishing hypotheses in Theorem 1 (`matching-pursuit.tex:264–269`)**
   - **Source text**: States that for every `α > γ / (2(2 + γ))`, there exist a dictionary `𝔻 ⊂ H` and a function `f ∈ 𝒦₁(𝔻)` satisfying `‖f - f_n‖ ≥ C ‖f‖_{𝒦₁(𝔻)} n^{-α}`, without assuming `¬ FiniteDimensional ℝ H` (the construction later fixes `H = ℓ²` in Section 2.1, line 281) or `f ≠ 0` (at `f = 0`, `‖0‖_{𝒦₁(𝔻)} = 0`, so the inequality reduces to `0 ≥ 0`).
   - **Counterexample and formalization**: In every finite-dimensional real inner product space `H`, for every symmetric unit dictionary `𝔻 ⊆ H` and every nonzero `f ∈ 𝒦₁(𝔻)`, pure greedy iterates decay exponentially and admit no polynomial lower bound `‖f - f_n‖ ≥ C ‖f‖_{𝒦₁(𝔻)} n^{-α}` for any `C > 0` and `α : ℝ`. This is proved in `Papers.arxiv_2307_07679.main_theorem_finiteDim_obstruction` (using `InnerProductSpace.not_pureGreedy_rpow_lower_bound_of_finiteDimensional`), and an explicit two-dimensional counterexample on `H = EuclideanSpace ℝ (Fin 2)` with the signed orthonormal basis dictionary `InnerProductSpace.finTwoOrthoDict` and `f = e₀ + (1/2) e₁` (whose greedy iterates vanish identically for `n ≥ 2`) is verified in `Papers.arxiv_2307_07679.main_theorem_finiteDim_counterexample`.
   - **Formalization repair**: `Papers.arxiv_2307_07679.main_theorem` includes the hypothesis `(hinf : ¬ FiniteDimensional ℝ H)` and explicitly witnesses `f ≠ 0` and `0 < ‖f‖_{𝒦₁(𝔻)}`. Joint satisfiability of all hypotheses on `SeqL2 = ℓ²(ℕ)` is verified in `Papers.arxiv_2307_07679.main_theorem_nonvacuity`.

2. **Parameter name mismatch in Proposition 1 (`matching-pursuit.tex:358`)**
   - **Source text**: Concludes `"for sufficiently large N, M > 1 and sufficiently small ε > 0"`, referencing an undefined integer `M` rather than the parameter `K > 1` introduced at line 301 and used in `n ≥ K`.
   - **Formalization**: `Papers.arxiv_2307_07679.first_part_main_proposition` states the existence thresholds over `K` (`∃ K₀ ≥ 2, ∀ K ≥ K₀, ...`) and `N` (`∃ N₀ > K, ∀ N ≥ N₀, ...`).

3. **Duplicated factor in Equation (31) (`matching-pursuit.tex:500`)**
   - **Source text**: Line 500 writes `q_n = \sqrt{1 - 2β} n^{β - 1} (1 - 2β) n^{-2 + 2β} (1 + c'/n + O(n^{-2}))`, repeating the `(1 - 2β) n^{-2 + 2β}` factor from line 496 (`q_n^2`).
   - **Counterexample and formalization**: The literal displayed formula fails for every `β < 1/2` and every `c' : ℝ`, as refuted in `Papers.arxiv_2307_07679.qParam_asymptotics_typo_counterexample`. The intended expansion `q_n = \sqrt{1 - 2β} n^{β - 1} (1 + c'/n + O(n^{-2}))` (used in lines 505–524) is proved in `Papers.arxiv_2307_07679.qParam_asymptotics`.

4. **Index and omitted `1 +` slips in the proof of Proposition 4 (`matching-pursuit.tex:711, 842, 846, 854, 858, 863`)**
   - **Source text**: Line 711 writes `\lim_{n → ∞} α_{n+1} / α_n = 1 + o(n^{-1})` to abbreviate `α_{n+1} / α_n = 1 + o(n^{-1})`; line 842 prints `\langle h_n, e_k \rangle` instead of `\langle h_{n+1}, e_k \rangle`; line 846 writes `+\sum_{k=1}^{n-1} \langle r_{n-1}, e_k \rangle [\phi(k/n) - \phi(k/(n+1))]` with the sign flipped relative to lines 850 and 854 (`\phi(k/(n+1)) - \phi(k/n)`); and lines 854, 858, and 863 omit the leading `1 +` inside `(1 + \int_x^1 \phi(z)/z\,dz)` from Equation (40).
   - **Formalization**: All intermediate identities are proved directly with exact indices and the full `(1 + \int_x^1 \phi(z)/z\,dz)` term in `Papers/arxiv-2307.07679/BarAlpha.lean`, establishing `Papers.arxiv_2307_07679.alphaSeq_ratio_asymptotics` and `Papers.arxiv_2307_07679.bar_alpha_lemma`.

5. **Simplified left-hand side in Equation (65) (`matching-pursuit.tex:1201–1202`)**
   - **Source text**: Evaluates Equation (62) at `τ = τ^* = ((1 - 2β)/(1 - β)^2)^{1/β}` and writes `β (1 - β)^{1/β} < 1` on line 1202, whereas substituting `τ = τ^*` into Equation (62) gives `-(1 - β)^{1/β} > -1`, i.e., `(1 - β)^{1/β} < 1`.
   - **Formalization**: Both `(1 - β)^{1/β} < 1` (`Papers.arxiv_2307_07679.one_sub_rpow_inv_lt_one`) and `β (1 - β)^{1/β} < 1` (`Papers.arxiv_2307_07679.beta_mul_one_sub_rpow_lt_one`) hold for all `β ∈ (0, 1/2)`, alongside the exact evaluation `Papers.arxiv_2307_07679.paramCond2LHS_tauStar`.

## Source & Attribution

- **Title**: *Sharp Convergence Rates for Matching Pursuit*
- **Author(s)**: Jason M. Klusowski, Jonathan W. Siegel
- **Copyright**: Copyright © 2023 Jason M. Klusowski, Jonathan W. Siegel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07679 (`arXiv:2307.07679v3`); DOI: https://doi.org/10.1109/tit.2025.3564227; *IEEE Transactions on Information Theory* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every result in this formalization—including all propositions, lemmas, the fixed-point existence proof for the nonlinear integral equation (Section 5, replacing the paper's numerical check `f_3 > 0` and contraction estimate `R_G < 1` with purely analytical proofs), and the main convergence lower bound `Papers.arxiv_2307_07679.main_theorem`—is proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatizations.

The literal statement of Theorem 1 in `matching-pursuit.tex` (lines 264–269) omits the infinite-dimensionality hypothesis on the ambient real Hilbert space `H` (specified as `H = ℓ²` in Section 2.1, line 281) and omits `f ≠ 0`. In finite dimensions, matching pursuit decays exponentially for nonzero elements of the variation space and cannot admit any polynomial lower bound (`main_theorem_finiteDim_obstruction`, `main_theorem_finiteDim_counterexample`). The formalized theorem `main_theorem` explicitly takes `(hinf : ¬ FiniteDimensional ℝ H)` and witnesses `f ≠ 0` with `0 < ‖f‖_{𝒦₁(𝔻)}`; see `## Formalization Notes` for all compiled-source discrepancies.

## Module Map

- **`PaperLib.Analysis.InnerProductSpace.HilbertDictionary`** (`PaperLib/Analysis/InnerProductSpace/HilbertDictionary.lean`): General theory of symmetric unit-vector dictionaries (`IsSymmetricUnitDictionary`), variation balls and norms (`variationBall`, `MemVariationSpace`, `variationNorm`), greedy maximization/minimization and matching pursuit realizations (`IsGreedyMaxAtom`, `IsGreedyMinAtom`, `IsPureGreedyShrinkageRealization`, `IsPureGreedyRealization`, `IsResidualPureGreedyRealization`), isometric invariance, strict-gap uniqueness, finite-dimensional exponential decay obstruction, infinite-dimensional `ℓ²(ℕ)` embeddings, and benchmark witnesses on `EuclideanSpace ℝ (Fin 2)`.
- **`Papers/arxiv_2307_07679/`**: Root umbrella exporting all 14 paper modules below.
- **`Papers.arxiv_2307_07679.Equations`** (`Papers/arxiv-2307.07679/Equations.lean`): Sil'nichenko nonlinear equations (`silnichenkoShrinkageEq`, `silnichenkoEq`), coordinate maps, strict convexity and uniqueness of `β*` and `γ*`, and parameter inequalities near `τ*(β)`.
- **`Papers.arxiv_2307_07679.ParamAsymptotics`** (`Papers/arxiv-2307.07679/ParamAsymptotics.lean`): Step-parameter asymptotics for `q_n`, `γ_n`, consecutive quotients, inductive factors, and refutation of the duplicated-factor typo in Equation (31).
- **`Papers.arxiv_2307_07679.Construction`** (`Papers/arxiv-2307.07679/Construction.lean`): Inductive `ℓ²(ℕ)` dictionary construction (`worstCaseDict`, `rSeq`, `dSeq`, `dTilde`, `stepConditions`), inner-product recurrences, coordinate formulas, and `large-K` existence (`exists_large_K`).
- **`Papers.arxiv_2307_07679.RiemannLog`** (`Papers/arxiv-2307.07679/RiemannLog.lean`): Logarithmic Riemann-sum estimates (`phi_integral_estimates`) and contractive Möbius iteration (`recursive_function_lemma`).
- **`Papers.arxiv_2307_07679.AlphaLimit`** (`Papers/arxiv-2307.07679/AlphaLimit.lean`): Scaling convergence `α_n → 1` (`alphaSeq_tendsto_one`), uniform coordinate asymptotics (`r_coeff_asymptotics`), and harmonic-drift elimination (`kappa_eq_zero_of_tendsto_one`).
- **`Papers.arxiv_2307_07679.BarAlpha`** (`Papers/arxiv-2307.07679/BarAlpha.lean`): Ratio asymptotics `α_{n+1} / α_n = 1 + o(n^{-1})` (`alphaSeq_ratio_asymptotics`) and full `bar_alpha_lemma`.
- **`Papers.arxiv_2307_07679.FirstPartGt`** (`Papers/arxiv-2307.07679/FirstPartGt.lean`): Strict inner-product bound `|⟪r_{n-1}, d_k⟫| < q_n` for `k > n` (`inner_rSeq_dSeq_gt`).
- **`Papers.arxiv_2307_07679.FirstPartLt`** (`Papers/arxiv-2307.07679/FirstPartLt.lean`): Strict inner-product bounds for `k < n` and the perturbed atom `d̃_N` (`inner_rSeq_dSeq_lt_and_dTilde`).
- **`Papers.arxiv_2307_07679.FirstPart`** (`Papers/arxiv-2307.07679/FirstPart.lean`): Greedy realization (`first_part_greedy_realization`) and Proposition 1 (`first_part_main_proposition`).
- **`Papers.arxiv_2307_07679.IntegralEq`** (`Papers/arxiv-2307.07679/IntegralEq.lean`): Nonlinear integral operator, monotone modified iterates `f_k`, and Schauder fixed-point existence theorem (`schauder_integralEq_solution`).
- **`Papers.arxiv_2307_07679.TargetIntegralEq`** (`Papers/arxiv-2307.07679/TargetIntegralEq.lean`): Analytical proofs of `R_G < 1` (`eventually_rGConst_targetG_lt_one`) and positivity of the third iterate `f_3 > 0` (`eventually_iter_three_targetG_pos`), yielding `exists_targetG_solution`.
- **`Papers.arxiv_2307_07679.FKernel`** (`Papers/arxiv-2307.07679/FKernel.lean`): Zero/constant extension `mollifExt`, antiderivative kernel `targetF`, and verification of the target integral conditions (`exists_targetF_solution`).
- **`Papers.arxiv_2307_07679.Mollification`** (`Papers/arxiv-2307.07679/Mollification.lean`): Smooth bump convolution `mollifiedPhi`, `L¹` and near-jump convergence estimates, and Proposition 2 (`second_part_main_proposition`).
- **`Papers.arxiv_2307_07679.MainTheorem`** (`Papers/arxiv-2307.07679/MainTheorem.lean`): Main convergence lower bound in `ℓ²(ℕ)` (`main_theorem_lp2`) and any infinite-dimensional real Hilbert space (`main_theorem`), finite-dimensional obstruction and counterexample (`main_theorem_finiteDim_obstruction`, `main_theorem_finiteDim_counterexample`), and joint non-vacuity (`main_theorem_nonvacuity`).

## Verification

All modules compile cleanly with zero warnings, zero `sorry`s, and zero non-standard axioms under `lake build PaperLib.Analysis.InnerProductSpace.HilbertDictionary`, `lake exe runLinter --no-build`, `lake exe module-system`, and `lake exe axioms --module`.
