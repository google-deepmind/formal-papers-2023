# Efficient Learning of Sparse Pauli-Lindblad Models for Fully Connected Qubit Topology

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2311.11639v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

### 1. Theorem 2 (`\label{theorem:reformulation SIV}`, `main.tex`, lines 103–139): Maximum Clique Size vs. Four-Colorability

- **Compiled source statement (`arXiv:2311.11639v1`, `main.tex`, lines 103–106)**:
  Theorem 2 states that for any qubit-topology graph $G = (V, E)$ with maximum clique size at
  most $4$, there exist nine Pauli strings whose substrings at $(v_i, v_j)$ exactly cover
  $\{X, Y, Z\}^{\otimes 2}$ for every edge $(v_i, v_j) \in E$. In the proof (`main.tex`,
  line 138), the four vertex columns of Table 1 are extended across
  all vertices of $G$ using the same row-wise pattern.

- **Statement discrepancy and counterexample**:
  Extending the four columns of Table 1 across $G$ requires assigning each vertex a column index
  in $\{1, 2, 3, 4\}$ so that adjacent vertices receive distinct columns, which is equivalent to
  $4$-colorability ($\chi(G) \le 4$) rather than bounded clique number ($\omega(G) \le 4$).
  Moreover, even allowing arbitrary nine-string Pauli arrangements not derived from Table 1,
  bounded clique size $\omega(G) \le 4$ does not suffice in general:
  - Consider the connected $7$-vertex graph $G = K_2 + C_5$ (`counterexampleGraph : SimpleGraph (Fin 7)`
    in `Papers/arxiv_2311_11639/BoundedClique.lean`), formed by joining an edge $\{0, 1\}$ to all
    vertices of the $5$-cycle $2 - 3 - 4 - 5 - 6 - 2$.
  - Because $C_5$ is triangle-free, every clique in $K_2 + C_5$ meets $\{0, 1\}$ in at most $2$
    vertices and $\{2, 3, 4, 5, 6\}$ in at most $2$ vertices, so $K_2 + C_5$ has maximum clique
    size $4$ (`counterexampleGraph_cliqueFree_five`, `counterexampleGraph_cliqueNum_eq_four`).
  - However, on any graph admitting nine Pauli strings covering $\{X, Y, Z\}^{\otimes 2}$ on
    every edge, the $3 \times 3$ Latin-square structure on the rows indexed by an adjacent pair
    $(u_1, u_2)$ forces the induced subgraph on the common neighborhood $N(u_1) \cap N(u_2)$ to
    be $2$-colorable (`exists_bool_coloring_commonNeighbors_of_edge`,
    `colorable_two_induce_commonNeighbors_of_edge`). Since the common neighborhood of $(0, 1)$ in
    $K_2 + C_5$ is the non-bipartite $5$-cycle $C_5$, no nine Pauli strings cover
    $\{X, Y, Z\}^{\otimes 2}$ on all edges of $K_2 + C_5$
    (`not_exists_nine_pauliStrings_counterexampleGraph`,
    `not_exists_nine_singlePauliCoversEdges_counterexampleGraph`).

- **Adjusted formulation formalized in `BoundedClique.lean`**:
  1. `exists_nine_pauliStrings_of_colorable_four` (and
     `exists_nine_singlePauliExactlyCoversEdges_of_colorable_four`): every $4$-colorable simple
     graph (`G.Colorable 4`, which includes all chordal, planar, and $3$-degenerate graphs with
     maximum clique size at most $4$, and strictly generalizes Theorem 1 as witnessed on $K_4$ by
     `completeGraph_fin_four_colorable_not_isDegenerate_two`) admits nine Pauli strings
     bijectively covering $\{X, Y, Z\}^{\otimes 2}$ on every edge.
  2. `exists_tableOne_extension_iff_colorable_four`: a row-wise extension of the four columns of
     Table 1 covers $\{X, Y, Z\}^{\otimes 2}$ on every edge of $G$ if and only if `G.Colorable 4`.
  3. `cliqueFree_five_of_exists_nine_pauliStrings`: conversely, every graph admitting nine
     covering Pauli strings satisfies `G.CliqueFree 5` ($\omega(G) \le 4$).

## Source & Attribution

- **Title**: *Efficient learning of Sparse Pauli Lindblad models for fully connected qubit topology*
- **Author(s)**: Jose Este Jaloveckas, Minh Tham Pham Nguyen, Lilly Palackal, Jeanette Miriam Lorenz, Hans Ehm
- **Copyright**: Copyright © 2023 Jose Este Jaloveckas, Minh Tham Pham Nguyen, Lilly Palackal, Jeanette Miriam Lorenz, Hans Ehm (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11639 (`arXiv:2311.11639v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

All mathematical definitions, equations, constructions, tables, diagrams, and theorems of
`arXiv:2311.11639v1` are formalized inside `namespace Papers.arxiv_2311_11639` under standard
Lean axioms (with no external megatheorems or conditional hypotheses):

1. **Sparse Pauli-Lindblad (SPL) noise model and operator exponential (Section 2, Eq. (1))**:
   - Single-qubit (`SinglePauli`, `NonIdPauli`) and `N`-qubit (`pauliStringMatrix`) Pauli
     operators bridged to `QuantumInformation.pauliBitMat` and `QuantumInformation.pauliNMat`,
     binary weight patterns (`weightPattern`), Pauli Hamming weights (`pauliWeight`), and
     two-local Pauli strings on a qubit-topology graph (`IsTwoLocalOnGraph`).
   - Pairwise commutativity of all `N`-qubit Pauli conjugation superoperators
     (`commute_pauliConjugationCLM`) and the operator-exponential factorization
     `exp_splGeneratorCLM_eq_noncommProd` proving Equation (1):
     $$\exp(\mathcal{L}) = \prod_{P \in \mathcal{K}} \big(w_P\,\mathrm{id} + (1 - w_P)\,\mathrm{Ad}_P\big), \qquad w_P = \frac{1 + e^{-2\lambda_P}}{2}.$$
   - Cycle-benchmarking sufficiency (`CoversPauliPairsOnEdges.exists_basis_matching_twoLocal`):
     any `{X, Y, Z}^{⊗ 2}` edge covering on a graph without isolated vertices matches every
     two-local Pauli string on its full non-identity support.

2. **Nine-basis `{X, Y, Z}^{⊗ 2}` edge coverings and clique obstructions (Section 3, Theorems 1–2; Section 4)**:
   - **Theorem 1 (`theorem_SIV_vandenBerg2023`, `exists_nine_pauliStrings_of_isDegenerate`,
     `exists_nine_pauliStrings_of_linearOrder_predecessors`)**: every qubit-topology graph with a
     vertex ordering in which each vertex has at most two earlier neighbors (`2`-degeneracy)
     admits `9` Pauli strings bijectively covering `{X, Y, Z}^{⊗ 2}` on every edge.
   - **Table 1 and Theorem 2 (`tableOnePauli`, `exists_nine_pauliStrings_of_colorable_four`,
     `exists_tableOne_extension_iff_colorable_four`)**: the explicit `9 × 4` table covers `K_4`
     and extends row-wise to an arbitrary graph `G` if and only if `G` is `4`-colorable
     (`G.Colorable 4`). As documented in `## Formalization Notes`, `counterexampleGraph` (`K_2 + C_5` on
     `Fin 7`) is connected and has maximum clique size `4` yet admits no `9`-string
     `{X, Y, Z}^{⊗ 2}` edge covering (`not_exists_nine_singlePauliCoversEdges_counterexampleGraph`),
     showing that `G.Colorable 4` is the sharp global condition for the Table 1 argument.
   - **Lower bound on `K_N` (`not_exists_nine_pauliStrings_completeGraph`)**: any graph admitting
     a `9`-string `{X, Y, Z}^{⊗ 2}` edge covering is `K_5`-free (`G.CliqueFree 5`), so `9`
     measurement bases are insufficient on `K_N` for every `N ≥ 5`.

3. **Logarithmic construction for fully connected topologies (Section 3, Theorem 3, Eqs. (2)–(3), Figs. 2–3)**:
   - **Theorem 3 (`theorem_full_connectivity`, `theorem_full_connectivity_singlePauli`,
     `theorem_full_connectivity_completeGraph`)**: for every `N ≥ 4`, the explicit
     divide-and-conquer construction `fullConnectivityPauliStrings N` uses
     $3\big(1 + 2\lceil \log_2(N - 2)\rceil\big)$ Pauli strings to cover $\{X, Y, Z\}^{\otimes 2}$
     on every edge of `SimpleGraph.completeGraph (Fin N)`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2311_11639/Defs.lean` | `SinglePauli`, `NonIdPauli`, `pauliStringMatrix`, `weightPattern`, `pauliWeight`, `IsTwoLocalOnGraph`, `{X, Y, Z}^{⊗ 2}` edge-covering predicates, and two-local measurement coverage |
| `Papers/arxiv_2311_11639/LindbladChannel.lean` | `pauliConjugationCLM`, `splGeneratorCLM`, `splWeight`, `splFactorChannelCLM`, `commute_pauliConjugationCLM`, and `exp_splGeneratorCLM_eq_noncommProd` (Eq. (1)) |
| `Papers/arxiv_2311_11639/BoundedClique.lean` | `tableOnePauli` (Table 1), `theorem_SIV_vandenBerg2023` (Theorem 1), `exists_nine_pauliStrings_of_colorable_four` and `exists_tableOne_extension_iff_colorable_four` (Theorem 2), `not_exists_nine_pauliStrings_completeGraph`, and `counterexampleGraph` |
| `Papers/arxiv_2311_11639/FullConnectivity.lean` | Column triples `sigmaX`–`sigmaZ` and `sigma0`–`sigma2` (Eqs. (2)–(3)), divide-and-conquer table (`fullConnectivityBlockTable`, `fullConnectivityPauliStrings`, Figs. 2–3), and `theorem_full_connectivity` (Theorem 3) |
| `Papers/arxiv_2311_11639/` | Top-level umbrella module |
