# Dispersal-Enhanced Resilience in Two-Patch Metapopulations (`arXiv:2308.01364v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results in Marc Jorba-Cuscó, Ruth I. Oliva-Zúniga, Josep
Sardanyés, and Daniel Pérez-Palau, *Optimal dispersal and diffusion-enhanced robustness in two-patch
metapopulations: origin's saddle-source nature matters* (`arXiv:2308.01364v2`). All definitions,
lemmas, theorems, corollaries, and remarks of the paper are proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or `megatheorem`s.

## Formalization Notes

The notes below record verified statement discrepancies encountered while formalizing Marc Jorba-Cuscó,
Ruth I. Oliva-Zúniga, Josep Sardanyés, and Daniel Pérez-Palau, *Optimal dispersal and
diffusion-enhanced robustness in two-patch metapopulations: origin's saddle-source nature matters*
(`arXiv:2308.01364v2`, compiled source `def_arXive.tex`). Standard
positivity conventions on model parameters (`r > 0`, `k > 0`, `D ≥ 0` or `D > 0` where required)
and division-by-zero guards are incorporated silently into the Lean signatures without being treated
as source discrepancies.

### 1. Inverted Inequality Direction in Lemma 2.2 (`def_arXive.tex:238-254`)

- **Compiled source statement**: Lemma 2.2 (`def_arXive.tex:238-240`) states:
  *"The origin is a repelling node for $r < D / (1 - D)$ and a saddle for $r > D / (1 - D)$,"*
  and lines `251-253` state that $\lambda_-$ *"is negative for $r > r^* := D / (1 - D)$ and
  positive for $r < r^*$."*
- **Note**: At the origin $(0, 0)$, the Jacobian matrix
  $J(0, 0) = \begin{pmatrix} 1 - D & D \\ D & r - D \end{pmatrix}$ has trace
  $\mathrm{tr}\,J(0, 0) = 1 - 2 D + r$ and determinant
  $\det J(0, 0) = (1 - D)(r - D) - D^2 = r(1 - D) - D = r - D(1 + r)$.
  Since $\lambda_+ > 0$ for all $r > 0$ and $D \ge 0$, the sign of $\lambda_-$ agrees with the sign
  of $\det J(0, 0)$:
  - $\lambda_- > 0$ (repelling node) holds if and only if $D < r / (1 + r)$, which for $0 \le D < 1$
    is equivalent to $r > D / (1 - D)$ (and is impossible for $D \ge 1$ when $r > 0$).
  - $\lambda_- < 0$ (saddle) holds if and only if $D > r / (1 + r)$, which for $0 \le D < 1$ is
    equivalent to $r < D / (1 - D)$ (and holds for all $r > 0$ when $D \ge 1$).
  Note that both Figure 1 (`def_arXive.tex:225`) and Theorem 2.4(3)–(4) (`def_arXive.tex:367-368`)
  state the stability regimes in the equivalent dispersal form $D < r / (1 + r)$ (source) and
  $D > r / (1 + r)$ (saddle); the inequality direction was inverted only when solving
  $D = r / (1 + r)$ for $r = D / (1 - D)$ in Lemma 2.2.
- **Counterexamples & formal repair**:
  - For $(r, k, D) = (2, 1, 1/3)$, one has $0 < D < 1$ and $r = 2 > 1/2 = D / (1 - D)$, yet
    $\lambda_- = (7 - \sqrt{13}) / 6 > 0$ and $\lambda_+ = (7 + \sqrt{13}) / 6 > 0$, so the origin
    is a repelling node rather than a saddle (`lem_ori_sign_counterexample_source` in
    `Papers/arxiv_2308_01364/EquilibriaBifurcation.lean`).
  - For $(r, k, D) = (1/4, 1, 1/2)$, one has $0 < D < 1$ and $r = 1/4 < 1 = D / (1 - D)$, yet
    $\det J(0, 0) = -3/8 < 0$ and $\lambda_- < 0 < \lambda_+$, so the origin is a saddle rather
    than a repelling node (`lem_ori_sign_counterexample_saddle` in
    `Papers/arxiv_2308_01364/EquilibriaBifurcation.lean`).
  - Amended theorems `origin_repelling_node_iff` and `origin_saddle_iff` in
    `Papers/arxiv_2308_01364/EquilibriaBifurcation.lean` prove the exact characterization in terms
    of $D < r / (1 + r)$ (equivalently $D < 1 \wedge D / (1 - D) < r$ for $D \ge 0$) and
    $D > r / (1 + r)$.

### 2. First-Quadrant Containment of the Nullcline Region in Remark 3 (`def_arXive.tex:340-346`)

- **Compiled source statement**: Following Lemma 2.3 (`def_arXive.tex:281-284`,
  which holds *"For any positive values of $r$, $k$ and $D$"*), Remark 3 (`def_arXive.tex:341-342`)
  states: *"The first quadrant is also positively invariant. The region enclosed by the nullclines
  is not contained in it (see Figure 3)."*
- **Note**: In Figure 3, $D = 0.4 < 1$, so the
  vertical nullcline $x_2 = (x_1^2 - (1 - D)x_1) / D$ dips into $\{x_2 < 0\}$ on $(0, 1 - D)$ and
  the enclosed region indeed extends outside $[0, \infty)^2$. However, when $D \ge 1$ and
  $D \ge r$, both nullcline parabolas have non-negative linear coefficients on $[0, \infty)$, and
  any point $(x_1, x_2)$ satisfying $g_v(x_1) \le x_2$ and $g_h(x_2) \le x_1$ lies inside the
  closed first quadrant $[0, \infty)^2$ (while the intersection $\mathcal{I}^+$ with $[0, \infty)^2$
  remains compact and positively invariant for all $r, k, D > 0$). Also note that in the proof of
  Lemma 2.3 (`def_arXive.tex:295-297`), the derivatives of $g_v$ and $g_h$ at their nonzero axis
  intercepts $N_1 = (1 - D, 0)$ and $N_2 = (0, k(r - D)/r)$ are $(1 - D)/D$ and $(r - D)/D$ rather
  than $D - D^2$ and $D(-D + r)/\alpha$.
- **Counterexample & formal repair**:
  - For $(r, k, D) = (1, 1, 2)$, the point $(1/2, 1/2)$ lies in the nullcline-enclosed region and
    the entire region is contained in $[0, \infty)^2$ (`rmk_pir_containment_counterexample` in
    `Papers/arxiv_2308_01364/NullclinesInvariance.lean`).
  - Amended theorem `nullclineRegion_not_subset_closedQuadrant_iff` in
    `Papers/arxiv_2308_01364/NullclinesInvariance.lean` proves that for $r, k, D > 0$,
    $\neg (\text{nullclineRegion } r\ k\ D \subseteq [0, \infty)^2) \iff D < 1 \vee D < r$, while
    `isPositivelyInvariant_posNullclineRegion` holds unconditionally for all $k \ne 0$ and $D > 0$.

### 3. Finite-Dispersal Attainment Along the Critical Curve in Theorem 4.4 (`def_arXive.tex:824-831`)

- **Compiled source statement**: Theorem 4.4 (`def_arXive.tex:830`) states unconditionally after
  establishing $\Omega(D) \le \Omega^*$: *"Moreover, this bound is sharp: There exist $D^*$ for
  which $\Omega(D^*) = \Omega^*$."*
- **Note**: Maximizing $x_1 + x_2$ on the equilibrium ellipse yields the unique
  maximizer $p^* = (a / \sqrt{a + b} + 1/2,\, b / \sqrt{a + b} + k/2)$. Its coordinates satisfy
  $p^*_1 = p^*_2$ if and only if $k = k^*(r) := r(3 + r) / (1 + 3 r)$. When $r = 1$ and
  $k = k^*(1) = 1$, $p^* = (1, 1)$ is indeed an equilibrium for every $D \in \mathbb{R}$ with
  $\Omega(D) = 2 = \Omega^*$. However, when $r \ne 1$ and $k = k^*(r)$, one has
  $p^*_1 = p^*_2 = 2 r / (1 + 3 r) \notin \{0, 1\}$, so the first equilibrium equation
  $x_1(1 - x_1) + D(x_2 - x_1) = x_1(1 - x_1) = 0$ fails for every finite $D \in \mathbb{R}$. As
  noted immediately afterward in Remark 5 (`def_arXive.tex:947-950`), along $k = k^*(r)$ the bound
  $\Omega^*$ is achieved only asymptotically in the perfect-mixing limit $D \to +\infty$, not at a
  finite $D^* \in \mathbb{R}$.
- **Counterexample & formal repair**:
  - For $(r, k) = (3/2, 27/22)$ (where $r \ne 1$ and $k = k^*(3/2) = 27/22$), the unique ellipse
    maximizer is $(9/8, 9/8)$ with $\Omega^* = 9/4$, and no real $D \in \mathbb{R}$ admits an
    equilibrium summing to $9/4$; in particular $\Omega(D) < \Omega^*$ for all $D \ge 0$
    (`thm_odr_attainment_counterexample` in `Papers/arxiv_2308_01364/OptimalDispersal.lean`).
  - Amended theorems `exists_equilibrium_eq_optimalTotalPop_iff` and
    `tendsto_totalPop_critCarryingCap` in `Papers/arxiv_2308_01364/OptimalDispersal.lean` prove
    finite-dispersal attainment for $r = 1 \vee k \ne k^*(r)$ together with asymptotic attainment
    $\lim_{D \to +\infty} \Omega(D) = \Omega^*$ for all $r > 0$ along $k = k^*(r)$.

### 4. Symmetric Monotone-Increasing Regime and Boundary Line in Corollary 4.5 (`def_arXive.tex:919-930`)

- **Compiled source statement**: After classifying finite positive attainment $D^* > 0$ into
  (1) $r > 1 \wedge k > k^*(r)$ and (2) $r < 1 \wedge k < k^*(r)$, Corollary 4.5
  (`def_arXive.tex:928-930`) states:
  *"Moreover, if $r < 1$ and $k^*(r) < k < 1$ then $\Omega'(D) > 0$ for $D > 0$. In any other case,
  $\Omega(D) < 1 + k$ if $D > 0$."*
- **Note**: As illustrated in Figure 6 (`def_arXive.tex:894-902`) and discussed in
  `def_arXive.tex:897-899`, there are **two** symmetric grey parameter wedges where $D^* < 0$ (or
  $D^* = \infty$ on the boundary $k = k^*(r)$ for $r \ne 1$) while
  $\Omega'(0) = (1/r - 1)(1 - k) > 0$, so $\Omega'(D) > 0$ and $\Omega(D) > 1 + k$ for all $D > 0$:
  1. the lower grey wedge $r < 1$ and $k^*(r) \le k < 1$ (stated in Corollary 4.5), and
  2. the symmetric upper grey wedge $r > 1$ and $1 < k \le k^*(r)$ (depicted in Figure 6 and Figure
     7(c) at $r = 1.5, k = k^*(1.5)$, where $\Omega(D) > 1 + k$ for all $D > 0$, contradicting the
     residual clause $\Omega(D) < 1 + k$).
  Additionally, along the horizontal line $k = 1$ (for any $r > 0$), the coexistence equilibrium is
  identically $P_3(D) = (1, 1)$ for all $D \ge 0$, so $\Omega(D) = 2 = 1 + k$ is constant rather
  than strictly less than $1 + k$.
- **Counterexamples & formal repair**:
  - For $(r, k) = (2, 6/5)$ (satisfying $r > 1$ and $1 < k = 6/5 < 10/7 = k^*(2)$), one has
    $\Omega'(D) > 0$ and $\Omega(D) > 1 + k = 11/5$ for every $D > 0$
    (`cor_btp_upper_grey_counterexample` in `Papers/arxiv_2308_01364/OptimalDispersal.lean`).
  - For $(r, k, D) = (2, 1, 1)$, one has $P_3(1) = (1, 1)$ and $\Omega(1) = 2 = 1 + k$
    (`cor_btp_k_eq_one_counterexample` in `Papers/arxiv_2308_01364/OptimalDispersal.lean`).
  - Amended theorems in `Papers/arxiv_2308_01364/OptimalDispersal.lean` give the complete
    partition of $(r, k) \in (0, \infty)^2$: finite positive maximum when
    $(r > 1 \wedge k > k^*(r)) \vee (r < 1 \wedge k < k^*(r))$, strict monotonicity $\Omega'(D) > 0$
    and $\Omega(D) > 1 + k$ on both grey wedges
    $(r < 1 \wedge k^*(r) \le k < 1) \vee (r > 1 \wedge 1 < k \le k^*(r))$, constancy
    $\Omega(D) = 2 = 1 + k$ for $k = 1$, and strict decrease $\Omega(D) < 1 + k$ for all $D > 0$
    precisely when $(r < 1 \wedge k > 1) \vee (r > 1 \wedge k < 1) \vee (r = 1 \wedge k \ne 1)$.

### 5. Dimensional Dispersal Pullback Factor in Section 5 (`def_arXive.tex:1042`)

- **Compiled source statement**: In Section 5 (`def_arXive.tex:1042`), pulling back dimensionless
  units to the dimensional system $\dot{X}_i = r_i X_i (1 - X_i / k_i) + \overline{D}(X_j - X_i)$
  is stated as $\overline{\Omega}^* = \frac{1}{2}\bigl(\sqrt{(k_1 + k_2)^2 + \frac{(r_1 - r_2)^2}{r_1 r_2} k_1 k_2} + k_1 + k_2\bigr)$
  together with $\overline{D}^* = D^* / r_1$.
- **Note**: Dividing $\dot{X}_i$ by $k_1 r_1$ with $x_i = X_i / k_1$ and
  dimensionless time $t = r_1 t_{\mathrm{dim}}$ (`def_arXive.tex:141-150`) gives the dimensionless
  dispersal parameter $D = \overline{D} / r_1$. Consequently, pulling back the optimal dimensionless
  dispersal $D^*$ to dimensional units multiplies rather than divides by $r_1$:
  $\overline{D}^* = r_1 D^*$.
- **Counterexample & formal repair**:
  - For $(r_1, r_2, k_1, k_2) = (2, 3, 1, 2)$, one has $r = 3/2 > 1$ and $k = 2 > 27/22 = k^*(3/2)$;
    at $\overline{D} = D^* / r_1$, every coexistence equilibrium of the dimensional system has total
    population strictly smaller than $\overline{\Omega}^*$, whereas $\overline{D}^* = r_1 D^*$
    attains $\overline{\Omega}^*$ (`sec_con_dimensional_dispersal_counterexample` and
    `dimensionalOptimalDispersal_achieves_optimum` in
    `Papers/arxiv_2308_01364/OptimalDispersal.lean`).

## Source & Attribution

- **Title**: *Dispersal-enhanced resilience in two-patch metapopulations: origin's instability type matters* (TeX manuscript title: *Optimal dispersal and diffusion-enhanced robustness in two-patch metapopulations: origin's saddle-source nature matters*)
- **Author(s)**: Marc Jorba-Cuscó, Ruth I. Oliva-Zúniga, Josep Sardanyés, Daniel Pérez-Palau
- **Copyright**: Copyright © 2023 Marc Jorba-Cuscó, Ruth I. Oliva-Zúniga, Josep Sardanyés, Daniel Pérez-Palau (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.01364 (`arXiv:2308.01364v2`); DOI: https://doi.org/10.1007/s12064-023-00411-2; arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: Every mathematical definition, lemma, theorem, corollary, and analytical
  remark in Sections 2, 4, and 5 of `def_arXive.tex` (`arXiv:2308.01364v2`):
  - **Section 2.1**: dimensional and dimensionless two-patch logistic ODEs
    (Equations (1)–(2)); isolation of $x_2$ (Equation (3)), equilibrium quartic
    (Equation (4)), and equilibrium cardinality in $\{2, 3, 4\}$ (Lemma 2.1); uniform
    $D \to \infty$ polynomial limit and perfect-mixing total population $\lim_{D \to \infty} \Omega(D) = 2(k + k r)/(r + k)$
    (Remark 1, Equation (5)); root multiplicity of zero at $D = r / (1 + r)$ and $k = 1 / r^2$
    (Remark 2); origin Jacobian eigenvalues and repelling-node vs. saddle bifurcation
    (Lemma 2.2, repaired per `## Formalization Notes` §1); vertical and horizontal nullclines, positive
    invariance of the nullcline-enclosed region, closed/open first quadrants, and $\mathcal{I}^+$,
    and characterization of when the nullcline region extends outside $[0, \infty)^2$
    (Lemma 2.3, Remark 3, `## Formalization Notes` §2); unstable eigenvector direction into
    $\mathcal{I}^+$ (Remark 4); and global dynamics (Theorem 2.4): absence of
    periodic orbits, global asymptotic stability of the unique coexistence equilibrium $P_3(D)$ in
    $(0, \infty)^2$, infinitely many orbit-distinct heteroclinic connections from $P_0 = (0, 0)$ to
    $P_3(D)$ for $0 \le D < r/(1+r)$, and existence and uniqueness of the heteroclinic orbit up to
    time shift for $D > r/(1+r)$.
  - **Section 2.2**: adapted difference/sum coordinates $(y_1, y_2) = (x_1 - x_2, x_1 + x_2)$
    for $r = 1$ (Equation (6)) and symmetric $r = k = 1$ (Equation (7)), symmetric equilibria $P_0, P_1, P_2, P_3$
    and pitchfork collision at $D = 1/2$, positive invariance of the ecologically admissible cone,
    vertical-axis heteroclinic connection and horizontal repulsion ($y_2 < 1 - 2 D$ when $0 < D < 1/2$)
    vs. global exponential horizontal attraction ($D > 1/2$), and second-order unstable-manifold
    parameterization coefficients $a = (1 - k) / (4 k (1 + 2 D))$, $b = -(1 + k) / (4 k)$.
  - **Section 4 & Section 5**: smoothness of $P_3(D)$ and
    the derivative $\Omega'(0) = (1/r - 1)(1 - k)$ (Lemma 4.1); equilibrium ellipse containment
    (Lemma 4.2, Equation (8)) and inverse dispersal map (Lemma 4.3, Equation (9));
    Lagrange-multiplier upper bound $\Omega(D) \le \Omega^*$ (Theorem 4.4, Equation (10)) and
    finite vs. asymptotic attainment (`## Formalization Notes` §3); full parameter-plane $(r, k)$ classification
    of positive optimal dispersal $D^* > 0$, monotone-increasing wedges $\Omega'(D) > 0$, constant
    line $k = 1$, and detrimental regimes $\Omega(D) < 1 + k$ (Corollary 4.5 and Remark 5,
    repaired per `## Formalization Notes` §4); and pullback to dimensional units $\overline{\Omega}^*$ and
    $\overline{D}^* = r_1 D^*$ (`## Formalization Notes` §5).
- **Non-theorem empirical boundary**: Section 3 consists purely of Monte Carlo
  numerical simulations of uniform random population subtractions over a $500 \times 250$ grid and
  empirical plots (Figure 5), containing no mathematical theorems, lemmas, propositions, or
  analytical claims beyond the deterministic Section 2 mechanisms formalized above.

## Module Map

- `Papers/arxiv_2308_01364/`: Umbrella export module.
- `Papers/arxiv_2308_01364/Defs.lean`: Dimensional and dimensionless vector fields, quadrants,
  equilibria, isolation quartic, origin Jacobian/eigenpairs, nullclines, normal-form coordinates,
  equilibrium ellipse, unique coexistence equilibrium $P_3(D)$, and total population $\Omega(D)$.
- `Papers/arxiv_2308_01364/EquilibriaBifurcation.lean`: Lemma 2.1, quartic polynomial
  limit in Remark 1, Remark 2, Lemma 2.2 (with discrepancy
  counterexamples), and Remark 4.
- `Papers/arxiv_2308_01364/NullclinesInvariance.lean`: Lemma 2.3, Remark 3 (with
  non-containment characterization and counterexample), and global forward ODE well-posedness.
- `Papers/arxiv_2308_01364/GlobalDynamics.lean`: Theorem 2.4 (exact gradient potential,
  absence of periodic orbits, global asymptotic stability of $P_3(D)$, and source vs. saddle
  heteroclinic orbit structure).
- `Papers/arxiv_2308_01364/HeteroclinicNormalForm.lean`: Section 2.2: $(y_1, y_2)$
  normal-form conjugacy (Equations (6)–(7)), symmetric pitchfork equilibria, horizontal
  attraction/repulsion of $\{y_1 = 0\}$, and second-order parameterization jet $(a, b)$.
- `Papers/arxiv_2308_01364/EquilibriumEllipse.lean`: Lemma 4.2, Lemma 4.3,
  implicit-function smoothness of $P_3(D)$ and $\Omega(D)$, Lemma 4.1,
  and perfect-mixing limit $\lim_{D \to \infty} \Omega(D)$ (Remark 1).
- `Papers/arxiv_2308_01364/OptimalDispersal.lean`: Theorem 4.4, Corollary 4.5,
  Remark 5, dimensional pullback formulas, and discrepancy counterexamples.
- `## Formalization Notes`: Collegial documentation and compiling counterexamples for
  statement discrepancies in Lemma 2.2, Remark 3, Theorem 4.4, Corollary 4.5, and Section 5.
