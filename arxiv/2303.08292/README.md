# Box-Constrained $L_1/L_2$ Minimization in Single-View Tomographic Reconstruction

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sean Breckling, Malena I. Español, Victoria Uribe, Chrisitan Bobmara,
Jordan Pillow, and Brandon Baldonado, *Box-Constrained $L_1/L_2$ Minimization in Single-View
Tomographic Reconstruction* (`arXiv:2303.08292v1`, submitted 2023-03-14; compiled source
`ex_article.tex` and `ex_shared.tex`).

## Formalization Notes

Notes on five minor formula, domain, index, and numerical discrepancies in the compiled LaTeX source
`ex_article.tex` (`arXiv:2303.08292v1`, submitted 2023-03-14), together
with formalized counterexamples and amended statements in `Papers.arxiv_2303_08292`.

### 1. Missing Factor of $2$ in the Abel Integral (`\label{eqn::integral_eqn}`, lines 70–72)

- **Source statement**: Equation `\eqref{eqn::integral_eqn}` displays the continuous forward operator as
  $$d(x,y) = A\{u(r,y)\} = \int_{|a(x,y)|}^{\infty} \frac{r\,u(r,y)}{\sqrt{r^2 - a^2(x,y)}}\,dr,$$
  omitting the leading factor of $2$ for the two symmetric half-chords across $z = 0$. By contrast,
  Table 1 (`\label{tab:test_functions}`, lines 242–244) lists $A\{f_1\}(x; \delta) = 2\sqrt{\delta^2 - x^2}$
  for $f_1(r; \delta) = 1$, which corresponds to the full-chord transform $2 \int_{|a|}^\infty \cdots\,dr$.
- **Counterexample witness**: `Papers.arxiv_2303_08292.abelHalfTransform_abelKernel₁_ne`
  (`AbelTransform.lean`) proves that for $\delta = 1$ and $x = 0$, the literal half-ray integral
  evaluates to `1` (`abelHalfTransform_abelKernel₁_zero_one`), so
  `abelHalfTransform (abelKernel₁ 1) 0 ≠ 2 * Real.sqrt (1 ^ 2 - 0 ^ 2)`.
- **Formalization**: Both operators are formalized (`abelHalfTransform` for literal
  `\eqref{eqn::integral_eqn}` and `abelTransform` with the factor of $2$), and the full-chord
  identities are proved in `abelTransform_abelKernel₁`, `abelTransform_abelKernel₂`,
  `abelTransform_abelKernel₃`, and `abelTransform_comp_sq_eq_abelRadonProjection`.

### 2. Signed-Coordinate Domain Condition in Table 1 (`\label{tab:test_functions}`, line 240)

- **Source statement**: Table 1 (`\label{tab:test_functions}`, line 240) states the closed-form
  formulas for $A\{f_k\}(x; \delta)$ under the condition $x \le \delta$, implicitly assuming $x \ge 0$.
  For $x < -\delta$, the chord misses the support disk $\{r \le \delta\}$ so $A\{f_k\}(x; \delta) = 0$,
  whereas the displayed expressions $\frac{\pi}{2}(\delta^2 - x^2)$ and $\frac{3\pi}{8}(\delta^2 - x^2)^2$
  are nonzero for $x < -\delta$.
- **Formalization**: In `AbelTransform.lean`, the Table 1 closed-form theorems
  `abelTransform_abelKernel₁`, `abelTransform_abelKernel₂`, and `abelTransform_abelKernel₃` are
  stated over the symmetric chord-intersection interval $|x| \le \delta$, paired with vanishing
  lemmas for $\delta < |x|$.

### 3. Pseudocode Index Notation in Algorithms 1 and 2 (`\label{alg:box}`, lines 169 & 191; `\label{alg:boxtv}`, line 224)

- **Source statement**:
  1. In Algorithm 1 (`\label{alg:box}`, line 169), the inner $u_{j+1}$-update writes
     $\rho_3(v^{(k)} - e^{(k)})$ inside the inner $j$-loop where $v_{j+1}$ and $e_{j+1}$ are updated
     at lines 171–173.
  2. In Algorithm 1 (line 191), $D^{(k)}$ is written using $\|\nabla u^{(k+1)} + \mathbf{b}_2^{(k+1)}\|_2^3$
     before line 178 updates $\mathbf{b}_2^{(k+1)}$ from $\mathbf{b}_2^{(k)} + \nabla u^{(k+1)} - \mathbf{h}^{(k+1)}$.
  3. In Algorithm 2 (`\label{alg:boxtv}`, line 224), the return line writes $u^* = u^{(k)}$ for a
     single loop indexed by $j$.
- **Formalization**: In `AdmmAlgorithms.lean` and `AugLagDescent.lean`, `l1L2InnerStep` uses the
  current inner iterates $v_j - e_j$ (recovering outer KKT optimality at inner fixed points in
  `isOuterSubproblemOptimal_of_l1L2InnerStep_eq_self`), `alg1ParamD` evaluates
  $\|\nabla u^{(k+1)} + \mathbf{b}_2^{(k)}\|_2^3$ matching line 177 (yielding exact cubic optimality
  in `isMinOn_hSubproblem_of_isAlg1HUpdate` and `rho2_smul_b2_eq_of_isAlg1HUpdate`), and `tvAdmmStep`
  updates and returns the $j$-indexed iterate (`isMinOn_tvObj_of_tvAdmmStep_eq_self`).

### 4. Synthetic Ground-Truth Index Count and Negative Radius (`\label{eqn:trueu}`, lines 230, 254, 258–259)

- **Source statement**: Equation `\eqref{eqn:trueu}` (line 254) sums $\alpha_i f_k(r; \delta(y; \nu_i))$
  up to $i = 12$, whereas the displayed lists $\alpha$ and $\nu$ (lines 258–259) each contain $10$
  elements. In addition, $\nu_1 = -1.25 < 0$ despite line 230 prescribing $\nu > 0$ so that
  $\delta(y, \nu) = \nu \sin(\arccos(y/\nu)) \ge 0$.
- **Counterexample witnesses**: `Papers.arxiv_2303_08292.syntheticAlpha_card_lt_twelve`
  (`Fintype.card (Fin 10) < 12`), `Papers.arxiv_2303_08292.syntheticNu_neg_witness`
  (`syntheticNu 0 = -1.25 ∧ syntheticNu 0 < 0`), `sphereCrossRadius_neg_lt_zero`, and
  `abelKernel₁_sphereCrossRadius_eq_zero_of_neg` (`MetricsAndSynthetic.lean`).
- **Formalization**: `syntheticAlpha` and `syntheticNu` are indexed by `Fin 10`, and
  `syntheticSphereProfile`, `syntheticTarget`, and `abelTransform_syntheticTarget` use
  `syntheticAbsNu i = |syntheticNu i| > 0`.

### 5. SEALab Apparent Magnification Arithmetic (Section 3.2, line 319)

- **Source statement**: Section 3.2 (line 319) specifies an origin-to-detector distance
  $|z_D| = 70.3\,\mathrm{cm}$ and origin-to-source distance $|z_S| = 59.2\,\mathrm{cm}$, and reports an
  apparent magnification of $1.1875$. Under the magnification definition
  $\xi = (|z_D| + |z_S|) / |z_S|$ in Section 2.1 (line 141), these distances yield
  $\xi = (70.3 + 59.2) / 59.2 = 35/16 = 2.1875$, whereas $19/16 = 1.1875$ equals $|z_D| / |z_S|$
  (equivalently $\xi$ when the source-to-detector distance is $70.3\,\mathrm{cm}$ and $|z_D| = 11.1\,\mathrm{cm}$).
- **Counterexample and amended theorems**: `Papers.arxiv_2303_08292.sealabGeometry_magnification`
  (`sealabGeometry.magnification = 2.1875`), `Papers.arxiv_2303_08292.sealabGeometry_magnification_ne`
  (`sealabGeometry.magnification ≠ 1.1875`), and `Papers.arxiv_2303_08292.sealabSDDGeometry_magnification`
  (`sealabSDDGeometry.magnification = 1.1875`) in `AbelTransform.lean`.

## Source & Attribution

- **Title**: *Box-Constrained $L_1/L_2$ Minimization in Single-View Tomographic Reconstruction*
- **Author(s)**: Sean Breckling, Malena I. Español, Victoria Uribe, Chrisitan Bobmara, Jordan Pillow, Brandon Baldonado
- **Copyright**: Copyright © 2023 Sean Breckling, Malena I. Español, Victoria Uribe, Chrisitan Bobmara, Jordan Pillow, Brandon Baldonado (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08292 (`arXiv:2303.08292v1`, `arXiv:2303.08292v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Scope

All analytical definitions, continuous and discrete forward projection operators, discrete
differential operators, variational objectives, Alternating Direction Method of Multipliers (ADMM)
updates and subproblem optimality properties, global subsequential convergence theorems, synthetic
radial test functions and closed-form Abel transforms, and image quality metrics in Sections 1–3 of
`ex_article.tex` are formalized and proved **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`):

- **Continuous and discrete forward models (`AbelTransform.lean`, `MetricsAndSynthetic.lean`)**:
  the continuous Abel integral transform, equivalence with the planar
  Radon projection of radially symmetric densities, closed-form Abel transforms for the three
  radial basis functions in Table 1, spherical cross-section radius
  identity $\nu \sin(\arccos(y/\nu)) = \sqrt{\nu^2 - y^2}$, 3D cone-beam photon ray geometry, minimum ray-to-symmetry-axis distance $a(x,y)$,
  ray-annulus intersection length matrices (`coneBeamMatrix`), and the parallel-beam onion-peeling
  matrix (`parallelOnionMatrix`) with trivial kernel $\mathrm{Null}(A) = \{0\}$.
- **Discrete 2D operators and variational objectives (`DiscreteOperators.lean`)**: forward-difference
  gradient $\nabla = (\nabla_r, \nabla_y)$ with reflecting (Neumann) boundary conditions, adjoint
  $\nabla^T$, discrete Laplacian $\triangle = -\nabla^T \nabla$, box constraint $[\alpha, \beta]^{nm}$
  projection and Fréchet normal cone characterization, soft-thresholding shrinkage
  $\mathbf{shrink}(\mathbf{x}, \mu)$, and the box-constrained TV and
  $L_1/L_2$ objective functionals.
- **ADMM algorithms and convergence (`AdmmAlgorithms.lean`, `AugLagDescent.lean`,
  `Convergence.lean`)**: symmetric positive-definite inner linear systems, inner and outer updates
  of Algorithm 1, Cardano cubic root scaling $\tau^{(k)}$ and global optimality
  of the $\mathbf{h}$-subproblem, Algorithm 2 fixed-point optimality,
  uniform quadratic coercivity under $\mathrm{Null}(\nabla) \cap \mathrm{Null}(A) = \{0\}$,
  augmented Lagrangian Lyapunov descent, global subsequential convergence (`Theorem 2.1`,
  `convergence_boxL1L2Admm`) and its parallel-beam specialization
  (`convergence_boxL1L2Admm_parallelOnion`), and a non-vacuous $2 \times 2$ trajectory witness
  (`exists_boxL1L2OuterSeq_parallelOnion_witness`).
- **Synthetic targets and reconstruction metrics (`MetricsAndSynthetic.lean`)**: the synthetic
  ground-truth density and its closed-form Abel transform, together with RMSE,
  blockwise SSIM, and thresholded Contrast-to-Noise Ratio (CNR).

Empirical Python/SciPy numerical reconstruction experiments and experimental SEALab radiograph plots
in Section 3 are outside the formalized analytical scope. Five formula, index, and parameter
discrepancies identified in the compiled source are documented with counterexamples and repaired
results in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2303_08292/`](Papers/arxiv_2303_08292/): Root umbrella module re-exporting all six formalization modules.
- [`Papers/arxiv_2303_08292/AbelTransform.lean`](Papers/arxiv_2303_08292/AbelTransform.lean): Sections 1, 2.1, 2.2, 3.1, and 3.2 — continuous half-ray and full-chord Abel transforms, bridge to `MeasureTheory.abelRadonProjection`, Table 1 closed forms, spherical cross-section identity, 3D cone-beam geometry, and parallel-beam onion-peeling matrix with trivial kernel.
- [`Papers/arxiv_2303_08292/DiscreteOperators.lean`](Papers/arxiv_2303_08292/DiscreteOperators.lean): Section 2 — 2D forward-difference gradient with reflecting boundary conditions, adjoint, discrete Laplacian $\triangle = -\nabla^T \nabla$, box projection and Fréchet normal cone, soft-thresholding shrinkage, and TV and $L_1/L_2$ variational objectives.
- [`Papers/arxiv_2303_08292/AdmmAlgorithms.lean`](Papers/arxiv_2303_08292/AdmmAlgorithms.lean): Sections 2.2 and 3 — inner ADMM linear systems, Algorithm 1 inner and outer updates, Cardano cubic root scaling $\tau^{(k)}$ and global $\mathbf{h}$-subproblem optimality, and Algorithm 2 fixed-point optimality.
- [`Papers/arxiv_2303_08292/AugLagDescent.lean`](Papers/arxiv_2303_08292/AugLagDescent.lean): Section 2.2 — uniform quadratic coercivity under $\ker A \cap \ker \nabla = \{0\}$, outer KKT optimality bridge from inner ADMM fixed points, augmented Lagrangian Lyapunov function, block descent bounds, and residual summability.
- [`Papers/arxiv_2303_08292/Convergence.lean`](Papers/arxiv_2303_08292/Convergence.lean): Section 2.2 — `Theorem 2.1` global subsequential convergence (`convergence_boxL1L2Admm`), parallel-beam specialization (`convergence_boxL1L2Admm_parallelOnion`), and concrete $2 \times 2$ intended-domain witness (`exists_boxL1L2OuterSeq_parallelOnion_witness`).
- [`Papers/arxiv_2303_08292/MetricsAndSynthetic.lean`](Papers/arxiv_2303_08292/MetricsAndSynthetic.lean): Sections 1, 2.1, 3.1, and 3.2 — 3D photon-ray minimum axis distance $a(x,y)$, synthetic target and closed-form Abel transform, index/sign discrepancy witnesses, and RMSE, SSIM, and CNR metrics.
