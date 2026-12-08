# On the Behavior of Massey Products under Field Extension (`arXiv:2304.10296`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the behavior of Massey products under field extension*
- **Author(s)**: Aleksandar Milivojevic
- **Copyright**: Copyright © 2024 Aleksandar Milivojevic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10296 (`arXiv:2304.10296v2`); DOI: https://doi.org/10.1016/j.jpaa.2024.107645; Journal of Pure and Applied Algebra
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This Lean 4 formalization covers every definition, lemma, proposition, theorem, corollary, remark, and worked example in Sections 1–3 of `arXiv:2304.10296` (`main_revised_2.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Theorem 1.1 (`main_theorem`)**: All four parts (1)–(4) characterizing the behavior of global and individual Massey products under field extension, including (1) real Massey vanishing on $B = A / A^{\ge 3}$ together with existence of a non-trivial degree-`1` triple Massey product on $B \otimes_{\mathbb{R}} \mathbb{C}$ (`truncatedIwasawaComplex_exists_nonTrivial_tripleMassey`) and (3) non-triviality of $\langle [x], [y], [y], [x] \rangle$ over $\mathbb{R}$ together with vanishing after base change to $\mathbb{C}$ (`quadrupleExample_baseChange_complex_masseyTrivial`).
- **Section 2**: Real and complex minimal models of the Iwasawa manifold (`IwasawaModel.lean`), Lemma 2.1 (`iwasawa_H1_cup_eq_zero_imp_smul`), Corollary 2.2 (`iwasawa_masseyTrivial_of_deg_one`), non-triviality of $\langle [\phi_1], [\phi_1], [\phi_2] \rangle$ over $\mathbb{C}$ (`iwasawaComplex_tripleMassey_not_trivial`), Remark 2.3 (`iwasawa_remark_higher_degree_massey`), the truncated real model $B = A / A^{\ge 3}$ (`TruncatedIwasawa.lean`), Remark 2.6 (`truncatedIwasawa_uniform_massey_vanishing`), Corollary 2.4 (`truncatedIwasawa_masseyTrivial`), Proposition 2.5 (`truncatedIwasawa_not_isOneFormal`, `truncatedIwasawa_not_isFormal`), existence of a non-trivial degree-`1` triple Massey product on $B \otimes_{\mathbb{R}} \mathbb{C}$ (`truncatedIwasawaComplex_exists_nonTrivial_tripleMassey`), and Example 2.7 comparing the Iwasawa manifold and $H \times H$ (`HeisenbergProduct.lean`).
- **Section 3.1**: Persistence of non-trivial triple Massey products under arbitrary field extensions (`TauCeti.IsDGAlgebra.isTripleMasseyTrivial_baseChange_iff` in `PaperLib/Algebra/DifferentialGraded/TripleMassey.lean`).
- **Section 3.2**: Construction of the 7-generator CDGA $\Lambda(x_2, y_3, a_4, b_4, u_6, v_6, w_7)$ with $dw = 2xu - a^2 + \theta b^2$ (`QuadrupleMassey.lean`), vanishing of $\langle [x], [y], [y], [x] \rangle$ when $\theta$ is a square and base-change vanishing under square-root and complex field extensions (`QuadrupleMasseyTheorems.lean`: `quadrupleExample_baseChange_masseyTrivial_of_isSquare`, `quadrupleExample_baseChange_complex_masseyTrivial`), non-triviality of $\langle [x], [y], [y], [x] \rangle$ when $\operatorname{char}(\mathbbm{k}) \neq 2$ and $\theta$ is a non-square, and non-triviality of the triple Massey product $\langle [x], [y], [b] \rangle$ (`QuadrupleMasseyObstruction.lean`).
- **Section 3.3**: Persistence of arbitrary $n$-fold Massey products over algebraically closed fields on degree-wise finite-dimensional DGAs (`TauCeti.IsDGAlgebra.isMasseyTrivial_baseChange_iff_of_isAlgClosed` in `PaperLib/Algebra/DifferentialGraded/MasseyProduct.lean`), the Poincaré dualization $P_n^{\mathbbm{k}}(A) = A \oplus D_n A$ and canonical morphism $i \oplus \Phi : P_n^{\mathbbm{k}}(A) \to P_n^{\mathbb{F}}(A \otimes_{\mathbbm{k}} \mathbb{F})$ (`PoincareDualization.lean`), and the alternative proof via Taylor's annihilator/quotient pairing (`TaylorPairing.lean`, Proposition 3.2 `poincareDualization_tripleMassey_persistence`).

## Module Map

### Reusable Library Modules (`PaperLib/Algebra/DifferentialGraded/`)

- `PaperLib/Algebra/DifferentialGraded/MasseyProduct.lean` — General $n$-fold Massey defining systems, Massey products, quasi-isomorphism invariance, base-change persistence, and Proposition 3.1 (`isMasseyTrivial_baseChange_iff_of_isAlgClosed`).
- `PaperLib/Algebra/DifferentialGraded/TripleMassey.lean` — Explicit triple Massey defining systems, indeterminacy closure, 1-quasi-isomorphism invariance, formality vanishing, and Section 3.1 (`isTripleMasseyTrivial_baseChange_iff`).

### Paper Formalization Modules (`Papers/arxiv_2304_10296/`)

- `Papers/arxiv_2304_10296/` — Root entry point re-exporting all formalization modules.
- `Papers/arxiv_2304_10296/ExteriorCDGA.lean` — Graded-commutative exterior algebra CDGA builder on `Fin n → K`.
- `Papers/arxiv_2304_10296/IwasawaModel.lean` — Real and complex Iwasawa manifold models, Lemma 2.1, and Corollary 2.2.
- `Papers/arxiv_2304_10296/IwasawaHigherMassey.lean` — Higher-degree non-trivial triple Massey products on the real Iwasawa model (Remark 2.3).
- `Papers/arxiv_2304_10296/OneFormality.lean` — 1-quasi-isomorphisms, 1-formality, invariance of degree-1 triple Massey products, and field-extension compatibility.
- `Papers/arxiv_2304_10296/TruncatedIwasawa.lean` — Truncated Iwasawa model $B = A / A^{\ge 3}$, Remark 2.6, Corollary 2.4, Proposition 2.5, and complexified non-trivial triple Massey existence (`truncatedIwasawaComplex_exists_nonTrivial_tripleMassey`).
- `Papers/arxiv_2304_10296/HeisenbergProduct.lean` — Rational descent model and Example 2.7 ($H \times H$ vs. the Iwasawa manifold).
- `Papers/arxiv_2304_10296/QuadrupleMassey.lean` — Graded-commutative DGA $\Lambda(x_2, y_3, a_4, b_4, u_6, v_6, w_7)$ with $dw = 2xu - a^2 + \theta b^2$.
- `Papers/arxiv_2304_10296/QuadrupleMasseyTheorems.lean` — Well-definedness, square-root vanishing, and base-change vanishing (`quadrupleExample_baseChange_masseyTrivial_of_isSquare`, `quadrupleExample_baseChange_complex_masseyTrivial`) of $\langle [x], [y], [y], [x] \rangle$ (Section 3.2).
- `Papers/arxiv_2304_10296/QuadrupleMasseyObstruction.lean` — Non-square obstruction for $\langle [x], [y], [y], [x] \rangle$ and non-triviality of $\langle [x], [y], [b] \rangle$ (Section 3.2).
- `Papers/arxiv_2304_10296/PoincareDualization.lean` — Shifted dual complex $D_n A$, Poincaré dualization $P_n^{\mathbbm{k}}(A) = A \oplus D_n A$, graded-commutativity, and CDGA differential (Section 3.3).
- `Papers/arxiv_2304_10296/PoincareDualizationBaseChange.lean` — Canonical maps, volume class $[\omega_A]$, and base-change morphism $i \oplus \Phi : P_n^{\mathbbm{k}}(A) \to P_n^{\mathbb{F}}(A \otimes_{\mathbbm{k}} \mathbb{F})$ (Section 3.3).
- `Papers/arxiv_2304_10296/TaylorAnnihilator.lean` — Kraines indeterminacy, Milivojevic–Stelzig–Zoller invariance, Taylor's ideal/annihilator, and Poincaré duality pairing witness (Section 3.3).
- `Papers/arxiv_2304_10296/TaylorPairing.lean` — Triple Massey persistence via Taylor pairing (Proposition 3.2) and Theorem 1.1 (`main_theorem`).
