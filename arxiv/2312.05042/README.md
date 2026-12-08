# Formalization of `arXiv:2312.05042v1`: Septic Hermite Collocation for the 1D Dirichlet Heat Conduction Equation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulations, spatial and temporal discretizations,
invertibility and stability theorems, analytical benchmark solution, discrete error norms, and
statement discrepancies from Selçuk Kutluay, Nuri Murat Yağmurlu, and Ali Sercan Karakaş,
*"A Robust Septic Hermite Collocation technique for Dirichlet Boundary Condition Heat Conduction
Equation"* (`arXiv:2312.05042v1`).

## Formalization Notes

The notes below record the mathematical statement and derivation discrepancies identified in the
compiled source `main.tex` (`arXiv:2312.05042v1`, dated
2023-12-08) of Selçuk Kutluay, Nuri Murat Yağmurlu, and Ali Sercan Karakaş, *"A Robust Septic
Hermite Collocation technique for Dirichlet Boundary Condition Heat Conduction Equation"*, together
with the corresponding Lean 4 counterexamples and amended statements in
[Errata.lean](Papers/arxiv_2312_05042/Errata.lean).

### 1. Sign Discrepancy in the Second-Derivative Polynomial $B_2(\xi)$

- **Source location (`arXiv:2312.05042v1`)**: Section 3, display formula for $B_2(\xi)$ (`lines
  300–301` of `main.tex`).
- **Note**: The manuscript states that $B_1, \dots, B_8$ are the second-order derivatives of
  the septic Hermite basis functions $H_1, \dots, H_8$ (with $H_2(\xi) = h(\xi - 20\xi^4 +
  45\xi^5 - 36\xi^6 + 10\xi^7)$), and prints
  $$B_2(\xi) = h(-240\xi^2 + 900\xi^3 + 1080\xi^4 + 420\xi^5).$$
  Differentiating $H_2(\xi)$ twice gives $(-36\xi^6)'' = -1080\xi^4$, so the exact second
  derivative is $H_2''(\xi) = h(-240\xi^2 + 900\xi^3 - 1080\xi^4 + 420\xi^5)$. The printed
  polynomial differs from $H_2''(\xi)$ by $2160 h \xi^4$; in particular, at $h = 1$ and $\xi = 1$,
  the printed expression evaluates to $2160 \ne 0$, violating the Hermite endpoint condition
  $H_2''(1) = 0$.
- **Lean counterexample and repair (`Papers/arxiv_2312_05042/Errata.lean`)**:
  - `PDE.SepticHermiteCollocation.paperB2_eval_sub_secondDeriv` establishes the exact residual
    `(paperB2 h).eval ξ - (septicBasis h 1).derivative.derivative.eval ξ = 2160 * h * ξ ^ 4`.
  - `PDE.SepticHermiteCollocation.paperB2_ne_secondDeriv` proves `paperB2 h ≠ (septicBasis h 1).derivative.derivative`
    for every nonzero step `h ≠ 0`, and `PDE.SepticHermiteCollocation.paperB2_eval_one_ne` gives the
    concrete witness at `h = 1, ξ = 1` (`2160` vs. `0`).
  - `PDE.SepticHermiteCollocation.repairedB2_eq_secondDeriv` proves that the corrected polynomial
    `septicBasisSecondDeriv h 1` (carrying `- 1080 * X ^ 4`) equals
    `(septicBasis h 1).derivative.derivative`.

### 2. Dirichlet Boundary Elimination Justification at Interior Nodes vs. Endpoints

- **Source location (`arXiv:2312.05042v1`)**: Section 4, boundary elimination argument via Eq.
   and Eq.  (`lines 417–426` of `main.tex`).
- **Note**: To deduce $a_1^n = 0$ and $a_{6N+1}^n = 0$ from the homogeneous Dirichlet
  conditions $u(x_l, t) = 0$ and $u(x_r, t) = 0$, the derivation writes expansions indexed by the
  first and sixth interior collocation nodes ($i = 1$ and $i = 6$) and asserts that $H_{m1} = 0$
  for $m = 2, \dots, 8$ (with $H_{11} \ne 0$) and $H_{m6} = 0$ for $m \in \{1, 2, 3, 4, 5, 6, 8\}$
  (with $H_{76} \ne 0$). However, for every interior collocation point $\xi \in (0, 1)$, both
  $H_1(\xi) = (1 - \xi)^4 (1 + 4\xi + 10\xi^2 + 20\xi^3)$ and
  $H_7(\xi) = \xi^4 (35 - 84\xi + 70\xi^2 - 20\xi^3)$ satisfy $0 < H_1(\xi) < 1$ and
  $0 < H_7(\xi) < 1$; in particular, $H_7(\xi_1) > 0$ and $H_1(\xi_6) > 0$ at the 6-point
  Gauss–Legendre nodes (SHCM-L) and at the 6-point shifted Chebyshev nodes (SHCM-C). The vanishing
  conditions $H_m(0) = \delta_{m, 1}$ and $H_m(1) = \delta_{m, 7}$ hold at the domain endpoints
  $\xi = 0$ (on element $k = 1$, $x = x_l$) and $\xi = 1$ (on element $k = N$, $x = x_r$), which
  directly yield $a_1^n = 0$ and $a_{6N+1}^n = 0$.
- **Lean counterexample and repair (`Papers/arxiv_2312_05042/Errata.lean`)**:
  - `PDE.SepticHermiteCollocation.septicBasis_six_eval_pos_of_mem_Ioo`,
    `PDE.SepticHermiteCollocation.septicBasis_six_eval_ne_zero_of_mem_Ioo`,
    `PDE.SepticHermiteCollocation.septicBasis_zero_eval_pos_of_mem_Ioo`, and
    `PDE.SepticHermiteCollocation.septicBasis_zero_eval_ne_zero_of_mem_Ioo` establish universal
    strict positivity and nonvanishing across `(0, 1)`.
  - `PDE.SepticHermiteCollocation.septicBasis_six_gaussLegendre_first_ne_zero`,
    `PDE.SepticHermiteCollocation.septicBasis_zero_gaussLegendre_last_ne_zero`,
    `PDE.SepticHermiteCollocation.septicBasis_six_shiftedChebyshevSixFirst_ne_zero`, and
    `PDE.SepticHermiteCollocation.septicBasis_zero_shiftedChebyshevSixLast_ne_zero` instantiate
    these counterexamples on the exact SHCM-L and SHCM-C nodes (with shifted degree-6 Chebyshev root
    proofs in `eval_chebyshev_T_six_shiftedChebyshevSixFirst` and
    `eval_chebyshev_T_six_shiftedChebyshevSixLast`).
  - `PDE.SepticHermiteCollocation.repaired_boundary_elimination_at_endpoints` proves the sharp
    repaired boundary elimination at $\xi = 0$ and $\xi = 1$.

### 3. Local Summation Upper Limit $N + 4$ in Eq. (4) vs. 8 Basis Terms in Eq. (5)

- **Source location (`arXiv:2312.05042v1`)**: Section 3, Eq.  (`lines 245–248`) versus
  Eq.  (`lines 317–333`) of `main.tex`.
- **Note**: Equation  writes the local septic Hermite approximation as
  $$u_N(x, t) = \sum_{j = 1}^{N + 4} a_{j + 6k - 6}(t)\, H_{ji},$$
  coupling the local basis summation limit to the element count $N$. Whenever $N < 4$ (for example
  $N = 1$, where $N + 4 = 5$), the sum omits the remaining right-endpoint basis terms from the
  eight-function element expansion in Eq. . Replacing the upper limit $N + 4$ with the
  fixed basis count $8$ recovers the complete local septic Hermite expansion for all $N \ge 1$.
- **Lean counterexample and repair (`Papers/arxiv_2312_05042/Errata.lean`)**:
  - `PDE.SepticHermiteCollocation.paperEqFourPartialSum_one_ne_localExpansion` gives an explicit
    single-element witness (`N = 1`, `h = 1`, `ξ = 1`, coefficient selector for $H_7$) where
    `paperEqFourPartialSum` evaluates to `0` while `septicLocalExpansion` evaluates to `1`.
  - `PDE.SepticHermiteCollocation.repaired_eq_four_local_sum` proves exact agreement of the
    8-term local sum with `septicLocalExpansion` for all `h`, `c`, and `ξ` (and shows that
    `paperEqFourPartialSum N` coincides with `septicLocalExpansion` whenever `4 ≤ N` and
    out-of-range basis weights are zero).

## Source & Attribution

- **Title**: *A Robust Septic Hermite Collocation technique for Dirichlet Boundary Condition Heat
  Conduction Equation*
- **Authors**: Selçuk Kutluay, Nuri Murat Yağmurlu, Ali Sercan Karakaş
- **Copyright**: Copyright © 2023 the authors (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2312.05042](https://arxiv.org/abs/2312.05042)
  (`arXiv:2312.05042v1`, dated `2023-12-08`, formalized from the compiled source
  `main.tex` prior to `\end{document}`; license metadata is
  recorded in `SOURCE_LICENSE.txt`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original paper and this adaptation are provided on an "as-is"
  basis without warranties of any kind (see Section 5 of CC BY 4.0,
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications & Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2312_05042/`,
  `Papers/arxiv_2312_05042/*.lean`) and the accompanying documentation
  (`Papers/arxiv_2312_05042/README.md`) constitute an
  AI-generated work adapted from `arXiv:2312.05042v1`, translating and formally verifying the
  mathematical definitions, equations, stability properties, and analytical control problem in
  Lean 4. No endorsement by or affiliation with the original authors or copyright holders is
  implied.

## Scope

- **Formalized scope**: Covers the compiled mathematical content of `arXiv:2312.05042v1` across
  Sections 1–5 (`Eq. (1)–(9)`):
  - **1D homogeneous Dirichlet heat conduction IBVP** (`Eq. (1)–(3)`), classical solution
    predicate, and linear superposition (`HeatProblem.lean`).
  - **Spatial discretization** (Section 3): uniform mesh partition on `[x_l, x_r]`, eight septic
    Hermite basis functions $H_1 \dots H_8$, first derivatives $A_1 \dots A_8$, corrected second
    derivatives $B_1 \dots B_8$, Eq. `(5)` pullback scaling identities, global $C^1$-conforming
    piecewise septic Hermite splines, 6-point Gauss–Legendre collocation nodes (`SHCM-L`) with
    symmetry and verification of the six printed decimal approximations within $5 \times 10^{-7}$,
    and 6-point shifted Chebyshev collocation nodes (`SHCM-C`) verified as roots of $T_6(2\xi - 1)$
    (`SpatialDiscretization.lean`).
  - **Temporal discretization & initial state** (Section 4 & Subsection 4.1): Crank–Nicolson
    semi-discretization (`Eq. (6)`) and $O(\Delta t^2)$ temporal truncation error bound, full
    collocation difference equations (`Eq. (7)`), Dirichlet boundary elimination and reduction to
    the 13-banded $6N \times 6N$ Crank–Nicolson matrix equation $\mathbf{L}\mathbf{a}^{n+1} =
    \mathbf{R}\mathbf{a}^n$ (`Eq. (8)`), initial-state system $\mathbf{W}\mathbf{a}^0 =
    \mathbf{b}$ (`Eq. (9)`), universal invertibility of $\mathbf{W}$ for every $N \ge 1, h \ne 0$
    and both `SHCM-L` and `SHCM-C`, unconditional invertibility of $\mathbf{L}$ and unconditional
    weighted $L^2$ contraction for `SHCM-L` trajectories (`TemporalDiscretization.lean`).
  - **Section 5 analytical control problem & error norms**: exact solution
    $u(x, t) = \sin(\pi x) / e^{\alpha^2 \pi^2 t}$ on $[0, 1]$, discrete $L_2$ and $L_\infty$
    grid error norms with norm-equivalence bounds, end-to-end control trajectory well-posedness and
    stability, and a concrete single-element witness (`HeatProblem.lean`,
    `TemporalDiscretization.lean`).
  - **Compiled-source discrepancies**: three statement/derivation discrepancies in `main.tex` are
    documented in `## Formalization Notes` and proved with explicit counterexamples and sharp
    repairs (`Errata.lean`).
- **Scope boundary for empirical tables**: Section 5 (`Tables 1–5`, `lines 566–814`) reports
  empirical IEEE-754 floating-point comparison runs produced in MATLAB R2021a; those empirical
  numerical executions are outside deductive proof in Lean, while the mathematical equations,
  nodes, well-posedness, stability, analytical solution, and error norms underlying them are
  formally verified.
- **Routine typographical adjustments**: Minor index and notation typos in `main.tex` (repeated
  subscript $\xi_4$ for $\xi_5 = 0.830605$ on line 259, $i = 1(1)6$ on line 313, missing double
  prime in $h^2 u_i$ on line 329, $4N$ on line 372 vs. $6N$ on line 432, nodal equation
  $u_N(x_i, 0) = u(x_i, 0)$ on line 464 before Eq. `(9)`, and `"Quintic hermite"` on line 539) are
  resolved silently under standard mathematical meaning.

## Module Organization & Paper Correspondence

| Source section (`main.tex`) | Lean module | Summary of formalized content |
|:--- |:--- |:--- |
| Sections 1 & 5 (–, lines 538–556) | [HeatProblem.lean](Papers/arxiv_2312_05042/HeatProblem.lean) | `IsHeatDirichletSolution`, superposition, `controlInitialCond`, `controlExactSolution`, `discreteL2Error`, `discreteLInfError`, benchmark norm check |
| Section 3 (lines 229–347) & Section 5 (line 558) | [SpatialDiscretization.lean](Papers/arxiv_2312_05042/SpatialDiscretization.lean) | Uniform mesh & `collocPoint`, `shcmLegendreNodes` + $5 \times 10^{-7}$ decimal proof, `shcmChebyshevNodes`, $H_m/A_m/B_m$ correspondence, Eq. `(5)` pullback scaling, global $C^1$ spline regularity |
| Section 4 (–, lines 348–535) & Section 5 | [TemporalDiscretization.lean](Papers/arxiv_2312_05042/TemporalDiscretization.lean) | Crank–Nicolson Eq. `(6)` & $O(\Delta t^2)$ truncation bound, Eq. `(7)` system, Dirichlet reduction to Eq. `(8)`, Eq. `(9)` matrix blocks & invertibility (`SHCM-L`, `SHCM-C`), `SHCM-L` $L^2$ contraction, control trajectory |
| Section 3 (`lines 300–301`, ) & Section 4 (`lines 417–426`) | [Errata.lean](Papers/arxiv_2312_05042/Errata.lean) | Counterexamples & repairs for $B_2$ sign, interior-node vs. endpoint Dirichlet elimination, and Eq. `(4)` upper sum limit $N + 4$ vs. $8$ |
| Umbrella export (`Papers.arxiv_2312_05042`) | [Papers/arxiv_2312_05042/](Papers/arxiv_2312_05042/) | Re-exports all four paper modules cleanly |

The underlying reusable theory of degree-$7$ two-point Hermite basis polynomials, global $C^1$
piecewise septic splines on uniform partitions, $13$-banded collocation matrices, universal
nonsingularity of $\mathbf{W}$, degree-$12$ Gauss–Legendre remainder, and unconditional
Crank–Nicolson $L^2$ contraction is housed in
`PaperLib.NumericalAnalysis.HermiteCollocation`
(`PaperLib/NumericalAnalysis/HermiteCollocation/{Basis,Spline,Collocation}.lean`).

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2312_05042'
```
