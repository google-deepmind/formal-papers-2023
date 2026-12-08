# Ehresmann–Schein–Nambooripad Theorems for Classes of Biunary Semigroups

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Tim Stokes**, *"Ehresmann-Schein-Nambooripad theorems for classes of
biunary semigroups"*, `arXiv:2305.08064v2`.

## Formalization Notes

One typographical transposition in the printed right match-up law in Section 2.1, Definition 2.2
($D(R(x)y) = R(x D(R(y)x))$ vs. the intended dual $D(R(x)y) = R(x D(R(x)y))$) is recorded below
together with its verified counterexample
`Papers.arxiv_2305_08064.not_forall_printed_rightMatchUp_partialFnBiunary_bool` in
$PT(\mathrm{Bool})$.

### 1. Typographical Transposition in the Printed Right Match-Up Law (Section 2.1, Definition 2.2)

- **Source location (`arXiv:2305.08064v2`)**: Section 2.1, Definition 2.2, fifth bullet (`main.tex`,
  line 170), and Section 2.4, Proposition 2.8 (`main.tex`, lines 246–254).
- **Printed statement**: Definition 2.2 defines the *right match-up condition* on a precat-semigroup
  $S$ as the identity
  $$D(R(x)y) = R(x D(R(y)x))$$
  alongside the *left match-up condition* $R(x D(y)) = D(R(x D(y)) y)$. Proposition 2.8 then states
  that any cat-semigroup $S$ satisfying $R(s D(t)) = D(R(s) t)$ satisfies both match-up conditions,
  so that the strong match-up conditions imply the match-up conditions.
- **Note**: In the innermost product of the printed right match-up formula, the
  factors $R(x)$ and $y$ are transposed to $R(y)x$. Under the printed formula
  $D(R(x)y) = R(x D(R(y)x))$, Proposition 2.8 does not hold on canonical examples satisfying all
  standing assumptions of the paper. Specifically, let $X = \{\mathrm{false}, \mathrm{true}\}$
  ($\mathrm{Bool}$), which is non-empty, and consider the biunary semigroup $PT(X)$ of partial
  functions on $X$ (`Papers.arxiv_2305_08064.PartialFnBiunary Bool`), which is an Ehresmann
  semigroup and hence localisable, a cat-semigroup, and a model of the strong match-up conditions
  (including $R(s D(t)) = D(R(s) t)$). Taking $x = \{(\mathrm{true}, \mathrm{false})\}$ and
  $y = \{(\mathrm{false}, \mathrm{false})\}$ gives $R(x) = \{(\mathrm{false}, \mathrm{false})\}$ and
  $D(R(x)y) = \{(\mathrm{false}, \mathrm{false})\}$, whereas $R(y)x = \emptyset$ so
  $R(x D(R(y)x)) = \emptyset \neq D(R(x)y)$.
- **Verified Lean counterexample**:
  `Papers.arxiv_2305_08064.not_forall_printed_rightMatchUp_partialFnBiunary_bool` in
  `Papers/arxiv_2305_08064/VarietiesAndExamples.lean` refutes
  `∀ x y : PartialFnBiunary Bool, domOp (ranOp x * y) = ranOp (x * domOp (ranOp y * x))`,
  while `Papers.arxiv_2305_08064.PartialFnBiunary Bool` carries verified instances of
  `Papers.arxiv_2305_08064.IsEhresmann`, `Papers.arxiv_2305_08064.IsLocalisable`,
  `Papers.arxiv_2305_08064.IsCatSemigroup`, and `Papers.arxiv_2305_08064.IsStrongMatchUp`.
- **Formalized statement**: Replacing the transposed subterm $R(y)x$ with the left-right dual subterm
  $R(x)y$ yields the intended dual law
  $$D(R(x)y) = R(x D(R(x)y)),$$
  which matches the factorization $s t = (s D(R(s)t))(R(s)t)$ and restricted-product expression
  $(s \mid D(R(s) \mid t)) \circ (R(s) \mid t)$ given in Section 2.4 (`main.tex`, lines 253–254).
  This law is formalized as `Papers.arxiv_2305_08064.IsRightMatchUp` in
  `Papers/arxiv_2305_08064/PrecatSemigroup.lean`, and Proposition 2.8
  (`Papers.arxiv_2305_08064.isMatchUp_of_ranOp_mul_domOp_eq` and
  `Papers.arxiv_2305_08064.IsStrongMatchUp.toIsMatchUp` in
  `Papers/arxiv_2305_08064/VarietiesAndExamples.lean`) together with all subsequent results in
  Sections 2–4 are proved in full generality using it.

## Source & Attribution

- **Title**: *Ehresmann-Schein-Nambooripad theorems for classes of biunary semigroups*
- **Author**: Tim Stokes (Department of Mathematics, University of Waikato)
- **Source**: https://arxiv.org/abs/2305.08064 (`arXiv:2305.08064v2`, May 2023)
- **Copyright**: Copyright © 2023 Tim Stokes (retained under the Creative Commons license below)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work and this adaptation are provided "as-is" and
  without warranties or representations of any kind, as set forth in Section 5 of `CC BY 4.0`.
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_08064/`, together
  with `Papers/arxiv_2305_08064/`, and `README.md`, constitute an AI-generated
  formalization in Lean 4 adapted from the preprint `arXiv:2305.08064v2`.
- **Non-Endorsement**: Nothing in this formalization implies any endorsement by, or affiliation
  with, the original author.

## Scope & Summary

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, and
canonical or separating examples in Sections 1–4 of `arXiv:2305.08064v2` inside
`namespace Papers.arxiv_2305_08064`. Every declaration is verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`); no additional axioms, external pillar postulates, or
conditional open-conjecture hypotheses are used, and no sections of the preprint are omitted.

## Mathematical Overview

Stokes establishes object-preserving Ehresmann–Schein–Nambooripad (ESN) **category isomorphisms**
(rather than merely equivalences of categories, and without requiring partial orders on arrows or
special algebraic structure on identities) between varieties of biunary *cat-semigroups*
$(S, \cdot, D, R)$ and corresponding classes of *categories with biaction* $(C, \circ, D, R, \mid)$
whose morphisms are biaction functors:

1. **General one-sided ESN theorem (Theorem 4.10)**: Cat-semigroups satisfying the left match-up
   condition $R(x D(y)) = D(R(x D(y)) y)$ are isomorphic as a category to categories with biaction
   satisfying `(LMU)`, `(TC4L)`, and associativity of the left pseudoproduct
   $s \otimes_l t = (s \mid D(t)) \circ (R(s \mid D(t)) \mid t)$.
2. **One-sided semi-localisable and restriction specializations (Theorem 4.11 & Corollary 4.12)**:
   Restricting the general isomorphism eliminates the explicit associativity axiom on
   $\otimes_l$ for left semi-localisable semigroups (corresponding to `(TC3)`, `(TC4L)`, and
   `(TC5a)`) and left restriction semigroups with range (adding commutativity of identity actions
   and $s \mid e = D(s \mid e) \mid s$), covering non-localisable examples such as binary relations
   $Rel^d(X)$ under demonic composition $\circledast$, as well as recovering the FitzGerald–Kinyon
   isomorphism for localisable semigroups and transcription categories and Lawson's isomorphism for
   Ehresmann semigroups and categories with Ehresmann biaction.
3. **Two-sided match-up, DRC, and strong match-up ESN theorems (Theorem 4.16, Corollary 4.18,
   Corollary 4.20, Theorem 4.25)**: Under `(TC4)`, the left and right pseudoproducts coincide with
   the symmetric triple composite
   $s \otimes t = (s \mid D(R(s) \mid D(t))) \circ (R(s) \mid D(t)) \circ (R(R(s) \mid D(t)) \mid t)$,
   and associativity of $\otimes$ is characterized equationally by `(TC7)` (and combined with
   `(TC4)` by `(TC7')`), yielding category isomorphisms for cat-semigroups satisfying both match-up
   conditions, DRC-semigroups, and cat-semigroups satisfying the strong match-up conditions via
   `(SMU)`.

## Module Structure

All declarations in the modules below live inside `namespace Papers.arxiv_2305_08064`:

| Module | Paper Sections (`arXiv:2305.08064v2`) | Principal Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_08064/PrecatSemigroup.lean` | Sections 1, 2.1–2.7 | `BiunarySemigroup`, `BiunaryHom`, `BiunaryEquiv`, `BiunarySubsemigroup`, `BiunaryCon`, universal-algebraic `BiunaryVariety` & `BiunaryQuasivariety`, `IsPrecatSemigroup` and all subclass mixins (`IsCatSemigroup`, `IsLeftCongruence`, `IsRightCongruence`, `IsWeakCongruence`, `IsLeftMatchUp`, `IsRightMatchUp`, `IsMatchUp`, `IsStrongMatchUp`, `IsLeftSemiLocalisable`, `IsLocalisable`, `IsEhresmann`, `IsDAmple`, `IsLeftRestrictionWithRange`), and $PT(X)$ (`PartialFnBiunary`) |
| `Papers/arxiv_2305_08064/VarietiesAndExamples.lean` | Sections 1, 2.2–2.7 | Proper-quasivariety proof for cat-semigroups (`CatQvCarrier`, `isProperQuasivariety_isCatSemigroup`, Corollary 2.6), variety characterizations (Propositions 2.7–2.9, Corollary 2.10, Lemma 2.11, Corollary 2.12, Proposition 2.15, Corollary 2.16, Proposition 2.17, Theorem 2.18), `IsDRCSemigroup`, non-localisable strong-match-up band (`StrongNotLocCarrier`), and canonical models $Rel(X)$ (`RelBiunary`), $I(X)$ (`PartialBijBiunary`), and demonic relations $Rel^d(X)$ (`DemonicRelBiunary`) |
| `Papers/arxiv_2305_08064/BiactionCategory.lean` | Sections 1, 2.2, 2.5, 3 | `ObjectFreeCategory` and equivalence with `CategoryTheory.SmallCategory`, restricted product category ${\mathcal C}(S)$ (Definition 2.3), `BiactionCategory`, `(TC3)`–`(TC5)`, `IsTranscription`, `IsEhresmannBiaction`, factor comparison (Proposition 2.14), match-up characterizations (Propositions 3.4, 3.5), non-isomorphic cat-semigroups with equal biaction category (`SameBiactionElem`), three-element `(TC4a)` counterexample (`TC4aCounterexampleCarrier`), and `BiactionFunctor` (Definition 3.6) |
| `Papers/arxiv_2305_08064/LeftExtension.lean` | Section 4 intro, Subsection 4.1 | `IsLMU`, `IsRMU`, `leftPseudoproduct` ($\otimes_l$), `rightPseudoproduct` ($\otimes_r$), `leftExtensionBiunary` (${\mathcal S}(C)$), `IsTC4L` & `IsTC4R` and equivalence with `IsTC4` (Proposition 4.5), extension laws (Lemma 4.6, Proposition 4.7, Corollary 4.8), three-element non-associative example `notAssocBiactionCategory` (Example 4.9), general ESN 1-isomorphism `catSemigroupLeftMatchUpCatIso` in `Cat.{u, u + 1}` (Theorem 4.10), and generic full-subcategory restriction `restrictESNCatIso` |
| `Papers/arxiv_2305_08064/SemiLocalisable.lean` | Section 1, Subsections 4.1–4.2 | Associativity and `(LMU)` from `(TC3)`, `(TC4L)`, and `(TC5a)` (Theorem 4.11), restricted ESN 1-isomorphisms `leftSemiLocalisableESNCatIso` (Theorem 4.11), `leftRestrictionWithRangeESNCatIso` (Corollary 4.12), `localisableTranscriptionESNCatIso` (FitzGerald–Kinyon), and `ehresmannBiactionESNCatIso` (Lawson), plus comparison of ${\mathcal C}(Rel^d(X))$ and ${\mathcal C}(Rel(X))$ (`relDemonicObjectFreeIso`, `demonicRel_leftAct_eq_rel_leftAct`, `exists_demonicRel_rightAct_ne_rel_rightAct`) |
| `Papers/arxiv_2305_08064/MatchUpESN.lean` | Subsections 4.3, 4.4 | Coincidence of $\otimes_l$, $\otimes_r$, and symmetric triple product under `(TC4)` (Proposition 4.13), `pseudoproduct`, `(TC7)` and `(TC7')` characterizations of associativity (Proposition 4.17, Lemma 4.19), `(SMU)` and two-factor pseudoproduct (Propositions 4.22–4.24), and ESN 1-isomorphisms `matchUpESNCatIso` (Theorem 4.16), `matchUpTC7ESNCatIso` (Corollary 4.18), `matchUpTC7PrimeESNCatIso` (Corollary 4.20), `drcESNCatIso`, and `strongMatchUpESNCatIso` (Theorem 4.25) |
| `Papers/arxiv_2305_08064/` | All sections | Top-level umbrella module exporting the formalization |
