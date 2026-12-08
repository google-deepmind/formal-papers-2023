# Idempotents in the Group Algebra of the Infinite Dihedral Group (`arxiv-2310.09591`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`, `module` system) formalization of:

> Ivan Dimitrov, Charles Paquette, David Wehlau, and Tianyuan Xu, *Idempotents in the group algebra
> of the infinite dihedral group*, `arXiv:2310.09591v1` (`inv.tex`, submitted `2023-10-14`).

## Formalization Notes

The note below documents a minor representative-list typo in Theorem 1 of the source paper
(`inv.tex`).

---

### Note 1 — Mixed Representative List in Theorem 1 (Section 1)

#### 1. Exact Source Location

- **File**: `inv.tex`, Section 1, Theorem 1 (lines 152–155):
  > **Theorem 1.** *The algebra $R$ has exactly six conjugacy classes of involutions, namely, those
  > of the elements $1, -1, \frac{1+a}{2}, \frac{1-a}{2}, \frac{1+b}{2}$ and $\frac{1-b}{2}$.*

#### 2. Mathematical Counterexample Explanation

Over any field $\mathbb{K}$ of characteristic different from $2$ (in particular over any
algebraically closed field $\mathbb{K}$ of characteristic different from $2$, such as
$\overline{\mathbb{Q}}$), let $R = \mathbb{K} D_\infty = \mathbb{K}\langle a, b \mid a^2 = b^2 = 1 \rangle$:

1. An **involution** of $R$ is an element $u \in R$ satisfying $u^2 = 1$ (matching the paper's own
   definition in Section 2, line 195, and Section 3, line 291).
2. Each of the four elements $x \in \left\{\frac{1+a}{2}, \frac{1-a}{2}, \frac{1+b}{2}, \frac{1-b}{2}\right\}$
   is a **non-trivial idempotent** ($x^2 = x$ and $x \notin \{0, 1\}$), not an involution:
   $x^2 = x \neq 1$.
3. Moreover, none of $\frac{1 \pm a}{2}, \frac{1 \pm b}{2}$ is conjugate in $R^\times$ to any
   involution $u \in R$: if $u = c^{-1} x c$ with $x^2 = x$ and $u^2 = 1$, then
   $u = u^2 = 1$, forcing $x = c u c^{-1} = 1$, a contradiction.
4. Conversely, the list cannot be read literally as the six conjugacy classes of *idempotents*
   either, because $(-1)^2 = 1 \neq -1$ in characteristic different from $2$, so $-1$ is an
   involution and not an idempotent (the missing trivial idempotent is $0 = \frac{1 + (-1)}{2}$).

In Section 2 (Theorem 2, lines 216–238), the authors state the intended classification of
involutions accurately with representatives $1, -1, a, -a, b, -b$; Theorem 1 in the introduction
inadvertently substituted the four non-trivial idempotents $\frac{1 \pm a}{2}, \frac{1 \pm b}{2}$
for the four non-scalar involutions $\pm a, \pm b$ while keeping $-1$ instead of $0$.

#### 3. Lean 4 Counterexample

Formalized in `Papers/arxiv-2310.09591/InvolutionClassification.lean` (inside
`namespace Papers.arxiv_2310_09591`):

- `MonoidAlgebra.dihedIdemE_sq_ne_one`, `MonoidAlgebra.one_sub_dihedIdemE_sq_ne_one`,
  `MonoidAlgebra.dihedIdemE'_sq_ne_one`, `MonoidAlgebra.one_sub_dihedIdemE'_sq_ne_one`: each of
  $\frac{1-a}{2}, \frac{1+a}{2}, \frac{1-b}{2}, \frac{1+b}{2}$ satisfies $x^2 \neq 1$.
- `MonoidAlgebra.not_exists_sq_eq_one_isConj_dihedIdemE`: none of the four elements
  $\frac{1 \pm a}{2}, \frac{1 \pm b}{2}$ is conjugate to any element $u \in K[D_\infty]$ with
  $u^2 = 1$.
- `MonoidAlgebra.not_isIdempotentElem_neg_one`: $-1 \in K[D_\infty]$ is not idempotent.
- `MonoidAlgebra.not_setOf_involution_conjClasses_eq_literal_main`: over every field $K$ with
  `[NeZero (2 : K)]`, the set of involution conjugacy classes in $K[D_\infty]$ is unequal to
  `{[1], [-1], [(1 + a)/2], [(1 - a)/2], [(1 + b)/2], [(1 - b)/2]}`.
- `MonoidAlgebra.not_setOf_involution_conjClasses_eq_literal_main_algClosureRat` and
  `MonoidAlgebra.not_forall_isAlgClosed_involution_conjClasses_eq_literal_main`: concrete
  unconditional disproof over `AlgebraicClosure ℚ` and refutation of the universally quantified
  literal statement under all original hypotheses (`[Field K] [IsAlgClosed K] [NeZero (2 : K)]`).

#### 4. Sharp Amended Theorems

Formalized in `Papers/arxiv-2310.09591/InvolutionClassification.lean` (inside
`namespace Papers.arxiv_2310_09591`) over any field $K$ with `[NeZero (2 : K)]` (dropping the
unneeded `IsAlgClosed K` assumption):

- **Six conjugacy classes of involutions** (Theorem 2 / repaired Theorem 1 for involutions):
  - `MonoidAlgebra.existsUnique_dihedInvolutionRep_isConj`
  - `MonoidAlgebra.dihedInvolutionConjClassesEquiv`
  - `MonoidAlgebra.card_involution_conjClasses` (`= 6`)
  - `MonoidAlgebra.setOf_involution_conjClasses_eq` (representatives `1, -1, a, -a, b, -b`)
- **Six conjugacy classes of idempotents** (repaired Theorem 1 under $u \mapsto \frac{1+u}{2}$):
  - `MonoidAlgebra.existsUnique_dihedIdempotentRep_isConj`
  - `MonoidAlgebra.dihedIdempotentConjClassesEquiv`
  - `MonoidAlgebra.card_idempotent_conjClasses` (`= 6`)
  - `MonoidAlgebra.setOf_idempotent_conjClasses_eq` (representatives
    `1, 0, (1 + a)/2, (1 - a)/2, (1 + b)/2, (1 - b)/2`)

## Source & Attribution

- **Title**: *Idempotents in the group algebra of the infinite dihedral group*
- **Author(s)**: Ivan Dimitrov, Charles Paquette, David Wehlau, Tianyuan Xu
- **Copyright**: Copyright © 2023 Ivan Dimitrov, Charles Paquette, David Wehlau, Tianyuan Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09591 (`arXiv:2310.09591v1`, submitted `2023-10-14`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Generality

The paper studies involutions, idempotents, primitive idempotents, and principal projective right
ideals $x R$ of the group algebra $R = K[D_\infty]$ (`MonoidAlgebra K (DihedralGroup 0)`) where
$D_\infty = \langle a, b \mid a^2 = b^2 = 1 \rangle$.

While `inv.tex` states its results over an algebraically closed field $\mathbb{K}$ of characteristic
different from $2$, the unique-factorization and $2 \times 2$ Laurent-matrix conjugacy proof uses
no algebraic closure property (even the squares $\delta^2 = \gamma^2$ in `inv.tex` line 346 lie in
$K$ itself, giving $\gamma = \pm \delta$ over any field). Every theorem in this formalization is
therefore proved at its natural generality over an arbitrary field `K` with `[NeZero (2 : K)]` (and
foundational presentations / embeddings over `[CommSemiring K]` or `[CommRing K]`). All paper
declarations live inside `namespace Papers.arxiv_2310_09591`.

## Module Architecture

Exported via `Papers/arxiv_2310_09591/`:

1. `Papers/arxiv-2310.09591/LaurentFactorization.lean` — Reciprocal UFD prime-factorization
   splitting in `LaurentPolynomial K` (`K[T; T⁻¹]`), $2 \times 2$ twisted Laurent matrices
   `LaurentPolynomial.twistingMatrix`, model involution matrices
   `LaurentPolynomial.stdInvolutionMatrix`, and the explicit fraction-field / Laurent conjugators
   `LaurentPolynomial.conjMatrixFrac`, `LaurentPolynomial.conjMatrixLaurent`, and
   `LaurentPolynomial.conjMatrixLaurentInv`.
2. `Papers/arxiv-2310.09591/MatrixEmbedding.lean` — Universal presentation of `DihedralGroup 0` by
   two involutions (`DihedralGroup.liftInvolutionPairEquiv`), the general ring bijection between
   idempotents and involutions up to conjugacy (`IsIdempotentElem.idempotentInvolutionEquiv`,
   `IsIdempotentElem.conjClassesIdempotentEquivInvolution`), algebra presentations and automorphisms
   of `MonoidAlgebra K (DihedralGroup 0)`, Laurent decomposition `dihedOfLaurent` /
   `dihedLaurentDecomp`, injective $2 \times 2$ Laurent matrix embedding `dihedMatrixEmbed`, and
   canonical idempotents `dihedIdemE` ($\frac{1-a}{2}$) and `dihedIdemE'` ($\frac{1-b}{2}$).
3. `Papers/arxiv-2310.09591/InvolutionClassification.lean` — Unit reflection for `dihedMatrixEmbed`,
   membership of $\nu$ and $\nu^{-1}$ in `(dihedMatrixEmbed K).range`
   (`exists_conjMatrixFrac_mem_range_dihedMatrixEmbed`), classification of the `6` conjugacy classes
   of involutions (`dihedInvolutionConjClassesEquiv`, `setOf_involution_conjClasses_eq`), formal
   disproofs of the literal statement of Theorem 1 and classification of the `6` conjugacy classes
   of idempotents (`dihedIdempotentConjClassesEquiv`, `setOf_idempotent_conjClasses_eq`), trace
   characterization and classification of the `4` conjugacy classes of primitive idempotents
   (`isPrimitiveIdempotent_iff_ne_zero_and_ne_one`, `dihedPrimIdemConjClassesEquiv`), and
   non-monomial intended-domain witnesses (`dihedNontrivialInvolution`, `dihedNontrivialPrimIdem`).
4. `Papers/arxiv-2310.09591/SimpleModules.lean` — Principal right ideals `dihedRightIdeal x` over
   `K[DihedralGroup 0]ᵐᵒᵖ`, projectivity, indecomposability, conjugacy invariance, infinite
   $K$-dimensionality of $e R, (1 - e) R, e' R, (1 - e') R$, one-dimensional simple right modules
   `DihedSimpleMod K μ ν` ($S_{\mu,\nu}$), Hom vanishing/non-vanishing items (1)–(4), pairwise
   non-isomorphism and non-conjugacy, and complementary decompositions $x R \oplus (1 - x) R \simeq R$.
5. `Papers/arxiv-2310.09591/ProjectiveModules.lean` — Classification of the `4` isomorphism classes
   of indecomposable projective right modules of the form $x R$
   (`existsUnique_dihedPrimIdem_linearEquiv`, `dihedIndecIdemProjIsoClassesEquiv`,
   `card_dihedIndecIdemProj_isoClasses`, `existsUnique_moduleCat_iso_dihedPrimIdem`), equivalence
   $x R \simeq_R y R \iff \mathrm{IsConj}\, x\, y$ for idempotents in $K[D_\infty]$
   (`nonempty_dihedRightIdeal_linearEquiv_iff_isConj`), categorical refutation of
   `TauCeti.IsKrullSchmidt` for both finitely generated projective right $K[D_\infty]$-modules
   (`not_isKrullSchmidt_finiteProjectiveModules`) and `FGModuleCat K[DihedralGroup 0]ᵐᵒᵖ`
   (`not_isKrullSchmidt_fgModuleCat`), and the `TauCeti.ExactK0` relation
   $[e R] + [(1 - e) R] = [R] = [e' R] + [(1 - e') R]$.

## Source-to-Lean Correspondence

All Lean declarations below reside in `namespace Papers.arxiv_2310_09591`.

| Source item (`inv.tex`) | Lean declaration(s) (under `Papers.arxiv_2310_09591`) |
|:--- |:--- |
| Theorem 1 (Section 1, lines 152–155) | Literal statement disproved in `MonoidAlgebra.not_setOf_involution_conjClasses_eq_literal_main`, `MonoidAlgebra.not_setOf_involution_conjClasses_eq_literal_main_algClosureRat`, `MonoidAlgebra.not_forall_isAlgClosed_involution_conjClasses_eq_literal_main`; repaired in `MonoidAlgebra.setOf_involution_conjClasses_eq` and `MonoidAlgebra.setOf_idempotent_conjClasses_eq` |
| Idempotent–involution correspondence (lines 193–196) | `IsIdempotentElem.idempotentInvolutionEquiv`, `IsIdempotentElem.isConj_two_mul_sub_one_iff`, `IsIdempotentElem.conjClassesIdempotentEquivInvolution` |
| Matrix embedding $\iota : R \hookrightarrow M_{2 \times 2}(\mathcal{A})$ (Section 2, eq. (1), lines 198–213) | `MonoidAlgebra.dihedAlgHomEquivSemidirectPair`, `MonoidAlgebra.dihedOfLaurent`, `MonoidAlgebra.dihedLaurentDecomp`, `MonoidAlgebra.dihedMatrixEmbed`, `MonoidAlgebra.dihedMatrixEmbed_injective`, `MonoidAlgebra.mem_range_dihedMatrixEmbed_iff` |
| Theorem 2 (Section 2, lines 216–238, 471–474) | `MonoidAlgebra.existsUnique_dihedInvolutionRep_isConj`, `MonoidAlgebra.dihedInvolutionConjClassesEquiv`, `MonoidAlgebra.card_involution_conjClasses`, `MonoidAlgebra.setOf_involution_conjClasses_eq` |
| Corollary 3 (primitive idempotents, lines 247–249, 472–474) | `MonoidAlgebra.isPrimitiveIdempotent_iff_ne_zero_and_ne_one`, `MonoidAlgebra.existsUnique_dihedPrimIdem_isConj`, `MonoidAlgebra.dihedPrimIdemConjClassesEquiv`, `MonoidAlgebra.card_primitiveIdempotent_conjClasses`, `MonoidAlgebra.setOf_primitiveIdempotent_conjClasses_eq` |
| Proposition 4 (Section 2, lines 253–266) | `MonoidAlgebra.DihedSimpleMod`, `MonoidAlgebra.instIsSimpleModuleDihedSimpleMod`, `MonoidAlgebra.subsingleton_hom_dihedIdemE` (and `1 - e`, `e'`, `1 - e'` counterparts), `MonoidAlgebra.nonempty_dihedRightIdeal_dihedPrimIdem_linearEquiv_iff`, `MonoidAlgebra.existsUnique_dihedPrimIdem_linearEquiv`, `MonoidAlgebra.dihedIndecIdemProjIsoClassesEquiv`, `MonoidAlgebra.card_dihedIndecIdemProj_isoClasses`, `MonoidAlgebra.existsUnique_moduleCat_iso_dihedPrimIdem` |
| Failure of Krull–Schmidt & $K_0$ relation (Section 2, lines 268–274) | `MonoidAlgebra.dihedRightIdealDecompositionEquiv`, `MonoidAlgebra.biproductDihedDecompEIsoE'`, `MonoidAlgebra.not_exists_equiv_iso_dihedDecompE_dihedDecompE'`, `MonoidAlgebra.not_isKrullSchmidt_finiteProjectiveModules`, `MonoidAlgebra.not_isKrullSchmidt_fgModuleCat`, `MonoidAlgebra.exactK0_dihedPrimIdem_zero_add_one_eq_two_add_three` |
| Reciprocal UFD prime splitting (Section 3, lines 299–375) | `LaurentPolynomial.exists_prime_factorization_of_twistingMatrix_sq_eq_one`, `LaurentPolynomial.leftSplitFactor_mul_rightSplitFactor`, `LaurentPolynomial.conjParamA`, `LaurentPolynomial.conjParamB`, `LaurentPolynomial.conjMatrixFrac` |
| Proposition 5 (Section 3, lines 380–469) | `LaurentPolynomial.conjMatrixFrac_eq_map_conjMatrixLaurent`, `LaurentPolynomial.isUnit_conjMatrixFrac`, `LaurentPolynomial.inv_conjMatrixFrac_eq_map_conjMatrixLaurentInv`, `LaurentPolynomial.inv_conjMatrixFrac_mul_map_twistingMatrix_mul_conjMatrixFrac`, `MonoidAlgebra.exists_conjMatrixFrac_mem_range_dihedMatrixEmbed` |
