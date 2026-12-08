# Galerkin-Bernstein Approximations of the System of Time Dependent Nonlinear Parabolic PDEs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (under standard Lean axioms `propext`, `Classical.choice`, `Quot.sound`,
with zero `sorry`s and zero custom axioms) of the analytical formulation, Galerkin discretization,
backward-difference and Picard iteration theory, and test-problem structure of `arXiv:2307.04581`.

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing
`main.tex` (`arXiv:2307.04581`, dated 2023-07-10; Hazrat Ali,
Nilormy Gupta Trisha, and Md. Shafiqul Islam, *Galerkin-Bernstein Approximations of the System
of Time Dependent Nonlinear Parabolic PDEs*). Each substantive discrepancy below is accompanied
by a compiling Lean 4 counterexample on the paper's actual mathematical objects and a sharp
amended theorem.

---

### 1. Second-Equation Reaction Splitting (`eq:3.12`, line 211)

- **Source location**: `main.tex` (`arXiv:2307.04581`), Section 2,
  Equation `eq:3.12` (line 211) and Equations `eq:3.13`–`eq:3.14` (lines 216–232).
- **Note**: In transforming the second residual equation for a general reaction term
  $f(\widetilde{M}, \widetilde{N})$ with $\widetilde{M} = \theta_0 + u$ and
  $\widetilde{N} = \gamma_0 + v$, the manuscript splits
  $$f(\theta_0 + u, \gamma_0 + v) = \Pi(\theta_0, \gamma_0, v) + u\,\Phi(\gamma_0, v),$$
  where $\Pi$ and $\Phi$ are written without dependence on $u = \sum_{k=0}^{n} c_k B_k$. Because
  the right-hand side is affine in $u$, such a decomposition exists identically over $\mathbb{R}$
  if and only if $f(M, N) = a(N) + M\,b(N)$ is affine in its first argument $M$. In particular, it
  holds for the Gray-Scott reaction $f(M, N) = M N^2$ (Test Problem 2, `eq:4.5`), but fails for
  nonlinearities quadratic in $M$, including $f(M, N) = M^2 N$ as written in Test Problem 1
  (`eq:4.1`, line 284) prior to swapping $(M, N)$, and $f(M, N) = M^2$.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_04581.not_exists_pi_phi_sq_mul` in
    `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` (counterexample to global $\Pi, \Phi$ splitting for
    $f(M, N) = M^2 N$).
  - `Papers.arxiv_2307_04581.not_exists_pi_phi_sq` in
    `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` (counterexample to global $\Pi, \Phi$ splitting for
    $f(M, N) = M^2$).
- **Amended statements**:
  - `Papers.arxiv_2307_04581.exists_pi_phi_iff_affine_fst` in
    `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` characterizes the exact class of nonlinearities
    admitting this splitting as $f(M, N) = a(N) + M\,b(N)$.
  - `Papers.arxiv_2307_04581.integral_residualTwo_trialApprox_eq_iff_ode` and
    `Papers.arxiv_2307_04581.integral_residuals_grayScott_iff_ode` prove the exact
    semi-discrete ODE equivalence under the decomposition hypothesis and for the Gray-Scott
    reaction $f(M, N) = M N^2$.
  - `Papers.arxiv_2307_04581.integral_residuals_testProb1_iff_ode` in
    `Papers/arxiv_2307_04581/TestProblems.lean` resolves Test Problem 1 (`eq:4.1`) cleanly by
    identifying it with the canonical Gray-Scott system via the component swap
    $(M, N) \mapsto (N, M)$.

---

### 2. Starting Trial Sums at $j = 1$ Instead of $j = 0$ (`eq:3.12`, line 205; `eq:3.17`, line 253)

- **Source location**: `main.tex` (`arXiv:2307.04581`), Section 2,
  unnumbered expansion preceding `eq:3.12` (line 205) and intermediate line of `eq:3.17`
  (line 253).
- **Note**: Whereas the trial expansions in `eq:3.4` (lines 116–117) and the assembled
  equations `eq:3.13` and `eq:3.17`–`eq:3.18` (lines 217, 254, 261) sum over $j = 0, \dots, n$,
  lines 205 and 253 write the trial sum starting from $j = 1$. Omitting the $j = 0$ modified
  Bernstein basis polynomial $B_{0, m}$ reduces the trial space to dimension $m$ while retaining
  $m + 1$ test equations $0 \le i \le m$, so smooth boundary-compatible initial data $M_0$
  satisfying $M_0(-L) = M_0(L) = \theta_0$ generally admit no solution to the resulting
  overdetermined Galerkin projection system.
- **Lean counterexample**:
  - `Papers.arxiv_2307_04581.exists_initData_not_span_from_one` in
    `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` constructs explicit $C^\infty$ initial data
    $M_0(x) = \theta_0 + B_{0, 1}(x) + B_{1, 1}(x)$ on $[-1, 1]$ satisfying
    $M_0(-1) = M_0(1) = \theta_0$ for which neither exact pointwise matching nor the $2$-equation
    Galerkin projection with $j = 1$ alone has any solution $c_1 \in \mathbb{R}$.
- **Amended statements**:
  - `Papers.arxiv_2307_04581.initProjection_iff_integral` and
    `Papers.arxiv_2307_04581.existsUnique_initProjection` in
    `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` prove unique existence of the $L^2([a, b])$
    Galerkin initial projection when summing over all $j \in \{0, \dots, m\}$.

---

### 3. Unrestricted Unconditional Stability Claim (Conclusion, line 618)

- **Source location**: `main.tex` (`arXiv:2307.04581`), Conclusion
  (line 618).
- **Note**: The concluding paragraph asserts without parameter restrictions that the
  proposed backward-difference Galerkin scheme is "unconditionally stable ... that can be applied
  to any type of system of nonlinear parabolic partial differential equations regardless of the
  type of the boundary conditions, type of non-linearity of the functions, coefficients are
  constants or function of independent variables." Even for a linear constant-coefficient equation
  ($\Omega = 0$, $\Gamma = 0$), allowing arbitrary negative linear reaction parameters $p < 0$
  (or $p + q < 0$) can cause the backward-Euler step matrix
  $\frac{1}{\Delta t} C + \varepsilon_1 S + p C$ to become singular or have amplification factor
  strictly exceeding $1$.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_04581.not_isUnit_stepMatOne_unit_zero_neg_reaction` in
    `Papers/arxiv_2307_04581/TimeDiscretization.lean` shows that on $[0, 1]$ with $m = 0$,
    $\varepsilon_1 = 1$, $\Delta t = 1$, and $p = -11$, the backward-Euler step matrix vanishes
    identically and is therefore singular.
  - `Papers.arxiv_2307_04581.stepMatOne_unit_zero_amplification_witness` in
    `Papers/arxiv_2307_04581/TimeDiscretization.lean` shows that on $[0, 1]$ with $m = 0$,
    $\varepsilon_1 = 1$, $p = -11$, and $\Delta t = 1/2$, the step matrix is invertible, yet the
    homogeneous backward-Euler iterates grow geometrically as $u_k = 2^k$ with $L^2$ energy
    $u_k^{\mathsf{T}} C u_k = 4^k / 30$.
- **Amended statements**:
  - `Papers.arxiv_2307_04581.posDef_stepMatOne`, `Papers.arxiv_2307_04581.posDef_stepMatTwo`,
    `Papers.arxiv_2307_04581.posDef_stepMatOne_of_gt`, and
    `Papers.arxiv_2307_04581.posDef_stepMatTwo_of_gt` establish positive definiteness and
    invertibility of the step matrices under $\varepsilon_1 > 0, p \ge 0$ (or the sharper Poincaré
    threshold $1/\Delta t + p > -4\varepsilon_1/(b - a)^2$, and analogously for $\varepsilon_2,
    p + q$).
  - `Papers.arxiv_2307_04581.backwardEuler_linear_energy_decay_one` and
    `Papers.arxiv_2307_04581.backwardEuler_linear_energy_decay_two` prove unconditional $L^2$
    energy dissipation for all $\Delta t > 0$ under $\varepsilon_1 > 0, p \ge 0$ (and
    $\varepsilon_2 > 0, p + q \ge 0$).
  - `Papers.arxiv_2307_04581.existsUnique_backwardDiffStep_and_tendsto_picard` proves unique
    solvability of the nonlinear coupled backward-difference step and geometric convergence of
    Picard iteration under Lipschitz nonlinear reaction forcing for sufficiently small $\Delta t$.

---

### 4. Minor Notational and Typographical Notes (Normalized Without Extra Hypotheses)

The following minor editorial, indexing, and cross-reference slips in
`main.tex` (`arXiv:2307.04581`) do not affect the mathematical
arguments and are normalized quietly in the formalization:

- **Matrix dimension labels (`lines 191, 233`)**: After indexing basis functions and coefficients
  over $0 \le i, j \le n$ ($n + 1$ basis elements), lines 191 and 233 describe
  $C_1, C_2, K_1, K_2, K_3, K_4$ as $n \times n$ matrices and $F_1, F_2$ as $n \times 1$ vectors;
  with $0$-based indexing through $n$, the actual dimensions are $(n + 1) \times (n + 1)$ and
  $(n + 1) \times 1$ (`Fin (m + 1)`), matching Section 3's "first $7$ modified Bernstein
  polynomials" ($m = 6$, `Fin 7`).
- **Overloaded index $j$ (`lines 195–245`)**: Equations `eq:31.10`, `eq:3.15`, and `eq:3.16`
  reuse the subscript $j$ for the discrete time level (`{c_j}`, `{c_{j-1}}`) after using $j$ for
  the basis index; the Lean formalization uses distinct names `c_old`, `d_old`, `c_new`, `d_new`.
- **Interval notation (`lines 78, 125–128`) and integral limit (`line 154`)**: Section 2
  introduces the domain as $[-L, L]$ and defines the modified Bernstein basis on $[L, U]$, and
  `eq:31.6` prints `\int_{_L}^{L}` omitting the minus sign; all Lean theorems are stated over
  general endpoints $[a, b]$.
- **Section 3 cross-references and table entry (`lines 307, 407, 521, 613`)**: Line 307 cites
  `(\ref{eq:4.2})` (boundary conditions) where the initial conditions `(\ref{eq:4.3})` are meant;
  line 521 and the caption of Figure `fig:2merr` (line 613) cite `(\ref{eq:4.1})` where Test
  Problem 2 `(\ref{eq:4.5})` is meant; and Table `tab:4.11` (line 407) prints `-1.08650` at
  $x = 1.4, t = 1$ where symmetry with $x = 0.6$ and $N_0 > 1$ give `+1.08650`.

## Source & Attribution

- **Title**: Galerkin-Bernstein Approximations of the System of Time Dependent Nonlinear Parabolic PDEs
- **Authors**: Hazrat Ali, Nilormy Gupta Trisha, Md. Shafiqul Islam
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: [https://arxiv.org/abs/2307.04581](https://arxiv.org/abs/2307.04581) (`arXiv:2307.04581v1`, staged July 2023 source `main.tex`)
- **Public-Domain Dedication / Source License**: Creative Commons Zero v1.0 Universal (`CC0 1.0`),
  [https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/)
  (legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode));
  provided without warranties (see Section 4(b) of CC0 1.0).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2307_04581/`,
  `Papers/arxiv_2307_04581/`, `Papers/arxiv_2307_04581/README.md`, and
  `## Formalization Notes` are an AI-generated formalization adapted from the source
  preprint; no endorsement by or affiliation with the original authors is implied.

## Scope

- **Mathematical coverage**: Formalizes all analytical equations and mathematical properties in
  Sections 2–3 and the Conclusion of `arXiv:2307.04581`:
  - Dirichlet bubble-weighted modified Bernstein basis, linear independence of the basis and its
    derivatives, exact homogeneous Dirichlet polynomial span, symmetric positive definiteness of
    the $L^2$ mass and $H_0^1$ stiffness matrices, discrete Poincaré bound, homogeneous boundary
    integration by parts, and unique $L^2$ Galerkin projection
    (`PaperLib.NumericalAnalysis.ModifiedBernstein.{Basic,Galerkin}`).
  - Modified Bernstein trial approximations with constant Dirichlet shifts, PDE residual
    functionals, weak integration-by-parts reductions, and semi-discrete matrix ODE assembly
    (`Model.lean`, `SemiDiscreteODE.lean`).
  - Exact characterization of the paper's second-equation reaction splitting, Gray-Scott
    specialization, unique initial-condition Galerkin projection, and counterexamples to the
    non-affine splitting and index-1 summation slips (`SemiDiscreteODE.lean`).
  - Backward-difference and $\alpha$-family step matrices, positive definiteness and invertibility,
    coupled $2(m+1) \times 2(m+1)$ block recurrence, unconditional $L^2$ energy dissipation for
    dissipative linear steps, sharpness counterexamples for negative reaction rates, and Banach
    contraction convergence of Picard iteration (`TimeDiscretization.lean`).
  - Continuous and discrete time-refinement $L_2$/$L_\infty$ error norms, spatial reflection
    symmetry of modified Bernstein projections, Test Problem 1 component-swap equivalence and
    $m = 6$ well-posedness, and Test Problem 2 Gray-Scott load simplifications, $m = 6$
    well-posedness, and trivial steady-state equilibrium (`TestProblems.lean`).
- **Omitted empirical outputs**: The floating-point numerical simulation tables (Tables 3.1–3.5)
  and EPS figures (Figures 3.1–3.4) reported in Section 3 are empirical numerical experiments and
  are not transcribed as hardcoded tables.

## Section-to-Module Map

| Source section (`main.tex`) | Lean module(s) | Summary |
|:--- |:--- |:--- |
| Section 2 — Modified Bernstein basis & Galerkin matrices (lines 123–129, 186–190, 228–232, 250–263) | `PaperLib.NumericalAnalysis.ModifiedBernstein.Basic`, `PaperLib.NumericalAnalysis.ModifiedBernstein.Galerkin` | Dirichlet bubble $(x-a)(b-x)$, modified Bernstein basis $B_{j,m}$, linear independence, span $\mathcal{P}_{m+2,0}([a,b])$, SPD mass/stiffness matrices, discrete Poincaré bound, IBP, unique $L^2$ projection |
| Section 2 — PDE system, trial expansions, weak form (`eq:3.1`–`eq:3.5`, `12`, `eq:31.5`–`eq:31.6`, `eq:3.12`) | `Papers/arxiv_2307_04581/Model.lean` | `trialApprox`, spatial/temporal derivatives, `residualOne`/`residualTwo`, integration-by-parts weak identities |
| Section 2 — Semi-discrete ODE system & initial projection (`eq:31.7`, `eq:61.1`, `eq:3.9`, `eq:3.12`–`eq:3.14`, `eq:3.17`–`eq:3.18`) | `Papers/arxiv_2307_04581/SemiDiscreteODE.lean` | Mass/stiffness/nonlinear matrices, load vectors, ODE equivalences, Gray-Scott splitting, affine-splitting characterization & counterexamples, unique initial projection & index-1 counterexample |
| Section 2 & Conclusion — Backward-difference recurrence, $\alpha$-family, Picard iteration, stability (`eq:31.10`, `eq:3.15`–`eq:3.16`, lines 307, 521, 618) | `Papers/arxiv_2307_04581/TimeDiscretization.lean` | `stepMatOne`/`stepMatTwo`, `alphaStepMatOne`/`alphaStepMatTwo`, block recurrence `IsBackwardDiffStep`, linear energy decay & negative-reaction counterexamples, `picardMap` contraction & unique solvability, Gray-Scott equilibrium |
| Section 3 — Error norms & Test Problems 1–2 (lines 265–616, `eq:4.1`–`eq:4.3`, `eq:4.5`–`eq:4.7`) | `Papers/arxiv_2307_04581/TestProblems.lean` | Continuous/discrete $L_2$/$L_\infty$ refinement norms, palindromic reflection symmetry, Test Problem 1 swap equivalence & $m=6$ well-posedness, Test Problem 2 Gray-Scott specialization & equilibrium |
| Umbrella export | `Papers/arxiv_2307_04581/` | Public re-export of all paper modules |
