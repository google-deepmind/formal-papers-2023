# Formalization of `arXiv:2305.00250`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, operators, and theorems from
Jianfeng Ning, Fuqun Han, and Jun Zou, *"A direct sampling-based deep learning approach for inverse
medium scattering problems"* (`arXiv:2305.00250`, *Inverse Problems*,
DOI `10.1088/1361-6420/ad0dba`).

## Source & Attribution

- **Title**: *A direct sampling-based deep learning approach for inverse medium scattering problems*
- **Author(s)**: Jianfeng Ning, Fuqun Han, Jun Zou
- **Copyright**: Copyright © 2023 Jianfeng Ning, Fuqun Han, Jun Zou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00250 (`arXiv:2305.00250v1`); DOI: https://doi.org/10.1088/1361-6420/ad0dba; Inverse Problems (Rank #114)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: All mathematical definitions, operators, intermediate claims, remarks, and
  theorems in the compiled source `dl_dsm27april23.tex`
  (`arXiv:2305.00250`) are formalized and proved in `namespace Papers.arxiv_2305_00250` under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on Mathlib,
  `TauCeti`, and `PaperLib` Hankel asymptotics and conjugation lemmas.
- **Empirical / numerical sections**: The empirical U-Net architecture diagrams, training loop
  pseudocode (Algorithm 1), and numerical experiments in Section 4 (circle, high-contrast circle,
  MNIST, Austria ring, and Latin letter benchmarks) are non-theorem experimental evaluations, while
  the mathematical formulas introduced alongside them (scaled channels, ReLU activation, relative
  `L²` reconstruction error `R_e`, two-term `π`-rotation-averaged reconstruction and its
  equivariance collapse, and half-circle limited-aperture index `Φ^Γ`) are formalized in
  `Defs.lean` and `AsymptoticsAndEquivariance.lean`.
- **Source discrepancies & minor notes**: Two mathematical discrepancies in the compiled source (the
  boundary single-layer injectivity step at interior Dirichlet eigenvalues in Theorem 1's proof,
  and the `-i k |x|` phase sign in literal Eq. (4) for `N = 3` versus Eqs. (15)–(16)) are
  refuted by explicit counterexample theorems under standard Lean axioms and repaired in full; see
  [Formalization Notes](#formalization-notes). In addition, Eq. (16) holds with the exact
  dimension-independent constant `C_N = 1` (`farFieldIndexOutgoing_asymptotic`), and Eq. (26)
  contains a minor subscript omission (`ℛ_φ` for `ℛ_{φ_j}`, formalized with `discreteRotationAngle`
  in `corollary_equispaced_rotation_equivariance`).

## Module Map

| Module | Contents & Source Correspondence |
| :--- | :--- |
| [`Papers/arxiv_2305_00250/`](Papers/arxiv_2305_00250/) | Root umbrella importing all 8 submodules |
| [`Defs.lean`](Papers/arxiv_2305_00250/Defs.lean) | Green's functions (`freeSpaceGreen`, `freeSpaceGreenOutgoing`, `farFieldGreen`), `sphereSurfaceMeasure`, Lippmann–Schwinger equation (`IsLippmannSchwingerSolution`), DSM operators (`dsmOperator`, `dsmOperatorLp`), near-/far-field, normalized (`normalizedNearFieldIndex_le_one`, `normalizedFarFieldIndex_le_one`), and half-circle (`halfCircleIndex`) index functions, 2D rotation/reflection symmetries (`rotationEquiv`, `rotationOp`, `reflectEquiv`, `reflectOp`), equispaced directions, DSM-DL averaging, `relu`, and `relativeL2Error` |
| [`HankelDerivatives.lean`](Papers/arxiv_2305_00250/HankelDerivatives.lean) | Reality of `besselY`, non-vanishing of `hankelH1`/`hankelH2` on `(0, ∞)`, `m`-th `s`-derivatives of `s ↦ s^{-ν/2} H_ν^{(j)}(k √s)`, and polynomial chain-rule expansion `iteratedDeriv_comp_quad_zero` |
| [`AnalyticContinuation.lean`](Papers/arxiv_2305_00250/AnalyticContinuation.lean) | Complexified segment geometry and holomorphic extension proving `dsmOperator_eq_zero_on_ball_of_eq_zero_on_open` from any nonempty open `Ω ⊆ B(0, R)` to `B(0, R)` |
| [`MomentCompleteness.lean`](Papers/arxiv_2305_00250/MomentCompleteness.lean) | Polarization identity (`factorial_mul_prod_eq_sum_powset`), Stone–Weierstrass density on `∂B(0, R)`, and `ae_eq_zero_of_forall_sphere_moment_eq_zero` |
| [`Injectivity.lean`](Papers/arxiv_2305_00250/Injectivity.lean) | `C^∞(Ω)` smoothness (`dsmOperator_smoothOn_ball`, `dsmOperatorLp_smoothOn`), `ℂ`-linearity (`dsmOperatorLpLinear`), Theorem 1 (`theorem1_dsmOperator_injective`, `theorem1_dsmOperator_injective_outgoing`), Remark 1 (`remark1_phased_injective`, `remark1_nearFieldIndex_phase_invariant`, `remark1_nearFieldIndex_not_injective`), and `theorem1_nonvacuity_witness` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2305_00250/ErrataCounterexamples.lean) | Archimedes' hat-box theorem (`integral_uniformSphereMeasure_three_coord`), exact boundary single-layer integral (`integral_star_freeSpaceGreen_three_sphere`), `boundary_single_layer_not_injective_dirichlet_eigenvalue`, `freeSpaceGreen_three_not_outgoing_asymptotic`, and `nearFieldIndex_three_not_converge_to_farFieldIndex` |
| [`ScatteringWitness.lean`](Papers/arxiv_2305_00250/ScatteringWitness.lean) | Uniform `L¹(B̄(0, 1))` Green's bound, unconditional Lippmann–Schwinger uniqueness across orthogonal transforms, Banach fixed-point existence, and concrete inhomogeneous asymmetric small-contrast 2D scatterer witness (`exists_inhomogeneous_small_contrast_witness`) |
| [`AsymptoticsAndEquivariance.lean`](Papers/arxiv_2305_00250/AsymptoticsAndEquivariance.lean) | Unconditional Green's function asymptotics (`freeSpaceGreen_two_asymptotic`, `freeSpaceGreenOutgoing_three_asymptotic`), far-field convergence Eq. (16) (`farFieldIndexOutgoing_asymptotic`, `farFieldIndex_two_asymptotic`, `farFieldIndexOutgoing_asymptotic_nonvacuity`), orthogonal equivariance (`isLippmannSchwingerSolution_comp_linearIsometryEquiv`, `nearFieldIndex_linearIsometryEquiv`), Theorem 2 (`theorem2_reflection_symmetry`, `theorem2_rotation_equivariance`), Eq. (26) (`corollary_equispaced_rotation_equivariance`, `theorem2_and_equispaced_nonvacuity` on an inhomogeneous asymmetric 2D scatterer), Remark 2 (`remark2_averageIndexFunction_not_injective`), and averaging collapse (`rotationAveragedReconstruction_eq_of_equivariant`, `twoTermRotationAveragedReconstruction_eq_of_equivariant`) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_00250'
lake exe axioms --module 'Papers.arxiv_2305_00250'
```

## Formalization Notes

This file records two mathematical discrepancies identified while formalizing
`dl_dsm27april23.tex` (`arXiv:2305.00250`, DOI
`10.1088/1361-6420/ad0dba`, Jianfeng Ning, Fuqun Han, and Jun Zou). Both discrepancies have
explicit counterexamples proved under standard Lean axioms in
`Papers/arxiv_2305_00250/ErrataCounterexamples.lean`, together with direct proofs of the
repaired or unaffected mathematical results in the main formalization modules.

### 1. Boundary Single-Layer Potential Argument in Theorem 1 Proof (`dl_dsm27april23.tex:176-180`)

- **Source passage (`arXiv:2305.00250`, `dl_dsm27april23.tex:158-181`)**:
  To prove injectivity of $\mathcal{T} : L^2(S) \to C^\infty(\Omega)$ for $S = \partial B(0, R)$
  and an open domain $\Omega \subseteq B(0, R)$, the proof extends
  $\mathcal{T}(u_1) = \mathcal{T}(u_2)$ analytically from $\Omega$ to $B(0, R)$, passes to the
  boundary $S = \partial B(0, R)$ by continuity, and concludes $u_1 = u_2$ by invoking injectivity
  of the single-layer potential on a circular curve or spherical surface (citing Ammari et al. 2009).
- **Discrepancy**: On a sphere $S = \partial B(0, R) \subset \mathbb{R}^3$ (and similarly on a circle
  in $\mathbb{R}^2$), the boundary single-layer potential fails to be injective whenever $k^2$ is an
  interior Dirichlet eigenvalue of $-\Delta$ on $B(0, R)$. In particular, for every $k > 0$ and
  radius $R = \pi / k$, the constant density $u \equiv 1 \in L^2(\partial B(0, \pi / k))$ is
  nonzero, yet the boundary integral $\int_S u(y) \overline{G(x, y)} \, dS(y)$ vanishes identically
  for every $x \in \partial B(0, \pi / k)$ (for both signs of the $3\mathrm{D}$ phase $\exp(\mp i k |x - y|)$).
- **Formal counterexample (`ErrataCounterexamples.lean`)**:
  - `Papers.arxiv_2305_00250.integral_uniformSphereMeasure_three_coord`: Archimedes' hat-box
    identity $\int_{\mathbb{S}^2} g(\hat{y}_0) \, d\mu_{\mathrm{unif}}(\hat{y}) = \frac{1}{2} \int_{-1}^1 g(s) \, ds$.
  - `Papers.arxiv_2305_00250.integral_star_freeSpaceGreen_three_sphere`: exact boundary integral
    $\int_{\partial B(0, R)} \overline{G(x, y)} \, dS(y) = \frac{e^{2 i k R} - 1}{2 i k}$ for $x \in \partial B(0, R)$.
  - `Papers.arxiv_2305_00250.boundary_single_layer_not_injective_dirichlet_eigenvalue`: exhibits
    $u = 1 \neq 0$ in $L^2(\partial B(0, \pi / k))$ whose boundary single-layer integral vanishes
    everywhere on $\partial B(0, \pi / k)$ for both `dsmOperator` and `dsmOperatorOutgoing`.
- **Resolution**: Theorem 1 itself remains unconditionally true for all
  $k > 0$, $R > 0$, and nonempty open $\Omega \subseteq B(0, R)$ in $\mathbb{R}^2$ and $\mathbb{R}^3$.
  In `Papers/arxiv_2305_00250/Injectivity.lean` (`theorem1_dsmOperator_injective` and
  `theorem1_dsmOperator_injective_outgoing`), we bypass the boundary trace entirely and deduce
  $u = 0$ almost everywhere directly from the vanishing of $\mathcal{T}(u)$ on $B(0, R)$ via
  real-analytic continuation (`AnalyticContinuation.lean`), non-vanishing radial Hankel derivatives
  (`HankelDerivatives.lean`), and Stone–Weierstrass sphere moment completeness
  (`MomentCompleteness.lean`).

### 2. Phase Sign Discrepancy in the 3D Green's Function (`dl_dsm27april23.tex:112,205,210-213`)

- **Source passage (`arXiv:2305.00250`, `dl_dsm27april23.tex:99,111-113,197-215`)**:
  - Eq. (2) (`dl_dsm27april23.tex:99`) and Eq. (15) (`dl_dsm27april23.tex:205`) adopt the outgoing
    $+i k |x|$ time-harmonic convention:
    $$u^s(y) = \frac{\exp(i k |y|)}{|y|^{(N-1)/2}} (u^\infty(\hat{y}) + O(1/|y|)), \qquad
      G(x, y) = \frac{\exp(i k |y|)}{|y|^{(N-1)/2}} (G^\infty(x, \hat{y}) + O(1/|y|))$$
    with $G^\infty(x, \hat{y}) = \frac{1}{4\pi} \exp(-i k x \cdot \hat{y})$ in $\mathbb{R}^3$
    (`dl_dsm27april23.tex:200`), matching the $N = 2$ Hankel kernel $\frac{i}{4} H_0^{(1)}(k|x - y|)$
    in Eq. (4) (`dl_dsm27april23.tex:111`).
  - However, Eq. (4) (`dl_dsm27april23.tex:112`) writes $G(x, y) = \frac{\exp(-i k |x - y|)}{4\pi |x - y|}$
    for $N = 3$ with a minus sign in the exponent.
  - Eq. (16) (`dl_dsm27april23.tex:210-213`) then concludes that
    $\Phi^R(x) = C_N \Phi^\infty(x) + O(1/R)$.
- **Discrepancy**: With the literal $-i k |x - y|$ exponent in `freeSpaceGreen 3`, the far-field
  expansion has phase $\exp(-i k |y|) \exp(+i k x \cdot \hat{y})$, which disagrees with Eq. (15) by
  an $O(1/R)$ discrepancy and flips the sign of $x$ in the inner product: for $k = 1$,
  $x_0 = e_0 \in \mathbb{R}^3$, $u^\infty(\hat{y}) = 1 + i \hat{y}_0$, and
  $u^s(y) = \frac{\exp(i |y|)}{|y|} u^\infty(\hat{y})$, we have
  $\Phi^\infty(x_0) = \cos 1 \neq 2 \sin 1 - \cos 1 = \Phi^\infty(-x_0)$, while $\Phi^R(x_0)$
  formed from literal `freeSpaceGreen 3` converges to $\Phi^\infty(-x_0)$ and $\Phi^R(-x_0)$
  converges to $\Phi^\infty(x_0)$, ruling out $\Phi^R(x) \to C_3 \Phi^\infty(x)$ for any
  constant $C_3 \in \mathbb{R}$.
- **Formal counterexamples (`ErrataCounterexamples.lean`)**:
  - `Papers.arxiv_2305_00250.freeSpaceGreen_three_not_outgoing_asymptotic`: shows that for every
    $k > 0$, $R_0 \in \mathbb{R}$, and $C_G \in \mathbb{R}$, the literal Eq. (4) kernel
    `freeSpaceGreen 3` violates Eq. (15) at arbitrarily large $R \ge R_0$.
  - `Papers.arxiv_2305_00250.nearFieldIndex_three_not_converge_to_farFieldIndex`: shows that
    for the literal Eq. (4) kernel `freeSpaceGreen 3`, there exists no $C_3 \in \mathbb{R}$
    satisfying $|\Phi^R(\pm x_0) - C_3 \Phi^\infty(\pm x_0)| \to 0$ as $R \to \infty$.
- **Resolution**: Using the outgoing $3\mathrm{D}$ kernel
  `freeSpaceGreenOutgoing 3 k x y := exp(i k ‖x - y‖) / (4π ‖x - y‖)` (consistent with Eqs. (2),
  (14), and (15), and identical to `freeSpaceGreen 2` for $N = 2$), both the Green's function
  asymptotic (`freeSpaceGreen_two_asymptotic`, `freeSpaceGreenOutgoing_three_asymptotic`) and
  convergence $\Phi^R(x) = \Phi^\infty(x) + O(1/R)$ (`farFieldIndexOutgoing_asymptotic`,
  `farFieldIndex_two_asymptotic`) hold unconditionally with sharp constant $C_N = 1$ in
  `Papers/arxiv_2305_00250/AsymptoticsAndEquivariance.lean`.
