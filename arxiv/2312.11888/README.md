# Angle-Displacement Rigidity Theory with Application to Distributed Network Localization (`arXiv:2312.11888v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, lemmas, theorems, counterexamples, and amended statements from Xu Fang, Xiaolei Li, and Lihua Xie, *Angle-Displacement Rigidity Theory with Application to Distributed Network Localization* (`arXiv:2312.11888v1`).

## Formalization Notes

The notes below record mathematical statement and formula discrepancies identified in the compiled LaTeX source `bare_jrnl.tex` (`arXiv:2312.11888v1`) during formalization, together with compiling Lean 4 counterexamples on genuine configurations and proved adjusted formulations.

### 1. Global Fiber Characterization in Theorem 2 (Section III.B, lines 546–561)

- **Source statement**: Theorem 2 (`Property of Infinitesimally Angle-displacement Rigid`) states that if a complete network $(\kappa, p)$ is infinitesimally angle-displacement rigid in $\mathbb{R}^3$, then the entire preimage $f_\kappa^{-1}(f_\kappa(p))$ equals the direct similarity orbit $\{s(I_n \otimes Q)p + \mathbf{1}_n \otimes t \mid s \in \mathbb{R} \setminus \{0\}, Q \in \mathrm{SO}(3), t \in \mathbb{R}^3\}$ and is a 7-dimensional manifold with $\mathrm{Rank}(\partial f_\kappa(q)/\partial q) = 3n - 7$ at every $q \in f_\kappa^{-1}(f_\kappa(p))$.
- **Note**: Because the angle and displacement constraints in Eqs. (9)–(10) are homogeneous polynomials of degrees $2$ and $1$ in $q$, the collapsed configuration $q = \mathbf{0}$ always satisfies $f_\kappa(\mathbf{0}) = \mathbf{0} = f_\kappa(p)$, even though $\mathbf{0}$ is not directly similar to $p$ ($s \ne 0$) and $\mathrm{Rank}(R^\kappa(\mathbf{0})) \le 3 < 3n - 7$ whenever $n \ge 4$.
- **Lean counterexample & adjusted formulation (`Papers/arxiv-2312.11888/RigidityManifold.lean`)**:
  - Counterexample: `theorem2_counterexample_k5` exhibits an infinitesimally angle-displacement rigid complete $K_5$ configuration `k5BasePoints` with `0 ∈ {q | angleDispFun ⊤ k5AngleWeights k5DispWeights q = angleDispFun ⊤ k5AngleWeights k5DispWeights k5BasePoints}`, `¬ AreDirectlySimilar k5BasePoints 0`, and `Module.finrank ℝ (LinearMap.range (rigidityMap ⊤ k5AngleWeights k5DispWeights 0)) < 8`.
  - Adjusted formulation: `local_preimage_smooth_chart_of_isInfinitesimallyAngleDispRigid` and `local_preimage_eq_orbit_of_isInfinitesimallyAngleDispRigid` prove via the real orthogonal Cayley transform and the Inverse Function Theorem that in a sufficiently small open neighborhood of $p$, $f_\kappa^{-1}(f_\kappa(p))$ coincides with the 7-dimensional direct similarity orbit and admits a $C^\infty$ 7-parameter diffeomorphic chart.

### 2. Omitted Neighbor Slots in Eq. (32) (Section V.A, lines 975–977)

- **Source statement**: Display Eq. (32) expresses the component-wise protocol $\dot{\hat{p}}_i$ ($i \in \mathcal{V}_f$) of Eq. (31) ($\dot{\hat{p}}_f = -D_{ff}\hat{p}_f - D_{fa}p_a$) as a sum over two tuple patterns:
  $$\dot{\hat{p}}_i = \sum_{(i,j,k,h,l) \in \mathcal{X}_{\mathcal{G}}} M(i,j,k,h,l) + \sum_{(j,i,k,h,l) \in \mathcal{X}_{\mathcal{G}}} \bar{M}(j,i,k,h,l).$$
- **Note**: Because $\mathcal{X}_{\mathcal{G}} = \{(i,j,k,h,l) \in \mathcal{V}^5 \mid (i,j),(i,k),(i,h),(i,l) \in \mathcal{E},\; j < k < h < l\}$ orders the four neighbors strictly, a free vertex $i$ also contributes whenever it occupies the 3rd, 4th, or 5th tuple position: $(j,k,i,h,l)$, $(j,k,h,i,l)$, or $(j,k,h,l,i) \in \mathcal{X}_{\mathcal{G}}$. Omitting those three sums drops every constraint where $i$ is not the smallest-indexed neighbor of $j$.
- **Lean counterexample & adjusted formulation (`Papers/arxiv-2312.11888/DistributedProtocol.lean`)**:
  - Counterexample: `eq28_counterexample` constructs a 5-node star graph (`star5Graph`) centered at anchor `0` with free leaves `1, 2, 3, 4` and exact displacement constraint $e_{01} + e_{02} + e_{03} - e_{04} = \mathbf{0}$, showing that the 2-slot formula `eq28Protocol` vanishes at free node `4` while `-(D_{ff} \hat{p}_f + D_{fa} p_a)` does not.
  - Adjusted formulation: `neg_infoFF_mulVec_sub_infoFA_eq_protocolVertexSum` proves that `-D_{ff}\hat{p}_f - D_{fa}p_a` equals `protocolVertexSum`, the complete 5-slot sum over all five positions of $i$ in $\mathcal{X}_{\mathcal{G}}$.

### 3. Anchor Coplanarity Hypothesis in Theorem 8 (Section V.A, lines 997–1000)

- **Source statement**: Theorem 8 (`Convergence of the Distributed Protocol`) states that under Assumption 2, if a network $(\mathcal{G}, p)$ with at least three non-collinear anchor nodes ($n_a \ge 3$) is infinitesimally angle-displacement rigid in $\mathbb{R}^3$, then the distributed protocol Eq. (31) converges globally and exponentially fast to $p_f$. Its proof invokes Theorem 6 to conclude localizability and positive definiteness of $D_{ff}$.
- **Note**: Theorem 6 requires at least *four non-coplanar* anchor nodes ($n_a \ge 4$), whereas Lemma 5 shows that a non-coplanar 3-D network with only coplanar anchors ($n_a = 3$ or $n_a = 4$ coplanar) is never localizable because reflection across the anchor plane preserves all anchor positions and all displacement constraints.
- **Lean counterexample & adjusted formulations (`Papers/arxiv-2312.11888/DistributedProtocol.lean`)**:
  - Counterexample: `theorem8_counterexample_k5` exhibits the complete 5-node network `k5BasePoints` with 3 non-collinear anchors `{0, 1, 2}` satisfying Assumption 2 and `IsInfinitesimallyAngleDispRigid`, yet failing localizability and having a non-convergent stationary protocol trajectory.
  - Adjusted formulations: `theorem8_noncoplanar_repair` proves global exponential convergence under the hypotheses of Theorem 6 ($\ge 4$ non-coplanar anchors and `IsInfinitesimallyAnchorAngleDispRigid`), and `theorem8_anchor_rigidity_repair` proves global exponential convergence with $n_a \ge 3$ non-collinear anchors under `IsInfinitesimallyAnchorAngleDispRigid` (note that under single-row Eq. (9) this hypothesis is vacuously false for $n_a \le 4$ in 3-D and non-vacuous for $n_a \ge 5$ non-coplanar anchors, as witnessed on a 6-node 5-anchor network in `k6Noncoplanar_theorem8_witness`).

### 4. Sign and Norm-Bound Direction in Eq. (39) (Section V.B, lines 1076–1087)

- **Source statement**: In the noisy estimation error derivation under $\|\Delta D_{ff}\| < \lambda_{\min}(D_{ff})$ (Eq. (38)), the identity step of Eq. (39) writes a plus sign before $D_{ff}^{-1} \Delta D_{ff} (I + D_{ff}^{-1}\Delta D_{ff})^{-1} p_f$, and the final inequality of Eq. (39) bounds $\|\hat{p}_f^* - p_f\|$ above by
  $$\frac{\|\Delta D_{fa}\|\|p_a\| + \|\Delta D_{ff}\|\|p_f\|}{\|I + D_{ff}^{-1}\Delta D_{ff}\|\|D_{ff}\|}.$$
- **Note**: Substituting $D_{ff}^{-1}D_{fa}p_a = -p_f$ into the Henderson–Searle expansion yields $-D_{ff}^{-1}\Delta D_{ff}(I + D_{ff}^{-1}\Delta D_{ff})^{-1}p_f$ in the identity step of Eq. (39). More importantly, in the final inequality of Eq. (39), bounding $\|(I + D_{ff}^{-1}\Delta D_{ff})^{-1}\| \cdot \|D_{ff}^{-1}\|$ by $1 / (\|I + D_{ff}^{-1}\Delta D_{ff}\| \cdot \|D_{ff}\|)$ reverses the spectral-norm inequality $1 / \|M\| \le \|M^{-1}\|$.
- **Lean counterexample & adjusted formulation (`Papers/arxiv-2312.11888/NoisyLocalization.lean`)**:
  - Counterexample: `eq48_counterexample` constructs a genuine 6-node localizable 3-D network (`eq48Graph`, `eq48Points`) and perturbation $(\Delta D_{ff}, \Delta D_{fa})$ with $\|\Delta D_{ff}\| = 0 < \lambda_{\min}(D_{ff})$ for which $\|\hat{p}_f^* - p_f\|$ strictly exceeds the final expression of Eq. (39).
  - Adjusted formulations: `noisy_estimate_error_eq` establishes the exact vector identity with the corrected minus sign, and `noisy_estimate_error_bound_repair` proves the valid upper bound
    $$\|\hat{p}_f^* - p_f\| \le \frac{\|\Delta D_{fa}\|\|p_a\| + \|\Delta D_{ff}\|\|p_f\|}{\lambda_{\min}(D_{ff}) - \|\Delta D_{ff}\|}.$$

### 5. Single-Row Anchor-Triangle Convention in Theorems 6 and 7 (Sections III.C, IV.A–B)

- **Source convention**: Eq. (9) (`angleTriples` / `angleTripleFinset`) emits a single scalar angle-pair equation per ordered triangle $(i, j, k)$ with $i < j < k$, and Section III.C restricts the angle rows of $R(p)$ to anchor-only triangles (`anchorAngleTripleFinset`).
- **Effect at minimal anchor counts**:
  - **Theorem 6 (3-D, $n_a = 4$)**: Four anchors afford at most $\binom{4}{3} = 4$ anchor-triangle rows, while the 12-dimensional space of global 3-D affine motions annihilates all displacement rows. Thus $\dim \ker R(p) \ge 12 - 4 = 8 > 7$, rendering `IsInfinitesimallyAnchorAngleDispRigid` vacuously false whenever $n_a = 4$ (proved in `sim8_not_isInfinitesimallyAnchorAngleDispRigid` in `GenericSimulation.lean`). At $n_a \ge 5$, the predicate is non-vacuous and explicitly witnessed by `k6Noncoplanar_theorem8_witness` (`DistributedProtocol.lean`) and `sim8Anchor5_isInfinitesimallyAnchorAngleDispRigid` (`GenericSimulation.lean`).
  - **Theorem 7 (coplanar / 2-D, $n_a = 3$)**: Three anchors afford at most $\binom{3}{3} = 1$ anchor-triangle row, while the affine motions preserving the plane and all coplanar displacement constraints form a 9-dimensional space (6 in-plane affine + 3 out-of-plane linear). Thus $\dim \ker R(p) \ge 9 - 1 = 8 > 7$, rendering `IsInfinitesimallyCoplanarAnchorAngleDispRigid` vacuously false whenever $n_a = 3$. In `CoplanarLocalizability.lean`, the 6-node 3-anchor construction `figMotiaa_isCoplanarLocalizable` directly establishes coplanar localizability and `PosDef coplanarInfoFF` from the displacement equations (bypassing `IsInfinitesimallyCoplanarAnchorAngleDispRigid`), while `isCoplanarLocalizable_of_three_noncollinear_anchors` becomes satisfiable for $n_a \ge 4$ non-collinear coplanar anchors (where $\binom{4}{3} = 4 \ge 2$ anchor-triangle rows suffice to reduce the 6-dimensional in-plane affine motions to the 4-dimensional in-plane similarity motions, giving $\dim \ker = 4 + 3 = 7$), or at $n_a = 3$ if all three triangle angle constraints of Eqs. (2)–(4) are included.

## Source & Attribution

- **Title**: *Angle-Displacement Rigidity Theory with Application to Distributed Network Localization*
- **Author(s)**: Xu Fang, Xiaolei Li, Lihua Xie
- **Copyright**: Copyright © 2023 Xu Fang, Xiaolei Li, Lihua Xie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11888 (`arXiv:2312.11888v1`); DOI: https://doi.org/10.1109/TAC.2020.3012630; arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled TeX scope**: Covers all mathematical definitions, assumptions, lemmas, theorems, problem formulations, and analytical examples in `bare_jrnl.tex` (`arXiv:2312.11888v1`, lines 1–1415), including Appendices A, B, and C. Empirical Monte Carlo trajectory plots in Section VI (Figs. 7–8) are excluded; the analytical 8-node non-generic cube configuration (Fig. 6, lines 1171–1176) is formalized in `GenericSimulation.lean`.
- **Statement discrepancies & repairs**: Four statements/formulas in `bare_jrnl.tex` (`arXiv:2312.11888v1`) fail as written under the paper's standing assumptions (Theorem 2's global fiber claim, Eq. (32)'s 2-slot vertex sum, Theorem 8's 3-anchor sufficiency claim, and Eq. (39)'s sign and reversed norm bound). Each is accompanied by a compiling counterexample on genuine configurations and a proved adjusted formulation; see `## Formalization Notes`.

## Module Map

| Module | Source Section (`bare_jrnl.tex`) | Main Formalized Content |
|:--- |:--- |:--- |
| [`Papers/arxiv_2312_11888/`](Papers/arxiv_2312_11888/) | Umbrella | Re-exports all 14 modules in `namespace Papers.arxiv_2312_11888` |
| [`Measurements.lean`](Papers/arxiv_2312_11888/Measurements.lean) | Section II.B–C | Local $\mathrm{SO}(3)$ frames, angle constraints, Lemma 1, Theorem 1 |
| [`Displacement.lean`](Papers/arxiv_2312_11888/Displacement.lean) | Section II.D & Appendix B | 5-node 3-D and 4-node coplanar displacement constraints (Assumption 1, Definition 7), existence & local-frame equivalence |
| [`DirectSimilarity.lean`](Papers/arxiv_2312_11888/DirectSimilarity.lean) | Section II.E | Direct similarity in $\mathbb{R}^3$, invariance of angle/displacement constraints, quadrilateral similarity |
| [`RigidityFunctions.lean`](Papers/arxiv_2312_11888/RigidityFunctions.lean) | Section III.A | Angle, displacement, and combined angle-displacement maps (Eqs. (9)–(11)), Fréchet derivatives, $C^\infty$ smoothness |
| [`RigidityMatrix.lean`](Papers/arxiv_2312_11888/RigidityMatrix.lean) | Section III.A–C | Rigidity operator/matrix $R(p)$ (Eq. (12)), direct similarity invariance, trivial motion subspace $S = S_t + S_r + S_s$, Lemma 2 |
| [`RigidityProperties.lean`](Papers/arxiv_2312_11888/RigidityProperties.lean) | Section III.A–C | Equivalence, congruency (Definition 4), local/global/infinitesimal rigidity (Definition 6), Lemma 3, Theorem 3 |
| [`RigidityManifold.lean`](Papers/arxiv_2312_11888/RigidityManifold.lean) | Section III.B | $K_5$ counterexample to global Theorem 2 and sharp local 7-D smooth chart/orbit theorem via Cayley transform |
| [`Localizability.lean`](Papers/arxiv_2312_11888/Localizability.lean) | Section IV.A | Anchor/free partition, information matrix $D = R(p)^T R(p)$, Problem 1, Lemma 4, Theorem 4, Theorem 5 |
| [`NonCoplanarLocalizability.lean`](Papers/arxiv_2312_11888/NonCoplanarLocalizability.lean) | Section IV.A & Appendix A | Plane reflection invariance (5 cases), Lemma 5, Theorem 6, Remark 7 5-node witness |
| [`CoplanarRigidity.lean`](Papers/arxiv_2312_11888/CoplanarRigidity.lean) | Section IV.B | Coplanar/2-D localizability definitions (Assumption 3), coplanar rigidity operators/matrices, algebraic & rigidity criteria |
| [`CoplanarLocalizability.lean`](Papers/arxiv_2312_11888/CoplanarLocalizability.lean) | Section IV.B & Appendix C | In-plane line reflection invariance (4 cases), Lemma 6, Theorem 7, 6-node 2-D construction (`localizable.pdf`) |
| [`DistributedProtocol.lean`](Papers/arxiv_2312_11888/DistributedProtocol.lean) | Section V.A | Distributed protocol ODE (Eq. (31)), matrix-exponential trajectory, 5-slot vertex sum & Eq. (32) counterexample, Theorem 8 counterexample & repairs, Theorem 9 |
| [`NoisyLocalization.lean`](Papers/arxiv_2312_11888/NoisyLocalization.lean) | Section V.B | Noisy perturbation analysis, Theorem 10 (Eq. (38)), Henderson–Searle identity, sharp error bound, Eq. (39) counterexample |
| [`GenericSimulation.lean`](Papers/arxiv_2312_11888/GenericSimulation.lean) | Section V.C & Section VI | Generic configurations (Definition 9), 8-node non-generic cube witness (`network.pdf`), joint intended-domain non-vacuity |

## Source Correspondence Summary

- **Lemma 1 (lines 235–267)**: `exists_isTriangleAngleConstraint`, `canonicalAnglePairWeights`, `isAnglePairConstraint_canonicalAnglePairWeights` (`Measurements.lean`).
- **Theorem 1 (lines 281–285)**: `angles_eq_of_isTriangleAngleConstraint`, `angles_eq_of_isTriangleAngleConstraint_hetero` (`Measurements.lean`).
- **Assumption 1 (lines 294–297) & Definition 7 (lines 1291–1297)**: `exists_isDispConstraint`, `exists_mem_dispTuples_of_four_le_degree`, `affinePlane`, `exists_isCoplanarDispConstraint_of_coplanar` (`Displacement.lean`).
- **Section II.E Quadrilateral Direct Similarity (lines 374–401)**: `AreDirectlySimilar`, `ArePosDirectlySimilar`, `quadrilateral_directSimilarity` (`DirectSimilarity.lean`).
- **Section III.A Smoothness (lines 415–458)**: `angleFun`, `dispFun`, `angleDispFun`, `hasFDerivAt_angleDispFunOn`, `contDiff_angleDispFunOn` (`RigidityFunctions.lean`).
- **Lemma 2 (lines 496–541)**: `trivialMotionSubspace_le_ker_rigidityMapOn`, `finrank_trivialMotionSubspace_eq_seven_of_not_collinear` (`RigidityMatrix.lean`).
- **Theorem 2 (lines 546–561)**: `theorem2_counterexample_k5`, `local_preimage_smooth_chart_of_isInfinitesimallyAngleDispRigid`, `local_preimage_eq_orbit_of_isInfinitesimallyAngleDispRigid` (`RigidityManifold.lean`).
- **Lemma 3 (lines 564–571) & Theorem 3 (lines 576–588)**: `globallyAngleDispRigid_of_ker_eq`, `globallyAngleDispRigid_of_infinitesimallyAngleDispRigid`, `angleDispRigid_of_infinitesimallyAngleDispRigid` (`RigidityProperties.lean`).
- **Problem 1, Lemma 4, Theorem 4, Theorem 5 (lines 660–807)**: `IsProblem1Sol`, `IsLocalizable`, `isGlobalMinimizer_costFun_iff_infoFF_mulVec_add_infoFA_eq_zero`, `isLocalizable_iff_isUnit_infoFF`, `isLocalizable_iff_forall_anchor_ne_zero` (`Localizability.lean`).
- **Lemma 5 (lines 814–817, 1210–1286) & Theorem 6 (lines 823–832)**: `not_isLocalizable_of_coplanar_anchors`, `not_isLocalizable_of_le_three_anchors`, `isLocalizable_of_noncoplanar_four_anchors` (`NonCoplanarLocalizability.lean`).
- **Lemma 6 (lines 901–903, 1324–1400) & Theorem 7 (lines 909–912)**: `not_isCoplanarLocalizable_of_collinear_anchors`, `not_isCoplanarLocalizable_of_le_two_anchors`, `isCoplanarLocalizable_of_three_noncollinear_anchors`, `figMotiaa_isCoplanarLocalizable` (`CoplanarLocalizability.lean`).
- **Section V.A Protocol (Eqs. (31)–(35)), Theorem 8, Theorem 9 (lines 957–1029)**: `isProtocolSol_protocolTrajectory`, `eq_protocolTrajectory_of_isProtocolSol`, `neg_infoFF_mulVec_sub_infoFA_eq_protocolVertexSum`, `eq28_counterexample`, `theorem8_counterexample_k5`, `theorem8_noncoplanar_repair`, `theorem8_anchor_rigidity_repair`, `isGloballyLocalizableByProtocol_iff_isLocalizable`, `isGloballyExpConvergent_iff_isLocalizable` (`DistributedProtocol.lean`).
- **Theorem 10 (Eq. (38)) & Eq. (39) (lines 1055–1087)**: `noisyInfoFF_isUnit_of_l2OpNorm_lt`, `henderson_searle_inv_add`, `noisy_estimate_error_bound_repair`, `eq48_counterexample` (`NoisyLocalization.lean`).
- **Definition 9 (lines 1145–1147) & Section VI Cube Witness (lines 1171–1176)**: `IsGenericConfig`, `affineIndependent_four_of_isGenericConfig`, `sim8Points_not_isGenericConfig`, `sim8_isLocalizable`, `joint_nonvacuity_sim8` (`GenericSimulation.lean`).
