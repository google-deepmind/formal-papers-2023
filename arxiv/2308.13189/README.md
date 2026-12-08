# Falcon: Accelerating Homomorphically Encrypted Convolutions for Efficient Private Mobile Network Inference

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical theory, packing constructions, exactness
theorems, complexity bounds, and operator-tiling optimization in Tianshi Xu, Meng Li, Runsheng
Wang, and Ru Huang, *"Falcon: Accelerating Homomorphically Encrypted Convolutions for Efficient
Private Mobile Network Inference"* (`arXiv:2308.13189`). All proofs are verified unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on `Mathlib`
polynomials and `CslibFrontier`'s negacyclic ring `Cslib.Negacyclic R N` (`R[X] / (X^N + 1)`).

## Source & Attribution

- **Title**: *Falcon: Accelerating Homomorphically Encrypted Convolutions for Efficient Private Mobile Network Inference*
- **Author(s)**: Tianshi Xu, Meng Li, Runsheng Wang, Ru Huang
- **Copyright**: Copyright © 2023 Tianshi Xu, Meng Li, Runsheng Wang, Ru Huang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.13189 (`arXiv:2308.13189v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This package formalizes all mathematical definitions, algebraic protocols, combinatorial
optimizations, packing correctness claims, complexity inequalities, and operator-tiling theorems
from Sections 2–4 of `main.tex`, together with non-degenerate
intended-domain joint non-vacuity witnesses and compiling formalization-note witnesses. Empirical
C++/SEAL benchmark measurements and neural-network accuracy plots (Section 5) are outside formal
proof scope.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2308_13189/Defs.lean` | 2D standard, depthwise, and group convolutions (`ConvDims`, `stdConv`, `dwConv`, `groupConv`), `im2col` matrix equivalence, zero-channel depthwise padding, additive secret-sharing + linearly HE 2PC linear layer protocol (`LinearHE`, `twoPartyLinear`), Problem 4.1 padded filter patterns (`paddedFilter`, `IsValidChannelPacking`), and Falcon channel offsets (`falconOffset`, `falconPackedSlots`, `sliceOffset`). |
| `Papers/arxiv_2308_13189/Superstring.lean` | Ukkonen directed zero-overlap graph weights (`zeroOverlap_paddedFilter`), greedy symmetric pairing optimality (`symmetric_pair_maximizes_overlap`), channel non-collision (`falconOffset_no_collision`), explicit packing construction (`falconChannelPacking`, `falconChannelPacking_valid`), and **exact global optimality** (`falconChannelPacking_optimal`) for Problem 4.1. |
| `Papers/arxiv_2308_13189/Packing.lean` | Omitted substring-sufficiency proof (`channel_packing_poly_correct`), leading-zero removal invariance (`drop_leading_zeros_poly_correct`), exact 2D depthwise convolution extraction in `Polynomial R` (`falcon_dwconv_poly_correct`), `Cslib.Negacyclic R N` (`falcon_dwconv_negacyclic_correct`), and `AdjoinRoot (X^N + 1)` (`falcon_dwconv_adjoinRoot_correct`), multi-polynomial slicing for `Cx = k * Cw` (`falcon_dwconv_slice_poly_correct`, `falcon_dwconv_slice_negacyclic_correct`), and simplified degree-bound counterexample (`simplified_degree_bound_insufficient`). |
| `Papers/arxiv_2308_13189/GroupConv.lean` | Section 4.4 extension to group convolution: flattened group-channel encodings (`flattenGroupInput`, `encodeGroupInputPoly`, `encodeGroupWeightPoly`, `encodeGroupInputNegacyclic`, `encodeGroupWeightNegacyclic`), exact extraction theorems (`falcon_groupConv_poly_correct`, `falcon_groupConv_negacyclic_correct`), and non-degenerate witness (`falcon_groupConv_nonvacuity`). |
| `Papers/arxiv_2308_13189/ComplexityAndTiling.lean` | Section 3.2 Iron vs. Cheetah communication and zero-channel waste analysis, Section 4.2 Falcon utilization lower bound and comparison against Cheetah, Section 4.3 communication-aware operator tiling NLP, computable exact `O((N / (H * W))²)` solver `solveTiling`, dominance over naive max-`Cx` packing, formalization-note witnesses, and unconditional non-degenerate witness `falcon_end_to_end_nonvacuity`. |
| `Papers/arxiv_2308_13189/` | Umbrella re-exporting all submodules under `namespace Papers.arxiv_2308_13189`. |

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2308_13189` |
| :--- | :--- |
| §2.2 `im2col` matrix multiplication (`main.tex:275-278`) | `im2colInput`, `im2colWeight`, `stdConv_eq_im2col_mul` |
| §2.2, §2.4 Group & depthwise convolution (`main.tex:278-283, 326-335`) | `dwConv`, `groupConv`, `groupConv_one_eq_dwConv` |
| §2.3 HE-based 2PC linear layer protocol (`main.tex:294-311`) | `LinearHE`, `twoPartyLinear`, `twoPartyLinear_correct` |
| §3.2 Zero-padded depthwise → standard conv (`main.tex:600-601`) | `padDepthwiseFilter`, `stdConv_padDepthwiseFilter` |
| §3.2 Iron vs. Cheetah cost & `(C-1)/C` zero waste (`main.tex:575-620`) | `cheetah_le_iron_inputComm`, `cheetah_le_iron_outputComm`, `cheetah_lt_iron_outputPolys`, `cheetah_zero_channels_ratio` |
| §4.2 Substring sufficiency (proof omitted in paper, `main.tex:703-705`) | `channel_packing_poly_correct` |
| §4.2 Problem 4.1 (`\label{problem:gp}`, `main.tex:708-715`) | `paddedFilter`, `IsValidChannelPacking`, `falconChannelPacking_valid`, `falconChannelPacking_optimal` |
| §4.2 Ukkonen greedy SCS overlap & symmetric pairing (`main.tex:798-820`) | `zeroOverlap_paddedFilter`, `symmetric_pair_maximizes_overlap`, `drop_leading_zeros_poly_correct` |
| §4.2 Coefficient mappings `π^i_{dwconv}`, `π^w_{dwconv}`, `offset` (`main.tex:831-853`) | `falconOffset`, `falconOffset_no_collision`, `falcon_dwconv_poly_correct`, `falcon_dwconv_negacyclic_correct`, `falcon_dwconv_adjoinRoot_correct` |
| §4.2 Multi-polynomial slicing `Cx = k * Cw` (`main.tex:855-864`) | `sliceOffset`, `falcon_dwconv_slice_poly_correct`, `falcon_dwconv_slice_negacyclic_correct` |
| §4.2 Weight utilization `> 2 / (Cx + 2)` & complexity (`main.tex:867-885`) | `two_mul_falconPackedSlots`, `falconUtil_gt_two_div`, `falconUtil_gt_cheetahUtil`, `falconUtil_div_cheetahUtil_gt`, `falconPackedSlots_lt_cheetah_slots`, `falcon_output_comm_le_cheetah_literal`, `falcon_output_polys_le_cheetah_exact` |
| §4.3 Operator tiling objective, relaxation & degree constraint (`main.tex:909-934`) | `tilingCommRelaxed_le_tilingComm`, `tilingComm_eq_relaxed_of_dvd`, `tilingComm_lt_relaxed_add`, `tilingCommRelaxed_le_iff_objective_le`, `falconPackedSlots_mul_le_iff_tiling_constraint`, `tilingFeasibleFinset_card_le`, `solveTiling_optimal`, `tiling_strictly_beats_max_Cx` |
| §4.4 Extension to group convolution (`main.tex:935-947`) | `falcon_groupConv_poly_correct`, `falcon_groupConv_negacyclic_correct` |

## Formalization Notes

During formalization of `arXiv:2308.13189` (`main.tex`), four
minor statement discrepancies in the source text were identified and clarified with compiling
Lean 4 witnesses under standard Lean axioms:

1. **Polynomial degree bound for `π^w_{dwconv}` (`main.tex:831-832` vs. `main.tex:927`)**:
   Section 4.2 states the simplified hypothesis `max(Cx × H × W, Cw × R × R) ≤ N` when defining
   `π^w_{dwconv}`. In the negacyclic ring `R[X] / (X^N + 1)` (`Cslib.Negacyclic R N`), this bound
   does not guarantee that the padded weight polynomial fits within degree `N` (nor avoid
   wraparound): `Papers.arxiv_2308_13189.simplified_degree_bound_insufficient` exhibits
   `Cx = Cw = 4, H = W = 2, R = 1, N = 16`, where `max(16, 4) = 16 ≤ N` holds while
   `falconOffset 4 4 1 * (H * W) = 36 ≥ N`. The exact sufficient condition in
   `Cslib.Negacyclic R N` is the paper's own Section 4.3 constraint
   `falconPackedSlots Cx Cw * (H * W) ≤ N` (equivalently `(Cx + 2) * Cw ≤ 2N / (HW) + 2`, proved
   equivalent in `falconPackedSlots_mul_le_iff_tiling_constraint`), under which
   `falcon_dwconv_negacyclic_correct` and `falcon_dwconv_slice_negacyclic_correct` hold with zero
   wraparound interference; in `Polynomial R` (`R[X]`), `falcon_dwconv_poly_correct` holds without
   any upper bound on `N`.

2. **Boundary equality in Cheetah vs. Iron comparison (`main.tex:615-617`)**:
   Section 3.2 states that because `H * W ≤ N` and `⌈N / (C * H * W)⌉ ≥ 1`, Cheetah is "strictly
   superior" to Iron. At the boundary `H * W = N`, both methods use the same number of input and
   output polynomials (`cheetah_eq_iron_at_boundary`, witnessed at `C = 4, H = W = 4, N = 16`).
   Accordingly, `cheetah_le_iron_inputComm` and `cheetah_le_iron_outputComm` prove non-strict
   dominance (`≤`) for all `H * W ≤ N`, while `cheetah_lt_iron_outputPolys` proves strict
   improvement (`<`) whenever `C * H * W < N`.

3. **Multiplication-count factor (`main.tex:876-878`)**:
   Section 4.2 writes that zero-aware greedy packing reduces the number of polynomial
   multiplications by a factor of `2 / (Cx + 2)` compared to Cheetah. That quantity is Falcon's
   lower bound on weight-channel utilization (`falconUtil_gt_two_div`); relative to Cheetah's
   utilization `1 / Cx`, the ratio of packed weight channel slots is strictly less than
   `(Cx + 2) / (2 * Cx)` (`falconPackedSlots_ratio_lt`), approaching `1 / 2` (a `2×` reduction)
   as `Cx` grows. `falcon_mult_ratio_note` verifies at `Cx = 4` that `11 / 16 ≠ 2 / 6` while
   `11 / 16 < 3 / 4`.

4. **Omitted `Cx` factor in Section 4.2 output-communication ceilings (`main.tex:879-881`)**:
   Section 4.2 writes output polynomial counts `⌈Cx * H * W / N⌉` (Cheetah) and
   `⌈(Cx + 2) * H * W / (2 * N)⌉` (Falcon). While the literal inequality between these expressions
   holds for all `Cx ≥ 2` (`falcon_output_comm_le_cheetah_literal`), whenever `Cx` input channels
   fit inside one degree-`N` polynomial (`Cx * H * W ≤ N`), both literal ceilings collapse to `1`
   (`falcon_literal_ceil_collapse_note`). For `Cx` filters, the full channel-slot counts are
   `Cx²` (Cheetah) versus `falconPackedSlots Cx Cx < Cx * (Cx + 2) / 2` (Falcon), whose exact
   polynomial-count inequality is proved in `falcon_output_polys_le_cheetah_exact`.

Additional notation clarifications: `main.tex:702, 713` writes `∀ i ∈ [C - 1]` while listing
`{W̃_0, ..., W̃_{C-1}}` (`main.tex:710`), formalized over `Fin C`; `main.tex:704, 713` writes
"subsequence" for contiguous superstring factors (`List.IsInfix`, `<:+:`), matching the SCS
formulation on `main.tex:795`; and `main.tex:838` writes `O = W(h - 1) + h - 1` using `h` for
kernel size `R`.
