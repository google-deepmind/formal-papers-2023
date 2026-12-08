# Formalization of `arXiv:2309.09710v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Y. V. Semenova and S. G. Solodky, *"About optimization of methods for mixed derivatives of bivariate functions"* (`arXiv:2309.09710v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2309_09710`.

## Source & Attribution

- **Title**: *About optimization of methods for mixed derivatives of bivariate functions*
- **Author(s)**: Y. V. Semenova, S. G. Solodky
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.09710 (`arXiv:2309.09710v1`); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, lemmas, theorems, and remarks in `main.tex` under standard Lean axioms:

- **Section 1 (Problem Setup & Galerkin Information)**: Bivariate spaces $L_2(Q)$ and $C(Q)$ on $Q = [-1, 1]^2$, orthonormal Fourier–Legendre coefficients $\langle f, \varphi_{k, j}\rangle$ (using `Polynomial.orthonormalLegendre` from `PaperLib.Analysis.OrthogonalPolynomials.LegendreTriple`), $\ell_p$-perturbed coefficient observations ($1 \le p \le \infty$), dominating mixed smoothness spaces $L^\mu_{s, 2}(Q)$ ($1 \le s < \infty$), mixed derivative series $f^{(r_1, r_2)}$ ($r_1 \ge r_2 \ge 1$), hyperbolic-cross truncation methods $\mathcal{D}^{(r_1, r_2)}_{n, \gamma}$, worst-case algorithm error $\varepsilon_\delta$, and minimal radius of Galerkin information $R^{(r_1, r_2)}_{N, \delta}$.
- **Section 2 ($L_2(Q)$ Error Analysis)**: Approximation bounds for hyperbolic-cross truncation (Lemma 2.1), $\ell_p$-perturbation propagation bounds (Lemma 2.2), and balanced error rates in $L_2(Q)$ (Theorem 2.3).
- **Section 3 ($C(Q)$ Error Analysis)**: Uniform approximation bounds (Lemma 3.1), uniform perturbation bounds (Lemma 3.2), balanced error rates in $C(Q)$ (Theorem 3.3), and specialization to $r_1 = r_2 = 1$, $p = s = 2$ (Remark 3.4).
- **Section 4 (Minimal Radius of Galerkin Information)**: Information-theoretic lower bounds in $C(Q)$ (Theorem 4.1) and $L_2(Q)$ (Theorem 4.3), formalized under the required information-budget condition $r_1 \le N$, and sharp power-scale upper and lower bounds in $C(Q)$ (Theorem 4.2, formalized under the sharp uniform smoothness condition $\mu > 2r_1 - 1/s + 3/2$; see [Formalization Notes](#formalization-notes)) and $L_2(Q)$ (Theorem 4.4).

## Formalization Notes

1. **Smoothness threshold in Theorem 4.2 (`main.tex`, line 1309)**:
   - **Source statement**: Theorem 4.2 states the uniform-metric optimal Galerkin radius bounds for $R^{(r_1, r_2)}_{N, \delta}(L^\mu_{s, 2}, C, \ell_p)$ under the smoothness condition $\mu > 2r_1 + 1/2 - 3/s$ (for $1 \le s < \infty$ and $r_1 \ge r_2$).
   - **Discrepancy**: For every $1 \le s < \infty$, one has $2r_1 + 1/2 - 3/s < 2r_1 - 1/s + 3/2$. When $2r_1 + 1/2 - 3/s < \mu \le 2r_1 - 1/s + 3/2$, the mixed partial derivative $f^{(r_1, r_2)}$ does not converge in $C(Q)$ for all $f \in L^\mu_{s, 2}(Q)$ (cf. Section 1, Theorem 3.3 `\label{Th2}`, and Theorem 4.1 `\label{Th5.1}`, which require $\mu > 2r_1 - 1/s + 3/2$, and note that the proof of Theorem 4.2 on line 1436 deduces the upper bounds directly from Theorem 3.3 `\label{Th2}`).
   - **Counterexample & sharp repair**: In `Papers/arxiv_2309_09710/Section4OptimalC.lean`, `Papers.arxiv_2309_09710.th5_2_printed_smoothness_counterexample` constructs an explicit function $f \in L^2_{2, 2}(Q)$ with $\|f\|_{2, 2} \le 1$ (for parameters $r_1 = r_2 = 1$, $s = 2$, $\mu = 2$, which satisfy $2r_1 + 1/2 - 3/s = 1 < 2 < 3 = 2r_1 - 1/s + 3/2$) whose formal mixed-derivative series $\sum_{k, j} \langle f, \varphi_{k, j}\rangle \varphi_k^{(1)} \otimes \varphi_j^{(1)}$ fails to be summable in $C(Q)$ (diverging at $(1, 1) \in Q$). Theorems `Papers.arxiv_2309_09710.theorem_th5_2_eq`, `Papers.arxiv_2309_09710.theorem_th5_2_succ`, and `Papers.arxiv_2309_09710.theorem_th5_2_gt_succ` formalize Theorem 4.2 under the sharp uniform smoothness condition $\mu > 2r_1 - 1/s + 3/2$.

2. **Information-budget condition $r_1 \le N$ in Theorems 4.1 and 4.3 (`main.tex`, lines 1297–1304, and `\label{Th5.4}`, lines 1462–1469)**:
   - **Source statements**: Theorems 4.1 and 4.3 state lower bounds for $R^{(r_1, r_2)}_{N, \delta}(L^\mu_{s, 2}, C, \ell_p)$ and $R^{(r_1, r_2)}_{N, \delta}(L^\mu_{s, 2}, L_2, \ell_p)$ for all $N \ge (r_2^\mu \delta / \widetilde{c})^{-1/(\mu + 1/s - 1/p)}$ without explicitly requiring $r_1 \le N$.
   - **Discrepancy**: In Section 4 (`main.tex`, lines 1203–1210), bounding the $L^\mu_{s, 2}(Q)$ norm of the test function $f_1$ ($\|f_1\|_{s, \mu}^s \le \widetilde{c}^s (1 + 4^{s\mu})$, via $k \le 3N + r_1 \le 4N$) requires $r_1 \le N$ (and $N \ge 1$). When $1 \le N < r_1$, the threshold inequality $N \ge (r_2^\mu \delta / \widetilde{c})^{-1/(\mu + 1/s - 1/p)}$ can still hold while the empty admissible domain $\Omega = \emptyset$ and zero algorithm $\psi \equiv 0$ yield worst-case error strictly below the stated lower bounds.
   - **Counterexample & sharp repair**: In `Papers/arxiv_2309_09710/Section4Lower.lean`, `Papers.arxiv_2309_09710.th5_1_th5_4_printed_n_ge_counterexample` exhibits explicit parameters ($r_1 = 5$, $r_2 = 1$, $N = 1 < r_1$, $s = 2$, $p = 2$, $\delta = 1/2$, and $\mu$ sufficiently large) satisfying all printed hypotheses of Theorems 4.1 and 4.3 for which both $R^{(r_1, r_2)}_{N, \delta}(L^\mu_{s, 2}, C, \ell_p)$ and $R^{(r_1, r_2)}_{N, \delta}(L^\mu_{s, 2}, L_2, \ell_p)$ are strictly smaller than the claimed lower bounds. Theorems `Papers.arxiv_2309_09710.theorem_th5_1` and `Papers.arxiv_2309_09710.theorem_th5_4` formalize Theorems 4.1 and 4.3 under the sharp condition $r_1 \le N$.

## Module Map

- `Papers/arxiv_2309_09710/`: Root module exporting all paper modules.
- `Papers/arxiv_2309_09710/Setup.lean`: Spaces $L_2(Q)$, $C(Q)$, Fourier–Legendre coefficients, $\ell_p$ perturbation model, and $L^\mu_{s, 2}(Q)$ norms.
- `Papers/arxiv_2309_09710/Operators.lean`: Mixed derivative operators, hyperbolic-cross truncations $\mathcal{D}^{(r_1, r_2)}_{n, \gamma}$, algorithm error, and minimal Galerkin radius.
- `Papers/arxiv_2309_09710/Section2L2Helpers.lean`: Critical exponents $\gamma_{L_2, 1}, \gamma_{L_2, 2}, \gamma_{L_2, 3}, \gamma_{L_2, p}$ and squared-remainder tail and band bounds in $L_2(Q)$.
- `Papers/arxiv_2309_09710/Section2L2.lean`: Proof of Lemma 2.1.
- `Papers/arxiv_2309_09710/Section2L2Main.lean`: Proofs of Lemma 2.2, Theorem 2.3, and the $L_2(Q)$ Galerkin upper-bound bridge.
- `Papers/arxiv_2309_09710/Section3CThresholds.lean`: Critical exponents $\gamma_{C, 1}, \gamma_{C, 2}, \gamma_{C, 3}, \gamma_{C, p}$ and subcritical remainder bounds in $C(Q)$.
- `Papers/arxiv_2309_09710/Section3CHelpers.lean`: Critical and supercritical remainder bounds in $C(Q)$.
- `Papers/arxiv_2309_09710/Section3CApprox.lean`: Proof of Lemma 3.1.
- `Papers/arxiv_2309_09710/Section3CPert.lean`: Proof of Lemma 3.2.
- `Papers/arxiv_2309_09710/Section3CMain.lean`: Proofs of Theorem 3.3, Remark 3.4, and the $C(Q)$ Galerkin upper-bound bridge.
- `Papers/arxiv_2309_09710/Section4Lower.lean`: Proofs of Theorem 4.1 and Theorem 4.3, plus counterexample `th5_1_th5_4_printed_n_ge_counterexample` for $N < r_1$.
- `Papers/arxiv_2309_09710/Section4OptimalC.lean`: Proof of Theorem 4.2, counterexample for the printed smoothness condition in Theorem 4.2, and joint-hypothesis non-vacuity witness.
- `Papers/arxiv_2309_09710/Section4OptimalL2.lean`: Proof of Theorem 4.4.

## Reusable Library Modules

- `PaperLib/Analysis/OrthogonalPolynomials/LegendreDeriv.lean`: Explicit iterated derivative expansions and boundary bounds for `Polynomial.orthonormalLegendre` on $[-1, 1]$.
- `PaperLib/Analysis/Asymptotics/PowerSumBounds.lean`: Power-sum bounds, hyperbolic-cross lattice cardinalities, and shifted hyperbolic-cross double-sum estimates.
