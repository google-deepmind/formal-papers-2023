# Hausdorff Dimension of Exceptional Sets Arising in $\theta$-Expansions (`arXiv:2309.12662v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

During the formalization of Gabriela Ileana Sebe and Dan Lascu, *Hausdorff dimension of exceptional sets arising in $\theta$-expansions* (`arXiv:2309.12662v1`, `main.tex`), the following boundary and threshold discrepancies in compiled claims and proof steps were identified, verified via explicit counterexamples in Lean 4, and resolved in the formalized statements and proofs.

---

### 1. Section 3, Equation `(3.1)` (`main.tex`, lines 296–305): Endpoint Membership in Fundamental Cylinders $I_n(a_1, \dots, a_n)$ when $m \ge 2$

- **Source statement**: Equation `(3.1)` states that for any $n \in \mathbb{N}_+$ and $(a_1, \dots, a_n) \in \mathbb{N}_m^n$,
  $$I_n(a_1, \dots, a_n) = \widetilde{I}_n(a_1, \dots, a_n)$$
  (understood inside $\Omega = [0, \theta) \setminus \mathbb{Q}$), where $\widetilde{I}_n(a_1, \dots, a_n) = \left[\frac{p_n}{q_n}, \frac{p_n + \theta p_{n-1}}{q_n + \theta q_{n-1}}\right)$ for even $n$ and $\left(\frac{p_n + \theta p_{n-1}}{q_n + \theta q_{n-1}}, \frac{p_n}{q_n}\right]$ for odd $n$.
- **Note**: Unlike regular continued fractions ($m = 1$), when $m \ge 2$ ($\theta = 1/\sqrt{m} \notin \mathbb{Q}$) and the terminal partial quotient satisfies $a_n = m$, the endpoint $p_n / q_n$ can be irrational (hence in $\Omega$) while having a different $(n-1)$-st partial quotient, so $p_n/q_n \in \widetilde{I}_n(a_1, \dots, a_n) \cap \Omega$ whereas $p_n/q_n \notin I_n(a_1, \dots, a_n)$.
- **Formal counterexample**: In [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean), `counterexample_eq_3_1_endpoint` proves for $m = 2$ ($\theta = 1/\sqrt{2}$) and $(a_1, a_2) = (2, 2)$ that the endpoint $x = p_2(2, 2) / q_2(2, 2) = \sqrt{2}/3$ satisfies $x \in \widetilde{I}_2(2, 2) \cap \Omega$ (`cylinderHalfOpen 2 [2, 2] ∩ omegaSet 2`) while $x \notin I_2(2, 2)$ (`cylinder 2 [2, 2]`) because $a_1(x) = 3 \ne 2$.
- **Amended statements**: [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) proves the universal inclusion `cylinder_subset_cylinderHalfOpen` ($I_n(l) \subseteq \widetilde{I}_n(l) \cap \Omega$), the interior inclusion `cylinderOpen_inter_omegaSet_subset_cylinder` ($\mathring{I}_n(l) \cap \Omega \subseteq I_n(l)$), and the complete characterization over all $n \ge 1$ and $(a_1, \dots, a_n) \in \mathbb{N}_m^n$:
  - `cylinder_eq_halfOpen_inter_of_gt`: $I_n(a_1, \dots, a_n) = \widetilde{I}_n(a_1, \dots, a_n) \cap \Omega$ whenever $a_n \ge m + 1$;
  - `cylinder_eq_open_inter_of_eq`: $I_n(a_1, \dots, a_n) = \mathring{I}_n(a_1, \dots, a_n) \cap \Omega$ whenever $a_n = m$ and $n \ge 1$ (and at $n = 1$, `cylinder_eq_halfOpen_inter_of_length_one` shows $I_1(a_1) = \widetilde{I}_1(a_1) \cap \Omega$ also holds for every $a_1 \ge m$, since $p_1(m)/q_1(m) = \theta \notin \Omega$).

---

### 2. Section 1, Introduction (`main.tex`, line 143): Finite vs. Infinite $\theta$-Expansions of Irrational and Rational Points when $m \ge 2$

- **Source statement**: Section 1 states that every irrational $x \in (0, \theta) \setminus \mathbb{Q} = \Omega$ has an infinite $\theta$-expansion (and treats finite expansions as rational convergents $p_n(x)/q_n(x)$).
- **Note**: For $m \ge 2$ ($\theta = 1/\sqrt{m}$ is irrational), $\Omega$ contains points whose $\theta$-expansion terminates at $0$ after finitely many steps, while rational points in $[0, \theta)$ can have infinite periodic $\theta$-expansions.
- **Formal counterexamples**: In [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) for $m = 2$ ($\theta = 1/\sqrt{2}$):
  - `counterexample_irrational_finite_theta_expansion` proves that $x = \sqrt{2}/3 \in \Omega$ satisfies $a_1(x) = 3$ and $a_2(x) = \infty$;
  - `counterexample_rational_infinite_theta_expansion` proves that $z = 1/2 \in [0, 1/\sqrt{2}) \setminus \Omega$ has the infinite periodic expansion $[2\theta, \overline{2\theta, 4\theta}]$ with $2 \le a_n(z) \le 4$ for all $n \ge 1$.
- **Amended statements**: Reconstructibility from digits (`eq_infThetaEval_of_digit_ne_top`) and non-termination against finite branches (`infThetaEval_ne_finThetaEvalReal_zero`) explicitly track finiteness of all partial quotients $a_n(x) \in \mathbb{N}$ rather than equating irrationality with having an infinite $\theta$-expansion.

---

### 3. Section 4, Proof of Proposition  (`main.tex`, line 620): Non-Strictness of $q_{n-2} < M q_{n-2}$ at $M = m = 1$ and $n = 1$

- **Source statement**: In the proof of Proposition  (stated for $M \ge m$), line 620 invokes the strict inequality $q_{n-2} < M q_{n-2}$ to derive a strict upper bound on $(M\theta q_{n-1} + q_{n-2})^{1-s}((M+1)\theta q_{n-1} + q_{n-2})^{1-s}$.
- **Note**: When $M = m = 1$ (e.g. $n = 2$, $q_0 = 1$), $M q_{n-2} = q_{n-2}$; similarly, when $n = 1$, $q_{-1} = 0$, so $M q_{n-2} = q_{n-2} = 0$.
- **Formal counterexample**: In [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean), `counterexample_prop_3_4_step_not_strict` verifies both boundary instances ($m = M = 1$ on $l = [1]$ and $l = []$).
- **Amended proof**: Proposition  itself holds for all $1 \le m \le M$; in [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean), `dimH_exceptionalBounded_le` establishes the full statement using the non-strict bounds $q_{n-2} \le M q_{n-2} \le M\theta q_{n-1}$ and $q_{n-2} \le \frac{M+1}{m} q_{n-2} = (M+1)\theta^2 q_{n-2}$, covering $M = m = 1$ and $n = 1$ uniformly.

---

### 4. Section 5, Definition of $E_M(\eta)$, Proof of Lemma , and Lower Bound on $\dim_H(E_M(\eta))$ (`main.tex`, lines 738–740, 826, 851, and 1041): Initial Index Threshold $k_0(\eta, M)$ and Non-Monotonicity of $\{\beta_k(\eta)\}_{k \ge 2}$

- **Source statements**:
  1. For $\eta > 0$ and $M \in \mathbb{N}_m$, $E_M(\eta)$ is defined with $a_{k^2}(x) = \beta_k(\eta) := \left\lfloor \frac{\eta k^2}{\log\log k^2} \right\rfloor$ for all $k \ge 2$, and line 1041 asserts $\dim_H(E_M(\eta)) \ge 1 - \frac{2(m+1)}{(M+1)\log(m+1)}$ for all $M > 2m + 1$.
  2. In the proof of Lemma  (lines 826 and 851), the sequence $\{\beta_k(\eta)\}_{k \ge 2}$ (and $\{\alpha_{n_k}\}_{k \ge 1}$) is stated to be increasing.
- **Discrepancies**:
  1. Because $\beta_k(\eta) \to \infty$ only as $k \to \infty$, when $\eta > 0$ is small one can have $\beta_k(\eta) < m$ at small indices $k \ge 2$. Since every $x \in \Omega$ with $a_n(x) < \infty$ satisfies $a_n(x) \ge m$, the unshifted set $E_M(\eta)$ can be empty (hence of Hausdorff dimension $0$) even when $M > 2m + 1$.
  2. The sequence $\{\beta_k(\eta)\}_{k \ge 2}$ is not monotone increasing at small indices $k$.
- **Formal counterexamples**: In [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean):
  - `counterexample_exceptionalMaxGrowthBounded_empty` proves for $m = 2$, $M = 6 > 2m + 1$, and $\eta = 1/10$ that $\beta_2(1/10) < 2$, $E_6(1/10) = \emptyset$, and $\dim_H(E_6(1/10)) = 0 < 1 - \frac{2(2+1)}{(6+1)\log(2+1)}$;
  - `counterexample_betaSeq_not_monotone` proves for $\eta = 1/2$ that $\beta_2(1/2) \ge 6 > 5 \ge \beta_3(1/2)$.
- **Amended statements & proofs**:
  - [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean), [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean), and [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean) define both the unshifted set $E_M(\eta)$ (`exceptionalMaxGrowthBounded`) and the threshold-shifted family $E_M(\eta, k_0)$ (`exceptionalMaxGrowthBoundedFrom m M η k₀`, setting $a_{k^2}(x) = \beta_k(\eta)$ for $k \ge k_0$ and $a_{k^2}(x) = m$ for $2 \le k < k_0$). Both satisfy Lemma  (`exceptionalMaxGrowthBounded_subset_exceptionalMaxGrowth` and `exceptionalMaxGrowthBoundedFrom_subset_exceptionalMaxGrowth`), and numbered equation `(5.9)` holds unconditionally (`dimH_image_collapseMap_le` and `dimH_image_collapseMap_exceptionalMaxGrowthBounded_le`). Under the sharp nonemptiness condition $\beta_k(\eta) \ge m$ for all $k \ge k_0$ (necessary by `betaSeq_ge_of_nonempty_exceptionalMaxGrowthBoundedFrom`, depending only on $m$ and $\eta$), [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean) proves `dimH_exceptionalBounded_le_exceptionalMaxGrowthBoundedFrom` ($\dim_H(E_M) \le \dim_H(E_M(\eta, k_0))$), `dimH_exceptionalMaxGrowthBoundedFrom_ge`, the unshifted $k_0 = 2$ chain `dimH_exceptionalMaxGrowthBounded_ge`, and the full main theorem `dimH_exceptionalMaxGrowth_eq_one` (: $\dim_H(E(\eta)) = 1$ for all $\eta \ge 0$).
  - [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean) proves `betaSeq_mono_of_le` ($\beta_j(\eta) \le \beta_k(\eta)$ for all $16 \le j \le k$ and $\eta \ge 0$), and [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean) proves Lemma  (`diam_cylinder_admissible_ge_pow`) for all $k_0 \ge 2$ by bounding the finite prefix $2 \le j \le 16$ separately from the monotone tail $j > 16$.

---

### 5. Section 5, Image of the Collapsing Map $f$ (`main.tex`, lines 983 and 1028–1029): Rational Values in $f(E_M(\eta)) \setminus E_M$ when $m \ge 2$

- **Source statement**: Lines 983 and 1028–1029 state that $f$ maps $E_M(\eta)$ into $E_M$ ($f(E_M(\eta)) \subseteq E_M$) and conclude $f(E_M(\eta)) = E_M$.
- **Note**: When $m \ge 2$, deleting the square-index partial quotients of an irrational $x \in E_M(\eta)$ can produce an infinite $\theta$-expansion whose limit $f(x)$ is rational (cf. Item 2 above), so $f(x) \notin \Omega$ and hence $f(x) \notin E_M \subseteq \Omega$. Conversely, inserting $\{\beta_k(\eta)\}_{k \ge 2}$ into $y \in E_M$ can land in $\mathbb{Q}$ for at most countably many points $y \in E_M$.
- **Formal counterexample**: In [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean), `counterexample_collapseMap_not_mem_exceptionalBounded` proves for $m = 2$ ($\theta = 1/\sqrt{2}$) and $M = 6 > 2m + 1$ that there exist $\eta > 0$ (satisfying $\beta_k(\eta) \ge 6$ for all $k \ge 2$) and $x \in E_6(\eta)$ such that $f(x) = 1/2 \in \mathbb{Q}$ and $f(x) \notin E_6$.
- **Amended statements**: In [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean):
  - `collapseMap_mem_exceptionalBounded` proves $f(x) \in E_M$ whenever $x \in E_M(\eta, k_0)$ and $f(x) \in \Omega$;
  - `symmDiff_image_collapseMap_countable` proves that whenever $\beta_k(\eta) \ge m$ for all $k \ge k_0$, the symmetric difference $f(E_M(\eta, k_0)) \mathbin{\triangle} E_M$ is countable (consisting solely of rational boundary points);
  - `dimH_image_collapseMap_eq` deduces $\dim_H(f(E_M(\eta, k_0))) = \dim_H(E_M)$, preserving the Hausdorff dimension chain in `(5.9)` and Theorem .

## Source & Attribution

- **Title**: *Hausdorff dimension of exceptional sets arising in $\theta$-expansions*
- **Author(s)**: Gabriela Ileana Sebe, Dan Lascu
- **Copyright**: Copyright © 2023 Gabriela Ileana Sebe, Dan Lascu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12662 (`arXiv:2309.12662v1`, `main.tex`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview and Formalization Scope

This directory contains a complete formalization in Lean 4 (`v4.36.0`, under standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`) of the preprint *Hausdorff dimension of exceptional sets arising in $\theta$-expansions* by Gabriela Ileana Sebe and Dan Lascu (`arXiv:2309.12662v1`).

For a fixed integer $m \ge 1$ and $\theta = 1 / \sqrt{m}$, every $x \in [0, \theta)$ has a $\theta$-expansion governed by the generalized Gauss map $T_\theta : [0, \theta] \to [0, \theta]$ and partial quotients $a_n(x) \in \mathbb{N}_\infty$. Working on $\Omega = [0, \theta) \setminus \mathbb{Q}$, the formalization covers:

1. **Metric & continuant foundations (Sections 1–3)**: Hölder Hausdorff dimension inequality, continuant recurrences, Cassini's determinant identity, denominator lower bounds (`(1.5)`–`(1.8)`), exponential denominator growth and single-digit deletion bounds, fundamental cylinder intervals $I_n(a_1, \dots, a_n)$ and exact diameters (`(3.1)`–`(3.5)`), and convergence/digit recovery for infinite $\theta$-expansions.
2. **Jarník-type dimension bounds (Section 4)**: Mass-distribution lower bound criterion, cylinder-covering upper bound criterion, explicit two-sided bounds on $\dim_H(E_M)$, $\dim_H(E) = 1$ for bounded-digit irrationals $E = \bigcup_{M \ge m} E_M$, and strict improvement over Jarník's regular continued fraction bounds (`(3.6)`).
3. **Extreme-value exceptional sets (Section 5)**: Full Hausdorff dimension $\dim_H(E(0)) = 1$, inclusion $E_M(\eta, k_0) \subseteq E(\eta)$, admissible cylinder and fundamental-interval intersection decompositions (`(5.2)`), multi-index continuant deletion and admissible cylinder diameter lower bounds, separation gap bounds, local $\frac{1}{1+\varepsilon}$-Hölder continuity and dimension preservation of the square-index collapsing map $f$, and the main theorem $\dim_H(E(\eta)) = 1$ for all $\eta \ge 0$.

All definitions, lemmas, theorems, and local instances are scoped inside `namespace Papers.arxiv_2309_12662` and re-exported by [`Papers/arxiv_2309_12662/`](Papers/arxiv_2309_12662/). Boundary and threshold clarifications observed during formalization are documented with explicit Lean counterexamples and amended statements in `## Formalization Notes`.

---

## Module Structure

| Module | Lines | Summary of Formalized Content |
|:--- |:---: |:--- |
| [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean) | 881 | Core definitions ($\theta$, $T_\theta$, $a_n(x)$, $\Omega$, $L_n(x)$, $p_n, q_n$, cylinders $I_n$, sets $E_M, E_M^n, E, E(\eta), E_M(\eta, k_0)$, `khintchineConst`, `finThetaEval`, `infThetaEval`) and `@[simp]`/`_iff` API |
| [`Basic.lean`](Papers/arxiv_2309_12662/Basic.lean) | 1128 | Hölder Hausdorff dimension bound, continuant identities (`(1.5)`–`(1.8)`), single-digit deletion bounds, and Möbius interval characterizations (`(3.1)`) |
| [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) | 1238 | Cylinder endpoint dichotomy (`(3.1)`), exact diameters and prefix partitions (`(3.2)`–`(3.5)`), infinite $\theta$-expansion convergence & digit recovery, countable difference invariance, and Section 1 / eq. `(3.1)` counterexamples |
| [`MeasureLowerBound.lean`](Papers/arxiv_2309_12662/MeasureLowerBound.lean) | 1185 | Endpoint separation, telescoping continuant sum identity (`(3.9)`), and mass-distribution lower bound criterion |
| [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean) | 879 | Explicit lower bound on $\dim_H(E_M)$, covering upper bound criterion, explicit upper bound on $\dim_H(E_M)$, $\dim_H(E) = 1$, and strict improvement over Jarník's RCF bounds (`(3.6)`) |
| [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean) | 781 | $\dim_H(E(0)) = 1$, inclusion $E_M(\eta, k_0) \subseteq E(\eta)$, eventual monotonicity & divergence of $\beta_k(\eta)$, and non-square index combinatorics (`(5.3)`) |
| [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean) | 1482 | Admissible cylinder & fundamental-interval decompositions (`(5.2)`), multi-index continuant deletion, admissible cylinder diameter lower bound, separation gap bound, and Section 5 counterexamples |
| [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean) | 853 | Square-index collapsing map `collapseMap`, local $\frac{1}{1+\varepsilon}$-Hölder & dimension contraction bounds (`(5.9)`), countable symmetric difference and equal dimension with $E_M$, sharp dimension lower bounds on $E_M(\eta, k_0)$ and $E_M(\eta)$, main theorem $\dim_H(E(\eta)) = 1$, and rational image witness |

---

## Source Correspondence

| Source Reference (`main.tex`, `arXiv:2309.12662v1`) | Lean Declaration(s) in `Papers.arxiv_2309_12662` | Module |
|:--- |:--- |:--- |
| Parameter $\theta^2 = 1/m$, $T_\theta$, $a_n(x)$, $\Omega$, $L_n(x)$ (Sec. 1) | `theta`, `gaussMap`, `digitOne`, `digit`, `omegaSet`, `maxDigit`, `maxDigitNat` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean) |
| Convergent recurrences, Cassini identity, & denominator bounds `(1.5)`–`(1.8)` | `convDen`, `convNum`, `convDen_append_singleton`, `convNum_append_singleton`, `convNumPrev_mul_convDen_sub`, `convDen_ge_theta`, `convDen_ge_div_two_mul_theta_sq` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`Basic.lean`](Papers/arxiv_2309_12662/Basic.lean) |
| Lemma  (Hölder Hausdorff dimension bound) | `holder_dimH_image_le`, `holder_dimH_image_le_Ico` | [`Basic.lean`](Papers/arxiv_2309_12662/Basic.lean) |
| Fundamental interval $I_n$ & endpoint characterization `(3.1)` | `cylinder`, `cylinderOpen`, `cylinderHalfOpen`, `cylinderClosed`, `cylinder_eq_halfOpen_inter_of_gt`, `cylinder_eq_open_inter_of_eq`, `cylinder_eq_halfOpen_inter_of_length_one` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) |
| Exact cylinder length & estimates `(3.2)`–`(3.3)` | `ediam_cylinder`, `diam_cylinder`, `diam_cylinder_bounds`, `diam_cylinder_append_singleton` | [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) |
| Lemma (i) (Exponential denominator lower bound) | `convDen_ge_pow` | [`Basic.lean`](Papers/arxiv_2309_12662/Basic.lean) |
| Lemma (ii) (Single-digit deletion bounds) | `convDen_eraseIdx_mul_bounds`, `convDen_div_eraseIdx_bounds` | [`Basic.lean`](Papers/arxiv_2309_12662/Basic.lean) |
| Bounded-digit sets $E_M, E_M^n, E$ & cylinder partitions `(3.4)`–`(3.5)` | `exceptionalBounded`, `exceptionalBoundedPrefix`, `exceptionalBoundedSet`, `iInter_exceptionalBoundedPrefix_eq`, `exceptionalBoundedPrefix_eq_biUnion_cylinder` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`Cylinders.lean`](Papers/arxiv_2309_12662/Cylinders.lean) |
| Lemma  (Mass-distribution lower bound) | `dimH_bounded_ge_of_cylinder_sum_le` | [`MeasureLowerBound.lean`](Papers/arxiv_2309_12662/MeasureLowerBound.lean) |
| Proposition  (Explicit lower bound on $\dim_H(E_M)$) | `dimH_exceptionalBounded_ge` | [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean) |
| Lemma  (Cylinder-covering upper bound) | `dimH_bounded_le_of_cylinder_sum_ge` | [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean) |
| Proposition  (Explicit upper bound on $\dim_H(E_M)$) | `dimH_exceptionalBounded_le` | [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean) |
| Proposition  & comparison with Jarník's RCF bounds `(3.6)` | `dimH_exceptionalBounded_bounds`, `dimH_exceptionalBoundedSet_eq_one`, `jarnik_rcf_bounds_strict_improvement` | [`Jarnik.lean`](Papers/arxiv_2309_12662/Jarnik.lean) |
| Exceptional set $E(\eta)$ `(1.9)` & Lemma  ($\dim_H(E(0)) = 1$) | `exceptionalMaxGrowth`, `dimH_exceptionalMaxGrowth_zero` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean) |
| Shifted/unshifted sets $E_M(\eta, k_0)$, $E_M(\eta)$ & Lemma  | `betaSeq`, `exceptionalMaxGrowthBoundedFrom`, `exceptionalMaxGrowthBounded`, `exceptionalMaxGrowthBoundedFrom_subset_exceptionalMaxGrowth`, `exceptionalMaxGrowthBounded_subset_exceptionalMaxGrowth` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean) |
| Fundamental intervals $J_n$ & intersection decompositions `(5.1)`–`(5.2)` | `admissiblePrefixFrom`, `admissiblePrefix`, `fundamentalIvlFrom`, `fundamentalIvl`, `fundamentalIvlFrom_inter_eq`, `exceptionalMaxGrowthBoundedFrom_eq_iInter_cylinder`, `exceptionalMaxGrowthBoundedFrom_eq_iInter_fundamentalIvlFrom`, `exceptionalMaxGrowthBounded_eq_iInter_cylinder`, `exceptionalMaxGrowthBounded_eq_iInter_fundamentalIvl` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean) |
| Non-square index count $c(n) < \sqrt{n}$ & block reduction `(5.3)` | `squareIndexCount`, `squareIndexCount_lt_sqrt`, `deleteSquareIndices`, `deleteSquareIndices_mem_Icc` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeBlocks.lean`](Papers/arxiv_2309_12662/ExtremeBlocks.lean) |
| Lemma  (Admissible cylinder diameter lower bound) | `convDen_le_convDen_deleteSquareIndices_mul`, `diam_cylinder_admissible_ge_pow` | [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean) |
| Lemma  (Separation gap bound with $\mathcal{K}(\theta, M)$) | `khintchineConst`, `exists_common_prefix_of_mem_exceptionalMaxGrowthBoundedFrom`, `gap_le_mul_diam_of_admissible` | [`Defs.lean`](Papers/arxiv_2309_12662/Defs.lean), [`ExtremeCylinders.lean`](Papers/arxiv_2309_12662/ExtremeCylinders.lean) |
| Collapsing map $f$, Hölder contraction `(5.9)`, & $\dim_H(E_M(\eta, k_0))$ lower bound | `collapseMap`, `holder_collapseMap_on_small_ball`, `dimH_image_collapseMap_le`, `dimH_image_collapseMap_exceptionalMaxGrowthBounded_le`, `symmDiff_image_collapseMap_countable`, `dimH_image_collapseMap_eq`, `betaSeq_ge_of_nonempty_exceptionalMaxGrowthBoundedFrom`, `dimH_exceptionalBounded_le_exceptionalMaxGrowthBoundedFrom`, `dimH_exceptionalMaxGrowthBoundedFrom_ge`, `dimH_exceptionalMaxGrowthBounded_ge` | [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean) |
| Theorem  ($\dim_H(E(\eta)) = 1$ for all $\eta \ge 0$) | `dimH_exceptionalMaxGrowth_eq_one` | [`MainResult.lean`](Papers/arxiv_2309_12662/MainResult.lean) |
