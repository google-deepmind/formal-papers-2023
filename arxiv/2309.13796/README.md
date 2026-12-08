# Using Z3 to Verify Inferences in Fragments of Linear Logic (`arXiv:2309.13796`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, first-order theories, consistency proofs,
derived inference rules, and countermodels from *Using Z3 to Verify Inferences in Fragments of
Linear Logic* (`arXiv:2309.13796`, EPTCS 389, 2023). All results are proved in Lean with standard
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`s and no additional axioms.

## Source & Attribution

- **Title**: Using Z3 to Verify Inferences in Fragments of Linear Logic
- **Authors**: Alen Docef, Radu Negulescu, and Mihai Prunescu
- **Copyright**: Copyright © 2023 A. Docef, R. Negulescu & M. Prunescu (retained under the source
  license as indicated in the published EPTCS LaTeX source)
- **Source**: [https://arxiv.org/abs/2309.13796](https://arxiv.org/abs/2309.13796) (`arXiv:2309.13796v1`;
  published in *Proceedings of the 7th Symposium on Working Formal Methods (FROM 2023)*, EPTCS 389,
  2023, pp. 11–25, DOI: [10.4204/EPTCS.389.2](https://doi.org/10.4204/EPTCS.389.2))
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is licensed as-is and without warranties, as set
  forth in Section 5 of the CC BY 4.0 legal code
  ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2309_13796/` and
  `Papers/arxiv_2309_13796/`, together with this `README.md`, are an
  AI-generated formalization adapted from the source paper, translating its first-order sequent
  models and theorems into Lean 4 and supplying formal proofs and algebraic countermodels. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The formalization covers all mathematical definitions, first-order theories, consistency checks,
theorems, and counterexamples in Sections 2–4 and Listings 1–3 of `arXiv:2309.13796`:

- **Section 2 & Listing 1 (`Papers.arxiv_2309_13796.GenericTemplate`)**: formalizes the paper's
  refutation-based verification principle (`T ⊨ᵇ φ ↔ ¬(T ∪ {¬φ}).IsSatisfiable`), the countermodel
  characterization, and the explosion property of inconsistent theories in `FirstOrder.Language`.
  Models the two-rule identity/currying template (`genericLang`, `genericTheory`), proves
  consistency via a two-element Boolean model, and proves both semantic entailment and
  unsatisfiability of the negated linear modus ponens sequent.
- **Section 3 & Listing 2 (`Papers.arxiv_2309_13796.MLLMix`)**: formalizes the nine-axiom
  first-order theory `mllMixTheory` of MLL+Mix. Proves consistency and Theorem 1: semantic
  entailment (and refutation unsatisfiability) of `(mix1)`, `(mix2)`, and `(mix3)`, together with
  unprovability of `1 = ⊥`, `⊢ ⊥⋆ ⅋ 1`, and `⊢ ⊥` witnessed simultaneously by a three-element
  separating structure on `Fin 3`. Formalizes the contraction extension `MLL+Mix+C` (Theorem 2),
  proving its consistency via a non-degenerate `ZMod 3` model, its entailment of `⊢ ⊥`, and strict
  strengthening over `MLL+Mix`. Also formalizes the empty-sequent extension `MLL+Mix+(∅)`, proving
  both its consistency and its entailment of `⊢ ⊥`.
- **Section 4 & Listing 3 (`Papers.arxiv_2309_13796.MILL`)**: formalizes the eight-rule base
  theory `millBaseTheory` and the full theory `millTheory` with `dual` and `par`. Connects MILL to
  algebraic semantics by showing that every commutative residuated lattice (`CommResiduatedLattice`)
  canonically models `millTheory`. Proves consistency and Theorem 3 (all seven derived MILL
  sequents, with `(ev)` and internal composition proved directly from `millBaseTheory`). In
  addition, formally resolves all six sequents on which Z3 ran out of memory in Section 4 and
  Listing 3 (`X⋆⋆ ⊢ X`, `X ⊸ Y ⊢ X⋆ ⅋ Y`, `(X⋆ ⊗ Y⋆)⋆ ⊢ X ⅋ Y`, `X ⅋ I ⊢ X`, and both
  par-tensor distributivity directions) by proving their full independence (both unprovability and
  consistency) over `millTheory` using the `Bool` and `Multiplicative ℤ` residuated-lattice models.

Hardware benchmarks and Python/Z3 runtime measurements reported in Section 4 are empirical
observations outside the scope of mathematical formalization; the mathematical entailment and
satisfiability assertions they test are all formalized directly in first-order model theory.

## Section-to-Module Mapping

| Paper section / result | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 2 & Listing 1 (Refutation principle, two-rule template, modus ponens) | `Papers.arxiv_2309_13796.GenericTemplate` | `semanticallyModels_iff_not_isSatisfiable_union_not`, `isSatisfiable_union_not_iff_exists_countermodel`, `semanticallyModels_of_not_isSatisfiable`, `genericLang`, `genericTheory`, `isSatisfiable_genericTheory`, `genericTheory_models_modusPonens` |
| Section 3 & Listing 2 (MLL+Mix, Theorem 1) | `Papers.arxiv_2309_13796.MLLMix` | `mllMixLang`, `mllMixTheory`, `isSatisfiable_mllMixTheory`, `mllMix_models_mix1`, `mllMix_models_mix2`, `mllMix_models_mix3`, `not_mllMix_models_oneEqBot`, `not_mllMix_models_dualBotParOne`, `not_mllMix_models_provBot`, `mllMix_provability_classification` |
| Section 3 (MLL+Mix+C, Theorem 2; MLL+Mix+(∅)) | `Papers.arxiv_2309_13796.MLLMix` | `mllMixCTheory`, `isSatisfiable_mllMixCTheory`, `mllMixC_models_provBot`, `mllMixC_strictly_stronger_than_mllMix`, `mllMixEmptyTheory`, `isSatisfiable_mllMixEmptyTheory`, `mllMixEmpty_models_provBot` |
| Section 4 & Listing 3 (MILL, Theorem 3, OOM sequents) | `Papers.arxiv_2309_13796.MILL` | `millLang`, `millBaseTheory`, `millTheory`, `millLangStructureOfCommResiduatedLattice`, `model_millTheory_of_commResiduatedLattice`, `isSatisfiable_millTheory`, `mill_derived_sequents`, `mill_oom_sequents_unprovable`, `mill_oom_sequents_consistent` |
| Umbrella export | `Papers.arxiv_2309_13796` | Re-exports all three submodules |
