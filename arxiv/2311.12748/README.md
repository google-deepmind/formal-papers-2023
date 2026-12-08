# Formalization of *Characterization of the upper Assouad codimension* (`arXiv:2311.12748v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Characterization of the upper Assouad codimension*
- **Author(s)**: Josh Kline, Antti V. Vähäkangas
- **Copyright**: Copyright © 2023 Josh Kline, Antti V. Vähäkangas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12748v1 (`arXiv:2311.12748v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of every definition, lemma, and theorem in Josh Kline and Antti V. Vähäkangas, *Characterization of the upper Assouad codimension* (`arXiv:2311.12748v1`). Every result is proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.

## Module Map

- `Papers/arxiv_2311_12748/`: Top-level export module re-exporting all formalization submodules.
- `Papers/arxiv_2311_12748/Defs.lean`: Metric measure space standing doubling inequalities (`measure_ball_two_pow_mul_le`, `measure_ball_ge_rpow_of_le`), scale bound (`scaleBound`), lower and upper Assouad codimensions (`lowerAssouadCodim`, `upperAssouadCodim`), lower and upper Aikawa conditions (`SatisfiesLowerAikawa`, `SatisfiesUpperAikawa`), uniform porosity equivalence (`isUniformlyPorous_iff_forall_ball` for canonical `Metric.IsUniformlyPorous` from `PaperLib.Topology.MetricSpace.UniformPorosity`), fractional Gagliardo energy (`fracEnergy`), and closure invariance (`satisfiesUpperAikawa_closure`).
- `Papers/arxiv_2311_12748/LowerAikawa.lean`: Characterization of the lower Assouad codimension via the lower Aikawa condition (`lowerAssouadCodim_eq_sSup_satisfiesLowerAikawa`, Theorem 2.3) and concrete verification on $(\mathbb{R}, \mathrm{volume}, \{0\})$ (`lowerAssouadCodim_real_singleton`, `lowerAssouadCodim_eq_sSup_real_singleton`).
- `Papers/arxiv_2311_12748/SelfAikawaForward.lean`: Measure-density Aikawa Condition (B) on Lebesgue measurable sets (`SelfAikawaConditionB`, using `NullMeasurableSet K volume`) and the forward implication (A) $\implies$ (B) of Theorem 2.4 (`self_aikawa_forward`).
- `Papers/arxiv_2311_12748/SelfAikawa.lean`: Converse implication (B) $\implies$ (A) of Theorem 2.4 (`self_aikawa_converse`) for uniformly porous sets (`Metric.IsUniformlyPorous`) with locally integrable $\mathrm{dist}(\cdot, E)^{-\alpha}$, and joint non-vacuity verification on $(\mathbb{R}^1, \mathrm{volume}, \{0\})$ (`self_aikawa_singleton_euc1`).
- `Papers/arxiv_2311_12748/Truncation.lean`: Iterative ball-truncation of closed sets (`truncationSet`, Lemma 3.1), big-piece ball containment (`exists_big_piece_ball`, Lemma 3.2), local persistence of the upper Aikawa condition (`truncationSet_local_upperAikawa`, Lemma 3.3), fractional $(s,1,p,p)$-Poincaré inequality on balls (`fractional_poincare_ball`), and the holefilling inequality (`holefilling_inequality`, Lemma 3.4).
- `Papers/arxiv_2311_12748/MazyaTruncation.lean`: Dyadic Maz'ya truncation (`mazyaTrunc`) and the fractional Maz'ya truncation energy sum (`mazya_truncation_energy_sum`, Lemma 4.1).
- `Papers/arxiv_2311_12748/LocalHardyVitali.lean`: Bounded-overlap Vitali $5r$-covering on $B(z, 2r) \setminus F$ (`vitali_5r_cover_diff`).
- `Papers/arxiv_2311_12748/LocalHardyCases.lean`: Pointwise Case 1 (big-piece fractional Poincaré bound) and Case 2 (doubling-maximal bound) estimates for Theorem 4.2 (`local_fractional_hardy_ball_pt_case1`, `local_fractional_hardy_ball_pt_case2`).
- `Papers/arxiv_2311_12748/LocalHardyLevel.lean`: Per-ball pointwise maximal-function estimates and levelwise $2r$-integral bounds for Theorem 4.2 (`local_fractional_hardy_level_2r`).
- `Papers/arxiv_2311_12748/LocalHardyThickening.lean`: Local fractional Hardy inequality for Lipschitz functions vanishing on a $\tau$-thickening of $F$ (`local_fractional_hardy_thickening_vanish`).
- `Papers/arxiv_2311_12748/LocalHardy.lean`: Local fractional Hardy inequality on $B(z, 8r) \setminus F$ under the upper Aikawa condition with exponent $sq$ (`local_fractional_hardy`, Theorem 4.2).
- `Papers/arxiv_2311_12748/MainTheorem.lean`: Easy direction (`satisfiesUpperAikawa_of_upperAssouadCodim_lt`, Lemma 5.1), distance-cutoff fractional energy bound (`cutoff_fracEnergy_le`), converse bound (`upperAssouadCodim_le_of_satisfiesUpperAikawa`, Lemma 5.2), main characterization theorem (`upperAssouadCodim_eq_sInf_satisfiesUpperAikawa`, Theorem 5.3), and concrete Euclidean non-vacuity verifications on $(\mathbb{R}, \mathrm{volume}, \{0\})$ (`mainTheorem_real_singleton`, `local_fractional_hardy_real_singleton`).

## Source Correspondence

| Paper Item | Source Label | Lean Declaration (`Papers.arxiv_2311_12748`) |
| :--- | :--- | :--- |
| Definition 2.1 | `d.lowerassouad` | `lowerAssouadCodim` |
| Definition 2.2 | `d.loweraikawa` | `SatisfiesLowerAikawa` |
| Theorem 2.3 | `e.basic` | `lowerAssouadCodim_eq_sSup_satisfiesLowerAikawa` |
| Theorem 2.4 | `t.self_aikawa` | `self_aikawa_forward`, `self_aikawa_converse` |
| Definition 2.5 | `d.upperassouad` | `upperAssouadCodim` |
| Definition 2.6 | `d.upperaikawa` | `SatisfiesUpperAikawa` |
| Lemma 3.1 | `l.truncation` | `truncationSet`, `truncationSet_mem_and_subset` |
| Lemma 3.2 | `l.pallot` | `exists_big_piece_ball` |
| Lemma 3.3 | `l.bigpiece` | `truncationSet_local_upperAikawa` |
| Lemma 3.4 | `l.absorb` | `holefilling_inequality` |
| Lemma 4.1 | `l.mazya` | `mazya_truncation_energy_sum` |
| Theorem 4.2 | `p.maz'ya_local` | `local_fractional_hardy` |
| Lemma 5.1 | `e.easy` | `satisfiesUpperAikawa_of_upperAssouadCodim_lt` |
| Lemma 5.2 | `t.difficult_converse` | `cutoff_fracEnergy_le`, `upperAssouadCodim_le_of_satisfiesUpperAikawa` |
| Theorem 5.3 | `t.main` | `upperAssouadCodim_eq_sInf_satisfiesUpperAikawa` |

## Formalization Notes

- **Source Paper**: Josh Kline and Antti V. Vähäkangas, *Characterization of the upper Assouad codimension*, `arXiv:2311.12748v1` (`math.CA`, 2023-11-21), https://arxiv.org/abs/2311.12748v1
- **Source License**: Creative Commons Attribution 4.0 International (CC BY 4.0), https://creativecommons.org/licenses/by/4.0/
- **Closed Balls in Lemmas 3.1–3.2**: In Lemmas 3.1 and 3.2, the paper's notation $\overline{B(x, \rho)}$ is formalized as the metric closed ball `Metric.closedBall x ρ` rather than the topological closure `closure (Metric.ball x ρ)`, matching the metric-inequality usage in the truncation construction.
