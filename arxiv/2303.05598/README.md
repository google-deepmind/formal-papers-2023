# Boundary Feedback Control for Hyperbolic Systems

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`)
of Michael Herty and Ferdinand Thein, *Boundary feedback control for hyperbolic systems*
(`arXiv:2303.05598`).

## Formalization Notes

Source: Michael Herty and Ferdinand Thein, *Boundary feedback control for hyperbolic systems*,
`arXiv:2303.05598` (staged source `main.tex`, corresponding to the
published article in *ESAIM: COCV* 30 (2024) 71, DOI `10.1051/cocv/2024062`).

### 1. Third characteristic boundary partition on the unit square (Section 4.1)

- **Source location**: Section 4.1, equation `\eqref{bound_split}`
  and the subsequent boundary-integral sign decomposition (`main.tex`, lines 827–857).
- **Statement in source**: For the two-dimensional linearized symmetrized barotropic Euler system
  on $\Omega = [0, 1] \times [0, 1]$ with horizontal supersonic reference velocity
  $\overline{\mathbf{v}} = (\overline{v}_1, 0)^T$ and $0 < \overline{a} < \overline{v}_1$,
  `\eqref{bound_split}` states
  $$\Gamma_3^- = \emptyset, \qquad \Gamma_3^+ = \partial\Omega,$$
  and the subsequent display marks the third boundary integral
  $$\int_{\partial\Omega} q_3^2 (n_1 \overline{v}_1 + \overline{a}) \exp(\mu(x_1, x_2)) \,\mathrm{d}\mathbf{x}$$
  as nonnegative (`\geq 0`), controlling only the first two characteristic components ($\varphi$ and
  $\psi$).
- **Note**: On the left edge $\{0\} \times (0, 1)$ of $[0, 1]^2$, the outward unit normal is
  $\mathbf{n} = (-1, 0)^T$, so the third eigenvalue from `\eqref{eigvals_euler_sys}` evaluates to
  $$\lambda_3((-1, 0)^T) = -\overline{v}_1 + \overline{a} = \overline{a} - \overline{v}_1 < 0$$
  under the supersonic hypothesis $0 < \overline{a} < \overline{v}_1$. Physically, all three
  characteristic speeds are negative (inflow) on the supersonic inlet $\{0\} \times (0, 1)$. Hence
  $$\Gamma_3^- = \{0\} \times (0, 1) \neq \emptyset, \qquad \Gamma_3^+ = \partial\Omega \setminus (\{0\} \times (0, 1)),$$
  and the third boundary integral over $\partial\Omega$ can be strictly negative when $q_3$ is
  nonzero on $\{0\} \times (0, 1)$.
- **Lean counterexample**:
  - `Papers.arxiv_2303_05598.BarotropicEuler.leftEdge_eigval3_neg` proves
    `eulerEigval v₁ 0 a (-1) 0 2 < 0` for every `a < v₁`.
  - `Papers.arxiv_2303_05598.BarotropicEuler.unitSquare_thirdTerm_neg_counterexample` evaluates the
    four-edge third characteristic integral `unitSquareThirdCharFlux` at the concrete supersonic
    flow `v₁ = 2`, `a = 1`, weight `μ = 0`, and `q₃ = 1` on `{0} × (0, 1)` (zero on the other three
    edges), obtaining `-1 < 0`.
- **Formalized statement**: Introducing a third inflow control $\chi(t, x_2)$ on
  $\Gamma_3^- = \{0\} \times (0, 1)$ and moving the negative inflow contribution
  $(\overline{v}_1 - \overline{a}) \int_0^1 \chi(t, x_2)^2 \exp(\mu(0, x_2)) \,\mathrm{d}x_2$ to
  the left-hand side of the feedback inequality yields nonnegativity of the four-edge boundary flux
  $\mathcal{BC} \ge 0$, formalized in
  `Papers.arxiv_2303_05598.BarotropicEuler.unitSquareBoundaryFlux_nonneg_of_repaired_control`.

## Source & Attribution

- **Title**: Boundary feedback control for hyperbolic systems
- **Authors**: Michael Herty, Ferdinand Thein
- **Copyright**: Copyright © 2023 Michael Herty and Ferdinand Thein (retained under the Creative
  Commons Attribution 4.0 International license)
- **Source**: <https://arxiv.org/abs/2303.05598> (`arXiv:2303.05598v3`; published in *ESAIM: COCV*
  30 (2024) 71, DOI: `10.1051/cocv/2024062`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source work is provided under CC BY 4.0 as-is and without
  warranties of any kind; see Section 5 of the CC BY 4.0 legal code
  (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2303_05598/` and
  `Papers/arxiv_2303_05598/*.lean`), and `README.md` constitute an AI-generated Lean 4
  formalization adapted from the source preprint `arXiv:2303.05598`, translating the mathematical
  definitions, theorems, proofs, and examples into machine-checked Lean 4 code. No endorsement by
  or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization verifies the complete analytical and algebraic framework of the paper under standard
Lean axioms only (no custom axioms or unproven assumptions):

- **Symmetric hyperbolic systems, LMIs, and nonlinear linearization**: directional pencil matrices
  $A^*(\nu) = \sum_{k=1}^d \nu_k A^{(k)}$, orthogonal diagonalization, weighted quadratic-form
  product rule and flux divergence trace identity, equivalence of the control LMI
  $C I + \sum_k m_k A^{(k)} \le 0$ with its normalized form, feasible Lyapunov potentials
  (including Lemma  and linear potentials for constant Jacobians),
  the remainder-matrix combined LMI (Remark ), and first-order Fréchet
  linearization of general nonlinear hyperbolic PDEs around steady states (Section 4).
- **Weighted $L^2$/$H^1$ Lyapunov functionals, Grönwall decay, Gauss–Green, and boundary control**:
  exact identification of `l2Norm` with Mathlib's `eLpNorm` at $p = 2$, two-sided norm equivalence
  for the weighted $L^2$ and $H^1$ Lyapunov functionals, differential Grönwall exponential decay
  and explicit $L^2$ exponential stability constants, differentiation of `lyapunovFn` under the
  integral sign, the exact De Giorgi–Gauss–Green divergence theorem on bounded Lipschitz domains
  $\Omega \subseteq \mathbb{R}^d$, and all boundary feedback control simplifications of Remark
  .
- **Main exponential stabilization theorem**: end-to-end derivation of $L'(t) = -\mathcal{B}(t) +
  \mathcal{I}(t) \le -C_L L(t)$ and both finite-horizon ($[0, T)$) and global ($[0, \infty)$)
  $L^2(\Omega)$ exponential stability for spatially $C^1$ solutions and potentials on general
  bounded Lipschitz domains $\Omega \subseteq \mathbb{R}^d$ (capturing the $C^1$ regularity used in
  the proof from the source's Sobolev-embedding assumption $H^s(\Omega)$, $s \ge 1 + d/2$). Both
  the separate feasible-potential / remainder-bound form (Theorem ) and the
  combined remainder-LMI form (Remark ) are proved, together with a concrete
  non-degenerate witness (`barotropicEuler_disk_main_theorem_witness`) instantiating the global
  theorem on the 2D unit disk for the linearized barotropic Euler system.
- **2D barotropic Euler equations and Appendix A eigenstructure**: conservative fluxes, primitive
  Jacobians, symmetrizing similarity transform, full eigenstructure (characteristic polynomial,
  ordered eigenvalues, orthonormal eigenvectors, orthogonal eigenbasis matrix $T(\nu)$, and forward
  / inverse characteristic transforms), strict diagonal-dominance LMI feasibility and a sharp
  equivalence with supersonic flow ($a < \sqrt{v_1^2 + v_2^2}$), and the unit-square boundary flux
  analysis (including a counterexample and repaired inflow-control theorem for a discrepancy in the
  third characteristic boundary split documented in `## Formalization Notes`).

## Section-to-Module Map

| Paper section | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 2: pencil matrix, LMIs, Lemma  | `Papers/arxiv_2303_05598/HyperbolicSystem.lean` | `pencilMatrix`, `exists_orthogonal_diagonalize_pencilMatrix`, `lmiMatrix_le_zero_iff_normalized`, `isFeasibleLyapunovPotential_of_normalized`, `isFeasibleLyapunovPotential_linear` |
| Section 2–3: Definition `\eqref{def:asymp_stable}`, Lyapunov functionals, Grönwall, Gauss–Green, Remark  | `Papers/arxiv_2303_05598/LyapunovDecay.lean` | `l2Norm_eq_eLpNorm_toReal`, `lyapunovFn`, `lyapunovH1`, `IsExpStableL2`, `gronwall_exp_decay_Ici`, `hasDerivAt_lyapunovFn_of_continuousOn`, `integral_trace_fderiv_eq_reducedBoundary`, `boundaryFeedbackIneq_explicit_control` |
| Section 2–3: Theorem , Remark , intended-domain witness | `Papers/arxiv_2303_05598/MainTheorem.lean` | `lyapunovFn_hasDerivAt_eq_neg_boundary_add_volume`, `main_theorem_finite_horizon`, `main_theorem_global`, `main_theorem_with_remainder_global`, `barotropicEuler_disk_main_theorem_witness` |
| Section 4: general nonlinear linearization (`\eqref{eq:gen_hyp_pde}`–`\eqref{approx:F}`) | `Papers/arxiv_2303_05598/HyperbolicSystem.lean` | `linearizedSource`, `linearizedFluxJacobian`, `hasFDerivAt_nonlinearFlux_at_steadyState`, `isLittleO_linearization_of_steadyState` |
| Section 4.1 & Appendix A: 2D barotropic Euler equations & eigenstructure | `Papers/arxiv_2303_05598/BarotropicEuler.lean` | `symmTransform_mul_primJac1_mul_inv`, `charpoly_eulerPencil_factored`, `eulerTransformMatrix_diag`, `eulerNormalizedLMI_posDef_of_diagDom`, `exists_eulerNormalizedLMI_posDef_iff_supersonic`, `unitSquare_thirdTerm_neg_counterexample`, `unitSquareBoundaryFlux_nonneg_of_repaired_control` |
| Umbrella export | `Papers/arxiv_2303_05598/` | Re-exports all four modules above |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2303_05598'
```
