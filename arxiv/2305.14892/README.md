# Segmented GRAND (`arXiv:2305.14892v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mohammad Rowshan and Jinhong Yuan, *Segmented GRAND: Complexity Reduction
through Sub-Pattern Combination*, `arXiv:2305.14892v2` (`main_final_arxiv.tex`).

## Source & Attribution

- **Title**: *Segmented GRAND: Complexity Reduction through Sub-Pattern Combination*
- **Author(s)**: Mohammad Rowshan, Jinhong Yuan
- **Copyright**: Copyright © 2023 Mohammad Rowshan, Jinhong Yuan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14892 (`arXiv:2305.14892v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: Formalizes the mathematical definitions, lemmas, propositions,
  algorithms, analytical complexity identities/inequalities, parity-matrix segmentation remarks,
  and worked examples across Sections II–IX of `arXiv:2305.14892v2` (`main_final_arxiv.tex`),
  together with an end-to-end pipeline theorem (`segmentedGRAND_complete_pipeline`) and joint
  non-vacuity witness (`segmentedGRAND_nonvacuity_witness`). (Experimental Monte-Carlo BLER/query
  simulation curves in Figs. 7, 9, and 15–17, the Section VI and Section IX empirical query
  tables, and the empirical trace in Fig. 8 are simulation measurements rather than mathematical
  theorems.)
- **Source discrepancies and repairs**: Five statement discrepancies in the manuscript (Proposition 1
  and Remark 2 offset condition `ρ = 0`, Example 2 syndrome parity `s'_{j_3}`, the Section IX
  eBCH(128, 106) parity-row swap, the Section VI tuning sign `ρ ≤ 0`, and Algorithm 1 0-based
  indexing and re-initialization slice length) are formally witnessed by
  counterexamples/impossibility theorems and repaired cleanly; see
  [Formalization Notes](#formalization-notes). Additionally, Lemma 1 tacitly assumes each selected
  parity-check row has nonempty support, which holds for every row of a row-linearly-independent
  parity-check matrix (`rowSupport_nonempty_of_linearIndependent`).

## Module Map

| Module | Sections / Items | Key Declarations |
| :--- | :--- | :--- |
| `Papers.arxiv_2305_14892` (`Papers/arxiv_2305_14892/`) | Root export | Re-exports all six paper modules |
| `Prelims` (`Prelims.lean`) | Sec. II (Eqs. (2)–(6), Def. 1, Ex. 1) | `awgnCondLikelihood`, `mlDecode_iff_min_sqDist`, `codeword_mem_iff_syndrome`, `reliabilitySort`, `logisticWeight`, `distinctPartitionsBounded`, `distinctPartitionsEquiv`, `partToErrorVecEquiv`, `exPermut_sort_eq`, `exPermut_errorPatterns` |
| `NearMLOrdering` (`NearMLOrdering.lean`) | Sec. III (Assump. 1, Eqs. (10)–(15), Prop. 1, Remark 2) | `sqEuclidDistZ`, `sedIncrease`, `sedIncrease_eq_four_sum_abs`, `EquidistantReliabilities`, `sedIncrease_equidistant`, `prop1_literal_false`, `prop1_wL_dist_repaired`, `remark1_strictMono_of_rho_zero`, `remark1_false_of_pos_rho`, `nearML_nonvacuity_witness` |
| `SegmentedCodes` (`SegmentedCodes.lean`) | Sec. IV & IX (Eq. (17), Ex. 2, Eq. (18), Lemma 1, Eqs. (19)–(20)) | `rowSupport`, `errorSubpattern`, `syndrome_eq_one_iff_odd`, `isParityCheckMatrix_mul_of_isUnit`, `exH1SubsetH2`, `exH1SubsetH2_syndrome_erratum`, `exH1SubsetH2_linearCode`, `nestedTwoRow_segmentation`, `nestedThreeRow_segmentation`, `ebch128_literal_h2_eq_one_impossible`, `ebch128_and_pac64_joint_witness`, `bitonicStages_eq`, `constrainedSearchSpace_card` |
| `SubpatternBases` (`SubpatternBases.lean`) | Sec. V & VI (Ex. 5, Prop. 2, Ex. 6, Ex. 7, Fig. 6, Sec. VI) | `localReliabilityOrder`, `segmentedLogisticWeight`, `assembleSegmentedPatternEquiv`, `validPatternBases`, `card_validPatternBases_eq`, `minSubweight`, `minBaseWeight`, `prop2_weight_constraints`, `twoLevel_decomposition`, `twoLevel_def4_decomposition`, `ex4_bases_and_subweights`, `exTwoSegTwoLev`, `exEbch64SegmentedWeights`, `tuningOffset`, `exTuning_val`, `tuning_neg_rho_counterexample` |
| `DistinctPartitionGen` (`DistinctPartitionGen.lean`) | Sec. VIII (Alg. 1, Figs. 10–13) | `IsValidPartTuple`, `stepAt`, `nextPartTuple`, `algDistParts`, `algDistParts_sorted_lex`, `mem_algDistParts_iff`, `algDistParts_equiv_distinctPartitionsBounded`, `literalReinitStep`, `alg1_literal_reinit_wrong_length`, `ex18_four_parts`, `level1Compositions`, `exLevel1Compositions_w7` |
| `SegmentedDecoding` (`SegmentedDecoding.lean`) | Sec. II, V–VIII (Figs. 5, 8, 9, Sec. VII–VIII) | `hammingNorm_triangular_le_logisticWeight`, `exFig2SegLevel1Parts`, `exThreeSegZeroThreeFive_partitions`, `segmentedOrder_sqEuclidDist_nonmonotone`, `expectedLowRelCount_eq_integral`, `expectedLowRelCount_pos`, `inhomGeomTruncSuccessProb_mono`, `inhomGeomTruncQueries_antitone`, `queryPosition_filter_add_invalid`, `algDistPartsParity_equiv`, `algDistPartsParity_card_split`, `segmentedGRAND_complete_pipeline`, `segmentedGRAND_nonvacuity_witness` |

## Canonical Carriers Reused

- Binary linear codes and parity-check matrices: `TauCeti.LinearCode (ZMod 2) (Fin n)` and
  `TauCeti.LinearCode.IsParityCheckMatrix` (`TauCeti.InformationTheory.Coding.{Basic,Matrix,Binary.Basic}`)
- Hamming weight: `hammingNorm` (`Mathlib.InformationTheory.Hamming`)
- Euclidean signal space and AWGN channel density: `EuclideanSpace ℝ (Fin n)` and
  `ProbabilityTheory.gaussianReal` / `gaussianPDFReal`
  (`Mathlib.Analysis.InnerProductSpace.PiL2`, `Mathlib.Probability.Distributions.Gaussian.Real`)
- Reliability sorting and distinct integer partitions: `Tuple.sort` (`Mathlib.Data.Fin.Tuple.Sort`)
  and `Nat.Partition.distincts` (`Mathlib.Combinatorics.Enumerative.Partition.Basic`)

## Formalization Notes

Statement discrepancies found while formalizing Mohammad Rowshan and Jinhong Yuan, *Segmented
GRAND: Complexity Reduction through Sub-Pattern Combination*, `arXiv:2305.14892v2`
(`main_final_arxiv.tex`). Each discrepancy has a formally verified counterexample or impossibility
witness under standard Lean axioms alongside a repaired mathematical statement.

---

### 1. Proposition 1 and Remark 2 Require `ρ = 0` (`main_final_arxiv.tex`, Section III)

- **Compiled source claim**: Proposition 1 (`main_final_arxiv.tex`, Section III, Eq. (15)) assumes
  `w_L > 0` and Assumption 1 (ordered magnitudes `|r_i| = ρ + i · δ` with `δ > 0` and `ρ ≥ 0`),
  and asserts that the squared Euclidean distance increment `d^(+)(z) = d_E^2(z) - d_E^2(0)` equals
  `(∑_{j ∈ I} j) · Δ` for some `Δ > 0` across all distinct-part partitions `I` of `w_L`. Remark 2
  then infers that `w_L(z') > w_L(z)` implies `d_E^2(z') > d_E^2(z)`. Earlier in Section III,
  `d_E^2(z) > d_E^2(0)` is written before specifying `z ≠ 0`.
- **Discrepancy**:
  1. Under general `EquidistantReliabilities r ρ δ` (`0 ≤ ρ` and `0 < δ`), the exact increment is
     `d^(+)(z) = 4 * ρ * w_H(z) + 4 * δ * w_L(z)`
     (`Papers.arxiv_2305_14892.sedIncrease_equidistant` in `NearMLOrdering.lean`).
  2. When `ρ > 0`, different distinct-part partitions of the same logistic weight `w_L` can have
     different Hamming weights `w_H(z)`, giving different `d^(+)(z)` values; for example, with
     `n = 3`, `r = ![2, 3, 4]` (`ρ = 1, δ = 1`), `I_1 = {3}` gives `d^(+) = 16` while
     `I_2 = {1, 2}` gives `d^(+) = 20`.
  3. For Remark 2, when `ρ > 0`, a pattern of larger logistic weight and smaller Hamming weight can
     have strictly smaller squared Euclidean distance: with `n = 4`, `r = ![11, 12, 13, 14]`
     (`ρ = 10, δ = 1`), `{1, 2}` has `w_L = 3, d^(+) = 92` while `{4}` has `w_L = 4, d^(+) = 56`.
  4. In general, `d_E^2(0) ≤ d_E^2(z)`, with strict inequality holding precisely when at least one
     nonzero received coordinate is flipped.
- **Formalization & repair**:
  - Counterexamples and refutation: `prop1_literal_false_of_pos_offset`, `prop1_literal_false`, and
    `remark1_false_of_pos_rho` in `Papers/arxiv_2305_14892/NearMLOrdering.lean` (the Lean
    identifier prefix `remark1_` is kept for backward compatibility and refers to compiled Remark 2).
  - Repaired statements: `prop1_wL_dist_repaired` and `remark1_strictMono_of_rho_zero` specialize
    to `ρ = 0` (the case introduced informally in the Section III derivation) with `0 < δ`,
    witnessed non-vacuous by `nearML_nonvacuity_witness`; `sqEuclidDistZ_zero_le` and
    `sqEuclidDistZ_zero_lt` formalize the general and strict inequalities for `d_E^2(0)` vs `d_E^2(z)`.

---

### 2. Example 2 Syndrome Parity (`main_final_arxiv.tex`, Section IV)

- **Compiled source claim**: In Example 2 (`main_final_arxiv.tex`, Section IV), the rows
  `h_{j_2} = [0, 1, 0, 1, 0, 0, 1, 0]` (`s_{j_2} = 1`) and
  `h_{j_3} = [0, 1, 0, 1, 1, 0, 1, 1]` (`s_{j_3} = 0`) are combined via
  `h'_{j_3} = h_{j_3} ⊕ h_{j_2} = [0, 0, 0, 0, 1, 0, 0, 1]`. The example writes `s'_{j_3} = 0` and
  concludes `|S'_{j_3} ∩ supp(e)| → even` for `S'_{j_3} = {5, 8}`.
- **Discrepancy**: By linearity over `𝔽₂`, `s'_{j_3} = h'_{j_3} · e = s_{j_3} ⊕ s_{j_2} = 0 ⊕ 1 = 1`
  (odd), not `0` (even). Thus the error sub-pattern weight on `S'_{j_3} = {5, 8}` (`{4, 7}` in
  0-based `Fin 8` indexing) must be odd.
- **Formalization & repair**: Verified in `Papers/arxiv_2305_14892/SegmentedCodes.lean` by
  `exH1SubsetH2` (all three segments have odd error sub-pattern weights) and
  `exH1SubsetH2_syndrome_erratum` (impossibility of an even-weight error sub-pattern on
  `supp(exH3 + exH2)` when `exH2 ⬝ᵥ e = 1` and `exH3 ⬝ᵥ e = 0`).

---

### 3. eBCH(128, 106) Parity-Row Label Swap (`main_final_arxiv.tex`, Section IX)

- **Compiled source claim**: Section IX (`main_final_arxiv.tex`) describes the two-row
  segmentation of eBCH(128, 106) by writing `supp(h_2) ⊂ supp(h_1)` together with `h_2 = 1` and
  `|h_1|/2 = |h_2| = 64`.
- **Discrepancy**: For a binary vector `h_2` of length `128`, `h_2 = 1` implies
  `supp(h_2) = [1, 128]` with Hamming weight `128`, contradicting both `|h_2| = 64` and
  `supp(h_2) ⊂ supp(h_1)`. Comparing with the parallel PAC(64, 44) description in the following
  bullet (`h_1 = 1`, `|h_1|/2 = |h_4| = 32`), the intended condition is `h_1 = 1` (`|h_1| = 128`)
  and `|h_2| = 64`.
- **Formalization & repair**: Verified in `Papers/arxiv_2305_14892/SegmentedCodes.lean` by
  `ebch128_literal_h2_eq_one_impossible` (no `h₁ h₂ : Fin 128 → ZMod 2` satisfy
  `supp(h₂) ⊂ supp(h₁)`, `h₂ = 1`, and `|supp(h₂)| = 64`) and `ebch128_and_pac64_joint_witness`
  (explicit constructions for corrected eBCH(128, 106) and PAC(64, 44)).

---

### 4. Section VI Tuning Parameter Sign (`main_final_arxiv.tex`, Section VI)

- **Compiled source claim**: Section VI (`main_final_arxiv.tex`) writes `The parameter ρ ≤ 0 can
  be adjusted to get a better result` in defining the offset
  `τ_j = ⌈(max_ℓ a_ℓ - a_j) / (ρ · μ_e^{(j)})⌉`. Immediately afterwards, the worked example sets
  `ρ = 1/2 > 0` (with `a_max = 11, a_2 = 3, μ_e = 8`) to compute `τ_2 = 2` and `κ_2 = 5`.
- **Discrepancy**: Whenever `a_j < max a`, `μ > 0`, and `ρ < 0`, the ratio
  `(max a - a_j) / (ρ * μ)` is strictly negative, making `Nat.ceil` equal to `0` and `Int.ceil ≤ 0`
  (and `ρ = 0` results in division by zero). The intended parameter range is `ρ > 0`.
- **Formalization & repair**: Verified in `tuning_neg_rho_counterexample` and `exTuning_val`
  (`Papers/arxiv_2305_14892/SubpatternBases.lean`) and `tuning_int_ceil_nonpos_of_neg_rho`
  (`Papers/arxiv_2305_14892/SegmentedDecoding.lean`).

---

### 5. Algorithm 1 Indexing and Re-initialization Endpoint (`main_final_arxiv.tex`, Section VIII)

- **Compiled source claim**: In Section VIII (`main_final_arxiv.tex`, Algorithm 1), the tuple `p`
  is 0-indexed (`p[0..t-1]`). However:
  1. The stopping guards write `p[t] ≤ p[t-1]` and `p[t] ≤ p_{max}` (using 1-based index `t` on a
     length-`t` tuple, whereas the inner loop writes `p[t-1] ≤ p_{max}`).
  2. The re-initialized range is written as
     `[p[t-1-i] + 1, p[t-1-i] + 2, ..., p[t-1-i] + i + 1]`.
- **Discrepancy**:
  1. For any `List ℕ` of length `t`, index `t` is out of bounds (`p[t]? = none`). The intended
     guards on `p[0..t-1]` are `p[t-1] ≤ p[t-2]` (requiring `t ≥ 2`) and `p[t-1] ≤ p_max`.
  2. The range `[p[t-1-i] + 1, ..., p[t-1-i] + i + 1]` contains `i + 1` elements rather than `i`,
     so appending `p[0 : t-2-i]` (length `t - 1 - i`), the range (`i + 1` elements), and `[w - sum]`
     (`1` element) yields a `(t + 1)`-tuple instead of a `t`-tuple. The worked illustrations in
     Fig. 10 and Fig. 13 end the re-initialized slice at `p[t-1-i] + i` (length `i`).
- **Formalization & repair**: Verified in `Papers/arxiv_2305_14892/DistinctPartitionGen.lean` by
  `alg1_literal_reinit_wrong_length` (at `w = 18, t = 4, i = 2`, `literalReinitStep` has length `5`,
  whereas repaired `stepAt` yields `[1, 3, 4, 10]` of length `4`, and `p[t]? = none` for any list
  of length `t`) together with soundness, completeness, and strict lexicographical ordering of
  repaired `algDistParts` for `t ≥ 2` (`algDistParts_sorted_lex`, `mem_algDistParts_iff`,
  `algDistParts_equiv_distinctPartitionsBounded`), extended to `t = 0, 1` in `algDistPartsAllT` and
  parity-filtered in `algDistPartsParity` (`Papers/arxiv_2305_14892/SegmentedDecoding.lean`).
