# A Family of Repulsive Neutral Conductor Geometries via Abstract Vector Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Julian J. Dukes and Brian Shotwell, *"A family of repulsive neutral
conductor geometries via abstract vector spaces"*, `arXiv:2308.11697v1` (2023).

## Source & Attribution

- **Title**: *A family of repulsive neutral conductor geometries via abstract vector spaces*
- **Author(s)**: Julian J. Dukes, Brian Shotwell
- **Copyright**: Copyright © 2023 Julian J. Dukes, Brian Shotwell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11697 (`arXiv:2308.11697v1`); arXiv physics.class-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All abstract operator-theoretic, potential-energy, algebraic, geometric, and asymptotic claims in
`arXiv:2308.11697v1` are formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and zero megatheorem axioms. See
[Formalization Notes](#formalization-notes) for the explicit abstract operator hypotheses and
non-degeneracy guards carried by the Section II–III and Appendix A–B theorems.

- **Section II (`sec:vector-space`) & Appendix A (`app:Invertibility`)**:
  - Concrete three-dimensional Euclidean electrostatic functions on `EuclideanSpace ℝ (Fin 3)`:
    radial distance $r = \sqrt{x^2 + y^2 + z^2}$, polar cosine $\cos\theta = -z/r$ relative to the
    $-\hat{z}$ direction, monopole potential $m(\vec{r}) = 1/r$, dipole potential
    $d(\vec{r}) = \cos\theta / r^2$, constant unit function $c(\vec{r}) = 1$, quadrupole potential
    $q(\vec{r}) = (3\cos^2\theta - 1)/(2r^3)$, their $z$-derivatives ($\partial_z m = d$,
    $\partial_z d = 2q$), and the Coulomb kernel $S(\vec{r}_1, \vec{r}_2) = 1/\|\vec{r}_1 - \vec{r}_2\|$.
  - Surface $L^2$ inner product $\langle f | g \rangle = \int_{\vec{r} \in \Omega} f(\vec{r})
    g(\vec{r})\,dA$, compatibility with Mathlib's `MeasureTheory.Lp ℝ 2 (μ.restrict Ω)`, linear
    surface integral operators, concrete Green's reciprocity via Fubini's theorem, and exact 2D
    Euclidean Hausdorff measure dilation scaling ($dA_\Omega = R^2 dA_{\Omega_0}$, $S = R S_0$).
  - Abstract Green's reciprocity theorem $\langle \sigma_1 | S | \sigma_2 \rangle =
    \langle S \sigma_1 | \sigma_2 \rangle$, injectivity of positive-definite $S$, the subspace
    `validPotentials S` ($\mathrm{Im}(S)$) of physical surface potentials, and the symmetric
    positive-definite domain-restricted inverse $S^{-1} : \mathrm{Im}(S) \to F$
    (`potentialToCharge`).
  - Electrostatic self-energy $U = \frac{1}{2}\langle \sigma | S | \sigma \rangle$ and total
    potential energy $U = \frac{1}{2}\langle \sigma | S | \sigma \rangle + \langle m | \sigma \rangle$,
    unique global energy minimization for a grounded conductor ($S\sigma + m = 0$), and the explicit
    induced charge density
    $\sigma = \frac{\langle c | S^{-1} | m \rangle}{\langle c | S^{-1} | c \rangle} S^{-1} c -
    S^{-1} m$ and constrained energy minimization for an isolated neutral conductor
    ($S\sigma + m = \kappa c$, $\langle c | \sigma \rangle = 0$).
- **Section III.A (`subsec:point-charge`) & Appendix B (`app:Scale-Dependence-Fz`)**:
  - The domain-restricted self-adjoint induced-charge operator
    $Q = \frac{S^{-1}|c\rangle\langle c|S^{-1}}{\langle c | S^{-1} | c \rangle} - S^{-1}$ on
    $\mathrm{Im}(S)$, its orthogonal-projection decomposition, negative semi-definiteness
    ($\langle x | Q | x \rangle \le 0$), and null-space characterization ($\ker Q = \mathbb{R} c$).
  - The point-charge repulsion theorem: when $k_1 |m\rangle + k_2 |d\rangle = k_3 |c\rangle$ in
    $\mathrm{Im}(S)$ with $k_1, k_2 > 0$, $c \neq 0$, and $|m\rangle \notin \mathbb{R}|c\rangle$,
    the $z$-component of the force on a unit point charge at the origin satisfies
    $F_z = \langle d | Q | m \rangle = -\frac{k_1}{k_2}\langle m | Q | m \rangle > 0$.
  - The nondimensionalized and single-parameter rescaled surface family $\Omega(k, R)$
    ($k \frac{R}{r} + (1 - k)\left(\frac{R}{r}\right)^2 \cos\theta = 1$), its unique positive radial
    solution $r(\theta) = R\frac{k + \sqrt{k^2 + 4(1 - k)\cos\theta}}{2}$, boundedness $r \le R$
    with unique maximum at the apex $(0, 0, -R)$, hemispherical-bowl limit as $k \to 1^-$,
    non-constancy of $m$ on $\Omega(k, R)$, and the derived $R^{-2}$ force scaling law
    $F_z = -R^{-2}\frac{k}{1 - k}\langle m_0 | Q_0 | m_0 \rangle_0 =
    -R^{-2}\frac{1 - k}{k}\langle d_0 | Q_0 | d_0 \rangle_0$ from $S = R S_0$ and
    $dA_\Omega = R^2 dA_{\Omega_0}$.
- **Section III.B (`subsec:dipole`)**:
  - Point-dipole induced charge $|\sigma\rangle = Q|d\rangle$, surface force integral
    $F_z = \int_{\Omega} \frac{3\cos^2\theta - 1}{r^3}\sigma(\vec{r})\,dA = 2\langle q | \sigma \rangle
    = 2\langle q | Q | d \rangle$, strict dipole repulsion $F_z > 0$ under
    $k_1 |d\rangle + k_2 |q\rangle = k_3 |c\rangle$ ($k_1, k_2 > 0$,
    $|d\rangle \notin \mathbb{R}|c\rangle$), and the derived $R^{-4}$ Casimir force scale
    dependence.
  - The rescaled dipole surface family $\Omega_{\mathrm{dipole}}(k, R)$
    ($k\left(\frac{R}{r}\right)^2\cos\theta + (1 - k)\left(\frac{R}{r}\right)^3
    \frac{3\cos^2\theta - 1}{2} = 1$), boundedness $r \le R$, the critical angle
    $\theta_{\mathrm{crit}} = \arccos(1/\sqrt{3})$, the unique maximum angle
    $\theta_{\mathrm{max}}(k) \in (\theta_{\mathrm{crit}}, \pi/2)$, the exact asymptotic limits
    $\lim_{k \to 1^-} \theta_{\mathrm{max}}(k) = \pi/2$ and
    $\lim_{k \to 0^+} \theta_{\mathrm{max}}(k) = \theta_{\mathrm{crit}}$, the complete angle-form
    root-count trichotomy across $[0, \theta_{\mathrm{crit}}]$,
    $(\theta_{\mathrm{crit}}, \theta_{\mathrm{max}}(k))$, $\theta_{\mathrm{max}}(k)$, and
    $(\theta_{\mathrm{max}}(k), \pi/2)$, and convergence of the inner cap to the origin as
    $\theta \to \theta_{\mathrm{crit}}^+$.
- **Intended-Domain Joint Non-Vacuity**:
  - Concrete non-vacuity on `MeasureTheory.Lp ℝ 2 (μ.restrict (pointChargeSurface k R))` with
    literal restricted potentials and a non-scalar symmetric positive-definite multiplication
    operator, on `dipoleSurface k R` with the regularized off-diagonal Coulomb kernel, on the
    infinite-dimensional Hilbert space $\ell^2(\mathbb{N})$ with a genuinely non-surjective
    symmetric positive-definite operator $S$, and for both the Appendix B ($R^{-2}$) and Section
    III.B Casimir ($R^{-4}$) dilation scaling laws.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2308_11697/Electrostatics.lean` | Section II (`sec:vector-space`) & Appendix A (`app:Invertibility`): 3D Euclidean potentials, $z$-derivatives, surface inner product and integral operators, concrete Green's reciprocity, 2D Hausdorff dilation scaling, domain-restricted $S^{-1}$ on $\mathrm{Im}(S)$, grounded and isolated neutral conductor energy minimization |
| `Papers/arxiv_2308_11697/PointChargeRepulsion.lean` | Section III.A (`subsec:point-charge`) & Appendix B (`app:Scale-Dependence-Fz`): domain-restricted operator $Q$, negative semi-definiteness and null space, point-charge repulsion theorem, rescaled surface family $\Omega(k, R)$ and radial profile $r(\theta)$, derived $R^{-2}$ dilation scale dependence of $F_z$ |
| `Papers/arxiv_2308_11697/DipoleRepulsion.lean` | Section III.B (`subsec:dipole`): dipole force integral and repulsion theorem, derived $R^{-4}$ Casimir dilation scale dependence, dipole surface family $\Omega_{\mathrm{dipole}}(k, R)$, $\theta_{\mathrm{crit}}$ and $\theta_{\mathrm{max}}(k)$, angle-form cubic root-count trichotomy, and asymptotic limits |
| `Papers/arxiv_2308_11697/NonVacuity.lean` | Joint intended-domain non-vacuity witnesses on concrete $L^2(\Omega)$, regularized Coulomb kernel, infinite-dimensional non-surjective $\ell^2(\mathbb{N})$, and dilation scaling |
| `Papers/arxiv_2308_11697/` | Top-level umbrella module re-exporting all submodules |

## Formalization Notes

- **Paper**: Julian J. Dukes, Brian Shotwell, *"A family of repulsive neutral conductor geometries via abstract vector spaces"*, `arXiv:2308.11697v1` (2023).
- **Abstract operator hypotheses on open/capped surfaces**: In Section II (`sec:vector-space`) and Appendix A (`app:Invertibility`), the paper models the single-layer Coulomb operator on an open or capped conducting surface $\Omega \subset \mathbb{R}^3 \setminus \{0\}$ as a symmetric, positive-definite linear operator $S : F \to F$ on an inner-product space and treats the constant, monopole, dipole, and quadrupole potentials $c, m, d, q$ as belonging to the subspace $\mathrm{Im}(S)$ of valid physical potentials. In the formalization, symmetry (`S.IsSymmetric`), positive-definiteness (`IsPosDef S`), and physical-potential membership (`c, m, d, q ∈ validPotentials S`) are retained as explicit abstract operator hypotheses rather than derived for the singular 2D Hausdorff Coulomb integral operator `coulombPotentialOp μHE[2] Ω` on `pointChargeSurface k R` or `dipoleSurface k R`. Concrete symmetry via Fubini's theorem (`surfaceInner_coulombPotentialOp_comm`) and exact $R^2$ / $R$ dilation scaling (`surfaceInner_euclideanHausdorff_dilate`, `coulombPotentialOp_euclideanHausdorff_dilate`) for `μHE[2]` are proved directly in `Electrostatics.lean`, and joint intended-domain non-vacuity of all operator and potential hypotheses is proved in `NonVacuity.lean` on `MeasureTheory.Lp ℝ 2 (μ.restrict (pointChargeSurface k R))`, regularized off-diagonal Coulomb kernels on `dipoleSurface k R`, and a non-surjective positive-definite operator on $\ell^2(\mathbb{N})$.
- **Explicit non-degeneracy and domain guards**:
  - Abstract equilibrium and repulsion statements carry explicit non-degeneracy guards left implicit in prose: `c ≠ 0` (positive surface measure / nonzero constant potential) and linear non-constancy (`∀ α : ℝ, m ≠ α • c` in `pointChargeForceZ_pos` / `pointCharge_equilibrium_and_repulsion`, and `∀ α : ℝ, d ≠ α • c` in `dipoleForceZ_pos` / `dipole_equilibrium_and_repulsion`). On `pointChargeSurface k R` and `dipoleSurface k R` for $k \in (0, 1)$ and $R > 0$, non-constancy of $m$ and $d$ is proved explicitly (`pointChargeSurface_monopole_nonconstant`, `dipoleSurface_dipole_nonconstant`).
  - `tendsto_dipolePeakArg_inv_crit` carries the explicit parameter bounds `0 < k` and `k < 1` matching the $k \in (0, 1)$ dipole-cap family of Section III.B (`Conductor-Repulsion.tex:278-279`).
  - Section III.B (`Conductor-Repulsion.tex:278`) states the single-solution regime for `dipoleSurface` on $\theta \in [0, \theta_{\mathrm{crit}})$; the formalization (`dipoleRadialEq_unique_of_angle_le_crit`) explicitly includes the critical endpoint $\theta = \theta_{\mathrm{crit}}$ where $(3\cos^2\theta_{\mathrm{crit}} - 1)/2 = 0$, completing the partition $[0, \theta_{\mathrm{crit}}] \sqcup (\theta_{\mathrm{crit}}, \theta_{\mathrm{max}}(k)) \sqcup \{\theta_{\mathrm{max}}(k)\} \sqcup (\theta_{\mathrm{max}}(k), \pi/2)$.
- **Source discrepancies / refutations**: None. All compiled mathematical claims in `arXiv:2308.11697v1` hold under the stated hypotheses.
