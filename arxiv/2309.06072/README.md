# The $\chi$-Binding Function of $d$-Directional Segment Graphs

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization (under standard Lean axioms) of:

> Lech Duraj, Ross J. Kang, Hoang La, Jonathan Narboni, Filip Pokrývka, Clément Rambaud, and Amadeus Reinald,
> *"The $\chi$-binding function of $d$-directional segment graphs"*,
> `arXiv:2309.06072v2` (<https://arxiv.org/abs/2309.06072>), published in *Discrete & Computational Geometry* (2025), <https://doi.org/10.1007/s00454-025-00737-2>.

## Source & Attribution

* **Title:** The $\chi$-binding function of $d$-directional segment graphs
* **Authors:** Lech Duraj, Ross J. Kang, Hoang La, Jonathan Narboni, Filip Pokrývka, Clément Rambaud, and Amadeus Reinald
* **Copyright:** Copyright © 2023–2025 Lech Duraj, Ross J. Kang, Hoang La, Jonathan Narboni, Filip Pokrývka, Clément Rambaud, and Amadeus Reinald (retained under CC BY 4.0; the compiled source states: *"For the purpose of open access, a CC BY public copyright license is applied to any Author Accepted Manuscript (AAM) arising from this submission."*)
* **Source:** <https://arxiv.org/abs/2309.06072> (`arXiv:2309.06072v2`); published in *Discrete & Computational Geometry* (2025), DOI: <https://doi.org/10.1007/s00454-025-00737-2>
* **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
* **Disclaimer of Warranties:** The source work is provided "as-is" without representations or warranties of any kind, as set forth in Section 5 of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>).
* **Modifications / Adaptation Notice:** The Lean 4 modules under `Papers/arxiv_2309_06072/`, the umbrella module `Papers/arxiv_2309_06072/`, and the accompanying `README.md` files are an AI-generated formalization adapted from `arXiv:2309.06072v2`, translating the paper's definitions, geometric constructions, lemmas, and theorems into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

Given a positive integer $d$, a finite graph $G$ belongs to the class $d$-DIR (`Papers.arxiv_2309_06072.IsDirectionalSegmentGraph d G`) if it is the intersection graph of a family of closed line segments in $\mathbb{R}^2$ having at most $d$ distinct slopes. All definitions, intermediate lemmas, geometric constructions, and main theorems of `arXiv:2309.06072v2` (including the cited interval-graph colouring lemma of Kostochka and Nešetřil, 2002) are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems and zero open-conjecture hypotheses:

1. **Exact $\chi$-binding function (Theorem 1):** For every $d \ge 1$, the optimal $\chi$-binding function of $d$-DIR is
   $$f_d(\omega) = \begin{cases} d\omega & \text{if } \omega \text{ is even,} \\ d(\omega - 1) + 1 & \text{if } \omega \text{ is odd,} \end{cases}$$
   formalized as `Papers.arxiv_2309_06072.chiBindingDir d ω`, with upper bound `Papers.arxiv_2309_06072.chromaticNumber_le_chiBindingDir_of_isDirectionalSegmentGraph`, tightness witnesses `Papers.arxiv_2309_06072.exists_dir_segment_graph_attaining_chiBindingDir`, optimality `Papers.arxiv_2309_06072.isOptimalChiBindingDir`, and supremum identities `Papers.arxiv_2309_06072.sSup_chromaticNumber_dir_eq_chiBindingDir` and `Papers.arxiv_2309_06072.sSup_chromaticNumber_dir_le_eq_chiBindingDir`.
2. **Configuration copying & Pillar Lemma (Section 2.4, Lemma 2):** Inductive construction of $\mathcal{C}^{(k)}$ (`Papers.arxiv_2309_06072.SegmentConfig.copyConfig`) by inserting positive-homothety copies of $\mathcal{C}$ into probe roots, maintaining $k$ disjoint vertical-crossing pillars per probe and establishing the $t$-fold colouring lower bound across all pillars (`Papers.arxiv_2309_06072.SegmentConfig.exists_probe_forall_pillar_card_colorsOn_ge`).
3. **Even-$\omega$ lower bound (Section 3, Theorem 3 & Corollary 4):** Double induction on $d$ and layer-iteration step $i$ constructing triangle-free $d$-DIR configurations $\mathcal{C}_{t,d}$ inside $[0,1]^2$ whose $t$-fold colourings use at least $2td$ colours on some probe (`Papers.arxiv_2309_06072.exists_triangleFree_config_tFold_lower_bound`), and uniform $t$-blowups achieving $\omega = 2t$ and $\chi \ge 2td$ (`Papers.arxiv_2309_06072.exists_even_cliqueNum_dir_segment_graph`).
4. **Odd-$\omega$ lower bound (Section 4, Theorem 5):** Partitioning $\mathcal{C}_{t+1,d}$ into $d$ bipartite single-slope interval subgraphs and taking variable $(t, t+1)$-blowups to achieve $\omega = 2t + 1$ and $\chi \ge 2td + 1$ (`Papers.arxiv_2309_06072.exists_odd_cliqueNum_dir_segment_graph`).
5. **Odd-$\omega$ upper bound & Kostochka–Nešetřil lemma (Section 5, Lemma 6 & Theorem 7):** Proof of interval-graph perfection, the Helly property for interval cliques, existence of $\omega$-colourings avoiding colour $0$ on $\omega$-uncovered vertices (`Papers.arxiv_2309_06072.exists_coloring_avoiding_zero_on_isUncovered`), and the shared-zero colouring bound $\chi(G) \le d(\omega(G) - 1) + 1$ for odd $\omega(G)$ (`Papers.arxiv_2309_06072.chromaticNumber_le_of_isDirectionalSegmentGraph_of_odd`).

Section 6 (*Concluding remarks*) discusses open questions regarding the Hall ratio $\rho$, the fractional chromatic number $\chi_f$, and $d$-directional rectangle graphs, and contains no formal theorem statements.

## Module Structure

| Module | Source Section | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_06072/Defs.lean` | Sections 1, 2.1–2.3 | `TFoldColoring`, `uniformBlowup`, `varBlowup`, `PlaneSegment`, slopes, supporting-line coordinates, `IsDirectionalSegmentGraph`, `chiBindingDir`, `Rect2D`, vertical/horizontal crossings (Cramer's rule), positive homotheties, `IsProbe`, `IsRoot`, `SegmentConfig`, `scaledCopy`. |
| `Papers/arxiv_2309_06072/IntervalGraph.lean` | Sections 1, 3, 5 (Lemma 6) | `ClosedInterval`, `intervalIntersectionGraph`, Helly property, perfection ($\chi = \omega$), `2`-colourability of triangle-free interval graphs, `IsUncovered`, and `exists_coloring_avoiding_zero_on_isUncovered`. |
| `Papers/arxiv_2309_06072/UpperBound.lean` | Sections 1, 4, 5 (Theorem 7) | Reduction of single-slope planar segment families to interval graphs (`parallelIntervalRepr`), general $d\omega$ bound, odd-$\omega$ bound $d(\omega - 1) + 1$, and combined `chiBindingDir` upper bound. |
| `Papers/arxiv_2309_06072/CopyConfig.lean` | Section 2.4 (Lemma 2) | `squareInStrip`, `PillaredConfig`, homothety transport `PillaredConfig.scaledCopy`, `SegmentConfig.copyConfig`, and `SegmentConfig.exists_probe_forall_pillar_card_colorsOn_ge`. |
| `Papers/arxiv_2309_06072/LayerGadget.lean` | Section 3 (Theorem 3) | `PillaredConfig.PillarsCover`, `minProbeAspectRatio`, `layerSlope`, `layerRect`, `LayerGadget`, and `mkLayerGadget` ($D_1^j, D_2^j, P_{D_1^j}, P_{D_2^j}$). |
| `Papers/arxiv_2309_06072/LayerStep.lean` | Section 3 (Theorem 3) | One-step layered configuration extension `layerStepConfig` ($\mathcal{H}_{i-1} \mapsto \mathcal{H}_i$), preserving triangle-freeness, slope bounds, probe nonemptiness, and roots. |
| `Papers/arxiv_2309_06072/EvenLowerBound.lean` | Section 3 (Theorem 3, Corollary 4) | Prefix/suffix pigeonhole lemma `exists_index_subset_left_and_right`, recurrence `layerStepConfig_coloring_step`, `exists_triangleFree_config_tFold_lower_bound`, and `exists_even_cliqueNum_dir_segment_graph`. |
| `Papers/arxiv_2309_06072/OddLowerBound.lean` | Sections 1, 4 (Theorems 1, 5) | `exists_odd_cliqueNum_dir_segment_graph`, `exists_dir_segment_graph_attaining_chiBindingDir`, `isOptimalChiBindingDir`, `sSup_chromaticNumber_dir_eq_chiBindingDir`, and `sSup_chromaticNumber_dir_le_eq_chiBindingDir`. |
| `Papers/arxiv_2309_06072/` | All sections | Umbrella re-exporting all modules of the formalization. |
