# `arXiv:2303.13142v2`: Hadamard and Vandermonde Determinants and Polynomial Root Approximation

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization (`v4.36.0`, `module` system) of M. M. Chernyavskij, A. V. Lebedev, and
Yu. V. Trubnikov, *Hadamard and Vandermonde determinants and
Bernoulli–Euler–Lagrange–Aitken–Nikiporets type numerical method for roots of polynomials*
(`arXiv:2303.13142v2`).

## Source & Attribution

- **Title**: *Hadamard and Vandermonde determinants and Bernoulli–Euler–Lagrange–Aitken–Nikiporets
  type numerical method for roots of polynomials*
- **Authors**: M. M. Chernyavskij, A. V. Lebedev, Yu. V. Trubnikov
- **Copyright**: Copyright © 2023 M. M. Chernyavskij, A. V. Lebedev, Yu. V. Trubnikov (retained
  under the source license)
- **Source**: https://arxiv.org/abs/2303.13142 (formalized version: `arXiv:2303.13142v2`,
  `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided without warranties of any kind, as
  set forth in Section 5 of the `CC BY 4.0` legal code
  (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv-2303.13142` (and
  [`Papers/arxiv_2303_13142/`](Papers/arxiv_2303_13142/)) together with `README.md` constitute an
  AI-generated formalization adapted from the preprint `arXiv:2303.13142v2`, translating its
  definitions, theorems, corollaries, examples, and proofs into machine-checked Lean 4 code and
  recording statement repairs and counterexamples where needed. No endorsement by or affiliation with
  the original authors or copyright holders is implied.

## Mathematical Scope

- **Package modules**: [`Papers/arxiv_2303_13142/`](Papers/arxiv_2303_13142/)
  (`Papers.arxiv_2303_13142`), with all public declarations inside `namespace Papers.arxiv_2303_13142`.
- **Coverage & statement discrepancies**: Every definition, display identity, corollary (`\ref{l-1}`
  and its Laurent counterpart), and benchmark example (`P(z) = z^2 - 1`) in `arXiv:2303.13142v2` is
  formalized on canonical complex polynomials `ℂ[X]`, genuine complex-analytic Taylor and Laurent
  series of `P'(z) / P(z)`, and Hankel / Vandermonde determinants. For Theorems 1 and 4
  (`\ref{t-1}`, `\ref{t-4}`), the extra `r!` / `p!` prefactors in `\eqref{e-8}`, `\eqref{e-9}`,
  `\eqref{e-8'}`, and `\eqref{e-10}` are disproved by counterexample and repaired without `r!` / `p!`.
  For Theorems 2 and 5 (`\ref{t-2}`, `\ref{t-2'}`), the convergence limits `\eqref{e-7}`,
  `\eqref{e-7'}` and geometric error estimates `\eqref{e-7-}`, `\eqref{e-7'-}` hold verbatim, while
  the explicit threshold constant `D` in `\eqref{e-t2-*}` and `\eqref{e-t2-**}` is disproved for
  complex roots with `r ≥ 2` and repaired using `∑ ‖d_{j_1 \dots j_r}‖`. Finally, the general
  tied-modulus non-convergence claims in Theorems 3 and 6 (`\ref{t-3}`, `\ref{t-3'}`) are refuted
  as stated (due to algebraic cancellation across equal-product root subsets when `r ≥ 3`), and
  are replaced by exact necessary-and-sufficient convergence criteria (`↔`) together with
  unconditional divergence theorems covering `r = 1`, single boundary ties, and constant-modulus
  prefixes/suffixes.

## Module Overview

| Module | Lines | Mathematical Contents |
| :--- | ---: | :--- |
| [`Vandermonde.lean`](Papers/arxiv_2303_13142/Vandermonde.lean) | 679 | Column and row-reversed Vandermonde matrices/determinants (`\eqref{e-4}`–`\eqref{e-4-2}`, `\eqref{e-0-4}`), circle Vandermonde square phase decomposition, and Cauchy–Binet Hankel determinant expansion for weighted power sums |
| [`LogDerivSeries.lean`](Papers/arxiv_2303_13142/LogDerivSeries.lean) | 789 | Guarded ratio convergence `HasRatioTendsto`, distinct nonzero root factorizations `\eqref{e-1}` & canonical norm-ordered existence, analytic Taylor & Laurent expansions of `P'(z)/P(z)` (`\eqref{e-2}`, `\eqref{e-9'}`), and Hadamard determinants (`\eqref{e-3}`, `\eqref{e-3'}`) |
| [`HadamardFormulas.lean`](Papers/arxiv_2303_13142/HadamardFormulas.lean) | 589 | Sharp Hadamard–Vandermonde formulas (Theorems 1 & 4), exact `r = p` product ratios (`\eqref{e-10}`, `\eqref{e-10'}`), counterexamples for the extra `r!` / `p!` prefactor, and shared quotient perturbation bounds |
| [`TaylorApproximation.lean`](Papers/arxiv_2303_13142/TaylorApproximation.lean) | 499 | Minimal-modulus geometric convergence & explicit threshold bounds (`\ref{t-2}`), single minimal-root approximation (`\ref{l-1}`), and counterexample for the un-normed subdominant sum |
| [`LaurentApproximation.lean`](Papers/arxiv_2303_13142/LaurentApproximation.lean) | 624 | Maximal-modulus geometric convergence & explicit threshold bounds (`\ref{t-2'}`), single maximal-root approximation (`\eqref{e-7'''}`), un-normed subdominant sum counterexample, and joint multi-root complex witness |
| [`TiedModuliCriteria.lean`](Papers/arxiv_2303_13142/TiedModuliCriteria.lean) | 647 | Multi-frequency unit-circle ratio non-convergence engine, Euler's `z^2 - 1` example, grouped root-product weights, and exact iff criteria for Taylor and Laurent Hadamard ratio convergence |
| [`TiedModuli.lean`](Papers/arxiv_2303_13142/TiedModuli.lean) | 482 | Repaired tied-moduli divergence theorems under two surviving extremal weights and unconditional special cases (`r = 1`, single boundary tie, constant-modulus prefix/suffix) |
| [`TiedModuliCounterexamples.lean`](Papers/arxiv_2303_13142/TiedModuliCounterexamples.lean) | 624 | Degree-`9` simple-root counterexamples exhibiting fifth-root cancellation and universal refutations of Theorems 3 & 6 |
| [`Papers/arxiv_2303_13142/`](Papers/arxiv_2303_13142/) | 150 | Root umbrella re-exporting all eight modules |

## Source-to-Lean Correspondence

All Lean identifiers below live in `namespace Papers.arxiv_2303_13142`.

| Source Item (`arXiv:2303.13142v2`, `main.tex`) | Lean Declaration(s) | Module | Notes |
| :--- | :--- | :--- | :--- |
| Distinct nonzero root factorization `\eqref{e-1}` (`:140-144`) | `HasDistinctRootFactorization`, `exists_hasDistinctRootFactorization_monotone_norm` | `LogDerivSeries` | Canonical norm-ordered existence proved for every `P : ℂ[X]` with `P.eval 0 ≠ 0` |
| Logarithmic derivative & Taylor series `\eqref{e-2}` (`:145-148, 229`) | `logDeriv`, `logDerivTaylorCoeff`, `HasDistinctRootFactorization.logDeriv_eq_sum`, `HasDistinctRootFactorization.hasSum_logDerivTaylorCoeff`, `HasDistinctRootFactorization.logDerivTaylorCoeff_eq` | `LogDerivSeries` | Defined from `TauCeti.taylorSeries` at `0`; closed-form root power sum proved |
| Taylor Hadamard determinant `\eqref{e-3}` & `H_{k,1} = c_k` (`:158-166, 488`) | `taylorHadamardDet`, `taylorHadamardDet_eq_det`, `taylorHadamardDet_one` | `LogDerivSeries` | Built via `NumberWall.hankelDet` |
| Column & reversed Vandermonde `\eqref{e-4}`–`\eqref{e-4-2}`, `\eqref{e-0-4}` (`:168-204, 282-289`) | `colVandermonde`, `vandermondeDet`, `revVandermonde`, `revVandermondeDet`, `vandermondeDet_eq_sign_mul_revVandermondeDet`, `vandermondeDet_eq_prod_pow_mul_revVandermondeDet_inv`, `vandermondeDet_eq_prod_pow_mul_sign_mul_vandermondeDet_inv`, `sum_perm_sign_div_pow_eq_vandermondeDet_inv` | `Vandermonde` | Exact entrywise and determinant identities over commutative rings and fields |
| **Theorem 1** (`\label{t-1}`, `\eqref{e-8}`, `\eqref{e-9}`, `r > p`, `:209-227`) & `\eqref{e-10}` (`:344`) | `HasDistinctRootFactorization.taylorHadamardDet_eq_sum`, `HasDistinctRootFactorization.taylorHadamardDet_self`, `HasDistinctRootFactorization.taylorHadamardDet_eq_zero_of_lt`, `HasDistinctRootFactorization.taylorHadamardDet_div_succ_self`, `exists_counterexample_taylorHadamardDet_factorial` | `HadamardFormulas` | Repaired without extra `r!`/`p!` factor; exact ratio `\eqref{e-10}` holds unmodified |
| **Theorem 2** (`\label{t-2}`, `\eqref{e-7}`, `\eqref{e-7-}`, `\eqref{e-t2-*}`, `:348-374`) | `HasDistinctRootFactorization.hasRatioTendsto_taylorHadamardDet`, `taylorSubdominantNormSum`, `HasDistinctRootFactorization.taylorHadamardDet_ratio_sub_lt`, `HasDistinctRootFactorization.exists_pos_eventually_taylorHadamardDet_ratio_sub_lt`, `exists_counterexample_theorem2_unnormed_constant` | `TaylorApproximation` | Limit and geometric rate hold verbatim; threshold constant repaired with `∑ ‖d_J‖` |
| **Corollary 1** (`\label{l-1}`, `\eqref{e-7''}`, `\eqref{e-7''-}`, `:490-516`) | `HasDistinctRootFactorization.hasRatioTendsto_logDerivTaylorCoeff`, `HasDistinctRootFactorization.logDerivTaylorCoeff_ratio_sub_lt` | `TaylorApproximation` | Holds verbatim as stated |
| **Theorem 3** (`\label{t-3}`, `:522-600`) & example `z^2 - 1` (`:603-607`) | `exists_hasRatioTendsto_taylorHadamardDet_iff`, `not_exists_hasRatioTendsto_X_sq_sub_one`, `not_exists_hasRatioTendsto_taylorHadamardDet_of_two_min_weights`, `not_exists_hasRatioTendsto_taylorHadamardDet_one`, `not_exists_hasRatioTendsto_taylorHadamardDet_of_strict_prefix`, `not_exists_hasRatioTendsto_taylorHadamardDet_of_norm_first_eq`, `exists_counterexample_theorem3_tied_moduli`, `not_theorem3_tied_moduli` | `TiedModuliCriteria`, `TiedModuli`, `TiedModuliCounterexamples` | Refuted in general by degree-`9` counterexample; exact iff criterion and three unconditional regimes proved |
| Laurent series `\eqref{e-9'}` & Hadamard determinant `\eqref{e-3'}` (`:616-632, 658, 817`) | `logDerivAtInfChart`, `logDerivLaurentCoeff`, `HasDistinctRootFactorization.hasSum_logDerivLaurentCoeff`, `HasDistinctRootFactorization.logDerivLaurentCoeff_eq`, `laurentHadamardDet`, `laurentHadamardDet_one` | `LogDerivSeries` | Analytic chart at `∞` and Newton power-sum coefficients |
| **Theorem 4** (`\label{t-4}`, `\eqref{e-8'}`, `\eqref{e-10}`, `r > p`, `:641-656`) & `\eqref{e-10'}` (`:693`) | `HasDistinctRootFactorization.laurentHadamardDet_eq_sum`, `HasDistinctRootFactorization.laurentHadamardDet_self`, `HasDistinctRootFactorization.laurentHadamardDet_eq_zero_of_lt`, `HasDistinctRootFactorization.laurentHadamardDet_succ_div_self`, `exists_counterexample_laurentHadamardDet_factorial` | `HadamardFormulas` | Repaired without extra `r!`/`p!` factor; exact ratio `\eqref{e-10'}` holds unmodified |
| **Theorem 5** (`\label{t-2'}`, `\eqref{e-7'}`, `\eqref{e-7'-}`, `\eqref{e-t2-**}`, `:697-724`) | `HasDistinctRootFactorization.hasRatioTendsto_laurentHadamardDet`, `laurentSubdominantNormSum`, `laurentSubdominantTerm_eq_comp_revPerm`, `HasDistinctRootFactorization.laurentHadamardDet_ratio_sub_lt`, `HasDistinctRootFactorization.exists_pos_eventually_laurentHadamardDet_ratio_sub_lt`, `exists_counterexample_theorem5_unnormed_constant` | `LaurentApproximation` | Limit and geometric rate hold verbatim; threshold constant repaired with `∑ ‖d_J‖` |
| **Laurent Corollary** (`\eqref{e-7'''}`, `\eqref{e-7''-}`, `:820-843`) | `HasDistinctRootFactorization.hasRatioTendsto_logDerivLaurentCoeff`, `HasDistinctRootFactorization.logDerivLaurentCoeff_ratio_sub_lt` | `LaurentApproximation` | Holds verbatim as stated |
| **Theorem 6** (`\label{t-3'}`, `:855-860`) | `exists_hasRatioTendsto_laurentHadamardDet_iff`, `not_exists_hasRatioTendsto_laurentHadamardDet_of_two_max_weights`, `not_exists_hasRatioTendsto_laurentHadamardDet_one`, `not_exists_hasRatioTendsto_laurentHadamardDet_of_strict_suffix`, `not_exists_hasRatioTendsto_laurentHadamardDet_of_norm_last_eq`, `exists_counterexample_theorem6_tied_moduli`, `not_theorem6_tied_moduli` | `TiedModuliCriteria`, `TiedModuli`, `TiedModuliCounterexamples` | Refuted in general by reciprocal degree-`9` counterexample; exact iff criterion and three unconditional regimes proved |

## Formalization Notes

Three statement discrepancies identified in `arXiv:2303.13142v2` (`main.tex`) are accompanied by compiling counterexamples, universal refutations, and sharp repaired theorems under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Extra `r!` / `p!` factor in Theorems 1 and 4 (`\label{t-1}`, `\eqref{e-8}`, `\eqref{e-9}`, `\eqref{e-8'}`, `\eqref{e-10}`, `main.tex:209-225, 303-319, 641-655, 679-688`)**:
   In `\eqref{e-0-4}` (`main.tex:282-289`), the Vandermonde determinant $V(z_{j_1}^{-1}, \dots, z_{j_r}^{-1})$ is already the Leibniz sum over all $r!$ permutations of a fixed strictly increasing tuple $j_1 < \dots < j_r$. Grouping ordered $r$-tuples by strictly increasing $r$-tuples in `\eqref{e-0-7}` (`main.tex:312-318`) therefore produces $V(z_{j_1}^{-1}, \dots, z_{j_r}^{-1})$ directly without an additional factor of $r!$. For $r = 1$, $1! = 1$ so the formulas coincide; for $2 \le r \le p$, the stated right-hand side is $r!$ times the determinant. On $P(z) = (z - 1)(z - 2)$ ($p = 2$, $z_1 = 1$, $z_2 = 2$, $m_1 = m_2 = 1$, $k = 0$, $r = 2$), `H_{0,2} = 1/8` whereas the `2!`-prefactored expression is `1/4` (`Papers.arxiv_2303_13142.exists_counterexample_taylorHadamardDet_factorial`), and `\mathbf{H}_{0,2} = 1` whereas the `2!`-prefactored expression is `2` (`Papers.arxiv_2303_13142.exists_counterexample_laurentHadamardDet_factorial`). Omitting `r!` / `p!` gives the exact identities `Papers.arxiv_2303_13142.HasDistinctRootFactorization.taylorHadamardDet_eq_sum`, `taylorHadamardDet_self`, `laurentHadamardDet_eq_sum`, and `laurentHadamardDet_self`, while the ratio formulas `\eqref{e-10}` and `\eqref{e-10'}` hold unmodified.

2. **Complex modulus on subdominant terms in Theorems 2 and 5 (`\label{t-2}`, `\eqref{e-t2-*}`, `\eqref{e-t2-**}`, `main.tex:364-374, 453-473, 714-724, 795-812`)**:
   In `\eqref{e-t2-*}` and `\eqref{e-t2-**}`, the constant $D = \sum d_{j_1 \dots j_r}$ is defined using the un-normed complex ratio $d_{j_1 \dots j_r} = \frac{m_{j_1}\cdots m_{j_r}}{m_1\cdots m_r} \left[\frac{V(z_{j_1}, \dots, z_{j_r})}{V(z_1, \dots, z_r)}\right]^2$, while the triangle-inequality estimate (`main.tex:454`) treats $d_{j_1 \dots j_r}$ as nonnegative. When $r = 1$ (Corollaries `\ref{l-1}` and `\eqref{e-7'''}`) or when all roots are real, each $d_{j_1 \dots j_r} > 0$ and the stated constant holds verbatim (`Papers.arxiv_2303_13142.taylorSubdominantSumComplex_one_eq`, `taylorSubdominantSumComplex_eq_of_im_eq_zero`, `laurentSubdominantSumComplex_one_eq`, `laurentSubdominantSumComplex_eq_of_im_eq_zero`). For non-real complex roots with $r \ge 2$, however, $D$ can be strictly negative real: on $P(z) = (z - 1)(z + 1)(z - 2i)$ ($p = 3$, $r = 2$, $0 < \lvert z_1 \rvert \le \lvert z_2 \rvert < \lvert z_3 \rvert$), $D = -3/2 < 0$, so $q^{k+4} D < \varepsilon < 1/2$ holds for all $k \ge 0$ and $\varepsilon \in (0, 1/2)$ while $C = \lvert z_1 z_2 \rvert 2 D (1 + 2\varepsilon) = -3(1 + 2\varepsilon) < 0$ (`Papers.arxiv_2303_13142.exists_counterexample_theorem2_unnormed_constant`, and analogously `exists_counterexample_theorem5_unnormed_constant`). Replacing $D$ by $D_{\mathrm{abs}} = \sum \lvert d_{j_1 \dots j_r} \rvert$ (`taylorSubdominantNormSum`, `laurentSubdominantNormSum`) yields the sharp error bounds `taylorHadamardDet_ratio_sub_lt` and `laurentHadamardDet_ratio_sub_lt`.

3. **Algebraic cancellation of equal-product subsets in Theorems 3 and 6 (`\label{t-3}`, `main.tex:522-566`, and `\label{t-3'}`, `main.tex:855-860`)**:
   In the reduction from `\eqref{e-t3-1}` to `\eqref{e-t3-2}` (`main.tex:547-566`), distinct $r$-subsets $s = (j_1, \dots, j_r)$ with $\lvert q_s \rvert = 1$ are treated as having non-cancelling contributions for $q_s \ne 1$. When $r \ge 3$ and the polynomial has both strictly smaller (or larger) roots and multiple roots on the tied circle, distinct $r$-subsets can share the same product $W = z_{j_1}\cdots z_{j_r}$ and cancel identically on every non-real ray.
   - **Theorem 3** (`\label{t-3}`, `main.tex:522-525`, `arXiv:2303.13142v2`): The literal statement admits a counterexample in `Papers.arxiv_2303_13142.exists_counterexample_theorem3_tied_moduli` and is negated in `Papers.arxiv_2303_13142.not_theorem3_tied_moduli` via a degree-`9` simple-root polynomial (`p = 9`, `r = 6`, `4` roots inside `|z| < 1` and the `5` fifth roots of unity on `|z| = 1`) with `0 < ‖z 0‖ ≤ ⋯ ≤ ‖z 5‖ = ‖z 6‖ ≤ ⋯ ≤ ‖z 8‖`, where four of the five product rays cancel identically via algebraic cancellation across fifth-root rays and the sixth-order Taylor Hadamard ratio $\lim_{k\to\infty} H_{k,6}/H_{k+1,6}$ converges to a nonzero limit. All subsequent theorems in the paper are independent of `\label{t-3}` (which is the terminal theorem of Section 1); the exact iff convergence criterion `Papers.arxiv_2303_13142.exists_hasRatioTendsto_taylorHadamardDet_iff` and unconditional special cases are formalized in `TiedModuliCriteria` and `TiedModuli`.
   - **Theorem 6** (`\label{t-3'}`, `main.tex:855-858`, `arXiv:2303.13142v2`): The literal statement admits a counterexample in `Papers.arxiv_2303_13142.exists_counterexample_theorem6_tied_moduli` and is negated in `Papers.arxiv_2303_13142.not_theorem6_tied_moduli` via the reciprocal degree-`9` simple-root polynomial (`p = 9`, `r = 6`, `0 < ‖z 0‖ ≤ ‖z 1‖ ≤ ‖z 2‖ = ‖z 3‖ ≤ ⋯ ≤ ‖z 8‖`) whose sixth-order Laurent Hadamard ratio converges to a nonzero limit via fifth-root cancellation. All subsequent theorems in the paper are independent of `\label{t-3'}` (which is the terminal theorem of Section 2); the exact iff convergence criterion `Papers.arxiv_2303_13142.exists_hasRatioTendsto_laurentHadamardDet_iff` and unconditional special cases are formalized in `TiedModuliCriteria` and `TiedModuli`.
   - Together with the two-weight divergence theorems (`not_exists_hasRatioTendsto_taylorHadamardDet_of_two_min_weights`, `not_exists_hasRatioTendsto_laurentHadamardDet_of_two_max_weights`) and unconditional regimes (`r = 1`, single boundary tie, constant-modulus prefix/suffix), these results establish the sharp boundary of non-convergence.

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_13142'
```
