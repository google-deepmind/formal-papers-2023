# Formalization of *An exponentially shrinking problem* (`arXiv:2302.10379v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Mumtaz Hussain and Junjie Shi, *An exponentially shrinking problem*, `arXiv:2302.10379v2`
> (published in Journal of Mathematical Analysis and Applications **531** (2024), 127771).

## Formalization Notes

This document records the formalization notes identified in
`main.tex` (*An exponentially shrinking problem*, Mumtaz Hussain and
Junjie Shi, `arXiv:2302.10379v2`): exact source location, mathematical explanation of the
counterexample, compiling Lean disproof under standard Lean axioms satisfying all remaining
original hypotheses, and the sharp amended theorem.

---

## Source & Attribution

- **Title**: *An exponentially shrinking problem*
- **Author(s)**: Mumtaz Hussain, Junjie Shi
- **Copyright**: Copyright © 2023 Mumtaz Hussain, Junjie Shi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10379 (`arXiv:2302.10379v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

Exported via `Papers/arxiv_2302_10379/` (all declarations live in `namespace Papers.arxiv_2302_10379`):

| Module | Contents & Source Correspondence |
|:--- |:--- |
| `Defs.lean` | Canonical sets in `EuclideanSpace ℝ (Fin d)` (`unitHalfOpenCube`, `psiApproxCubeSet`, `expShrinkingSet`, `weightedExpShrinkingSet`, `psiShrinkingSet`, `multShrinkingSet`), growth exponents (`logGrowthLiminf`, `cumLogRatio`, `cumLogRatioLiminf`, `cumLogRatioLimsup`), simultaneous Dirichlet approximation, shifted-rational counting (`Fact`, Section 2), asymptotic growth calculus, and nonemptiness criteria. |
| `AdditiveCover.lean` | Subsequence attainment near `cumLogRatioLimsup` and iterated cube covering upper bound `dimH_expShrinkingSet_le` (Section 2.1, ). |
| `CantorFrostman.lean` | Probability-measure Mass Distribution Principle and $d$-dimensional coordinate-product tail Cantor–Frostman Hausdorff dimension lower bounds (Section 2.2). |
| `AdditiveShrinking.lean` | Exact Hausdorff dimension formulas for $\Lambda_d^{\mathbf{0}}(\tau)$ (unconditional) and $\Lambda_d^{\boldsymbol{\theta}}(\tau)$ (under rapid initial/step growth), in both general `cumLogRatioLimsup` and convergent `cumLogRatioLiminf` forms. |
| `MultiplicativeCover.lean` | Coordinate-cylinder inclusion, iterated open-box cylinder Hausdorff dimension lower bounds, and dyadic hyperbolic covering upper bound `dimH_multShrinkingSet_le` (Section 3.1, ). |
| `MultiplicativeShrinking.lean` | Index-shift identity for $h$, two-sided Hausdorff dimension bounds for $\mathcal{M}_d^{\mathbf{0}}(\tau)$ and $\mathcal{M}_d^{\boldsymbol{\theta}}(\tau)$, and the intended-domain joint non-vacuity benchmark witness ($d = 2$, $\boldsymbol{\theta} = (1 / 3, 1 / 5)$, $\tau = 1$, $q_j = 16^{3^{j-1}}$). |
| `CriticalThreshold.lean` | Critical-threshold phenomenon at $h = \tau + 1$ ( Parts (1) and (2)): finiteness with $\#\Lambda_d^{\mathbf{0}}(\tau) \le q_1^d$ under $8 < q_1^\tau$, positive Hausdorff dimension under alternating even/odd growth, and integer-sequence existence theorems for all $\tau > 0$ and $\eta > \tau + 1$. |
| `Errata.lean` | Lean 4 counterexamples under standard Lean axioms for Formalization notes A, B, and C (see `## Formalization Notes`). |

## Formalization note A — Cumulative Logarithmic Ratio Limit (`\liminf` vs. `\limsup`) in Theorems 1.1 and 3.1

1. **Source location**:
   - `main.tex` (`arXiv:2302.10379v2`), Theorem 1.1 (,
     equation , lines 514–519), Section 2.1 (lines 679–681), Section 2.2
     (lines 733–736 and 766), and Section 3 / Theorem 3.1 (, lines 785–800).

2. **Mathematical explanation**:
   Equation  defines
   $$h = \liminf_{j \to \infty} \frac{\log q_{j+1}}{\log q_j}, \qquad
     \alpha = \liminf_{j \to \infty} \frac{\log q_1 + \cdots + \log q_{j-1}}{\log q_j}.$$
   In both the covering upper bound (line 680) and the Cantor–Frostman lower bound (line 733), one
   evaluates
   $$\liminf_{j \to \infty} \bigl(1 - \tau r_j\bigr), \qquad
     r_j = \frac{\sum_{i=1}^{j-1} \log q_i}{\log q_j}.$$
   Because $-\tau < 0$, $\liminf_{j \to \infty} (1 - \tau r_j) = 1 - \tau \limsup_{j \to \infty}
   r_j$, not $1 - \tau \liminf_{j \to \infty} r_j$. Whenever $(r_j)$ oscillates with
   $\liminf_{j \to \infty} r_j < \limsup_{j \to \infty} r_j$, the true Hausdorff dimension involves
   $\alpha_{\sup} = \limsup_{j \to \infty} r_j$ (`Papers.arxiv_2302_10379.cumLogRatioLimsup`),
   which is strictly smaller than the literal formula using $\alpha = \liminf_{j \to \infty} r_j$
   (`Papers.arxiv_2302_10379.cumLogRatioLiminf`).

   Specifically, let $d = 1$, $\boldsymbol{\theta} = \mathbf{0}$, $\tau = 1$, and $q_j = 16^{e_j}$
   where $e_{2m+1} = 18^m$ and $e_{2m+2} = 3 \cdot 18^m$ (`Papers.arxiv_2302_10379.altTowerSeq`).
   Consecutive logarithmic ratios alternate between $3$ and $6$, so $h = 3 > 2 = \tau + 1$ (and
   rapid step growth $4 q_j^2 \le q_{j+1}$ also holds for all $j \ge 1$). Along odd and even
   indices, $r_{2m+1} \to 4 / 17$ and $r_{2m+2} \to 7 / 17$, giving
   $\mathrm{cumLogRatioLiminf}(q) = 4 / 17$ and $\mathrm{cumLogRatioLimsup}(q) = 7 / 17$. The actual
   Hausdorff dimension is
   $$\dim_H\bigl(\Lambda_1^{\mathbf{0}}(1)\bigr)
     = \dim_H\bigl(\mathcal{M}_1^{\mathbf{0}}(1)\bigr)
     = \frac{1 - 7 / 17}{2} = \frac{5}{17},$$
   whereas the literal  expression evaluates to
   $\frac{1 - 4 / 17}{2} = \frac{13}{34} > \frac{5}{17}$, refuting both the equality in Theorem 1.1
   and the lower bound in Theorem 3.1.

3. **Compiling Lean disproof (`Papers/arxiv_2302_10379/Errata.lean`)**:
   - Hypothesis verification: `Papers.arxiv_2302_10379.one_le_altTowerSeq`,
     `Papers.arxiv_2302_10379.step_growth_altTowerSeq`,
     `Papers.arxiv_2302_10379.logGrowthLiminf_altTowerSeq`,
     `Papers.arxiv_2302_10379.two_lt_logGrowthLiminf_altTowerSeq`,
     `Papers.arxiv_2302_10379.cumLogRatioLiminf_altTowerSeq`,
     `Papers.arxiv_2302_10379.cumLogRatioLimsup_altTowerSeq`.
   - Exact dimension & disproofs:
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_one_altTowerSeq_zero`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_one_altTowerSeq_ne_liminf_formula`,
     `Papers.arxiv_2302_10379.not_liminf_formula_le_dimH_multShrinkingSet_one_altTowerSeq`.

4. **Amended theorems**:
   - General unconditional `cumLogRatioLimsup` formulas/bounds:
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_le` (`AdditiveCover.lean`),
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_zero`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_of_growth` (`AdditiveShrinking.lean`),
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_zero_bounds`,
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_bounds_of_growth`
     (`MultiplicativeShrinking.lean`).
   - Convergent-ratio specializations recovering `cumLogRatioLiminf` whenever `cumLogRatio`
     converges: `Papers.arxiv_2302_10379.dimH_expShrinkingSet_zero_eq_liminf_of_tendsto`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_eq_liminf_of_growth_of_tendsto`
     (`AdditiveShrinking.lean`),
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_zero_bounds_liminf_of_tendsto`,
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_bounds_liminf_of_growth_of_tendsto`
     (`MultiplicativeShrinking.lean`).

---

## Formalization note B — Inhomogeneous Early-Stage Emptiness in Theorems 1.1 and 3.1

1. **Source location**:
   - `main.tex` (`arXiv:2302.10379v2`), Theorem 1.1 (,
     lines 514–519) and Theorem 3.1 (, lines 798–800).

2. **Mathematical explanation**:
   Both $\Lambda_d^{\boldsymbol{\theta}}(\tau)$ and $\mathcal{M}_d^{\boldsymbol{\theta}}(\tau)$
   impose Diophantine inequalities **for all** $j \ge 1$, whereas $h > \tau + 1$ constrains only the
   asymptotic tail $j \to \infty$. When $\boldsymbol{\theta} = \mathbf{0}$, points in a small
   neighborhood $(0, \varepsilon)^d$ satisfy any finite initial prefix of stages automatically, so
   no extra hypothesis on early denominators is needed. When $\boldsymbol{\theta} \ne \mathbf{0}$,
   however, finitely many initial denominators can create incompatible congruence-like intervals and
   force the entire shrinking set to be empty ($\dim_H = 0$), even when `cumLogRatio` converges so
   that Formalization note A does not occur.

   Specifically, set $\tau = 1$, $\boldsymbol{\theta} = (1 / 2, 1 / 2) \in [0, 1)^2$, and define
   `Papers.arxiv_2302_10379.earlyCollisionSeq` by $q_1 = 100$, $q_2 = 200$, $q_3 = 400$, and
   $q_j = 16^{3^{j-1}}$ for $j \ge 4$. Then $q_j \ge 1$ for all $j \ge 1$, $h = 3 > 2 = \tau + 1$,
   and $\lim_{j \to \infty} \mathrm{cumLogRatio}(q, j) = 1 / 2$ (so both `cumLogRatioLiminf` and
   `cumLogRatioLimsup` equal $1 / 2$). Yet for any $x \in \mathcal{M}_2^{(1/2, 1/2)}(1)$ and each
   $j \in \{1, 2, 3\}$, $\|q_j x_0 - 1 / 2\| \cdot \|q_j x_1 - 1 / 2\| < q_j^{-1} \le 1 / 100$
   forces some coordinate $i_j \in \{0, 1\}$ to satisfy $\|q_j x_{i_j} - 1 / 2\| < 1 / 10$. By
   pigeonhole across $j \in \{1, 2, 3\}$, two stages $1 \le a < b \le 3$ share a coordinate $y$ with
   $q_b / q_a = 2 k$ ($k \in \{1, 2\}$), implying simultaneously that $q_b y$ lies within $4 / 10$
   of an integer and within $1 / 10$ of a half-integer—impossible. Hence
   $\mathcal{M}_2^{(1/2, 1/2)}(1) = \Lambda_2^{(1/2, 1/2)}(1) = \emptyset$ (and likewise
   $\Lambda_1^{1/2}(1) = \emptyset$), giving Hausdorff dimension $0$ rather than $1 / 2$ in Theorem
   1.1 or $\ge 5 / 4$ in Theorem 3.1.

3. **Compiling Lean disproof (`Papers/arxiv_2302_10379/Errata.lean`)**:
   - Hypothesis verification: `Papers.arxiv_2302_10379.one_le_earlyCollisionSeq`,
     `Papers.arxiv_2302_10379.halfShiftSingle_mem_Ico`,
     `Papers.arxiv_2302_10379.halfShiftPair_mem_Ico`,
     `Papers.arxiv_2302_10379.logGrowthLiminf_earlyCollisionSeq`,
     `Papers.arxiv_2302_10379.tendsto_cumLogRatio_earlyCollisionSeq`,
     `Papers.arxiv_2302_10379.cumLogRatioLiminf_earlyCollisionSeq`,
     `Papers.arxiv_2302_10379.cumLogRatioLimsup_earlyCollisionSeq`.
   - Emptiness & disproofs:
     `Papers.arxiv_2302_10379.multShrinkingSet_two_earlyCollisionSeq_halfShiftPair_eq_empty`,
     `Papers.arxiv_2302_10379.expShrinkingSet_two_earlyCollisionSeq_halfShiftPair_eq_empty`,
     `Papers.arxiv_2302_10379.expShrinkingSet_one_earlyCollisionSeq_halfShiftSingle_eq_empty`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_two_earlyCollisionSeq_ne_formula`,
     `Papers.arxiv_2302_10379.not_lower_bound_le_dimH_multShrinkingSet_two_earlyCollisionSeq`.

4. **Amended theorems**:
   - Unconditional homogeneous theorems ($\boldsymbol{\theta} = \mathbf{0}$):
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_zero`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_zero_eq_liminf_of_tendsto`
     (`AdditiveShrinking.lean`),
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_zero_bounds`,
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_zero_bounds_liminf_of_tendsto`
     (`MultiplicativeShrinking.lean`).
   - Inhomogeneous theorems under explicit initial and step separation ($q_1 \ge 4$,
     $q_1^\tau > 2$, $\theta_i \in [0, 1)$, and $4 q_j^{\tau + 1} \le q_{j+1}$ for $j \ge 1$):
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_of_growth`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_eq_liminf_of_growth_of_tendsto`
     (`AdditiveShrinking.lean`),
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_bounds_of_growth`,
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_bounds_liminf_of_growth_of_tendsto`
     (`MultiplicativeShrinking.lean`), jointly witnessed on $(d = 2, \boldsymbol{\theta} = (1 / 3,
     1 / 5), \tau = 1, q_j = 16^{3^{j-1}})$ by
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_cubicTowerSeq_inhomShiftPair` and
     `Papers.arxiv_2302_10379.dimH_multShrinkingSet_cubicTowerSeq_inhomShiftPair_bounds`.

---

## Formalization note C — Omitted Sharp Initial Threshold $8 < q_1^\tau$ in Remark 1.2(1)

1. **Source location**:
   - `main.tex` (`arXiv:2302.10379v2`), Remark 1.2(1) (,
     lines 554–565).

2. **Mathematical explanation**:
   Lines 554–557 assume only $\tau > 0$, $\boldsymbol{\theta} = \mathbf{0}$, and
   $$\frac{1}{8} q_j^{\tau + 1} \le q_{j+1} \le \frac{1}{4} q_j^{1 + \tau} \qquad \text{for all }
     j \ge 1,$$
   claiming both $h = 1 + \tau$ and finiteness of $\Lambda_1^{\mathbf{0}}(\tau)$, before observing
   mid-proof at line 560 *"Note that if $q_1$ is large enough..."*. Without the strict initial bound
   $8 < q_1^\tau$, the constant sequence $q_j = 8$ at $\tau = 1$
   (`Papers.arxiv_2302_10379.constEightSeq`) lies on the exact boundary $q_1^\tau = 8$ and
   satisfies $\frac{1}{8} \cdot 8^2 = 8 \le q_{j+1} \le 16 = \frac{1}{4} \cdot 8^2$ for every
   $j \ge 1$, yet $h = \mathrm{logGrowthLiminf}(q) = 1 \ne 2 = 1 + \tau$ and
   $\Lambda_1^{\mathbf{0}}(1)$ contains the open interval $(0, 1 / 64)$, so it is infinite and has
   Hausdorff dimension $1$.

3. **Compiling Lean disproof (`Papers/arxiv_2302_10379/Errata.lean`)**:
   - Hypothesis verification at the boundary $q_1^\tau = 8$:
     `Papers.arxiv_2302_10379.critical_step_bounds_constEightSeq`.
   - Disproofs of $h = 1 + \tau$ and finiteness:
     `Papers.arxiv_2302_10379.logGrowthLiminf_constEightSeq`,
     `Papers.arxiv_2302_10379.logGrowthLiminf_constEightSeq_ne`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_one_constEightSeq_zero`,
     `Papers.arxiv_2302_10379.infinite_expShrinkingSet_one_constEightSeq_zero`.

4. **Amended theorems (`Papers/arxiv_2302_10379/CriticalThreshold.lean`)**:
   - Under the sharp initial bound $8 < (q_1 : \mathbb{R})^\tau$:
     `Papers.arxiv_2302_10379.tendsto_log_div_of_critical_bounds`,
     `Papers.arxiv_2302_10379.logGrowthLiminf_eq_of_critical_bounds`,
     `Papers.arxiv_2302_10379.finite_expShrinkingSet_zero_of_critical_bounds`,
     `Papers.arxiv_2302_10379.ncard_expShrinkingSet_zero_le_pow_of_critical_bounds`,
     `Papers.arxiv_2302_10379.dimH_expShrinkingSet_zero_eq_zero_of_critical_bounds`,
     `Papers.arxiv_2302_10379.finite_expShrinkingSet_one_zero_of_critical_bounds`, and the
     realization theorem `Papers.arxiv_2302_10379.exists_seq_critical_finite` for all $\tau > 0$.

---

## Minor Typographical Notes (No Hypothesis Changes Required)

- In Theorem 3.1 (, line 799), the displayed inequality writes
  $\mathcal{M}_d^{\boldsymbol{\theta}}(\tau)$ in place of
  $\dim_H \mathcal{M}_d^{\boldsymbol{\theta}}(\tau)$; all theorems in `MultiplicativeCover.lean` and
  `MultiplicativeShrinking.lean` state the bounds on `dimH (multShrinkingSet d q θ τ)`.
- In Remark 1.2(2) (, lines 588–591), the intermediate heuristic display writes
  $q_{2j+1}^{-\tau}$ before passing to the actual approximation order $q_{2j}^{-\tau(2 + \tau)}$
  and omits stage $j = 1$ when writing set equality for $\bar{q}_j = q_{2j}$; intersecting the
  $\bar{q}$-shrinking set with $(-\infty, q_1^{-(\tau + 1)})^d$ handles stage $j = 1$ cleanly
  without adding any hypothesis to
  `Papers.arxiv_2302_10379.pos_dimH_expShrinkingSet_one_zero_of_even_odd_growth`.
