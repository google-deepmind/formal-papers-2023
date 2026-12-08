# Categorical isomorphisms for Hopf braces (`arXiv:2311.05235v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None.

All formalizable definitions, remarks, lemmas, theorems, corollaries, and functorial isomorphism diagrams in Sections 1–3 and Figure 1 of `main.tex` (`arXiv:2311.05235v1`) were formalized faithfully under standard Lean axioms with no mathematical discrepancies identified.

## Source & Attribution

- **Title**: *Categorical isomorphisms for Hopf braces*
- **Author(s)**: José Manuel Fernández Vilaboa, Ramón González Rodríguez, Brais Ramos Pérez
- **Copyright**: Copyright © 2023 José Manuel Fernández Vilaboa, Ramón González Rodríguez, Brais Ramos Pérez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05235 (`arXiv:2311.05235v1`); DOI: https://doi.org/10.15672/hujms.1511335; Published (`math.RA`, DOI `10.15672/hujms.1511335`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete formalization of all definitions, remarks, lemmas, propositions, theorems, corollaries, and categorical isomorphism diagrams in Sections 1–3 (and Figure 1) of `arXiv:2311.05235v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Rather than assuming strict associativity and unit constraints, the formalization works natively in an arbitrary (not necessarily strict) braided monoidal category `C` on top of Mathlib's `MonObj`, `ComonObj`, `BimonObj`, `HopfObj`, `ModObj`, `ExactPairing`, and `HasLeftDual`, together with canonical internal convolution algebras and endomorphism algebras. In addition to the abstract categorical isomorphisms, `SkewBraceExample.lean` and `PostHopfEquiv.lean` construct a concrete 4-dimensional linearized skew brace on `(ZMod 4, +, ∘)` in `ModuleCat.{0} ℚ`, witnessing joint non-vacuity and strict separation of multiplications, antipodes, and brace/post-Hopf actions across every category in Figure 1.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2311_05235/`](Papers/arxiv_2311_05235/) | Top-level re-export of all paper modules |
| [`Basic.lean`](Papers/arxiv_2311_05235/Basic.lean) | Braided Hopf objects, `coopHopfObj`, `IsModAlgebra`, `IsModCoalgebra`, Theorem `th.interest`, Schauenburg's braiding involution, finite objects, and dual-isomorphism compatibility |
| [`Defs.lean`](Papers/arxiv_2311_05235/Defs.lean) | `HopfBrace`, `SHopfBrace`, `CocHopfBrace`, `CocHopfBraceFinite`, `BraceTriple`, `CocBraceTriple`, `BraceTripleFinite`, `CocBraceTripleFinite` |
| [`HopfBraces.lean`](Papers/arxiv_2311_05235/HopfBraces.lean) | Structural Hopf brace identities (`η₁ = η₂`, `μ₂`, `Γ_{H₁}` module algebra, antipode identities), `s`-Hopf brace properties, and `CocHopfBrace C ⥤ SHopfBrace C` |
| [`BraceTriples.lean`](Papers/arxiv_2311_05235/BraceTriples.lean) | Brace triple identities, `BraceTriple.toSHopfBrace`, strict isomorphism `BraceTriple C ≅ SHopfBrace C`, and restrictions to `CocBraceTriple C ≅ CocHopfBrace C` and `CocBraceTripleFinite C ≅ CocHopfBraceFinite C` |
| [`PostHopfDefs.lean`](Papers/arxiv_2311_05235/PostHopfDefs.lean) | `PostHopf`, `alphaMorphism`, `alphaTilde`, `isAlphaConvInvertible`, `betaFor`, `betaTilde`, `muHat`, `lambdaHat`, `CocPostHopf`, `CocPostHopfStar` |
| [`PostHopf.lean`](Papers/arxiv_2311_05235/PostHopf.lean) | Exact-pairing uniqueness & left-dual independence for `betaFor`, `betaTilde`, and `lambdaHat`; unit laws and `alphaTilde` contractions |
| [`SubadjacentHopf.lean`](Papers/arxiv_2311_05235/SubadjacentHopf.lean) | Subadjacent bialgebra, module (co)algebra structure, subadjacent cocommutative Hopf algebra and Hopf brace, and functor `Q : CocPostHopfStar C ⥤ CocHopfBraceFinite C` |
| [`SkewBraceExample.lean`](Papers/arxiv_2311_05235/SkewBraceExample.lean) | Pushforward of brace triples along braided strong monoidal functors and 4D linearized `ZMod 4` skew brace in `ModuleCat.{0} ℚ` |
| [`PostHopfEquiv.lean`](Papers/arxiv_2311_05235/PostHopfEquiv.lean) | Theorem `inversebetaBT`, functors `P` and `P'`, strict isomorphisms `CocPostHopfStar C ≅ CocBraceTripleFinite C ≅ CocHopfBraceFinite C`, Figure 1 commutativity, and `ModuleCat.{0} ℚ` non-degeneracy witnesses |

## Paper-to-Lean Correspondence (`main.tex`, `arXiv:2311.05235v1`)

- **Introduction (Figure 1, L157–166 & Skew Brace Linearization, L139–147)**:
  - Figure 1 functors and inclusions (`F`, `G`, `F'`, `G'`, `F''`, `G''`, `P`, `P'`, `Q`, and `P' ⋙ Q = F''`): `BraceTriples.lean`, `SubadjacentHopf.lean`, `PostHopfEquiv.lean`.
  - Linearization of skew braces: `BraceTriple.mapBraidedFunctor`, `zmod4TypeBraceTriple`, `zmod4RatBraceTriple` (`SkewBraceExample.lean`).
- **Section 1 — Preliminaries (L168–439)**:
  - Algebras, coalgebras, convolution algebras, modules, bialgebras, Hopf algebras, `X^{cop}`: `Basic.lean` (`coopHopfObj`, Mathlib `MonObj`, `ComonObj`, `BimonObj`, `HopfObj`, `ModObj`, and canonical `CategoryTheory.Conv`).
  - `IsModAlgebra`, `IsModCoalgebra`, Theorem `\label{th.interest}`, Corollary L342: `Basic.lean` (`smul_one_of_smul_mul_of_isComonHom`, `isModAlgebra_of_isModCoalgebra_of_isModHom`).
  - `HopfBrace`, cocommutative Hopf braces, morphisms: `Defs.lean`, `Basic.lean` (`braiding_comp_braiding_eq_id_of_isCommComonObj`).
  - Structural identities (`η₁ = η₂`, `\eqref{agv1}`, module algebra, `\eqref{eb2}`, cocommutative `Γ_{H₁}`, Lemma `\label{GammaL2}`): `HopfBraces.lean`.
  - Finite objects, endomorphism algebra `P^* ⊗ P` (L423), Lemma `\label{finitebraid}`: `Basic.lean` (`IsFiniteObj`, `FiniteObj`, `finiteEndMonObj`, `braiding_whiskerRight_comp_coevaluation`).
- **Section 2 — Brace triples and Hopf braces (L440–668)**:
  - `BraceTriple`, morphisms, `SHopfBrace`: `Defs.lean`.
  - Remarks `\label{olde6}`, `\label{TB-cocTB}`: `BraceTriples.lean`.
  - Remarks `\label{remark cocom class GH1}`, Lemma L621: `HopfBraces.lean`.
  - Theorem `\label{Prop Brace TB}`, Corollary L590, Corollary `\label{TH2=ID}`, Corollary `\label{compat ant}`, Functor `F`: `BraceTriples.lean`.
  - Theorem `\label{sHB to BT}`, Functor `G`, Theorem `\label{iso1}` (`braceTripleIsoSHopfBrace`), Corollary `\label{Cor iso cocHB cocTB}` (`cocBraceTripleIsoCocHopfBrace`, `cocBraceTripleFiniteIsoCocHopfBraceFinite`): `BraceTriples.lean`.
- **Section 3 — Post-Hopf algebras and Hopf braces (L669–973)**:
  - `PostHopf`, morphisms, `CocPostHopf`, `CocPostHopfStar`: `PostHopfDefs.lean`.
  - Dual-choice independence, Remark `\label{oldeq3}`, Lemma `\label{Propiedades1PHA}` (`\eqref{eq1}`, `\eqref{eq2}`), Lemma `\label{Propiedades2PHA}` (`\eqref{eq4}`): `PostHopf.lean`.
  - Theorem `\label{inversebetaBT}` and Functor `P`: `PostHopfEquiv.lean`.
  - Theorem `\label{Th bialg subadj}`, Corollary L799, Remark `\label{lambdatr cocom}`, Lemma `\label{relation lambdaH y lambdaHhat}`, Lemma `\label{tildealpha de coalgebras}`, Lemma L854 (`\eqref{property for betatilde1}`), `\eqref{property for betatilde2}`, Lemma `\label{Lema prop widetildelambda}`, Theorem `\label{HHatHA}`, Theorem `\label{Hhat brace}`, Functor `Q`: `SubadjacentHopf.lean`.
  - Functor `P'`, Theorem `\label{iso2}` (`cocPostHopfStarIsoCocBraceTripleFinite`), and Corollary L968 (`cocPostHopfStarIsoCocHopfBraceFinite`): `PostHopfEquiv.lean`.
