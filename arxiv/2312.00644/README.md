# Formalization of `arXiv:2312.00644v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title:** *Neural networks for the approximation of Euler's elastica*
**Authors:** Elena Celledoni, Ergys Çokaj, Andrea Leone, Sigrid Leyendecker, Davide Murari, Brynjulf Owren, Rodrigo T. Sato Martín de Almagro, and Martina Stavole (2023)
**Source:** [arXiv:2312.00644](https://arxiv.org/abs/2312.00644) (`arXiv:2312.00644v2`)
**Umbrella module:** `Papers.arxiv_2312_00644` (`Papers/arxiv_2312_00644/`)

## Formalization Notes

Paper: Elena Celledoni, Ergys Çokaj, Andrea Leone, Sigrid Leyendecker, Davide Murari, Brynjulf
Owren, Rodrigo T. Sato Martín de Almagro, and Martina Stavole, *"Neural networks for the
approximation of Euler's elastica"*, [arXiv:2312.00644](https://arxiv.org/abs/2312.00644)
(`arXiv:2312.00644v2`, 2023).

All mathematical equations and variational derivations in `arXiv:2312.00644v2` (continuous and
discrete Euler–Lagrange equations, cubic Hermite curvature approximations, SPD difference weight
matrices, unit-norm angular reconstructions, and Gaussian boundary clamping) are mathematically
sound. Below we record two minor typographical/notational discrepancies in prose formulas together
with a quantitative note on the Gaussian boundary-condition ansatz.

---

### 1. Interior Grid Node Formula $s_k = \frac{k h}{L}$ vs. $s_k = k h$

#### Source Location

* **Section 2.1 (`mainV2.tex`, line 199, `arXiv:2312.00644v2`):**
  > "... discretised over the beam length $L$ using constant step size $h = L / N$, with $N + 1$
  > the number of the resulting equidistant nodes $0 = s_0 < s_1 < \ldots < s_{N-1} < s_N = L$."
* **Section 3 (`mainV2.tex`, line 290, `arXiv:2312.00644v2`):**
  > "... at the $N - 1$ discrete locations $s_k = \frac{kh}{L}$ in the interval $[0, L]$, for $M$
  > pairs of boundary conditions, as described in Section 2.2."

#### Discrepancy Analysis

With step size $h = L / N$, the equidistant nodes partitioning $[0, L]$ from $s_0 = 0$ to $s_N = L$
with spacing $h$ are $s_k = k h = \frac{k L}{N}$. Dividing $k h$ by $L$ gives the dimensionless
ratio $\frac{k h}{L} = \frac{k (L / N)}{L} = \frac{k}{N} \in [0, 1]$, which differs from $s_k = k h$
for every interior node $1 \le k \le N - 1$ whenever $L \ne 1$ (in particular at the paper's
standing beam parameters $L = 3.3$ and $N = 50$ from Section 2.2, line 241).

#### Lean Declarations (`Papers/arxiv_2312_00644/ContinuousModel.lean`)

* **Discrepancy witness on standing paper parameters ($L = 3.3, N = 50$):**
  `Papers.arxiv_2312_00644.paperNormalizedNode_eq_div_nat` and
  `Papers.arxiv_2312_00644.paperNormalizedNode_ne_gridNode_paper_params` prove that for every interior node
  $1 \le k \le 49$, `paperNormalizedNode (33 / 10) 50 k ≠ gridNode (33 / 10) 50 k` (and more
  generally `Papers.arxiv_2312_00644.paperNormalizedNode_ne_gridNode` for $L > 0, L \ne 1, N > 0, k \ge 1$).
* **Formalized grid:** `Papers.arxiv_2312_00644.gridNode L N k = (k : ℝ) * stepSize L N` satisfies
  `gridNode_zero`, `gridNode_self` ($s_N = L$ for $N \ne 0$), `gridNode_succ_sub`
  ($s_{k+1} - s_k = h$), and `strictMono_gridNode`.

---

### 2. Domain and Codomain Notation for the Tangent Projection $\pi_{\mathcal{D}}$

#### Source Location

* **Section 5 (`mainV2.tex`, lines 416 and 427, `arXiv:2312.00644v2`):**
  > Line 416: $y_{\boldsymbol{\rho}}(\mathbf{x}^i)(s_k) := (q_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i)(s_k),\, \mathcal{D}(q_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i))(s_k))$.
  >
  > Line 427: "where $\pi_{\mathcal{D}} : \mathbb{R}^8 \to \mathbb{R}^4$ is the projection on the
  > second component $\mathcal{D}(q_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i))(s_k)$, and
  > $\gamma \ge 0$ weighs the violation of the normality constraint."

#### Discrepancy Analysis

Since $q_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i) : [0, L] \to \mathbb{R}^2$ (line 407) and
$\mathcal{D} : C^\infty([0, L], \mathbb{R}^2) \to C^\infty([0, L], \mathbb{R}^2)$ (line 411), each
single-node evaluation $y_{\boldsymbol{\rho}}(\mathbf{x}^i)(s_k)$ is a planar position-tangent pair
in $\mathbb{R}^2 \times \mathbb{R}^2 \cong \mathbb{R}^4$, and its second component
$\mathcal{D}(q_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i))(s_k)$ lies in $\mathbb{R}^2$ (whose
squared Euclidean norm enters $(\lVert \pi_{\mathcal{D}}(y_{\boldsymbol{\rho}}(\mathbf{x}^i)(s_k)) \rVert_2^2 - 1)^2$
in Section 5, Equation (12)), rather than $\mathbb{R}^8 \to \mathbb{R}^4$.

#### Lean Declarations (`Papers/arxiv_2312_00644/ContinuousNetwork.lean`)

* **Dimension comparison on canonical Euclidean carriers:**
  `Papers.arxiv_2312_00644.tangentProj_domain_codomain_dims` verifies on
  `EuclideanSpace ℝ (Fin 2) × EuclideanSpace ℝ (Fin 2)` and `EuclideanSpace ℝ (Fin 2)` that the
  jet pair space is $\mathbb{R}$-linearly equivalent to `Fin 4 → ℝ` (and not `Fin 8 → ℝ`) while
  the tangent space is $\mathbb{R}$-linearly equivalent to `Fin 2 → ℝ` (and not `Fin 4 → ℝ`).
* **Formalized projection:** `Papers.arxiv_2312_00644.tangentProj` projects
  `EuclideanSpace ℝ (Fin 2) × EuclideanSpace ℝ (Fin 2) → EuclideanSpace ℝ (Fin 2)` in
  `Papers.arxiv_2312_00644.continuousJetLoss` and `Papers.arxiv_2312_00644.continuousNetLoss`.

---

### 3. Gaussian Boundary Clamping in Equation (18)

In Section 5.2 (lines 516–523 of `mainV2.tex`, Equation (18)), the authors
write that under
$$\hat{\theta}_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i)(s) = f_{\boldsymbol{\rho}}(s, \theta_0^i, \theta_N^i) + (\theta_0^i - f_{\boldsymbol{\rho}}(0, \theta_0^i, \theta_N^i)) e^{-100 s^2} + (\theta_N^i - f_{\boldsymbol{\rho}}(L, \theta_0^i, \theta_N^i)) e^{-100 (s - L)^2},$$
one obtains $\theta_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i)(0) = \theta_0^i$ and
$\theta_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x}^i)(L) = \theta_N^i$ *"up to machine precision,
due to the fast decay of the Gaussian function."* This qualitative remark is confirmed
quantitatively in `Papers/arxiv_2312_00644/ContinuousNetwork.lean` via the exact residual identities
`Papers.arxiv_2312_00644.thetaWithBC_zero_sub` and `Papers.arxiv_2312_00644.thetaWithBC_length_sub` together with
`Papers.arxiv_2312_00644.exp_neg_100_sq_paper_lt_two_zpow_neg` and
`Papers.arxiv_2312_00644.exp_neg_100_sq_paper_lt_two_pow_neg_53` (showing $e^{-100 (3.3)^2} = e^{-1089} <
2^{-n}$ for every $n \le 1000$, and in particular $< 2^{-53}$, at the paper's beam length
$L = 3.3$).

## Source & Attribution

- **Title**: *Neural networks for the approximation of Euler's elastica*
- **Author(s)**: Elena Celledoni, Ergys Çokaj, Andrea Leone, Sigrid Leyendecker, Davide Murari, Brynjulf Owren, Rodrigo T. Sato Martín de Almagro, and Martina Stavole
- **Source**: [https://arxiv.org/abs/2312.00644](https://arxiv.org/abs/2312.00644) (formalized version: [`arXiv:2312.00644v2`](https://arxiv.org/abs/2312.00644v2))
- **Copyright**: Copyright © 2023 Elena Celledoni, Ergys Çokaj, Andrea Leone, Sigrid Leyendecker, Davide Murari, Brynjulf Owren, Rodrigo T. Sato Martín de Almagro, and Martina Stavole (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_00644/` and `Papers/arxiv_2312_00644/**/*.lean`) and accompanying `README.md` is an AI-generated formalization adapted from the source preprint: mathematical definitions, variational derivations, discretizations, neural network architectures, quadrature operators, and structural properties were translated into Lean 4 declarations with machine-checked proofs (and notational discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Overview & Mathematical Scope

This directory formalizes the mathematical models, continuous and discrete variational principles,
spatial discretizations, neural network architectures, loss functionals, Gauss–Legendre quadrature
reconstruction operators, and boundary-enforcement parameterizations of `arXiv:2312.00644v2` in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external
megatheorems and zero open-conjecture hypotheses.

**Scope disclosure:** Empirical floating-point computations reported in the paper — specifically
the numerical generation of 2,000 discrete trajectories via `SciPy`'s `trust-constr` and `root`
solvers (Section 2.2), stochastic training runs in `PyTorch` and Bayesian hyperparameter searches
in `Optuna` (Sections 4.1, 5.1, 5.2, and Appendix B), empirical train/validation/test MSE tables
and plots (Tables 2–3, 5, 7, 9 and Figures 1–5), and CPU/GPU runtime speedup measurements
(Section 6) — are numerical software experiments rather than deductive mathematical claims. All
underlying mathematical formulations, operators, differential and discrete Euler–Lagrange
systems, quadrature rules, network architectures (`MLP` and `MULT`), optimizer steps (`GD` and
`Adam`), and concrete architectural configurations are formalized and proved on canonical
Euclidean, calculus, matrix, and quadrature types (`EuclideanSpace ℝ (Fin 2)`,
`EuclideanGeometry.planarCurvature`, `Quadrature.gaussLegendreUnitRule`, `NeuralNetwork.ANN`, and
`Optimization.AdamParams`).

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2312_00644'
```

## Module Layout

| File | Scope |
|:--- |:--- |
| `Papers/arxiv_2312_00644/ContinuousModel.lean` | Planar inextensible centerline curves in `EuclideanSpace ℝ (Fin 2)`, unit-speed curvature identity $\kappa(s) = \lVert \mathbf{q}''(s) \rVert$, Euler–Bernoulli bending energy, constrained second-order augmented Lagrangian and continuous action, Fréchet partial gradients, equivalence between Hamilton's principle and the fourth-order constrained Euler–Lagrange equations, clamped boundary conditions (`both-ends` and `right-end`), equidistant spatial grid, and exact straight-line and curved circular elastica equilibria (including closed-loop multiplicity). |
| `Papers/arxiv_2312_00644/SpaceDiscretization.lean` | Vector-valued cubic Hermite interpolation, piecewise-linear endpoint curvature approximations $(\mathbf{q}''_k)^-$ and $(\mathbf{q}''_{k+1})^+$ with inter-panel discontinuity witness, cubic polynomial exactness, explicit $O(h^2)$ Taylor consistency bounds for $C^4$ curves, trapezoidal discrete augmented Lagrangian and discrete action, partial Fréchet derivatives $D_1, \dots, D_6$, Discrete Hamilton's Principle (`iff`), necessity for local minimizers, and straight-line plus explicit curved 3-node discrete elastica equilibria. |
| `Papers/arxiv_2312_00644/DiscreteNetwork.lean` | Feedforward layer composition, `MLP` layers, empirical MSE loss, gradient-descent directional decrease, admissible `Adam` configurations, the Appendix A multiplicative architecture `MULT` (`MultNet`, $C^\infty$ smoothness under $\tanh$, uniform hidden bound $\lvert H_{j,r}\rvert \le 3$, parameter counts on Tables 7 and 9, and bilinear expressivity separation over linear-activation `ANN`s), stride-4 shift difference matrix $G = S^4 - I$, symmetric positive definiteness of $W = I + \gamma G^\top G$ for $\gamma \ge 0$ (with $\gamma < 0$ counterexample), boundary-appending post-processing with zero endpoint error, and weighted discrete MSE loss. |
| `Papers/arxiv_2312_00644/ContinuousNetwork.lean` | Spatial derivative operator $\mathcal{D}$, continuous `MultNet` curve realizations, normality-penalized jet loss and zero-loss characterizations, boundary angle extraction, angular tangent reconstruction $\tau_{\boldsymbol{\rho}}^{\mathrm{c}}$ with exact unit norm $\lVert \tau_{\boldsymbol{\rho}}^{\mathrm{c}}(\mathbf{x})(s) \rVert_2 = 1$ and $\gamma$-invariance, exact integral and composite 3-point Gauss–Legendre curve reconstructions ($\mathcal{I}_K : C^\infty \to C^\infty$, left-endpoint exactness, degree-5 polynomial exactness, and uniform $\frac{1}{360} M_6 L (L/K)^6$ error bound), Gaussian boundary-clamping (`thetaNoBC`, `thetaWithBC`) with expressivity invariance and $< 2^{-1000}$ decay at $L = 3.3$, and end-to-end curved circular-elastica synthesis. |
| `Papers/arxiv_2312_00644/` | Root umbrella re-exporting all four submodules. |
| `## Formalization Notes` | Documentation of two minor notational discrepancies in `arXiv:2312.00644v2` (line 290 grid formula and line 427 projection dimensions) and a formalization note on the Gaussian boundary-condition residual (line 523). |

## Source-to-Lean Correspondence (`arXiv:2312.00644v2`)

| Paper Item (`mainV2.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2312_00644.*`) |
|:--- |:--- |:--- |
| Sec. 1 & 2: inextensible centerline, curvature $\kappa(s) = \lVert\mathbf{q}''(s)\rVert$, bending energy (lines 93–156) | `ContinuousModel.lean` | `unitDir`, `IsInextensibleOn`, `bendingEnergy`, `inner_deriv_deriv_eq_zero_of_isInextensibleOn`, `planarCurvature_eq_norm_deriv_deriv_of_isInextensibleOn`, `integral_planarCurvature_sq_eq_bendingEnergy` |
| Sec. 2, Eqs. (1)–(4): unconstrained & augmented Lagrangians, constraint $\Phi$, continuous action (lines 157–185) | `ContinuousModel.lean` | `unconstrainedLagrangian`, `inextensibilityConstraint`, `inextensibilityConstraint_eq_zero_iff`, `augmentedLagrangian`, `continuousAction`, `continuousAction_eq_half_stiffness_mul_bendingEnergy` |
| Sec. 2, Eq. (5): Hamilton's principle & second-order constrained Euler–Lagrange system (lines 186–196) | `ContinuousModel.lean` | `IsClampedVariation`, `IsContinuousElasticaEquilibrium`, `isContinuousElasticaEquilibrium_iff_gradient_eulerLagrange`, `hasDerivAt_continuousAction`, `stationary_continuousAction_iff_isContinuousElasticaEquilibrium` |
| Sec. 2.1: Hermite curvature approximations $(\mathbf{q}''_k)^-, (\mathbf{q}''_{k+1})^+$ & $O(h^2)$ consistency (lines 199–218) | `ContinuousModel.lean`, `SpaceDiscretization.lean` | `stepSize`, `gridNode`, `cubicHermite`, `discreteCurvMinus`, `discreteCurvPlus`, `deriv_deriv_cubicHermite`, `exists_discreteCurv_discontinuity`, `discreteCurvMinus_cubicPoly`, `discreteCurvMinus_norm_sub_deriv_le`, `discreteCurvPlus_norm_sub_deriv_le` |
| Sec. 2.1, Eqs. (6)–(7): discrete action $\mathcal{S}_d$ & discrete Euler–Lagrange equations (lines 219–236) | `SpaceDiscretization.lean` | `discreteAugmentedLagrangian`, `discreteAction`, `delD1`–`delD6`, `delGrad1`–`delGrad4`, `IsDiscreteBeamEL`, `stationary_discreteAction_iff_isDiscreteBeamEL`, `stationary_discreteAction_iff_isDiscreteBeamEL_of_unitBoundary`, `isDiscreteBeamEL_of_isLocalMinOn` |
| Sec. 2.2 & Sec. 3, Eq. (10): boundary conditions (`both-ends`, `right-end`), equilibria & multiplicity | `ContinuousModel.lean`, `SpaceDiscretization.lean` | `BoundaryCondition`, `BoundaryCondition.equivFin8`, `bothEndsBC`, `rightEndBC`, `lineElastica`, `circularElastica`, `isContinuousElasticaEquilibrium_circularElastica`, `exists_distinct_closed_curved_equilibria`, `exists_curved_discrete_elastica_paper_params` |
| Sec. 3, Eqs. (8)–(9): feedforward composition, `MLP` layers, MSE loss, `GD` & `Adam` | `DiscreteNetwork.lean` | `layerComp`, `mlpLayer`, `contDiff_ann_realize_tanh`, `empiricalMSE`, `empiricalMSE_eq_zero_iff`, `gdStep`, `hasDerivAt_loss_gdStep_neg_of_gradient_ne_zero`, `discreteAdamParams_isAdmissible`, `continuousAdamParams_isAdmissible` |
| Sec. 4, Eq. (11): discrete network, shift difference $G = S^4 - I$, SPD weight $W = I + \gamma G^\top G$, weighted MSE | `DiscreteNetwork.lean` | `weightedNorm`, `forwardShiftMatrix`, `neighborDiffMatrix`, `neighborDiffMatrix_packInternalNodes_apply`, `discreteWeightMatrix`, `posDef_discreteWeightMatrix`, `exists_neg_not_posDef_discreteWeightMatrix`, `appendBoundaryNodes_zero_error`, `discreteNetLoss`, `discreteNetLoss_eq_zero_iff` |
| Sec. 5, Eq. (12): continuous network $q_{\boldsymbol{\rho}}^{\mathrm{c}}$, operator $\mathcal{D}$, normality-penalized loss | `ContinuousNetwork.lean` | `spatialDerivOp`, `jetPrediction`, `tangentProj`, `multNetCurve`, `contDiff_multNetCurve_tanh`, `continuousJetLoss`, `continuousNetLoss`, `continuousNetLoss_eq_zero_iff` |
| Sec. 5, Eqs. (13)–(16): angular network $\theta_{\boldsymbol{\rho}}^{\mathrm{c}}$, exact unit tangents $\tau_{\boldsymbol{\rho}}^{\mathrm{c}}$, composite 3-point Gauss–Legendre operator $\mathcal{I}$ | `ContinuousNetwork.lean` | `vecAngle`, `extractBoundaryAngles`, `tauReconstruct`, `norm_tauReconstruct`, `exactCurveReconstruct`, `compositeGauss3Op`, `quadCurveReconstruct`, `compositeGauss3Op_eq_integral_of_poly`, `norm_exactCurveReconstruct_sub_quadCurveReconstruct_le`, `continuousJetLoss_thetaJetPrediction_eq_zero_gamma` |
| Sec. 5.2 & Sec. 6, Eqs. (17)–(18): Gaussian boundary clamping, machine-precision decay & left-node position property | `ContinuousNetwork.lean` | `thetaNoBC`, `thetaWithBC`, `thetaWithBC_eq_thetaNoBC_of_eq`, `thetaWithBC_zero_sub`, `thetaWithBC_length_sub`, `exp_neg_100_sq_paper_lt_two_zpow_neg`, `exp_neg_100_sq_paper_lt_two_pow_neg_53`, `quadCurveReconstruct_zero`, `exists_quadCurveReconstruct_right_ne`, `circularElastica_paper_thetaWithBC_quad_synthesis` |
| Appendices A & B, Eqs. (19)–(23) & Tables 7, 9: multiplicative architecture `MULT` & parameter counts | `DiscreteNetwork.lean` | `MultNet`, `MultNet.eval`, `MultNet.contDiff_eval_tanh`, `MultNet.abs_multHidden_tanh_le_three`, `MultNet.paramCount`, `MultNet.paramCount_table7_qCont`, `MultNet.paramCount_table9_thetaCont`, `not_exists_ann_realize_id_mul_fin2`, `exists_multNet_eval_id_mul_fin2` |
