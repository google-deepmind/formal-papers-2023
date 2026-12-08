# Formalization of arXiv:2303.06739

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title:** *Extreme values of Dirichlet polynomials with multiplicative coefficients*
**Authors:** Max Wenqiang Xu and Daodao Yang
**Source:** `main.tex`
**Lean Umbrella:** [`Papers/arxiv_2303_06739/`](Papers/arxiv_2303_06739/) (`Papers.arxiv_2303_06739`)

## Source & Attribution

- **Title**: *Extreme values of Dirichlet polynomials with multiplicative coefficients*
- **Author(s)**: Max Wenqiang Xu, Daodao Yang
- **Source**: [https://arxiv.org/abs/2303.06739](https://arxiv.org/abs/2303.06739) (latest arXiv record: [`arXiv:2303.06739v1`](https://arxiv.org/abs/2303.06739v1), 2023-03-12)
- **Copyright**: Copyright © 2023 Max Wenqiang Xu, Daodao Yang (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2303_06739/` and `Papers/arxiv_2303_06739/**/*.lean`) and accompanying `README.md` (`## Formalization Notes`) are a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs. Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Module Architecture

| Module | Mathematical Scope | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2303_06739/Defs.lean) | Steinhaus family $\mathscr{F}$, Dirichlet polynomial $D_{f,N}(t)$, repaired resonator $R(t)$ and literal $R_+(t)$, smooth bump $\Phi$ and Fourier transform $\widehat{\Phi}$, resonance moments $M_1, M_2$ (and literal $M_{1,+}, M_{2,+}$), resonator coefficients $r_X, t_X$, diagonal terms $M, E$, unit-circle witnesses | `Papers.arxiv_2303_06739.steinhausFamily`, `Papers.arxiv_2303_06739.multDirichletPoly`, `Papers.arxiv_2303_06739.resonatorPoly`, `Papers.arxiv_2303_06739.resonatorPolyPlus`, `Papers.arxiv_2303_06739.smoothResonanceWindow`, `Papers.arxiv_2303_06739.smoothResonanceFourier`, `Papers.arxiv_2303_06739.momentOne`, `Papers.arxiv_2303_06739.momentTwo`, `Papers.arxiv_2303_06739.lambdaParam`, `Papers.arxiv_2303_06739.resonatorPrimes`, `Papers.arxiv_2303_06739.resonatorCoeff`, `Papers.arxiv_2303_06739.resonatorTiltedCoeff`, `Papers.arxiv_2303_06739.diagonalMainTerm`, `Papers.arxiv_2303_06739.diagonalErrorTerm`, `Papers.arxiv_2303_06739.exists_nonreal_mem_steinhausFamily` |
| [`LaplaceQuadratic.lean`](Papers/arxiv_2303_06739/LaplaceQuadratic.lean) | Pure $L^2([0, \log z])$ Laplace-kernel representation of $e^{-\frac{3}{2}|u-v|}$ and coprime GCD reduction for squarefree multiplicative weights | `Papers.arxiv_2303_06739.sum_max_cube_inv_ge_of_nonneg`, `Papers.arxiv_2303_06739.sum_sqfreeMultR_max_cube_inv_le_prod_coprime`, `Papers.arxiv_2303_06739.prod_one_add_sq_div_pos`, `Papers.arxiv_2303_06739.sum_coprime_sqfreeMultR_max_cube_inv_ge` |
| [`PrimeSums.lean`](Papers/arxiv_2303_06739/PrimeSums.lean) | Quantitative Abel summation and Chebyshev upper bounds on `Nat.primesInRealIcc`, plus $\lambda(X)$ and $\alpha(X) = (\log \lambda)^{-3}$ asymptotics | `Papers.arxiv_2303_06739.abs_sum_primesInRealIcc_one_div_mul_log_sub_le`, `Papers.arxiv_2303_06739.abs_sum_primesInRealIcc_one_div_sub_log_div_le`, `Papers.arxiv_2303_06739.sum_primesInRealIcc_inv_sq_mul_log_sq_le`, `Papers.arxiv_2303_06739.sum_primesInRealIcc_log_le`, `Papers.arxiv_2303_06739.tendsto_sqrt_log_mul_log_log_atTop`, `Papers.arxiv_2303_06739.tendsto_lambda_div_log_lambda_div_sqrt`, `Papers.arxiv_2303_06739.eventually_three_mul_lambda_mul_log_log_lt_log`, `Papers.arxiv_2303_06739.eventually_alpha_log_sub_primes_excess_ge` |
| [`TiltedEuler.lean`](Papers/arxiv_2303_06739/TiltedEuler.lean) | Prime-product bounds, Rankin cutoff tail estimates, and Mertens-type lower bounds for the tilted resonator Euler product | `Papers.arxiv_2303_06739.tendsto_prod_one_add_tilted_sq_div`, `Papers.arxiv_2303_06739.sum_Icc_tilted_div_sqrt_le_prod`, `Papers.arxiv_2303_06739.half_prod_le_sum_Icc_tilted_div_sqrt`, `Papers.arxiv_2303_06739.eventually_exp_half_sub_le_prod_tilted` |
| [`Moments.lean`](Papers/arxiv_2303_06739/Moments.lean) | Resonance inequality (Eq. (2.1)), first moment (Lemma 2.1, Eq. (2.2)), off-diagonal second moment & ratio (Eq. (2.7)) | `Papers.arxiv_2303_06739.momentTwo_le_sup_sq_mul_momentOne`, `Papers.arxiv_2303_06739.exists_mem_Icc_sqrt_momentTwo_div_momentOne_le_norm`, `Papers.arxiv_2303_06739.abs_momentOne_sub_diag_le`, `Papers.arxiv_2303_06739.momentTwo_eq_diag_add_offDiag`, `Papers.arxiv_2303_06739.norm_momentTwo_offDiag_le`, `Papers.arxiv_2303_06739.abs_momentTwo_div_momentOne_sub_diag_ratio_le` |
| [`DiagonalRankin.lean`](Papers/arxiv_2303_06739/DiagonalRankin.lean) | Coprime GCD parametrization (Eq. (2.9)), diagonal $L^2$ upper bound, and Rankin's trick bridge ($M/2 - E \le \text{ratio}$) | `Papers.arxiv_2303_06739.sum_diag_eq_mul_ge_coprime_gcd`, `Papers.arxiv_2303_06739.sum_diag_eq_mul_ge_half_N`, `Papers.arxiv_2303_06739.sum_Icc_resonatorCoeff_sq_le_prod`, `Papers.arxiv_2303_06739.one_le_sum_Icc_resonatorCoeff_sq`, `Papers.arxiv_2303_06739.half_diagonalMainTerm_sub_diagonalErrorTerm_le_ratio` |
| [`ErratumOne.lean`](Papers/arxiv_2303_06739/ErratumOne.lean) | Formal counterexample and asymptotic discrepancy proofs for the literal $n^{it}$ resonator sign convention | `Papers.arxiv_2303_06739.errata_resonatorPolyPlus_momentTwoPlus_mismatch`, `Papers.arxiv_2303_06739.errata_resonatorPolyPlus_momentTwoPlus_mismatch_parametric` |
| [`HoughLemmas.lean`](Papers/arxiv_2303_06739/HoughLemmas.lean) | Small-$z$ counterexamples, repaired Lemma 2.2, and diagonal main-term lower bound $M(X, z)$ | `Papers.arxiv_2303_06739.errata_hough_main_false_at_two`, `Papers.arxiv_2303_06739.not_forall_sum_coprime_tilted_max_cube_inv_ge_inv_log`, `Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_universal`, `Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_inv_log`, `Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_exp`, `Papers.arxiv_2303_06739.diagonalMainTerm_ge_exp` |
| [`HoughRatio.lean`](Papers/arxiv_2303_06739/HoughRatio.lean) | Lemma 2.3 off-diagonal/main-term ratio bound and $E / M \to 0$ | `Papers.arxiv_2303_06739.hough_ratio_le_exp`, `Papers.arxiv_2303_06739.hough_ratio_le_exp_thirty_two`, `Papers.arxiv_2303_06739.diagonalErrorTerm_le_mul_diagonalMainTerm` |
| [`MainTheorem.lean`](Papers/arxiv_2303_06739/MainTheorem.lean) | Diagonal ratio lower bound (Eq. (2.8)), Theorem 1.1, Steinhaus $\log\log N$ corollary, and joint intended-domain non-vacuity witness | `Papers.arxiv_2303_06739.diagonal_ratio_ge_exp_of_lt`, `Papers.arxiv_2303_06739.diagonal_ratio_parametric_ge_exp`, `Papers.arxiv_2303_06739.exists_mem_Icc_steinhaus_dirichletPoly_norm_ge`, `Papers.arxiv_2303_06739.steinhaus_dirichletPoly_sup_ge`, `Papers.arxiv_2303_06739.steinhaus_dirichletPoly_sup_ge_log_log`, `Papers.arxiv_2303_06739.steinhaus_dirichletPoly_nonvacuity_witness` |

## Formalization Notes

Two localized, repairable discrepancies in intermediate steps of `main.tex`
(`arXiv:2303.06739v1`) were identified, formally analyzed with counterexamples under standard Lean
axioms, and resolved cleanly without affecting Theorem 1.1, which holds verbatim as stated:

1. **Resonator sign convention (`main.tex` lines `137`, `166`, `170`, `187`, `190`, `194`, `arXiv:2303.06739v1`)**:
   - *Source discrepancy*: Line `137` defines $R(t) := \sum_{n \le X} r_f(n) n^{it}$, while Eq. (2.4)
     (line `166`) expands $M_2(R, T)$ with $\widehat{\Phi}(T \log \frac{ma}{nb})$ and Eqs. (2.6)–(2.7)
     (lines `187`–`194`) set $r_f(n) = \overline{f(n)} r(n)$ to cancel the $f$-phases on diagonal pairs
     $ma = nb$. With $R_+(t) = \sum_{a \le X} r_f(a) a^{it}$, expanding $|R_+(t)|^2 |D_N(t)|^2$
     actually aligns phases along $mb = na$, where $f(n)\overline{f(m)}\overline{f(a)}f(b)$ does not
     cancel for non-real $f \in \mathscr{F}$.
   - *Counterexample and Lean disproof*: For $f \in \mathscr{F}$ with $f(2) = i$,
     $r = \mathbbm{1}_{\{1, 2\}}$, $r_f(n) = \overline{f(n)} r(n)$, and $N = X = 2$, the claimed
     diagonal ratio in Eq. (2.7) (line `194`) is $3/2$, whereas $M_2(R_+, T) / M_1(R_+, T) \to 1/2$ as
     $T \to \infty$, differing by at least $1/2$ for all large $T$ and precluding any $O(1/T)$
     bound. The literal resonator and moments are recorded as
     `Papers.arxiv_2303_06739.resonatorPolyPlus`, `Papers.arxiv_2303_06739.momentOnePlus`, and
     `Papers.arxiv_2303_06739.momentTwoPlus` (`Defs.lean`), and the discrepancy is proved under
     standard Lean axioms in
     `Papers.arxiv_2303_06739.errata_resonatorPolyPlus_momentTwoPlus_mismatch` and
     `Papers.arxiv_2303_06739.errata_resonatorPolyPlus_momentTwoPlus_mismatch_parametric`
     (`ErratumOne.lean`, covering all standing hypotheses $0 < \delta < 1$,
     $X = T^{1 - 2\delta/3}$, $T \ge \max(1, 2^{2/\delta})$).
   - *Repair*: Defining the resonator with $n^{-it}$ (`Papers.arxiv_2303_06739.resonatorPoly` in
     `Defs.lean`) restores Eq. (2.4) (`Papers.arxiv_2303_06739.momentTwo_eq_fourier_sum`), exact
     phase cancellation on $ma = nb$ (`Papers.arxiv_2303_06739.momentTwo_diag_eq_of_tilted`), and
     the ratio asymptotic Eq. (2.7) (`Papers.arxiv_2303_06739.abs_momentTwo_div_momentOne_sub_diag_ratio_le`
     in `Moments.lean`) for all $f \in \mathscr{F}$, leaving Theorem 1.1 unchanged.

2. **Small-$z$ boundary of Lemma 2.2 (Part 1; `main.tex` lines `233`–`234`, `arXiv:2303.06739v1`)**:
   - *Source discrepancy*: Lines `233`–`234` state uniformly for $z \ge 1$ that
     $$\sum_{\substack{m_1, m_2 \le z \\ (m_1, m_2) = 1}} \frac{t(m_1) t(m_2) m_1 m_2}{\max(m_1, m_2)^3} \ge \frac{1}{\log z} \Bigl(\sum_{m \le z} \frac{t(m)}{\sqrt{m}}\Bigr)^2.$$
     At $z = 1$, $1 / \log 1$ divides by zero; at $z = 2$, for every $X \in \mathbb{R}$, the
     left-hand side equals $1 + t_X(2)/2$, while the right-hand side is
     $(\log 2)^{-1}(1 + t_X(2)/\sqrt{2})^2$, which is strictly larger since $1/2 < \sqrt{2}$,
     $t_X(2) \ge 0$, and $1/\log 2 > 1$.
   - *Counterexample and Lean disproof*: Proved under standard Lean axioms for every $X \in \mathbb{R}$
     in `Papers.arxiv_2303_06739.errata_hough_main_false_at_two` and
     `Papers.arxiv_2303_06739.not_forall_sum_coprime_tilted_max_cube_inv_ge_inv_log`
     (`HoughLemmas.lean`).
   - *Repair*: The universal Laplace-kernel lower bound valid for all $z \ge 1$ and all $X \in \mathbb{R}$
     carries the exact boundary-and-coprime prefactor
     $\frac{4}{4 + 3 \log z} \prod_{p \in \mathcal{P}(X)} (1 + t_X(p)^2 / p)^{-1}$
     (`Papers.arxiv_2303_06739.sum_max_cube_inv_ge_of_nonneg` in `LaplaceQuadratic.lean` and
     `Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_universal` in
     `HoughLemmas.lean`). Moreover, the literal $1 / \log z$ inequality holds eventually as
     $X \to \infty$ uniformly for all $z \ge e^5$
     (`Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_inv_log`). Part 2 of Lemma 2.2
     (`Papers.arxiv_2303_06739.sum_coprime_tilted_max_cube_inv_ge_exp`), the dominance $E/M \to 0$
     (`Papers.arxiv_2303_06739.diagonalErrorTerm_le_mul_diagonalMainTerm`), and Theorem 1.1
     (`Papers.arxiv_2303_06739.steinhaus_dirichletPoly_sup_ge`,
     `Papers.arxiv_2303_06739.steinhaus_dirichletPoly_sup_ge_log_log`) all follow cleanly.
