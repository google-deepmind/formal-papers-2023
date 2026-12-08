# Formalization of `arXiv:2311.09801`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Navaneetha Madaparambu Rajan,
*A Study of Abstract Elementary Classes in the context of Graphs* (`arXiv:2311.09801`).

## Formalization Notes

This file records mathematical discrepancies found in the compiled LaTeX source
(`main.tex`, `arXiv:2311.09801`) of Navaneetha Madaparambu Rajan,
*A Study of Abstract Elementary Classes in the context of Graphs* (2023), together with our
formally verified disproofs (proved solely under standard Lean axioms) and adjusted formulations inside
`namespace Papers.arxiv_2311_09801`.

### 1. Section 2, Propositions 2.5 and 2.6 (`main.tex:353–370`, `arXiv:2311.09801`)

- **Compiled claim**: Under the relation `G₁ ⪯ G₂` of Definition 2.4 (`main.tex:353–354`) —
  requiring `G₁ ⊆ G₂`, every `x ∈ G₂ \ G₁` to lie in the same connected component of `G₂` as some
  `y ∈ G₁`, and any two `y, z ∈ G₁` connected in `G₂` to be connected in `G₁` — Proposition 2.5
  (`main.tex:357–364`) asserts that `(K^G, ⪯)` is an AEC with `LST(K^G) = ℵ₀`, and Proposition 2.6
  (`main.tex:366–370`) asserts that `(K^G, ⪯)` satisfies AP, JEP, and no maximal models (citing
  disjoint union).
- **Note**: The two clauses of Definition 2.4 together force every `⪯`-embedding `G₁ ⪯ G₂`
  to induce a bijection between connected components
  (`Papers.arxiv_2311_09801.compPreservingStrong_iff_bijective_connectedComponent`,
  `Papers.arxiv_2311_09801.strongEmb_mk_connectedComponent_eq`). Consequently:
  1. **LST fails**: for any cardinal `λ`, the edgeless graph `K̄_{λ⁺}` has `λ⁺` connected components,
     so any `S ⪯ K̄_{λ⁺}` must equal all of `K̄_{λ⁺}` and cannot have cardinality `≤ λ + |∅|`.
     Hence `(K^G, ⪯)` has no LST-number and is not an AEC, both on all graphs and on nonempty graphs
     (`Papers.arxiv_2311_09801.not_hasLST_allGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_isAEC_allGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_hasLST_nonemptyGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_isAEC_nonemptyGraphsCompPreserving`; non-vacuity witness
     `Papers.arxiv_2311_09801.nonemptyGraphsCompPreserving_nonvacuous`).
  2. **JEP fails**: graphs with distinct numbers of connected components (such as `K_λ` with `1`
     component and `K̄_λ` with `λ ≥ 2` components) cannot be jointly `⪯`-embedded into a common graph
     (`Papers.arxiv_2311_09801.not_hasJEP_allGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_hasJEP_nonemptyGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_hasJEPAt_allGraphsCompPreserving`,
     `Papers.arxiv_2311_09801.not_hasJEPAt_nonemptyGraphsCompPreserving`).
- **Sound parts and adjusted formulations**: All other AEC axioms (isomorphism closure, partial order,
  Tarski–Vaught union, smoothness, coherence), disjoint AP, and no maximal models (on nonempty graphs)
  do hold for literal `⪯`. Dropping the surjectivity clause (keeping component-non-merging
  `CompNonMergingStrong`, `allGraphsCompNonMerging`) or using the induced subgraph relation
  `⊆` (`allGraphsInduced`) restores all of Propositions 2.5 and 2.6: AEC with `LST ≤ ℵ₀`, disjoint
  AP, JEP, and NMM (`Papers.arxiv_2311_09801.isAEC_allGraphsCompNonMerging`,
  `Papers.arxiv_2311_09801.hasDisjointAP_allGraphsCompNonMerging`,
  `Papers.arxiv_2311_09801.hasJEP_allGraphsCompNonMerging`,
  `Papers.arxiv_2311_09801.hasNoMaximalModels_allGraphsCompNonMerging`, and the corresponding
  theorems for `allGraphsInduced`).

### 2. Section 3, Example 3.1 (`main.tex:399–400`, `arXiv:2311.09801`)

- **Compiled claim**: The class `K` of graphs whose connected components have at most `n` elements
  fails the amalgamation property (for unspecified `n`).
- **Note**: For `n ≤ 2`, non-disjoint AP actually holds under `⊆` (proved in
  `Papers.arxiv_2311_09801.hasAP_boundedCompClass_le_two`), because every graph in `K` has
  maximum degree `≤ 1` and embeddings over `M₀` can identify newly added partners when `n = 2`.
- **Formalization**: Non-disjoint AP fails precisely for `n ≥ 3`
  (`Papers.arxiv_2311_09801.not_hasAP_boundedCompClass`), while disjoint AP fails for all
  `n ≥ 2` (`Papers.arxiv_2311_09801.not_hasDisjointAP_boundedCompClass`).

### 3. Section 3, Example 3.2 (`main.tex:403–405`, `arXiv:2311.09801`)

- **Compiled claim**: The class `K` of graphs `G` such that if `G` has at least `k` connected
  components then each connected component has at most `n` elements fails AP.
- **Note**: Under the induced subgraph relation `⊆` (the ambient relation in Section 3's
  introductory paragraph), `K` actually satisfies **disjoint AP** for every `k ≥ 2` and every `n`:
  given `M₁, M₂` over `M₀`, joining a single apex vertex to the free amalgam `M₁ ∪_{M₀} M₂` yields a
  connected graph (1 component `< k`), hence in `K`
  (`Papers.arxiv_2311_09801.hasDisjointAP_condBoundedComp_induced`).
- **Formalization**: Equipping `K` with Definition 2.4's component-preserving relation `⪯`
  (`condBoundedCompClass`) prevents collapsing components via an apex vertex, and AP fails for all
  `k ≥ 1` and `n ≥ 3` (`Papers.arxiv_2311_09801.not_hasAP_condBoundedCompClass`).

### 4. Section 3, Example 3.3 (`main.tex:408–410`, `arXiv:2311.09801`)

- **Compiled claim**: For any three fixed graphs `G₀*, G₁*, G₂*`, the class `K` of graphs omitting
  at least one of them fails AP.
- **Note**: This fails for arbitrary triples — for example, for the chain `K₁ ↪g K₂ ↪g K₃`,
  omitting at least one of `{K₁, K₂, K₃}` is equivalent to omitting `K₃`, whose class `Forb(K₃)`
  satisfies AP via free amalgamation (`Papers.arxiv_2311_09801.hasAP_forbidAllThree_chain`).
- **Formalization**: AP fails whenever `G₀*` embeds in neither `G₁*` nor `G₂*` and disjoint unions
  preserve non-embeddability (in particular for any pairwise non-embeddable triple of connected
  graphs, such as `(K₃, C₄, P₄)`): `Papers.arxiv_2311_09801.not_hasAP_forbidAllThree`,
  `Papers.arxiv_2311_09801.not_hasAP_forbidAllThree_of_connected`,
  `Papers.arxiv_2311_09801.exists_triple_not_hasAP_forbidAllThree`.

### 5. Section 4, Example 4.8 (`main.tex:487–491`, `arXiv:2311.09801`)

- **Compiled claim**: Let `G = K̄_{λ⁺}` and let `κ` be an infinite cardinal with `κ ≤ λ⁺`; then
  `(Forb(G), ⪯)` (where `N` does not add an element of `G` over `κ` elements of `M`) fails
  smoothness, using a graph `M` of size `κ` with no edges.
- **Note**: At the endpoint `κ = λ⁺`, the graph `M = K̄_{λ⁺} = G` does not lie in
  `Forb(G)`, and in fact every graph in `Forb(G)` has no edgeless subgraph of size `λ⁺`, so the
  non-extension condition holds vacuously and smoothness **holds**
  (`Papers.arxiv_2311_09801.smoothness_edgelessNoAddClass_eq`).
- **Formalization**: Smoothness fails for every infinite cardinal `κ < λ⁺`
  (`Papers.arxiv_2311_09801.not_smoothness_edgelessNoAddClass_of_lt`).

### 6. Section 4, Example 4.10 (`main.tex:515–527`, `arXiv:2311.09801`)

- **Compiled claim**: Let `G` have `λ⁺` vertices and `1 ≤ n < ω` satisfy the extension property
  for all pairs of finite induced subgraphs `G₁, G₂` of `G` of cardinality **at most `n`**; then
  `(Forb(G), ⪯)` has JEP via **disjoint union**.
- **Note**:
  1. Under the literal "at most `n`" hypothesis (`HasAtMostNExtensionProp`), applying the condition
     to `|V₁| = |V₂| = 1` forces `G` to be either complete (`⊤`) or edgeless (`⊥`)
     (`Papers.arxiv_2311_09801.complete_or_edgeless_of_atMostNExtensionProp`). For `G = K̄_{λ⁺}`,
     JEP holds via graph join (as in Example 4.9), whereas disjoint union fails for `K̄_n` and `K₁`
     since adding an isolated vertex extends `K̄_n` to `K̄_{n+1}` in `G`. (For `G = K_{λ⁺}`, JEP
     holds via disjoint union.) Both cases are proved in
     `Papers.arxiv_2311_09801.hasJEP_of_atMostNExtensionProp`.
  2. Under the natural weakening to pairs of cardinality **exactly `n`** (`HasExactNExtensionProp`),
     JEP fails in general: for `G = K_{λ⁺} ⊔ K_{λ⁺}` and `n = 2`, the exact-`n` extension property
     holds yet `(Forb(G), ⪯)` fails JEP
     (`Papers.arxiv_2311_09801.exists_exactNExtensionProp_not_hasJEP`).

### 7. Section 4, Remark 4.11 (`main.tex:542–544`, `arXiv:2311.09801`)

- **Compiled claim**: For a graph `G` and `n < ω`, if over every induced subgraph `A` of size `n`
  all `x, y ∈ G \ A` realize the same first-order 1-type `tp_{L_{ω,ω}}(· / A; G)`, then "`G` is
  complete or has no vertices".
- **Discrepancies**:
  1. "has no vertices" is a clear typographical slip for "has no edges" (as used immediately in the
     proof of Theorem 4.12, `main.tex:554`).
  2. At `n = 0`, the claim fails even with "no edges": the infinite disjoint union of edges
     `⊔_ω K₂` is vertex-transitive (all vertices have the same complete `L_{ω,ω}` 1-type over `∅`),
     yet it is neither complete nor edgeless
     (`Papers.arxiv_2311_09801.exists_infinite_nontrivial_foType_const_zero`).
- **Formalization**: Assuming `1 ≤ n` and `|G| ≥ n + 2` (which holds automatically for infinite
  `G`), `G` is indeed complete or edgeless, already under equality of quantifier-free 1-types
  (`Papers.arxiv_2311_09801.complete_or_edgeless_of_qfType_const`,
  `Papers.arxiv_2311_09801.complete_or_edgeless_of_foType_const`).

### 8. Section 4, Theorem 4.12 (`main.tex:549–558`, `arXiv:2311.09801`)

- **Compiled claim**: For any `n < ω` and infinite graph `G`, defining `M ⪯_n N` on `Forb(G)` by
  "for each induced subgraph `A` of `M` [of size `n`] and each `x ∈ N`, if `tp_{L_{ω,ω}}(x/A; N)`
  is realized in `G` then `x ∈ M`", `(Forb(G), ⪯_n)` has no LST-number.
- **Note**: Literally stated with **complete first-order** 1-types `tp_{L_{ω,ω}}`, the
  theorem is false in both Case A and Case B of the paper's proof, because a complete first-order
  1-type over `A` determines the entire complete first-order theory `Th(N)` (including all sentences
  `∃≥k` and edge-count sentences):
  - **Case A counterexample** (`G = K̄_{ℵ₀}`): any graph `N` realizing a complete `L_{ω,ω}` 1-type
    of `G` must be infinite and edgeless, hence embeds `G` and cannot lie in `Forb(G)`. Thus the
    closure condition holds vacuously on `Forb(G)` and `(Forb(G), ⪯_n)` has LST-number `0`
    (`Papers.arxiv_2311_09801.hasLST_foTypeClass_edgeless_aleph0`).
  - **Case B counterexample** (`G = K₂ ⊔ K̄_{ℵ₀}`, neither complete nor edgeless): any `N`
    realizing a complete `L_{ω,ω}` 1-type of `G` must be infinite with exactly one edge, hence
    embeds `G` and cannot lie in `Forb(G)`. Again `(Forb(G), ⪯_n)` has LST-number `0`
    (`Papers.arxiv_2311_09801.hasLST_foTypeClass_edge_plus_edgeless_aleph0`).
  - (Both proofs ignore the size constraint `#A = n`, so they refute the literal first-order
    statement under both `#A = n` and unrestricted `A ⊆ M`.)
- **Formalization**: Replacing complete first-order 1-types `tp_{L_{ω,ω}}` by **quantifier-free**
  1-types `tp_{qf}` (`QFTypeStrong`, `qfTypeClass`) makes the theorem hold in full generality for
  every `n : ℕ` and every infinite graph `G` (`Papers.arxiv_2311_09801.not_hasLST_qfTypeClass`),
  proved via Ramsey's theorem (`SimpleGraph.exists_isNClique_or_isNIndepSet`).

## Source & Attribution

- **Title**: *A Study of Abstract Elementary Classes in the context of Graphs*
- **Author(s)**: Navaneetha Madaparambu Rajan
- **Copyright**: Copyright © 2023 Navaneetha Madaparambu Rajan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09801 (`arXiv:2311.09801v2`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Canonical carriers**: Graphs are formalized as Mathlib's `SimpleGraph`, induced subgraphs via
  `SimpleGraph.induce`, graph embeddings via `SimpleGraph.Embedding` (`↪g`), disjoint unions via
  `SimpleGraph.sum` (`⊕g`), and first-order / quantifier-free 1-types via
  `FirstOrder.Language.graph`, `FirstOrder.Language.Theory.simpleGraph`, and
  `FirstOrder.Language.Theory.CompleteType`.
- **Source discrepancies and adjusted formulations**: All compiled definitions, propositions, theorems,
  remarks, and examples in Sections 2–5 are formalized. Several compiled statements (Propositions
  2.5–2.6 under literal Definition 2.4's `⪯`, Examples 3.1–3.3, Examples 4.8 and 4.10, Remark 4.11,
  and Theorem 4.12 under complete first-order `L_{ω,ω}` 1-types) exhibit literal mathematical
  discrepancies; for every such item we prove both a literal counterexample/refutation under
  standard Lean axioms and the corresponding adjusted formulation. See `## Formalization Notes`
  for the full item-by-item account.

## Module Structure

All declarations live strictly in `namespace Papers.arxiv_2311_09801` and are re-exported by
`Papers/arxiv_2311_09801/`:

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_09801/Defs.lean` | Section 2 (Defs 2.1–2.4) | `GraphModel`, `GraphClass`, `StrongEmb`, direct-limit ordinal chains (`GraphChain`, `chainUnionGraph`, `chainUnionLift`), AEC axioms (`IsAEC`), `HasAP`/`HasDisjointAP`/`HasJEP`/`HasNoMaximalModels`/`IsUniversalClass`, Definition 2.4 relations (`CompPreservingStrong`, `CompNonMergingStrong`), `graphJoin`, `amalgamGraph`, and first-order / quantifier-free 1-types (`graphFOType`, `graphQFType`). |
| `Papers/arxiv_2311_09801/GraphAEC.lean` | Section 2 (Props 2.5–2.8, Remark 2.7) | Component-bijection characterization of literal `⪯`, sound AEC axioms + literal refutations of LST and JEP for Propositions 2.5–2.6, adjusted formulations for `allGraphsInduced` and `allGraphsCompNonMerging`, complete graphs sub-AEC (Remark 2.7), and universality of `K^G` (Proposition 2.8). |
| `Papers/arxiv_2311_09801/NonAmalgamation.lean` | Section 3 (Examples 3.1–3.4, Remark 3.5) | Introductory two-type non-amalgamation class, Examples 3.1–3.3 (including boundary counterexamples and adjusted formulations), Example 3.4 (failure of Tarski–Vaught union / AEC), and Remark 3.5 (`EmbedFormula` Boolean combinations). |
| `Papers/arxiv_2311_09801/ForbClass.lean` | Section 4 (Defs 4.1–4.6, Props 4.4–4.5, Examples 4.7–4.10, Remark 4.11, Thm 4.12) | `Forb(F)` (JEP for connected forbidden graphs, AP failure), cardinal-threshold relation `⪯` (Tarski–Vaught union and non-smoothness), `numElems`, Examples 4.7–4.10, Remark 4.11, and Theorem 4.12 (literal first-order disproofs in Cases A & B plus sharp quantifier-free repair via Ramsey's theorem). |
| `Papers/arxiv_2311_09801/ForbCon.lean` | Section 5 (Defs 5.1, 5.7, Props 5.2–5.6, 5.8–5.11) | Both versions of `(Forb-con(G), ⪯)` — clique-closure (`forbConCliqueClass`: JEP, transitivity, partial order, strong coherence, Tarski–Vaught union, smoothness) and component-closure (`forbConCompClass`: transitivity, partial order, strong coherence, Tarski–Vaught union, smoothness, JEP). |

## Statement Mapping

### Section 2 — Preliminaries and Graph AECs (`Defs.lean`, `GraphAEC.lean`)

- **Definition 2.1 (AEC, `main.tex:306–320`)**: `IsAEC`, `IsoClosed`, `IsStrongPartialOrder`,
  `TarskiVaughtUnion`, `Smoothness`, `Coherence`, `IsLSTBound`, `HasLST`, `lstNumber`.
- **Definitions 2.2–2.3 (AP, Disjoint AP, JEP, `main.tex:324–340`)**: `HasAP`, `HasAPAt`,
  `HasDisjointAP`, `HasJEP`, `HasJEPAt`.
- **Definition 2.4 (`main.tex:347–355`)**: `CompPreservingStrong`, `allGraphsCompPreserving`,
  `nonemptyGraphsCompPreserving`, `compPreservingStrong_iff_bijective_connectedComponent`.
- **Proposition 2.5 (`main.tex:357–364`)**:
  - Sound axioms for literal `⪯`: `isoClosed_allGraphsCompPreserving`,
    `isStrongPartialOrder_allGraphsCompPreserving`, `tarskiVaughtUnion_allGraphsCompPreserving`,
    `smoothness_allGraphsCompPreserving`, `coherence_allGraphsCompPreserving`.
  - Literal refutations of LST/AEC + non-vacuity: `not_hasLST_allGraphsCompPreserving`,
    `not_isAEC_allGraphsCompPreserving`, `not_hasLST_nonemptyGraphsCompPreserving`,
    `not_isAEC_nonemptyGraphsCompPreserving`, `nonemptyGraphsCompPreserving_nonvacuous`.
  - Adjusted formulations: `isAEC_allGraphsCompNonMerging`, `isLSTBound_allGraphsCompNonMerging_aleph0`,
    `isAEC_allGraphsInduced`, `isLSTBound_allGraphsInduced_aleph0`.
- **Proposition 2.6 (`main.tex:366–370`)**:
  - Sound parts for literal `⪯`: `hasDisjointAP_allGraphsCompPreserving`,
    `hasAP_allGraphsCompPreserving`, `hasDisjointAP_nonemptyGraphsCompPreserving`,
    `hasNoMaximalModels_nonemptyGraphsCompPreserving`.
  - Literal refutations of JEP: `not_hasJEP_allGraphsCompPreserving`,
    `not_hasJEP_nonemptyGraphsCompPreserving`, `not_hasJEPAt_allGraphsCompPreserving`,
    `not_hasJEPAt_nonemptyGraphsCompPreserving`.
  - Adjusted formulations: `hasDisjointAP_allGraphsCompNonMerging`, `hasJEP_allGraphsCompNonMerging`,
    `hasNoMaximalModels_allGraphsCompNonMerging` (and counterparts for `allGraphsInduced`).
- **Remark 2.7 (`main.tex:374–376`)**: `completeGraphsCompPreserving`,
  `isAEC_completeGraphsCompPreserving`, `isLSTBound_completeGraphsCompPreserving_one`.
- **Proposition 2.8 (`main.tex:379–384`)**: `IsUniversalClass`, `isUniversalClass_allGraphs`.

### Section 3 — Classes Contradicting Amalgamation (`NonAmalgamation.lean`)

- **Introductory two-type example (`main.tex:395`)**: `avoidingTwoQFTypesClass`,
  `not_hasAP_avoidingTwoTypes`.
- **Example 3.1 (`main.tex:399–400`)**: `boundedCompClass`, `not_hasAP_boundedCompClass`
  (`n ≥ 3`), `not_hasDisjointAP_boundedCompClass` (`n ≥ 2`), `hasAP_boundedCompClass_le_two`
  (boundary counterexample `n ≤ 2`).
- **Example 3.2 (`main.tex:403–405`)**: `condBoundedCompPred`,
  `hasDisjointAP_condBoundedComp_induced` (boundary disproof under `⊆` for `k ≥ 2`),
  `condBoundedCompClass`, `not_hasAP_condBoundedCompClass` (adjusted formulation under `⪯` for
  `k ≥ 1, n ≥ 3`).
- **Example 3.3 (`main.tex:408–410`)**: `forbidAllThreeClass`, `hasAP_forbidAllThree_chain`
  (boundary counterexample), `not_hasAP_forbidAllThree`, `not_hasAP_forbidAllThree_of_connected`,
  `exists_triple_not_hasAP_forbidAllThree`.
- **Example 3.4 (`main.tex:413–415`)**: `infCompBoundedClass`,
  `not_tarskiVaughtUnion_infCompBoundedClass`, `not_isAEC_infCompBoundedClass`.
- **Remark 3.5 (`main.tex:419–420`)**: `EmbedFormula`, `EmbedFormula.eval`,
  `EmbedFormula.eval_iff_of_iso`, `embedTheoryClass`, `isoClosed_embedTheoryClass`.

### Section 4 — `Forb(G)` (`ForbClass.lean`)

- **Definition 4.1 & Remark 4.2 (`main.tex:424–430`)**: `Forb`, `forbInducedClass`, `ForbSingle`,
  `hasJEP_forb_connected`, `exists_connected_not_hasAP_forb`.
- **Definition 4.3 & Propositions 4.4–4.5 (`main.tex:434–457`)**: `ForbStrong`, `forbStrongClass`,
  `tarskiVaughtUnion_forbStrongClass`, `not_smoothness_forbStrongClass`.
- **Definition 4.6 & Example 4.7 (`main.tex:470–480`)**: `numElems`, `eqNumElemsClass`,
  `not_tarskiVaughtUnion_eqNumElemsClass`.
- **Example 4.8 (`main.tex:487–491`)**: `edgelessNoAddClass`,
  `not_smoothness_edgelessNoAddClass_of_lt` (`κ < λ⁺`), `smoothness_edgelessNoAddClass_eq`
  (endpoint counterexample `κ = λ⁺`).
- **Example 4.9 (`main.tex:495–511`)**: `ForbFinNoAddClass`, `edgelessFinNoAddClass`,
  `hasJEP_edgelessFinNoAdd`, `not_hasLST_edgelessFinNoAdd`.
- **Example 4.10 (`main.tex:515–527`)**: `HasAtMostNExtensionProp`,
  `complete_or_edgeless_of_atMostNExtensionProp`, `hasJEP_of_atMostNExtensionProp`,
  `HasExactNExtensionProp`, `exists_exactNExtensionProp_not_hasJEP`.
- **Remark 4.11 (`main.tex:542–544`)**: `exists_infinite_nontrivial_foType_const_zero`
  (counterexample at `n = 0`), `complete_or_edgeless_of_qfType_const`,
  `complete_or_edgeless_of_foType_const` (`n ≥ 1`, `|G| ≥ n + 2`).
- **Theorem 4.12 (`main.tex:549–558`)**: `FOTypeStrong`, `foTypeClass`,
  `hasLST_foTypeClass_edgeless_aleph0` (Case A literal disproof),
  `hasLST_foTypeClass_edge_plus_edgeless_aleph0` (Case B literal disproof), `QFTypeStrong`,
  `qfTypeClass`, `not_hasLST_qfTypeClass` (sharp quantifier-free repair).

### Section 5 — Versions of `Forb-con(G)` (`ForbCon.lean`)

- **Version 1 (Clique-closure, Def 5.1 & Props 5.2–5.6, `main.tex:570–617`)**: `ForbCon`,
  `ForbConCliqueStrong`, `forbConCliqueClass`, `isoClosed_forbConCliqueClass`,
  `hasJEP_forbConCliqueClass`, `trans_forbConCliqueClass`,
  `isStrongPartialOrder_forbConCliqueClass`, `strongCoherence_forbConCliqueClass`,
  `coherence_forbConCliqueClass`, `tarskiVaughtUnion_forbConCliqueClass`,
  `smoothness_forbConCliqueClass`.
- **Version 2 (Component-closure, Def 5.7 & Props 5.8–5.11, `main.tex:622–657`)**:
  `ForbConCompStrong`, `forbConCompClass`, `isoClosed_forbConCompClass`,
  `trans_forbConCompClass`, `isStrongPartialOrder_forbConCompClass`,
  `strongCoherence_forbConCompClass`, `coherence_forbConCompClass`,
  `tarskiVaughtUnion_forbConCompClass`, `smoothness_forbConCompClass`,
  `hasJEP_forbConCompClass`.
