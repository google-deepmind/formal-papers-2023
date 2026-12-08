# Sharp Upper Bounds for Integral Quantities Related to the Bellman Function of Three Variables of the Dyadic Maximal Operator

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies and typographical slips identified in the compiled LaTeX source (`main.tex`, `arXiv:2312.05498v1`) during formalization, together with their exact formalized resolutions under standard Lean axioms.

### 1. Non-Monotonicity of $F_{s_1, s_2}(t)$ Outside $\omega_q(\tau(t)) \le \frac{p}{p-1}$ (Section 4, line 618)

- **Source statement**: In Case I of Section 4 (`main.tex`, line 618), the text asserts that $F_{s_1, s_2}(\cdot)$ is strictly increasing on $[1, +\infty)$ in order to conclude that any solution $t(\beta) \in [1, t(0))$ of $F_{s_1, s_2}(t) = 0$ is unique.
- **Discrepancy and counterexample**: By definition (line 576),
  $$F_{s_1, s_2}(t) = q\bigl(p\,\omega_q(\tau(t))^{q-1} - (p - 1)\,\omega_q(\tau(t))^q\bigr)\left(t^{p-q} - \frac{s_1}{s_2}\right) - (p - q)\,s_1\,\alpha_q(s_2).$$
  Whenever $\omega_q(\tau(t)) > \frac{p}{p-1}$ (which occurs for $t$ near $1$ when $\tau(1)$ is sufficiently small), the factor $p\,\omega_q(\tau(t))^{q-1} - (p-1)\,\omega_q(\tau(t))^q$ is strictly negative, so $F_{s_1, s_2}$ can decrease on an initial subinterval of $[1, t(0)]$. In [`Papers.arxiv_2312_05498.secondApproachF_not_monotoneOn_witness`](Papers/arxiv_2312_05498/SecondApproachCalculus.lean), taking $p = 8$, $q = 2$, $s_1 = \frac{256}{3281}$, and $s_2 = \frac{4}{5}$ (realized by the non-increasing two-step profile $h(t) = 3$ on $(0, \frac{1}{2}]$ and $h(t) = 1$ on $(\frac{1}{2}, 1]$) satisfies all standing hypotheses $0 < s_1^{q-1} \le s_2^{p-1} < 1$ and $\frac{51}{50} < t(0)$, yet $F_{s_1, s_2}(\frac{51}{50}) < F_{s_1, s_2}(1)$.
- **Formalized resolution**: On the region $\{t \in [1, t(0)] \mid \omega_q(\tau(t)) \ge \frac{p}{p-1}\}$, we have $F_{s_1, s_2}(t) < 0$ strictly (`secondApproachF_neg_of_conj_le_melasOmega`), while on the complementary locus $\{t \in [1, t(0)] \mid \omega_q(\tau(t)) \le \frac{p}{p-1}\}$, $F_{s_1, s_2}$ is strictly increasing (`strictMonoOn_secondApproachF_of_melasOmega_le_conj`). Consequently, $F_{s_1, s_2}(t_1) \ge 0$ and $t_1 < t_2 \le t(0)$ always imply $F_{s_1, s_2}(t_1) < F_{s_1, s_2}(t_2)$ (`secondApproachF_lt_of_lt_of_nonneg`), so the root in $[1, t(0)]$ is still unique and both main characterizations (`isLeast_secondApproachRoot_Icc` and `isGreatest_secondApproachF_nonpos`) hold unconditionally.

### 2. Constant-Profile Boundary $(s_1, s_2) = (1, 1)$ in Theorem 4.1 (Theorem 4.1, line 580)

- **Source statement**: Theorem 4.1 (`main.tex`, lines 579–581) assumes $0 < s_1^{q-1} \le s_2^{p-1} \le 1$ and concludes that if $t'(\beta) = 0$ for some $\beta \in (0, \frac{1}{p-1})$, then $t(0) > 1$ and $t(\beta) \in [1, t(0))$.
- **Discrepancy and counterexample**: The non-constancy hypothesis $s_2 < 1$ is introduced later on line 611 rather than in the statement of Theorem 4.1. At the constant-profile boundary $(s_1, s_2) = (1, 1)$, [`Papers.arxiv_2312_05498.secondApproachRoot_one_one_eq_one`](Papers/arxiv_2312_05498/SecondApproachCurve.lean) shows $t(\beta) = 1$ identically for all $\beta \in [0, \frac{1}{p-1}]$. Hence [`Papers.arxiv_2312_05498.secondApproach_not_critical_point_one_one`](Papers/arxiv_2312_05498/SecondApproachCalculus.lean) proves that $t'(\beta) = 0$ for every $\beta \in (0, \frac{1}{p-1})$ while $t(0) = 1$, so $t(0) > 1$ and $t(\beta) < t(0)$ fail.
- **Formalized resolution**: Including the non-constancy assumption $s_2 < 1$ (line 611) restores all conclusions of Theorem 4.1 unconditionally (`secondApproach_critical_point`).

### 3. Typographical Subscript in Claim 2 (Section 4, line 489)

- **Source statement**: Line 489 states that the expressions in `(4.10)` equal $-\frac{H_p(\beta + 1)}{q\,\vartheta(\beta)}$.
- **Discrepancy and resolution**: The derivation on line 495 expands the numerator as $q(\beta + 1)^{q-1} - (q - 1)(\beta + 1)^q = H_q(\beta + 1)$ (with parameter $q$, not $p$), and equation `(4.13)` (line 522) uses $H_q(\beta + 1)$. `secondApproach_claim2` (`SecondApproachCurve.lean`) proves the exact identity with $H_q(\beta + 1)$.

### 4. Typographical Exponent in Section 4 (Section 4, line 385)

- **Source statement**: Line 385 writes $y \le x^{\frac{p-q}{p-1}} \cdot z^{\frac{q-a}{p-1}}$ (with $a$ in place of $1$).
- **Discrepancy and resolution**: Lines 124 and 655 state the exact Hölder interpolation exponent $\frac{q-1}{p-1}$. `secondApproach_moment_domain_iff` and `integral_rpow_hardyAvg_le_secondApproachOptRoot` (`MainBound.lean`) use $\frac{q-1}{p-1}$.

### 5. Parameter Specialization for Equality in Comment B (Section 2, line 190)

- **Source statement**: Comment B (`main.tex`, line 190) states that replacing $h$ by $g$ and $\kappa$ by $\kappa_0$ yields equality in `(2.2)`.
- **Discrepancy and resolution**: Whereas `(2.2)` is stated for arbitrary $\beta > 0$, equality for $g(t) = \vartheta\,t^{-1 + 1/\varepsilon_0}$ holds specifically at the minimizing parameter $\beta = \varepsilon_0 - 1 > 0$ (when $1 < \varepsilon_0 < \min(\frac{p}{p-1}, \frac{q}{q-1})$). `hardyAvg_prelim_ineq_eq_powerExtremizer` (`Preliminaries.lean`) formalizes exact equality at $\beta = \varepsilon_0 - 1$.

### 6. Implicit Nonnegativity Convention in Theorem 2.1 (Section 2, lines 142–150)

- **Source convention**: Theorem 2.1 (`main.tex`, lines 142–150) omits an explicit $\varphi \ge 0$ hypothesis, treating $\varphi^q$ as a real power in the nonnegativity convention of the introduction.
- **Formalized resolution**: `delis_nikolidakis_treeMaximal_ineq` (`Preliminaries.lean`) states `∀ x, 0 ≤ φ x` explicitly, and `delis_nikolidakis_treeMaximal_abs_ineq` records the corresponding signed formulation in terms of `|φ|`.

### 7. Positive-Denominator and Boundary Conventions in Section 3 and Claim 3

- **Source conventions**: In `(3.2)` and `(3.20)`, the ratios $s_2 = x^q / (\kappa^{q-1} y)$ and $s_1 = x^p / (\kappa^{p-1} z)$ require $y > 0$ and $z > 0$; when $h = 0$ almost everywhere on $(0, \kappa]$, both sides of `(3.20)` vanish, while for $s_1 = 1$ ($h$ a.e. constant) $\omega_p(1) = 1$ and equality holds directly (`FirstApproach.lean`). Similarly, in Section 4 (`MainBound.lean`), $y > 0$ and $z > 0$ follow from $0 < x^q / \kappa^{q-1} < y \le x^{(p-q)/(p-1)} z^{(q-1)/(p-1)}$. Finally, in Claim 3 (Section 4, lines 534–544), line 539 writes strict `>` over $s_1 \in (0, 1]$ before restricting to $s_1 \in (0, 1)$ on line 540; at the boundary $(s_1, s_2) = (1, 1)$ equality holds (`secondApproach_claim3_le`), whereas under $s_2 < 1$ strict inequality holds (`secondApproach_claim3`, `SecondApproachCurve.lean`).

## Source & Attribution

- **Title**: *Sharp upper bounds for integral quantities related to the Bellman function of three variables of the dyadic maximal operator*
- **Author(s)**: Eleftherios N. Nikolidakis
- **Copyright**: Copyright © 2023 Eleftherios N. Nikolidakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05498 (`arXiv:2312.05498v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This formalization covers all definitions, intermediate lemmas, theorems, and proofs in `arXiv:2312.05498v1` (`main.tex`), proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms:

- **Section 2 (`Preliminaries`)**: The parameter $G(p, q, \beta) = q(p-1)(\beta+1) - p(q-1)$, the three-exponent tree maximal inequality (Theorem 2.1, proved via superlevel Tonelli integration of Melas's $(p,\beta)$ inequality), the one-dimensional Hardy averaging inequalities on $(0, 1]$ (`(2.1)`) and $(0, \kappa]$ (`(2.2)`), and the power-law extremizer $g(t) = \vartheta\,t^{-1 + 1/\varepsilon_0}$ (`(2.3)`–`(2.5)`, Comments A and B).
- **Section 3 (`FirstApproach`)**: The two-stage $L^q$ Melas chain (`(3.2)`), elimination of the $L^q$ moment via Hölder's inequality (`(3.3)`–`(3.8)`), the coefficient $A_\beta$ (`(3.9)`) and auxiliary profile $h_\beta(y) = y^{p-q} - A_\beta y^p$ (`(3.10)`–`(3.11)`), Lemma 3.1 (`(3.17)`–`(3.19)`), the implicit bound $t_1(\beta)$ (`(3.12)`–`(3.13)`), and recovery of the sharp two-variable Melas $L^p$ inequality (`(3.20)`).
- **Section 4 (`SecondApproachCurve`, `SecondApproachCalculus`, `MainBound`)**: The three-variable right-hand side $T_1(\beta)$ (`(4.2)`), Claims 1–3 (`(4.7)`, `(4.10)`), existence, uniqueness, continuity, and implicit differentiation of the root curve $t(\beta) \ge 1$ on $[0, \frac{1}{p-1}]$ (`(4.4)`, `(4.5)`, `(4.15)`), strict positivity of $t'(\frac{1}{p-1})$ (`(4.17)`), the auxiliary ratio $\tau(t)$ and critical-point function $F_{s_1, s_2}(t)$, Theorem 4.1, endpoint slope equivalences at $\beta = 0$ (`(4.18)`–`(4.19)`), global minimization across Cases I–III (`secondApproachOptRoot`), the moment-domain equivalence, the comparison $t(s_1, s_2) \le \omega_p(s_1)$, the main inequality (`(4.20)`), and a concrete two-step non-vacuity witness on $(0, 1]$.

Note: Equation `(1.8)` in Section 1 introduces the general three-variable tree Bellman function $B_{p,q}^{\mathcal{T}}(f, A, F)$ as an explicit future research goal ("Our aim (in the future) is to use the results of this article in order to approach the following Bellman function problem"); all results proved in the paper itself are formalized completely.

## Module Map

- [`Papers/arxiv_2312_05498/`](Papers/arxiv_2312_05498/): Root umbrella importing all five paper modules.
- [`Papers/arxiv-2312.05498/Preliminaries.lean`](Papers/arxiv_2312_05498/Preliminaries.lean): Section 2 — `bellmanG`, `delis_nikolidakis_treeMaximal_ineq`, `hardyAvg_prelim_ineq`, `prelimPowerExtremizer`, and equality attainment at $\beta = \varepsilon_0 - 1$.
- [`Papers/arxiv-2312.05498/FirstApproach.lean`](Papers/arxiv_2312_05498/FirstApproach.lean): Section 3 — `coeffAbeta`, `auxHbeta`, `melasOmega_firstApproach_ineq` (Lemma 3.1), `firstApproachRoot`, and `integral_rpow_hardyAvg_le_melasOmega_firstApproach`.
- [`Papers/arxiv-2312.05498/SecondApproachCurve.lean`](Papers/arxiv_2312_05498/SecondApproachCurve.lean): Section 4, Part 1 — `secondApproachT1`, `secondApproach_claim2`, `secondApproach_claim3`, `secondApproachRoot`, `hasDerivAt_secondApproachRoot`, `hasDerivWithinAt_secondApproachRoot_Icc`, and `secondApproachRootSlope_conj_pos`.
- [`Papers/arxiv-2312.05498/SecondApproachCalculus.lean`](Papers/arxiv_2312_05498/SecondApproachCalculus.lean): Section 4, Part 2 — `secondApproachTau`, `secondApproachF`, `secondApproachF_not_monotoneOn_witness`, `secondApproach_critical_point` (Theorem 4.1), `secondApproach_case_I`–`III`, `secondApproachOptRoot`, `isLeast_secondApproachRoot_Icc`, and `isGreatest_secondApproachF_nonpos`.
- [`Papers/arxiv-2312.05498/MainBound.lean`](Papers/arxiv_2312_05498/MainBound.lean): Moment-domain equivalence (`secondApproach_moment_domain_iff`), Section 4 integral chain (`(4.1)`–`(4.4)`), comparison `secondApproachOptRoot_le_melasOmega`, headline theorem `integral_rpow_hardyAvg_le_secondApproachOptRoot` (`(4.20)`), and `secondApproach_twoStep_joint_witness`.

Supporting reusable library modules developed in `PaperLib`:
- `PaperLib.Analysis.Real.MelasRoot`: The Melas Bellman function $H_p(z) = p z^{p-1} - (p-1) z^p$, its canonical inverse branch $\omega_p : [0, 1] \to [1, \frac{p}{p-1}]$, and the auxiliary ratio $\alpha_q(s) = \omega_q(s)^q / s - 1$.
- `PaperLib.MeasureTheory.Integral.TreeMaximal`: Tree-like families of measurable partitions, the tree maximal operator $\mathcal{M}_{\mathcal{T}}$, Calderón–Zygmund stopping cubes, weak type $(1, 1)$, and Melas's $(p, \beta)$ inequality with superlevel localization.
- `PaperLib.MeasureTheory.Integral.HardyAveraging`: One-dimensional Hardy averaging operator on $(0, \kappa]$, superlevel stopping-time identity, exact Hardy integration by parts, Melas's $(p, \beta)$ inequality, and power-law extremizers.
