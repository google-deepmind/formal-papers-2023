# `arXiv:2306.11883v3` — Invariant Systems of Weighted Representatives

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> Anton A. Klyachko and Mikhail S. Terekhov, *Invariant systems of weighted representatives*,
> `arXiv:2306.11883v3` (*Journal of Algebraic Combinatorics* 61:3 (2025), 32).
> Source: `DOR-PR-E.TEX`.

**Status summary:** All declarations live strictly in `namespace Papers.arxiv_2306_11883` under
standard Lean axioms only (zero megatheorems, zero `sorry`s). The main Section 2 theorem on edge
representativeness and non-edge-costliness of tadpole graphs (`DOR-PR-E.TEX`, lines 330–343),
Theorem KL (lines 83–99), Corollary KL `(v)`/`(e)` (lines 221–246), and the `k = 1` `100`-cycle
estimate and sharpness (lines 68–80) hold unconditionally as stated. Four literal statements in
Sections 1, 3, and 4 of `arXiv:2306.11883v3` (the `k`-multiple conclusion at lines 110–141 / §3
lines 542–615, the `k = 2` `100`-cycle example at lines 143–146, the weighted-representative
conclusion and missing uniform boundedness at lines 180–215 / §4 lines 619–716, and the
10-vertex star student-council example at lines 151–178) do not hold as literally stated; each is
disproved by a compiling standard-Lean-axioms theorem in `Papers.arxiv_2306_11883` and paired
with the sharp repaired theorem established by the paper's proofs (which suffices unconditionally
for the main Section 2 theorem). See [`## Formalization Notes`](#formalization-notes) below.

## Source & Attribution

- **Title**: *Invariant systems of weighted representatives*
- **Author(s)**: Anton A. Klyachko, Mikhail S. Terekhov
- **Copyright**: Copyright © 2023 Anton A. Klyachko, Mikhail S. Terekhov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11883 (`arXiv:2306.11883v3`); DOI: https://doi.org/10.1007/s10801-025-01400-y; Journal of Algebraic Combinatorics, 61:3 (2025), 32
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

### Literal Claims Refuted and Repaired

- **Theorem S3 ("Theorem on symmetrisation of systems of multiple representatives")** (`DOR-PR-E.TEX:110`, lines 110–141, §3 lines 542–615, `arXiv:2306.11883v3`): `Papers.arxiv_2306_11883.not_isMultipleRepSystem_symmetrizeMultiRep_two`, `Papers.arxiv_2306_11883.counterexample_exists_symmetrizeMultiRep_k_multiple` (sharp repairs: `Papers.arxiv_2306_11883.symmetrizeMultiRep_spec`, `Papers.arxiv_2306_11883.symmetrizeMultiRep_spec_maxCard`, `Papers.arxiv_2306_11883.exists_symmetrizeMultiRep`, `Papers.arxiv_2306_11883.exists_k_multiple_invariant_rep`). The downstream literal claims depending on Theorem S3 (the `k = 2` `100`-cycle claim and the literal `IsWeightedRepSystem` bound in Section 4) are likewise disproved by compiling counterexamples and sharp-repaired directly below.
- **`k = 2` `100`-cycle example** (`DOR-PR-E.TEX:143`, lines 143–146, `arXiv:2306.11883v3`): `Papers.arxiv_2306_11883.counterexample_hundredCycle_two_multiple` on `SimpleGraph.wheelGraph 198` (sharp repair: `Papers.arxiv_2306_11883.hundredCycle_two_multiple_repaired`).
- **Theorem S4 ("Theorem on symmetrisation of systems of weighted representatives")** (`DOR-PR-E.TEX:180`, lines 180–215, §4 lines 619–716, `arXiv:2306.11883v3`): `Papers.arxiv_2306_11883.not_bddAbove_weightedRep`, `Papers.arxiv_2306_11883.counterexample_weightedRep_bounded_sum_ge_one` (sharp repairs: `Papers.arxiv_2306_11883.symmetrizeWeightedRep_spec`, `Papers.arxiv_2306_11883.symmetrizeWeightedRep_spec_maxTotalWeight`, `Papers.arxiv_2306_11883.exists_symmetrizeWeightedRep`). The downstream literal claim depending on Theorem S4 (the literal `∑_{y ∈ Y} F(y) ≥ 1` student-council claim) is likewise disproved and sharp-repaired directly below; the main Section 2 tadpole theorem (`DOR-PR-E.TEX:330`, lines 330–343) relies only on `IsSupportHittingRepSystem` and holds unconditionally as stated.
- **Student-council `10`-vertex star weighted example** (`DOR-PR-E.TEX:151`, lines 151–178, `arXiv:2306.11883v3`): `Papers.arxiv_2306_11883.counterexample_studentCouncil_weighted` on `Fin 2 ⊕ ZMod 266` with `Papers.arxiv_2306_11883.studentDigraphAdj` (sharp repair: `Papers.arxiv_2306_11883.studentCouncil_supportHitting_repaired`).
- **Downstream results omitted**: None (every downstream claim in Sections 1–4 depending on the literal Section 1/3/4 statements is formalized via its sharp repaired version alongside the disproof, and the main Section 2 theorem holds unconditionally as stated).

### Detailed Counterexample Notes

- **`arXiv:2306.11883v3` verification**: Re-verified against the `v3` source (`2026-02-25`,
  `DOR-PR-E.TEX`). In `v3`, lines 110–215 and Sections 3–4 retain
  the four statements listed in `### Literal Claims Refuted and Repaired` above, while line 519
  clarifies that the Step 2 transversal `Y''` is symmetric (matching
  `Papers.arxiv_2306_11883.tadpole_step2`, which proves `IsAutInvariantEdges Γ Y''`).
- **Symmetrization of multiple representatives** (`DOR-PR-E.TEX:110`, lines 110–141, §3 lines 542–615):
  - *Counterexamples at `k = 2`*: For `G = Multiplicative (ZMod 2)` acting on `Fin 3` by swapping
    `0 ↔ 1` and fixing `2`, `ℱ = {Set.univ}`, `X = {0, 2}`, and `m = 3`, the explicit set
    `symmetrizeMultiRep G 2 3 X` equals `{2}`, meeting `Set.univ` in `1 < 2` element. For
    `G = Multiplicative (ZMod 10)` acting on `U = ZMod 10 ⊕ Unit` by cyclic shift on `ZMod 10`,
    `ℱ = {{inl i, inl (i + 1), inr ()} | i : ZMod 10}` (`maxCard ℱ = 3`), `k = 2`, and
    `X = {inl 0, inl 2, inl 4, inl 6, inl 8, inr ()}` (`|X| = 6`), every `G`-invariant
    `2`-multiple representative system `Y` must contain all `10` elements of `ZMod 10`, so
    `2 * |Y| ≥ 20 > 18 = 6 * 3`.
  - *Boundary domain guard (`k = 0`)*: `Papers.arxiv_2306_11883.symmetrizeMultiRep_spec` assumes
    `0 < k` (reflecting the implicit positivity of `k` in `k`-multiple systems;
    `Papers.arxiv_2306_11883.not_finite_symmetrizeMultiRep_zero` checks why the raw orbit-union
    formula at `k = 0` gives `Set.univ` on `ℕ`, while
    `Papers.arxiv_2306_11883.exists_symmetrizeMultiRep` handles `k = 0` via `Y = ∅`).
- **`k = 2` `100`-cycle example** (`DOR-PR-E.TEX:143`, lines 143–146):
  On `Γ = SimpleGraph.wheelGraph 198` (`199` vertices), `X = {none, some 0, some 99}` (`|X| = 3`)
  meets every `100`-cycle in `≥ 2` vertices (every `100`-cycle contains `none` and at least one of
  `some 0`, `some 99`), whereas any `(Aut Γ)`-invariant `Y` meeting every `100`-cycle in `≥ 2`
  vertices contains all `198` rim vertices by rotation symmetry, giving `|Y| ≥ 198 > 150 = 50 * 3`.
- **Symmetrization of weighted representatives** (`DOR-PR-E.TEX:180`, lines 180–215, §4 lines 619–716):
  - *Unbounded total weight*: For `G = Unit`, `U = ℕ`, `W = {0, 1}`, `ℱ = {1_{≤ n} | n : ℕ}`, and
    `X = {0}`, `totalWeight '' ℱ = {(n + 1 : ℚ) | n : ℕ}` has no upper bound.
  - *Support-hitting vs weighted conclusion (`M = 3/2`)*: For `G = Multiplicative (ZMod 10)` on
    `U = ZMod 10 ⊕ Unit`, `W = {0, 1/2}`, `ℱ = {(1/2)·1_{inl i, inl (i+1), inr ()} | i : ZMod 10}`,
    and `X = {inl 0, inl 2, inl 4, inl 6, inl 8, inr ()}` (`|X| = 6`, `maxTotalWeight ℱ = 3/2`),
    any `G`-invariant `Y` satisfying `∑_{y ∈ Y} F(y) ≥ 1` must contain all `10` vertices of
    `ZMod 10`, giving `|Y| ≥ 10 > 9 = 6 * (3/2)`.
- **Student-council example** (`DOR-PR-E.TEX:151`, lines 151–178):
  On the `268`-vertex directed graph `Fin 2 ⊕ ZMod 266` with adjacency `studentDigraphAdj` (where
  `inl 0, inl 1` point to every `inr z` and each `inr z` has `7` circulant in-neighbors
  `inr (z + 1), ..., inr (z + 7)`), `ℱ` has `maxTotalWeight ℱ = 4` (`1` at center, `1/3` at the
  `9` leaves) and `X = {inl 0, inl 1} ∪ {inr (7m) | m < 38}` (`|X| = 40`) gives weight `≥ 1` to
  every `10`-vertex inward star, whereas any `(Aut Γ)`-invariant `Y` giving weight `≥ 1` contains
  all `266` vertices of `ZMod 266` (`266 > 160 = 40 * 4`).
- **Proof-level note on Section 2 Step 2 (`DOR-PR-E.TEX:466-537`)**:
  The Section 2 theorem (`DOR-PR-E.TEX:330-343`) holds unconditionally as stated. In the Step 2
  bipartite construction, taking the union of edges of *all* `K₀`-copies on a vertex set
  `a ∈ Q' ∩ A` can exceed `|E(K₀)|` edges when `Γ'.induce a` houses multiple distinct `K₀`-copies
  on `a`. In [`TadpoleStep2.lean`](Papers/arxiv_2306_11883/TadpoleStep2.lean), this is handled directly inside the
  unconditional proof by weighting `.inl a` in `Δ` by `(repESym K₀ (Γ'.induce a)).toNat` (bounded
  by `|E(K₀)| * |X' ∩ E(Γ'.induce a)|` via `theoremKL_edgeTransversal`) and transporting one
  `(Aut (Γ'.induce a₀))`-invariant minimal edge transversal per `(Aut Γ')`-orbit.

## Modules

1. [`Papers/arxiv-2306.11883/Defs.lean`](Papers/arxiv_2306_11883/Defs.lean):
   Core definitions (`autVertexAction`, `autEdgeAction`, `autSym2Action`, `IsAutInvariantVertices`,
   `IsAutInvariantEdges`, `IsVertexTransversal`, `IsEdgeTransversal`, `IsSymEdgeTransversal`,
   `repE`, `repESym`, `IsEdgeCostly`, `IsTadpoleGraph`).
2. [`Papers/arxiv-2306.11883/GraphAPI.lean`](Papers/arxiv_2306_11883/GraphAPI.lean):
   Automorphism-invariance closure/transport, `SimpleGraph.Copy` and `K.Free (Γ.deleteEdges X)`
   bridges, minimum attainment for `repE`/`repESym`, and `not_isEdgeCostly_of_forall_repESym_le`.
3. [`Papers/arxiv-2306.11883/TadpoleStructure.lean`](Papers/arxiv_2306_11883/TadpoleStructure.lean):
   Mader's `1`-edge-deletion lemma (`connected_deleteEdges_singleton`), structural lemmas for
   `IsTadpoleGraph`, core-to-tadpole tail extension (`IsTadpoleGraph.exists_iso_extend_edge`), and
   `panGraph` benchmark witnesses.
4. [`Papers/arxiv-2306.11883/MultipleRepresentatives.lean`](Papers/arxiv_2306_11883/MultipleRepresentatives.lean):
   Section 3 symmetrization (`symmetrizeMultiRep`, `symmetrizeMultiRep_spec`,
   `symmetrizeMultiRep_spec_maxCard`, `exists_symmetrizeMultiRep`), sharp `k`-multiple bound
   (`exists_k_multiple_invariant_rep`), and Theorem KL (`theoremKL`, `theoremKL_symmetrizeMultiRep`).
5. [`Papers/arxiv-2306.11883/GraphCorollaries.lean`](Papers/arxiv_2306_11883/GraphCorollaries.lean):
   Corollary KL `(v)` and `(e)` (`theoremKL_vertexTransversal`, `theoremKL_edgeTransversal`,
   `repESym_le_edgeCount_mul_repE`), `k = 1` `100`-cycle bound and sharpness
   (`hundredCycle_one_multiple`, `hundredCycle_one_multiple_sharp`), and the repaired `k = 2`
   `100`-cycle bounds (`hundredCycle_two_multiple_repaired`).
6. [`Papers/arxiv-2306.11883/MultipleRepresentativesErrata.lean`](Papers/arxiv_2306_11883/MultipleRepresentativesErrata.lean):
   Compiling disproofs (`not_isMultipleRepSystem_symmetrizeMultiRep_two`,
   `counterexample_exists_symmetrizeMultiRep_k_multiple`, `counterexample_hundredCycle_two_multiple`
   on canonical `SimpleGraph.wheelGraph 198`), boundary check `not_finite_symmetrizeMultiRep_zero`,
   and positive `cycleGraph 6` witness (`witness_symmetrizeMultiRep_cycleSix`).
7. [`Papers/arxiv-2306.11883/WeightedRepresentatives.lean`](Papers/arxiv_2306_11883/WeightedRepresentatives.lean):
   Section 4 symmetrization (`symmetrizeWeightedRep`, `symmetrizeWeightedRep_spec`,
   `symmetrizeWeightedRep_spec_maxTotalWeight`, `exists_symmetrizeWeightedRep`) and finiteness/
   attainment of bounded rational total weights (`finite_totalWeight_image_of_bddAbove`).
8. [`Papers/arxiv-2306.11883/WeightedRepresentativesErrata.lean`](Papers/arxiv_2306_11883/WeightedRepresentativesErrata.lean):
   Compiling disproofs (`not_bddAbove_weightedRep`, `counterexample_weightedRep_bounded_sum_ge_one`,
   `counterexample_studentCouncil_weighted` on a `268`-vertex directed graph), repaired
   student-council corollary (`studentCouncil_supportHitting_repaired`), and positive `cycleGraph 6`
   witness (`witness_symmetrizeWeightedRep_cycleSix`).
9. [`Papers/arxiv-2306.11883/TadpoleStep1.lean`](Papers/arxiv_2306_11883/TadpoleStep1.lean):
   Section 2 Step 1 (`tadpole_step1`), separating overlapping `K₀`-copies via `{0, 1/2, 1}` pair
   weights and Mader connectivity.
10. [`Papers/arxiv-2306.11883/TadpoleStep2.lean`](Papers/arxiv_2306_11883/TadpoleStep2.lean):
    Section 2 Step 2 (`tadpole_step2`), constructing an `(Aut Γ)`-invariant edge transversal on
    `Γ \ Y'` via weighted Dulmage–Mendelsohn bipartite covers and orbit-equivariant minimal
    transversal transport.
11. [`Papers/arxiv-2306.11883/Tadpoles.lean`](Papers/arxiv_2306_11883/Tadpoles.lean):
    Main Section 2 theorems (`IsTadpoleGraph.exists_symEdgeTransversal_le`, `tadpole_repESym_le`,
    `IsTadpoleGraph.not_isEdgeCostly`), pan-graph corollaries (`repESym_le_panGraph`,
    `not_isEdgeCostly_panGraph`, `not_isEdgeCostly_panGraph_three` for Fig. 1–2), `panGraph 3`
    self-representativeness witnesses, overlapping-triangle witness (`diamondTailGraph`,
    `witness_tadpole_overlapping_triangles`), and positive edge-costliness witness
    (`isEdgeCostly_top_fin_two`).
12. Umbrella: [`Papers/arxiv_2306_11883/`](Papers/arxiv_2306_11883/).
