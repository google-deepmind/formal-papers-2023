# Unified Numerical Stability and Accuracy Analysis of the Partitioned-Solution Approach

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Georgios Tzounas and Gabriela Hug, *Unified Numerical
Stability and Accuracy Analysis of the Partitioned-Solution Approach* (`arXiv:2304.05955v1`,
compiled TeX source `psastab.tex`, 1,779 lines).

## Formalization Notes

- **Appendix B, `eq:adams:lin:aug` (`psastab.tex:1044, 1695–1709`) — Matrix `K` under perfect
  interfacing**: Section IV-D (`psastab.tex:1044`) states *"Considering either perfect interfacing
  or extrapolation, the properties of (40) can be seen through a linear system of difference
  equations in the form (41)"*, and Appendix B (`psastab.tex:1695–1709`) sets
  $$\mathbf{K} = \begin{bmatrix} \mathbf{I} & \mathbf{0} \\ \mathbf{g}_x & \mathbf{g}_y
  \end{bmatrix}, \qquad \mathbf{H}_j = \begin{bmatrix} \mathbf{R}_j & \mathbf{Q}_j \\ \mathbf{0} &
  \mathbf{0} \end{bmatrix} \quad (j \ge 1)$$
  for $\mathbf{K}\mathbf{z}_{n+1} = \sum_{j=1}^k \mathbf{H}_j \mathbf{z}_{n-j+1}$. While that
  formula for $\mathbf{K}$ is exact for extrapolation ($\tilde{\mathbf{y}}_{\mathrm{int}} =
  \tilde{\mathbf{y}}_n$), under perfect interfacing ($\tilde{\mathbf{y}}_{\mathrm{int}} =
  \tilde{\mathbf{y}}_{n+1}$) the corrector iteration (`eq:adams:corr:lin`) contributes the
  non-zero implicit term $h b_k \mathbf{P}_{r-1} \mathbf{f}_y \tilde{\mathbf{y}}_{n+1}$ (where
  $\mathbf{P}_{r-1} = \sum_{m=0}^{r-1} (h b_k \mathbf{f}_x)^m$). Thus the upper-right block of
  $\mathbf{K}$ cannot remain $\mathbf{0}$ whenever $h b_k \mathbf{P}_{r-1} \mathbf{f}_y \neq 0$,
  and must instead be $\mathbf{K}_{\mathrm{perf}} = \begin{bmatrix} \mathbf{I} & -h b_k
  \mathbf{P}_{r-1}\mathbf{f}_y \\ \mathbf{g}_x & \mathbf{g}_y \end{bmatrix}$ (recovering
  $\bar{\mathbf{P}}_{\mathrm{PC}}(z)$ in `eq:mem:pencil:rig` when $k = 1$).
  - **Counterexample (`adamsExtrapLeadMatrixK_counterexample_perfect_interfacing` in
    `AdamsBashforth.lean`)**: On the 2-state, 1-algebraic-variable DAE witness `twoStateOneAlg`
    ($k = 1$, $r = 1$, $h = 1/10$, zero prior history $(\tilde{x}_n, \tilde{y}_n) = (0, 0)$, and
    $\tilde{y}_{n+1} = 1$), the linearized iteration produces $\tilde{x}_{n+1} = (0, 1/20) \neq 0$,
    making $\mathbf{K}\mathbf{z}_{n+1} \neq \mathbf{0}$ despite $\mathbf{z}_n = \mathbf{0}$.
  - **Repair (`adamsPerfectLeadMatrixK`, `linAdamsAugmented_perfect_iff`,
    `linAdamsBlockStep_perfect_iff`, `companionPencil_perfect_oneStep_eq_heun`)**: Using
    $\mathbf{K}_{\mathrm{perf}}$ restores exact equivalence with the linearized $(d+1)$-step
    perfect-interfacing DAE recurrence for all $k = d + 1 \ge 1$ and $r \ge 1$.

Notes on benign source typos and indexing conventions handled faithfully during formalization:
- In `eq:dae` (`psastab.tex:209`), `\bfg f(\bfg x(t), f\bfg y(t))` contains an extraneous `f`
  before `\bfg y(t)`, clarified immediately in `eq:ddae`, `eq:dae:lin`, and surrounding prose as
  $\mathbf{f}(\mathbf{x}(t), \mathbf{y}(t))$.
- In `eq:itm:test` (`psastab.tex:489`), `x_{n+1} = x_n + 0.5 h \lambda x_n + 0.5 h \lambda x_n`
  writes $x_n$ instead of $x_{n+1}$ in the second summand, while the immediately preceding
  equation `eq:tm` and the immediately following growth function `eq:itm:stability` correctly use
  $(1 + 0.5 \lambda h) / (1 - 0.5 \lambda h)$, matching the trapezoidal method definition.
- Indexing convention (`psastab.tex:850, 890–917, 1008`): the paper specifies $r \in \mathbb{N}^*$
  ($r \ge 1$) so that $\mathbf{C}_{r-1}$ in $\mathbf{B} = \frac{h}{2}\mathbf{C}_{r-1}$ and
  $\mathbf{M} = \frac{h}{2}\mathbf{C}_{r-1}\mathbf{f}_y \mathbf{g}_y^{-1}\mathbf{g}_x$ is
  well-defined; the Lean formalization indexes corrector steps by $r \in \mathbb{N}$
  representing $r_{\mathrm{paper}} = r + 1 \ge 1$ (and similarly indexes Adams-Bashforth orders
  $k \in \mathbb{N}^*$ by $k = d + 1 \ge 1$ with $d \in \mathbb{N}$).

## Source & Attribution

- **Title**: *Unified Numerical Stability and Accuracy Analysis of the Partitioned-Solution Approach*
- **Author(s)**: Georgios Tzounas, Gabriela Hug
- **Copyright**: Copyright © 2023 Georgios Tzounas, Gabriela Hug (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.05955 (`arXiv:2304.05955`, version `arXiv:2304.05955v1`);
  arXiv math.NA / eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0;
  see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Map

- `Papers/arxiv_2304_05955/`: root umbrella importing all paper modules.
- `Papers/arxiv_2304_05955/DAEPencils.lean`: Section II-C trapezoidal stability function and
  A-stability theorem (`eq:stabfunc`–`eq:itm:stability`), plus Section IV-A semi-explicit DAE
  equilibrium, sparse pencil $P(s) = sE - A$, dense Schur-complement pencil $P_{\mathrm{dense}}(s) =
  sI - A_s$, reciprocal pencil $E - \lambda A$, stiffness ratio, nullspace/determinant/characteristic
  polynomial equivalences, and reciprocal-pencil infinite-eigenvalue scaling/multiplicity/kernel
  characterizations.
- `Papers/arxiv_2304_05955/HeunPC.lean`: Sections III, IV-B, IV-C, and Appendix A nonlinear Heun
  predictor-corrector iteration and equilibrium fixed-point property (`eq:mem`), inductive
  unrolling via $C_r = \sum_{j=0}^r (\frac{h}{2} f_x)^j$ (`eq:mem:corr:lin`), block-step bridges
  to sparse/dense pencils under extrapolation (`eq:mem:pencil:ext`, `eq:mem:pencil:dense:ext`) and
  perfect interfacing (`eq:mem:pencil:rig`, `eq:mem:pencil:dense:rig`), interface-error coupling
  difference $M = \frac{h}{2} C_{r-1} f_y g_y^{-1} g_x$, and discrete-to-continuous $Z$-to-$S$
  eigenvalue mapping $\hat{s} = \log(z)/h$ (`eq:z2s`).
- `Papers/arxiv_2304_05955/AdamsBashforth.lean`: Section IV-D and Appendix B backward difference
  re-indexing (`eq:adams:pred:2`) reusing `PaperLib.Algebra.Polynomial.FiniteDifference`,
  $k$-step Adams-Bashforth predictor-corrector method (`eq:adams`), steady-state equilibrium
  fixed-point property, $k = 1$ specialization to Heun's method, linearized $r$-step unrolling
  (`eq:adams:xt:lin:2`), explicit DAE block matrices $R_j, Q_j, H_j, K_{\mathrm{extrap}},
  K_{\mathrm{perf}}$ (`eq:adams:lin:aug`), companion-pencil linearization
  $\mathcal{E} y_{n+1} = \mathcal{A} y_n$ (`eq:difference`) for arbitrary $k = d + 1 \ge 1$ with
  $k = 1$ reduction to `HeunPC`, and counterexample/repair of `eq:adams:lin:aug` under perfect
  interfacing (see `## Formalization Notes`).
- `Papers/arxiv_2304_05955/DelayAndValidation.lean`: Section IV-E one-step delay-DAE sparse and
  dense pencils (`eq:ddae:pencil:sparse`, `eq:ddae:pencil:dense`), Schur-complement determinant and
  nullspace equivalence, exact comparison to `denseDAEPencil` and $h = 0$ specialization, Section V
  percentage relative eigenvalue error and damping ratio deformation metrics, and a non-degenerate
  2-state, 1-algebraic-variable damped swing-equation DAE witness with nonzero determinants at both
  $r = 0$ and $r = 1$.

Note on empirical case studies: Section V reports numerical LAPACK/Dome benchmark eigenvalue plots
and tables on the IEEE 39-bus system and the 1,479-bus All-Island Irish Transmission System (AIITS);
while those empirical datasets and plotted trajectories lie outside pure deductive proof, the exact
mathematical error and damping deformation formulas (`relativeEigenvalueError`, `dampingRatio`,
`dampingDeformation`) and joint algebraic validation on a concrete non-degenerate DAE system are
fully formalized in `DelayAndValidation.lean`.
