# A Characterization on Orientations of Graphs Avoiding Given Lists on Out-Degrees

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Xinxin Ma and Hongliang Lu, *A characterization on orientations of graphs avoiding given lists on out-degrees* (`arXiv:2310.15650v1`, 2023-10-24, `main.tex`).

## Formalization Notes

1. **Abstract bound typo (`main.tex:64`, `arXiv:2310.15650v1`)**:
   - **Note**: The corollary summary (fifth sentence) in the Abstract (`main.tex:64`) writes:
     > "if for every $v \in V(G)$, $|F(v)| \leq \frac{1}{2}(d_G(v)+1)$ and $F(v)$ contains no two consecutive integers, then $G$ is $F$-avoiding."
     In Section 3 (`\label{cor1}` at `main.tex:299`, and the Remark at `main.tex:307-313`), the actual hypothesis proved in the paper has `d_G(v) - 1` rather than `d_G(v) + 1` (or `d_G(u) - 1` at at least one non-cut vertex `u` in a connected graph).
   - **Counterexample**: On the complete graph $K_3$ (`G.Connected`, every vertex of degree $2$), taking $F(v) = \{1\}$ for every vertex $v$ satisfies $F(v) \subseteq [0, 2]$, $|F(v)| = 1 \le \frac{1}{2}(2 + 1)$, and contains no two consecutive integers. Every $F$-avoiding orientation would require every vertex to have outdegree $0$ or $2$ (even), so the sum of outdegrees would be even, contradicting $|E(K_3)| = 3$.
   - **Formalized counterexample & adjusted formulations**:
     - Disproof under standard Lean axioms: `Papers.arxiv_2310_15650.counterexample_abstract_corollary` (`Papers/arxiv_2310_15650/Witnesses.lean`).
     - Sharp connected dense version: `Papers.arxiv_2310_15650.corollary_1` and `Papers.arxiv_2310_15650.remark_cor1` (`Papers/arxiv_2310_15650/Corollaries.lean`).
     - Full multi-component partial resolution of Conjecture `\label{AK}`: `Papers.arxiv_2310_15650.noConsecutiveForbiddenOrientationHypothesis_holds` (`Papers/arxiv_2310_15650/Corollaries.lean`).

## Source & Attribution

- **Title**: *A characterization on orientations of graphs avoiding given lists on out-degrees*
- **Author(s)**: Xinxin Ma, Hongliang Lu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2310.15650 (`arXiv:2310.15650v1`); arXiv math.CO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers.arxiv_2310_15650` are proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using shared multigraph, orientation, degree, connectivity, and cut-vertex infrastructure from `Mathlib`, `TauCeti`, and `PaperLib`.

- **Akbari et al. (2020) Conjecture (`\label{AK}`, `main.tex:83-87`)**: Exposed as `Papers.arxiv_2310_15650.akbariConjecture`, aliasing `Graph.ForbiddenOutDegreeConjecture`.
- **Unit-hole partial resolution (`main.tex:64, 90, 297-313`)**: Proved in full (including disconnected finite loopless multigraphs) in `Papers.arxiv_2310_15650.noConsecutiveForbiddenOrientationHypothesis_holds` as a theorem verifying `Graph.NoConsecutiveForbiddenOrientationHypothesis`.
- **Abstract bound discrepancy (`main.tex:64`)**: The corollary summary (fifth sentence) of the Abstract writes `|F(v)| ≤ (d_G(v) + 1) / 2` in place of `|F(v)| ≤ (d_G(v) - 1) / 2`. This literal Abstract sentence is formally disproved on `K₃` in `Papers.arxiv_2310_15650.counterexample_abstract_corollary` and repaired sharply in `Papers.arxiv_2310_15650.corollary_1` and `Papers.arxiv_2310_15650.remark_cor1` (see `## Formalization Notes`).
- **Standing hypotheses on `cor2` (`main.tex:318`)**: `Papers.arxiv_2310_15650.corollary_2` and `Papers.arxiv_2310_15650.corollary_2_ceil` include the Section 3 standing hypotheses `G.Connected` and `∀ v, (H v).Nonempty` from `main.tex:78, 96`.
- **Algorithmic remarks (`main.tex:64, 90`)**: Prose mentions of a polynomial-time algorithm are informal remarks rather than formalized complexity theorems; the mathematical theorems and inductive parity-trace existence proofs are formalized in full.

## Module Map

- `Papers/arxiv_2310_15650/` — Top-level umbrella importing all modules below.
- `Papers/arxiv_2310_15650/Defs.lean` — Core definitions (`IsFeasibleAt`, `IsHOrientation`, `HasHOrientation`, `IsDense`, `feasibleOutDegrees`, `IsOddSet`, `IsEvenSet`, `HasFixedParity`, `V1Init`, `V2Init`, `ParityTrace`, `akbariConjecture`) and parity handshaking modulo `2`.
- `Papers/arxiv_2310_15650/WalkFlip.lean` — Undirected edge-flipping outdegree calculus, cycles through two incident edges at a non-cut vertex, and existence of non-cut vertices in finite connected graphs.
- `Papers/arxiv_2310_15650/ComponentDecomp.lean` — Induced component blocks `compInduced G x C` of `G - x`, orientation restriction/reassembly, and the Minkowski sum identity `\label{family}` (`feasibleOutDegrees_eq_sum_compInduced`).
- `Papers/arxiv_2310_15650/Biconnected.lean` — Section 2 results: `lemma_prop1`, `observation_ob1`, `lemma_prop_parity2`, `lemma_2_conn_parity`, and `theorem_3` / `theorem_3_of_forall_not_isCutVertex`.
- `Papers/arxiv_2310_15650/ParityTrace.lean` — Section 3 helpers (`compVerts_subset_compVerts_of_notMem`, `minkowskiSum_stepTwo`, `degree_eq_sum_incEdgeCount`), `claim1_parity` (`Claim 1`), and `claim2_cut_vertex` (`Claim 2`).
- `Papers/arxiv_2310_15650/MainTheorem.lean` — Proof of `theorem_main`.
- `Papers/arxiv_2310_15650/Corollaries.lean` — `corollary_1`, `remark_cor1` (`Remark`), `corollary_2` and `corollary_2_ceil`, and `noConsecutiveForbiddenOrientationHypothesis_holds`.
- `Papers/arxiv_2310_15650/Witnesses.lean` — Concrete finite non-vacuity witnesses (`witness_k3_no_orientation`, `witness_cut_vertex_has_orientation`, `witness_cut_vertex_no_orientation`) and the Abstract discrepancy counterexample (`counterexample_abstract_corollary`).

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Conjecture `\label{AK}` (`L83-87`) | `akbariConjecture`, `akbariConjecture_iff_upstream` |
| Section 1 (`L77-79`, `L92-97`) | `IsHOrientation`, `HasHOrientation`, `IsDense` |
| Section 1 (`L100-123`) | `IsOddSet`, `IsEvenSet`, `HasFixedParity`, `V1Init`, `V2Init`, `ParityTrace`, `ParityTrace.V1`, `ParityTrace.V2` |
| Section 2 (`L131-137`, `L162-165`, `L177`) | `IsFeasibleAt`, `feasibleOutDegrees`, `edgeCountInduced`, `incEdgeCount`, `outdegree_flipEdges_*` |
| Lemma `\label{prop1}` (`L140-159`) | `lemma_prop1`, `lemma_prop1_of_step` |
| Observation `\label{Ob1}` (`L167-175`) | `observation_ob1`, `observation_ob1_i`, `observation_ob1_ii`, `observation_ob1_iii` |
| Lemma `\label{prop_parity2}` (`L178-202`) | `lemma_prop_parity2`, `lemma_prop_parity2_of_step` |
| Lemma `\label{2-conn-parity}` (`L203-210`) | `lemma_2_conn_parity` |
| Theorem `\label{3}` (`L212-226`) | `theorem_3`, `theorem_3_of_forall_not_isCutVertex` |
| Claim 1 (`L241-251`) | `claim1_on_subgraph`, `claim1_parity` |
| Claim 2 (`L260-272`) | `claim2_cut_vertex` |
| Equation `\label{family}` (`L277`) | `feasibleOutDegrees_eq_sum_compInduced` |
| Theorem `\label{main}` (`L126-128`, `L237-293`) | `theorem_main` |
| Corollary `\label{cor1}` (`L297-303`) | `corollary_1` |
| Remark (`L307-313`) | `remark_cor1` |
| Corollary `\label{cor2}` (`L317-319`) | `corollary_2`, `corollary_2_ceil` |
| Abstract / Section 1 (`L64`, `L90`) | `noConsecutiveForbiddenOrientationHypothesis_holds`, `counterexample_abstract_corollary` |
