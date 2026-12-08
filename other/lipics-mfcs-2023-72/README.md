# OBDD(Join) Proofs Cannot Be Balanced

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.MFCS.2023.72`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *"OBDD(Join) Proofs Cannot Be Balanced"* by Sergei Ovcharov $\square$ (ㅈ) (LIPIcs MFCS 2023).

All declarations are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, `admit`, `native_decide`, or custom axioms.

## Source & Attribution

- **Title**: *OBDD(Join) Proofs Cannot Be Balanced*
- **Author(s)**: Sergei Ovcharov
- **Copyright**: Copyright © Sergei Ovcharov (retained under CC BY 4.0).
- **Source**: `lipics-mfcs-2023-72`; DOI: https://doi.org/10.4230/LIPIcs.MFCS.2023.72; LIPIcs MFCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture and Module Summary

- `Papers/lipics_mfcs_2023_72/`: root export module for `Papers.lipics_mfcs_2023_72`.
- [OBDD.lean](Papers/lipics_mfcs_2023_72/OBDD.lean): ordered binary decision diagrams (`π`-OBDDs) built directly on `Cslib.BranchingPrograms.BranchingProgram`, fooling-set lower bounds (`OBDD.card_le_size_of_fooling`), pullback/renaming, and linear-size OBDD constructions for conjunctions and clauses (Proposition 16).
- [OBDDProof.lean](Papers/lipics_mfcs_2023_72/OBDDProof.lean): `OBDD(∧, reordering)` and `π-OBDD(∧)` proof systems (Definition 3), size, depth, tree-like predicate, clause tracking (`OBDDRefutation.nodeClauses`), soundness (`OBDDRefutation.not_satisfiable`), variable renaming (`OBDDRefutation.renamePi`), and pullback (`OBDDRefutation.pullback`).
- [Pebbling.lean](Papers/lipics_mfcs_2023_72/Pebbling.lean): pebbling CNF formulas `Peb(G)` over `Cslib.Logic.PL.CNF` (Definition 4), topological sorting, unsatisfiability (`pebblingCNF_unsat`), caterpillar tree-like `π-OBDD(∧)` refutations of size `≤ 7 * |V|²` and depth `|V|` (Lemma 5), and minimal unsatisfiability for unique-sink DAGs (Lemma 8).
- [GridExpansion.lean](Papers/lipics_mfcs_2023_72/GridExpansion.lean): directed grid graph `Grid_n` (Definition 6), refutation upper bound of size `≤ 7 * n⁴` and depth `n²` (Corollary 7), cut edges `E(A, B)` (Notation 9), graph expansion `e(G)` (Definition 10), and `e(Grid_n) ≥ n / 4` (Lemma 11).
- [HardConfigurations.lean](Papers/lipics_mfcs_2023_72/HardConfigurations.lean): construction of the `ℓ_∞`-distance-`7`-separated special set `W_π` of cardinality `≥ k / 9464` and partner set `U_π` (`exists_specialSetData`), path connectivity in `L` (Claim 14), and the `2^d` OBDD size lower bound for hard configurations (Lemma 13).
- [Tradeoff.lean](Papers/lipics_mfcs_2023_72/Tradeoff.lean): explicit non-asymptotic trade-off (`obddRefutation_depth_or_size_grid_nat`), asymptotic depth–size trade-off (Theorem 12), non-balanceability of dag-like and tree-like `OBDD(∧)` and `OBDD(∧, reordering)` proofs (Corollary 15), and concrete non-vacuity witnesses.

## Mapping of Paper Results

| Source Result | Lean Declaration(s) |
| :--- | :--- |
| Definition 1 & 2 (Branching Program, `π`-OBDD) | `OBDD`, `IsOBDD` (on `Cslib.BranchingPrograms.BranchingProgram`) |
| Definition 3 (`OBDD(∧, reordering)`, `π-OBDD(∧)`, size, depth, tree-like) | `OBDDRefutation`, `OBDDRefutation.size`, `OBDDRefutation.depth`, `OBDDRefutation.IsTreeLike`, `OBDDRefutation.IsPiOBDDJoin`, `OBDDRefutation.IsOBDDJoin` |
| Definition 4 (`Peb(G)`) | `firstTypeClause`, `secondTypeClause`, `pebblingCNF`, `pebblingCNF_unsat` |
| Proposition 16 (linear-size `π`-OBDD for conjunctions) | `exists_obdd_conj`, `exists_obdd_clause` |
| Lemma 5 (tree-like `π-OBDD(∧)` refutation of `Peb(G)`) | `exists_treeLike_obddJoin_refutation_pebbling` |
| Definition 6 (`Grid_n`) | `gridDigraph`, `gridDigraph_wellFounded`, `gridDigraph_sink_iff` |
| Corollary 7 (`O(n⁴)` size, `O(n²)` depth refutation of `Peb(Grid_n)`) | `exists_treeLike_obddJoin_refutation_grid` |
| Lemma 8 (minimal unsatisfiability of `Peb(G)`) | `pebblingCNF_minimal_unsat`, `nodeClauses_root_eq_pebblingCNF` |
| Notation 9 & Definition 10 (`E(A, B)`, `e(G)`) | `cutEdges`, `graphExpansion` |
| Lemma 11 (`e(Grid_n) ≥ n / 4`) | `gridDigraph_cutEdges_lower_bound`, `gridDigraph_expansion` |
| Subsection 3.1 (`W_π`, `U_π`, `\|W_π\| ≥ k / 9464`) | `SpecialSetData`, `exists_specialSetData` |
| Claim 14 (directed paths in `L`) | `exists_path_in_L` |
| Lemma 13 (`2^d` OBDD size lower bound) | `obdd_size_ge_two_pow_of_hard_config` |
| Theorem 12 (depth–size trade-off for `Peb(Grid_n)`) | `obddRefutation_depth_or_size_grid_nat`, `theorem_12_proof_form`, `theorem_12` |
| Corollary 15 (non-balanceability of OBDD(Join) systems) | `no_balancing_treeOBDDJoin_to_reordering`, `corollary_15` |

## Upstream Reuse

- `Cslib.BranchingPrograms.BranchingProgram`, `BranchingProgram.Step`, `BranchingProgram.Nodes`, and `BranchingProgram.eval` from `CslibFrontier`.
- `Cslib.Logic.PL.CNF`, `Cslib.Logic.PL.Clause`, `Cslib.Logic.PL.Literal`, and their evaluation/relabeling API from `CslibFrontier`.

## Non-Vacuity Witnesses

- `Papers.lipics_mfcs_2023_72.witness_grid2_pebbling_refutation` certifies that `Peb(Grid_2)` is unsatisfiable and admits a concrete tree-like `π-OBDD(∧)` refutation of depth `4` and size `≤ 112`.
- `Papers.lipics_mfcs_2023_72.witness_grid4_expansion_and_specialSet` certifies expansion `1 ≤ |E(U, Uᶜ)|` for balanced cuts of `Grid_4` and constructs a nonempty `SpecialSetData 4 3 2 π` instance.

## Formalization Notes

- **Nonempty graph guard for `Peb(G)` (`[Nonempty V]`)**: For the empty graph on `0` vertices, `Peb(G)` is empty and hence vacuously satisfiable, so Lemma 5 (`exists_treeLike_obddJoin_refutation_pebbling`), `pebblingCNF_unsat`, and Corollary 7 explicitly assume `[Nonempty V]` / `1 ≤ n`. Similarly, `Grid_1` has `1` vertex and `0` edges, so `e(Grid_n) ≥ n / 4` (`gridDigraph_expansion`) and `exists_specialSetData` require `2 ≤ n` and `2 ≤ k`, respectively (while the integer cut bound `n ≤ 4 * |E(U, Uᶜ)|` holds unconditionally for all `n`).
- **Predecessor locations in Lemma 13 (`B(w_j)`)**: In the proof of Lemma 13, the paper notes that outside `L` any vertex `v ∈ B(w_j) \ {u_j, w_j, r_j}` reaches an immediate predecessor in `L`. Directly checking the `9` coordinates `(a + δ₁, b + δ₂)` with `δ₁, δ₂ ∈ {-1, 0, 1}` shows that `(a + 1, b)`, `(a, b + 1)`, and `(a + 1, b + 1)` have their zero-assigned immediate predecessor inside `B(w_j) \ {u_j, w_j, r_j}` (which is already assigned `false`), while the remaining exterior ball vertices have an immediate predecessor in `L`; in either case every vertex in `B(w_j) \ {w_j, r_j}` has a false immediate predecessor, preserving the exact conclusion of Lemma 13 (`obdd_size_ge_two_pow_of_hard_config`).
- **Exponent convention in Theorem 12**: In the source paper, the abstract, introduction, and proof of Theorem 12 state the trade-off as depth `≥ n^(1 - α) / 2` or size `≥ 2^(n^α / 18928)`, whereas the boxed statement of Theorem 12 writes depth `≥ n^α / 2` or size `≥ 2^(n^(1 - α) / 18928)`. Because `α ↦ 1 - α` is an involution on `(0, 1)`, both versions are logically equivalent; we formalize the proof's version as `theorem_12_proof_form` and immediately deduce the literal statement as `theorem_12`.
