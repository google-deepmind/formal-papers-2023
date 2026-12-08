# Posetal Diagrams for Logically-Structured Semistrict Higher Categories

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Chiara Sarti and Jamie Vicary, *"Posetal Diagrams for Logically-Structured Semistrict Higher Categories"* (`arXiv:2305.11637v4`; EPTCS 397, 2023, pp. 246–259), inside `namespace Papers.arxiv_2305_11637`.

## Source & Attribution

- **Title**: *Posetal Diagrams for Logically-Structured Semistrict Higher Categories*
- **Author(s)**: Chiara Sarti, Jamie Vicary
- **Copyright**: Copyright © 2023 Chiara Sarti, Jamie Vicary (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.11637 (`arXiv:2305.11637v4`); DOI: https://doi.org/10.4204/EPTCS.397.15; EPTCS 397, 2023, pp. 246-259
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical definitions, examples, lemmas, propositions, theorems, and corollaries in `posetal.tex` (`arXiv:2305.11637v4`) are formalized with no `sorry`s.

- Finite completeness of `FinPartOrd` and `FinBddDistLat`, functorial finite Birkhoff duality `FinPartOrdᵒᵖ ≌ FinBddDistLat`, and continuity of `forget₂ FinBddDistLat FinPartOrd` (Lemma 4.9) are proved in the reusable library module `PaperLib.Order.Lattice.FiniteBirkhoffDuality` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- The Grothendieck construction for contravariant `Cat`-valued indexed categories and its fibration structure (`shapeForget`) use `CategoryTheory.IndexedBundle` from `PaperLib.CategoryTheory.FiberedCategory.IndexedBundle`.

## Formalization Notes

A few minor typographical conventions in the source preprint are handled as follows:

- **Definition 3.1 (Atomic Cospan)**: The preprint writes $h \circ f = f'$ and $h \circ g = g'$ for a morphism $h : y \to x$ between cospans $(a \xrightarrow{f} x \xleftarrow{g} b)$ and $(a \xrightarrow{f'} y \xleftarrow{g'} b)$. The formalization uses the well-typed equations $h \circ f' = f$ and $h \circ g' = g$ (`IsAtomicCospan` in `PosetalDiagram.lean`).
- **Construction 4.2 (Step 10) and Theorem 4.5**: The preprint writes the output cone projection as $\eta \circ \varepsilon$ in Construction 4.2 (Step 10) and as $\varepsilon \circ \eta$ in Theorem 4.5. The formalization uses the well-typed composition `verticalHom ≫ limitBaseRelabel` (matching standard composition $\varepsilon \circ \eta$) in `LimitProcedure.lean`.
- **Example 2.11**: The prose describes the relabelling natural transformation as having components $\mathrm{id}_x$, $f \to g$, and $\mathrm{id}_y$, while the accompanying TikZ diagram labels the central interval $[a, d]$ with $f$ (yielding components $\mathrm{id}_x$, $\mathrm{id}_f$, and $\mathrm{id}_y$). Both variants are formalized in `LabelledInterval.lean` (`exMapMor` for the TikZ diagram and `exMapMorProse` for the prose description).

## Module Map

- `Papers/arxiv_2305_11637/` — root export importing all paper modules.
- `Papers/arxiv_2305_11637/IntervalPoset.lean` — Section 2.1 (interval poset `[P]`, functor `intervalFunctor`, finite product preservation, concrete posets `ExDiagEl` and `DiscreteTwo`).
- `Papers/arxiv_2305_11637/LabelledInterval.lean` — Section 2.1 (`labelledIntervalBun`, `LabelledInterval C`, Grothendieck fibration `shapeForget C`, `labelledIntervalMap`, iterated construction, and concrete examples `exLabelledMain`, `discreteTwoLabelEquiv`, `exMapMor`, `exMapMorProse`).
- `Papers/arxiv_2305_11637/PosetalDiagram.lean` — Section 3 (`IsAtomicCospan`, `IsLocalFunctor`, Section 3.1 examples, `PosetalDiagram C`, faithful inclusion `posetalToLabelled C`, and Section 3.2 lattice-interval characterization and preservation theorems).
- `Papers/arxiv_2305_11637/LimitProcedure.lean` — Section 4.1 (`IsPointwiseLimit`, Construction 4.2, well-definedness, base-change continuity, soundness, finite completeness of `LabelledInterval C`, continuity of `shapeForget C` when `C` has an initial object, and preservation/reflection under `labelledIntervalMap`).
- `Papers/arxiv_2305_11637/PosetalLimits.lean` — Section 4.2 (Lemma 4.9, pointwise limits and equalizers of pullback squares, equalizer closure Proposition 4.10, finite product closure Proposition 4.11, finite completeness Corollary 4.12, and joint non-vacuity checks).

## Source Correspondence (`arXiv:2305.11637v4`)

| Source Item (`posetal.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Interval poset `[P]`, precision order & `[f]` (Sec. 2.1, Defs. 2.1, 2.4–2.5, Props. 2.2, 2.6) | `Interval`, `Interval.instPartialOrder`, `intervalPoset`, `intervalFunctor` |
| Example 2.3, Example 2.10 (`1 + 1`), Lemma 2.7 | `ExDiagEl`, `ExDiagEl.card_interval_exDiagEl`, `DiscreteTwo`, `DiscreteTwo.interval_discreteTwo_iso`, `Interval.prodOrderIso`, `intervalFunctor_preservesFiniteProducts` |
| Labelled interval category `L(C)` & Examples 2.9–2.11 (Sec. 2.1, Def. 2.8) | `labelledIntervalBun`, `LabelledInterval`, `exLabelledMain`, `discreteTwoLabelEquiv`, `exMapMor`, `exMapMorProse` |
| Shape fibration `U`, `L(F)`, `L^{n+1}(C)` (Sec. 2.1) | `shapeForget`, `isFibered_shapeForget`, `labelledIntervalMap`, `labelledIntervalCatFunctor`, `iteratedLabelledInterval` |
| Atomic cospans, local functors & Examples 3.2–3.4 (Sec. 3.1, Def. 3.1) | `IsAtomicCospan`, `IsLocalFunctor`, `not_isAtomicCospan_self_of_not_isIso`, `exDiagEl_cospan_not_atomic`, `exDiamondLocalFunctor_isLocal` |
| Posetal diagram category `P(C)` (Sec. 3.1, Def. 3.5) | `PosetalDiagram`, `posetalToLabelled`, `posetalToLabelled_faithful`, `posetalShapeForget` |
| Lemma 3.6, Lemma 3.7 (Sec. 3.2) | `Interval.instSemilatticeInf`, `Interval.isLUB_pair_iff`, `Interval.exists_isLUB_pair_iff` |
| Proposition 3.8, Corollary 3.9 (Sec. 3.2) | `Interval.isAtomicCospan_iff`, `latticeHom_map_isAtomicCospan`, `latticeHom_map_isPullback`, `finBddDistLat_map_isAtomicCospan`, `finBddDistLat_map_isPullback` |
| Pointwise limits & Construction 4.2 (Sec. 4.1, Def. 4.1) | `IsPointwiseLimit`, `limitBaseDiagram`, `limitBaseRelabel`, `limitFiberCone`, `limitProcedureConeFrom`, `limitProcedureCone` |
| Lemma 4.3, Proposition 4.4, Theorem 4.5 (Sec. 4.1) | `limitProcedure_isWellDefined`, `whiskeringLeft_intervalMap_preservesPointwiseLimits`, `isLimit_limitProcedureCone`, `limitProcedure_sound` |
| Corollary 4.6, Proposition 4.7, Lemma 4.8 (Sec. 4.1) | `hasLimitsOfShape_labelledInterval`, `hasFiniteLimits_labelledInterval`, `preservesLimitsOfSize_shapeForget`, `preservesLimitsOfShape_labelledIntervalMap`, `reflectsLimitsOfShape_labelledIntervalMap` |
| Lemma 4.9 (Sec. 4.2) | `forget₂_finBddDistLat_preservesLimitsOfSize`, `forget₂_finBddDistLat_preservesFiniteLimits` |
| Proposition 4.10 & equalizer-of-pullback-squares diagram (Sec. 4.2) | `isPullback_of_fork_isLimit`, `isPullback_of_isLimit`, `hasEqualizers_posetalDiagram`, `preservesEqualizers_posetalToLabelled`, `posetalEqualizer_closed_in_labelledInterval` |
| Proposition 4.11 & Corollary 4.12 (Sec. 4.2) | `prodPosetalDiagram`, `terminalPosetalDiagram`, `hasFiniteProducts_posetalDiagram`, `preservesFiniteProducts_posetalToLabelled`, `hasFiniteLimits_posetalDiagram`, `preservesFiniteLimits_posetalToLabelled` |
