# On the Giant Component of Geometric Inhomogeneous Random Graphs (`arXiv:2306.09506`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Bläsius, Friedrich, Katzmann, Ruff, and Zeif,
*On the Giant Component of Geometric Inhomogeneous Random Graphs* (`arXiv:2306.09506`),
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On the Giant Component of Geometric Inhomogeneous Random Graphs*
- **Author(s)**: Thomas Bläsius, Tobias Friedrich, Maximilian Katzmann, Janosch Ruff, Ziena Zeif
- **Copyright**: Copyright © 2023 Thomas Bläsius, Tobias Friedrich, Maximilian Katzmann, Janosch Ruff, Ziena Zeif
- **Source**: https://arxiv.org/abs/2306.09506 (`arXiv:2306.09506v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper proves that a threshold Geometric Inhomogeneous Random Graph (GIRG)
$G \sim \mathcal{G}(n, \mathbb{B}^d, \tau, \lambda)$ with power-law exponent $\tau \in (2, 3)$,
scale parameter $\lambda > 0$, and dimension $d \ge 1$ contains a connected component of size
$\Theta(n)$ with probability $1 - \exp(-\Omega(n^{(3 - \tau) / 2}))$, both on the unit box
$\mathbb{B}^d = [0, 1]^d$ and on the torus $\mathbb{T}^d$. Combining this with the exact
scale-invariance of induced subgraphs inside cells of side length $\Delta = (f(n) / n)^{1/d}$
(proved for all temperatures $T \in [0, 1)$), the paper further obtains a partial giant component of
size $\Theta(f(n))$ inside any sufficiently large cell with probability
$1 - \exp(-\Omega(f(n)^{(3 - \tau) / 2}))$.

All declarations live inside `namespace Papers.arxiv_2306_09506` and are exported via
`Papers/arxiv_2306_09506/`.

## Module Structure

- `Papers/arxiv_2306_09506/Defs.lean`: Ground spaces (`unitBox`, `torusDist`), cells (`Cell`),
  vertex law `boxUniform d × paretoMeasure 1 (τ - 1)`, Poisson vertex-list process
  `poissonListLaw` (certified as a `TauCeti.Probability.IsPoissonRandomMeasure`), finite graph
  carrier `FiniteGraph`, threshold and temperate GIRG graph laws (`girgGraphLaw`,
  `thresholdGirgLaw`, `torusThresholdGirgLaw`), and induced subgraphs (`inducedSubgraphOnSet`).
- `Papers/arxiv_2306_09506/PoissonThinning.lean`: Master Poisson thinning theorem on vertex lists
  (`map_splitPointList_poissonListLaw`, `map_filterPointList_poissonListLaw`) built from
  `TauCeti`'s multinomial–Poisson thinning, Pareto weight tails (`lowest_weights_dominate`),
  box volume and affine cell-rescaling preservation, Poisson upper/lower tail bounds, and the
  Chernoff lower-tail bridge (`iIndepFun_bool_chernoff_lower`) via
  `CslibFrontier.Probability.Chernoff`.
- `Papers/arxiv_2306_09506/SubgraphCell.lean`: Exact distributional self-similarity of induced
  subgraphs in cells (`lemma_subgraph_in_cell_is_girg`, Lemma 6 / Appendix A) for both threshold
  ($T = 0$) and temperate ($T \in (0, 1)$) GIRGs.
- `Papers/arxiv_2306_09506/LayerPaths.lean`: Weight layers, tight layer paths, uniform
  layer-by-layer Poisson induction (`prob_hasTightLayerPath_ge`), and **Lemma 1**
  (`lemma_layer_path`).
- `Papers/arxiv_2306_09506/ConnectedCore.lean`: Sub-cell grid discretization and **Lemma 2**
  (`lemma_connected_core`).
- `Papers/arxiv_2306_09506/CellNiceness.lean`: Shrunk-cell layer-path deviation bounds,
  4-region Poisson thinning, conditional Markov inequality, and **Lemma 3**
  (`lemma_coinflip_for_each_cell` and half-open variant `lemma_coinflip_for_each_cell_halfOpen`).
- `Papers/arxiv_2306_09506/GiantComponent.lean`: Core-clique cell merging, independent cell
  Chernoff bound, **Theorem 4** (`theorem_giant_likely_to_exist`), **Corollary 5**
  (`corollary_giant_likely_to_exist_torus`), **Corollary 7** (`corollary_partial_giant` and torus
  analogue `corollary_partial_giant_torus`), and joint non-vacuity witness
  (`nonvacuity_girg_parameters`).

## Correspondence with Source Paper

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2306_09506.*`) |
| :--- | :--- |
| Section 2: Ground spaces $\mathbb{B}^d, \mathbb{T}^d$, GIRG model $\mathcal{G}(n, \mathbb{B}^d, \tau, \lambda, T)$ (`main.tex:257-363`) | `unitBox`, `torusDist`, `Cell`, `vertexLaw`, `poissonListLaw`, `isPoissonRandomMeasure_poissonListLaw`, `girgGraphLaw`, `thresholdGirgLaw`, `torusThresholdGirgLaw` |
| Section 2: "Lowest Weights Dominate" (`main.tex:351-362`) | `weightMeasure_real_Ici`, `weightMeasure_real_Ico`, `lowest_weights_dominate` |
| Lemma 1 (, `main.tex:422-428`) | `lemma_layer_path` (via `prob_hasTightLayerPath_ge`) |
| Lemma 2 (, `main.tex:550-559`) | `lemma_connected_core` |
| Lemma 3 (, `main.tex:665-676`) | `lemma_coinflip_for_each_cell`, `lemma_coinflip_for_each_cell_halfOpen` |
| Theorem 4 (, `main.tex:776-782`) | `theorem_giant_likely_to_exist` |
| Corollary 5 (`main.tex:823-826`) | `corollary_giant_likely_to_exist_torus` |
| Lemma 6 (folklore, `\subgraInCellIsGIRG`, `main.tex:832-837` & Appendix A `main.tex:1086-1150`) | `lemma_subgraph_in_cell_is_girg` |
| Corollary 7 (, `main.tex:847-854` & torus remark `main.tex:844-845`) | `corollary_partial_giant`, `corollary_partial_giant_torus` |
| Intended-domain joint non-vacuity witness | `nonvacuity_girg_parameters` |

## Upstream Dependencies

This formalization directly reuses upstream probability infrastructure from `Mathlib`, `TauCeti`,
and `CslibFrontier`:

- `Mathlib.Probability.Distributions.Pareto` (`ProbabilityTheory.paretoMeasure`)
- `Mathlib.Probability.Distributions.Poisson.Basic` (`ProbabilityTheory.poissonMeasure`)
- `TauCeti.Probability.PointProcess.Poisson.Basic` & `.Construction`
  (`TauCeti.Probability.IsPoissonRandomMeasure`, `TauCeti.Probability.finitePoissonLaw`)
- `TauCeti.Probability.Distributions.Multinomial.Poisson` & `.Sampling`
  (`TauCeti.Probability.bind_poissonMeasure_multinomialMeasure`,
  `TauCeti.Probability.map_card_filter_pi_categoricalMeasure`)
- `TauCeti.Probability.Distributions.Poisson.Tail`
  (`TauCeti.Probability.poissonMeasure_real_tail_zero`)
- `CslibFrontier.Probability.Chernoff` (`Cslib.Probability.PMF.pi_sum_le_one_sub_mul`)
