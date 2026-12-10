# Formalization of `arXiv:2301.08462`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Yang Mo, *"The structure of simply colored coalgebras"*, `arXiv:2301.08462` (submitted
2023-01-20, `main.tex`).

All items below are repairable source discrepancies in compiled statements over an arbitrary
commutative ring `R`; every downstream result of the paper (in particular all field-level
theorems in Sections 1, 2.2.2, 3.2, and 3.3) holds in full and is formalized under standard Lean
axioms.

### 1. Corollary 2.5(1) and Remark 2.8 (`main.tex:474`, `main.tex:569`)

- **Compiled claim**: Over an arbitrary commutative ring `R`, if `C = C[G] ⊕ I` is a simply
  colored coalgebra, then `G` is the set of all set-like (group-like) elements of `C`.
- **Note**: The statement is false over arbitrary commutative rings in two independent ways:
  1. *Disconnected base rings*: Over `R = ℤ / 6ℤ` with `C = C[{0, 1}]` and `I = 0`, the element
     `t = 3 • single 0 1 + 4 • single 1 1` is set-like (`Δ(t) = t ⊗ t`, `ε(t) = 1`) but does not
     lie in the basis `{0, 1}`. Formal counterexample (standard Lean axioms):
     `Papers.arxiv_2301_08462.cor14_part1_counterexample_zmod6` (`SimplyColored.lean`).
  2. *Integral domains with torsion coideal*: Even over `R = ℤ`, the paper's own torsion example
     `C = ℤg ⊕ ℤh ⊕ (ℤ/4ℤ)x` (Example 2.13, `main.tex:534–536`) admits the extra set-like element
     `t = g + 2x ∉ {g, h}`, because `(2x) ⊗_ℤ (2x) = 0` in `(ℤ/4ℤ) ⊗_ℤ (ℤ/4ℤ)`. Formal
     counterexample (standard Lean axioms):
     `Papers.arxiv_2301_08462.cor14_part1_counterexample_torsionInt` (`SimplyColored.lean`).
- **Formalization**: The claim holds over any field `K` (`Papers.arxiv_2301_08462.cor14_part1_field`),
  and more generally over any integral domain `R` whose retraction coideal `I = ker δ` is flat over
  `R` (`Papers.arxiv_2301_08462.cor14_part1_domain_flat`). Parts (2) and (3) of Corollary 2.5
  hold over every commutative ring `R` without additional hypotheses.

### 2. Remark 3.2 on morphisms of simply colored coalgebras (`main.tex:683–685`)

- **Compiled claim**: Under the Section 3.1 standing assumption of an arbitrary commutative ring
  `R` (`main.tex:675`), a coalgebra homomorphism `f : C → D` between simply colored coalgebras
  `(C, G, δ)` and `(D, H, μ)` satisfies `μ ∘ f = f|_{C[G]} ∘ δ` if and only if
  `f(ker δ) ⊆ ker μ`.
- **Note**: Over `R = ℤ`, the coalgebra homomorphism from `C[PUnit]` to the torsion
  coalgebra of Example 2.13 (`main.tex:534–536`) sending the unique generator to the extra set-like
  element `(1, 0, 2)` trivially satisfies `f(ker δ) = {0} ⊆ ker μ`, yet does not map `C[G]` into
  `C[H]` and hence fails `μ ∘ f = f|_{C[G]} ∘ δ`. Formal counterexample (standard Lean axioms):
  `Papers.arxiv_2301_08462.remark_ker_char_counterexample_int` (`Categories.lean`).
- **Formalization**: The equivalence `μ ∘ f = f|_{C[G]} ∘ δ ↔ f(ker δ) ⊆ ker μ` holds whenever `H`
  exhausts the set-like elements of `D` (`Papers.arxiv_2301_08462.retract_comm_iff_map_coideal_of_surj_color`),
  in particular over any field (`retract_comm_iff_map_coideal_of_field`) or over any integral
  domain with flat target coideal (`retract_comm_iff_map_coideal_of_domain_flat`).

### 3. Proposition 3.2 (forward direction) and Corollary 3.3 (`main.tex:746–762`)

- **Compiled claim**: Over an arbitrary commutative ring `R` (`main.tex:675`), every morphism
  `f : (C, G, δ) → (D, H, μ)` of simply colored coalgebras induces a set map `i : G → H` with
  `f(g) = i(g)` and a reduced colored coalgebra morphism `(f|_I, i)`, yielding a forward functor
  and equivalence/isomorphism between the categories of simply colored coalgebras and reduced
  colored coalgebras.
- **Note**: Over a disconnected ring `R = ℤ / 6ℤ`, the coalgebra homomorphism
  `f : C[PUnit] → C[Fin 2]` sending `single () 1 ↦ 3 • single 0 1 + 4 • single 1 1` is a valid
  morphism in `SimplyColoredCoalgCat (ZMod 6)` (both coideals are zero and `f(C[G]) ⊆ C[H]`),
  yet `f(single () 1)` does not equal `single h 1` for any `h : Fin 2`, so no set map
  `i : PUnit → Fin 2` induces `f|_{C[G]}`. Formal counterexample (standard Lean axioms):
  `Papers.arxiv_2301_08462.prop7_forward_counterexample_zmod6` (`Categories.lean`).
- **Formalization**: The backward reconstruction functor `reducedToSimplyFunctor` holds over every
  commutative ring `R`; the forward functor `simplyToReducedFunctor` and categorical equivalence
  `simplyColoredEquivReduced` hold over every commutative ring `R` with connected prime spectrum
  (`[ConnectedSpace (PrimeSpectrum R)]`, i.e., nontrivial rings with no nontrivial idempotents),
  including every integral domain (`simplyColoredEquivReduced_of_isDomain`) and every field
  (`simplyColoredEquivReduced_field`).

### 4. Minor typographical clarifications (`main.tex:599`, `main.tex:769`, `main.tex:787–795`)

- **Corollary 2.6(2) (`main.tex:599`)**: The text states that every simply colored coalgebra over
  a field is a "filtered limit" of finite-dimensional simply colored coalgebras; as reflected in
  its proof, this is a *filtered colimit* (formalized via the directed union and colimit
  construction `SimplyColoredCoalgebra.descFiniteDimensionalSubcoalgebras` in
  `PointedEquivalence.lean`).
- **Section 3.2 (`main.tex:769`)**: The introductory prose describes the cofree functor as a
  "left adjoint" to the forgetful functor, whereas the universal property in Theorem 3.7 yields
  the *right adjoint* to the forgetful functor (`forgetSimplyToColoredAdjunction` and
  `forgetReducedToColoredAdjunction` in `Cofree.lean`).
- **Theorem 3.7 (`main.tex:787–795`)**: The statement uses `C(G, V)` where the color set is
  denoted `S`, i.e., `C(S, V)` (`cofreeSimplyColoredObj` in `Cofree.lean`).

## Source & Attribution

- **Title**: *The structure of simply colored coalgebras*
- **Author(s)**: Yang Mo
- **Copyright**: Copyright © 2023 Yang Mo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08462 (`arXiv:2301.08462v2`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package formalizes all definitions, constructions, examples, lemmas, propositions, theorems,
and corollaries of Yang Mo, *The structure of simply colored coalgebras* (`arXiv:2301.08462`,
submitted 2023-01-20, compiled from `main.tex`).

Three statements in Sections 2.2.1 and 3.1 are stated in the preprint over an arbitrary commutative
ring `R` but fail when `R` is disconnected (e.g., `ℤ / 6ℤ`) or when the retraction coideal has
torsion over `ℤ` (as witnessed by the paper's own torsion example `ℤ ⊕ ℤ ⊕ ℤ/4ℤ`). For each of
these three repairable discrepancies, we prove a formal counterexample over the exact ring carrier
and prove the sharp amended theorem (over fields, integral domains with flat coideal, or
commutative rings with connected prime spectrum, respectively). Every field-level theorem of the
paper — including Theorem 2.16 and full bicompleteness of pointed coalgebras with a
splitting, simply colored coalgebras, and reduced colored coalgebras — holds verbatim and is
proved in full. See [Formalization Notes](#formalization-notes) for details.

## Module Structure

All paper-specific declarations live inside `namespace Papers.arxiv_2301_08462` and are exported
from `Papers/arxiv_2301_08462/`:

| Module | Paper Section | Summary |
| --- | --- | --- |
| `Papers.arxiv_2301_08462.Preliminaries` | Section 1 | Cosimple coalgebras, coradicals, matrix coalgebras, wedge product, coradical filtration, pointed coalgebras, quiver path coalgebra embedding (Prop. 1.2), pointed coalgebras with a splitting, bicompleteness of pointed coalgebras |
| `Papers.arxiv_2301_08462.Comonoid` | Section 2.1 | Comonoid retractions in a monoidal preadditive category, induced bicomodules, coassociativity of reduced comultiplication (Thm. 2.5), cooperadic filtration operators `\tilde{\Delta}^n`, `\hat{\Delta}^n` |
| `Papers.arxiv_2301_08462.Retraction` | Section 2.2 | Iterated tensor powers, coalgebra retractions, coideal subbicomodules, Prop. 2.4, conilpotency, tensor product of retractions |
| `Papers.arxiv_2301_08462.SimplyColored` | Section 2.2.1 | Simply colored coalgebras, set-like / tensor / coaugmented / space-like graded (Prop. 2.3) / path / direct-sum / torsion `ℤ`-module examples, modified Takeuchi lemma (Thm. 2.15), Cor. 2.5 (counterexamples + adjusted formulations) |
| `Papers.arxiv_2301_08462.PointedEquivalence` | Section 2.2.2 | Equivalence between simply colored coalgebras and pointed coalgebras with a splitting over a field (Thm. 2.16), coaugmented conilpotent characterization, subcoalgebras & filtered colimits |
| `Papers.arxiv_2301_08462.Coloring` | Section 2.2.3 (pt. 1) | Convolution dual actions, orthogonal & orthonormal idempotent families, Lemma 2.19, decomposition of `C[G]`-bicomodules (Prop. 2.7) |
| `Papers.arxiv_2301_08462.RetractionColoring` | Section 2.2.3 (pt. 2) | `G`-bigraded decomposition of simply colored coalgebras and their coideals |
| `Papers.arxiv_2301_08462.Categories` | Section 3.1 | `SimplyColoredCoalgCat`, `ReducedColoredCoalgCat`, `ColoredModCat`, extension construction (Prop. 3.1), functoriality & equivalence (Prop. 3.2 & Cor. 3.3, with counterexamples + adjusted formulations) |
| `Papers.arxiv_2301_08462.Cofree` | Section 3.2 | Radford's cofree construction via `CoT_{C[G]}(V)`, universal property, forgetful–cofree adjunctions, singleton-color specialization |
| `Papers.arxiv_2301_08462.Colimits` | Section 3.3 (pt. 1) | `PointedSplitCoalgCat`, equivalence with `SimplyColoredCoalgCat`, small coproducts & equalizers, small products of colored vector spaces (Lemma 3.10), small coequalizers & cocompleteness |
| `Papers.arxiv_2301_08462.Limits` | Section 3.3 (pt. 2) | Small products of reduced colored coalgebras inside the cofree coalgebra, full bicompleteness corollary, non-vacuity witness over `ℚ` |

### Reusable Library Foundations Added in `PaperLib/`

General, paper-independent coalgebra and quiver-coalgebra prerequisites were formalized under
standard Lean axioms in:

- `PaperLib.Algebra.Coalgebra.Cotensor.Basic` — cotensor product `M □_C N` of comodules
- `PaperLib.Algebra.Coalgebra.Cotensor.Associativity` — associativity of cotensor products over a field
- `PaperLib.Algebra.Coalgebra.Cotensor.Power` — iterated cotensor powers `M^{□ n}`
- `PaperLib.Algebra.Coalgebra.Cotensor.Coalgebra` — cotensor coalgebra `CoT_S(M)` and deconcatenation comultiplication
- `PaperLib.Algebra.Coalgebra.Cotensor.Cofree` — Nichols–Radford universal property of `CoT_S(M)`
- `PaperLib.Algebra.Coalgebra.Limits` — small limits and colimits in `CoalgCat K`
- `PaperLib.Algebra.Coalgebra.Pointed` — pointed coalgebra characterizations, surjections, coradical splittings
- `PaperLib.Algebra.Coalgebra.PointedCategory` — category `PointedCoalgCat K`, coreflective adjunction, bicompleteness
- `PaperLib.Combinatorics.Quiver.Coalgebra.Admissible` — admissible subcoalgebras of quiver path coalgebras
- `PaperLib.Combinatorics.Quiver.Coalgebra.PathEmbedding` — embedding of pointed coalgebras into path coalgebras
- `PaperLib.Combinatorics.Quiver.Coalgebra.Pointed` — pointedness and coradical grading of quiver path coalgebras

## Correspondence with Paper Results

### Section 1: Preliminaries (`Preliminaries.lean`)

- **Definition 1.1 (cosimple, coradical, cosemisimple, L118–124)** and prose properties (L126):
  `cosimple_iff`, `coradical_eq_sSup_cosimple`, `cosemisimple_iff`, `cosimple_finiteDimensional`,
  `cosimple_dual_isSimpleRing`, `coradical_directSum_simpleSubcoalgebras`.
- **Example 1.2 (matrix coalgebra `M^c_n(k)`, L128–133)**: `matrixCoalgebra_isCosimple`,
  `matrixCoalgebra_isPointed_iff`, `matrixCoalgebra_isPointed_iff_le_one`.
- **Definition 1.3 & Proposition 1.1 (wedge product, L134–166) & Lemma 1.4 (kernel of `f ⊗ g`, L168–177)**:
  `wedge_eq_ker_comul`, `wedge_assoc`, `ker_tensorProduct_map`, `wedge_eq_comap_comul`,
  `coradicalFiltration_exhaustive`.
- **Definition 1.5 (pointed coalgebra, L179–183) & Example 1.6 (1)–(4) (L185–193)**:
  `isPointed_iff_coradical_eq_groupLikeSpan`, `linearIndependent_groupLike`,
  `example_oneDim_setLike_isPointed`, `example_sSup_pointedSubcoalgebras_isPointed`,
  `example_cocomm_isAlgClosed_isPointed`, `example_graded_isPointed`,
  `example_pathCoalgebra_isPointed_and_coradicallyGraded`.
- **Proposition 1.2 (L197–199)**: `prop15_admissible_pathCoalgebra_iso`.
- **Definition 1.7 (pointed coalgebra with a splitting, L203–212) & Remark 1.8 (L207–209)**:
  `PointedCoalgebraWithSplitting` (equivalently `CoradicalSplitting` in `PointedEquivalence.lean`),
  `PointedCoalgebraWithSplitting.equivCoidealCompl`, `exists_pointedCoalgebraWithSplitting`,
  `remark_splitting_not_unique_rat`.
- **Lemma 1.9 (L216–229)**: `lemma_isCoideal_map`, `lemma_surjective_pointed_and_coradical_map`,
  `lemma_coalgCat_bicomplete`.
- **Theorem 1.10 (L231–251)**: `theorem_pointed_isColimit_finDimPointed`,
  `theorem_forgetToCoalgCat_adjunction`, `theorem_pointedCoalgCat_bicomplete`.

### Section 2.1: Simply Colored Comonoids (`Comonoid.lean`)

- **Comonoid retraction & Remark 2.2 (L264–279)**: `ComonoidRetraction`, `isSplitMono_ι_tensor`,
  `idem_comp_idem`, `idem_counit`, `idem_comul`.
- **Proposition 2.1 (L282–333)**: `omegaR_coassoc`, `omegaR_counit`, `omegaL_coassoc`,
  `omegaL_counit`, `omegaL_omegaR_compat`.
- **Remark 2.3 (L335–393)**: `comul_omegaR_eq_omegaL`, `omegaL_comul_eq`,
  `comul_omegaR_right_eq`, `omegaRIdem_compat_right`, `omegaRIdem_compat_left`,
  `omegaLIdem_compat_left`, `omegaLIdem_compat_right`.
- **Definition 2.4 & Theorem 2.5 (L395–435)**: `ComonoidRetraction.reducedComul`,
  `ComonoidRetraction.reducedComul_coassoc` (with nontrivial witness
  `intPairRetraction_reducedComul_ne_zero`).
- **Section 2.1.2 (L439–455)**: `unitComon_counit`, `unitComon_comul`,
  `unitRetraction_omegaR_eq`, `tildeDelta`, `hatDelta`, `hatDelta_eq`.

### Section 2.2: Simply Colored Coalgebras (`Retraction.lean`, `SimplyColored.lean`, `PointedEquivalence.lean`, `Coloring.lean`, `RetractionColoring.lean`)

- **Definitions 2.6–2.7 & Example 2.9 (L460–480)**: `SimplyColoredCoalgebra`,
  `SimplyColoredCoalgebra.ofGroupLikeSet`, `SimplyColoredCoalgebra.ofSetLike`,
  `SimplyColoredCoalgebra.ofSetLike_coideal`.
- **Proposition 2.2 (L486–503) & Remark 2.10 (L504–506)**:
  `SimplyColoredCoalgebra.reducedComul_mem_coideal_tensor`,
  `SimplyColoredCoalgebra.isBicomodule_coideal`, `setLikeTensorCoalgEquiv`,
  `SimplyColoredCoalgebra.tensor`, `CoalgebraRetraction.tensor`.
- **Example 2.11 (coaugmented conilpotent, L507–511)**: `SimplyColoredCoalgebra.ofCoaugmented`.
- **Proposition 2.3 (L514–519) & Examples 2.12–2.13 (L521–536)**: `SpaceLikeGradedCoalgebra`,
  `SpaceLikeGradedCoalgebra.toSimplyColored`, `connectedGradedSimplyColored`,
  `pathCoalgebraSimplyColored`, `directSumSimplyColored`,
  `directSumConnectedGradedSimplyColored`, `torsionIntSimplyColored`.
- **Theorem 2.15 (modified Takeuchi lemma, L545–556)**: `modifiedTakeuchi_isUnit_iff`.
- **Proposition 2.4 (L560–565)**: `CoalgebraRetraction.tensorPowMap_coidealProj_iterReducedComul`.
- **Corollary 2.5 (L567–576) & Remark 2.8 (L473–475)**:
  - Part (1) counterexamples & adjusted formulations (see `## Formalization Notes` §1):
    `cor14_part1_counterexample_zmod6`, `cor14_part1_counterexample_torsionInt`,
    `cor14_part1_domain_flat`, `cor14_part1_field`.
  - Part (2): `cor14_part2_isUnit_iff`, `cor14_part2_isUnit_iff_forall_color`.
  - Part (3): `cor14_part3_exists_antipode_iff`, `cor14_part3_exists_hopfAlgebra_iff`,
    `cor14_part3_isGroup_groupLike_iff`.
- **Theorem 2.16 (L580–593) & Coaugmented Remark (L102)**:
  `SimplyColoredCoalgebra.toCoradicalSplitting`, `CoradicalSplitting.toSimplyColored`,
  `simplyColoredEquivCoradicalSplitting`,
  `isCoaugmentedConilpotent_iff_coradicalSplitting_subsingleton`,
  `exists_coaugmentedConilpotent_iff_coradicalSplitting_unique_groupLike`.
- **Corollary 2.6 (L596–606)**: `CoradicalSplitting.restrict`, `SimplyColoredCoalgebra.subcoalgebra`,
  `SimplyColoredCoalgebra.exists_finiteDimensional_subcoalgebra_mem`,
  `SimplyColoredCoalgebra.sSup_finiteDimensional_simplyColoredSubcoalgebras_eq_top`,
  `SimplyColoredCoalgebra.directedOn_finiteDimensional_simplyColoredSubcoalgebras`,
  `SimplyColoredCoalgebra.descFiniteDimensionalSubcoalgebras`.
- **Definition 2.18 & Lemma 2.19 (L616–630)**: `IsOrthogonalIdempotentFamily`,
  `IsOrthonormalIdempotentFamily`, `IsOrthogonalIdempotentFamily.leftProj_comp`,
  `IsOrthogonalIdempotentFamily.rightProj_comp`,
  `IsOrthonormalIdempotentFamily.finsum_leftProj`,
  `IsOrthonormalIdempotentFamily.finsum_rightProj`, `lTensor_leftProj_comp_comul`,
  `rTensor_rightProj_comp_comul`,
  `IsOrthonormalIdempotentFamily.finsum_map_leftProj_rightProj_comul`,
  `leftProj_comp_rightProj`.
- **Proposition 2.7 (L635–637)**: `bicomoduleDecompEquiv`, `leftComoduleOfBigraded`,
  `rightComoduleOfBigraded`.
- **Proposition 2.8 (L646–661) & Summary (L663–668)**: `CoalgebraRetraction.comul_mem_iSup_piece`,
  `CoalgebraRetraction.isInternal_coideal_piece`, `CoalgebraRetraction.coidealPiece_eq_piece_of_ne`,
  `CoalgebraRetraction.comul_sub_left_mem_coideal_tensor`,
  `CoalgebraRetraction.comul_sub_right_mem_tensor_coideal`,
  `SimplyColoredCoalgebra.piece_diag_eq_sup`,
  `SimplyColoredCoalgebra.reducedComul_of_mem_piece`.

### Section 3: Categorical Perspective (`Categories.lean`, `Cofree.lean`, `Colimits.lean`, `Limits.lean`)

- **Definitions 3.1, 3.3–3.5 (three categories, L676–714)**: `SimplyColoredCoalgCat`,
  `ReducedColoredCoalgebra`, `ReducedColoredCoalgCat`, `ColoredModCat`, `forgetReducedToColored`.
- **Remark 3.2 on morphisms (L683–685)** (see `## Formalization Notes` §2):
  `remark_ker_char_counterexample_int`, `retract_comm_iff_map_coideal_of_surj_color`,
  `retract_comm_iff_map_coideal_of_field`, `retract_comm_iff_map_coideal_of_domain_flat`.
- **Proposition 3.1 (L724–742)**: `ReducedColoredCoalgebra.extCoalgebra`,
  `ReducedColoredCoalgebra.toSimplyColored`.
- **Proposition 3.2 & Corollary 3.3 (L746–762)** (see `## Formalization Notes` §3):
  `prop7_forward_counterexample_zmod6`, `reducedToSimplyFunctor`, `simplyToReducedFunctor`,
  `simplyColoredEquivReduced`, `simplyColoredEquivReduced_of_isDomain`,
  `simplyColoredEquivReduced_field`.
- **Theorem 3.7 (Radford, L786–796), reduced cofree construction (L798–805), and Example (L807–809)**:
  `cofreeSimplyColoredObj`, `radford_universal_property`, `radford_universal_property_piece`,
  `radford_simplyColoredCoalgCat_universal`, `forgetSimplyToColoredAdjunction_field`,
  `reducedCofree_universal_property`, `forgetReducedToColoredAdjunction`,
  `cofreeSimplyColored_coaugmented_universal`, `cofreeSimplyColored_punit_universal`.
- **Theorem 3.9 (coproducts & equalizers, L813–818)**:
  `PointedSplitCoalgCat.instHasCoproducts`, `PointedSplitCoalgCat.instHasEqualizers`,
  `SimplyColoredCoalgCat.instHasCoproducts`, `SimplyColoredCoalgCat.instHasEqualizers`,
  `ReducedColoredCoalgCat.instHasCoproducts`, `ReducedColoredCoalgCat.instHasEqualizers`.
- **Lemma 3.10 (products of colored vector spaces, L822–839)**:
  `ColoredModCat.instHasProducts`.
- **Theorem 3.12 (coequalizers & products of reduced colored coalgebras, L845–883)**:
  `ReducedColoredCoalgCat.instHasCoequalizers`, `ReducedColoredCoalgCat.instHasProducts`,
  `theorem_reducedColoredCoalgCat_hasCoequalizers_and_products`.
- **Corollary (bicompleteness, L886–888)**: `corollary_bicomplete` (with non-vacuity witness
  `nontrivial_product_primRat`).

Note: The informal prose remarks on operadic/plethysm generalizations (`Section 2.1.2`,
`main.tex:454`) and differential / `ℕ`-graded variants (`Remarks`, `main.tex:889–891`) discuss
future directions rather than proved numbered results; the explicit filtration operators
`\tilde{\Delta}^n` and `\hat{\Delta}^n` of Section 2.1.2 are formalized in `Comonoid.lean`.

## Related formalizations

- [https://github.com/zetacaveman/lean-colored-coalgebras](https://github.com/zetacaveman/lean-colored-coalgebras) — Independent Lean 4 formalization referencing arXiv:2301.08462.
