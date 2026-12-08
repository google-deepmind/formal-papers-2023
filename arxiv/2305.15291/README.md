# Lean 4 Formalization of `arXiv:2305.15291`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the mathematical definitions, formulations, algorithms, and
theorems in:

> Yulle G. F. Borges, Rafael C. S. Schouery, and Flávio K. Miyazawa,
> *"Mathematical Models and Exact Algorithms for the Colored Bin Packing Problem"*,
> `arXiv:2305.15291` (`math.OC`, 2023).

All proofs are verified with zero `sorry`s strictly under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no additional axioms or external postulates.

## Scope

Every compiled mathematical definition, lemma, corollary, theorem, modeling equivalence, reduction,
and worked example across Sections 2–5 of the source archive is formalized:

- **Section 2 (Preliminaries, `tex/preliminaries.tex`)**: CBPP instances, copy-item set `I'`,
  packing patterns, bin partitions, color discrepancy `δ^S`, critical color `q^*_S`, Example 1
  and its optimal 3-bin solution (with verified 3-bin optimality), Lemmas 1, 2, and 3 (via the
  constructive `alternate` interleaving algorithm), and Theorem 1.
- **Section 3 (Pseudo-Polynomial Models, `tex/pseudo.tex`)**:
  - Multilayered Arc Flow (`G_ml`, `AF_ml`) and Color-Alternating Arc Flow (`G_ca`, `AF_ca`) built
    on `TauCeti.Combinatorics.Network` (`TauCeti.ArrowWalk`, `TauCeti.Assignment`,
    `TauCeti.excessAt`, `TauCeti.walkAssignment`).
  - Lemma 4, Corollary 1, blocked arcs, Lemma 5, repaired slack-aware `DecomposeAF` (Lemma 6),
    Lemma 7, and exact CBPP modeling equivalences for both `AF_ca` (Theorem 2) and `AF_ml`.
  - Lemmas 8 and 9, and Theorem 3: equality of LP relaxation lower bounds for `AF_ml`, `AF_ca`,
    and the Gilmore–Gomory-style set-partition LP relaxation.
  - Normal-patterns graph reduction (Section 3.4) preserving exact CBPP optimality.
- **Section 4 (Exponential Models via VRPSolver, `tex/exp.tex`)**:
  - Resource Constrained Shortest Path (RCSP) problem, VRPSolver Generic Master Formulation (GMF),
    and Packing Sets framework.
  - Color-Resources Partition (`CR-partition`) model: exact RCSP path characterization via
    Theorem 1, master-to-CBPP optimality equivalence, and packing-set validity.
  - Colored-Clusters Partition (`CC-partition`) model: exact color-alternating path
    characterization, master-to-CBPP optimality equivalence, and packing-set validity.
- **Section 5 (Benchmark Construction, `tex/experiments.tex`)**:
  - Formal proof of the AI/ANI BPP-to-CBPP 2-coloring adaptation (Section 5.1) preserving exact
    optimal bin count via Theorem 1.
  - The solver timing tables and empirical gap measurements in Section 5.2 (Tables 1–4, obtained
    from C++/Gurobi and Julia/VRPSolver/CPLEX runs) and prose-only Section 6 (`Concluding Remarks`)
    are empirical computational reports rather than mathematical theorems.

Five local repairable discrepancies in the compiled source are documented with formally verified
counterexamples and amended formulations in `## Formalization Notes` and
`Papers/arxiv_2305_15291/Errata.lean`.

## Module Map

All declarations live strictly in `namespace Papers.arxiv_2305_15291` and are re-exported by
`Papers/arxiv_2305_15291/`:

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2305_15291/Defs.lean` | CBPP instances, packing patterns, partitions, discrepancy `δ`, critical color `q^*`, `alternate`, Lemmas 1–3, Theorem 1, `example1` |
| `Papers/arxiv_2305_15291/Examples.lean` | Explicit 3-bin solution and 3-bin optimality proof for `example1` |
| `Papers/arxiv_2305_15291/ArcFlowDefs.lean` | Multilayered graph `G_ml` (`AF_ml`) and color-alternating multigraph `G_ca` (`AF_ca`) |
| `Papers/arxiv_2305_15291/ArcFlowDecompose.lean` | Lemma 4, Corollary 1, blocked arcs, Lemma 5, slack-aware `DecomposeAF` (Lemma 6) |
| `Papers/arxiv_2305_15291/ArcFlow.lean` | Lemma 7 and CBPP modeling theorem for `AF_ca` (Theorem 2) |
| `Papers/arxiv_2305_15291/RelaxationAndReduction.lean` | Lemmas 8 and 9, Theorem 3 (LP lower-bound equality for `AF_ml`, `AF_ca`, and set-partition LP), `AF_ml` CBPP modeling, normal-patterns reduction, AI/ANI 2-coloring adaptation |
| `Papers/arxiv_2305_15291/VRPSolver.lean` | RCSP, VRPSolver Generic Master Formulation (GMF), and Packing Sets |
| `Papers/arxiv_2305_15291/CRPartition.lean` | `CR-partition` RCSP graph, CBPP equivalence, and packing-set validity |
| `Papers/arxiv_2305_15291/CCPartition.lean` | `CC-partition` RCSP graph, CBPP equivalence, and packing-set validity |
| `Papers/arxiv_2305_15291/Errata.lean` | Formally verified counterexamples and repaired counterparts for `## Formalization Notes` |

## Formalization Notes

### Source Notes and Errata for `arXiv:2305.15291`

Source paper: Yulle G. F. Borges, Rafael C. S. Schouery, and Flávio K. Miyazawa,
*"Mathematical Models and Exact Algorithms for the Colored Bin Packing Problem"*,
`arXiv:2305.15291` (`math.OC`, 2023).

All five items below are local, cleanly repairable discrepancies in the compiled LaTeX source
(the source archive). Every discrepancy is accompanied by a formally verified
counterexample and its sharp amended formulation under standard Lean axioms in
`Papers/arxiv_2305_15291/Errata.lean`, and all downstream theorems of the paper are proved in full.

1. **Per-color sink conservation in `AF_ml` (`tex/pseudo.tex:29`, flow-conservation constraint of `AF_ml`)**
   - **Compiled statement**: The flow-conservation constraint of `AF_ml` writes
     `in(j, q) - out(j, q) = z` for `j = L, q ∈ [Q]` individually for each color sink `(L, q)`.
   - **Note**: Summing flow excess over all vertices of `G_ml` gives
     `-z + ∑_{q ∈ [Q]} z = 0`, i.e. `(Q - 1) z = 0`. Since `Q ≥ 2`, this forces `z = 0`
     (`Papers.arxiv_2305_15291.ml_literalFlow_z_eq_zero`), making the literal formulation
     infeasible for every CBPP instance with at least one item
     (`Papers.arxiv_2305_15291.erratum_mlaf_literal_infeasible`, instantiated on `example1` in
     `Papers.arxiv_2305_15291.erratum_mlaf_literal_example1_infeasible`).
   - **Formalization**: Aggregate the sink conservation constraint across all color sinks,
     `∑_{q ∈ [Q]} (in(L, q) - out(L, q)) = z` (`Papers.arxiv_2305_15291.IsMLAFLPRelaxFeasible`,
     verified on `example1` at `z = 3` in
     `Papers.arxiv_2305_15291.erratum_mlaf_repaired_example1_feasible`).

2. **Color frequency ordering in `Alternate(S, Q)` (`tex/preliminaries.tex:133`, proof of Lemma 3)**
   - **Compiled statement**: The proof states *"we assume, without loss of generality, the items
     are non-decreasing ordered by color frequency"*, after which `Alternate(S, Q)` initializes
     `k = |S_1|` sequences from color `1` and distributes `S_2, ..., S_Q` round-robin across those
     `k` sequences.
   - **Note**: Under non-decreasing frequency order (`|S_1| ≤ |S_2| ≤ ... ≤ |S_Q|`),
     `k = |S_1|` can be strictly smaller than `|S_q|` for `q > 1`, placing consecutive items of
     color `q` into the same sequence even when `δ^S ≤ 1`. On `erratum2Inst` (`L = 3, Q = 2,
     m = 2`, lengths `[1, 1]`, demands `[1, 2]`, colors `[0, 1]`, where `δ = 1` and
     `|S_0| = 1 ≤ 2 = |S_1|`), `alternateByColorOrder` with `[0, 1]` fails to be
     color-alternating (`Papers.arxiv_2305_15291.erratum_alternate_nondecreasing_fails`).
   - **Formalization**: Order colors in **non-increasing** order of frequency (`|S_1| ≥ |S_2| ≥ ... ≥ |S_Q|`)
     so that color `1` is a critical color `q^*`
     (`Papers.arxiv_2305_15291.erratum_alternate_nonincreasing_succeeds`, proved in general in
     `Papers.arxiv_2305_15291.CBPPInstance.sufficient_colorAlternating`).

3. **Omitted `q ≠ a` guard in the `DecomposeAF` blocking loop (`tex/pseudo.tex:156`)**
   - **Compiled statement**: While the Definition (`tex/pseudo.tex:99`) specifies that `(j, k, b)`
     is blocked for `(i, j, a)` when `a = b` or there exists `q ∉ {a, b}` satisfying the
     color-alternating constraint of `AF_ca` to equality, line 156 of `DecomposeAF` loops over
     `For q ← 1 To Q and q ≠ b`, omitting `q ≠ a`.
   - **Note**: Whenever the incoming color `a` itself satisfies the color-alternating constraint
     of `AF_ca` to equality at `j`, the literal loop checks `q = a` and marks every outgoing arc
     `(j, k, b)` with `b ≠ a` as blocked (`Papers.arxiv_2305_15291.erratum_blockingLoop_blocks_all_outgoing`
     on the 2-color unit-flow instance `erratum3Inst`), even though the outgoing arc is unblocked
     under the Definition (`Papers.arxiv_2305_15291.erratum_blockingDef_unblocked`).
   - **Formalization**: Restrict the blocking check to `q ∈ [Q] \ {a, b}`, matching the Definition on
     `tex/pseudo.tex:99` (`Papers.arxiv_2305_15291.IsBlockedArc`).

4. **Uncapped bottleneck step `ď = min_{(i,j,q) ∈ P} x_{ijq}` and loop-nested `z ← z - ď` in `DecomposeAF` (`tex/pseudo.tex:175-180`)**
   - **Compiled statement**: Line 175 sets `ď ← min_{(i,j,q) ∈ P} x_{ijq}` and subtracts `ď`
     from every arc of `P`, while line 179 places `z ← z - ď` inside the `For each arc (i,j,q) ∈ P`
     loop.
   - **Note**: At an interior vertex `j` of `P` with incoming color `a` and outgoing color
     `b ≠ a`, subtracting `w` units along `P` reduces the color-alternation slack
     `out_{≠ q}(j) - in(j, q)` by `w` for every third color `q ∉ {a, b}`. If `ď` exceeds that
     slack, subtracting `ď` violates the color-alternating constraint of `AF_ca` even for integer
     feasible solutions (`Papers.arxiv_2305_15291.erratum_decompose_bottleneck_violates_colorAlt`
     on the 3-color `z = 5` instance `erratum4Inst`, where `ď = 2` while color `2` has slack `1`).
     Moreover, decrementing `z` once per arc inside the loop subtracts `|P| · ď` instead of `ď`,
     breaking flow conservation (`Papers.arxiv_2305_15291.erratum_decompose_loop_z_violates_flow`).
   - **Formalization**: Cap the peeled step size `w` by the minimum of both the arc flows along `P` and
     the positive slacks `out_{≠ q}(j) - in(j, q)` for non-incident colors `q ∉ {a, b}` at interior
     vertices of `P`, and decrement `z` once by `w` outside the arc loop
     (`Papers.arxiv_2305_15291.erratum_decompose_repaired_step_feasible`, and the general
     weighted and integral decomposition theorems `ca_exists_weighted_decomposition` and
     `ca_decompose_milp` in `Papers/arxiv_2305_15291/ArcFlowDecompose.lean`).

5. **Normal patterns defined over item types `I` instead of expanded copies `I'` (`tex/pseudo.tex:304`)**
   - **Compiled statement**: Section 3.4 defines normal pattern packing points as
     `{x = ∑_{i ∈ I} l_i π_i : 0 ≤ x ≤ L, π_i ∈ {0, 1}, for i ∈ I}` using `I` rather than `I'`.
   - **Note**: Restricting `π_i ∈ {0, 1}` over distinct item types `I` allows at most one
     copy of each item type when generating packing points. On `erratum5Inst` (`L = 6, Q = 2,
     m = 2`, item 0: `l = 2, d = 2, c = 0`; item 1: `l = 1, d = 1, c = 1`), an optimal CBPP
     solution uses `1` bin (`[0, 1, 0]` of total length `5`, `Papers.arxiv_2305_15291.erratum5_one_bin_exists`),
     whereas restricting `G_ca` to `{0, 1, 2, 3, 6}` forces `3 z ≥ 5` for every LP-feasible flow
     (`Papers.arxiv_2305_15291.erratum_normalPatterns_I_lp_lb`) and `z ≥ 2` for every integer
     feasible flow (`Papers.arxiv_2305_15291.erratum_normalPatterns_I_milp_ge_two`).
   - **Formalization**: Form subset sums over the expanded copy set `I'` (equivalently `0 ≤ π_u ≤ d_u`
     for `u ∈ I`), which preserves exact optimality (`Papers.arxiv_2305_15291.erratum_normalPatterns_I'_one_bin_feasible`
     and `Papers.arxiv_2305_15291.normal_reduction_preserves_cbpp_opt`).

## Source & Attribution

- **Title**: *Mathematical Models and Exact Algorithms for the Colored Bin Packing Problem*
- **Author(s)**: Yulle G. F. Borges, Rafael C. S. Schouery, Flávio K. Miyazawa
- **Copyright**: Copyright © 2023 Yulle G. F. Borges, Rafael C. S. Schouery, Flávio K. Miyazawa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.15291 (`arXiv:2305.15291v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
