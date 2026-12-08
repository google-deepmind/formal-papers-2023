# Geometrical Optics of First-Passage Functionals of Random Acceleration (`arXiv:2302.04029v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations below refer to the compiled LaTeX source `M6.tex` of `arXiv:2302.04029v3` (Baruch Meerson, *Geometrical optics of first-passage functionals of random acceleration*, Phys. Rev. E 107, 064122 (2023)). Each discrepancy below is a localized typographic or sign slip whose downstream analytical results ($\alpha_1 = 108/625$, $\alpha_2 = \frac{27}{256}\tanh^4(\pi/2)$, and the transversality condition $\dddot{x}(T)\dot{x}(T) = 0$) remain unaffected.

### 1. Exponent in Eq. (22) (, Sec. III.A, line 221)

- **Printed statement (`arXiv:2302.04029v3`)**:
  $$\alpha_n = \frac{1}{6}\left[\int_0^{T_*} x^n(t)\,dt\right]^3 = \frac{27}{32}\left[\int_0^{T_*} \ddot{x}^2(t)\,dt\right]^4.$$
- **Note**: Using the conservation law with $C = 0$ and integration by parts gives $\int_0^{T_*} \ddot{x}^2(t)\,dt = \frac{2}{3}\int_0^{T_*} x^n(t)\,dt$. Substituting this into $\alpha_n = \frac{1}{4}\left[\int_0^{T_*} x^n(t)\,dt\right]^3 \int_0^{T_*} \ddot{x}^2(t)\,dt$ yields an exponent of $4$, not $3$, on the first integral.
- **Counterexample**: On the paper's $n = 1$ optimal path $x_1(t)$ with $T_* = 2^{3/4}$, $\int_0^{T_*} x_1(t)\,dt = \frac{3}{5}\cdot 2^{3/4}$ and $\alpha_1 = \frac{108}{625} = \frac{1}{6}\left(\frac{3}{5}\cdot 2^{3/4}\right)^4$, whereas $\frac{1}{6}\left(\frac{3}{5}\cdot 2^{3/4}\right)^3 \neq \frac{108}{625}$. Formalized in `Papers.arxiv_2302_04029.erratum_alphanalternatives_n1` (`ErrataCounterexamples.lean`).
- **Formalized statement**:
  $$\alpha_n = \frac{1}{6}\left[\int_0^{T_*} x^n(t)\,dt\right]^4 = \frac{27}{32}\left[\int_0^{T_*} \ddot{x}^2(t)\,dt\right]^4,$$
  proved in `Papers.arxiv_2302_04029.alphaFactor_eq_one_sixth_pow_four` and `Papers.arxiv_2302_04029.alphaFactor_eq_27_div_32_pow_four` (`ConservationAndGeneral.lean`).

### 2. Numerator Exponential in Eq. (32) (, Sec. III.D, lines 300–302)

- **Printed statement (`arXiv:2302.04029v3`)**:
  $$x(t) = \frac{\left(1 - e^{t/T_*}\right)\sin\!\left(\frac{\pi t}{2 T_*}\right) + \left(1 + e^{t/T_*}\right)\cos\!\left(\frac{\pi t}{2 T_*}\right)}{(1 + e^{-\pi}) e^{\frac{\pi t}{2 T_*}}}.$$
- **Note**: The numerator exponentials appear as $e^{t/T_*}$ instead of $e^{\pi(t/T_* - 1)}$. As printed, $x(0) = \frac{2}{1 + e^{-\pi}} \neq 1$ and $x(T_*) = \frac{1 - e}{(1 + e^{-\pi})e^{\pi/2}} \neq 0$, violating the boundary conditions $x(0) = 1$ and $x(T_*) = 0$ in Eq. (13).
- **Counterexample**: Formalized in `Papers.arxiv_2302_04029.erratum_x2t_zero_ne_one` and `Papers.arxiv_2302_04029.erratum_x2t_final_ne_zero` (`ErrataCounterexamples.lean`; see also `printed_x2t_zero_ne_one` in `ExactSolutionN2.lean`).
- **Formalized statement**:
  $$x(t) = \frac{\left(1 - e^{\pi(t/T_* - 1)}\right)\sin\!\left(\frac{\pi t}{2 T_*}\right) + \left(1 + e^{\pi(t/T_* - 1)}\right)\cos\!\left(\frac{\pi t}{2 T_*}\right)}{(1 + e^{-\pi}) e^{\frac{\pi t}{2 T_*}}} = \frac{\sinh\!\left(\frac{\pi}{2} - k_2 t\right)\sin(k_2 t) + \cosh\!\left(\frac{\pi}{2} - k_2 t\right)\cos(k_2 t)}{\cosh(\pi/2)},$$
  where $k_2 = 2^{-1/4}$ and $T_* = 2^{-3/4}\pi$. Proved in `Papers.arxiv_2302_04029.x2_eq_repaired_exp` and verified to be the unique positive solution of the $n = 2$ boundary value problem in `Papers.arxiv_2302_04029.x2_unique` (`ExactSolutionN2.lean`).

### 3. Missing Parentheses in the Denominator of Eq. (34) (, Sec. III.D, lines 317–319)

- **Printed statement (`arXiv:2302.04029v3`)**:
  $$\frac{x(t)}{L} = \frac{\left(e^\pi - e^{\pi\tau}\right)\sin\!\left(\frac{\pi\tau}{2}\right) + \left(e^{\pi\tau} + e^\pi\right)\cos\!\left(\frac{\pi\tau}{2}\right)}{1 + e^\pi e^{\frac{\pi\tau}{2}}}, \qquad \tau = \frac{t}{T_*}.$$
- **Note**: Parentheses around $1 + e^\pi$ in the denominator are omitted. With denominator $1 + e^\pi e^{\pi\tau/2}$, the derivative at $\tau = 0$ is $\frac{\pi}{2(1 + e^\pi)} \neq 0$, violating the initial zero-velocity condition $\dot{x}(0) = 0$ in Eq. (3).
- **Counterexample**: Formalized in `Papers.arxiv_2302_04029.erratum_x2tdim_deriv_zero` (`ErrataCounterexamples.lean`; see also `printed_x2tdim_deriv_zero_ne_zero` in `ExactSolutionN2.lean`).
- **Formalized statement**: Replacing the denominator by $(1 + e^\pi) e^{\frac{\pi\tau}{2}}$ restores exact agreement with the rescaled solution; proved in `Papers.arxiv_2302_04029.x2_eq_repaired_dim_ratio` and `Papers.arxiv_2302_04029.x2Dim_eq_repaired_exp` (`ExactSolutionN2.lean`).

### 4. Sign of the Moving-Endpoint Boundary Term in Eq. (A4) (, Appendix A, line 436)

- **Printed statement (`arXiv:2302.04029v3`)**:
  $$\delta s_\lambda = \int_0^T (x^{(4)} - \lambda n x^{n-1})\,\delta x\,dt + \ddot{x}(T)\,\delta\dot{x}(T) + \left[\frac{\ddot{x}^2(T)}{2} - \lambda x^n(T) - \dddot{x}(T)\dot{x}(T)\right]\delta T.$$
- **Note**: Differentiating the terminal condition $(x + \delta x)(T + \delta T) = 0$ yields $\delta x(T) = -\dot{x}(T)\,\delta T$. Substituting this into the second integration-by-parts boundary term $-\dddot{x}(T)\,\delta x(T)$ gives $+\dddot{x}(T)\dot{x}(T)\,\delta T$, not $-\dddot{x}(T)\dot{x}(T)\,\delta T$. (The resulting stationarity condition $\dddot{x}(T)\dot{x}(T) = 0$ is unaffected by the sign.)
- **Counterexample**: On the paper's $n = 0$ optimal path $x_0(t) = 1 - \frac{3t^2}{2T^2} + \frac{t^3}{2T^3}$ with $\lambda = 0$ and $T > 0$, the unconstrained action $s_0[x_0, T] = \frac{3}{2T^3}$ has derivative $\frac{d s_0}{dT} = -\frac{9}{2T^4} = +\dddot{x}_0(T)\dot{x}_0(T)$, whereas the printed sign yields $-\dddot{x}_0(T)\dot{x}_0(T) = +\frac{9}{2T^4}$. Formalized in `Papers.arxiv_2302_04029.erratum_appendix_A3_sign` (`ErrataCounterexamples.lean`).
- **Formalized statement**: Proved with the $+\dddot{x}(T)\dot{x}(T)\,\tau$ sign in `Papers.arxiv_2302_04029.firstVariation_eq_ibp` (`VariationalDerivation.lean`).

## Source & Attribution

- **Title**: *Geometrical optics of first-passage functionals of random acceleration*
- **Author(s)**: Baruch Meerson
- **Copyright**: Copyright © 2023 Baruch Meerson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04029 (`arXiv:2302.04029v3`); DOI: https://doi.org/10.1103/PhysRevE.107.064122; Phys. Rev. E 107, 064122 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization verifies all analytical results of `arXiv:2302.04029v3` in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

Specifically, the formalization covers:
- The deterministic optimal-fluctuation action functional, first-passage functionals $I_n[x] = \int_0^T x(t)^n\,dt$, exact coordinate and time rescalings, the large-deviation action scaling $S = \alpha_n L^{3n+2}/(DA^3)$, normalization and weak-noise scaling of $P_n(A \mid L)$, and the higher-order $k$-th derivative extensions (Sections II and IV).
- The moving-endpoint first variation of the constrained action functional, derivation of the fourth-order Euler-Lagrange equation $x^{(4)} + n x^{n-1} = 0$, the natural boundary condition $\ddot{x}(T) = 0$, the free-time boundary condition $\dot{x}(T)\dddot{x}(T) = 0$, and the steady-state and Lyapunov energy-dissipation properties of the artificial relaxation PDE (Appendix A and Section III.E).
- The higher-order energy conservation law, vanishing energy constant $C = 0$ for $n > 0$, strict monotonicity chain, universal initial acceleration $\ddot{x}(0) = -\sqrt{2}$, repaired alternative formulas for $\alpha_n$, and the Emden-Fowler reduction $z''(x) = -\frac{3}{2} x^n z^{-5/3}(x)$ (Section III.A and Footnote `[Emden]`).
- Complete exact analytical solutions, uniqueness, exact integrals, dimensional forms, and minimum-versus-maximum branch comparisons (`[minmax]`) for $n = 0$ ($\alpha_0 = 3/4$, including exact propagator minimization and marginal Gaussian integral), $n = 1$ ($\alpha_1 = 108/625$), and $n = 2$ ($\alpha_2 = \frac{27}{256}\tanh^4(\pi/2)$), together with the nonzero initial velocity extensions for ballistic trajectories and $n = 0$ (Sections III.B–III.D and IV).
- Compiling Lean counterexamples and amended statements for four typographic/sign discrepancies in `arXiv:2302.04029v3` (see `## Formalization Notes`).

**Outside formal scope**:
- The heuristic saddle-point / path-integral derivation linking the Langevin stochastic differential equation $\ddot{x}(t) = \sqrt{2D}\xi(t)$ to the white-noise action functional $S[x] = \frac{1}{4D}\int_0^T \ddot{x}^2\,dt$ (the formalization starts from the action functional and the exact propagator formula).
- The numerical Mathematica PDE solutions and plots for $n \ge 3$ in Section III.E (Figures 2–3); the analytical steady-state and Lyapunov energy-decay properties of the relaxation PDE (Eq. `(35)`) are formalized.

## Section-to-Module Map

| Paper section (`M6.tex`) | Lean module | Main formalized content |
|:--- |:--- |:--- |
| Sec. II, Sec. IV (–) | `Papers/arxiv_2302_04029/ActionAndScaling.lean` | Action and first-passage functionals, coordinate/time rescaling, $S = \alpha_n L^{3n+2}/(D A^3)$, scaling distribution normalization, higher-order $k$-th derivative scaling |
| Appendix A | `Papers/arxiv_2302_04029/VariationalDerivation.lean` | Moving-endpoint and interior first variation, repaired Eq. `(A4)`, fundamental lemma of calculus of variations, EL equation, natural & free-time BCs |
| Sec. III.E | `Papers/arxiv_2302_04029/RelaxationPDE.lean` | Artificial relaxation PDE steady-state equivalence and Lyapunov energy decay |
| Sec. III.A, Footnote `[Emden]` | `Papers/arxiv_2302_04029/ConservationAndGeneral.lean` | Conservation law, $C = 0$, strict monotonicity, $\ddot{x}(0) = -\sqrt{2}$, repaired Eq. `(22)` for $\alpha_n$, Emden-Fowler reduction |
| Sec. III.B, Sec. III.C, Sec. IV (–) | `Papers/arxiv_2302_04029/ExactSolutionsN0N1.lean` | Propagator minimization and Gaussian marginal, $n = 0$ and $n = 1$ exact paths, uniqueness, global optimality, $\alpha_0 = 3/4$, $\alpha_1 = 108/625$, `[minmax]` for $n = 1$, nonzero $v_0$ extensions |
| Sec. III.D, Footnote `[minmax]` | `Papers/arxiv_2302_04029/ExactSolutionN2.lean` | Repaired $n = 2$ exact optimal path, uniqueness, exact integrals, $\alpha_2 = \frac{27}{256}\tanh^4(\pi/2)$, dimensional form, `[minmax]` for $n = 2$ |
| Discrepancies in `arXiv:2302.04029v3` | `Papers/arxiv_2302_04029/ErrataCounterexamples.lean` | Compiling counterexamples for the four discrepancies documented in `## Formalization Notes` |
| Umbrella export | `Papers/arxiv_2302_04029/` | Re-exports all modules in `namespace Papers.arxiv_2302_04029` |
