# Linear Optimization by Conical Projection

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of the mathematical definitions, theorems, algorithms, and benchmark problem formulations in Evgeni Nurminski and Roman Tarasov, *"Linear Optimization by Conical Projection"* (`arXiv:2309.03361v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s.

## Formalization Notes

The notes below record four mathematical sign and formula discrepancies observed in the compiled manuscript `main.tex` of Evgeni Nurminski and Roman Tarasov, *"Linear Optimization by Conical Projection"* (`arXiv:2309.03361v1`), together with compiling Lean 4 counterexamples on genuine Euclidean carriers and the corresponding amended statements.

### 1. Primal–Dual Inequality System (`\label{prim-dual-system}`, Introduction)

- **Source statement**: In the Introduction (`\label{prim-dual-system}`, `main.tex`), solving the primal–dual linear optimization pair
  $$\min_{Ax \le b} cx = cx^\star = \max_{uA = c,\, u \le 0} ub = u^\star b \qquad (\text{\texttt{stanlp}})$$
  is stated as reducing to solving the primal–dual system of linear inequalities
  $$cx \ge bu, \quad Ax \le b, \quad uA = c, \quad u \le 0.$$
- **Note**: By weak duality (`lp_weak_duality`), every primal-feasible vector $x$ ($Ax \le b$) and dual-feasible vector $u$ ($uA = c$, $u \le 0$) automatically satisfies $bu = (uA)x = u(Ax) \le cx$ because $u \le 0$ and $Ax - b \le 0$. Consequently, the inequality $cx \ge bu$ holds for *every* feasible primal–dual pair $(x, u)$ and fails to force optimality. To characterize joint primal–dual optimality via linear inequalities, the reverse inequality $cx \le bu$ is required so that $cx \le bu$ combined with weak duality forces zero duality gap ($cx = bu$).
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2309_03361.primalDualSystem_ge_sign_counterexample` in `Papers/arxiv_2309_03361/Preliminaries.lean` exhibits the bounded $2$-variable linear program $\min_{x_1 \le 1,\, x_2 \le 1} (-x_1 - x_2)$ on $\mathbb{R}^2$ ($A = I_2$, $b = (1, 1)$, $c = (-1, -1)$, optimal value $-2$ attained at $x^\star = (1, 1)$) together with the primal–dual feasible pair $x = (0, 0)$ ($Ax = (0, 0) \le (1, 1) = b$) and $u = (-1, -1)$ ($uA = (-1, -1) = c$, $u \le \mathbf{0}$), which satisfies $cx = 0 \ge -2 = bu$ alongside $Ax \le b$, $uA = c$, and $u \le 0$, yet $x = (0, 0)$ is not primal optimal ($cx^\star = -2 < 0 = cx$).
  - Amended theorem: `Papers.arxiv_2309_03361.isPrimalDualSystemSol_iff_optimal` proves that $(x, u)$ satisfies `IsPrimalDualSystemSol A b c x u` ($cx \le bu \wedge Ax \le b \wedge A^\top u = c \wedge u \le 0$) if and only if $x$ is primal optimal and $u$ is dual optimal.

### 2. Ray Direction in Asymptotic Support-Function Convergence (`\label{thm1}`, Section 1)

- **Source statement**: In Section 1, the support function of a closed convex set $X \subset E$ is defined as
  $$(X)_z = \min_{x \in X} xz.$$
  Theorem 1 then states that for a closed bounded subset $X \subset E$, $c \in E$, and any $x^0 \in E$,
  $$(X)_c = \lim_{\tau \to \infty} c \bigl(\Pi_X(x^0 + \tau c)\bigr).$$
- **Note**: Minimizing $\|x - (x^0 + \tau c)\|^2 = \|x - x^0\|^2 - 2\tau c(x - x^0) + \tau^2 \|c\|^2$ over $x \in X$ as $\tau \to +\infty$ maximizes $cx$ rather than minimizing it, so $\lim_{\tau \to \infty} c(\Pi_X(x^0 + \tau c)) = \max_{x \in X} cx = -(X)_{-c}$. Recovering the minimum $(X)_c = \min_{x \in X} cx$ requires projecting along the ray $x^0 - \tau c$ (matching the sign in Theorem 2).
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2309_03361.theorem1_plus_sign_counterexample` in `Papers/arxiv_2309_03361/Preliminaries.lean` takes $E = \mathbb{R}$, $X = [0, 1]$, $c = 1$, and $x^0 = 0$, proving `(X)_c = 0` while `c * Π_X(x^0 + τ c) → 1 ≠ 0` as `τ → ∞`.
  - Amended theorems: `Papers.arxiv_2309_03361.theorem1_asymptotic_supportFun`, `theorem1_asymptotic_supportFun_convex`, `theorem1_asymptotic_supportFun_closed_bounded_convex`, and `theorem1_asymptotic_supportFun_rate` prove $\lim_{\tau \to \infty} \langle c, \Pi_X(x^0 - \tau c) \rangle = (X)_c$ together with the explicit bound $0 \le \langle c, y_\tau \rangle - (X)_c \le \frac{\|x^\star - x^0\|^2}{2\tau}$.

### 3. Shift Vector and Step 3 Recovery Formula in Algorithm 1 (`\label{prep}`, Section 1)

- **Source statement**: In Section 1, Algorithm 1 specifies:
  - Step 1: $x^c = x - 0c$; $b^c = b - Ax^c$; $\bar{A} = [A, -b^c]$; $\bar{p} = [\mathbf{0}_n, 1]$ (omitting $x^0$ from the input header).
  - Step 3: writing $\Pi_{\mathrm{Co}(\bar{A})}(\bar{p}) = (y^c, \xi)$ with $y^c \in E$ and $\xi \in \mathbb{R}$, compute
    $$x^\star = y^c / \xi + \theta c.$$
- **Note**:
  1. In Step 1, $x^c = x - 0c$ is a typographical corruption of the shift $x^c = x^0 - \theta c$ defined immediately above in `\label{nlineq}` ($b^c = b - A(x^0 - \theta c)$).
  2. In Step 3, projecting $\bar{p} = (\mathbf{0}, 1)$ onto $\mathrm{Co}([A, -b^c])$ yields $z^\star = (y^c, \xi)$ satisfying $\xi < 1$ (with $1 - \xi = \|\bar{p} - z^\star\|^2 > 0$ whenever $X \ne \emptyset$), and the unique least-norm point of $\{y : Ay \le b^c\}$ is $y^\star = \frac{y^c}{\xi - 1} = \frac{-y^c}{1 - \xi}$ (in particular, $\xi = 0$ whenever $\mathbf{0} \in X_{\theta, c}$, so division by $\xi$ can encounter zero, and when $\xi \ne 0$ the ratio $y^c / \xi$ uses $\xi$ in place of $\xi - 1$). Translating back via $x = y + x^0 - \theta c$ gives
     $$x^\star = \frac{y^c}{\xi - 1} + x^0 - \theta c.$$
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2309_03361.algorithm1_literal_formula_counterexample` in `Papers/arxiv_2309_03361/ConicalReduction.lean` evaluates the bounded linear program $\min_{-1 \le x \le 1} x$ on $E = \mathbb{R}$ (unique solution $x^\star = -1$) with $x^0 = 0$ and $\theta = 2$, proving that $\Pi_X(x^0 - \theta c) = -1$ and $\Pi_{\mathrm{Co}(\bar{A})}(\bar{p}) = (-1/2, 1/2)$ with $\xi = 1/2 \ne 0$, so the literal expression $y^c / \xi + \theta c$ evaluates to $(-1/2)/(1/2) + 2 = 1 \ne -1$, whereas $\frac{y^c}{\xi - 1} + x^0 - \theta c = (-1/2)/(-1/2) - 2 = -1 = x^\star$.
  - Amended theorem: `Papers.arxiv_2309_03361.algorithm1_conical_projection_correct` proves that for $\theta \ge \theta_c$, $\xi < 1$ and `algorithm1Recover x0 c θ zStar = xStar`.

### 4. Sign in Primal Recovery for Inside-Out Homogenization (`\label{lis}`, Section 2)

- **Source statement**: At the end of Section 2 ("Inside out", `main.tex`), after defining $\mathcal{K} = \{z = u\bar{A} : u \ge 0\}$, $z^\star = \arg\min_{z \in \mathcal{K}} \|z - \bar{e}\|^2$, $\gamma^2 = \|z^\star - \bar{e}\|^2$, and $\theta^\star = 1 / \gamma^2$, the primal optimal solution of the homogenized least-norm problem
  $$\min_{\bar{A}\bar{x} \le 0,\, \bar{e}\bar{x} = 1} \frac{1}{2}\|\bar{x}\|^2$$
  is written as
  $$\bar{x}^\star = \theta^\star (z^\star - \bar{e}).$$
- **Note**: In the inner Lagrangian minimization $\min_{\bar{x}} \{\frac{1}{2}\|\bar{x}\|^2 + \langle u\bar{A} - \theta\bar{e}, \bar{x} \rangle\}$, setting the gradient $\bar{x} + (u\bar{A} - \theta\bar{e})$ to zero gives $\bar{x} = -(u\bar{A} - \theta\bar{e}) = \theta\bar{e} - z$. With $z^\star = (y^c, \xi)$ and $\bar{e} = (\mathbf{0}, 1)$, we have $\gamma^2 = 1 - \xi > 0$ and $\theta^\star = \frac{1}{1 - \xi}$, so $\theta^\star(z^\star - \bar{e}) = (\frac{y^c}{1 - \xi}, -1)$ has last coordinate $-1 \ne 1$ (violating $\bar{e}\bar{x} = 1$) and negates the spatial component. The true primal optimal vector is
  $$\bar{x}^\star = \theta^\star (\bar{e} - z^\star) = \left(\frac{-y^c}{1 - \xi}, 1\right) = \left(\frac{y^c}{\xi - 1}, 1\right).$$
- **Counterexample and formalization**:
  - Counterexample: `Papers.arxiv_2309_03361.insideOut_sign_counterexample` in `Papers/arxiv_2309_03361/InsideOut.lean` takes $E = \mathbb{R}$ and the bounded polytope $X = [-3, -2] = \{x \in \mathbb{R} : x \le -2,\, -x \le 3\}$ (least-norm point $x^\star = -2$), proving $z^\star = (2/5, 4/5)$, $\gamma^2 = 1/5$, $\theta^\star = 5$, and $\theta^\star(z^\star - \bar{e}) = (2, -1) \notin \text{\texttt{homogenizedPolyhedralSet}}$, whereas $\theta^\star(\bar{e} - z^\star) = (-2, 1)$ is feasible and primal optimal.
  - Amended theorems: `Papers.arxiv_2309_03361.insideOut_primal_recovery` and `insideOut_primal_recovery_eq_hilbertProjection`.

## Source & Attribution

- **Title**: *Linear Optimization by Conical Projection*
- **Author(s)**: Evgeni Nurminski, Roman Tarasov
- **Copyright**: Copyright © 2023 Evgeni Nurminski, Roman Tarasov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03361 (`arXiv:2309.03361v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All formalizable mathematical statements in the compiled manuscript (`main.tex`, Introduction and Sections 1–3) are formalized under standard Lean axioms:

- **Introduction — Primal–Dual Linear Programming**: Standard-form inequality linear programs $\min_{Ax \le b} cx = \max_{uA = c,\, u \le 0} ub$, weak duality, strong duality under joint feasibility, and exact equivalence between joint primal–dual optimality and feasibility for the primal–dual inequality system.
- **Section 1 — Projections, Support Functions, and Conical Reduction**:
  - Euclidean nonnegative orthant, standard simplex, row subspaces, metric projection onto closed convex sets (attainment, $1$-Lipschitz continuity, idempotence), and orthogonal subspace decomposition $p = \Pi_L(p) + \Pi_{L^\perp}(p)$.
  - Lower support functions $(X)_z = \min_{x \in X} xz$, epigraph and upper-bounded epigraph reductions for nonlinear minimization, and asymptotic convergence $\lim_{\tau \to \infty} c \cdot \Pi_X(x^0 - \tau c) = (X)_c$ with explicit $O(1/\tau)$ convergence rates.
  - Exact finite-threshold projection equivalence: when $\min_{x \in X} cx$ over a polyhedron $X = \{x : Ax \le b\}$ has a unique solution $x^\star$, there exists $\theta_c > 0$ such that $\Pi_X(x^0 - \theta c) = x^\star$ for all $\theta \ge \theta_c$.
  - Translation to the least-norm problem on $X_{\theta,c} = \{y : Ay \le b - A(x^0 - \theta c)\}$ and exact solution recovery via orthogonal projection $(y^c, \xi)$ of $(\mathbf{0}, 1)$ onto the finitely generated cone $\mathrm{Co}([A, -b^c])$: $x^\star = \frac{1}{\xi - 1} y^c + (x^0 - \theta c)$.
- **Section 2 — Inside-Out Homogenization and Saddle-Point Duality**:
  - Outer half-space versus inner extreme-point convex-hull representation $X = \mathrm{co}(\mathrm{Ext}(X))$ for bounded polytopes.
  - Homogenized least-norm problem $\min_{\bar{A}\bar{x} \le 0,\, \bar{e}\bar{x} = 1} \frac{1}{2}\|\bar{x}\|^2$, Lagrangian saddle-point strong duality with optimal value $\frac{1}{2\gamma^2}$ at $\theta^\star = \frac{1}{\gamma^2}$, and exact primal recovery $\bar{x}^\star = \theta^\star(\bar{e} - z^\star) = (x^\star, 1)$.
- **Section 3 — Benchmark Linear Program Formulations**:
  - Equivalence of box-constrained cone test problems $\{x : Ax \le \mathbf{0},\, -g \le x \le f\}$ with stacked half-space systems $\bar{A}x \le \bar{b}$, feasibility of $\mathbf{0}$, boundedness of the feasible polytope, and exact invariance under orthogonal variable transformations $x = Qz$.
  - Note: Section 3 also reports empirical GNU Octave / GLPK runtime and accuracy plots, which are numerical experiment observations rather than mathematical theorems.

Four sign and formula discrepancies identified during formalization are documented with compiling Lean counterexamples and proved repairs in `## Formalization Notes`.

## Module Structure

| Module | Paper Section | Key Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2309_03361/`](Papers/arxiv_2309_03361/) | Entry module | Re-exports all paper modules (`arXiv:2309.03361v1`) |
| [`Papers/arxiv_2309_03361/Preliminaries.lean`](Papers/arxiv_2309_03361/Preliminaries.lean) | Introduction, Sec. 1.1–1.2 | LP duality, projections, epigraphs, Theorem 1 |
| [`Papers/arxiv_2309_03361/ConicalReduction.lean`](Papers/arxiv_2309_03361/ConicalReduction.lean) | Sec. 1.3 | Theorem 2, shifted least-norm, Algorithm 1 |
| [`Papers/arxiv_2309_03361/InsideOut.lean`](Papers/arxiv_2309_03361/InsideOut.lean) | Sec. 2, Sec. 3 | Polytope hull, saddle duality, test LPs |
| `## Formalization Notes` | — | Statement discrepancies and Lean counterexamples |
