# On a Probabilistic Problem on Finite Semigroups (`arXiv:2310.10281`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Attila Nagy and Csaba Tóth, *"On a probabilistic problem on finite semigroups"* (`arXiv:2310.10281`).

## Source & Attribution

- **Title**: *On a probabilistic problem on finite semigroups*
- **Author(s)**: Attila Nagy, Csaba Tóth
- **Copyright**: Copyright © 2023 Attila Nagy, Csaba Tóth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10281 (`arXiv:2310.10281v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- **`Papers.arxiv_2310_10281`** (`Papers/arxiv_2310_10281/`): Root module re-exporting all three submodules.
- **`Papers.arxiv_2310_10281.Preliminaries`** (`Papers/arxiv_2310_10281/Preliminaries.lean`):
  - **Section 1**: Coincidence probability $P_{\theta_S}(S) = |\{(a, b) \in S^2 : (a, b) \in \theta_S\}| / |S|^2$ (`rightRegProb`), the equipartition lower bound $P_{\theta_S}(S) \ge 1 / |S / \theta_S|$ (`one_div_card_le_rightRegProb`), equality iff all $\theta_S$-classes have equal size (`rightRegProb_eq_one_div_card_iff`), and the index-$2$ specialization $P_{\theta_S}(S) = 1/2$ (`rightRegProb_eq_half_iff_of_card_eq_two`).
  - **Section 2**: Right translations (`IsRightTranslation`, `RightTranslation`), inner right translations $\varrho_a$ (`innerRightTranslation`), the right regular representation $\Phi_S$ (`rightRegularRep`) and its congruence kernel $\theta_S$ (`rightRegKernel`), **Remark 2.1** (`card_image_mul_thetaClass`), two-sided semigroup ideals (`TwoSidedIdeal`), Rees congruences and Rees factor semigroups (`TwoSidedIdeal.reesCon`, `ReesQuotient`), retract ideals and retract ideal extensions (`IsRetractIdeal`, `IsRetractLeftZeroByZero`), bands, left/right zero semigroups, semilattices, and zero semigroups, **Lemma 2.2** (`rightRegKernel_eq_top_iff`), **Remark 2.3** (`thetaClass_retract_of_mul_closed`), **Remark 2.4** (`retract_leftZero_extension_props`), left/right commutativity and mediality (`IsLeftCommutative`, `IsRightCommutative`, `IsMedial`), **Lemma 2.5** (`isMedial_iff_quotient_isLeftCommutative`) and its right-commutative counterpart (`isRightCommutative_iff_quotient_comm`), and **Remark 2.6** (`two_elem_isLeftCommutative_classification`).
- **`Papers.arxiv_2310_10281.Constructions`** (`Papers/arxiv_2310_10281/Constructions.lean`):
  - **Construction 3.1**: Algebraic parameters `SemilatticeTwoClassAlg`, semigroup `Constr1Semigroup`, right commutativity and mediality (`constr1_isRightCommutative`, `constr1_isMedial`), $\theta_S$-class characterization (`constr1_rightRegKernel_iff`), index $|S / \theta_S| = 2$ (`constr1_natCard_rightRegKernel_eq_two`), quotient isomorphism $S / \theta_S \cong (\{1, 0\}, \cdot)$ (`constr1_quotient_mulEquiv_twoElemSemilattice`), and Example 1 / **Table 1** (`example1Alg`, `example1_cayley_table`).
  - **Construction 3.2**: Algebraic parameters `ZeroTwoClassAlg`, semigroup `Constr2Semigroup`, right commutativity and mediality (`constr2_isRightCommutative`, `constr2_isMedial`), $\theta_S$-class characterization (`constr2_rightRegKernel_iff`), index $|S / \theta_S| = 2$ (`constr2_natCard_rightRegKernel_eq_two`), quotient isomorphism onto the two-element zero semigroup (`constr2_quotient_mulEquiv_twoElemZeroSemigroup`), and Example 2 / **Table 2** (`example2Alg`, `example2_cayley_table`).
  - **Construction 3.3**: Algebraic parameters `GroupTwoClassAlg`, semigroup `Constr3Semigroup`, right commutativity and mediality (`constr3_isRightCommutative`, `constr3_isMedial`), $\theta_S$-class characterization (`constr3_rightRegKernel_iff`), index $|S / \theta_S| = 2$ (`constr3_natCard_rightRegKernel_eq_two`), quotient isomorphism onto the two-element group (`constr3_quotient_mulEquiv_twoElemGroup`), and Example 3 / **Table 3** (`example3Alg`, `example3_cayley_table`).
  - **Construction 3.4**: Algebraic parameters `RightZeroTwoClassAlg`, semigroup `Constr4Semigroup`, mediality (`constr4_isMedial`), $\theta_S$-class characterization (`constr4_rightRegKernel_iff`), index $|S / \theta_S| = 2$ (`constr4_natCard_rightRegKernel_eq_two`), quotient isomorphism onto the two-element right zero semigroup (`constr4_quotient_mulEquiv_twoElemRightZeroSemigroup`), and Example 4 / **Table 4** (`example4Alg`, `example4_cayley_table`).
- **`Papers.arxiv_2310_10281.Classification`** (`Papers/arxiv_2310_10281/Classification.lean`):
  - **Theorem 3.5** (`medial_natCard_rightRegKernel_eq_two_iff`): Characterization of not necessarily finite medial semigroups $S$ with $|S / \theta_S| = 2$ as semigroups isomorphic to one of Constructions 3.1, 3.2, 3.3, or 3.4.
  - **Corollary 3.6** (`rightCommutative_natCard_rightRegKernel_eq_two_iff`): Characterization of not necessarily finite right commutative semigroups $S$ with $|S / \theta_S| = 2$ as semigroups isomorphic to one of Constructions 3.1, 3.2, or 3.3.
  - **Theorem 3.7** (`finite_medial_rightRegProb_eq_half_iff`): Characterization of finite medial semigroups $S$ with $P_{\theta_S}(S) = 1/2$ as finite semigroups isomorphic to one of Constructions 3.1, 3.2, 3.3, or 3.4 with $|A| = |B|$.
  - **Corollary 3.8** (`finite_rightCommutative_rightRegProb_eq_half_iff`): Characterization of finite right commutative semigroups $S$ with $P_{\theta_S}(S) = 1/2$ as finite semigroups isomorphic to one of Constructions 3.1, 3.2, or 3.3 with $|A| = |B|$.
