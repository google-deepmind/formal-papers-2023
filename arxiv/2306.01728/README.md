# The Diameter of Randomly Twisted Hypercubes (`arxiv-2306.01728`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Lucas Aragão, Maurício Collares, Gabriel Dahia, and João Pedro Marciano,
*"The diameter of randomly twisted hypercubes"* (*European Journal of Combinatorics*, 2025),
anchored to `main.tex`.

Public declarations live in namespace `Papers.arxiv_2306_01728` across seven modules
re-exported by `Papers/arxiv_2306_01728/`, building on `Mathlib`, `TauCeti`
(`TauCeti.Probability.Distributions.Hypergeometric.Sampling`,
`TauCeti.Probability.Distributions.Uniform.Permutation`), and `PaperLib`
(`PaperLib.Combinatorics.SimpleGraph.HammingGraph`,
`PaperLib.Combinatorics.SimpleGraph.MetricBall`,
`PaperLib.Combinatorics.TwistedHypercube.Basic`,
`PaperLib.InformationTheory.Entropy.Shannon`,
`PaperLib.Probability.Concentration.Hypergeometric.Chernoff`):

- `Papers/arxiv_2306_01728/Defs.lean`: `PMF`-based real event probabilities `eventProb`,
  half-subgraphs `leftHalfGraph` and `rightHalfGraph` over `SimpleGraph.twistJoin` and
  `SimpleGraph.IsTwistedHypercube`, step distribution `twistedStepPMF`, random twisted hypercube
  sequences `IsTwistedHypercubeSeq`, and canonical instances `duplicubeSeq` and
  `indepTwistedHypercubeSeq`.
- `Papers/arxiv_2306_01728/Subcubes.lean`: matching partner involution `flipPartner` ($\eta_k$)
  and uniqueness `existsUnique_flipPartner`, largest differing coordinate `maxDiffCoord` ($\alpha$),
  subcube vertex sets `subcubeVerts`, embeddings/projections `subcubeEmbed` and `subcubeProj`,
  induced subcubes `subcubeGraph` and `subcubeIsoInduce`, and the quasirandomness event
  `quasirandomEvent` ($E_{k,t}$).
- `Papers/arxiv_2306_01728/Deterministic.lean`: $Q_n$ specialization
  (`hypercubeGraph_succ_eq_twistJoin`, `isTwistedHypercube_hypercubeGraph`), non-bipartite
  $3$-dimensional witness (`twistedCubeThreeNonBipartite` recalling
  `SimpleGraph.twistedThreeCube`, `not_isBipartite_twistedCubeThreeNonBipartite`,
  `not_iso_twistedCubeThreeNonBipartite_hypercubeGraph`), involution/adjacency/degree properties
  (`IsTwistedHypercube.flipPartner_involutive`, `IsTwistedHypercube.adj_iff_exists_flipPartner`,
  `IsTwistedHypercube.degree_eq`, `IsTwistedHypercube.isRegularOfDegree`), greedy walk and
  diameter bounds (`IsTwistedHypercube.dist_le_maxDiffCoord`, `IsTwistedHypercube.diam_le`), and
  subcube cardinality (`card_filter_maxDiffCoord_le`, `card_filter_maxDiffCoord_le_real`,
  `\eqref{eq:size-of-subcube}`).
- `Papers/arxiv_2306_01728/BallBounds.lean`: flip sequences `flipSeq`, closed metric ball lower
  bound (`IsTwistedHypercube.ncard_metricBall_ge_choose`), regular sphere
  and ball upper bounds (`IsTwistedHypercube.ncard_metricSphere_le_pow`,
  `IsTwistedHypercube.ncard_metricBall_le_two_mul_pow`), deterministic volume-growth diameter
  lower bound (`IsTwistedHypercube.sub_one_div_logb_le_diam`), deterministic
  quasirandomness-to-diameter upper bound
  (`IsTwistedHypercube.diam_le_of_forall_mem_quasirandomEvent`), and non-degenerate witness
  `exists_nontrivial_quasirandomEvent_witness`.
- `Papers/arxiv_2306_01728/Probability.lean`: support-restricted event probability monotonicity
  (`eventProb_inter_support`, `eventProb_mono_of_support`), induced subcube marginal law
  (`IsTwistedHypercubeSeq.map_subcubeGraph`), uniform permutation measure and hypergeometric
  disjointness bounds (`toMeasure_uniformFintype_perm`,
  `eventProb_uniformFintype_perm_disjoint_le`,
  `eventProb_uniformFintype_perm_disjoint_symm_le`), and pairwise union bound for $E_{k,t}^c$
  (`pairGoodEvent`, `compl_quasirandomEvent_subset_biUnion`, `pairGoodEvent_subcubeGraph`,
  `IsTwistedHypercubeSeq.eventProb_compl_pairGoodEvent_top_le`,
  `IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le_of_bounds`).
- `Papers/arxiv_2306_01728/Quasirandomness.lean`: high-probability quasirandomness lemma
  `\label{lem:whp}` (`IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le_two_pow_mul_exp`,
  `IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le`,
  `IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_eventually`) showing
  $\mathbb{P}(E_{k,t}^c) \le \exp(-k^{3/2})$ for $t \ge 3$ and
  $\max(4 t^{2t}, n / (\log_2 n)^2) \le k \le n$ when $n$ is sufficiently large.
- `Papers/arxiv_2306_01728/Diameter.lean`: probability-$1$ deterministic lower bound
  (`IsTwistedHypercubeSeq.eventProb_sub_one_div_logb_le_diam`,
  `IsTwistedHypercubeSeq.tendsto_eventProb_sub_one_div_logb_le_diam`), uniform and fixed-sequence
  `Remark` (`IsTwistedHypercubeSeq.diameter_remark_uniform`,
  `IsTwistedHypercubeSeq.diameter_remark` giving $\mathrm{diam}(\mathbf{G}_n) = n / \log_2 n +
  O(n \log_2 \log_2 n / (\log_2 n)^2)$ w.h.p. with universal $C = 128$), main theorem
  `\label{thm:diam}` (`IsTwistedHypercubeSeq.diameter_tendsto`,
  `IsTwistedHypercubeSeq.diameter_tendsto_lt`, `IsTwistedHypercubeSeq.diameter_tendsto_two_sided`
  establishing $\mathrm{diam}(\mathbf{G}_n) = (1 + o(1)) n / \log_2 n$ w.h.p.), and
  specializations `duplicubeSeq_diameter_tendsto` and `indepTwistedHypercubeSeq_diameter_tendsto`.

## Source & Attribution

- **Title**: *The diameter of randomly twisted hypercubes*
- **Author(s)**: Lucas Aragão, Maurício Collares, Gabriel Dahia, and João Pedro Marciano
- **Source**: [https://arxiv.org/abs/2306.01728](https://arxiv.org/abs/2306.01728) (latest arXiv record: [`arXiv:2306.01728v2`](https://arxiv.org/abs/2306.01728v2), 2024-10-10; initial submission: [`arXiv:2306.01728v2`](https://arxiv.org/abs/2306.01728v2), 2023-06-02); DOI: [10.1016/j.ejc.2024.104078](https://doi.org/10.1016/j.ejc.2024.104078); Journal reference: *European J. Combin.* 124 (2025) 104078
- **Copyright**: Copyright © 2023–2024 Lucas Aragão, Maurício Collares, Gabriel Dahia, João Pedro Marciano (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2306_01728/` and `Papers/arxiv_2306_01728/**/*.lean`) and companion `README.md` (`## Formalization Notes`) are a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs. Nothing in this formalization implies endorsement by or affiliation with the original authors or copyright holders.

## Source correspondence

| `.tex` label / lines | Source item | Lean module | Key declarations |
| --- | --- | --- | --- |
| Sec. 1–2 (lines 75–82, 141–153) | $\mathbf{G}_n$, random duplicube, independent twisted hypercube | `Defs.lean` | `Papers.arxiv_2306_01728.eventProb`, `SimpleGraph.twistJoin`, `SimpleGraph.IsTwistedHypercube`, `Papers.arxiv_2306_01728.twistedStepPMF`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq`, `Papers.arxiv_2306_01728.duplicubeSeq`, `Papers.arxiv_2306_01728.indepTwistedHypercubeSeq` |
| Sec. 2 (lines 155–170) | Matching maps $\eta_k(v)$ and $\alpha(u, v)$ | `Subcubes.lean` | `Papers.arxiv_2306_01728.flipPartner`, `Papers.arxiv_2306_01728.existsUnique_flipPartner`, `Papers.arxiv_2306_01728.maxDiffCoord` |
| Sec. 2 (lines 152–153, 179–184) | Subcubes and quasirandomness event $E_{k,t}$ | `Subcubes.lean` | `Papers.arxiv_2306_01728.subcubeVerts`, `Papers.arxiv_2306_01728.subcubeEmbed`, `Papers.arxiv_2306_01728.subcubeProj`, `Papers.arxiv_2306_01728.subcubeGraph`, `Papers.arxiv_2306_01728.subcubeIsoInduce`, `Papers.arxiv_2306_01728.quasirandomEvent` |
| Sec. 1–2 (lines 73, 111–115, 155–173) | $Q_n$ specialization, non-bipartite witness, $n$-regularity, greedy bound $d(u, v) \le \alpha(u, v) \le n$ | `Deterministic.lean` | `Papers.arxiv_2306_01728.hypercubeGraph_succ_eq_twistJoin`, `Papers.arxiv_2306_01728.isTwistedHypercube_hypercubeGraph`, `Papers.arxiv_2306_01728.twistedCubeThreeNonBipartite`, `Papers.arxiv_2306_01728.not_isBipartite_twistedCubeThreeNonBipartite`, `Papers.arxiv_2306_01728.not_iso_twistedCubeThreeNonBipartite_hypercubeGraph`, `Papers.arxiv_2306_01728.IsTwistedHypercube.flipPartner_involutive`, `Papers.arxiv_2306_01728.IsTwistedHypercube.adj_iff_exists_flipPartner`, `Papers.arxiv_2306_01728.IsTwistedHypercube.degree_eq`, `Papers.arxiv_2306_01728.IsTwistedHypercube.isRegularOfDegree`, `Papers.arxiv_2306_01728.IsTwistedHypercube.dist_le_maxDiffCoord`, `Papers.arxiv_2306_01728.IsTwistedHypercube.diam_le` |
| `\eqref{eq:size-of-subcube}` (lines 215–217) | Subcube count $\lvert\{v' : \alpha(v', v) \le k\}\rvert = 2^k$ | `Deterministic.lean` | `Papers.arxiv_2306_01728.card_filter_maxDiffCoord_le`, `Papers.arxiv_2306_01728.card_filter_maxDiffCoord_le_real` |
| `\label{lem:balls}` (lines 192–211) | Closed metric ball bound $\lvert B_{\mathbf{G}_n}(v, t)\rvert \ge \binom{n+1}{t}$ | `BallBounds.lean` | `Papers.arxiv_2306_01728.flipSeq`, `Papers.arxiv_2306_01728.IsTwistedHypercube.ncard_metricBall_ge_choose` |
| Sec. 1–2 (lines 63, 93, 245) | Volume-growth lower bound $(n - 1) / \log_2 n \le \mathrm{diam}(\mathbf{G}_n)$ | `BallBounds.lean`, `Diameter.lean` | `Papers.arxiv_2306_01728.IsTwistedHypercube.ncard_metricSphere_le_pow`, `Papers.arxiv_2306_01728.IsTwistedHypercube.ncard_metricBall_le_two_mul_pow`, `Papers.arxiv_2306_01728.IsTwistedHypercube.sub_one_div_logb_le_diam`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_sub_one_div_logb_le_diam`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.tendsto_eventProb_sub_one_div_logb_le_diam` |
| Sec. 1–2 (lines 131–137, 250–269) | Deterministic implication $E \implies$ upper bound on $\mathrm{diam}(\mathbf{G}_n)$ and joint witness | `BallBounds.lean` | `Papers.arxiv_2306_01728.IsTwistedHypercube.diam_le_of_forall_mem_quasirandomEvent`, `Papers.arxiv_2306_01728.exists_nontrivial_quasirandomEvent_witness` |
| Sec. 2 (lines 152–153, 220–235) | Subcube marginals and hypergeometric union bound | `Probability.lean` | `Papers.arxiv_2306_01728.eventProb_inter_support`, `Papers.arxiv_2306_01728.eventProb_mono_of_support`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.map_subcubeGraph`, `Papers.arxiv_2306_01728.toMeasure_uniformFintype_perm`, `Papers.arxiv_2306_01728.eventProb_uniformFintype_perm_disjoint_le`, `Papers.arxiv_2306_01728.eventProb_uniformFintype_perm_disjoint_symm_le`, `Papers.arxiv_2306_01728.pairGoodEvent`, `Papers.arxiv_2306_01728.compl_quasirandomEvent_subset_biUnion`, `Papers.arxiv_2306_01728.pairGoodEvent_subcubeGraph`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_compl_pairGoodEvent_top_le`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le_of_bounds` |
| `\label{lem:whp}` (lines 179–184, 213–237) | High-probability quasirandomness $\mathbb{P}(E_{k,t}^c) \le \exp(-k^{3/2})$ | `Quasirandomness.lean` | `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le_two_pow_mul_exp`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_le`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.eventProb_compl_quasirandomEvent_eventually` |
| `Remark` (lines 272–276) | Sharpened $O(n \log_2 \log_2 n / (\log_2 n)^2)$ deviation w.h.p. | `Diameter.lean` | `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.diameter_remark_uniform`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.diameter_remark` |
| `\label{thm:diam}` (lines 64–66, 99–103, 244–270) | Main theorem $\mathrm{diam}(\mathbf{G}_n) = (1 + o(1)) n / \log_2 n$ w.h.p. | `Diameter.lean` | `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.diameter_tendsto`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.diameter_tendsto_lt`, `Papers.arxiv_2306_01728.IsTwistedHypercubeSeq.diameter_tendsto_two_sided` |
| Sec. 1 (lines 80–82, 95) | Random duplicube & independent twisted hypercube corollaries | `Diameter.lean` | `Papers.arxiv_2306_01728.duplicubeSeq_diameter_tendsto`, `Papers.arxiv_2306_01728.indepTwistedHypercubeSeq_diameter_tendsto` |

## Formalization Notes

None.
