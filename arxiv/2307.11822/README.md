# Sign Regular Matrices and Variation Diminution (`arXiv:2307.11822`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Projesh Nath Choudhury and Shivangi Yadav, *Sign regular matrices and
variation diminution: single-vector tests and characterizations, following Schoenberg,
Gantmacher–Krein, and Motzkin*.

## Formalization Notes

None.

All theorems, lemmas, and constructions compiled from `SSR-VD-v7.tex` (`arXiv:2307.11822`)
were formalized faithfully in Lean 4 without requiring corrections to any statement. Routine
conventions from Section 1 (such as setting $\varepsilon_0 = 1$ in the sign-ratio factor
$\varepsilon_r \varepsilon_{r+1}$, using $S^+(\mathbf{0}) = n$ in $\mathbb{R}^n$, and taking
$\mathrm{adj}(A) = 1$ for $1 \times 1$ matrices) are handled directly in the formal definitions.

## Source & Attribution

- **Title**: *Sign regular matrices and variation diminution: Single-vector tests and
  characterizations, following Schoenberg, Gantmacher–Krein, and Motzkin*
- **Author(s)**: Projesh Nath Choudhury, Shivangi Yadav
- **Source**: https://arxiv.org/abs/2307.11822 (`arXiv:2307.11822v3`; compiled LaTeX source
  `SSR-VD-v7.tex`)
- **Published Version**: *Proceedings of the American Mathematical Society* (published 2024-12-06),
  https://doi.org/10.1090/proc/17026
- **Copyright**: Copyright © 2023–2024 Projesh Nath Choudhury and Shivangi Yadav (retained under
  the Creative Commons Attribution 4.0 International license).
- **Source Paper License**: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/,
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work and this adaptation are provided without warranties
  (see Section 5 of CC BY 4.0).
- **Modifications & Non-Endorsement**: The Lean 4 modules under `Papers/arxiv-2307.11822/`,
  `Papers/arxiv_2307_11822/`, and `README.md` are an AI-generated Lean 4
  formalization adapted from the source preprint; no endorsement by the original authors is implied.

## Mathematical Scope

This formalization covers all results of `arXiv:2307.11822` (`SSR-VD-v7.tex`) unconditionally in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero
external axioms, and no unproven conjecture hypotheses. Both the paper's main theorems (Theorems A,
B, C, Remark 1.2, Theorem 2.2, and the singular $\mathrm{SSR}_{n-1}(\varepsilon)$ construction) and
all cited foundational theorems used in their proofs (Karlin's contiguous-minor criterion for
$\mathrm{SSR}_k$, the order-$k$ Gantmacher–Krein density theorem, and Pinkus's semicontinuity of
$S^-$ and $S^+$) are formally proved.

## Section-to-Module Map

| Source Location (`SSR-VD-v7.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Definition 1.1 (sign variations $S^-, S^+$, completion signs, zero-extension) | `PaperLib.Analysis.SignRegularity.SignVariations` | `Matrix.weakSignChanges`, `Matrix.strongSignChanges`, `Matrix.IsSignCompletion`, `Matrix.firstNonzeroSign`, `Matrix.lastNonzeroSign`, `Matrix.firstStrongSign`, `Matrix.lastStrongSign`, `Matrix.extendZero`, `Matrix.sign_zero_eq_firstStrongSign_of_strongSignChanges`, `Matrix.exists_signBlockPartition` |
| Definition 1.1 ($\mathrm{SR}_k, \mathrm{SSR}_k$, contiguous submatrices), Theorem 2.1 (Karlin) | `PaperLib.Analysis.SignRegularity.Order` | `Matrix.IsSignRegularOfOrderWith`, `Matrix.IsStrictlySignRegularOfOrderWith`, `Matrix.HasSignedContiguousMinorsOfOrderWith`, `Matrix.isStrictlySignRegularOfOrderWith_iff_hasSignedContiguousMinorsOfOrderWith`, `Matrix.isStrictlySignRegularOfOrder_iff_hasSignedContiguousMinorsOfOrder` |
| Theorem 2.3 (Gantmacher–Krein order-$k$ density), Section 2 singular $\mathrm{SSR}_{n-1}$ construction | `PaperLib.Analysis.SignRegularity.Order` | `Matrix.exists_isStrictlySignRegularOfOrderWith_abs_sub_lt`, `Matrix.dense_isStrictlySignRegularOfOrderWith`, `Matrix.isStrictlySignRegularOfOrderWith_gaussKernel_padZero`, `Matrix.exists_isStrictlySignRegularOfOrderWith_pred_det_eq_zero`, `Matrix.IsStrictlySignRegularOfOrderWith.adjugate_sign`, `Matrix.IsSignRegularOfOrderWith.adjugate_sign` |
| Lemma 2.4 (Pinkus semicontinuity of $S^-, S^+$) | `PaperLib.Analysis.SignRegularity.SignVariations` | `Matrix.eventually_weakSignChanges_le_and_strongSignChanges_ge`, `Matrix.weakSignChanges_le_liminf`, `Matrix.limsup_strongSignChanges_le`, `Matrix.eventually_firstStrongSign_eq_firstNonzeroSign` |
| Theorem A (variation-diminishing characterization of all $m \times n$ $\mathrm{SSR}$ matrices) | `Papers.arxiv_2307_11822.TheoremA` | `Matrix.signBlockMatrix`, `Matrix.strongSignChanges_mulVec_le_of_isStrictlySignRegularOfOrderWith`, `Matrix.firstStrongSign_mulVec_of_isStrictlySignRegularOfOrderWith`, `Matrix.lastStrongSign_mulVec_of_isStrictlySignRegularOfOrderWith`, `Matrix.isStrictlySignRegular_iff_strongSignChanges_mulVec_le` |
| Theorem B (characterization of $\mathrm{SSR}(\varepsilon)$ via VD and contiguous single-vector tests) & Remark 1.2 | `Papers.arxiv_2307_11822.TheoremB` | `Matrix.IsNonnegAlternating`, `Matrix.HasStrictVariationDiminutionWith`, `Matrix.HasStrictSingleVectorTestAt`, `Matrix.isStrictlySignRegularWith_of_hasStrictVariationDiminutionWith`, `Matrix.isStrictlySignRegularWith_tfae`, `Matrix.isStrictlySignRegularWith_tfae_forall`, `Matrix.isStrictlySignRegularWith_tfae_exists`, `Matrix.isStrictlySignRegular_iff_exists_pattern_contiguous_single_vector_test` |
| Theorem 2.2 (VD on non-alternating open bi-orthants for $\mathrm{SSR}_{n-1}(\varepsilon)$) & singular obstruction | `Papers.arxiv_2307_11822.NonAlternating` | `Matrix.weakSignChanges_le_sub_two_of_exists_succ_mul_pos`, `Matrix.strongSignChanges_mulVec_le_of_ssrPred_nonAlternating`, `Matrix.strongSignChanges_mulVec_endpoint_sign_of_ssrPred_nonAlternating`, `Matrix.exists_singular_ssrPred_satisfying_nonAlternating_vd` |
| Theorem C (characterization of $\mathrm{SR}(\varepsilon)$ via $S^-$ VD and single-vector tests) | `Papers.arxiv_2307_11822.TheoremC` | `Matrix.IsPosAlternating`, `Matrix.HasWeakVariationDiminutionWith`, `Matrix.HasWeakSingleVectorTestAt`, `Matrix.isSignRegularWith_of_hasWeakVariationDiminutionWith`, `Matrix.isSignRegularWith_tfae`, `Matrix.isSignRegularWith_tfae_forall`, `Matrix.isSignRegularWith_tfae_exists` |
| Umbrella re-export | `Papers.arxiv_2307_11822` | Re-exports `TheoremA`, `TheoremB`, `NonAlternating`, and `TheoremC` |

## Intended-Domain Witnesses

Each module ships concrete, non-degenerate finite-dimensional witnesses (distinct from totally
positive or trivial matrices):

- `Matrix.exists_isStrictlySignRegularWith_alt_strongSignChanges_mulVec_le_finThree` and
  `Matrix.exists_isStrictlySignRegularWith_alt_strongSignChanges_mulVec_le_finTwoThree` (`TheoremA`)
  verify Theorem A on $3 \times 3$ and $2 \times 3$ alternating $\mathrm{SSR}$ matrices.
- `Matrix.exists_isStrictlySignRegularWith_tfae_witness_finThree` (`TheoremB`) instantiates all
  three equivalences of Theorem B on a non-totally-positive $3 \times 3$ $\mathrm{SSR}((1,-1,1))$
  matrix.
- `Matrix.nonAlternating_vd_witness_finThree` (`NonAlternating`) exhibits a singular $3 \times 3$
  $\mathrm{SSR}_2((1,-1))$ matrix passing the variation-diminishing test on $\mathbf{x}_0 =
  (1, 1, -1)^\top$ while failing on the alternating kernel vector $(1, -2, 1)^\top$.
- `Matrix.exists_singular_signRegularWith_alt_tfae_finThree` (`TheoremC`) instantiates all three
  equivalences of Theorem C on a singular $3 \times 3$ $\mathrm{SR}((1,-1,1))$ matrix that is
  neither strictly sign-regular nor totally nonnegative.
