# On the Combined Inverse-Square Effect of Multiple Point Sources in Multidimensional Space

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2305.02912v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no additional axioms, megatheorems, or conditional
conjecture hypotheses.

## Formalization Notes

### Formalization and Statement Notes (`arXiv:2305.02912v1`)

The following three statement and proof notes were identified while formalizing Keaton Coletti,
Pawel Kalczynski, and Zvi Drezner, *On the Combined Inverse-Square Effect of Multiple Point Sources
in Multidimensional Space* (`arXiv:2305.02912v1`, `main.tex`). Each
item is accompanied by a compiling Lean 4 counterexample on genuine `EuclideanSpace ℝ (Fin D)`
carriers satisfying the standing assumptions of the paper, together with the sharp repaired
statement.

---

### 1. Boundedness of $\Omega$ for Attainment of a Global Minimum when $D \ge 4$

- **Source location**: Section 3, Theorem 1 (`\label{th1}`, `main.tex:89–95`), Proof of
  Theorem 1 (`main.tex:98`), and Corollary 1 (`\label{cor1}`, `main.tex:128–130`) in
  `arXiv:2305.02912v1`.
- **Note**: Although the Abstract (`main.tex:62`) and Introduction (`main.tex:76`) motivate
  $\overline{\Omega}$ as a closed region surrounded by point sources, Section 2 (`main.tex:81`),
  Theorem 1 (`main.tex:90`), its proof (`main.tex:98`: *"$J(X)$ is defined on $\overline{\Omega}$
  and hence attains a maximum and minimum in $\overline{\Omega}$"*), and Corollary 1
  (`main.tex:129`) do not explicitly assume that $\Omega$ is bounded. Because $J(X) > 0$ away from
  the sources and $\lim_{\|X\| \to \infty} J(X) = 0$:
  - For $D \le 4$, global maximum attainment and boundary exclusivity on $\overline{\Omega}$ hold
    even when $\Omega$ is unbounded
    (`Papers.arxiv_2305_02912.exists_mem_frontier_isMaxOn_inverseSquareEffect`).
  - For $D \ge 4$, boundary exclusivity of any attained global minimum on $\overline{\Omega}$ also
    holds without boundedness
    (`Papers.arxiv_2305_02912.mem_frontier_of_isMinOn_inverseSquareEffect`),
    whereas *attainment* of a global minimum on $\overline{\Omega}$ fails on unbounded exterior
    domains such as $\Omega = \{X \in \mathbb{R}^4 : \|X\| > 1\}$ outside two distinct unit-weight
    point sources in the open unit ball, where $J(X) > 0$ on $\overline{\Omega}$ and
    $\inf_{X \in \overline{\Omega}} J(X) = 0$.
- **Lean counterexample**:
  `Papers.arxiv_2305_02912.not_exists_isMinOn_inverseSquareEffect_exterior_four` in
  [`BoundaryExtrema.lean`](Papers/arxiv_2305_02912/BoundaryExtrema.lean).
- **Amended Lean statements**:
  `Papers.arxiv_2305_02912.exists_mem_frontier_isMinOn_inverseSquareEffect`,
  `Papers.arxiv_2305_02912.harmonicOnNhd_and_exists_mem_frontier_extrema_four`, and
  `Papers.arxiv_2305_02912.harmonicOnNhd_and_frontier_only_extrema_four` in
  [`BoundaryExtrema.lean`](Papers/arxiv_2305_02912/BoundaryExtrema.lean) (adding `Bornology.IsBounded Ω` for minimum
  attainment while keeping `Papers.arxiv_2305_02912.mem_frontier_of_isMinOn_inverseSquareEffect`
  and `Papers.arxiv_2305_02912.exists_mem_frontier_isMaxOn_inverseSquareEffect` free of
  boundedness).

---

### 2. Simultaneous Vanishing of Unmixed Second Coordinate Partial Derivatives at $D = 4$

- **Source location**: Section 3, Proof of Theorem 1 (`main.tex:121–124`) in
  `arXiv:2305.02912v1`.
- **Note**: In Case 1 ($D \le 4$) and Case 2 ($D \ge 4$) of the proof of Theorem 1, lines 122–123
  assert that for every $X \in \overline{\Omega}$, $\frac{d^2 J(X)}{dx_k^2} > 0$ for some $k$ (when
  $D \le 4$) and $\frac{d^2 J(X)}{dx_k^2} < 0$ for some $k$ (when $D \ge 4$). While this strict
  coordinate-second-derivative sign holds whenever $D < 4$ (where $\Delta J(X) > 0$) and whenever
  $D > 4$ (where $\Delta J(X) < 0$), at the harmonic dimension $D = 4$ all four unmixed second
  coordinate partial derivatives can vanish simultaneously at an interior point: for the two
  distinct unit-weight sources $S_1 = (0, 0, 0, 0)$ and $S_2 = (-1, -1, -1, -1)$ in $\mathbb{R}^4$
  and the bounded connected open ball $\Omega = B((1, 1, 1, 1), 1)$ (whose closure is disjoint from
  $\{S_1, S_2\}$), $\frac{\partial^2 J}{\partial x_k^2}(1, 1, 1, 1) = 0$ for every
  $k \in \{1, 2, 3, 4\}$. The conclusion of Theorem 1 at $D = 4$ nonetheless holds unconditionally
  via the strong maximum and minimum principles for subharmonic/superharmonic functions (cited on
  `main.tex:125`) combined with real-analytic non-constancy of $J$ along source rays.
- **Lean counterexample**:
  `Papers.arxiv_2305_02912.secondPartialDeriv_eq_zero_forall_four_two_sources` in
  [`BoundaryExtrema.lean`](Papers/arxiv_2305_02912/BoundaryExtrema.lean).
- **Amended Lean statements**:
  `Papers.arxiv_2305_02912.exists_secondPartialDeriv_inverseSquareEffect_pos` ($D < 4$),
  `Papers.arxiv_2305_02912.exists_secondPartialDeriv_inverseSquareEffect_neg` ($D > 4$),
  `Papers.arxiv_2305_02912.not_isLocalMax_inverseSquareEffect` ($D \le 4$), and
  `Papers.arxiv_2305_02912.not_isLocalMin_inverseSquareEffect` ($D \ge 4$) in
  [`BoundaryExtrema.lean`](Papers/arxiv_2305_02912/BoundaryExtrema.lean).

---

### 3. Minimum-Case Assured Radius Formula at $D = 1$ Reaching the Source Sphere $r = 1/2$

- **Source location**: Section 3.2 (`main.tex:216, 226`) in `arXiv:2305.02912v1`.
- **Note**: Section 3.2 studies the radius of assured increase for $D \le 3$ in the $2D$-source
  axial configuration on $\|S_i\| = \frac{1}{2}$, derives
  $r_{\max} = \sqrt{\frac{1}{\sqrt{4D}} - \frac{1}{4}}$, reports the values for $D = 2$ and $D = 3$,
  and remarks (`main.tex:226`): *"Note that all these values, for both cases, are less than 0.5 so
  that all the source points are outside $\overline{\Omega}$."* Strict inequality $r_{\max} < \frac{1}{2}$
  holds for $D \in \{2, 3\}$ (and for all $D \ge 5$), whereas at $D = 1$ the formula evaluates to
  $r_{\max} = \sqrt{\frac{1}{2} - \frac{1}{4}} = \frac{1}{2}$, so the closed ball
  $\overline{B}(0, r_{\max}) = [-\frac{1}{2}, \frac{1}{2}]$ contains both axial sources
  $\pm \frac{1}{2}$ on its boundary. Requiring $0 < r < \frac{1}{2}$ alongside $r \le r_{\max}$
  ensures $\overline{B}(0, r) \cap \{S_i\} = \varnothing$ and strict global minimization at the
  origin for all $1 \le D \le 3$.
- **Lean counterexample**: `Papers.arxiv_2305_02912.assuredIncreaseRadius_one` and
  `Papers.arxiv_2305_02912.not_disjoint_closedBall_assuredIncreaseRadius_one` in
  [`AssuredRadii.lean`](Papers/arxiv_2305_02912/AssuredRadii.lean).
- **Amended Lean statements**: `Papers.arxiv_2305_02912.assuredIncreaseRadius_lt_half`
  ($2 \le D \le 3$), `Papers.arxiv_2305_02912.isMinOn_axialInverseSquareEffect_closure_ball`
  ($1 \le D \le 3$, with $r < \frac{1}{2}$ and $r \le r_{\max}$), and
  `Papers.arxiv_2305_02912.isMinOn_axialInverseSquareEffect_assuredIncreaseRadius`
  ($2 \le D \le 3$, at $r = r_{\max}$) in [`AssuredRadii.lean`](Papers/arxiv_2305_02912/AssuredRadii.lean).

## Source & Attribution

- **Title**: *On the Combined Inverse-Square Effect of Multiple Point Sources in Multidimensional Space*
- **Authors**: Keaton Coletti, Pawel Kalczynski, and Zvi Drezner
- **Source**: [https://arxiv.org/abs/2305.02912](https://arxiv.org/abs/2305.02912) (`arXiv:2305.02912v1`, posted 2023-05-04)
- **Copyright**: Copyright © 2023 Keaton Coletti, Pawel Kalczynski, and Zvi Drezner (retained under the source license)
- **Source License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), provided without warranties of any kind (see Section 5 disclaimer of warranties in CC BY 4.0).
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_02912/` and `Papers/arxiv_2305_02912/`, together with `README.md`, constitute an AI-generated formalization adapted and modified from the source preprint `arXiv:2305.02912v1`.
- **Non-Endorsement Notice**: Nothing in this formalization implies endorsement by the original authors or licensors.

## Mathematical Scope

Let $S_1, \dots, S_n \in \mathbb{R}^D$ (`EuclideanSpace ℝ (Fin D)`) be point sources with positive
strengths $w_i > 0$, and let
$$
J(x) = \sum_{i = 1}^{n} \frac{w_i}{\|x - S_i\|^2}
$$
be their combined inverse-square effect on a region $\overline{\Omega} = \mathrm{closure}(\Omega)$
disjoint from $\{S_1, \dots, S_n\}$ for an open set $\Omega \subseteq \mathbb{R}^D$.

This formalization covers all definitions, derivative and Laplacian formulas, boundary and interior
extremum theorems, radial rational bounds, assured-extremum radii, asymptotic limits, and tabulated
numerical enclosures in `arXiv:2305.02912v1`:

1. **Regularity, Laplacian, and Local Non-Constancy (Sections 2–3)**: Away from the sources, $J$ is
   $C^\infty$, tends to $0$ along the cocompact filter, is never locally constant near any point
   when at least one positively weighted source is present, and satisfies
   $\Delta J(x) = \sum_i (8 - 2D) w_i / \|x - S_i\|^4$.
2. **Boundary Extrema via Subharmonic, Superharmonic, and Harmonic Principles (Section 3)**:
   - For $D \le 4$, $J$ is subharmonic away from the sources; whenever $J$ is non-constant on an
     open set $\Omega$ with $\overline{\Omega}$ disjoint from the sources, $J$ attains its global
     maximum over $\overline{\Omega}$ exclusively on $\partial \Omega$ (`frontier Ω`), even on
     unbounded or disconnected domains.
   - For $D \ge 4$, $J$ is superharmonic away from the sources; every global minimizer on
     $\overline{\Omega}$ lies on $\partial \Omega$, and when $\Omega$ is bounded a global minimum is
     attained on $\partial \Omega$.
   - At the critical dimension $D = 4$, $J$ is harmonic on the complement of the source set and, on
     any nonempty bounded open set $\Omega$ with $\overline{\Omega}$ disjoint from the sources,
     attains both its global maximum and its global minimum on $\partial \Omega$.
3. **Interior vs. Boundary Extrema and Assured Radii (Sections 3.1–3.2 & Section 4)**:
   - For the $2D$ unit-weight axial sources $(\pm \frac{1}{2}) e_k$ on the sphere of radius
     $\frac{1}{2}$, exact quartic sphere formulas and strict radial upper and lower bounds establish
     both interior global extrema (centered balls around the origin) and boundary-only global
     extrema (off-center balls) for $D > 4$ (maxima) and $1 \le D < 4$ (minima).
   - For $D \ge 5$, the cubic polynomial $-8 D x^3 - 6 D x^2 + \frac{13 D + 4}{2} x + \frac{4 - D}{8}$
     has a unique root $\bar{x}_D \in (0, \frac{1}{4})$, giving the radius $r_{\max}(D) = \sqrt{\bar{x}_D}$
     of assured strict global maximization at the origin, bracketed below by the linear and
     quadratic closed-form estimates whose $D \to \infty$ limits are $\sqrt{1/52}$ and
     $\sqrt{(13 - \sqrt{157})/24} = 1/\sqrt{26 + \sqrt{628}}$, together with verified $\pm 5 \times 10^{-5}$
     enclosures for all eleven dimensions reported in the text and Table 2.
   - For $1 \le D \le 3$, the quadratic root $r_{\max}(D) = \sqrt{1/\sqrt{4D} - 1/4}$ gives assured
     strict global minimization at the origin on $\overline{B}(0, r)$ whenever $0 < r < 1/2$ and
     $r \le r_{\max}(D)$ (with $r_{\max}(D) < 1/2$ for $D \in \{2, 3\}$ and $r_{\max}(1) = 1/2$).

See [Formalization Notes](#formalization-notes) for formalization and statement notes on `arXiv:2305.02912v1`.

## Section-to-Module Mapping

| Paper Section | Module | Principal Lean Declarations |
|:--- |:--- |:--- |
| Section 2 & Section 3 calculus | [`Basic.lean`](Papers/arxiv_2305_02912/Basic.lean) | `Papers.arxiv_2305_02912.inverseSquareEffect`, `Papers.arxiv_2305_02912.inverseSquareEffect_eq_sum_coord`, `Papers.arxiv_2305_02912.contDiffOn_inverseSquareEffect`, `Papers.arxiv_2305_02912.partialDeriv_inverseSquareEffect`, `Papers.arxiv_2305_02912.secondPartialDeriv_inverseSquareEffect`, `Papers.arxiv_2305_02912.laplacian_inverseSquareEffect`, `Papers.arxiv_2305_02912.tendsto_inverseSquareEffect_cocompact`, `Papers.arxiv_2305_02912.not_eventuallyEq_const_inverseSquareEffect` |
| Section 3 (`\label{th1}`, disconnected remark) | [`BoundaryExtrema.lean`](Papers/arxiv_2305_02912/BoundaryExtrema.lean) | `Papers.arxiv_2305_02912.subharmonicOn_inverseSquareEffect`, `Papers.arxiv_2305_02912.subharmonicOn_neg_inverseSquareEffect`, `Papers.arxiv_2305_02912.not_isLocalMax_inverseSquareEffect`, `Papers.arxiv_2305_02912.not_isLocalMin_inverseSquareEffect`, `Papers.arxiv_2305_02912.theorem_one`, `Papers.arxiv_2305_02912.exists_mem_frontier_isMaxOn_inverseSquareEffect`, `Papers.arxiv_2305_02912.mem_frontier_of_isMinOn_inverseSquareEffect`, `Papers.arxiv_2305_02912.exists_mem_frontier_isMinOn_inverseSquareEffect`, `Papers.arxiv_2305_02912.harmonicOnNhd_and_exists_mem_frontier_extrema_four`, `Papers.arxiv_2305_02912.harmonicOnNhd_and_frontier_only_extrema_four`, `Papers.arxiv_2305_02912.not_isPreconnected_closure_disconnectedTwoBalls` |
| Section 3.1 setup & radial bounds | [`AxialSphere.lean`](Papers/arxiv_2305_02912/AxialSphere.lean) | `Papers.arxiv_2305_02912.axialSphereSource`, `Papers.arxiv_2305_02912.tableOneSource_coord`, `Papers.arxiv_2305_02912.axialInverseSquareEffect_eq_sum_quartic`, `Papers.arxiv_2305_02912.axialInverseSquareEffect_le_upperBound`, `Papers.arxiv_2305_02912.axialInverseSquareEffect_ge_lowerBound`, `Papers.arxiv_2305_02912.axialInverseSquareEffect_sub_zero_le`, `Papers.arxiv_2305_02912.axialInverseSquareEffect_sub_zero_ge` |
| Section 3.2 assured radii & Table 2 | [`AssuredRadii.lean`](Papers/arxiv_2305_02912/AssuredRadii.lean) | `Papers.arxiv_2305_02912.assuredDecreaseRadius`, `Papers.arxiv_2305_02912.linearDecreaseRadius`, `Papers.arxiv_2305_02912.quadraticDecreaseRadius`, `Papers.arxiv_2305_02912.isMaxOn_axialInverseSquareEffect_assuredDecreaseRadius`, `Papers.arxiv_2305_02912.assuredDecreaseRadius_table_enclosures`, `Papers.arxiv_2305_02912.assuredIncreaseRadius`, `Papers.arxiv_2305_02912.isMinOn_axialInverseSquareEffect_closure_ball`, `Papers.arxiv_2305_02912.isMinOn_axialInverseSquareEffect_assuredIncreaseRadius` |
| Section 3.1 Theorem 2 & Section 4 Conclusions | [`InteriorExtrema.lean`](Papers/arxiv_2305_02912/InteriorExtrema.lean) | `Papers.arxiv_2305_02912.exists_interior_and_boundary_max_of_four_lt`, `Papers.arxiv_2305_02912.exists_interior_and_boundary_min_of_lt_four`, `Papers.arxiv_2305_02912.theorem_two_witness`, `Papers.arxiv_2305_02912.conclusions_summary` |
| Paper Umbrella | [`Papers/arxiv_2305_02912/`](Papers/arxiv_2305_02912/) | Re-exports `Basic`, `BoundaryExtrema`, `AxialSphere`, `AssuredRadii`, and `InteriorExtrema` |
