# Ramsey Numbers of Connected 4-Clique Matchings (`arxiv-2306.08412`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `0`-`sorry` Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms of:

> Krit Kanopthamakun, Panupong Vichitkunakorn, *Ramsey numbers of connected 4-clique matchings*,
> `arXiv:2306.08412` (`2025-03-12`), https://arxiv.org/abs/2306.08412.

## Source & Attribution

- **Title**: *Ramsey numbers of connected 4-clique matchings*
- **Author(s)**: Krit Kanopthamakun, Panupong Vichitkunakorn
- **Copyright**: Copyright © 2025 Krit Kanopthamakun, Panupong Vichitkunakorn (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.08412 (`arXiv:2306.08412v2`, `2025-03-12`); arXiv math.CO (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Conditional Hypotheses

- **Cited Ramsey prerequisites formalized**: All cited external theorems—Greenwood–Gleason ($R(4,4) = 18$), Faudree–Schelp–Sheehan (1980) for $k$-regular graphs ($1 \le k \le 6$), Lorimer–Mullins (1977) for $R(m K_3, n K_4)$, the Burr–Roberts lower bound $(r^2 - r + 1)n - r + 1 \le R_2(c(n K_r))$, and Roberts (2017) for $n \ge R(r, r)$—are formally proved in `PaperLib.Combinatorics.Ramsey.*` (with Faudree–Schelp–Sheehan derived via `PaperLib.Combinatorics.SimpleGraph.TutteBerge`).
- **Conditional $n = 2$ hypothesis**: As in Theorem `\label{main}` of the paper, $R_2(c(n K_4)) = 13n - 3$ is proved unconditionally for all $n \ge 3$, while the $n = 2$ equality $R_2(c(2 K_4)) = 23$ is proved conditionally on the explicit hypothesis $R_2(2 K_4) \le 23$.
- **Canonical carriers**: Built directly on `Mathlib` (`SimpleGraph`, `SimpleGraph.Subgraph`, `SimpleGraph.induce`, `SimpleGraph.ConnectedComponent`, `SimpleGraph.EdgeLabeling`, `SimpleGraph.IsNClique`, `SimpleGraph.indepNum`) and `PaperLib` (`SimpleGraph.cliqueUnion`, `SimpleGraph.cliqueRamsey`, `SimpleGraph.edgeRamseyNumber`, `SimpleGraph.edgeRamseyNumber₂`, `SimpleGraph.maxCliquePacking`, `SimpleGraph.componentUnionFinset`, `SimpleGraph.matchingCliqueBound`, `SimpleGraph.IsConnectedExtension`, `SimpleGraph.HasConnectedExtension`, `SimpleGraph.IsConnectedEdgeRamsey`, `SimpleGraph.connectedEdgeRamseyNumber`, `SimpleGraph.connectedMulticolorRamsey`, `SimpleGraph.IsConnectedEdgeRamsey₂`, `SimpleGraph.connectedEdgeRamseyNumber₂`).

## Module Architecture

| Module | Scope |
| :--- | :--- |
| `Papers/arxiv_2306_08412/` | Umbrella module re-exporting `Papers.arxiv_2306_08412.PartitionLemma` and `Papers.arxiv_2306_08412.Main`. |
| `Papers/arxiv_2306_08412/PartitionLemma.lean` | Finite-sequence two-or-three-part combining lemmas (`\label{lem:2part}` and sharp line 138 refinement), three-part capacity splitting, and the matching-extraction bound $f_k(u)$ (`fuBound`) with monotonicity, sub-shift superadditivity, and case-split inequalities. |
| `Papers/arxiv_2306_08412/Main.lean` | Matching-extraction bridge, connected-component decomposition and case analysis for Theorem `\label{main}` ($R_2(c(n K_4)) = 13n - 3$ for $n \ge 3$, and $R_2(c(2 K_4)) = 23$ assuming $R_2(2 K_4) \le 23$), and a concrete `[Nontrivial]` separation witness at $n = 3$ ($N = 36$). |

## Source-to-Lean Correspondence

| Source item (`main.tex`, `arXiv:2306.08412`, `2025-03-12`) | Module | Lean declaration(s) |
| :--- | :--- | :--- |
| Section 1, lines 40–48: graph Ramsey numbers $R(G_1, \dots, G_k)$, $R_k(G)$, $R(n_1, \dots, n_k)$, connected extension family $c(G)$, and connected Ramsey numbers $R_k(c(G))$ | `PaperLib.Combinatorics.Ramsey.ConnectedExtremal` | `SimpleGraph.IsConnectedExtension`, `SimpleGraph.HasConnectedExtension`, `SimpleGraph.IsConnectedEdgeRamsey`, `SimpleGraph.connectedEdgeRamseyNumber`, `SimpleGraph.connectedMulticolorRamsey`, `SimpleGraph.IsConnectedEdgeRamsey₂`, `SimpleGraph.connectedEdgeRamseyNumber₂` |
| Section 1, line 42: $R(4, 4) = 18$ | `PaperLib.Combinatorics.Ramsey.ExactValues` | `SimpleGraph.cliqueRamsey_four_four` |
| Theorem `\label{ram}` (lines 53–56, citing Roberts 2017): $R_2(c(n K_r)) = (r^2 - r + 1)n - r + 1$ for $r \ge 4$ and $n \ge R(r, r)$ | `PaperLib.Combinatorics.Ramsey.ConnectedCliqueMatching` | `SimpleGraph.connectedEdgeRamseyNumber₂_cliqueUnion_const`, `SimpleGraph.connectedMulticolorRamsey_two_cliqueUnion_const` |
| Section 1, line 58 (citing Burr 1981 / Roberts 2017): lower bound $(r^2 - r + 1)n - r + 1 \le R_2(c(n K_r))$ for $r \ge 3, n \ge 2$ (proved for $r \ge 2, n \ge 1$) | `PaperLib.Combinatorics.Ramsey.ConnectedExtremal` | `SimpleGraph.le_connectedEdgeRamseyNumber₂_cliqueUnion` |
| Lemma `\label{lem:2part}` (lines 74–78) and line 138 remark: combining $a_1 \ge \dots \ge a_t \ge 1$ ($a_i \le n - 1$, sum $k \ge 2n - 3 + \lfloor (n-1)/4 \rfloor$) into three parts $\ge \lceil n/4 \rceil$ or two parts $\ge n - 2$ | `Papers/arxiv_2306_08412/PartitionLemma.lean` | `Papers.arxiv_2306_08412.exists_partition_three_or_two_of_sum_le`, `Papers.arxiv_2306_08412.exists_partition_three_or_two_sharp` |
| Theorem `\label{thm:mK2}` (lines 142–148, citing Faudree–Schelp–Sheehan 1980) and lines 150–153 specialization $R(m K_2, (k + 1) K_4)$ | `PaperLib.Combinatorics.Ramsey.RegularMatching`, `PaperLib.Combinatorics.Ramsey.CliqueMatching` | `SimpleGraph.edgeRamseyNumber₂_cliqueUnion_two_of_regular`, `SimpleGraph.edgeRamseyNumber₂_cliqueUnion_two_cliqueUnion_const`, `SimpleGraph.edgeRamseyNumber₂_cliqueUnion_two_cliqueUnion_four_succ` |
| Lemma `\label{lem:fu}` (lines 157–166): red matching of size $f_k(u)$ in a $2$-edge-coloring of $K_{4k+u}$ with at most $k$ disjoint blue $K_4$ | `Papers/arxiv_2306_08412/PartitionLemma.lean`, `Papers/arxiv_2306_08412/Main.lean` | `Papers.arxiv_2306_08412.fuBound`, `Papers.arxiv_2306_08412.matchingCliqueBound_four_eq_fuBound`, `Papers.arxiv_2306_08412.cliqueUnion_two_isContained_of_not_four_compl`, `Papers.arxiv_2306_08412.cliqueUnion_two_isContained_induce_of_not_four_compl`, `Papers.arxiv_2306_08412.cliqueUnion_two_isContained_of_edgeLabeling_not_four` |
| Theorem `\label{lem:mK_3}` (lines 179–185, citing Lorimer–Mullins 1977) and lines 187–188 specialization $R(m K_3, (k + 1) K_4)$ | `PaperLib.Combinatorics.Ramsey.TriangleQuadruple` | `SimpleGraph.edgeRamseyNumber₂_cliqueUnion_three_cliqueUnion_four`, `SimpleGraph.edgeRamseyNumber₂_cliqueUnion_three_cliqueUnion_four_succ` |
| Theorem `\label{main}` (lines 193–196): $R_2(c(n K_4)) = 13n - 3$ for $n \ge 3$, and $R_2(c(2 K_4)) = 23$ if $R_2(2 K_4) \le 23$ | `Papers/arxiv_2306_08412/Main.lean` | `Papers.arxiv_2306_08412.connectedEdgeRamseyNumber₂_cliqueUnion_four`, `Papers.arxiv_2306_08412.connectedMulticolorRamsey_two_cliqueUnion_four`, `Papers.arxiv_2306_08412.connectedEdgeRamseyNumber₂_cliqueUnion_four_two_of_le`, `Papers.arxiv_2306_08412.connectedMulticolorRamsey_two_cliqueUnion_four_two_of_le`, `Papers.arxiv_2306_08412.connectedEdgeRamseyNumber₂_cliqueUnion_four_main`, `Papers.arxiv_2306_08412.connectedMulticolorRamsey_two_cliqueUnion_four_main`, `Papers.arxiv_2306_08412.exists_nontrivial_connectedFourClique_witness` |

## Formalization Notes

None. All compiled definitions, lemmas, and theorems in `main.tex` (`arXiv:2306.08412`, `2025-03-12`) formalized without statement discrepancies.
