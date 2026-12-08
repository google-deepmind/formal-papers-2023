# Analytic Aspects of Generalized Central Trinomial Coefficients (`arXiv:2303.06922`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Huyile Liang, Yaling Wang, and Yi Wang, *Analytic aspects of generalized central trinomial coefficients* (`arXiv:2303.06922`, *Journal of Mathematical Analysis and Applications*, 2023).

## Source & Attribution

- **Title**: *Analytic aspects of generalized central trinomial coefficients*
- **Author(s)**: Huyile Liang, Yaling Wang, Yi Wang
- **Copyright**: Copyright © 2023 Huyile Liang, Yaling Wang, Yi Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06922 (`arXiv:2303.06922v2`); DOI: https://doi.org/10.1016/j.jmaa.2023.127424; Journal of Mathematical Analysis and Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All theorems, lemmas, corollaries, examples, and Section 4 remarks in the paper are formalized and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no extra axioms or external postulates.

Two minor discrepancies inside an intermediate step of the proof of Theorem 2.4 (the starting index $n \ge 5$ rather than $n \ge 4$ for $T_{n-1} T_{n+1} \ge T_n^2$, and the resulting non-increasing rather than non-decreasing monotonicity of $T_{n-1}/T_n$) are documented with verified counterexamples and the sharp repair in [Formalization Notes](#formalization-notes). Theorem 2.4 itself holds verbatim as stated.

## Module Overview

- [`Papers/arxiv_2303_06922/`](Papers/arxiv_2303_06922/): Public entry point re-exporting all modules of the formalization.
- [`Defs.lean`](Papers/arxiv_2303_06922/Defs.lean): Core definitions and recurrences — trinomial entries `trinomialEntry` (`T(n, k)`), matrix `trinomialMatrix`, central trinomial polynomials `centralTrinomialPoly`, generalized central trinomial coefficients `genCentralTrinomial` (`T_n(b, c)`), Laurent triangle `genTrinomialLaurent` / `genTrinomialTriangle` (`T^+(b, c)`), generalized Motzkin numbers `genMotzkin` (`M_n(b, c)`), formal generating series, `StrictlyInterlaces`, `IsLogConvex`, `IsStieltjesMoment`, and `IsNicePoly` / `IsNiceFinMatrix` / `IsNiceMatrix`.
- [`RealRootedness.lean`](Papers/arxiv_2303_06922/RealRootedness.lean): Section 2 — real-rootedness and strict interlacing of central trinomial polynomials (Theorem 2.1, answering Fisk's question), Pólya frequency of `(1 / k!)` and total nonnegativity of `[T(n, k)]_{n,k ≥ 0}` (Theorem 2.2), Bender's real-rootedness criterion for central and local limit theorems (Lemma 2.3), asymptotic normality of `T(n, k)` (Theorem 2.4), and verified counterexamples + sharp `n ≥ 5` log-convexity bound.
- [`RiordanAndMoments.lean`](Papers/arxiv_2303_06922/RiordanAndMoments.lean): Section 3 (Part 1) — fundamental theorems of recursive matrices and Riordan arrays (Lemmas 3.1, 3.3; Corollary 3.2), generalized Motzkin array (Example 3.4), recursive-matrix and Riordan-array representations of `T^+(b, c)` and generating-series identity (Theorem 3.5), Hankel determinant `2^n c^{C(n+1, 2)}` (Corollary 3.6), binomial convolution shift identity (Theorem 3.7), exact characterizations of log-convexity (`b^2 ≥ 2c`) and the Stieltjes moment property (`b^2 ≥ 4c`) for `T_n(b, c)` (Theorem 3.8), and Stieltjes moment specializations for central binomial and central Delannoy numbers (Remark 3.9).
- [`NiceMatrices.lean`](Papers/arxiv_2303_06922/NiceMatrices.lean): Section 3 (Part 2) and Section 4 — closure of `k`-NICE matrices under products, transposition, and diagonal formation (Lemma 3.11), NICE property of the tridiagonal matrix `J` and `T^+(b, c)` (Lemmas 3.12–3.13), strong `b^2 - 2c` log-convexity of `T_n(b, c)` (Theorem 3.10), monic degree-`n` polynomial factorization of consecutive Hankel minors `T_n T_{n+2} - T_{n+1}^2` (Corollary 3.14), and Section 4 Remarks (i)–(v) on partial derivatives, binomial convolution, strong `b^2 - c` log-convexity, and consecutive minor factorization for generalized Motzkin numbers `M_n(b, c)`.

## Shared Library Prerequisites

General-purpose, paper-independent library modules supporting this formalization:

- `PaperLib.Combinatorics.Enumerative.RecursiveMatrix`: Aigner's recursive matrices, Catalan-like numbers, Hankel matrix decomposition `H = R D Rᵀ`, and Hankel determinants over arbitrary commutative rings.
- `PaperLib.Probability.CentralLimitTheorem.BenderFourier`, `PaperLib.Probability.CentralLimitTheorem.LocalLimitTransfer`, `PaperLib.Probability.CentralLimitTheorem.BenderLocal`: Fourier inversion and real-rootedness criteria for uniform local and central limit theorems of combinatorial triangles (Bender's theorem).

## Formalization Notes

Source: Huyile Liang, Yaling Wang, and Yi Wang, *Analytic aspects of generalized central trinomial coefficients* (`arXiv:2303.06922`, DOI `10.1016/j.jmaa.2023.127424`).

All numbered theorems, propositions, lemmas, corollaries, examples, and Section 4 remarks in the paper are valid and formalized in full. During formalization, two minor statement discrepancies were noted inside an intermediate step of the proof of Theorem 2.4 (`main.tex`, lines 421–423); neither affects the validity of Theorem 2.4 itself.

### 1. Proof of Theorem 2.4 (`main.tex`, lines 421–423): Starting index of log-convexity and monotonicity direction of $T_{n-1}/T_n$

### Source statement

In the proof of Theorem 2.4 (`main.tex`, lines 421–423), the paper states:

> It is known [WZ14, Corollary 2.6] that $T_{n-1} T_{n+1} \ge T_n^2$ for $n \ge 4$. The sequence $T_{n-1}/T_n$ is therefore non-decreasing and convergent.

### Discrepancy and counterexamples

1. **Starting index ($n \ge 5$, not $n \ge 4$)**: The initial usual central trinomial coefficients are $T_0 = 1$, $T_1 = 1$, $T_2 = 3$, $T_3 = 7$, $T_4 = 19$, $T_5 = 51$, $T_6 = 141$. At $n = 4$,
   $$T_3 T_5 = 7 \cdot 51 = 357 < 361 = 19^2 = T_4^2.$$
   Formalized counterexample: `Papers.arxiv_2303_06922.centralTrinomial_logConvex_counterexample_four` in `Papers/arxiv_2303_06922/RealRootedness.lean`.

2. **Monotonicity direction (non-increasing, not non-decreasing)**: For $n \ge 5$, the log-convexity inequality $T_{n-1} T_{n+1} \ge T_n^2$ divides by $T_n T_{n+1} > 0$ to yield
   $$\frac{T_{n-1}}{T_n} \ge \frac{T_n}{T_{n+1}},$$
   so $(T_{n-1}/T_n)_{n \ge 5}$ is **non-increasing** (bounded below by $0$, hence convergent to $1/3$), rather than non-decreasing. Concretely,
   $$\frac{T_5}{T_6} = \frac{51}{141} < \frac{19}{51} = \frac{T_4}{T_5}.$$
   Formalized counterexample: `Papers.arxiv_2303_06922.centralTrinomial_ratio_not_nondecreasing` in `Papers/arxiv_2303_06922/RealRootedness.lean`.

### Sharp repair and impact on Theorem 2.4

The log-convexity inequality $T_n^2 \le T_{n-1} T_{n+1}$ holds sharply for all $n \ge 5$ (`Papers.arxiv_2303_06922.centralTrinomial_sq_le_mul_succ`), so $T_{n-1}^2 \le T_{n-2} T_n$ holds for all $n \ge 6$. This yields the variance lower bound $\sigma_n^2 \ge \frac{n(T_{n-1} - T_{n-2})}{4 T_n}$ for all $n \ge 6$ (`seqVariance_trinomialEntry_ge`), and the ratio limit $T_{n-1}/T_n \to 1/3$ follows directly from $T_{n+1}/T_n \to 3$, completing the proof of Theorem 2.4 (`trinomialEntry_isAsymptoticallyNormal`) without any change to its statement.
