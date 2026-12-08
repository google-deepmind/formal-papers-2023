# Optimal Ensemble Control of Matter-Wave Splitting in Bose-Einstein Condensates (`arXiv:2309.08807v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Andre Luiz P. de Lima, Andrew K. Harter, Michael J. Martin, and Anatoly Zlotnik, *"Optimal Ensemble Control of Matter-Wave Splitting in Bose-Einstein Condensates"*, `arXiv:2309.08807v2` (2023), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Andre Luiz P. de Lima, Andrew K. Harter, Michael J. Martin, and Anatoly Zlotnik, *"Optimal Ensemble Control of Matter-Wave Splitting in Bose-Einstein Condensates"*, `arXiv:2309.08807v2` (`main.tex`).

### 1. Interleaved Realification Sign Convention (Equations (5) and (12))

- **Source location**: `main.tex`, Section II, Equations (3) and (5) (lines 134–159), and Section IV.B, Equation (12) (lines 262–268).
- **Note**: For $a, \omega_r \in \mathbb{R}$ and a complex coordinate $z = u + i v$ ($u, v \in \mathbb{R}$), multiplying by $-i \omega_r a$ yields
  $$-i \omega_r a (u + i v) = \omega_r a v - i \omega_r a u,$$
  whose action on $[u, v]^T$ is $\omega_r a (-J)$ where $J = \begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}$. Direct interleaved realification of $\dot{C}^+ = -i \omega_r A(\varepsilon, \Omega(t)) C^+$ (Equation (3)) therefore produces $\dot{C}^+_{\mathbb{R}} = \omega_r (A(\varepsilon, \Omega(t)) \otimes (-J)) C^+_{\mathbb{R}}$, whereas Equation (5) writes $\omega_r (A(\varepsilon, \Omega(t)) \otimes J) C^+_{\mathbb{R}}$ (and Equation (12) inherits the $+J$ Kronecker factor).
- **Compiling counterexample**: In `Papers/arxiv_2309_08807/RamanNathEnsemble.lean`:
  - `Papers.arxiv_2309_08807.trueRealMatrix_eq_neg_paperRealMatrix` proves that the direct realification generator `trueRealMatrix` equals `-paperRealMatrix`.
  - `Papers.arxiv_2309_08807.paperRealRHS_disagrees_at_restState`, `Papers.arxiv_2309_08807.exists_becEnsemble_realification_counterexample`, and `Papers.arxiv_2309_08807.exists_becEnsemble_realification_counterexample_nine` prove that for every truncation order $N^+ \ge 1$, $\omega_r > 0$, $\varepsilon \ne 0$, and constant nonzero control $\Omega_0 \ne 0$ (in particular, for the benchmark parameters $N^+ = 9$, $\delta = 0.1$, $\varepsilon = 1$), the global $C^\infty$ unit-norm solution of Equation (3) starting at the stationary rest state $[1, 0, \dots, 0]^T$ fails to satisfy Equation (5) at $t = 0$.
- **Sharp resolution**:
  - `Papers.arxiv_2309_08807.hasDerivAt_realifyState_iff_trueRealRHS` establishes exact equivalence between Equation (3) and the $-J$ realified ODE (`trueRealRHS`).
  - `Papers.arxiv_2309_08807.hasDerivAt_realifyState_conj_iff_paperRealRHS` and `Papers.arxiv_2309_08807.hasDerivAt_vecLegendreMoment_becEnsemble` prove that coordinatewise complex conjugation $C^+ \mapsto \overline{C^+}$ intertwines Equation (3) with Equation (5) (`paperRealRHS`) and with Equation (12) (`becMomentRHS`), fixes the real rest state $[1, 0, \dots, 0]^T$, and preserves the Euclidean modulus of every diffraction level (`Papers.arxiv_2309_08807.norm_coord_eq_of_conjComplexState`).

### 2. Sensitivity Product Index and Quadratic Objective Factor in Algorithm 1

- **Source location**: `main.tex`, Section V.A, Algorithm 1 (lines 313–333).
- **Note**:
  1. Line 9 writes the second block column of the discrete sensitivity matrix $H$ as $A_{N_{\mathrm{steps}}-1} \cdots A_3 B_2$, omitting the final transition factor $A_{N_{\mathrm{steps}}}$. Differentiating the discrete-time composition $m_{N_{\mathrm{steps}}} = F_{N_{\mathrm{steps}}}(\cdots F_2(F_1(m_0, U_1), U_2) \cdots, U_{N_{\mathrm{steps}}})$ with respect to $U_2$ yields $A_{N_{\mathrm{steps}}} \cdots A_3 B_2$.
  2. Lines 10–11 state the quadratic program objective as $\Delta U^T (H^T H + \lambda I) \Delta U + f(m(T))^T H \Delta U$, whereas expanding the Gauss–Newton objective $\lVert f(m(T)) + H \Delta U \rVert_2^2 + \lambda \lVert \Delta U \rVert_2^2$ gives $\lVert f(m(T)) \rVert_2^2 + \Delta U^T (H^T H + \lambda I) \Delta U + 2 f(m(T))^T H \Delta U$, with a factor of $2$ on the linear cross-term.
- **Compiling counterexample & resolution**: In `Papers/arxiv_2309_08807/MomentControl.lean`:
  - `Papers.arxiv_2309_08807.sensitivityOp_apply` and `Papers.arxiv_2309_08807.hasFDerivAt_terminalRollout` establish the exact Fréchet derivative of the discrete rollout `terminalRollout`, showing that the $j$-th column propagates through `stateTransitionProduct A Nsteps (j + 1) ... (B j)` (including $A_{N_{\mathrm{steps}}}$).
  - `Papers.arxiv_2309_08807.gaussNewton_expansion_eq` proves the exact identity $\lVert f_T + H \Delta U \rVert^2 + \lambda \lVert \Delta U \rVert^2 = \lVert f_T \rVert^2 + \mathrm{iterQPObjective}\,H\,\lambda\,(2 f_T)\,\Delta U$.
  - `Papers.arxiv_2309_08807.algorithm1_counterexample` exhibits a two-step system ($N_{\mathrm{steps}} = 2$, $A_1 = 2 I$, $B_0 = 1$, $B_1 = 0$, $f_T = 1$, $\lambda = 1$) where the exact sensitivity action on $e_0$ is $2 \ne 1$ and the unscaled objective `iterQPObjective H 1 1` has minimizer $-1/5$ rather than the Gauss–Newton minimizer $-2/5$.

## Source & Attribution

- **Title**: *Optimal Ensemble Control of Matter-Wave Splitting in Bose-Einstein Condensates*
- **Author(s)**: Andre Luiz P. de Lima, Andrew K. Harter, Michael J. Martin, and Anatoly Zlotnik
- **Copyright**: Copyright © 2023 Andre Luiz P. de Lima, Andrew K. Harter, Michael J. Martin, and Anatoly Zlotnik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08807 (`arXiv:2309.08807v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All mathematical models, dynamical reductions, spectral approximations, optimal control objectives, and iterative quadratic programming constructions in Sections II–V of `arXiv:2309.08807v2` are formalized inside `namespace Papers.arxiv_2309_08807` under standard Lean axioms. Empirical MATLAB simulation runtimes and numerical trajectory plots reported in Section V (Tables I–IV and Figures 2–3) are numerical experiments rather than mathematical theorems and lie outside the formal theorem scope.

### Module Map

| Module | Paper Section | Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_08807/` | Overview | Root umbrella importing all six formalization modules. |
| `Papers/arxiv_2309_08807/RamanNathEnsemble.lean` | Section II | 1D standing-wave Schrödinger PDE (Equation (1)), Bloch plane-wave Fourier equivalence with the coupled Raman-Nath ODEs (Equation (2)), decoupling of antisymmetric standing-wave modes at $k = 0$, finite-level truncation $A(\varepsilon, \Omega)$ (Equations (3)–(4)), quantum $L^2$ norm conservation, and interleaved realification (Equation (5)). |
| `Papers/arxiv_2309_08807/SquarePulseDesign.lean` | Section III | Five-parameter double square-pulse sequence, piecewise-smooth propagator existence and uniqueness (Equation (6)), nominal and ensemble-sampled optimization problems (Equations (7) and (8)), and compact-domain minimizer existence. |
| `Papers/arxiv_2309_08807/SquarePulsePerformance.lean` | Section III, Section V (Equation (15)) | Continuum ensemble error $I_e$ and fidelity $1 - I_e$ (Equation (15)), Riemann-sum convergence of uniform ensemble sample averages, and the analytical two-level ($N^+ = 1$) non-robustness witness. |
| `Papers/arxiv_2309_08807/LegendreBasis.lean` | Section IV.A–IV.B (Equations (9)–(13)) | Separable Hilbert-space moments, orthonormal Legendre polynomials $P_k(\varepsilon)$ on $[-1, 1]$ with Bonnet three-term recurrence (Equation (10)), vector-valued Legendre moments (Equation (11)) with Parseval $L^2([-1, 1]) \simeq \ell^2(\mathbb{N})$ isometry and completeness, and the truncated symmetric tridiagonal Jacobi coupling matrix $\mathcal{C}(N)$ (Equation (13)) with sharp $\ell^2$ operator norm bound $\le 1$. |
| `Papers/arxiv_2309_08807/MomentDynamics.lean` | Section IV.B (Equations (12)–(13)) | Kronecker-structured $N$-mode Legendre moment ODE on $\mathbb{R}^{N \times (N^+ + 1) \times 2}$, skew-symmetry and $L^2$ norm conservation, exact differentiation under the integral sign with boundary closure remainder, and Gronwall / energy-identity spectral truncation error bound. |
| `Papers/arxiv_2309_08807/MomentControl.lean` | Section IV.B (Equation (14)), Section V.A (Algorithm 1) | Undesired diffraction-level Hadamard mask, box amplitude and slew-rate admissible control sets, Parseval / Cauchy–Schwarz continuum fidelity bound (`continuum_error_le_of_momentObjective`), Algorithm 1 zero-order-hold rollout, exact discrete sensitivity operator $H$ (`hasFDerivAt_terminalRollout`), strict convexity and first-order descent of the regularized quadratic program (`existsUnique_minimizer_iterQPObjective`, `lineDeriv_momentObjective_sq_lt_zero`), and compactness of discrete admissible control variations. |
