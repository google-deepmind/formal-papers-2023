# A Complete Classification of Two-Dimensional Endo-Commutative Algebras Over an Arbitrary Field

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of D. Asrorov, U. Bekbaev, and I. Rakhimov, *A Complete classification of two-dimensional endo-commutative algebras over an arbitrary field* (`arXiv:2304.00491v3`).

## Source & Attribution

- **Title**: *A Complete classification of two-dimensional endo-commutative algebras over an arbitrary field*
- **Author(s)**: D. Asrorov, U. Bekbaev, I. Rakhimov
- **Copyright**: Copyright © 2023 D. Asrorov, U. Bekbaev, I. Rakhimov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00491 (`arXiv:2304.00491v3`); arXiv math.RA (2023; updated 2024-07-08)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, construction, intermediate polynomial system, theorem, and corollary in `main.tex` (`arXiv:2304.00491v3`) is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms. All declarations in `Papers/arxiv_2304_00491/` live inside `namespace Papers.arxiv_2304_00491` and operate on canonical finite- and two-dimensional nonassociative algebra carriers (`NonAssocRing.StructConst2`, `NonAssocRing.StructConst2Alg`, `NonAssocRing.IsEndoCommutative`, `NonAssocRing.IsCurled`, `NonAssocRing.IsZeropotent`, `Matrix.kronecker`, `Module.Basis`, and `NonUnitalAlgEquiv`).

## Module Map

- [`Papers/arxiv_2304_00491/Prerequisites/Algebra/NonAssociative/StructConst2.lean`](Papers/arxiv_2304_00491/Prerequisites/Algebra/NonAssociative/StructConst2.lean): paper-independent coordinate theory for two-dimensional nonassociative algebras, $\mathrm{GL}_2(\mathbb{F})$ isomorphism criteria (`StructConst2Alg.exists_iso_of_finrank_eq_two`, `StructConst2Alg.nonempty_iso_iff_exists_gl2`), and polynomial characterizations of endo-commutativity (`StructConst2Alg.isEndoCommutative_iff_poly`), curled algebras (`StructConst2Alg.isCurled_iff_of_exists_ne_zero_one`, `StructConst2Alg.isCurled_iff_zmod2`), and zeropotency (`StructConst2Alg.isZeropotent_iff`).
- [`Papers/arxiv_2304_00491/`](Papers/arxiv_2304_00491/): root umbrella exporting all formalization modules.
- [`Papers/arxiv_2304_00491/Defs.lean`](Papers/arxiv_2304_00491/Defs.lean): $2 \times 4$ normal-form structure constant matrices (`matA1`–`matA13`, `matA1_2`–`matA12_2`, `matA1_3`–`matA13_3`), catalogs `CatalogChar0`, `CatalogChar2`, `CatalogChar3`, explicit $\mathrm{GL}_2(\mathbb{F})$ isomorphism witnesses, and parameter equivalence relations `EquivChar0`, `EquivChar2`, `EquivChar3`.
- [`Papers/arxiv_2304_00491/GeneralClassificationChar0.lean`](Papers/arxiv_2304_00491/GeneralClassificationChar0.lean): Theorem 1 (`\label{Char0}`, $\mathrm{Char}(\mathbb{F}) \neq 2, 3$).
- [`Papers/arxiv_2304_00491/GeneralClassificationChar2.lean`](Papers/arxiv_2304_00491/GeneralClassificationChar2.lean): Theorem 2 (`\label{Char2}`, $\mathrm{Char}(\mathbb{F}) = 2$).
- [`Papers/arxiv_2304_00491/GeneralClassificationChar3.lean`](Papers/arxiv_2304_00491/GeneralClassificationChar3.lean): Theorem 3 (`\label{Char3}`, $\mathrm{Char}(\mathbb{F}) = 3$).
- [`Papers/arxiv_2304_00491/EndoCommutative.lean`](Papers/arxiv_2304_00491/EndoCommutative.lean): Definition 1, Eq. `(2.1)` (`coordVec_mul`), Lemma 1 (`\label{ECA}`, Eq. `(2.2)`, `isEndoCommutative_iff_msc_kronecker`), Eq. `(2.3)` (`\label{C}`, `isCurled_iff_msc_kronecker`), polynomial system `(2.6)`, Theorem 4, Theorem 5, Corollary 1, and Theorem 6.
- [`Papers/arxiv_2304_00491/Curled.lean`](Papers/arxiv_2304_00491/Curled.lean): Definition 2, zeropotency, curled classifications (Theorems 7–10), and endo-commutative curled classifications (Theorems 11–14).
- [`Papers/arxiv_2304_00491/Witnesses.lean`](Papers/arxiv_2304_00491/Witnesses.lean): unconditional non-degenerate joint-hypothesis witness instantiations across $\mathbb{Q}$, $\mathbb{Z}_2$, $\mathbb{F}_4$, and $\mathbb{Z}_3$.

## Paper-to-Lean Correspondence

| Paper Reference (`main.tex`) | Description | Lean 4 Declaration(s) |
| :--- | :--- | :--- |
| Section 2, Eq. `(2.1)` | Matrix of structure constants (MSC) & $\mathrm{GL}_2(\mathbb{F})$ equivalence | `msc`, `coordVec`, `coordVec_mul`, `NonAssocRing.StructConst2`, `NonAssocRing.StructConst2Alg`, `StructConst2Alg.nonempty_iso_iff_exists_gl2` |
| Theorem 1 | Classification of 2D algebras, $\mathrm{Char}(\mathbb{F}) \neq 2, 3$ | `CatalogChar0`, `EquivChar0`, `classification_char_ne_two_three`, `classification_char_ne_two_three_quot` |
| Theorem 2 | Classification of 2D algebras, $\mathrm{Char}(\mathbb{F}) = 2$ | `CatalogChar2`, `EquivChar2`, `classification_char_eq_two`, `classification_char_eq_two_quot` |
| Theorem 3 | Classification of 2D algebras, $\mathrm{Char}(\mathbb{F}) = 3$ | `CatalogChar3`, `EquivChar3`, `classification_char_eq_three`, `classification_char_eq_three_quot` |
| Section 2, Definition 1 & Lemma 1 (`\label{ECA}`, Eq. `(2.2)`) | Endo-commutative algebras & Kronecker-product criterion | `NonAssocRing.IsEndoCommutative`, `isEndoCommutative_iff_msc_kronecker`, `structConst2Alg_basis`, `msc_structConst2Alg`, `witness_lemma1_msc_kronecker` |
| Section 2, Definition 2 & Eq. `(2.3)` | Curled algebras & MSC coordinate criterion | `NonAssocRing.IsCurled`, `isCurled_iff_msc_kronecker`, `witness_eq2_3_curled_msc` |
| Section 2, Eq. `(2.6)` | 8-equation polynomial system for 2D endo-commutativity | `StructConst2Alg.isEndoCommutative_iff_poly` |
| Theorem 4 | Endo-commutative 2D algebras, $\mathrm{Char}(\mathbb{F}) \neq 2, 3$ | `EndoCatalogChar0`, `EquivEndoChar0`, `classification_endoCommutative_char_ne_two_three`, `classification_endoCommutative_char_ne_two_three_quot`, `theorem4_alpha4_scaling_equiv` |
| Theorem 5 | Endo-commutative 2D algebras, $\mathrm{Char}(\mathbb{F}) = 2$ | `EndoCatalogChar2`, `EquivEndoChar2`, `classification_endoCommutative_char_eq_two`, `classification_endoCommutative_char_eq_two_quot`, `counterexample_theorem5_a4Zero`, `witness_counterexample_theorem5_a4Zero` |
| Corollary 1 | Endo-commutative 2D algebras over $\mathbb{F} = \mathbb{Z}_2$ (20 classes) | `EndoCatalogZMod2`, `classification_endoCommutative_zmod2` |
| Theorem 6 | Endo-commutative 2D algebras, $\mathrm{Char}(\mathbb{F}) = 3$ | `EndoCatalogChar3`, `EquivEndoChar3`, `classification_endoCommutative_char_eq_three`, `classification_endoCommutative_char_eq_three_quot` |
| Section 4, Eqs. `(4.1)`–`(4.4)` | Zeropotent algebras & structure constant criteria for curled algebras | `NonAssocRing.IsZeropotent`, `StructConst2Alg.isCurled_iff_of_exists_ne_zero_one`, `StructConst2Alg.isCurled_iff_zmod2`, `StructConst2Alg.isZeropotent_iff` |
| Theorem 7 | Curled 2D algebras, $\mathrm{Char}(\mathbb{F}) \neq 2, 3$ | `CurledCatalogChar0`, `classification_curled_char_ne_two_three` |
| Theorem 8 | Curled 2D algebras, $\mathbb{F} \neq \mathbb{Z}_2$, $\mathrm{Char}(\mathbb{F}) = 2$ | `CurledCatalogChar2`, `classification_curled_char_eq_two_ne_zmod2` |
| Theorem 9 | Curled 2D algebras over $\mathbb{F} = \mathbb{Z}_2$ (9 classes) | `CurledCatalogZMod2`, `classification_curled_zmod2`, `counterexample_theorem9_omitted_A1_2_zero` |
| Theorem 10 | Curled 2D algebras, $\mathrm{Char}(\mathbb{F}) = 3$ | `CurledCatalogChar3`, `classification_curled_char_eq_three` |
| Theorem 11 | Endo-commutative curled 2D algebras, $\mathrm{Char}(\mathbb{F}) \neq 2, 3$ | `EndoCurledCatalogChar0`, `classification_endoCommutative_curled_char_ne_two_three` |
| Theorem 12 | Endo-commutative curled 2D algebras, $\mathbb{F} \neq \mathbb{Z}_2$, $\mathrm{Char}(\mathbb{F}) = 2$ | `EndoCurledCatalogChar2`, `classification_endoCommutative_curled_char_eq_two_ne_zmod2` |
| Theorem 13 | Endo-commutative curled 2D algebras over $\mathbb{F} = \mathbb{Z}_2$ (7 classes) | `EndoCurledCatalogZMod2`, `classification_endoCommutative_curled_zmod2`, `not_iso_matA4_2_000_010`, `not_iso_matA4_2_100_110` |
| Theorem 14 | Endo-commutative curled 2D algebras, $\mathrm{Char}(\mathbb{F}) = 3$ | `EndoCurledCatalogChar3`, `classification_endoCommutative_curled_char_eq_three` |

## Formalization Notes

Four minor discrepancies in the compiled text of `main.tex` (`arXiv:2304.00491v3`) are noted and reconciled under standard Lean axioms (note that `v3` resolved the `v1` omission of $A_3(1/2, \alpha_4, -1/2)$ and the redundant $A_2(\alpha_1, 0, \beta_2)$ / $A_6(\alpha_1, 0)$ entries in Theorem 4):

1. **Theorem 4 (`\label{char0Endo}`, `main.tex:497–573`, bullets 2, 3, and 6 at `508–518, 530–534`): omitted $\alpha_4$-scaling equivalences**:
   - Theorem 4 lists $A_3(1/2, \alpha_4, 1/2)$, $A_3(1/2, \alpha_4, -1/2)$, and $A_7(1/2, \alpha_4)$ ($\alpha_4 \neq 0$) without printing the scaling equivalences $A_3(1/2, \alpha_4, \pm 1/2) \simeq A_3(1/2, a^2\alpha_4, \pm 1/2)$ and $A_7(1/2, \alpha_4) \simeq A_7(1/2, a^2\alpha_4)$ ($a \neq 0$) inherited from Theorem 1 (`iso_matA3_sq` and `iso_matA7_sq`; contrast bullets 8–10 of Theorem 4 and Theorem 6, which state these equivalences explicitly). `Papers.arxiv_2304_00491.theorem4_alpha4_scaling_equiv` and `Papers.arxiv_2304_00491.witness_theorem4_alpha4_scaling` prove these explicit isomorphisms (e.g., $\alpha_4 = 1$ vs. $\alpha_4 = 4$ over $\mathbb{Q}$), and `Papers.arxiv_2304_00491.EquivEndoChar0` / `classification_endoCommutative_char_ne_two_three_quot` account for them in quotient uniqueness.

2. **Theorem 5 (`main.tex:794–882`, item 3 at `808–815`): missing constraint $\alpha_1 \in \{0, 1\}$ on $A_{4,2}(\alpha_1, \beta_1, 0)$**:
   - Item 3 of Theorem 5 lists $A_{4,2}(\alpha_1, \beta_1, 0)$ as endo-commutative for all $\alpha_1, \beta_1 \in \mathbb{F}$ ($\mathrm{Char}(\mathbb{F}) = 2$). Substituting $A_{4,2}(\alpha_1, \beta_1, 0)$ into system `(2.6)` gives $\alpha_1(\alpha_1 + 1) = 0$, so endo-commutativity holds if and only if $\alpha_1 \in \{0, 1\}$. `Papers.arxiv_2304_00491.counterexample_theorem5_a4Zero` proves that for every field $\mathbb{F}$ with $\mathrm{Char}(\mathbb{F}) = 2$ and every $\alpha_1 \notin \{0, 1\}$, `StructConst2Alg (matA4_2 α₁ β₁ 0)` is not endo-commutative, and `Papers.arxiv_2304_00491.witness_counterexample_theorem5_a4Zero` instantiates this concretely over `GaloisField 2 2`. Restricting `EndoCatalogChar2.a4Zero` to `α₁ = 0 ∨ α₁ = 1` gives the exact classification `Papers.arxiv_2304_00491.classification_endoCommutative_char_eq_two` and `classification_endoCommutative_char_eq_two_quot`.

3. **Theorem 9 (`main.tex:1213–1258`): omitted curled algebra $A_{1,2}(0, 0, 0, 0)$ over $\mathbb{F} = \mathbb{Z}_2$**:
   - Theorem 9 lists $8$ isomorphism classes of non-trivial two-dimensional curled algebras over $\mathbb{Z}_2$, omitting $A_{1,2}(0, 0, 0, 0) = \begin{pmatrix} 0 & 0 & 1 & 0 \\ 0 & 0 & 1 & 0 \end{pmatrix}$. Over $\mathbb{Z}_2$, every $x = x_1 e_1 + x_2 e_2$ satisfies $x^2 = x_1 x_2(e_1 + e_2) = (x_1 x_2) x$, so $A_{1,2}(0, 0, 0, 0)$ is curled, and its parameter tuple $(0, 0, 0, 0) \neq (1, 1, 0, 0)$ in the $A_{1,2}$ family makes it non-isomorphic to all $8$ printed classes. `Papers.arxiv_2304_00491.counterexample_theorem9_omitted_A1_2_zero` proves these facts formally, and `Papers.arxiv_2304_00491.classification_curled_zmod2` establishes the complete $9$-class classification.

4. **Theorem 13 (`\label{13}`, `main.tex:1350–1389, 1390`): parameter label vs. matrix discrepancy on $A_{4,2}$**:
   - Items 3 and 4 of Theorem 13 print the labels $A_{4,2}(0, 1, 0)$ and $A_{4,2}(1, 1, 0)$ next to the matrices $\begin{pmatrix} 0 & 1 & 1 & 0 \\ 0 & 0 & 1 & 1 \end{pmatrix}$ and $\begin{pmatrix} 1 & 1 & 1 & 0 \\ 0 & 0 & 0 & 1 \end{pmatrix}$, whose $\beta_1$ entry is $0$ (i.e., $A_{4,2}(0, 0, 0)$ and $A_{4,2}(1, 0, 0)$). Over $\mathbb{Z}_2$, the basis-change shift $\beta_1 \mapsto \beta_1 + a + a^2 = \beta_1$ leaves $\beta_1$ invariant, so $A_{4,2}(0, 0, 0)$ and $A_{4,2}(1, 0, 0)$ are curled whereas $A_{4,2}(0, 1, 0)$ and $A_{4,2}(1, 1, 0)$ have $b_1 = 1 \neq 0$, are not curled, and are non-isomorphic to the printed matrices. `Papers.arxiv_2304_00491.not_iso_matA4_2_000_010` and `Papers.arxiv_2304_00491.not_iso_matA4_2_100_110` verify this formally alongside the $7$-class classification `Papers.arxiv_2304_00491.classification_endoCommutative_curled_zmod2`.
