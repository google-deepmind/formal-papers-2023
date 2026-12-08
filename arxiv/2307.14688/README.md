# Formalization of `arXiv:2307.14688v1` (Helanow & Ahlkrona, 2023)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Theoretical results on a block preconditioner used in ice-sheet modeling: eigenvalue bounds for singular power-law fluids*
- **Author(s)**: Christian Helanow, Josefin Ahlkrona
- **Copyright**: Copyright © 2023 Christian Helanow, Josefin Ahlkrona (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14688 (`arXiv:2307.14688v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Scope

This formalization translates the mathematical definitions, lemmas, propositions, remarks, and analytical formula specializations of Christian Helanow and Josefin Ahlkrona, *"Theoretical results on a block preconditioner used in ice-sheet modeling: eigenvalue bounds for singular power-law fluids"* (`arXiv:2307.14688v1`, `HelanowAhlkrona2023.tex`) into Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All declarations live in `namespace Papers.arxiv_2307_14688` and are built directly on canonical Sobolev spaces (`TauCeti.PDE.SobolevH1Vec`, `TauCeti.PDE.SobolevH10Vec`, `TauCeti.PDE.l2ZeroMeanSubmodule`, `TauCeti.PDE.velocityGradForm`) and finite-element saddle-point / algebraic inf–sup structures (`Matrix.schurComplement1`, `Matrix.algInfSup`, `Matrix.galerkinStiffness`). Empirical FEniCS/SLEPc/GMRES numerical PDE experiments, mesh generation, and plots in Sections 5–6 and Appendix A (including the mixed slip/stress-free/no-slip boundary conditions noted in Remark 1 and Section 5.1.2, and the Section 5.1.1 regularity thresholds $a > 1, b > -1 + 2/p$) are outside the deductive theorem statements, whereas all analytical claims—including Proposition 1, Lemmas 1–2, Section 3 Bingham–power-law comparison bounds (equations (18)–(19)), Remarks 1–3 (Glen's flow law scaling, $\varepsilon$-independence of $c_0$, and $\varepsilon$-dependence/Picard–Newton comparisons), the continuous-to-Galerkin linearized saddle-point equivalence, the Section 4.1 Qin–Malkus variational generalized eigenproblem equivalence, the Figure 3–4 parameter specializations, and the Section 5.1.1 manufactured-solution divergence analysis—are formally proved. Three source discrepancies in `arXiv:2307.14688v1` (the missing $1/\nu_0$ factor in Proposition 1(i)'s lower bound, the sign-inverted exponent $(p - 2)/2$ in the Figure 3 caption, and the coordinate transposition in equation (22)) are repaired in the proved statements and accompanied by explicit Lean 4 counterexamples recorded in [Formalization Notes](#formalization-notes).

---

## Module Map

* [`Papers/arxiv_2307_14688/`](Papers/arxiv_2307_14688/): Root umbrella importing all nine submodules below.
* [`Papers/arxiv_2307_14688/StrainInequalities.lean`](Papers/arxiv_2307_14688/StrainInequalities.lean): Frobenius strain contraction, symmetric strain tensor $Du = \frac{1}{2}(\nabla u + \nabla u^\top)$, second invariant $D_{\mathrm{II}} = \frac{1}{2}|Du|^2$ (Remark 1), $L^\infty$ strain regularity `HasBoundedStrain` (Assumption 1), weighted $L^2(\Omega)$ inner-product inequalities, Korn identity $2\|Dv\|^2 = \|\nabla v\|^2 + \|\nabla \cdot v\|^2$ on $H^1_0(\Omega; \mathbb{R}^d)$, Lemma 1 ($\|\nabla \cdot v\| \leq \|Dv\| \leq \|\nabla v\|$ and $\|\nu_k^{1/2} \nabla \cdot v\|^2 \leq d \|\nu_k^{1/2} Dv\|^2$), and a radial counterexample showing $\|\nabla \cdot v\| \leq \|Dv\|$ fails on $H^1 \setminus H^1_0$.
* [`Papers/arxiv_2307_14688/PowerLawViscosity.lean`](Papers/arxiv_2307_14688/PowerLawViscosity.lean): Regularized power-law viscosity $\nu(Du) = \nu_0 (\varepsilon^2 + |Du|^2)^{(p-2)/2}$, maximum viscosity $\nu_{\max} = \nu_0 \varepsilon^{p-2}$, positive lower bound under `HasBoundedStrain`, vanishing infimum as $|Du| \to \infty$ for $p < 2$, viscous stress tensor $S(u)$, Glen's flow law scaling (Remark 1), regularized Bingham comparison viscosity, weak $p$-Stokes formulation on $L^2(\Omega; \mathbb{R}^d)$ with compatibility $\nabla \cdot \mathbf{u}_g \in L^2_0(\Omega)$, Picard ($\gamma = 0$) and Newton ($\gamma = 1$) linearization, exact Gâteaux derivative $\frac{d}{dt}\big|_{t=0} a(u^k + t\delta u)(v) = a'(u^k)(\delta u, v)$ via dominated convergence, fixed-point equivalence between $(\delta u, \delta \pi) = (0, 0)$ and weak solutions, weak solenoidal update theorems, and Lemma 2 two-sided coercivity/boundedness inequalities.
* [`Papers/arxiv_2307_14688/SchurPreconditioner.lean`](Papers/arxiv_2307_14688/SchurPreconditioner.lean): Discrete block saddle-point system, ideal left and right block preconditioners $P_L, P_R$, algebraic inverse factorization $P_L^{-1} \mathcal{A}$ and spectrum $\{1\} \cup \sigma(\tilde{S}^{-1} S)$, variational supremum characterization of $q^\top S q$, Schur-complement comparison and `Matrix.algInfSup` lower bounds, realness and spectral enclosure of generalized eigenvalues $S q = \lambda \tilde{S} q$, and the Qin–Malkus variational generalized eigenproblem characterization $\sqrt{\lambda_{\min}} = c_{\mathrm{inf\text{-}sup}}$.
* [`Papers/arxiv_2307_14688/MixedDiskElement.lean`](Papers/arxiv_2307_14688/MixedDiskElement.lean): Concrete two-dimensional conforming mixed finite-element pair $(V_h, Q_h) \subset H^1_0(B(0, 1); \mathbb{R}^2) \times L^2_0(B(0, 1))$ ($\dim V_h = 3$, $\dim Q_h = 2$) with explicit Gaussian-quadrature-free radial bubble integrals, full row rank of the discrete divergence matrix $B$, non-constant strain-rate witness `diskVelWitness`, and classical Fréchet divergence analysis of the Belenki et al. (2012) manufactured velocity field (Section 5.1.1).
* [`Papers/arxiv_2307_14688/GalerkinInfSup.lean`](Papers/arxiv_2307_14688/GalerkinInfSup.lean): Conforming Galerkin bilinear forms and matrices ($A$, $B$, $M$, $M_\nu$, $S$) reusing `TauCeti.PDE.velocityGradForm`, positive definiteness, invertibility of the saddle-point system and block preconditioners, basis-independent discrete inf–sup constants $c_0$ and $c_\nu$, equivalence with `Matrix.algInfSup`, and Section 4.1 Qin–Malkus variational eigenproblem theorems.
* [`Papers/arxiv_2307_14688/LinearizedGalerkin.lean`](Papers/arxiv_2307_14688/LinearizedGalerkin.lean): Equivalence between the continuous linearized $p$-Stokes step (`IsLinearizedPowerLawStokesStep`) restricted to conforming finite-element subspaces `(span φ, span ψ)` and the discrete saddle-point matrix system `[[A, Bᵀ], [B, 0]] [du; dpi] = [F; G]`, solenoidal reduction `G = 0`, and unique discrete solvability.
* [`Papers/arxiv_2307_14688/BinghamBounds.lean`](Papers/arxiv_2307_14688/BinghamBounds.lean): Regularized Bingham–power-law viscous forms $a_B$, $a'_B$, exact Gâteaux derivative, coercivity down to the Bingham plasticity threshold $p = 1, \gamma = 1$, and exact Section 3 comparison eigenvalue enclosures (equations (18)–(19)) for $M^{-1} S_B$ ($c_0^2 / \nu_{B,\max} \leq \lambda \leq 1 / \nu_{\min}$) and $M_{\nu_B}^{-1} S_B$ ($c_B^2 \leq \lambda \leq d$ for Picard and $c_B^2 \leq \lambda \leq \nu_{B,\max} / \nu_{\min}$ for Newton).
* [`Papers/arxiv_2307_14688/Proposition1Bounds.lean`](Papers/arxiv_2307_14688/Proposition1Bounds.lean): Main two-sided eigenvalue and condition-number bounds of Proposition 1 (`prop1_M_eigenvalue_bounds` and `prop1_Mnu_eigenvalue_bounds`), Figure 3–4 specializations for $\gamma = 1, p = 4/3$ ($d = 2$), and Remark 3 $\varepsilon$-monotonicity, $\varepsilon \to 0^+$ limit, $\varepsilon$-independence, and Picard-vs-Newton upper-bound theorems.
* [`Papers/arxiv_2307_14688/EigenvalueBounds.lean`](Papers/arxiv_2307_14688/EigenvalueBounds.lean): Joint non-vacuity of all Proposition 1 and Section 3 Bingham hypotheses on `(diskVelSubmodule, diskPressSubmodule)` with non-constant strain-rate witness `diskVelWitness`, together with compiling counterexamples to the unscaled lower bound of Proposition 1(i) and the sign-inverted exponent in the Figure 3 caption.
* [Formalization Notes](#formalization-notes): Detailed mathematical record of three discrepancies in `arXiv:2307.14688v1` (the missing $1/\nu_0$ factor in Proposition 1(i)'s lower bound, the sign-inverted exponent $(p - 2)/2$ in the Figure 3 caption, and the coordinate-transposition typo in equation (22)), together with compiling counterexamples and repaired theorems.

## Formalization Notes

This section records mathematical discrepancies identified in `arXiv:2307.14688v1` (`HelanowAhlkrona2023.tex`) during formalization in Lean 4, together with explicit counterexamples and the repaired statements proved in `Papers/arxiv_2307_14688/`.

---

### 1. Missing factor $1 / \nu_0$ in the lower eigenvalue bound of Proposition 1(i)

* **Source location**: `arXiv:2307.14688v1` (`HelanowAhlkrona2023.tex`), Section 4, Proposition 1(i) (line 410), its proof (line 453), and the Figure 3 caption (line 631).
* **Statement in `arXiv:2307.14688v1`**: For the classical pressure-mass Schur preconditioner $\tilde{S} = M$, the paper states
  $$c_0^2 \varepsilon^{2 - p} \leq \lambda \leq \frac{(\varepsilon^2 + \|\mathbf{Du}_h^k\|_\infty^2)^{\frac{2 - p}{2}}}{\nu_0 (1 + \gamma(p - 2))},$$
  deriving the lower bound on line 453 via
  $$\sup_{\mathbf{v}_h \in V_h} \frac{(\nabla \cdot \mathbf{v}_h, q_h)^2}{\nu_{\max} \|\nabla \mathbf{v}_h\|^2} \geq \frac{c_0^2}{\varepsilon^{p - 2}} \langle M q, q \rangle.$$
* **Why the printed lower bound does not hold**: By Lemma 2(ii) (Section 4, line 374), the maximum regularized viscosity is $\nu_{\max} = \nu(0) = \nu_0 \varepsilon^{p - 2}$, which carries a factor of $\nu_0 > 0$. Dividing by $\nu_{\max}$ therefore yields
  $$\frac{c_0^2}{\nu_{\max}} = \frac{c_0^2}{\nu_0} \varepsilon^{2 - p},$$
  not $c_0^2 \varepsilon^{2 - p}$. Because the Schur complement $S = B A^{-1} B^\top$ scales homogeneously as $\nu_0^{-1}$ while $M$, $c_0$, $\varepsilon$, and $p$ are independent of $\nu_0$, the unscaled inequality $c_0^2 \varepsilon^{2 - p} \leq \lambda$ fails whenever $\nu_0 > 1$ (including physical ice-sheet viscosities $\nu_0 \sim 10^6\text{--}10^8\,\mathrm{Pa}\cdot\mathrm{s}^{1/3}$).
* **Counterexample and formal repair (`Papers/arxiv_2307_14688/EigenvalueBounds.lean` and `Papers/arxiv_2307_14688/Proposition1Bounds.lean`)**:
  * Theorem `Papers.arxiv_2307_14688.exists_counterexample_unrepaired_prop1_M_lowerBound` (`EigenvalueBounds.lean`) constructs a concrete two-dimensional conforming mixed finite-element space `(diskVelSubmodule, diskPressSubmodule)` on the open unit disk $B(0, 1) \subset \mathbb{R}^2$ (`MixedDiskElement.lean`) with $p = 4/3$, $\gamma = 1$, $\varepsilon = 1/2$, $\nu_0 = 2 > 1$, and $\mathbf{u}^k = 0$, and proves that $c_0 > 0$ while the smallest eigenvalue $\lambda_{\min}$ of $M^{-1} S$ satisfies $\lambda_{\min} < c_0^2 \varepsilon^{2 - p}$.
  * Theorem `Papers.arxiv_2307_14688.prop1_M_eigenvalue_bounds` (and quadratic-form enclosure `prop1_M_schur_quadForm_bounds`, `Proposition1Bounds.lean`) proves the corrected lower and upper eigenvalue bounds
    $$\frac{c_0^2}{\nu_0} \varepsilon^{2 - p} \leq \lambda \leq \frac{(\varepsilon^2 + \|\mathbf{Du}_h^k\|_{L^\infty}^2)^{\frac{2 - p}{2}}}{\nu_0 (1 + \gamma(p - 2))}.$$

---

### 2. Sign-inverted exponent `(p - 2) / 2` in the Figure 3 caption upper bound

* **Source location**: `arXiv:2307.14688v1` (`HelanowAhlkrona2023.tex`), Section 5.2, Figure 3 caption (lines 631--635).
* **Statement in `arXiv:2307.14688v1`**: Specializing Proposition 1(i) (Section 4, line 410) to Newton linearization ($\gamma = 1$) and $p = 4/3$, the caption writes the upper bound as
  $$\lambda \leq \frac{3}{\nu_0} (\varepsilon^2 + \|\mathbf{Du}_h^k\|_\infty^2)^{\frac{p - 2}{2}},$$
  while the plotted red dashed curves in `Fig3a.pdf`--`Fig3d.pdf` use the positive exponent $(2 - p)/2 = 1/3$ from Proposition 1(i) (Section 4, line 410).
* **Why the printed caption upper bound does not hold**: For $p = 4/3 < 2$, $(p - 2)/2 = -1/3 < 0$, so at $\mathbf{u}^k = 0$ and $\nu_0 = 1$ the printed caption formula simplifies to $3 \varepsilon^{-2/3} \leq 3$ for $\varepsilon \geq 1$, whereas every eigenvalue satisfies $\lambda \geq (c_0^2 / \nu_0) \varepsilon^{2 - p} = c_0^2 \varepsilon^{2/3} \to \infty$ as $\varepsilon \to \infty$.
* **Counterexample and formal repair (`Papers/arxiv_2307_14688/EigenvalueBounds.lean` and `Papers/arxiv_2307_14688/Proposition1Bounds.lean`)**:
  * Theorem `Papers.arxiv_2307_14688.exists_counterexample_fig3_caption_exponent` (`EigenvalueBounds.lean`) exhibits $\varepsilon = \max(1, 8 / c_0^3) > 0$ on `(diskVelSubmodule, diskPressSubmodule)` over $B(0, 1) \subset \mathbb{R}^2$ at $\mathbf{u}^k = 0$, $\nu_0 = 1$, $\gamma = 1$, $p = 4/3$, and proves that an eigenvalue $\lambda$ of $M^{-1} S$ satisfies $(3 / \nu_0)(\varepsilon^2 + \|\mathbf{Du}^k\|_{L^\infty}^2)^{(p - 2)/2} < \lambda$.
  * Theorem `Papers.arxiv_2307_14688.prop1_M_newton_glen_eigenvalue_bounds` (`Proposition1Bounds.lean`) proves the intended upper bound $(3 / \nu_0)(\varepsilon^2 + \|\mathbf{Du}^k\|_{L^\infty}^2)^{(2 - p)/2}$.

---

### 3. Sign/coordinate transposition typo in the manufactured velocity field of equation (22)

* **Source location**: `arXiv:2307.14688v1` (`HelanowAhlkrona2023.tex`), Section 5.1.1, equation (22) (line 522).
* **Statement in `arXiv:2307.14688v1`**: To prescribe an incompressible ($p$-Stokes, $\nabla \cdot \mathbf{u} = 0$) manufactured solution on $(-1, 1) \times (-1, 1)$ following Belenki et al. (2012) with $a = 1 + \delta$, $\delta = 0.01$, the paper writes
  $$\mathbf{u} = |(x, y)|^{a - 1}(x, -y)^\top, \quad \pi = |(x, y)|^b.$$
* **Why the printed formula is not divergence-free**: For $\mathbf{u}(x, y) = |(x, y)|^{a - 1}(x, -y)^\top$, differentiating away from the origin gives
  $$\nabla \cdot \mathbf{u}(x, y) = \partial_x\bigl(r^{a - 1} x\bigr) + \partial_y\bigl(-r^{a - 1} y\bigr) = (a - 1) r^{a - 3} (x^2 - y^2),$$
  which is nonzero whenever $a \neq 1$ and $|x| \neq |y|$ (in particular at $a = 1.01$ and $(x, y) = (1/2, 0) \in (-1, 1)^2$). The divergence-free rotational field of Belenki et al. (2012) has the coordinates transposed: $\mathbf{u}_{\mathrm{rot}}(x, y) = |(x, y)|^{a - 1}(y, -x)^\top$.
* **Counterexample and formal repair (`Papers/arxiv_2307_14688/MixedDiskElement.lean`)**:
  * Theorems `Papers.arxiv_2307_14688.trace_fderiv_belenkiVelocity` and `Papers.arxiv_2307_14688.exists_mem_belenkiSquare_trace_fderiv_belenkiVelocity_ne_zero` compute the exact Fréchet derivative trace $\mathrm{tr}(D\mathbf{u}(x, y)) = (a - 1)\|(x, y)\|^{a - 3}(x_0^2 - x_1^2)$ and prove that for every $a \neq 1$ there exists a nonzero point $x \in (-1, 1)^2$ where $\mathrm{tr}(D\mathbf{u}(x)) \neq 0$.
  * Definition `Papers.arxiv_2307_14688.belenkiRotationalVelocity` and theorem `Papers.arxiv_2307_14688.trace_fderiv_belenkiRotationalVelocity` formalize $\mathbf{u}_{\mathrm{rot}}(x, y) = \|(x, y)\|^{a - 1}(y, -x)^\top$ and prove $\mathrm{tr}(D\mathbf{u}_{\mathrm{rot}}(x)) = 0$ for all $x \neq 0$ and all $a \in \mathbb{R}$.
