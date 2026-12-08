# Formalization of `arXiv:2301.08623v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Karma Dajani and Slade Sanderson, *"Ergodic properties of a parameterised family of symmetric golden maps: the matching phenomenon revisited"* (`arXiv:2301.08623v1`, 2023-01-20). Every declaration lives inside `namespace Papers.arxiv_2301_08623` and compiles with zero `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Ergodic properties of a parameterised family of symmetric golden maps: the matching phenomenon revisited*
- **Author(s)**: Karma Dajani, Slade Sanderson
- **Copyright**: Copyright © 2023 Karma Dajani, Slade Sanderson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08623 (`arXiv:2301.08623`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Faithfulness

- **Canonical carriers**: Uses `Real.goldenRatio` (`Mathlib.NumberTheory.Real.GoldenRatio`) for `β`, `Dynamics.betaMap` / `Dynamics.parryDensity` / `Dynamics.parryMeasure` / `Dynamics.measurePreserving_betaMap_parryMeasure` / `Dynamics.betaCylinder` (`PaperLib.Dynamics.IntervalMap.BetaTransformation`), `Ergodic.ae_tendsto_birkhoffAverage_indicator_prob` (`PaperLib.Analysis.LectureErgodicTransformations.PointwiseErgodic`), and bounded-variation compactness from `TauCeti.Analysis.BoundedVariation.*`.
- **Compiled TeX & Figures**: Follows `ergodic_properties_of_a_parameterised_family_of_symmetric_golden_maps.tex` (`arXiv:2301.08623v1`). Figure 1 (`T_alpha_pic`, illustrating `T_α` and `S_α` agreeing on `J_0`), Figure 2 (`differences_graph`, transition rules for orbit differences), and the Remark following `main_measure_thm` on Figure 3 (`densities_pic`, step-density discontinuity counts across matching intervals) are formalized directly in `Defs.lean`, `MatchingAE.lean`, and `DensityJumps.lean`; Figure 4 (`frequency_functions.png`) is a numerical plot whose visual rendering is outside theorem scope.
- **Source Discrepancies**: Three minor boundary/statement discrepancies in `arXiv:2301.08623v1` (Corollary 2.4 at `α = β`, the signed-word remark at `.tex:483`, and the second sentence of Proposition 2.23 on exceptional words `10, 1001`) are explicitly disproved on genuine objects under standard Lean axioms and sharply repaired so all downstream results hold verbatim; see [Formalization Notes](#formalization-notes).

## Formalization Notes

Three minor boundary or domain-scope discrepancies in `arXiv:2301.08623v1` (`ergodic_properties_of_a_parameterised_family_of_symmetric_golden_maps.tex`) were identified during formalization. Each is disproved on genuine objects under standard Lean axioms and sharply repaired on its natural domain so all downstream theorems hold without modification:

1. **Corollary 2.4 (`S_alpha_matching_hole`, `ergodic_properties_of_a_parameterised_family_of_symmetric_golden_maps.tex:311-315`, `arXiv:2301.08623v1`)**:
   - *Source statement*: Claims for all `α ≠ 1` in `[1, β]` that `ℓ_α(1)` and `ℓ_α(1 - α)` are the infima over all `j ≥ 1` with `S_α^j(1) ∈ (1/β, α/β]` or `S_α^j(1 - α) ∈ [-α/β, -1/β)` (the displayed preimage at `.tex:320` also writes `[-α/β, 1/β)` in place of `[-α/β, -1/β)`).
   - *Discrepancy & disproof*: At `α = β`, `S_β^0(1) = 1 > 0` and `S_β^1(1) = 0 ≤ 0`, so `ℓ_β(1) = 0`, whereas `S_β^k(1) = 0 ∉ (1/β, 1]` for every `k ≥ 1`, making the `j ≥ 1` hitting set empty (infimum `⊤`). Disproved under standard Lean axioms in `Papers.arxiv_2301_08623.erratum_S_alpha_matching_hole_beta` (`MatchingAE.lean`).
   - *Sharp repair*: Allowing `j ≥ 0` restores the exact infimum identities on all of `(1, β]` (`Papers.arxiv_2301_08623.ellAlphaPt_one_eq_sInf_hole`, `Papers.arxiv_2301_08623.ellAlphaPt_one_sub_eq_sInf_hole`, `Papers.arxiv_2301_08623.S_alpha_matching_hole`), while restricting to `(1, β)` restores the `j ≥ 1` infimum identities (`Papers.arxiv_2301_08623.ellAlphaPt_one_eq_sInf_hole_pos`, `Papers.arxiv_2301_08623.ellAlphaPt_one_sub_eq_sInf_hole_pos`).

2. **Valuation order on signed words (`ergodic_properties_of_a_parameterised_family_of_symmetric_golden_maps.tex:483`, `arXiv:2301.08623v1`)**:
   - *Source statement*: States that for finite words `w, w' ∈ {0, ±1}^*` with no consecutive nonzero digits, `w ≺ w'` if and only if `v(w) < v(w')`.
   - *Discrepancy & disproof*: With negative digits permitted, `w = [-1, 0, 1, 0, 1]` and `w' = [0, -1]` both satisfy `NoConsecNonzero` and `w ≺ w'`, yet `v(w') = -1/β^2 < -1/β^2 + 1/β^5 = v(w)`. Disproved under standard Lean axioms in `Papers.arxiv_2301_08623.wordVal_signed_counterexample` (`MatchingWords.lean`).
   - *Sharp repair*: Restricting to binary words `{0, 1}^*` with no consecutive `1`s (`IsBinaryNoConsecOnes`) yields the exact equivalence `Papers.arxiv_2301_08623.wordVal_lt_iff_seqLt`, which is the case used throughout the remainder of the paper.

3. **Proposition 2.23 (`cacscades_preserve_prop_M`, `ergodic_properties_of_a_parameterised_family_of_symmetric_golden_maps.tex:765-773`, `arXiv:2301.08623v1`)**:
   - *Source statement*: Line 765 defines `ψ` on `ℳ_U = ℳ \ {10, 1001}`, while the second sentence of Proposition 2.23 (`.tex:772`) states `α_d^- = α_{ψ(d)}^+` for each `d ∈ ℳ`.
   - *Discrepancy & disproof*: Applying the cascade formula to the exceptional words `10, 1001 ∈ ℳ \ ℳ_U` yields `ψ(10) = 1001 ∉ ℳ_U` and `ψ(1001) = 1001010 ∉ ℬ` (failing even Property `M`). Disproved under standard Lean axioms in `Papers.arxiv_2301_08623.erratum_psiWord_1001_not_propertyM` (`MainResults.lean`).
   - *Sharp repair*: `Papers.arxiv_2301_08623.cascades_preserve_prop_M` (`Cascades.lean`) proves both `ψ(ℳ_U) ⊆ ℳ_U` and `α_{ψ(d)}^+ = α_d^-` for all `d ∈ ℳ_U`.

## Module Map

| File | Contents |
| :--- | :--- |
| [`Papers/arxiv_2301_08623/`](Papers/arxiv_2301_08623/) | Root export (`public import` of `MainResults` and `DensityJumps`) |
| [`Defs.lean`](Papers/arxiv_2301_08623/Defs.lean) | Golden mean `β`, partition `J_{-1}, J_0, J_1`, maps `T_α, S_α, B`, digit expansions, matching predicates & indices `m(α), ℓ_α` |
| [`WordDefs.lean`](Papers/arxiv_2301_08623/WordDefs.lean) | Symbolic words, lexicographical orders `≺, ⪯`, admissible blocks `ℬ`, companion map `φ`, Property `M` (`ℳ, ℳ_U`), valuations, intervals `I_d`, `ψ, Ξ, 𝔫, K_d`, Examples 2.10–2.11 |
| [`MatchingAE.lean`](Papers/arxiv_2301_08623/MatchingAE.lean) | Section 2.1: cases (i)–(vi), Prop 2.1–2.2, Lemma 2.3, Cor 2.4 (`S_alpha_matching_hole` + `α = β` disproof), Lemma 2.5, Cor 2.6, ergodicity of `B`, Prop 2.7 (`matching_ae`), Lemma 2.8, Prop 2.9 |
| [`MatchingWords.lean`](Papers/arxiv_2301_08623/MatchingWords.lean) | Section 2.2 (part 1): Lemma 2.12, valuation/lexicographical equivalence on `{0, 1}^*` (+ signed-word counterexample), Lemma 2.14, Prop 2.15–2.16, Eq. (10) (`betaCyl_eq_Ico`) |
| [`ReciprocalExpansions.lean`](Papers/arxiv_2301_08623/ReciprocalExpansions.lean) | Appendix Lemmas 4.1–4.2 (`reciprocal_expansions`, `lex_ineq_lemma`) and Lemma 2.17 (`reciprocal_endpt_lem`) |
| [`Cascades.lean`](Papers/arxiv_2301_08623/Cascades.lean) | Section 2.3 & Sec 3.2–3.3 word algebra: Prop 2.23 (`cascades_preserve_prop_M` on `ℳ_U`), iterated cascades, `nCount (psiWord d) = 1`, `v(Ξ(d))`, Eq. (18) (`K_d`), Eqs. (19)–(23), Example 3.4 algebra |
| [`MatchingBlocks.lean`](Papers/arxiv_2301_08623/MatchingBlocks.lean) | Section 2.2 (part 2a): exceptional words `10, 1001`, Prop 2.13 (`matching_implies_property_M`), orbit-difference block decomposition & normalizer sum |
| [`MatchingClassification.lean`](Papers/arxiv_2301_08623/MatchingClassification.lean) | Section 2.2 (part 2b): Prop 2.18 (`I_d_determines_expansions`), Prop 2.19 (`matching_intervals_thm`), Cor 2.20, Remarks 2.21–2.22 (`es_classified`, `T_α`-word classification), disjointness, countability, relative openness, full measure & density of `⋃_{d ∈ ℳ} I_d` |
| [`InvariantMeasures.lean`](Papers/arxiv_2301_08623/InvariantMeasures.lean) | Section 3.1 (part 1): densities `f_α, g_α`, measures `ν_α, μ_α`, `α = 1` case, Perron–Frobenius fixed point `P_α f_α = f_α`, and `S_α`-invariance of `ν_α` |
| [`Ergodicity.lean`](Papers/arxiv_2301_08623/Ergodicity.lean) | Section 3.1 (part 2): `S_α^2` Lasota–Yorke BV inequality, BV regularity of `L¹` fixed points, LEO, ergodicity and uniqueness of `ν_α` (`α ∈ (1, β]`), uniform BV bound on `f_α` |
| [`JumpMeasure.lean`](Papers/arxiv_2301_08623/JumpMeasure.lean) | Section 3.1 (part 3): jump-measure identity Eq. (12), `T_α`-invariance, uniqueness via Eq. (13), ergodicity of `μ_α`, and Theorem 3.1 (`mu_alpha_thm`) |
| [`DensityJumps.lean`](Papers/arxiv_2301_08623/DensityJumps.lean) | Section 3.1 (Remark 3.2, `.tex:932–935`): discontinuity counts `numJumps` of `f_α` and `g_α` across `I_d`, generic constancy outside finite `F`, and strict drop at `α = 1 / v(d)` |
| [`MaxFreqBound.lean`](Papers/arxiv_2301_08623/MaxFreqBound.lean) | Section 3.3 combinatorial core: threshold sequence `1 (w_2 w_0)^∞`, word bound `β v(Ξ(d)) + 5 K_d ≤ 0` with equality characterization, witness words `1 (w_2 w_0)^n 001` |
| [`FrequencyBirkhoff.lean`](Papers/arxiv_2301_08623/FrequencyBirkhoff.lean) | Section 3.2 (part 1a): frequency functions `f_S, f_T`, `α = 1` frequencies, Eq. (14), ergodicity of `T_1`, and Birkhoff a.e. `0`-frequency limits for all `α ∈ [1, β]` |
| [`FrequencyContinuity.lean`](Papers/arxiv_2301_08623/FrequencyContinuity.lean) | Section 3.2 (part 1b): BV compactness convergence of invariant densities and Proposition 3.3 (`freq_funcs_continuous`) |
| [`ExplicitFrequency.lean`](Papers/arxiv_2301_08623/ExplicitFrequency.lean) | Section 3.2 (part 2): Eq. (15) `C(α) = 2 α v(Ξ(d))`, Eq. (17) (`freqS_eq_of_mem_matchingInterval`), monotonicity trichotomy on `I_d`, Example 3.4, and Lemma 3.5 (`freq_func_on_cascades`) |
| [`MainResults.lean`](Papers/arxiv_2301_08623/MainResults.lean) | Theorems 1.1 (`main_measure_thm`) and 1.2 (`main_freq_thm`), Lemma 3.6 (`freq_func_bdd_lem`), threshold separation around `1/2 + 1/β`, Theorem 3.7 (`max_of_freq_funcs`), Prop 2.23 boundary disproof, non-vacuity witness |
