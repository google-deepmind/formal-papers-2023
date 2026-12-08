# Percolation with Invariant Poisson Processes of Lines in the $3$-Regular Tree

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Guillaume Blanc, *Percolation with invariant Poisson processes of lines in the $3$-regular tree* (`arXiv:2310.09286v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Percolation with invariant Poisson processes of lines in the $3$-regular tree*
- **Author(s)**: Guillaume Blanc
- **Copyright**: Copyright © 2023 Guillaume Blanc (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09286 (`arXiv:2310.09286v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

All formalizable definitions, claims, lemmas, propositions, and theorems from `3_1.tex` (`arXiv:2310.09286v1`) are formalized in `Papers/arxiv-2310.09286/` without `sorry` under standard Lean axioms. Section 3.3 lists five open questions/conjectures posed for future research; the quantitative calculation in the first bullet showing $\mathbb{E}[\#\{x \in \mathbb{T} : T(\varnothing, x) \le t\}] = \infty$ at the critical parameter $\beta = 2$ for every $t > 0$ is formalized (`lintegral_drivingBall_eq_top_at_two`), while the speculative open problems themselves are left as open questions as in the source preprint.

- **Space of lines and invariant measure (Section 1, Claim 1, Proposition 1)**: Constructs $\mathbb{L}$ (`Line3`) as the endpoint-swap quotient of $(\partial\mathbb{T} \times \partial\mathbb{T}) \setminus \Delta$, proves the $\pi$-system generation property (`isPiSystem_lineCylinderSystem`, `borel_eq_generateFrom_lineCylinderSystem`), constructs $\mu_0$ from two independent uniform boundary rays with $\mu_0\langle x, y \rangle = \frac{8}{9} \cdot 2^{-d(x, y)}$, proves automorphism invariance and uniqueness up to scale (`proposition_1_invariant_line_measure`), and normalizes `lineMeasure` so that $\mu\langle x, y \rangle = 2^{-d(x, y)}$.
- **Vacant set visibility percolation (Section 2, Theorem 1)**: For a Poisson process of lines with intensity $\alpha\mu$, proves that almost surely the vacant set contains a bi-infinite line when $0 < \alpha < 4\ln 2$ and contains no infinite geodesic half-line when $\alpha \ge 4\ln 2$ (`theorem_1_visibility`).
- **Poisson process of roads and explosion phase transition (Section 3, Theorem 2, Proposition 2, Lemma 1, Lemma 2, Proposition 3)**: Constructs the Poisson road process with intensity $\nu = (\beta - 1)\mu \otimes v^{-\beta}\,\mathrm{d}v$, establishes speed scaling, invariance/mixing, the driving-distance metric $T$, Slivnyak–Mecke fastest-road conditioning (`lintegral_fastestRoadAt`, `lintegral_fastestRoadAt_sub_dirac`), the greedy process phase transition (`prop_2_greedy_phase_transition` via a self-contained Jeulin lemma proof), the inductive ball-size recurrence giving $\mathbb{E}[\#\{x \in \mathbb{T} : T(\varnothing, x) \le t\}] \le 2$ for small $t > 0$ when $\beta > 2$ (`prop_3_no_explosion`), and the complete phase transition at $\beta = 2$ (`theorem_2_explosion`), together with $\mathbb{E}[\#\{x \in \mathbb{T} : T(\varnothing, x) \le t\}] = \infty$ at $\beta = 2$.
- **Bounded driving distance probability (Section 3.2.2, Proposition 4)**: Proves the lower bound `obvious_lower_bound_exact` / `obvious_lower_bound_asymptotic` (Equation (5)), Proposition 4 (`prop_4_bounded_driving_distance`), and the asymptotic $O(2^{-n}(t/n)^{\beta-1})$ bound for $\beta > 3$ (`remark_bounded_driving_distance_bigO`).

## Section-to-Module Mapping

| Source location (`3_1.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1: tree & boundary | `Papers/arxiv_2310_09286/TreeAndBoundary.lean` | `Tree3`, `root3`, `tree3`, `Boundary3`, `boundaryDist`, `boundaryProb`, `boundaryProb_sector_ne_root` |
| Section 1 (Claim 1): space of lines | `Papers/arxiv_2310_09286/SpaceOfLines.lean` | `Line3`, `lineOfRays`, `lineVerts`, `linePassesBoth`, `isPiSystem_lineCylinderSystem`, `borel_eq_generateFrom_lineCylinderSystem` |
| Section 1: tree automorphisms | `Papers/arxiv_2310_09286/TreeAutomorphism.lean` | `exists_aut_pair_of_dist_eq`, `exists_aut_line_vertex`, `exists_aut_flip_line`, `exists_aut_shift_towards_root` |
| Section 1 (Proposition 1, Eq. (2)) | `Papers/arxiv_2310_09286/LineMeasure.lean` | `unnormLineMeasure`, `proposition_1_invariant_line_measure`, `lineMeasure`, `lineMeasure_linePassesBoth`, `lineMeasure_linePasses` |
| Section 2: Poisson lines | `Papers/arxiv_2310_09286/LineProcess.lean` | `lineProcessIntensity`, `linePoissonLaw`, `vacantSet`, `isVacantGeodesic`, `linePoissonLaw_real_mul_le_inter_of_monotone_ball` |
| Section 2 & Section 3: invariance & mixing | `Papers/arxiv_2310_09286/LineErgodicity.lean` | `tendsto_measure_inter_autLine_linePoissonLaw`, `isInvariantEvent_measure_zero_or_one` |
| Introduction (Theorem 1), Section 2 | `Papers/arxiv_2310_09286/LinePercolation.lean` | `alphaCrit`, `vacantSphere`, `vacantSphereCount`, `offspringLaw`, `ae_not_vacantContainsHalfLine_of_alphaCrit_le`, `ae_vacantContainsLine_of_lt_alphaCrit`, `theorem_1_visibility` |
| Section 3: road process & $T$ | `Papers/arxiv_2310_09286/RoadProcess.lean` | `SpeedPos`, `Road3`, `speedMeasure`, `roadIntensity`, `roadPoissonLaw`, `fastestSpeedBetween`, `fastestSpeedAt`, `edrivingDist`, `drivingDist` |
| Section 3.2.1 (Lemma 1 & Lemma 2) | `Papers/arxiv_2310_09286/RoadPalmCalculus.lean` | `ae_no_speed_ties`, `fastestRoadAt`, `no_explosion_of_ae_finite_drivingBall`, `lintegral_fastestRoadAt`, `lintegral_fastestRoadAt_sub_dirac` |
| Section 3.1 (Proposition 2), Theorem 2 ($\beta < 2$) | `Papers/arxiv_2310_09286/GreedyExplosion.lean` | `greedyWalk`, `greedyRay`, `prop_2_greedy_phase_transition`, `ae_exists_explosive_ray_of_lt_two` |
| Section 3.2.1: recurrence prep | `Papers/arxiv_2310_09286/BallRecurrence.lean` | `drivingBall`, `drivingBallIn`, `φStar`, `φVal`, `φStar_eq_any_vertex`, `φVal_eq_any_line_vertex`, `φStar_eq_lintegral_φVal`, `φVal_eq_prob_of_lt_inv`, `pointwise_lineTail_bound` |
| Section 3.2.1 (Proposition 3), Theorem 2, Section 3.3 ($\beta = 2$) | `Papers/arxiv_2310_09286/NonExplosion.lean` | `φVal_succ_le_recurrence`, `prop_3_no_explosion`, `ae_finite_drivingBall_of_two_lt`, `ae_not_exists_explosive_ray_of_two_lt`, `theorem_2_explosion`, `lintegral_drivingBall_eq_top_at_two` |
| Section 3.2.2 (Proposition 4) | `Papers/arxiv_2310_09286/BoundedDistance.lean` | `canonicalVertex3`, `obvious_lower_bound_exact`, `obvious_lower_bound_asymptotic`, `prop_4_bounded_driving_distance`, `remark_bounded_driving_distance_bigO` |
| Umbrella module | `Papers/arxiv_2310_09286/` | Re-exports all concrete leaf modules |

## Formalization Notes

- **Zero-measure edge case in Proposition 1 (`Papers/arxiv_2310_09286/LineMeasure.lean`)**: In `3_1.tex` (Section 1, Proposition 1), the uniqueness assertion states that for any locally finite invariant Borel measure $\mu$ on $\mathbb{L}$, there exists a constant $c > 0$ such that $\mu\langle x, y \rangle = c \cdot 2^{-d(x, y)}$ for all $x \neq y \in \mathbb{T}$. Since the zero measure $\mu = 0$ is also locally finite and automorphism-invariant (for which $c = 0$), the Lean formalization (`exists_const_eq_of_isLocallyFinite_isInvariant` and `proposition_1_invariant_line_measure`) repairs this edge case to `0 ≤ c ∧ (μ ≠ 0 → 0 < c)`.
