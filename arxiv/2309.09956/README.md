# Small $k$-Pairable States (`arXiv:2309.09956`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Nathan Claudet, Mehdi Mhalla, and Simon Perdrix,
*Small $k$-pairable states* (`arXiv:2309.09956`).

All compiled definitions, lemmas, propositions, corollaries, and analytical small-graph
characterizations in `main.tex` are proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with two minor source
discrepancies documented and resolved in `## Formalization Notes` below. (The empirical orbit
explorations in Table 1 for $C_6$, the 10-vertex wheel and Petersen graphs, and the 13-, 17-, and
29-vertex Paley graphs are numerical observations reported by the authors; the general bounds and
the analytical $K_2$/$K_3$ examples are formalized in full.)

## Source & Attribution

- **Title**: *Small k-pairable states*
- **Author(s)**: Nathan Claudet, Mehdi Mhalla, Simon Perdrix
- **Copyright**: Copyright © 2023 Nathan Claudet, Mehdi Mhalla, Simon Perdrix (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.09956 (`arXiv:2309.09956`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results

Every declaration lives in `namespace Papers.arxiv_2309_09956` and is exported by
`Papers/arxiv_2309_09956/`.

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Definition 1 (`def:pairability`, `main.tex:127-130`) | `Papers.arxiv_2309_09956.IsKPairable`, `Papers.arxiv_2309_09956.IsKPairableCLOCC` | `Pairability` |
| Section 2 connectivity characterization (`main.tex:136`) | `Papers.arxiv_2309_09956.isKPairable_one_iff_connected` | `Pairability` |
| Proposition 1 (`prop:upperbound`, `main.tex:233-247`) | `Papers.arxiv_2309_09956.two_mul_le_card_localSupport_of_isKPairable` | `Pairability` |
| Corollary 1 (`cor:deltaloc`, `main.tex:254-262`) | `Papers.arxiv_2309_09956.not_isKPairable_ceil_localMinDegree_div_two_succ` | `Pairability` |
| Corollary 2 (`cor:vertexcover`, `main.tex:273-280`) | `Papers.arxiv_2309_09956.not_isKPairable_ceil_vertexCoverNum_add_logb_div_four_succ` | `Pairability` |
| Proposition 2 (`prop:cond_k_pairaibility`, `main.tex:292-295`) | `Papers.arxiv_2309_09956.isKPairableCLOCC_iff_all_perfectMatching_vertexMinor` | `Pairability` |
| Lemma 1 (`lemma:unionbound`, `main.tex:310-317`) | `Papers.arxiv_2309_09956.unionBound_compl_pos`, `Papers.arxiv_2309_09956.exists_not_mem_of_unionBound` | `TechnicalLemmas` |
| Lemma 2 (`lemma:probaS`, `main.tex:379-419`) | `Papers.arxiv_2309_09956.binomialRandom_prob_no_indepSet_matching_pairs_le` | `RandomGraphLemma` |
| Proposition 3 (`prop:pairability`, `main.tex:423-457`) | `Papers.arxiv_2309_09956.exists_kPairable_graphState_poly`, `Papers.arxiv_2309_09956.exists_kPairableCLOCC_graphState_poly` | `PairablePoly` |
| Definition 2 (`main.tex:464-466`) | `Papers.arxiv_2309_09956.IsVertexMinorUniversal` | `LocalComplementation` |
| Proposition 4 (`main.tex:470-472`) | `Papers.arxiv_2309_09956.canTransformCLOCC_stabilizerState_of_isVertexMinorUniversal` | `Pairability` |
| Section 5 $K_2$ CLOCC remark (`main.tex:474`) | `Papers.arxiv_2309_09956.not_isVertexMinorUniversal_k2_two`, `Papers.arxiv_2309_09956.canTransformCLOCC_k2_to_bot` | `LocalComplementation`, `Pairability` |
| Corollary 3 (`main.tex:478-480`) | `Papers.arxiv_2309_09956.isKPairable_of_isVertexMinorUniversal_two_mul`, `Papers.arxiv_2309_09956.isKPairableCLOCC_of_isVertexMinorUniversal_two_mul` | `Pairability` |
| Proposition 5 (`main.tex:486-497`) | `Papers.arxiv_2309_09956.lt_sqrt_two_mul_card_logb_three_add_two_of_isVertexMinorUniversal` | `CountingBound` |
| Proposition 6 (`prop:deltaloc_vmu`, `main.tex:503-517`) | `Papers.arxiv_2309_09956.lt_localMinDegree_add_two_of_isVertexMinorUniversal` | `LocalDegreeBounds` |
| Section 5 & Table 1 $K_2$/$K_3$ examples (`main.tex:522, 538-539`) | `Papers.arxiv_2309_09956.not_isVertexMinorUniversal_of_card_le_two`, `Papers.arxiv_2309_09956.isVertexMinorUniversal_k3_two`, `Papers.arxiv_2309_09956.not_isVertexMinorUniversal_k3_three`, `Papers.arxiv_2309_09956.localMinDegree_k2_eq_one`, `Papers.arxiv_2309_09956.localMinDegree_k3_eq_one`, `Papers.arxiv_2309_09956.isKPairable_k2_one`, `Papers.arxiv_2309_09956.isKPairable_k3_one` | `LocalComplementation`, `LocalDegreeBounds`, `Pairability` |
| Proposition 7 (`prop:vmu`, `main.tex:554-578`) | `Papers.arxiv_2309_09956.exists_vertexMinorUniversal_graph_poly` | `VertexMinorUniversalPoly` |
| Definition 3 (`main.tex:585-587`) | `Papers.arxiv_2309_09956.IsRobustKPairable` | `Pairability` |
| Proposition 8 (`main.tex:591-605`) | `Papers.arxiv_2309_09956.isRobustKPairable_of_isVertexMinorUniversal` | `Pairability` |
| Lemma 3 (`lemma:technical1`, `main.tex:642-648`) | `Papers.arxiv_2309_09956.technical1_unique_maximizer`, `Papers.arxiv_2309_09956.technical1_maximizer`, `Papers.arxiv_2309_09956.technical1_lower_bound`, `Papers.arxiv_2309_09956.technical1_literal_false` | `TechnicalLemmas` |
| Lemma 4 (`lemma:technical2`, `main.tex:650-667`) | `Papers.arxiv_2309_09956.choose_mul_choose_two_le_choose_succ` | `TechnicalLemmas` |

## Supporting External Results Proved Inline

Several cited background theorems are proved directly from first principles under standard Lean
axioms so the formalization remains completely unconditional:

- **Perdrix (2006)**: minimum nonempty local-set cardinality equals $\delta_{\mathrm{loc}}(G) + 1$
  (`exists_isLocalSet_card_eq_localMinDegree_succ`, `localMinDegree_succ_le_card_of_isLocalSet` in
  `LocalDegreeBounds.lean`).
- **Cattaneo–Perdrix (2015)**: $2 \delta_{\mathrm{loc}}(G) \le \tau(G) + \log_2 \tau(G)$ for
  $\tau(G) \ne 1$, and $\delta_{\mathrm{loc}}(G) \le 1$ when $\tau(G) = 1$
  (`two_mul_localMinDegree_le_vertexCoverNum_add_logb`,
  `localMinDegree_le_one_of_vertexCoverNum_eq_one` in `LocalDegreeBounds.lean`).
- **Van den Nest–Dehaene–De Moor (2004)**: every stabilizer state is locally Clifford equivalent
  to a graph state (`exists_graphState_localClifford_of_isStabilizerState` in
  `StabilizerStates.lean`).
- **Dahlberg–Helsen–Wehner (2020) branch characterization**: CLOCC reachability of a matching
  graph state implies vertex-minor containment on the matched vertices
  (`exists_vertexMinor_branch_of_canTransformCLOCC_graphState` in `LOCC.lean` and
  `eq_of_localUnitary_graphState_isMatching` in `GraphStates.lean`).
- **Symplectic counting bound**: a direct binary-symplectic upper bound of $6^k \cdot 3^{n - k}$
  on the number of vertex-minors of $G$ on a fixed $k$-subset (`card_vertexMinors_le` in
  `CountingBound.lean`), yielding Proposition 5 cleanly for all $k \ge 0$.

## Module Structure

- `Papers/arxiv_2309_09956/`: top-level umbrella re-exporting all 12 submodules.
- `Papers/arxiv_2309_09956/LocalComplementation.lean`: local complementation, LC-equivalence,
  vertex-minors, `IsVertexMinorUniversal`, matching graphs, and small examples (`K₂`, `K₃`).
- `Papers/arxiv_2309_09956/LocalDegreeBounds.lean`: odd neighborhoods, local sets, local minimum
  degree $\delta_{\mathrm{loc}}$, Perdrix (2006), Cattaneo–Perdrix (2015), Proposition 6, and
  $K_2$/$K_3$ local minimum degrees.
- `Papers/arxiv_2309_09956/CountingBound.lean`: binary symplectic subspaces, $\mathrm{SL}_2(\mathbb{F}_2)$
  action, vertex-minor counting, and Proposition 5.
- `Papers/arxiv_2309_09956/QuantumOperators.lean`: Pauli gates, single-qubit Cliffords, tensor
  operators, local supports, and partial traces (reusing `Cslib.Quantum` and
  `CslibFrontier.Foundations.Quantum`).
- `Papers/arxiv_2309_09956/GraphStates.lean`: graph states $|G\rangle$, canonical stabilizers,
  local Clifford action of local complementation, and separability/matching uniqueness lemmas.
- `Papers/arxiv_2309_09956/StabilizerStates.lean`: multi-qubit Pauli operators, stabilizer states,
  and Van den Nest–Dehaene–De Moor (2004).
- `Papers/arxiv_2309_09956/LOCC.lean`: finite-round LOCC and CLOCC protocols, Kraus-operator branch
  extraction, Pauli measurement updates, and CLOCC vertex-minor tracking.
- `Papers/arxiv_2309_09956/TechnicalLemmas.lean`: Lemma 1, Lemma 3 (maximizer, repaired lower bound,
  and literal-inequality disproof), Lemma 4, binary-entropy and Stirling inequalities.
- `Papers/arxiv_2309_09956/Pairability.lean`: Definitions 1 and 3, Proposition 1, Corollaries 1–3,
  Propositions 2, 4, and 8, connectivity characterization of $1$-pairability, $K_2$ CLOCC remark,
  and non-vacuity witnesses.
- `Papers/arxiv_2309_09956/RandomGraphLemma.lean`: Erdős–Rényi coordinate factorization on
  `SimpleGraph.binomialRandom`, Chernoff bridge via `CslibFrontier.Probability.Chernoff`, and
  Lemma 2.
- `Papers/arxiv_2309_09956/VertexMinorUniversalPoly.lean`: Proposition 7 ($k$-vertex-minor
  universal graphs of order $\le c k^4 \ln k$).
- `Papers/arxiv_2309_09956/PairablePoly.lean`: Proposition 3 ($k$-pairable and CLOCC $k$-pairable
  graph states on $\lfloor c k^3 (\ln k)^3 \rfloor$ qubits).

## Formalization Notes

Two minor slips in `main.tex` (`arXiv:2309.09956`) were encountered
during formalization; both are harmless to the main theorems and are resolved with formal
witnesses under standard Lean axioms:

1. **Direction of the bound in Lemma 3 (`lemma:technical1`, `main.tex:642-648`)**:
   The printed statement writes
   $$f\!\left(\frac{2}{c+2}\right) \le \frac{4 e^{-2}}{(c+2)^2}
     \quad\text{where } f(x) = x^2 (1 - x)^c,\; c > 0,$$
   using $f(x) \le x^2 e^{-xc/(1-x)}$ in the proof. Because $1 - x \ge e^{-x/(1-x)}$ (equivalently
   $\ln(1 + 2/c) < 2/c$), the inequality actually holds in the strict reverse direction
   $$f\!\left(\frac{2}{c+2}\right) > \frac{4 e^{-2}}{(c+2)^2}$$
   for every $c > 0$. The formalization proves the disproof of the printed inequality
   (`Papers.arxiv_2309_09956.technical1_literal_false`, with concrete witness at $c = 2$ in
   `Papers.arxiv_2309_09956.technical1_literal_false_at_two`), together with the unique
   maximizer (`Papers.arxiv_2309_09956.technical1_unique_maximizer`) and the reversed strict
   lower bound (`Papers.arxiv_2309_09956.technical1_lower_bound` and
   `Papers.arxiv_2309_09956.technical1_nat_lower_bound`). Note that the reversed lower bound is
   precisely the inequality applied in the proofs of Proposition 3 (`main.tex:454`) and
   Proposition 7 (`main.tex:568`), so both downstream propositions hold verbatim.

2. **Table 1 entry for $\delta_{\mathrm{loc}}(K_3)$ (`fig:table`, `main.tex:539`)**:
   Table 1 lists $\delta_{\mathrm{loc}}(K_3) = 2$. However, a single local complementation at any
   vertex of $K_3$ removes the opposite edge, yielding the $3$-vertex path $P_3$ whose minimum
   degree is $1$, so $\delta_{\mathrm{loc}}(K_3) = 1$. This is formally verified by
   `Papers.arxiv_2309_09956.localMinDegree_k3_eq_one` and
   `Papers.arxiv_2309_09956.localMinDegree_k3_ne_two`. All remaining $K_3$ entries in Table 1
   remain valid and are proved formally: $|K_3\rangle$ is $1$-pairable
   (`Papers.arxiv_2309_09956.isKPairable_k3_one`, matching $\lceil 1/2 \rceil = 1$), $K_3$ is
   $2$-vertex-minor universal (`Papers.arxiv_2309_09956.isVertexMinorUniversal_k3_two`, matching
   $2 < 1 + 2$), and $K_3$ is not $3$-vertex-minor universal
   (`Papers.arxiv_2309_09956.not_isVertexMinorUniversal_k3_three`).
