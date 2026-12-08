# A Dichotomy in the Complexity of Consistent Query Answering for Two Atom Queries With Self-Join

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the P / coNP-complete complexity dichotomy for consistent query answering (CQA) of Boolean two-atom conjunctive queries with self-join under primary-key constraints, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s (including a disproof and parameter-bound repair for `Lemma 8.3` noted in [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *A Dichotomy in the Complexity of Consistent Query Answering for Two Atom Queries With Self-Join*
- **Author(s)**: Anantha Padmanabha, Luc Segoufin, Cristina Sirangelo
- **Copyright**: Copyright © 2023 Anantha Padmanabha, Luc Segoufin, Cristina Sirangelo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12059v2 (`arXiv:2309.12059v2`); DOI: https://doi.org/10.1145/3651137
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2309.12059v2`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **`Lemma 8.3` (`lem-k-minimal`, `main.tex:865-875`, `arXiv:2309.12059v2`)**: The literal hypothesis in `main.tex` asks for any $k \ge \kappa$ and any subset $K \subseteq r$ with $\mathrm{rkey}(a, r) \subseteq K$ and $|K| \le k$, concluding either $K \in \Delta_k(q, D)$ or the existence of a repair $r' \supseteq K$ with $q(r') \subsetneq q(r)$. When $k = \kappa$ and $|K| = \kappa$, this fails for a single-key schema ($l = 1$, $\kappa = 1$): for the two-way deterministic query $q = R(\underline{x}, y) \land R(\underline{y}, x)$ on the consistent two-fact database $D = \{a, b\} = \{R(\underline{0}, 1), R(\underline{1}, 0)\}$, $D$ contains no tripath, $r = D$ is the unique repair with $r \models q\{a, b\}$, and $K = \{a\}$ satisfies $\mathrm{rkey}(a, r) \subseteq K$ and $|K| = 1 \le \kappa$, yet $K \notin \Delta_1(q, D)$ (because a two-atom solution requires two facts) and no repair $r' \supseteq K$ has strictly fewer solutions.
  - **Compiling counterexample (standard Lean axioms):** `Papers.arxiv_2309_12059.lem_k_minimal_literal_false` (`Papers/arxiv_2309_12059/NoTripath.lean`).
  - **Repaired lemma and downstream results:** `Papers.arxiv_2309_12059.lem_k_minimal` establishes the claim with $k = 2^{2\kappa + 1} + \kappa - 1$ (`S.certBound`) and $|K| \le \kappa$ (`S.kappa`), which matches the value of $k$ used in `Proposition 8.2` (`lemma_k_minimal_or_tripath`), `Theorem 8.1` (`corollary_no_tripath_implies_cqk`), `Theorem 10.5` (`thm_no_fork_triangle_path`), and `Theorem 2.1` (`main_theorem`). All downstream results hold without modification.

## Upstream Libraries Reused

- **`CslibFrontier` (`CslibFrontier.Computability.Complexity.*` & `Machines.Turing.MultiTape.*`)**: multi-tape Turing machines, `P`, `NP`, `coNP`, `coNPComplete`, `PolyTimeReducible`, `ThreeSATThree` / `threeSATThree_npComplete`, and binary encodings (`Encodings.Pi`, `Encodings.Nat`, `Encodings.List`, `Encodings.Pair`).
- **`Mathlib`**: `SimpleGraph` and `SimpleGraph.ConnectedComponent` (solution graph `G(D, q)` and block-connectivity graph `BlockGraph`), `Finset`, `Fintype`, `List.Nodup`, and `ZMod 2` linear algebra (used for the `GF(2)` key-linear analysis of tripaths).

## Main Results (1:1 Source Mapping)

All declarations live under `namespace Papers.arxiv_2309_12059` under `Papers/arxiv_2309_12059/`.

| Paper Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2309_12059.*`) | Module | Summary |
| :--- | :--- | :--- | :--- |
| Theorem 2.1 (`main-theorem`, `main.tex:370`) | `main_theorem` | `TriangleMatching.lean` | Full P / coNP-complete dichotomy for all two-atom queries `q` |
| Proposition 4.1 (`prop-sjf-to-sj`, `main.tex:449`) | `prop_sjf_to_sj` | `SjfReduction.lean` | Poly-time reduction from `certain(q_sf)` to `certain(q)` |
| Theorem 4.2 (`thm-sjf-to-sj`, `main.tex:477`) | `thm_sjf_to_sj` | `SjfReduction.lean` | coNP-completeness of non-redundant non-two-way-det queries |
| Theorem 6.1 (`thm-hp-X+`, `main.tex:554`) | `thm_hp_X_plus`, `thm_hp_X_plus_symm`, `thm_hp_X_plus_iff` | `ZigZag.lean` | Tractability via `Cert_k` when `key(A) ⊆ key(B)` or `vars(A) ∩ vars(B) ⊆ key(B)` |
| Lemma 6.2 (`lemma-hp`, `main.tex:574`) | `lemma_hp` | `ZigZag.lean` | Zig-zag property from `key(A) ⊆ key(B)` or `vars(A) ∩ vars(B) ⊆ key(B)` |
| Lemma 6.3 (`lemma-hp-X+`, `main.tex:583`) | `lemma_hp_X_plus` | `ZigZag.lean` | Minimal-repair step from `ZigZag q` (`{a} ∈ Δ₂(q, D)` or a repair with strictly fewer solutions) |
| Lemma 7.1 (`lemma-key inclusion consequence`, `main.tex:641`) | `lemma_key_inclusion_consequence` | `TripathBase.lean` | Key determination for two-way deterministic queries |
| Proposition 7.2 (`prop-nice-tripath`, `main.tex:805`) | `prop_nice_tripath` | `Tripath.lean` | Every tripath yields a nice tripath over `ℕ` of the same center type |
| Theorem 8.1 (`corollary-no tripath implies cqk`, `main.tex:842`) | `corollary_no_tripath_implies_cqk` | `NoTripath.lean` | Two-way deterministic query with no tripath is in `P` |
| Proposition 8.2 (`lemma-k minimal or tripath`, `main.tex:853`) | `lemma_k_minimal_or_tripath` | `NoTripath.lean` | On tripath-free `D`, `Certain q D ↔ CertK q S.certBound D` |
| Lemma 8.3 (`lem-k-minimal`, `main.tex:865`) | `lem_k_minimal_literal_false`, `lem_k_minimal` | `NoTripath.lean` | Counterexample at `k = κ` and repaired minimal-repair lemma at `k = S.certBound` |
| Theorem 9.1 (`theorem-conp hardness`, `main.tex:946`) | `theorem_conp_hardness` | `Tripath.lean` | Fork-tripath implies `CertainLang q` is `coNP`-complete |
| Lemma 9.2 (`lemma-conp proof`, `main.tex:1028`) | `lemma_conp_proof` | `ForkHardness.lean` | Correctness of the `3SAT(3)` to `¬certain(q)` gadget reduction |
| Theorem 10.1 (`thm-triangle-tripath-lower-bound`, `main.tex:1053`) | `thm_triangle_tripath_lower_bound` | `Tripath.lean` | Triangle-tripath implies `CertainLang q ≠ CertKLang q k` for all `k` |
| Proposition 10.2 (`prop-matching-under-approx`, `main.tex:1101`) | `prop_matching_under_approx` | `TriangleLowerBound.lean` | `Matching q D` under-approximates `¬Certain q D` |
| Proposition 10.3 (`thm-triangle-query-ptime`, `main.tex:1111`) | `thm_triangle_query_ptime` | `TriangleLowerBound.lean` | On a clique-database `D`, `Matching q D ↔ ¬Certain q D` |
| Theorem 10.4 (`cor-clique-query is ptime`, `main.tex:1122`) | `cor_clique_query_is_ptime` | `TriangleLowerBound.lean` | Clique-queries are decided in `P` by `Matching` |
| Theorem 10.5 (`thm-no fork triangle path`, `main.tex:1132`) | `thm_no_fork_triangle_path` | `TriangleMatching.lean` | Fork-tripath-free `TwoWayDet` queries equal `CertK ∪ Matchingᶜ ∈ P` |
| Proposition 10.6 (`prop-component-partition`, `main.tex:1142`) | `prop_component_partition` | `TriangleMatching.lean` | Component partition into tripath-free and clique-database parts |

## Concrete Benchmark Witnesses (`Witnesses.lean`)

`Papers/arxiv_2309_12059/Witnesses.lean` instantiates all six example queries from `main.tex` (`q₁`–`q₆`) and verifies joint non-vacuity of the main theorems:

- `witness_q1_coNPComplete`: $q_1 = R(\underline{xu}, xv) \land R(\underline{vy}, uy)$ (`coNP`-complete via `thm_sjf_to_sj`).
- `witness_q2_fork_coNPComplete`: $q_2 = R(\underline{xu}, xy) \land R(\underline{uy}, xz)$ (explicit 6-block fork-tripath, `coNP`-complete via `theorem_conp_hardness`).
- `witness_q3_q4_in_P`: $q_3 = R(\underline{x}, y) \land R(\underline{y}, z)$ and $q_4 = R(\underline{xx}, uv) \land R(\underline{xy}, ux)$ (in `P` via `thm_hp_X_plus`).
- `witness_q5_no_tripath_in_P`: $q_5 = R(\underline{x}, yx) \land R(\underline{y}, xu)$ (tripath-free `TwoWayDet`, in `P` via `corollary_no_tripath_implies_cqk`).
- `witness_q6_triangle_clique`: $q_6 = R(\underline{x}, yz) \land R(\underline{z}, xy)$ (clique-query with an explicit 4-block triangle-tripath and no fork-tripath: in `P`, yet outside `C_q^k` for every `k`).

## Module Architecture

- `Defs.lean`: relational schemas, facts, primary-key repairs, two-atom queries, `Certain`, `DeltaK`/`CertK`, `TwoWayDet`, `Tripath`, `Nice`, `SolGraph`, `IsQuasiClique`, `IsCliqueDatabase`, `Matching`.
- `Complexity.lean` & `MatchingPolyTime.lean`: multi-tape Turing-machine encodings (`encDB`), `CertainLang ∈ coNP`, `CertKLang q k ∈ P`, `MatchingLang q ∈ P`, and `CertKLang q k ∪ (MatchingLang q)ᶜ ∈ P`.
- `ZigZag.lean`: Section 6 (`Theorem 6.1`, `Lemma 6.2`, `Lemma 6.3`).
- `SjfReduction.lean`: Section 4 (`Proposition 4.1`, `Theorem 4.2`) via self-join-free reduction to `3SAT(3)`.
- `TripathBase.lean`, `TripathRefresh.lean`, `TripathExtend.lean`, `TripathVarNice.lean`, `KeyLinear.lean`, `TripathSpliceBase.lean`, `TripathSplice.lean`, `TripathDetour.lean`, `Tripath.lean`: Section 7 (`Lemma 7.1`, `Proposition 7.2`) and unconditional `Theorem 9.1` and `Theorem 10.1`.
- `NoTripathState.lean`, `NoTripathInv.lean`, `NoTripathStep.lean`, `NoTripathDrain.lean`, `NoTripath.lean`: Section 8 (`Theorem 8.1`, `Proposition 8.2`, `Lemma 8.3` + disproof).
- `ForkGadgetBase.lean`, `ForkGadget.lean` & `ForkHardness.lean`: Section 9 (tripath block-slot classification, `Lemma 9.2`, `coNP`-hardness from a nice fork-tripath).
- `TriangleGadget.lean` & `TriangleLowerBound.lean`: Section 10.1–10.2 (`Proposition 10.2`, `Proposition 10.3`, `Theorem 10.4`, `Cert_k` lower bound from a nice triangle-tripath).
- `TriangleMatchingBase.lean` & `TriangleMatching.lean`: Section 10.3 (`Proposition 10.6`, `Theorem 10.5`, and `Theorem 2.1` `main_theorem`).
- `Witnesses.lean`: concrete benchmark witnesses for `q₁`–`q₆`.
