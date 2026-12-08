# A New Determinantal Formula for Three Matrices

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Dinesh Khurana and T. Y. Lam
- **Source**: `arXiv:2308.04411v1` (published in *Journal of Algebra and Its Applications*, DOI `10.1142/s021949882550104x`; staged LaTeX source `main.tex`, single arXiv version)
- **Umbrella module**: `Papers.arxiv_2308_04411` (`Papers/arxiv_2308_04411/`)

## Source & Attribution

- **Title**: *A New Determinantal Formula for Three Matrices*
- **Author(s)**: Dinesh Khurana, T. Y. Lam
- **Copyright**: Copyright © 2023 Dinesh Khurana, T. Y. Lam (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04411 (`arXiv:2308.04411`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This is a complete formalization of Sections 1–3 of the paper under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s, no extra axioms, and no unproved external hypotheses. All theorems, examples, and remarks in the paper—including the non-equivalence verification over $\mathbb{Z}[X]$ left to the reader in Section 2—are proved in full.

## Module Structure

| Module | Paper Coverage |
|:--- |:--- |
| `Papers/arxiv-2308.04411/TernaryDeterminant.lean` | Sections 1–2: eq. (1.1), both retrievals of Sylvester's Determinant Identity, Super Jacobson's Lemma over arbitrary rings, Theorem 2.1, eqs. (2.2)–(2.8), matrix equivalence and $\mathrm{SL}$-equivalence of suspended matrices, invertible-case equivalence, and the non-equivalence example over $\mathbb{Z}[X]$. |
| `Papers/arxiv-2308.04411/BinarySpecializations.lean` | Section 3: Example 3.1 ($I - AXB \in \mathrm{GL}_2(S)$ vs. $I - BXA \notin \mathrm{GL}_2(S)$), Theorem 3.2 (equal determinants, traces, and for $n \le 2$ characteristic polynomials of $M_1, M_2, M_3, M_4$), and Example 3.3 (parametric $2 \times 2$ verification family). |
| `Papers/arxiv_2308_04411/` | Umbrella module re-exporting both modules. |

## Source-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2308_04411`.

| Source Item | Lean Declaration(s) |
|:--- |:--- |
| Section 1, eq. (1.1) | `Papers.arxiv_2308_04411.det_add_sub_mul_mul_comm` |
| Section 1, Sylvester retrievals (lines 85–88) | `Papers.arxiv_2308_04411.det_one_sub_mul_comm_of_ternary_one`, `Papers.arxiv_2308_04411.det_one_sub_mul_comm_of_ternary_add` |
| Section 2, Super Jacobson's Lemma (lines 127–130) | `Papers.arxiv_2308_04411.ring_isUnit_add_sub_mul_mul_comm` |
| Section 2, eqs. (2.4)–(2.6) | `Papers.arxiv_2308_04411.fromBlocks_ternary_mul_lower`, `Papers.arxiv_2308_04411.fromBlocks_ternary_mul_upper_left`, `Papers.arxiv_2308_04411.fromBlocks_ternary_mul_upper_right` |
| Section 2, Theorem 2.1, eq. (2.2) & $\mathrm{GL}_n(S)$ | `Papers.arxiv_2308_04411.det_add_sub_mul_mul_comm`, `Papers.arxiv_2308_04411.isUnit_add_sub_mul_mul_comm` |
| Section 2, Theorem 2.1, eq. (2.7) (trace inequality) | `Papers.arxiv_2308_04411.trace_add_sub_mul_mul_ne_of_single`, `Papers.arxiv_2308_04411.exists_trace_add_sub_mul_mul_ne` |
| Section 2, Theorem 2.1, eq. (2.3) (cyclic traces) | `Papers.arxiv_2308_04411.trace_add_sub_mul_mul_cyclic` |
| Section 2, Theorem 2.1 (three distinct determinants) | `Papers.arxiv_2308_04411.cyclicDetWitnessA`, `Papers.arxiv_2308_04411.cyclicDetWitnessB`, `Papers.arxiv_2308_04411.cyclicDetWitnessX`, `Papers.arxiv_2308_04411.det_cyclicDetWitness_axb`, `Papers.arxiv_2308_04411.det_cyclicDetWitness_xba`, `Papers.arxiv_2308_04411.det_cyclicDetWitness_bax`, `Papers.arxiv_2308_04411.det_cyclicDetWitness_pairwise_ne`, `Papers.arxiv_2308_04411.exists_det_add_sub_mul_mul_cyclic_ne` |
| Section 2, eq. (2.8) (invertible-matrix identity) | `Papers.arxiv_2308_04411.inv_mul_add_sub_mul_mul_inv_eq`, `Papers.arxiv_2308_04411.inv_mul_add_sub_mul_mul_comm_inv_eq`, `Papers.arxiv_2308_04411.inv_mul_ternary_inv_eq_comm` |
| Section 2, matrix equivalence & $\mathrm{SL}$-equivalence | `Papers.arxiv_2308_04411.IsEquivalent`, `Papers.arxiv_2308_04411.IsSLEquivalent`, `Papers.arxiv_2308_04411.isSLEquivalent_fromBlocks_ternary`, `Papers.arxiv_2308_04411.isEquivalent_add_sub_mul_mul_comm_of_gl` |
| Section 2, non-equivalence over $\mathbb{Z}[X]$ | `Papers.arxiv_2308_04411.nonEquivWitnessA`, `Papers.arxiv_2308_04411.nonEquivWitnessB`, `Papers.arxiv_2308_04411.nonEquivWitness_add_sub_mul_mul_eq`, `Papers.arxiv_2308_04411.nonEquivWitness_add_sub_mul_mul_comm_eq`, `Papers.arxiv_2308_04411.not_isEquivalent_nonEquivWitness` |
| Section 3, Example 3.1 | `Papers.arxiv_2308_04411.nonSylvesterTernaryA`, `Papers.arxiv_2308_04411.nonSylvesterTernaryX`, `Papers.arxiv_2308_04411.nonSylvesterTernaryB`, `Papers.arxiv_2308_04411.one_sub_nonSylvesterTernaryA_mul_X_mul_B`, `Papers.arxiv_2308_04411.isUnit_one_sub_nonSylvesterTernaryA_mul_X_mul_B`, `Papers.arxiv_2308_04411.det_one_sub_nonSylvesterTernaryA_mul_X_mul_B`, `Papers.arxiv_2308_04411.one_sub_nonSylvesterTernaryB_mul_X_mul_A`, `Papers.arxiv_2308_04411.not_isUnit_one_sub_nonSylvesterTernaryB_mul_X_mul_A`, `Papers.arxiv_2308_04411.det_one_sub_nonSylvesterTernaryB_mul_X_mul_A`, `Papers.arxiv_2308_04411.exists_isUnit_one_sub_mul_mul_not_comm`, `Papers.arxiv_2308_04411.nonSylvesterTernary_add_sub_mul_mul`, `Papers.arxiv_2308_04411.nonSylvesterTernary_add_sub_comm_mul_mul`, `Papers.arxiv_2308_04411.det_nonSylvesterTernary_add_sub_mul_mul`, `Papers.arxiv_2308_04411.det_nonSylvesterTernary_add_sub_comm_mul_mul` |
| Section 3, Theorem 3.2 | `Papers.arxiv_2308_04411.det_one_sub_mul_add_mul_mul_eq_comm`, `Papers.arxiv_2308_04411.det_one_sub_mul_add_mul_mul_eq_mul_sq`, `Papers.arxiv_2308_04411.det_one_sub_comm_add_mul_mul_eq_sq_mul`, `Papers.arxiv_2308_04411.det_binary_specializations_eq`, `Papers.arxiv_2308_04411.trace_one_sub_mul_add_mul_mul_eq_comm`, `Papers.arxiv_2308_04411.trace_one_sub_mul_add_mul_mul_eq_sq_mul`, `Papers.arxiv_2308_04411.trace_one_sub_mul_add_mul_mul_eq_mul_sq`, `Papers.arxiv_2308_04411.trace_binary_specializations_eq`, `Papers.arxiv_2308_04411.charpoly_eq_of_trace_eq_of_det_eq_of_card_le_two`, `Papers.arxiv_2308_04411.charpoly_binary_specializations_eq_of_card_le_two`, `Papers.arxiv_2308_04411.charpoly_binary_specializations_eq_of_le_two` |
| Section 3, Example 3.3 | `Papers.arxiv_2308_04411.binarySpecCheckA`, `Papers.arxiv_2308_04411.binarySpecCheckX`, `Papers.arxiv_2308_04411.binarySpecCheck_one_sub_mul_add_mul_mul`, `Papers.arxiv_2308_04411.binarySpecCheck_one_sub_comm_add_mul_mul`, `Papers.arxiv_2308_04411.binarySpecCheck_one_sub_mul_add_sq_mul`, `Papers.arxiv_2308_04411.binarySpecCheck_one_sub_comm_add_mul_sq`, `Papers.arxiv_2308_04411.binarySpecCheck_sq_mul_eq_mul_sq`, `Papers.arxiv_2308_04411.det_binarySpecCheck_eq`, `Papers.arxiv_2308_04411.trace_binarySpecCheck_eq` |
