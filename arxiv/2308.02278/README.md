# Blessing of High-Order Dimensionality: from Non-Convex to Convex Optimization for Sensor Network Localization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.02278v1`, verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Mingyu Lei, Jiayu Zhang,
and Yinyu Ye, *"Blessing of High-Order Dimensionality: from Non-Convex to Convex Optimization for
Sensor Network Localization"*, `arXiv:2308.02278v1` (2023-08-04, `main.tex`).

### 1. Theorem 3.4 (`main.tex` lines 634–653, `arXiv:2308.02278v1`)

* **Source location**: Section 3.2, Theorem 3.4 (`main.tex`, lines 634–653; numbered Theorem 3.4 in
  the compiled article since `lem` shares the `[section]` counter with `thm`), in
  `arXiv:2308.02278v1`.
* **Source statement and proof step**: The theorem states that if $\rho$ is a $2$-dimensional
  locally rigid framework with collinear anchors and $\tau$ is obtained by slightly perturbing the
  anchors of $\rho$, then the $(b, c)$ loss function of $\tau$ possesses at least two local
  minimizers. In lines 642–646, the proof defines $y_1$ as the true sensor configuration and $y_2$
  as the mirror image of $y_1$ across the line containing the anchors, then chooses two small
  disjoint balls centered at $y_1$ and $y_2$.
* **Note**: When every sensor of $\rho$ also lies on the line containing the anchors,
  orthogonal reflection across that line fixes every sensor, so $y_2 = y_1$ and there is only one
  global minimizer rather than two disjoint isolated minimizers. In that degenerate collinear
  configuration, arbitrarily small perturbations of the anchors into general (non-collinear)
  position can still yield a loss function with a unique local minimizer.
* **Lean counterexample satisfying all standing assumptions** (`Papers/arxiv_2308_02278/CollinearPerturbation.lean`):
  `Papers.arxiv_2308_02278.collinearSensorOnLineFramework` constructs a $2$-dimensional framework with
  $1$ sensor at $(0, 0)$ and $4$ pairwise distinct collinear anchors $(-1, 0), (1, 0), (-2, 0), (2, 0)$
  on the complete bipartite sensor-anchor graph, with strictly positive target distances $(1, 1, 2, 2)$:
  * `Papers.arxiv_2308_02278.isLocallyRigid_collinearSensorOnLine` (and
    `Papers.arxiv_2308_02278.isGloballyRigid_collinearSensorOnLine`) proves that the unperturbed framework
    is locally and globally rigid.
  * `Papers.arxiv_2308_02278.collinear_anchorPos_collinearSensorOnLine` and
    `Papers.arxiv_2308_02278.injective_anchorPos_collinearSensorOnLine` verify that its four anchors are
    collinear and pairwise distinct.
  * `Papers.arxiv_2308_02278.collinearPerturbedAnchors` defines the perturbed anchors
    $(-1, \delta), (1, -\delta), (-2, -\delta), (2, \delta)$, which converge to the original anchors
    as $\delta \to 0$ (`Papers.arxiv_2308_02278.tendsto_collinearPerturbedAnchors`) and are non-collinear
    for every $\delta \neq 0$ (`Papers.arxiv_2308_02278.not_collinear_collinearPerturbedAnchors`).
  * `Papers.arxiv_2308_02278.unique_isLocalMin_collinearSensorOnLine_two_one`,
    `Papers.arxiv_2308_02278.unique_isLocalMin_collinearSensorOnLine_two_two`,
    `Papers.arxiv_2308_02278.not_exists_two_isLocalMin_collinearSensorOnLine_two_one`, and
    `Papers.arxiv_2308_02278.not_exists_two_isLocalMin_collinearSensorOnLine_two_two` prove that for
    every $\delta \in \mathbb{R}$, both the $(2, 1)$ loss and the $(2, 2)$ loss of the perturbed
    framework admit $(0, 0)$ as their unique local minimizer.
* **Amended statement** (`Papers/arxiv_2308_02278/CollinearPerturbation.lean`):
  Adding the sharp non-degeneracy hypothesis `¬ Collinear ℝ (Set.range ρ.vertexPos)` (meaning that
  the combined set of anchors and sensors does not lie on a single line, i.e., at least one sensor
  lies off the affine span of the anchors) ensures $y_2 \neq y_1$. Under this condition (together
  with $b > 0$ and $c > 0$), `Papers.arxiv_2308_02278.exists_two_isLocalMin_of_collinear_anchors` and
  `Papers.arxiv_2308_02278.eventually_exists_two_isLocalMin_of_collinear_anchors` prove that every
  sufficiently small perturbation of the anchors of $\rho$ produces a framework whose $(b, c)$ loss
  function has at least two distinct local minimizers, instantiated on the concrete planar witness
  `Papers.arxiv_2308_02278.twoAnchorCollinearOffLineFramework` in
  `Papers.arxiv_2308_02278.exists_two_isLocalMin_twoAnchorCollinearOffLine`.

## Source & Attribution

* **Title**: *Blessing of High-Order Dimensionality: from Non-Convex to Convex Optimization for Sensor Network Localization*
* **Authors**: Mingyu Lei, Jiayu Zhang, and Yinyu Ye
* **Copyright**: Copyright © 2023 Mingyu Lei, Jiayu Zhang, and Yinyu Ye (retained under the source license)
* **Source**: https://arxiv.org/abs/2308.02278v1 (`arXiv:2308.02278v1`, posted 2023-08-04, `math.OC`)
* **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  canonical URL: https://creativecommons.org/licenses/by/4.0/ ;
  legal code: https://creativecommons.org/licenses/by/4.0/legalcode
* **Disclaimer of Warranties**: The original work is licensed without warranties of any kind,
  pursuant to Section 5 (Disclaimer of Warranties and Limitation of Liability) of CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/legalcode).
* **Modifications / Adaptation Notice**: The Lean 4 formalization modules (`Papers/arxiv_2308_02278/`
  and `Papers/arxiv_2308_02278/*.lean`) together with this `README.md` are an
  AI-generated formalization adapted from `arXiv:2308.02278v1`, translating the paper's mathematical
  definitions, optimization formulations, statements, and proofs into machine-checked Lean 4. No
  endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, lemmas, theorems, corollaries, convex optimization equivalences, and
landscape constructions across Sections 2–6 of `arXiv:2308.02278v1` are formalized in Lean with
standard axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external `megatheorem`
axioms and zero open-conjecture assumptions:

* **Full formal coverage of Sections 2–5 and the Max-Cut SDP relaxation in Section 6**:
  bipartite sensor-anchor graphs, Euclidean frameworks, SNL problems, parameterized $(b, c)$ and
  $(2, 1)$ loss functions, local/global/universal rigidity, planar landscape examples, high-probability
  non-convexity of unit-disk SNL loss functions (both low-dimensional and under direct first-order
  dimension augmentation), non-monotonicity of convexity under adding edges, persistence of multiple
  local minimizers under perturbations of collinear anchors, convex Semidefinite Relaxation (SDR)
  formulations and standard slack-variable SDP equivalence, solution-matrix rank and $(d + n)$-dim
  lifts, So–Ye universal-rigidity exact recovery and second-order finite convergence, Bezdek–Connelly
  Kneser–Poulsen smooth constant-distance paths in $2d$ dimensions, and the Max-Cut second-order SDP
  relaxation with Goemans–Williamson hyperplane rounding.
* **Informal commentary outside formal scope**: Narrative comparisons with deep neural network
  architectures, scaled dot-product attention, fine-tuning, feature extraction, and future research
  directions in Sections 1, 6, and 7 contain no formal mathematical theorems and are not modeled.
* **Source statement note (`## Formalization Notes`)**: In Section 3.2 (Theorem 3.4),
  the reflection argument showing that anchor perturbations of a planar locally rigid framework with
  collinear anchors retain at least two local minimizers requires at least one sensor to lie off the
  anchor line (`¬ Collinear ℝ (Set.range ρ.vertexPos)`). Both the standing-assumption-compliant
  counterexample when all sensors lie on the anchor line and the sharp amended theorem are proved
  in `Papers/arxiv_2308_02278/CollinearPerturbation.lean` and documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section (`arXiv:2308.02278v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| §2 Preliminaries (graphs, frameworks, SNL problems, loss functions, rigidity) | `Papers/arxiv_2308_02278/Basic.lean`, `Papers/arxiv_2308_02278/UnitDiskProbability.lean` | `IsSensorAnchorGraph`, `SnlFramework`, `SnlProblem`, `SnlProblem.IsSnlSolution`, `SnlProblem.augmentDim`, `unitDiskGraph`, `unitDiskUniformMeasure`, `unitDiskSensorMeasure`, `SnlProblem.snlLoss`, `SnlProblem.snlLossTwoOne`, `SnlFramework.IsLocallyRigid`, `SnlFramework.IsGloballyRigid`, `SnlFramework.IsUniversallyRigid` |
| §3.1 Landscape Examples of the SNL Loss Function | `Papers/arxiv_2308_02278/Basic.lean` | `setOf_oneTermAnchorLoss_eq_sphere`, `threeAnchorOneSensorFramework`, `isGloballyRigid_threeAnchorOneSensor`, `not_convexOn_loss_threeAnchorOneSensor`, `isLocalMin_loss_threeAnchorOneSensor_alt` |
| §3.2 Common Non-Convexity (midpoint criterion, unit-disk probability bound, complete-graph corollary) | `Papers/arxiv_2308_02278/Basic.lean`, `Papers/arxiv_2308_02278/UnitDiskProbability.lean` | `not_convexOn_loss_of_two_mul_sum_sensorDist_gt`, `exists_annulus_prob_lower_bound`, `one_sub_pow_mul_pow_le`, `sum_choose_mul_one_sub_pow_mul_pow_lt`, `tendsto_unitDisk_error_bound_zero`, `exists_prob_not_convexOn_unitDiskProblem_gt`, `unitDiskGraph_complete_of_diam_le`, `complete_and_not_convexOn_openUnitSquare2D` |
| §3.2 Edge-Addition Non-Convexity Example & Collinear-Anchor Perturbations | `Papers/arxiv_2308_02278/Basic.lean`, `Papers/arxiv_2308_02278/CollinearPerturbation.lean` | `convexOn_loss_fourAnchorTwoSensor_small`, `not_convexOn_loss_fourAnchorTwoSensor_large`, `fourAnchorTwoSensor_edge_addition_example`, `reflectAcrossAffine`, `exists_two_isLocalMin_of_collinear_anchors`, `collinearSensorOnLineFramework`, `not_exists_two_isLocalMin_collinearSensorOnLine_two_one` |
| §3.3 Non-Convexity of Direct Dimension Augmentation | `Papers/arxiv_2308_02278/Basic.lean`, `Papers/arxiv_2308_02278/UnitDiskProbability.lean` | `SnlProblem.augmentedLoss`, `SnlProblem.not_convexOn_augmentDim_of_not_convexOn`, `exists_prob_not_convexOn_augmentDim_unitDiskProblem_gt`, `exists_prob_not_convexOn_augmentedLoss_unitDiskProblem_gt` |
| §4.1 Formulation and Convexity of the SDR Method | `Papers/arxiv_2308_02278/SemidefiniteRelaxation.lean` | `sensorMatrixEquiv`, `sdrXYObj_gram_eq_snlLossTwoOne`, `sdrBlockMatrix`, `posSemidef_sdrBlockMatrix_iff`, `sdrFeasibleSet`, `SnlProblem.sdrZObj`, `convex_sdrFeasibleSet`, `convexOn_sdrZObj`, `SnlProblem.IsSdpSlackFeasible`, `SnlProblem.sdpSlackObj`, `SnlProblem.sdrZQuadObj`, `convexOn_sdrZQuadObj` |
| §4.2 Properties of the Solution Matrix & Universal-Rigidity Exact Recovery | `Papers/arxiv_2308_02278/SemidefiniteRelaxation.lean` | `rank_sdrBlockMatrix`, `rank_sdrBlockMatrix_eq_iff`, `isSnlSolution_of_sdrFeasible_of_rank_eq`, `exists_highDim_lift_of_mem_sdrFeasibleSet`, `SnlFramework.isUniversallyRigid_iff_unique_sdr_min`, `SnlFramework.eq_sensorPos_of_isUniversallyRigid_of_isMinOn_sdrZObj`, `isUniversallyRigid_threeAnchorOneSensor` |
| §5 Explanation for the Success of SDR+GD (Smooth High-Dimensional Paths) | `Papers/arxiv_2308_02278/HighDimPath.lean` | `snlSolutionPath`, `contDiff_snlSolutionPath`, `injOn_snlSolutionPath`, `snlSolutionPath_joins_in_snlSolutionSet`, `exists_smooth_path_joining_highDim_and_true_solution` |
| §6.1–6.2 Max-Cut Second-Order SDP Relaxation & Hyperplane Rounding | `Papers/arxiv_2308_02278/HighDimPath.lean` | `IsMaxCutSign`, `maxCutObj`, `IsMaxCutSdpFeasible`, `maxCutSdpObj`, `convex_maxCutSdpFeasibleSet`, `maxCutObj_le_sSup_maxCutSdpObj`, `gwHyperplaneRound`, `exists_factorization_and_gwHyperplaneRound_feasible` |
| Paper Umbrella | `Papers/arxiv_2308_02278/` | Re-exports all five modules above |
