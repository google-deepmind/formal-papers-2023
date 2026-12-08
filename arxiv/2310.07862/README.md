# Formalization of *An $\tilde\Omega\big(\sqrt{\log |T|}\big)$ Lower Bound for Steiner Point Removal*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yu Chen and Zihan Tan, *"An $\tilde\Omega\big(\sqrt{\log |T|}\big)$ Lower Bound for Steiner Point Removal"* (`arXiv:2310.07862`), proving unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) that for every sufficiently large integer $k$ (both even and odd), there exists a connected positively weighted graph $(G, w_G)$ and a $k$-element terminal set $T \subseteq V(G)$ such that every Steiner point removal (SPR) solution $(H, w_H)$ of $(G, w_G)$ with respect to $T$ has multiplicative stretch at least $\frac{1}{300}\sqrt{\log_2 k / \log_2 \log_2 k}$.

## Source & Attribution

- **Title**: *An $\tilde\Omega\big(\sqrt{\log |T|}\big)$ Lower Bound for Steiner Point Removal*
- **Author(s)**: Yu Chen, Zihan Tan
- **Copyright**: Copyright © 2023 Yu Chen, Zihan Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07862 (`arXiv:2310.07862v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Architecture

All declarations live inside `namespace Papers.arxiv_2310_07862` and build directly on upstream graph-minor and weighted-graph metric carriers:

- Weighted walk length and shortest-path distance (`SimpleGraph.walkLength`, `SimpleGraph.vertexDist`) from `CslibFrontier.Foundations.Combinatorics.SimpleGraph.MetricGraph.Basic`.
- Connected branch-set and stepwise graph minors (`SimpleGraph.IsMinor`, `SimpleGraph.IsStepMinor`, `SimpleGraph.IsMinor.ncard_edgeSet_le`) from `PaperLib.Combinatorics.GraphMinor.Contraction`.

### Modules

- `Papers/arxiv_2310_07862/Defs.lean`: extended-real weighted distance (`weightedEDist`), weighted girth (`weightedGirth`), SPR solutions (`IsSPRSolution`), image walks (`imageWalk`), Observations 1–3, Corollary 4, and the `pathGraph 4` SPR non-vacuity witness (`isSPRSolution_path4_witness`).
- `Papers/arxiv_2310_07862/PendantGraph.lean`: the pendant-terminal graph construction (`pendantGraph`, `pendantWeight`, `terminalSet`), connectivity, edge count, weighted girth preservation, and exact terminal-to-terminal distance formulas.
- `Papers/arxiv_2310_07862/DirPaths.lean`: directed non-backtracking length-$L$ paths (`DirPath`), cycle-free simplicity below girth, exact counting and subpath uniformity (Observation 6), and directed/undirected covering counts along simple paths (Observation 7).
- `Papers/arxiv_2310_07862/CubicHighGirth.lean`: self-contained Erdős–Sachs construction of connected $3$-regular high-girth bipartite graphs (`exists_connected_cubic_le_egirth`).
- `Papers/arxiv_2310_07862/Covering.lean`: covering number `covDirPath`, contiguous intersection (`isInterval_inter_dirPath`), Observation 5 (`obs_cov`), and Lemma 2 (`lem_cover`).
- `Papers/arxiv_2310_07862/MainTheorem.lean`: parameter bounds (`paramM`, `paramS`, `thresholdK`), Lemma 1 (`lem_main_edist`, `lem_main`), Theorem 1 (`thm_main`), the directed-path counterexamples to Observation 7 (`obs_dir_cover_counterexample`, `exists_obs_dir_cover_counterexample`), and the cubic parity lemma (`not_exists_cubic_of_odd`).
- `Papers/arxiv_2310_07862/`: top-level umbrella re-exporting all six modules.

### Main Results Mapping

| Source item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Theorem 1 (`\label{thm: main}`, L166–169) | `Papers.arxiv_2310_07862.thm_main` |
| Observation 1 (`\label{obs: girth}`, L185–195) | `Papers.arxiv_2310_07862.obs_girth`, `Papers.arxiv_2310_07862.obs_girth_of_isPath` |
| Observation 2 (`\label{obs: minor}`, L203–206) | `Papers.arxiv_2310_07862.obs_minor`, `Papers.arxiv_2310_07862.obs_stepMinor` |
| Observation 3 (`\label{obs: length}`, L224–230) | `Papers.arxiv_2310_07862.obs_length` |
| Corollary 4 (`\label{obs: minor dist}`, L232–240) | `Papers.arxiv_2310_07862.cor_minor_dist`, `Papers.arxiv_2310_07862.cor_minor_dist_of_spr` |
| Lemma 1 (`\label{lem: main}`, L259–263) | `Papers.arxiv_2310_07862.lem_main_edist`, `Papers.arxiv_2310_07862.lem_main` |
| Lemma 2 (`\label{lem:cover}`, L372–434) | `Papers.arxiv_2310_07862.lem_cover` |
| Observation 5 (`\label{obs: cov}`, L393–402) | `Papers.arxiv_2310_07862.obs_cov` |
| Observation 6 (unlabelled, L404–417) | `Papers.arxiv_2310_07862.card_dirPath`, `Papers.arxiv_2310_07862.card_dirPath_subpath_fiber` |
| Observation 7 (unlabelled, L420–425) | `Papers.arxiv_2310_07862.card_coveredUndirPaths_le`, `Papers.arxiv_2310_07862.card_coveredDirPaths_le`, `Papers.arxiv_2310_07862.card_coveredDirPaths_eq` |

## Formalization Notes

1. **Orientation convention between Observation 6 (`main.tex:404–407`, `arXiv:2310.07862`) and Observation 7 (`main.tex:420–425`, `arXiv:2310.07862`)**: Observation 6 states that the number of length-$S$ paths in $G'$ is $k \cdot 3 \cdot 2^{S-1}$, which is the exact count of *directed* (ordered) length-$S$ paths (`card_dirPath`; the undirected count is $\frac{1}{2} k \cdot 3 \cdot 2^{S-1}$). Under that same directed convention, a simple path $Q \in \mathcal{Q}$ whose interior in $G'$ has $r$ edges covers $2(r + 1 - S)$ directed length-$S$ paths (`card_coveredDirPaths_eq`, accounting for both forward and reverse traversals), which can exceed $(\log_2 k)/100$ when $r = \lfloor (\log_2 k)/100 \rfloor - 2M$. We prove this explicitly under standard Lean axioms in `Papers.arxiv_2310_07862.obs_dir_cover_counterexample` (and unconditionally with a joint standing-hypothesis witness in `Papers.arxiv_2310_07862.exists_obs_dir_cover_counterexample`), formalize both the undirected bound $\le r$ (`card_coveredUndirPaths_le`) matching the proof in `main.tex:423–425` and the sharp directed bound $\le 2r$ (`card_coveredDirPaths_le`), and complete Lemma 2 (`lem_cover`), Lemma 1 (`lem_main`), and Theorem 1 (`thm_main`) using the factor-$2$ directed bound without any loss in the probability threshold $0.9$ or asymptotic lower bound.
2. **Odd $k$ in Section 3 (`main.tex:249–252`, `arXiv:2310.07862`)**: A $3$-regular graph on $k$ vertices exists only when $k$ is even (`Papers.arxiv_2310_07862.not_exists_cubic_of_odd`). To establish Theorem 1 (`thm_main`) for *every* integer $k \ge K_0$ (both even and odd) without restricting to even $k$, we take a connected $3$-regular high-girth base graph $G'$ on $k' = 2\lfloor k / 2 \rfloor$ vertices and attach $k$ pendant terminals of weight $M$ via `hardAttach` (which is the identity for even $k$, and attaches one additional pendant terminal to vertex $0$ for odd $k$). Every edge-count, girth, and pairwise terminal-distance bound carries over uniformly.
