# Bilinear Forms, Schur Multipliers, Complete Boundedness and Duality (`arXiv:2301.05005`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Erik Christensen's paper *Bilinear forms, Schur multipliers, complete
boundedness and duality* (`arXiv:2301.05005`, *Mathematica Scandinavica*).

## Formalization Notes

Source: Erik Christensen, *Bilinear forms, Schur multipliers, complete boundedness and duality*,
`arXiv:2301.05005` (`DOI: 10.7146/math.scand.a-140205`, Mathematica Scandinavica).

None.

## Source & Attribution

- **Title**: *Bilinear forms, Schur multipliers, complete boundedness and duality*
- **Author(s)**: Erik Christensen
- **Copyright**: Copyright © 2023 Erik Christensen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05005 (`arXiv:2301.05005v1`); DOI: https://doi.org/10.7146/math.scand.a-140205; Mathematica Scandinavica
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, proposition, theorem, corollary, and mathematical remark in
`main.tex` is formalized in `namespace Papers.arxiv_2301_05005`
and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
external `megatheorem` axioms and zero conditional hypotheses.

Reusable paper-independent operator-space infrastructure — Smith's finite-dimensional target
theorem (`u.cbNorm = ‖u.opAmplify d d‖` for `d = max (dim H₁) (dim H₂)`) and operator-valued
Christensen–Sinclair multilinear matrix amplifications (`opMatrixAmplify`, `opCbNorm`) — is
formalized in `PaperLib/Analysis/OperatorSpace/ValuedMultilinear.lean` under standard Lean
axioms.

## Module Overview

| Module | Contents & Source Correspondence |
|:--- |:--- |
| `Papers/arxiv_2301_05005/Operators.lean` | Rectangular operator space bridges (`rectCLM`, `rectMat`), column/row embeddings (`colVec`, `rowVec`), diagonal C⋆-representation (`diagCStarRep`), Frobenius norm (`frobNorm`), column/row diagonal identities, trace inner product (`traceInner`, , ), polar sets (`polarSet`, ), the linear/bilinear interpretations `opF`, `opG` (Section 2 Definition), `formB`, `schurS`, `bilinT`, and Stinespring ambient maps (`stinespringV`, `stinespringLam`, `stinespringRho`, ). |
| `Papers/arxiv_2301_05005/RankReduction.lean` | Exact-rank product reduction (`exists_rank_reduction_factorization`, `exists_rank_reduction_conjTranspose_mul`, Lemma ) and column-normalized diagonal factorization of unit-Frobenius matrices (`exists_colNorm_diagonal_factorization`, `frobenius_norm_mul_diagonal_le_one`, Lemma ). |
| `Papers/arxiv_2301_05005/SchurFactorization.lean` | Zero-padding invariance, complete boundedness and norm equality `(schurS X).cbNorm = ‖schurS X‖` for Schur multipliers, Christensen's column-norm bound (`schurMultiplierNorm_conjTranspose_mul_le`, Proposition ), and exact-rank norm-optimal Schur factorization (`exists_exact_rank_schur_factorization`, `exists_exact_rank_schur_factorization_stinespring`, Theorem , Proposition ). |
| `Papers/arxiv_2301_05005/GrothendieckConstants.lean` | Complex Grothendieck constant `complexGrothendieckConst` ($K_G^{\mathbb{C}}$) and little Grothendieck constant `littleGrothendieckConst` ($k_G^{\mathbb{C}}$), padding invariance for `formB` and `opF`, vector-valued Grothendieck inequalities, and square-amplification upper-bound characterizations. |
| `Papers/arxiv_2301_05005/LinearBilinearFactorization.lean` | Reverse Stinespring completely bounded norm bounds and norm-optimal matrix factorizations with Stinespring representations for `opF` (`exists_unit_opF_factorization`, `exists_opF_factorization`, Theorem ), `opG` (`exists_unit_opG_factorization`, `exists_opG_factorization`, Theorem ), and `formB` (`exists_grothendieck_factorization`, `exists_unit_formB_factorization`, `exists_formB_factorization`, Eq. , Theorem ). |
| `Papers/arxiv_2301_05005/BilinearSchurT.lean` | Complete boundedness (`isOpCompletelyBounded_bilinT`), exact-rank norm-optimal factorization and Stinespring representation (`exists_exact_rank_bilinT_factorization`, `exists_exact_rank_bilinT_factorization_stinespring`, Theorem ), norm equality `‖bilinT X‖ = (bilinT X).opCbNorm` (Corollary ), and unit-ball characterizations (Proposition  and Remark). |
| `Papers/arxiv_2301_05005/UnitBalls.lean` | The six canonical matrix unit balls (`unitBallB`, `unitBallS`, `unitBallCB`, `unitBallCS`, `unitBallCF`, `unitBallCT`, Eq. ), convexity/compactness/bipolar equalities, Schur unit-ball factorizations (Proposition  and Remark), classical polarity `unitBallB m n = polarSet (unitBallS m n)`, and Grothendieck's rank-one closed convex hull theorem (`mem_closedConvexHull_rankOne_grothendieck`, Theorem ). |
| `Papers/arxiv_2301_05005/Duality.lean` | Compactness/bipolarity of `unitBallCT`, unit-ball factorizations (`unitBallCF_eq_factorization`, `unitBallCB_eq_factorization`, `unitBallCT_eq_factorization`, Propositions , , ), full polar duality (`unitBallCB_eq_polarSet_unitBallCS`, `unitBallCF_eq_polarSet_unitBallCT`, Theorem : , , ), `min m n`-amplification and Haagerup row-column attainment (`cbNorm_formB_eq_norm_matrixAmplify_min`, Corollary , Remark ), and square-amplification supremum formulas for $k_G^{\mathbb{C}}$ and $K_G^{\mathbb{C}}$ (Theorem ). |
| `Papers/arxiv_2301_05005/` | Top-level umbrella exporting all modules of `Papers.arxiv_2301_05005`. |
