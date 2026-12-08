# Primitive Automata that are Synchronizing (`arXiv:2307.01302`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Primitive Automata that are Synchronizing* by Igor Rystsov
and Marek Szykuła (`arXiv:2307.01302`). All mathematical theorems, propositions, lemmas,
corollaries, and examples from the paper are proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Primitive Automata that are Synchronizing*
- **Author(s)**: Igor Rystsov, Marek Szykuła
- **Copyright**: Copyright © 2023 Igor Rystsov and Marek Szykuła
- **Source**: https://arxiv.org/abs/2307.01302 (`arXiv:2307.01302v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Coverage

All 23 formalizable mathematical statements (definitions, conjectures, propositions, lemmas,
corollaries, and theorems) and both worked examples (Figures 1 and 2) in
`main.tex` are formalized inside namespace
`Papers.arxiv_2307_01302` and proved unconditionally under standard Lean axioms, including full
proofs of the cited background results from Steinberg (2010), Trahtman (2007), Pin (1978), and
Rystsov (2000).

- **Open conjectures**: Conjecture 1 (`con:weak`, Weak variant) and Conjecture 2 (`con:strong`,
  Strong variant) are formalized as `Prop` definitions (`WeakConjecture` and `StrongConjecture`),
  not as axioms. Their logical relationship (`strongConjecture_imp_weakConjecture`) and the fact
  that every semiconstant letter satisfies condition (3) (`IsSemiconstant.satisfiesStrongCond3`)
  are proved.
- **Experimental section**: Section 3.3 (Table 1) reports an empirical computer search over small
  automata up to $n = 11$ states rather than a mathematical theorem and is outside the scope of
  this formalization.

## Upstream Carriers Reused

- `Cslib.FLTS` (`Cslib.Foundations.Semantics.FLTS.Basic`) for complete deterministic automata
  $(Q, \Sigma, \delta)$ and multi-step word transitions `FLTS.mtr`.
- `List.IsChainFromTo` (`Cslib.Foundations.Data.List.IsChainFromTo`) for directed paths and
  simple cycles in binary-relation digraphs.
- `Submonoid (Function.End Q)`, `Subgroup (Equiv.Perm Q)`, `Relation.ReflTransGen`,
  `Relation.EqvGen`, `Function.periodicPts`, `ZMod`, and `Polynomial (ZMod p)` from `Mathlib`.

## Module Structure

- `Papers/arxiv_2307_01302/` — Top-level entry module re-exporting all submodules.
- `Papers/arxiv_2307_01302/Defs.lean` — Core definitions and API lemmas: letter/word
  transformations, transition monoids, rank, deficiency, permutational/semiconstant/unitary maps,
  synchronizing and compressible pairs, Černý's criterion, invariant relations, congruences,
  primitivity, $0$-transitivity, aperiodicity, full cycles, cyclic relations, PSc/PU-automata,
  and Conjectures 1 and 2.
- `Papers/arxiv_2307_01302/Relations.lean` — Section 4.1: symmetric, transitive, and equivalence
  closures of invariant relations and the four-way characterization of cyclic relations.
- `Papers/arxiv_2307_01302/KnownCases.lean` — Section 3.1: Steinberg's proposition on primitive
  automata ($n \ge 3$), Trahtman's characterization of synchronizing aperiodic automata, Pin's
  theorem on prime-state automata containing a full cyclic permutation, and conjecture relations.
- `Papers/arxiv_2307_01302/Semiconstant.lean` — Sections 4.2 and 4.3: permutation group $G$ and
  orbits, Rystsov's relation $\pi = \pi_{\mathrm{int}} \cup \pi_{\mathrm{ext}}$, cyclicity of
  $\pi$, Rystsov's synchronization criterion for PU-automata, synchronization of primitive
  PU-automata, the $\mathscr{A}^{\mathrm{Sc}\to\mathrm{U}}$ decomposition, and the Main Theorem
  for primitive PSc-automata.
- `Papers/arxiv_2307_01302/Examples.lean` — Worked Examples 1 and 2 (Figures 1 and 2, including
  strong-conjecture condition (3) checks) and non-degenerate intended-domain joint non-vacuity
  witnesses for the main theorems.

## Paper-to-Lean Mapping

All declarations live in `namespace Papers.arxiv_2307_01302`.

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Definition of primitivity (L156–159) | `IsPrimitiveMonoid`, `IsPrimitive` | `Defs` |
| Černý's pair-compressibility criterion (L137) | `isSynchronizingMonoid_iff_forall_compressible`, `isSynchronizing_iff_forall_compressible` | `Defs` |
| Conjecture 1 — Weak variant (`con:weak`, L171–173) | `WeakConjecture` | `Defs` |
| Example 1 (`fig:NonprimitiveSynchro`, L177–225, L343) | `example1Left`, `example1Right`, `example1_combined` | `Examples` |
| Proposition 1 (`prop:PrimitiveStronglyConnected`, L235–237) | `primitiveMonoid_transitive_or_zeroTransitive`, `primitive_stronglyConnected_or_zeroTransitive` | `KnownCases` |
| $0$-transitive implies synchronizing (L238) | `IsZeroTransitive.isSynchronizingMonoid`, `IsZeroTransitiveAutomaton.isSynchronizing` | `KnownCases` |
| Proposition 2 (Trahtman 2007 Lemma 6, L243–245) | `aperiodicMonoid_isSynchronizing_iff`, `aperiodic_isSynchronizing_iff`, `isAperiodicMonoid_tfae` | `KnownCases` |
| Primitive aperiodic implies synchronizing (L242) | `primitive_aperiodic_isSynchronizing` | `KnownCases` |
| Corollary 1 (Pin 1978, L250–256) | `prime_fullCycle_isPrimitive`, `prime_fullCycle_isSynchronizing_iff_exists_nonPermutational`, `corollary_prime_fullCycle` | `KnownCases` |
| Example 2 (`ex:PrimitiveNonSynchro`, `fig:PrimitiveNonSynchro`, L261–326, L345) | `example2Left`, `example2Right`, `example2_combined` | `Examples` |
| Conjecture 2 — Strong variant (`con:strong`, L333–341) | `SatisfiesStrongCond3`, `StrongConjecture`, `strongConjecture_imp_weakConjecture`, `IsSemiconstant.satisfiesStrongCond3` | `Defs`, `KnownCases` |
| Proposition 3 (`prop:SymmetricClosure`, L404–406) | `IsInvariant.reflSymmClosure` | `Relations` |
| Proposition 4 (`prop:TransitiveClosure`, L415–423) | `IsInvariant.reflTransGen` | `Relations` |
| Corollary 2 (`cor:EquivalenceClosure`, L431–433) | `eqvGen_eq_reflTransGen_reflSymmClosure`, `IsInvariant.eqvGen_isCongruence` | `Relations` |
| Proposition 5 (`prop:EquivalenceClosureOfTransitive`, L435–441) | `eqvGen_reflTransGen` | `Relations` |
| Definition of cyclic relation (L445–447) | `IsCyclic` | `Defs` |
| Proposition 6 (`prop:cyclic`, L449–465) | `InSimpleCycle`, `isCyclic_tfae`, `isCyclic_iff_inv_subset_reflTransGen`, `isCyclic_iff_forall_inSimpleCycle`, `isCyclic_iff_weakly_eq_strongly` | `Relations` |
| Corollary 3 (`cor:TransitiveClosureCyclic`, L467–477) | `IsCyclic.reflTransGen_eq_eqvGen`, `IsCyclic.reflTransGen_equivalence` | `Relations` |
| Lemma 1 (`lem:piInvariant`, L507–514) | `rystsovRel_isInvariant`, `rystsovIntRel_isInvariant`, `rystsovExtRel_isInvariant` | `Semiconstant` |
| Lemma 2 (`lem:piIntCyclic`, L517–526) | `rystsovIntRel_isCyclic` | `Semiconstant` |
| Lemma 3 (`lem:bipartite`, L533–538) | `orbitalRel_bipartite` | `Semiconstant` |
| Lemma 4 (`lem:pathThroughOrbits`, L540–555) | `exists_path_rystsovExtRel_to_orbit` | `Semiconstant` |
| Lemma 5 (`lem:piExtCyclic`, L557–575) | `rystsovExtRel_isCyclic` | `Semiconstant` |
| Corollary 4 (`cor:piCyclic`, L577–579) | `rystsovRel_isCyclic` | `Semiconstant` |
| Theorem 1 (`thm:PU-Synchronizing`, Rystsov 2000, L584–586) | `puAutomaton_isSynchronizing_iff_rystsov_stronglyConnected` | `Semiconstant` |
| Theorem 2 (`thm:U-Synchronizing`, L590–601) | `primitive_puAutomaton_isSynchronizing` | `Semiconstant` |
| Lemma 6 (`lem:ScToU`, L610–642) | `ScToULetter`, `scToU`, `scToU_isPUAutomaton`, `scToU_isPrimitive`, `scToU_isSynchronizing_iff`, `lemma_scToU` | `Semiconstant` |
| Theorem 3 (Main Theorem, L644–650) | `primitive_pscAutomaton_isSynchronizing` | `Semiconstant` |
| Non-vacuity witnesses | `witnessPrimitivePSc_joint`, `witnessPrimitivePU_joint`, `witnessPrimitiveAperiodic_joint`, `witnessPrimeCycle_joint` | `Examples` |
