# On Order Units in the Augmentation Ideal (`arXiv:2301.07590`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Piotr Mizerka and Piotr W. Nowak, *On order units in the augmentation ideal* (`main.tex`).

## Formalization Notes

None.

A line-by-line audit of `main.tex` (Piotr Mizerka and Piotr W. Nowak, *On order units in the augmentation ideal*, `arXiv:2301.07590`, published in *Proceedings of the American Mathematical Society*, 2024-03-01, DOI `https://doi.org/10.1090/proc/16699`) found no mathematical discrepancies in any compiled definition, theorem, lemma, remark, or proof.

## Source & Attribution

- **Title**: *On order units in the augmentation ideal*
- **Author(s)**: Piotr Mizerka, Piotr W. Nowak
- **Copyright**: Copyright © 2024 Piotr Mizerka, Piotr W. Nowak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.07590 (`arXiv:2301.07590v2`); DOI: https://doi.org/10.1090/proc/16699; *Proceedings of the American Mathematical Society* (2024-03-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2301_07590/` and `Papers/arxiv_2301_07590/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Complete formalization under standard Lean axioms**: Every definition, theorem, lemma, remark, and concrete non-example from `main.tex` is formalized inside `namespace Papers.arxiv_2301_07590` with zero `sorry`s, using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Canonical carriers**: Real group $\star$-algebras `MonoidAlgebra ℝ G` (`open scoped GroupStarAlgebra`), two-sided augmentation ideals and powers `MonoidAlgebra.augIdeal ℝ G ^ n`, matrix spaces `Matrix ι ι (MonoidAlgebra ℝ G)` and `Papers.arxiv_2301_07590.matrixIdealSubmodule`, the Hermitian-square cone `StarAlgebra.sumOfHermitianSquares`, order units `StarAlgebra.IsOrderUnit`, `ℝ`-linear group representations `Rep ℝ G`, and first group cohomology `groupCohomology`.
- **Reusable infrastructure**: General Hermitian-square cones, order-unit permanence, and `1` as an order unit in `ℝ[G]` and `M_n(ℝ[G])` live in `PaperLib.Algebra.Star.HermitianCone`; augmentation ideal powers, word-product spanning families, and the equivalence $I[G]^2 = I[G] \iff |G^{\mathrm{ab}}| < \infty$ live in `PaperLib.Algebra.MonoidAlgebra.AugmentationPower`.

## Module Structure & Source Correspondence

All paper-level Lean declarations listed below live in `namespace Papers.arxiv_2301_07590`.

| Source section / label | Mathematical content | Lean module & declarations |
|:--- |:--- |:--- |
| Section 1 | Matrix spaces $M_k(I[G])$, column vector $d = [1 - s]_{s \in S}$, codifferential $D(\xi) = d^* \xi d$, family $\square_n$, Ozawa's Lemma ($\Delta = \square_1$ is an order unit in $I[G]$) | `DiagonalOrderUnits.lean`, `MainTheorem.lean`: `matrixIdealSubmodule`, `codiffColMatrix`, `codiffMap`, `squareElem`, `squareElem_one_eq_laplacian`, `isOrderUnit_laplacian` |
| Theorem 1 | If $G^{\mathrm{ab}}$ is finite and $S$ generates $G$, then for every $n \ge 1$, $\square_n$ is an order unit in $I[G]$, $\operatorname{diag}(\square_n)$ is an order unit in $M_{\|S\| \times \|S\|}(I[G])$, and $\square = \frac{1}{4}\square_2$ is an order unit in $I[G]$ | `MainTheorem.lean`: `mainTheorem`, `isOrderUnit_squareElem`, `isOrderUnit_diagonal_fin_squareElem`, `isOrderUnit_diagonal_squareElem`, `isOrderUnit_ozawa_square` |
| Section 2, Lemmas 2–3 | $2 \times 2$ Hermitian-square decomposition $E_{s,t}(\pm g) + \square_{s,t} \in \Sigma^2$; if $u$ is an order unit in $I^{2n}[G]$, then $\operatorname{diag}_k(u)$ is an order unit in $M_{k \times k}(I^{2n}[G])$ | `DiagonalOrderUnits.lean`: `offDiagWordMatrix`, `diagWordSquareMatrix`, `offDiagWordMatrix_add_diagWordSquareMatrix_mem_sumOfHermitianSquares`, `isOrderUnit_diagonal_of_isOrderUnit_augIdeal_pow`, `isOrderUnit_diagonal_fin_of_isOrderUnit_augIdeal_pow` |
| Section 3, Lemma 4 | Equivalence between $I[G]^2 = I[G]$, injectivity of $H^1(G, M) \to H^1(G, N)$ for trivial $M \hookrightarrow N$, surjectivity of $D \colon M_{\|S\|\times\|S\|}(I[G]) \to I[G]$, and finiteness of $G^{\mathrm{ab}}$ | `CodifferentialSurjectivity.lean`, `MainTheorem.lean`: `augCodiffMap`, `leftTranslateRep`, `rightTranslateRep`, `tfae_augIdeal_idempotent`, `tfae_finite_abelianization_augIdeal_idempotent` |
| Section 3, Remark 5 | Direct algebraic surjectivity proof of $D$ from $I[G] = I^3[G]$ | `CodifferentialSurjectivity.lean`: `surjective_augCodiffMap_of_augIdeal_sq_eq_self`, `surjective_augCodiffMap_of_finite_abelianization` |
| Section 4, Remark 1 | Alternative proof of Ozawa's Lemma by transporting $1 \in M_{\|S\|\times\|S\|}(\mathbb{R}G)$ along surjective $D$ | `MainTheorem.lean`: `codiffMap_top_eq_augIdeal`, `isOrderUnit_laplacian_via_codiffMap` |
| Section 4, Remark 2 | Surjectivity of $D \colon M_{\|S\|\times\|S\|}(I^m[G]) \to I^{m+2}[G]$ for any finitely generated $G$, symmetry-free diagonal lifting, order-unit permanence for $u_n \in I^{2(n_0 + n)}[G]$, and $\square \in I^4[G]$ | `MainTheorem.lean`: `codiffMap_matrixIdealSubmodule_augIdeal_pow_eq`, `isOrderUnit_diagonal_of_closure_eq_top`, `iterCodiffDiag`, `isOrderUnit_iterCodiffDiag`, `isOrderUnit_squareElem_two_augIdeal_pow_four`, `isOrderUnit_ozawa_square_augIdeal_pow_four` |
| Section 4, Remark 3 | Explicit preimages $\Delta^2 = D(d d^*)$ and $\mathrm{Sq} = D(\widetilde{\mathrm{Sq}})$ | `MainTheorem.lean`: `squareElem_one_sq_eq_codiffMap`, `ozawaSqElem`, `ozawaSqPreimage`, `ozawaSqElem_eq_codiffMap`, `ozawaSqElem_mem_sumOfHermitianSquares` |
| Concrete witnesses & sharpness (Section 3 non-examples & boundary checks) | Non-abelian infinite finite-abelianization witness $C_2 * C_3 \cong \mathrm{PSL}_2(\mathbb{Z})$, finite witness $S_3$, torsion-free nilpotent Heisenberg non-example $H_3(\mathbb{Z})$, and sharpness on $\mathbb{Z}$ | `Witnesses.lean`: `mainTheorem_c2c3FreeProd`, `tfae_c2c3FreeProd`, `mainTheorem_sym3`, `augIdeal_sq_ne_self_heisenbergInt`, `exists_not_injective_groupCohomology_H1_heisenbergInt`, `not_isOrderUnit_augIdeal_squareElem_zero_int`, `not_isOrderUnit_augIdeal_squareElem_two_int` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build PaperLib.Algebra.Star.HermitianCone PaperLib.Algebra.MonoidAlgebra.AugmentationPower
lake exe axioms --module 'Papers.arxiv_2301_07590'
```
