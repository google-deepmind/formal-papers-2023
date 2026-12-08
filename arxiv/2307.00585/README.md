# Monotonic Convergence of Positive Radial Solutions for General Quasilinear Elliptic Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Daniel Devine and Paschalis Karageorgis, *"Monotonic convergence of positive radial solutions for general quasilinear elliptic systems"*, `arXiv:2307.00585v1` (*Nonlinearity*, 2024, DOI: `10.1088/1361-6544/ad2633`).

## Formalization Notes

1. **Component-wise non-constancy hypothesis in Lemma 2.1, Lemma 2.2, and Theorem 1.1 (`arXiv:2307.00585v1`, Section 2, Lemmas 2.1–2.2, and Section 1, Theorem 1.1)**:
   - **Note**: Lemmas 2.1–2.2 and Theorem 1.1 assume that $(u, v)$ is a "non-constant" positive radial solution of (2.1) / (1.1). When $\alpha > 0$ and $g_3(0) > 0$, a pair $(u, v)$ can be non-constant as a pair while having $u$ constant ($u' \equiv 0$) and $v$ strictly increasing and convex. Specifically, for Lemmas 2.1–2.2 under `(B1)`, taking $p = 2$, $n = 2$, $\alpha = 1$, $f_1(r) = 1$, $f_2(r) = 4$, $g_1(s) = s + 1$, $g_2(s) = 1$, and $g_3(s) = s + 1$, the pair $(u(r), v(r)) = (1, r^2 + 1)$ satisfies the radial ODE system (2.2) on $(0, R)$ with $u, v > 0$ and $u'(0) = v'(0) = 0$, yet $u'(r) = 0$ identically on $(0, R)$, violating both $u'(r) > 0$ in Lemma 2.1 and nonexistence for $\alpha \ge p - 1$ in Lemma 2.2. The same flat-$u$ phenomenon also affects Theorem 1.1 when `(A1)`–`(A3)` and (1.3) hold with $\alpha > 0$ and $g_3(0) > 0$ (where a flat-$u$ pair has $u'(r)/u_0'(r) = 0$ identically rather than converging to $1$).
   - **Lean counterexample & resolution**: Formalized for Lemmas 2.1–2.2 under `(B1)` in [`erratum_flat_u_counterexample`](Papers/arxiv_2307_00585/MainTheorem.lean). Requiring individual non-constancy $u(0) < u(r)$ and $v(0) < v(r)$ on the radial interval (`IsRadialSysSolution.u_nontriv` and `IsRadialSysSolution.v_nontriv` in [`Defs.lean`](Papers/arxiv_2307_00585/Defs.lean)) restores Lemma 2.1 (`radial_solution_mono`), Lemma 2.2 (`radial_solution_nonexistence`), and Theorem 1.1 (`main_theorem_ball`, `main_theorem_entire`).

2. **Regularity at $s = 0$ and strict monotonicity at $k_j = 0$ in `(B2)` (`arXiv:2307.00585v1`, Section 3, p. 5, and Section 5, p. 11)**:
   - **Note**: Section 3 states `(B2)` with $g_j, h_j \in C^1([0, \infty))$ and $g_1, g_2, h_1, h_2$ strictly increasing on $(0, \infty)$, and Section 5 asserts that `(B1)`–`(B2)` hold for $h_j(s) = s^{k_j}$ ($k_j \ge 0$). For $0 < k_j < 1$, $s \mapsto s^{k_j}$ is continuous on $[0, \infty)$ and $C^1$ on $(0, \infty)$ but not differentiable at $s = 0$; for $k_1 = 0$ or $k_2 = 0$, $h_j(s) = s^0 = 1$ is constant rather than strictly increasing on $(0, \infty)$.
   - **Resolution**: None of the proofs in Sections 3–5 differentiate $g_j, h_j$ at $0$ or use strict monotonicity of $h_1, h_2$. Defining `HypB2` in [`Defs.lean`](Papers/arxiv_2307_00585/Defs.lean) via differentiability of $g_j, h_j$ on $(0, \infty)$ and strict monotonicity of $g_1, g_2$ on $(0, \infty)$ preserves every proof in Sections 3–5 and makes `hypB_of_hypA` hold for all $k_1, k_2, k_3 \ge 0$.

3. **Non-vanishing first-order ratio in the second-derivative limit (`arXiv:2307.00585v1`, Section 4, Theorem 4.1, p. 10)**:
   - **Note**: In the proof of Theorem 4.1, the second-order equation derived from Eq. (3.6) contains both $\frac{n-1}{r} u'(r)^{p-1-\alpha}$ and $(p - 1 - \alpha) u'(r)^{p-2-\alpha} u''(r)$. Passing from $\lim_{r \to \infty} u'(r)/u_0'(r) = \mathcal{W}_\infty$ to Eq. (4.5) ($\mathcal{W}_\infty^{p-1-\alpha} = \mathcal{V}_\infty^{k_1}$) is written as if the ratio of the $\frac{n-1}{r}$ term to the $u''$ term vanished as $r \to \infty$, whereas for power-law profiles $u_0(r) = C_\lambda r^\lambda$ that ratio equals $\frac{n-1}{(p - 1 - \alpha)(\lambda - 1)} > 0$.
   - **Resolution**: The claimed identities (4.5) and (4.6) hold unconditionally because combining the radial ODEs for $u$ and $u_0$ yields the exact identity
     $$\mathcal{W}(r)^{p-2-\alpha}\frac{u''(r)}{u_0''(r)} - \mathcal{W}(r)^{p-1-\alpha} = \left(1 + \frac{A_1(r)}{B_1(r)}\right)\bigl(Q_1(\mathcal{V}(r), v_0(r)) - \mathcal{W}(r)^{p-1-\alpha}\bigr)$$
     with $1 + A_1(r)/B_1(r) > 1$ for all $r > 0$. Any strict inequality between $\mathcal{W}_\infty^{p-1-\alpha}$ and $\mathcal{V}_\infty^{k_1}$ therefore bounds $u''(r)/u_0''(r)$ strictly away from $\mathcal{W}_\infty$ for all sufficiently large $r$, contradicting $\lim_{r \to \infty} u'(r)/u_0'(r) = \mathcal{W}_\infty$ by Cauchy's mean value theorem (`asymptotic_comparison` in [`Asymptotics.lean`](Papers/arxiv_2307_00585/Asymptotics.lean)).

## Source & Attribution

- **Title**: *Monotonic convergence of positive radial solutions for general quasilinear elliptic systems*
- **Author(s)**: Daniel Devine, Paschalis Karageorgis
- **Copyright**: Copyright © 2024 Daniel Devine, Paschalis Karageorgis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00585 (`arXiv:2307.00585v1`); DOI: https://doi.org/10.1088/1361-6544/ad2633; *Nonlinearity*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, structural assumptions, intermediate lemmas, comparison theorems, asymptotic convergence theorems, and main power-law convergence results in Sections 1–5 of `arXiv:2307.00585v1` are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or conditional hypotheses.

## Module Overview

| Source Section (`arXiv:2307.00585v1`) | Lean Module | Main Formalized Results |
|:--- |:--- |:--- |
| Section 1 ((1.1), (1.7), `(A1)`–`(A3)`, (1.3)) & Sections 2–3 ((2.1), (2.2), `(B1)`–`(B5)`, (3.4)) | [`Papers/arxiv_2307_00585/Defs.lean`](Papers/arxiv_2307_00585/Defs.lean) | `gradVec`, `pLaplaceFlux`, `pLaplace`, `pLaplace_radial` ($n$-dimensional radial $p$-Laplacian reduction on `EuclideanSpace ℝ (Fin n)`), `IsRadialSysSolution`, `HypB1`–`HypB5`, `HypA1`–`HypA3`, `ExistenceCond`, `OriginDecayCond`, `quotientQ`, `quotientU`, `quotientV`, `quotientW`, `quotientY`, `hypB5_of_hypB3_hypB4`, `hypB_of_hypA` |
| Section 2: Lemma 2.1, Lemma 2.2, Lemma 2.3 | [`Papers/arxiv_2307_00585/MonotonicityConvexity.lean`](Papers/arxiv_2307_00585/MonotonicityConvexity.lean) | `radial_solution_mono` ($u', v' > 0$), `radial_solution_nonexistence` (nonexistence for $\alpha \ge p - 1$), `radial_solution_convex` ($u'', v'' > 0$ and derivative growth bounds (2.3)–(2.4) for $0 \le \alpha < p - 1$) |
| Section 3: Lemma 3.1, Theorem 3.2 | [`Papers/arxiv_2307_00585/Comparison.lean`](Papers/arxiv_2307_00585/Comparison.lean) | `comparison_lemma`, `comparison_lemma_Ioi` ($u > u_0, v > v_0, u' > u_0', v' > v_0'$), `monotonic_comparison`, `monotonic_comparison_Ioi` (strict decrease of $u/u_0, v/v_0, u'/u_0', v'/v_0'$) |
| Section 4: Theorem 4.1 | [`Papers/arxiv_2307_00585/Asymptotics.lean`](Papers/arxiv_2307_00585/Asymptotics.lean) | `asymptotic_comparison` ($\mathcal{U}(r), \mathcal{V}(r), \mathcal{W}(r), \mathcal{Y}(r) \to 1$ as $r \to \infty$ on $\mathbb{R}^n$) |
| Section 1 (Theorem 1.1) & Section 5 | [`Papers/arxiv_2307_00585/MainTheorem.lean`](Papers/arxiv_2307_00585/MainTheorem.lean) | `powerLawLambda`, `powerLawMu`, `powerLawC₁`, `powerLawC₂`, `powerLawProfile_isRadialSysSolution`, `powerLawProfile_pde_solution`, `powerLawProfile_unique`, `main_theorem_ball` (Theorem 1.1(a)), `main_theorem_entire` (Theorem 1.1(b)), `intended_domain_nonvacuous`, `erratum_flat_u_counterexample` |
| Top-level barrel module | [`Papers/arxiv_2307_00585/`](Papers/arxiv_2307_00585/) | Re-exports all five formalization modules inside `namespace Papers.arxiv_2307_00585` |
