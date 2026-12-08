# Finite Matchability Under the Matroidal Hall's Condition

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Attila Joó, *"Finite matchability under the matroidal Hall's condition"* (`arXiv:2305.12803`, DOI `10.1016/j.jctb.2024.02.006`), based on `Finite_matchability.tex`.

## Formalization Notes

- In [`MaxDirected.lean`](Papers/arxiv_2305_12803/MaxDirected.lean), the proof of `exists_spanning_forall_mem_exists_isStable` (`lem: stable redaction`) avoids assuming that `I_n ∪ (C₀ \ {z})` is `N`-independent when `I_n \ I` is nonempty: it selects `n` large enough that `I_n` also covers finite `M`-spanning subsets `F_y ⊆ I` of `J_y` for every `y ∈ I ∩ C₀`, then extends the common independent set `(I_n ∩ I) ∪ (C₀ \ {z})` inside `I_n ∪ (C₀ \ {z})` to an `N`-basis `K`.

## Source & Attribution

- **Title**: *Finite matchability under the matroidal Hall's condition*
- **Author(s)**: Attila Joó
- **Copyright**: Copyright © 2024 Attila Joó (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.12803 (`arXiv:2305.12803v2`); DOI: https://doi.org/10.1016/j.jctb.2024.02.006; Journal of Combinatorial Theory, Series B
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Conditional Hypotheses

- **Formalized results**: Covers the main matroidal Hall theorem [`finite_matchability_of_hasMatroidalHallCondition`](Papers/arxiv_2305_12803/Main.lean), the stable redaction lemma [`exists_spanning_forall_mem_exists_isStable`](Papers/arxiv_2305_12803/MaxDirected.lean), both reductions, Edmonds' finite matroidal matching theorem [`finite_matroidal_hall`](Papers/arxiv_2305_12803/Intro.lean), Aharoni's infinite Hall theorem ([`infinite_hall`](Papers/arxiv_2305_12803/Intro.lean) and [`infinite_hall_hasCoveringMatching`](Papers/arxiv_2305_12803/Intro.lean), combining bipartite Cantor–Bernstein with Aharoni's infinite König duality in `PaperLib/Combinatorics/InfiniteMatching/AharoniKonig.lean`), the countable and finite cases of the Aharoni–Ziv conjecture, and the playboy-paradox counterexample [`playboyGraph`](Papers/arxiv_2305_12803/Intro.lean). Neither [`MaxDirected.lean`](Papers/arxiv_2305_12803/MaxDirected.lean) nor [`Main.lean`](Papers/arxiv_2305_12803/Main.lean) imports [`Intro.lean`](Papers/arxiv_2305_12803/Intro.lean).
- **Open conjecture**: The Aharoni–Ziv conjecture (`conj: Hall MIC`) is an open problem in general; it is formulated via the canonical `Prop` predicate `Matroid.AharoniZivHallConjectureFor`, related to `IsMatchable`, and proved unconditionally on finite and countable carriers.

## Module Structure and Source Correspondence

| Module | Source section / labels | Key formalized declarations |
|:--- |:--- |:--- |
| [`Prelims.lean`](Papers/arxiv_2305_12803/Prelims.lean) | Sections 1–2 (`def: finitary matroid`, `obs: Hall herdeit`, `lem: aug path x_0 x_2n`, `lem: arc pres aug`) | `IsFinitarySystem`, `IsMatchable`, `IsFinitelyMatchable`, `hallCondition_delete_contract`, `exchangeReachableSet`, `augPath_symmDiff`, `arc_pres_of_disjoint_augPath`, `IterAugReachable` |
| [`Intro.lean`](Papers/arxiv_2305_12803/Intro.lean) | Section 1 (`thm: infinite Hall`, `thm: matroidal matching finite`, `conj: Hall MIC`) | `botNeighborUnion`, `CanMatchTo`, `HasCoveringMatching`, `infinite_hall`, `playboyGraph`, `finite_matroidal_hall`, `aharoniZivHallConjectureFor_iff_isMatchable` |
| [`NegligibleStable.lean`](Papers/arxiv_2305_12803/NegligibleStable.lean) | Section 3.1 (`def: negli`, `obs: negliDef`, `lem: negl the negl`, `lem: negl iterateable`, `cor: max negl`, `def: stable`, `obs: union of stable`, `lem: merge stable`, `cor: largest stable`) | `IsNegligible`, `isNegligible_iff_no_loops`, `isFinitelyMatchable_of_isNegligible`, `isNegligible_union_of_delete_contract`, `exists_maximal_isNegligible`, `IsStable`, `isStable_sUnion_of_chain`, `exists_isStable_subset_sUnion_closure`, `exists_isStable_closure_all` |
| [`EquivClasses.lean`](Papers/arxiv_2305_12803/EquivClasses.lean) | Section 3.2 (`l: switch cycle`, `l: char equi`, `lem: reachability in D(I)`, `cor: aug [I]`, `lem: reach some J'`, `cor: reach by aug`) | `SpanLe`, `SpanEquiv`, `FinCommonIndep`, `SpanClass`, `IsSwitchingCycle`, `SwitchCycleReachable`, `spanEquiv_iff_switchCycleReachable`, `reachability_of_spanEquiv`, `ClassAugXYStep`, `ClassAugXStep`, `ClassIterAugReachable`, `exists_iterAugReachable_spanEquiv_of_spanLe`, `spanLe_iff_classIterAugReachable` |
| [`MaxDirected.lean`](Papers/arxiv_2305_12803/MaxDirected.lean) | Section 3.3 (`obs: nonempty dowclosed D`, `obs: xy aug no cofin`, `obs: xM aug no cofin`, `l: [I_e]`, `lem: E(x, I) increasing`, `cor: rachability in D([I])`, `lem: E(x,I) M-span`, `obs: reach from y`, `prop: G neglig`, `obs: L spanned by S`, `lem: stable redaction`) | `SpanClass.closureLeft`, `SpanClass.closureRight`, `SpanClass.exchangeReachable`, `exists_maximal_directedOn_spanClass`, `augXYSet_not_cofinal`, `augXMSet_not_cofinal`, `exists_class_no_augXStep`, `exchangeReachable_subset_of_iterAugReachable`, `SpanClass.exchangeReachable_mono_of_le`, `exchangeReachable_subset_closure_inter`, `reachableUnionOfClasses`, `stableCoreOfClasses`, `isNegligible_sdiff_reachableUnion`, `exists_spanning_forall_mem_exists_isStable` |
| [`Main.lean`](Papers/arxiv_2305_12803/Main.lean) | Section 3 (`clm: reduction 1`, `clm: reduction 2`, `t: main`) | `exists_maximal_isNegligible_delete_contract_reduction`, `isFinitelyMatchable_of_forall_no_nonempty_isNegligible`, `isMatchable_and_ground_empty_of_no_nonempty_isNegligible`, `finite_matchability_of_hasMatroidalHallCondition`, `comap_div2_isFinitelyMatchable_comap_div3` |

## Verification

- Umbrella target: `Papers.arxiv_2305_12803` (re-exported by [`Papers/arxiv_2305_12803/`](Papers/arxiv_2305_12803/)).
- See `## Formalization Notes` for formalization notes checks.
