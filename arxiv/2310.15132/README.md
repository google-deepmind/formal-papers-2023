# Viability under Degraded Control Authority

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory and electrosurgery tissue-thermodynamics
application in `arXiv:2310.15132v1`.

## Formalization Notes

The notes below record statement discrepancies observed while formalizing the compiled TeX source
`root.tex` of Hamza El-Kebir, Richard Berlin, Joseph Bentsman, and
Melkior Ornik, *"Viability under Degraded Control Authority"* (`arXiv:2310.15132v1`), together with
the corresponding Lean 4 counterexamples and amended statements in `namespace
Papers.arxiv_2310_15132`.

### 1. Domain of Minkowski Gauge Functions in Definition 2.1 (`root.tex:473-479`)

- **Source statement**: Definition 2.1 (`root.tex:473-479`, with `\mathcal{B}_1` defined as the
  unit ball at `root.tex:307`) characterizes a closed compact star-shaped set `K` with star
  center `\varsigma \in K` by the existence of a *unique* function `\varrho: \mathcal{B}_1 \to
  \mathbb{R}_+` such that `K = \bigcup_{l \in \mathcal{B}_1} [\varsigma, \varsigma + \varrho(l) l]`.
- **Note**: When `l` ranges over the closed unit ball `Metric.closedBall 0 1` rather than the
  unit sphere `Metric.sphere 0 1`, radial rescaling along interior vectors (`0 \le \lVert l \rVert <
  1`) makes `\varrho` non-unique: for `K = [-1, 1] \subseteq \mathbb{R}` and `\varsigma = 0`, both
  `\varrho_1 \equiv 1` and `\varrho_2(l) = 0` at `l = 0` (`1` otherwise) generate `K`.
- **Counterexample and formalization**: `closedBall_mgf_not_unique` (`Defs.lean`) proves non-uniqueness over
  `Metric.closedBall (0 : ℝ) 1`; `IsStarShapedWithMGF` and `existsUnique_starMGF` (`Defs.lean`)
  establish existence and uniqueness on the unit sphere `Metric.sphere 0 1` via
  `Convex.radialFun`.

### 2. Shared Origin Star Center vs. Disjoint Multi-Mode Regions (`root.tex:617-623, 685-711`)

- **Source statement**: Assumption 3 (`assump:lip MGF`, `root.tex:617-623`) assumes every affected
  region `\hatcheck{U}` has star center `\hatcheck{\varsigma} = 0`, and Theorem 1
  (`thm:N-mode fin-dim aff c-CDM`, `root.tex:685-711`) applies this MGF approximation across `N`
  mutually disjoint regions `\check{U}_1, \dots, \check{U}_N`.
- **Note**: Because Definition 2.1 requires `\varsigma \in K`, requiring the same star center
  `\varsigma` (such as `0`) to belong to every active region `\check{U}_i` contradicts mutual
  disjointness whenever `N \ge 2`.
- **Counterexample and formalization**: `thm1_shared_origin_disjoint_vacuous` (`Identifiability.lean`) shows
  no `NModeAffineCdm U N` with `2 \le N` can have a common star center across all `N` regions.
  `reconstructNModeAffineCdm_sound` (`Identifiability.lean`) parameterizes per-cluster star centers
  `\varsigma : \mathrm{Fin}\, N \to U` via `innerApproxSetAt` and `outerApproxSetAt`.

### 3. Invertibility of the Linear Map in Lemma 1 (`root.tex:627-629`)

- **Source statement**: Lemma 1 (`root.tex:627-629`) states that for any star-shaped set `U` with
  Lipschitz MGF `\varrho` and star center `\varsigma`, the range of `U` under an affine map
  `Q u := p + P u` is also star-shaped with a Lipschitz MGF, without requiring `P` to be
  invertible.
- **Note**: If `P` has nontrivial kernel, `Q(U)` can lie in a proper subspace. In ambient
  dimension `\ge 2`, any MGF of `Q(U)` on the ambient unit sphere vanishes outside that subspace
  while taking positive values along non-degenerate rays inside `Q(U)`, creating a jump
  discontinuity on `Metric.sphere 0 1` that precludes Lipschitz continuity.
- **Counterexample and formalization**: `lemma1_singular_not_lipMGF` (`GaugeApproximation.lean`) proves that
  the rank-1 projection `P(x_0, x_1) = (x_0, 0)` maps `Metric.closedBall 0 1 \subseteq
  \mathbb{R}^2` (whose MGF `\varrho \equiv 1` is `0`-Lipschitz) to a segment admitting no Lipschitz
  MGF around any center `\varsigma' \in P(U)`. `affine_image_starShaped_lipMGF`
  (`GaugeApproximation.lean`) proves Lemma 1 for continuous linear equivalences `P : E \simeq_L[\mathbb{R}] E`.

### 4. Sample Membership Direction and Spherical Chord Factor in Proposition 1 (`root.tex:645-661`)

- **Source statement**: Proposition 1 (`prop:approx MGF`, `root.tex:645-661`, Equations (8)–(9))
  assumes `\check{u}, \check{u}' \in \check{U}` for the upper bound `\check{\varrho}(l_\mu) \le
  \min\{\lVert \check{u}\rVert + (1-\mu)\check{L}\lVert l - l'\rVert, \dots\}` and `\hat{u},
  \hat{u}' \notin \hat{U}` for the lower bound `\hat{\varrho}(l_\mu) \ge \max\{0, \lVert
  \hat{u}\rVert - (1-\mu)\hat{L}\lVert \hat{l} - \hat{l}'\rVert, \dots\}` at `l_\mu = (\mu l +
  (1-\mu) l') / \lVert \mu l + (1-\mu) l'\rVert`.
- **Note**:
  1. Interior samples `u \in U` satisfy `\lVert u \rVert \le \varrho(l)` (providing lower/inner
     bounds on `\varrho`), whereas exterior samples `u \notin U` satisfy `\varrho(l) < \lVert u
     \rVert` (providing upper/outer bounds on `\varrho`); swapping the two reverses the inequalities
     even when `L = 0`.
  2. Radial projection of the chord point `w_\mu = \mu l + (1-\mu) l'` onto the unit sphere can
     increase distance to the endpoints up to `\lVert l_\mu - l \rVert \le 2(1-\mu)\lVert l -
     l'\rVert` (for orthogonal unit vectors `e_0, e_1` at `\mu = 1/2`, `\lVert l_{1/2} - e_0\rVert =
     \sqrt{2 - \sqrt{2}} > \sqrt{2}/2`).
- **Counterexample and formalization**: `prop1_outer_mem_false`, `prop1_inner_notMem_false`, and
  `prop1_chord_factor_false` (`GaugeApproximation.lean`) refute the swapped memberships and the
  un-doubled chord factor. `sphere_normalize_sub_norm_le`, `mgf_outer_bound`, `mgf_inner_bound`,
  `outerApproxSet_superset`, and `innerApproxSet_subset` (`GaugeApproximation.lean`) establish both
  the exact unit-sphere bounds and the factor-`2` chord bounds.

### 5. Difference Vectors, Affine Independence, and Mode Clustering in Theorem 1 (`root.tex:685-722`)

- **Source statement**: Theorem 1 (`thm:N-mode fin-dim aff c-CDM`, `root.tex:685-722`) forms
  difference matrices `\vec{u} := [u[\jmath_1] - v_i \;\cdots\; u[\jmath_m] - v_i]` and
  `\Delta\vec{u}:= [g^\dagger(\bar{x}[\jmath_j])(\dot{\bar{x}}[\jmath_j] - f(\bar{x}[\jmath_j])) -
  u[\jmath_j] - v_i]_{j=1}^m` using `v_i:= g^\dagger(\bar{x}[j])(\dot{\bar{x}}[j] - f(\bar{x}[j]))`,
  assumes linear independence of `m` sample inputs `\{u[\jmath_j]\}_{j=1}^m`, and partitions
  observations into `N` clusters with pairwise Hausdorff distance `\ge \delta`.
- **Note**:
  1. Subtracting the output anchor `v_i = Q_i(u[j])` from the input vectors `u[\jmath_k]` instead of
     subtracting the input anchor `u[j]` shifts `P_i` when `p_i \ne 0` (and is ill-typed unless
     input and output spaces coincide).
  2. Linear independence of `m` vectors `u_1, \dots, u_m` together with a distinct anchor `u_0` does
     not imply linear independence of the differences `u_1 - u_0, \dots, u_m - u_0` (for instance,
     `u_1 = (1, 0)`, `u_2 = (0, 1)`, and `u_0 = (1/2, 1/2)` in `\mathbb{R}^2`), leaving `\vec{u}
     \vec{u}^{\mathsf{T}}` singular; affine independence of `(u_0, u_1, \dots, u_m)` is required.
  3. Pairwise Hausdorff distance `\ge \delta` between clusters does not prevent a single cluster
     from containing samples from multiple modes while two mixed clusters still have Hausdorff
     distance `\ge \delta`.
- **Counterexample and formalization**: `thm1_literal_offset_formula_false`,
  `thm1_linearIndependent_not_affineInvertible`, and `thm1_hausdorff_cluster_not_unique`
  (`Identifiability.lean`) witness all three points. `reconstructAffineLinearPart`,
  `reconstructAffineMap_eq_true_affine`, `affineIndependent_cons_iff_linearIndependent_sub`,
  `IsDeltaChainConnected`, `cluster_mode_bijection`, and `reconstructNModeAffineCdm_sound`
  (`Identifiability.lean`) prove exact mode assignment and affine map recovery using input-anchor
  differences `u_s j - u_0`, affine independence of `Fin.cons u_0 u_s`, pairwise point separation
  `\ge \delta` between mode graphs, and `< \delta`-chain-connected observation clusters.

### 6. Affine Slope Term in Theorem 2 (`root.tex:730-738`, Equation (13))

- **Source statement**: Theorem 2 (`thm:Lip nonlin CDM`, `root.tex:730-738`, Eq. (13)) bounds the
  approximation error on `\check{U}_{i, \mathrm{inner}}` by `\lVert P u - \tilde{P} u \rVert \le
  \min_{j=1,\dots,m} \varepsilon_{i,j} + L_P \lVert u[i,j] - u \rVert` (with a typographical leading
  `\Vert` before `\min`).
- **Note**: Applying the triangle inequality through a sample point `w = u[i,j]` decomposes
  `P u - Q_i u = (P u - P w) + (P w - Q_i w) + (Q_i w - Q_i u)`. While `\lVert P u - P w \rVert \le
  L_P \lVert w - u \rVert`, bounding `\lVert Q_i w - Q_i u \rVert = \lVert P_i(w - u) \rVert`
  additionally contributes `\lVert P_i \rVert \lVert w - u \rVert`. Without `\lVert P_i \rVert`, the
  bound fails even in dimension `1` when all sample residuals `\varepsilon_{i,j}` vanish.
- **Counterexample and formalization**: `thm2_literal_bound_false` (`LipschitzApproximation.lean`) exhibits a
  `1`-Lipschitz map `P` on `\mathbb{R}` interpolated with zero residual at `S = \{0, 1\}` by `Q(z) =
  z/2` where `\lVert P(1/4) - Q(1/4)\rVert = 3/8 > 1/4`. `lipCdmErrorBound`,
  `affineApprox_lip_error_le`, and `lipCdm_approx_error_bound` (`LipschitzApproximation.lean`) prove
  the sharp `(L_P + \lVert P_i \rVert)` bound over arbitrary nonempty cluster sample sets `S_i`
  (including both the anchor `u_0` and the `m` difference samples).

### 7. Simplex Conditioning and Covering Hypotheses in Corollary 1 (`root.tex:746-752`)

- **Source statement**: Corollary 1 (`cor:Lip nonlin CDM convergence`, `root.tex:746-752`) states
  that the error bound decreases monotonically in sample count `N'` and mode count `N` and converges
  to zero as `N', N \to \infty`.
- **Note**: Even when cluster diameters shrink to `0` and `P` is `1`-Lipschitz,
  `m + 1` affinely independent sample points in `\mathbb{R}^m` (`m \ge 2`) can form nearly flat
  simplices whose reconstructed linear part `P_i` has `\lVert P_i \rVert \asymp \delta_n^{-1}`,
  keeping `\lVert P u - Q_i u \rVert` bounded away from `0` inside the shrinking ball; moreover,
  sending `N' \to \infty` without sample dispersion toward the query point `u` leaves the distance
  `\min_w \lVert w - u \rVert` strictly positive (as noted for set approximations in Remark 3,
  `root.tex:775-777`).
- **Counterexample and formalization**: `cor1_unbounded_simplex_false` and `cor1_noncovering_limit_false`
  (`LipschitzApproximation.lean`) establish both counterexamples. `reconstructAffineLinearPart_norm_le`,
  `lipCdmErrorBound_anti`, `lipCdmErrorBound_tendsto_zero`, `lipCdm_approx_tendsto_zero`, and
  `lipCdm_approx_tendsto_zero_of_simplex` (`LipschitzApproximation.lean`) prove monotonicity under
  sample addition and convergence to `0` under uniform scale-invariant simplex conditioning and
  vanishing covering radius.

### 8. Positive Inner Radius and Two-Sided Boundary Dispersion in Lemma 2 (`root.tex:756-765`)

- **Source statement**: Lemma 2 (`lm:convergence of approximations of U`, `root.tex:756-765`)
  concludes `\lim_{\epsilon \to 0} \hatcheck{U}^{N_\epsilon}_{\mathrm{inner}} = \lim_{\epsilon \to
  0} \hatcheck{U}^{N_\epsilon}_{\mathrm{outer}} = \hatcheck{U}` in Hausdorff distance for any
  star-shaped set satisfying Assumption 3 under `\epsilon`-ball covers.
- **Note**: Converting Cartesian sample proximity `\lVert u - \varrho(l) l \rVert \le
  \epsilon` into directional proximity `\lVert u/\lVert u \rVert - l \rVert` on the unit sphere
  divides by `\varrho(l)` and therefore requires a positive lower bound `r_{\min} > 0` on `\varrho`
  over `Metric.sphere 0 1` (i.e., `0 \in \mathrm{int}(\hatcheck{U})`), together with both interior
  and exterior boundary `\epsilon`-nets. When `\varrho \equiv 0` (`U = \{0\} \subseteq \mathbb{R}`),
  the Hausdorff distance to `outerApproxSet 1 {-ε}` stays `\ge 2` for every `\epsilon > 0`.
- **Counterexample and formalization**: `lm2_missing_rmin_false` (`LipschitzApproximation.lean`) proves this
  lower bound on `\mathbb{R}`; `hausdorffDist_inner_outer_approx_le` and
  `hausdorffDist_inner_outer_approx_tendsto_zero` (`GaugeApproximation.lean`) establish the explicit
  `(1 + 2 L / r_{\min}) \epsilon` Hausdorff bound and convergence to `0`.

### 9. Touching Active Intervals and State-Dependent Boundary Coupling in Section IV (`root.tex:1098-1154`)

- **Source statement**: Section IV (`root.tex:1098-1101, 1124-1128, 1148-1154`) introduces the
  coupled PDE–ODE system `\dot{z}(t, \xi) = a \nabla^2 z(t, \xi) + q(\xi) u_1`, `\dot{d}(t) =
  z(t, 1) u_2`, rewrites the control operator at lines 1124–1128 with constant second row `[0, 1]`,
  and specifies active regions `\check{U}_1 = [0, 0.25]`, `\check{U}_2 = [0.5, 0.75]`, and
  `\check{U}_3 = [0.75, 1]` for the continuous piecewise linear map `P_{12}`.
- **Note**:
  1. The intervals `[0.5, 0.75]` and `[0.75, 1]` share `p = 0.75`, where both mode maps evaluate to
     `1`, so the regions are not disjoint and the mode graphs intersect at `(0.75, 1)` with graph
     distance `0` (violating Assumption 2(iv) `\delta > 0`).
  2. In `eq:pde sys` (`root.tex:1099`), the control operator `(u_1, u_2) \mapsto (u_1 q, z(t, 1)
     u_2)` is injective at state `x` if and only if the boundary temperature `z(t, 1) \ne 0`,
     whereas the constant operator `(u_1, u_2) \mapsto (u_1 q, u_2)` at lines 1124–1128 is globally
     left-invertible on `L^2([0, 1]) \times_2 \mathbb{R}`.
- **Counterexample and formalization**: `section4_touching_intervals_erratum` and
  `electrosurgeryStateDepControlOp_not_injective_of_eq_zero` (`Application.lean`) establish both
  facts; `electrosurgery_isLeftInvertible`, `electrosurgeryStateDepControlOp_injective_iff`,
  `electrosurgeryThreeModeCdm` (on strictly separated compact subintervals `[0, 1/5]`, `[7/20,
  13/20]`, `[4/5, 1]`), `electrosurgery_reconstruct_theorem1_instance`,
  `electrosurgery_theorem2_instance`, and `electrosurgery_lipCdm_approx_error_bound_instance`
  (`Application.lean`) formalize both operators, global `3`-Lipschitz continuity of `P_{12}` on all
  of `\mathbb{R}`, and joint instantiations of Theorems 1 and 2.

## Source & Attribution

- **Title**: *Viability under Degraded Control Authority*
- **Author(s)**: Hamza El-Kebir, Richard Berlin, Joseph Bentsman, Melkior Ornik
- **Copyright**: Copyright © 2023 Hamza El-Kebir, Richard Berlin, Joseph Bentsman, Melkior Ornik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.15132 (`arXiv:2310.15132v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, theorems, corollaries, remarks, and mathematical
constructions in the compiled source `root.tex` (`arXiv:2310.15132v1`)
are formalized inside `namespace Papers.arxiv_2310_15132` and verified under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero allowlisted
external megatheorems, and zero unproved conjecture or preprint hypotheses.

- **Section II (`root.tex:303-568`)**: closed-thickening characterization of Hausdorff distance,
  compact star-shaped sets and Minkowski gauge functions (MGFs) on the unit sphere, control-affine
  dynamics on general real Hilbert state spaces, and degraded control-authority models.
- **Section III (`root.tex:570-778`)**: Moore–Penrose left-invertibility of control allocation
  operators (both in general Hilbert spaces and via full column rank in finite dimensions),
  internally and externally acting partial CDMs, `N`-mode affine conditional CDMs (c-CDMs),
  preservation of star-shapedness and Lipschitz MGF regularity under invertible affine maps,
  sample-based inner and outer radial MGF envelopes, closed-form quadratic-program reconstruction
  of `N`-mode affine c-CDMs with `< δ`-chain-connected mode clustering, constant
  (deadzone/saturation) mode recovery, Lipschitz CDM approximation error bounds, simplex
  conditioning norm estimates, sample-refinement monotonicity, and Hausdorff/pointwise convergence
  as sample covering radii approach zero.
- **Section IV (`root.tex:1086-1169`)**: infinite-dimensional Hilbert state space
  `L²([0, 1]) ×₂ ℝ` for electrosurgery tissue thermodynamics, left-invertibility of the constant
  two-channel control operator and characterization of injectivity for the state-dependent
  boundary-coupled operator, global Lipschitz continuity of the 3-mode piecewise linear
  electrosurgery CDM `P₁₂`, periodicity and range of the sinusoidal needle-depth probing signal,
  and joint non-vacuous instantiations of the `N`-mode reconstruction and Lipschitz error-bound
  theorems. Numerical time-series simulation plots in Figure 5 (`fig:dh-eps`, `img/dh.pdf` and
  `img/eps.pdf`) under stochastic sampling jitter illustrate empirical simulation runs rather than
  additional theorem statements; the underlying Hausdorff convergence and covering-radius mechanics
  are proved in `GaugeApproximation.lean` and `Application.lean`.

Statement discrepancies in `arXiv:2310.15132v1` together with formal counterexamples and repaired
theorems are documented in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2310_15132/`](Papers/arxiv_2310_15132/) — Umbrella module re-exporting all five
  leaf modules.
- [`Papers/arxiv_2310_15132/Defs.lean`](Papers/arxiv_2310_15132/Defs.lean) — Star-shaped sets and unit-sphere MGFs
  (`starSegmentUnion`, `IsStarShapedWithMGF`, `starMGF`, `existsUnique_starMGF`,
  `closedBall_mgf_not_unique`), Lipschitz MGFs and radial sample approximations (`HasLipRadialMGF`,
  `outerRadialBound`, `innerRadialBound`, `outerApproxSet`, `innerApproxSet`), Hilbert-space
  control-affine dynamics and Moore–Penrose left-invertibility (`ControlAffineDynamics`,
  `IsLeftInvertibleControlOp`, `leftInverseOp`, `recoverDegradedInput`,
  `finDim_closedRange_and_rank_of_injective`), partial and `N`-mode affine CDMs (`pCdmInternal`,
  `pCdmExternal`, `nModeCdm`, `NModeAffineCdm`), and Hausdorff distance via closed thickenings
  (`hausdorffDist_eq_thickening_sInf`).
- [`Papers/arxiv_2310_15132/GaugeApproximation.lean`](Papers/arxiv_2310_15132/GaugeApproximation.lean) — Affine image
  regularity (`affineImageMGF`, `affine_image_starShaped_lipMGF`, `lemma1_singular_not_lipMGF`),
  unit-sphere and spherical-chord sample MGF bounds (`sphere_normalize_sub_norm_le`,
  `mgf_outer_bound`, `mgf_inner_bound`, `outerApproxSet_superset`, `innerApproxSet_subset`,
  `prop1_outer_mem_false`, `prop1_inner_notMem_false`, `prop1_chord_factor_false`), and sample
  monotonicity and Hausdorff convergence (`innerApproxSet_mono`, `outerApproxSet_anti`,
  `hausdorffDist_inner_outer_approx_le`, `hausdorffDist_inner_outer_approx_tendsto_zero`).
- [`Papers/arxiv_2310_15132/Identifiability.lean`](Papers/arxiv_2310_15132/Identifiability.lean) — Drift recovery and
  finite-dimensional rank equivalence (`ControlAffineDynamics.nominalVel_zero`,
  `recoverDegradedInput_of_nominalZero`, `isLeftInvertibleControlOp_iff_finrank`), column-synthesis
  and Gram operator invertibility (`colSynthesisOp`, `colSynthesisEquiv`, `gramOp`, `gramEquiv`),
  closed-form affine CDM reconstruction and quadratic-program uniqueness
  (`reconstructAffineLinearPart`, `reconstructAffineLinearPart_unique_minimizer`,
  `reconstructAffineOffset`, `reconstructAffineMap`, `reconstructAffineMap_eq_true_affine`),
  per-cluster star-shaped approximations and `< δ`-chain-connected mode clustering
  (`outerApproxSetAt`, `innerApproxSetAt`, `approxNModeCdm`, `IsDeltaChainConnected`,
  `cluster_mode_bijection`, `reconstructNModeAffineCdm_sound`, `reconstructConstantMode_sound`), and
  identifiability counterexamples (`thm1_literal_offset_formula_false`,
  `thm1_linearIndependent_not_affineInvertible`, `thm1_hausdorff_cluster_not_unique`,
  `thm1_shared_origin_disjoint_vacuous`).
- [`Papers/arxiv_2310_15132/LipschitzApproximation.lean`](Papers/arxiv_2310_15132/LipschitzApproximation.lean) — Cluster
  Lipschitz error bounds (`lipCdmErrorBound`, `affineApprox_lip_pointwise_le`,
  `affineApprox_lip_error_le`, `lipCdm_approx_error_bound`), simplex conditioning operator-norm
  estimates (`colSynthesisOp_opNorm_le`, `reconstructAffineLinearPart_norm_le`,
  `reconstructAffineMap_linearPart_norm_le`), monotonicity and convergence (`lipCdmErrorBound_anti`,
  `lipCdmErrorBound_tendsto_zero`, `lipCdm_approx_tendsto_zero`,
  `lipCdm_approx_tendsto_zero_of_simplex`), and sharpness counterexamples
  (`thm2_literal_bound_false`, `cor1_unbounded_simplex_false`, `cor1_noncovering_limit_false`,
  `lm2_missing_rmin_false`).
- [`Papers/arxiv_2310_15132/Application.lean`](Papers/arxiv_2310_15132/Application.lean) — Infinite-dimensional
  electrosurgery Hilbert state space and control allocation operators (`electrosurgeryMeasure`,
  `ElectrosurgeryState`, `electrosurgeryState_not_finiteDimensional`, `heatSourceProfile`,
  `electrosurgeryControlOp`, `electrosurgery_isLeftInvertible`, `electrosurgeryStateDepControlOp`),
  3-mode electrosurgery CDM and sinusoidal probing signal (`electrosurgeryP12`,
  `electrosurgeryP12_lipschitzWith`, `electrosurgeryFullCdm`, `needleDepthSignal`), joint
  non-vacuous theorem instantiations (`electrosurgeryThreeModeCdm`,
  `electrosurgery_reconstruct_theorem1_instance`, `electrosurgery_theorem2_instance`,
  `electrosurgery_lipCdm_approx_error_bound_instance`), and active-interval boundary analysis
  (`section4_touching_intervals_erratum`).
