# Graphs Whose Mixed Metric Dimension Is Equal to Their Order (`arXiv:2305.19620v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, construction, lemma, proposition, theorem, and corollary
in `arXiv:2305.19620v1` (`main.tex`), verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or unproven
hypotheses.

## Formalization Notes

Source: Ali Ghalavand, Sandi Klavžar, and Mostafa Tavakoli, *Graphs whose mixed metric dimension is
equal to their order*, `arXiv:2305.19620v1` (`main.tex`).

### 1. Strict Inequality $n > t \ge 5$ in the Order and Maximum-Degree Realization Theorem

- **Compiled location**: `main.tex`, Section 2, unlabeled theorem at
  lines 236–238 (and proof at lines 240–403) in `arXiv:2305.19620v1`.
- **Printed statement**: *"If $n \geq t \geq 5$, then there exists a max-mdim graph $G$ with
  $n(G) = n$ and $\Delta(G) = t$."*
- **Note**: Under the paper's standing assumption that graphs are finite, simple,
  and connected (`main.tex`, line 99), no simple graph $G$ of order $n(G) = n \ge 1$ can satisfy
  $\Delta(G) = n$, because looplessness restricts every open neighborhood $N_G(v)$ to
  $V(G) \setminus \{v\}$ and therefore forces $\Delta(G) \le n - 1$. Consequently, at the boundary
  $n = t$ (for instance, $n = t = 5$), no simple graph—and in particular no connected max-mdim
  graph—has $n(G) = n$ and $\Delta(G) = t$. In the proof (`main.tex`, lines 400–402), the odd-case
  parameter $r = (n - t + 4) / 2$ evaluates at $n = t$ to $r = 2$, where deleting a vertex from
  $H_2 = P_2 \boxtimes K_2 \cong K_4$ reduces the degrees of the remaining edge endpoints from $3$
  to $2$, yielding $\Delta(\Lambda_{t-1, 2}^-) = t - 1$ rather than $t$. (At $n = t + 1$ and
  $n = t + 2$, the formulas $r = (n - t + 3) / 2 = 2$ and $r = (n - t + 4) / 2 = 3$ fall below the
  prose bound $r \ge 4$ on line 241, but both $\Lambda_{t-1, 2}$ and $\Lambda_{t-1, 3}^-$ do achieve
  order $n$ and maximum degree $t$.)
- **Verified counterexample and adjusted formulation** (`Papers/arxiv_2305_19620/DegreeRealization.lean`):
  - Counterexample on genuine `SimpleGraph` carriers:
    `Papers.arxiv_2305_19620.maxDegree_ne_card_of_pos` (for all finite simple graphs of order
    $n \ge 1$) and `Papers.arxiv_2305_19620.not_exists_maxMdim_card_five_maxDegree_five`
    (specializing to $n = t = 5$).
  - Sharp amended theorems:
    `Papers.arxiv_2305_19620.exists_connected_isMaxMdim_fin_and_maxDegree_eq` and the exact
    equivalence `Papers.arxiv_2305_19620.exists_connected_isMaxMdim_fin_maxDegree_eq_iff`
    establishing that for $5 \le t$, a connected max-mdim simple graph of order $n$ and maximum
    degree $t$ exists if and only if $t < n$.

## Source & Attribution

- **Title**: *Graphs whose mixed metric dimension is equal to their order*
- **Author(s)**: Ali Ghalavand, Sandi Klavžar, Mostafa Tavakoli
- **Copyright**: Copyright © 2023 Ali Ghalavand, Sandi Klavžar, Mostafa Tavakoli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19620 (`arXiv:2305.19620v1`, submitted 2023-05-31); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Canonical Carriers

All paper-specific declarations are isolated in `namespace Papers.arxiv_2305_19620` and stated on
shared `SimpleGraph` carriers:

- **Mixed metric dimension & maximal neighbors**: `SimpleGraph.IsMixedMetricGenerator` and
  `SimpleGraph.mixedMetricDim` (`PaperLib.Combinatorics.SimpleGraph.MetricDimension`), together
  with `SimpleGraph.IsMaximalNeighbor` and `SimpleGraph.HasMaximalNeighbor`
  (`PaperLib.Combinatorics.SimpleGraph.MaximalNeighbor`).
- **Graph operations & structural invariants**: `SimpleGraph.strongProd` (`G ⊠ H`,
  `PaperLib.Combinatorics.GrundyDomination.Basic`), `SimpleGraph.IsCutVertex`
  (`TauCeti.Combinatorics.SimpleGraph.Connectivity.CutVertex`), `SimpleGraph.IsBlockGraph` and
  `SimpleGraph.IsTree` (`PaperLib.Combinatorics.BlockGraph.Basic`), and `SimpleGraph.IsUniversal`,
  `SimpleGraph.maxDegree`, `SimpleGraph.pathGraph`, and `SimpleGraph.completeGraph` (`Mathlib`).

Following standard graph-theoretic convention for mixed metric dimension on complete graphs, block
graphs, and trees, results whose statements require at least one edge ($n(G) \ge 2$, since the
$1$-vertex graph $K_1$ has $\mathrm{mdim}(K_1) = 0$) carry `[Nontrivial V]`. One boundary
discrepancy in the order and maximum-degree realization theorem (`main.tex`, lines 236–238, where
$n \ge t \ge 5$ must be $n > t \ge 5$ because $\Delta(G) \le n - 1$ on simple graphs) is documented
with a verified counterexample and adjusted formulation in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_19620/Defs.lean` | `IsMaxMdim`, maximal-neighbor characterization, generator forcing lemma, `IsChemicalGraph`, `cutVertexSet`, `cutVertexCount`, and benchmark graphs `completeGraph`, `SimpleGraph.diamondGraph` ($K_4 - e$), `fig1Graph` ($P_3 \boxtimes P_2$), and `graphG6` ($G_6$). |
| `Papers/arxiv_2305_19620/MaxDegreeBound.lean` | Maximum-degree bound `five_le_maxDegree_of_isMaxMdim` ($\Delta(G) \ge 5$ for connected max-mdim graphs with $n(G) \ge 7$), isomorphism uniqueness of $G_6$ at $n(G) = 6, \Delta(G) = 4$, chemical-graph corollary `mixedMetricDim_le_card_sub_one_of_isChemicalGraph`, and disconnected sharpness witness $K_4 \oplus K_3$. |
| `Papers/arxiv_2305_19620/ProductAndUniversal.lean` | Strong products `G ⊠ completeGraph (Fin 2)`, infinite sharpness family $P_n \boxtimes K_2$ with $\Delta = 5$ for $n \ge 3$, edge-deleted complete graphs retaining two universal vertices, and mixed metric dimension of graphs with $\ge 2$ or $= 1$ universal vertices. |
| `Papers/arxiv_2305_19620/Amalgamation.lean` | Quotient edge amalgamation `EdgeAmalgVert` and `edgeAmalg` ($A(G, e_G; H, e_H)$), vertex count, connectivity, vertex degrees, and preservation of max-mdim (`isMaxMdim_edgeAmalg`). |
| `Papers/arxiv_2305_19620/DegreeRealization.lean` | Ribbon families $H_r$, $H_r^-$, $\Lambda_{k,r}$, and $\Lambda_{k,r}^-$, sharp realization `exists_connected_isMaxMdim_fin_and_maxDegree_eq` and `exists_connected_isMaxMdim_fin_maxDegree_eq_iff` ($5 \le t < n$), and boundary counterexamples at $n = t$. |
| `Papers/arxiv_2305_19620/CutVertices.lean` | Cut-vertex removal from mixed resolving sets (`isMixedMetricGenerator_diff_singleton_of_isCutVertex`, `\label{thm:cut}`(i)), upper bound and equality criterion (`mixedMetricDim_le_card_sub_cutVertexCount`, `mixedMetricDim_eq_card_sub_cutVertexCount_iff`, `\label{thm:cut}`(ii)), block-graph formula (`mixedMetricDim_eq_card_sub_cutVertexCount_of_isBlockGraph`), and tree leaf-count formula (`IsTree.mixedMetricDim_eq_leaf_ncard`). |
| `Papers/arxiv_2305_19620/` | Root umbrella re-exporting all six modules. |
