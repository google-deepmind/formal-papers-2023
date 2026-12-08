# Formalization of `arXiv:2312.05938`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of *A reciprocity theorem for the Cohen-Ramanujan sums and its application to Cohen-Ramanujan expansions in the second variable* (`arXiv:2312.05938v1`, compiled source `main.tex`), placed strictly inside `namespace Papers.arxiv_2312_05938` and proved entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero axiomatized external theorems or conjecture axioms.

## Formalization Notes

This section records statement and display discrepancies encountered while formalizing *A reciprocity theorem for the Cohen-Ramanujan sums and its application to Cohen-Ramanujan expansions in the second variable* (`arXiv:2312.05938v1`, compiled source `main.tex`). Each item below is accompanied by a compiling counterexample theorem proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2312_05938`, together with a sharp amended version of the intended claim.

1. **Hardy–Wright infinite Möbius inversion stated without absolute convergence (§2, `main.tex:125-126`, `arXiv:2312.05938v1`)**
   - *Literal claim*: $g(k) = \sum_{d=1}^\infty \mu(d) f(kd)$ if and only if $f(k) = \sum_{d=1}^\infty g(kd)$, stated without an absolute double-summability hypothesis (compare Hardy–Wright, *An Introduction to the Theory of Numbers*, Theorem 270, which assumes $\sum_{m,n} |f(mnk)| < \infty$).
   - *Refutation*: `Papers.arxiv_2312_05938.not_hardy_wright_inversion_literal` exhibits a nonnegative real sequence $g$ satisfying $\sum_{n=1}^\infty \|g(n)\| < \infty$ and $f(k) = \sum_{n=1}^\infty g(nk)$ for all $k \ge 1$, yet the ordered partial sums $\sum_{n=1}^N \mu(n) f(n)$ at $k = 1$ diverge (have no finite limit in $\mathbb{C}$, and the series is not unconditionally `Summable`).
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.hardy_wright_inversion_forward` and `Papers.arxiv_2312_05938.hardy_wright_inversion_backward` establish both directions under `Papers.arxiv_2312_05938.HasDoubleProductSummable`.

2. **Absolute-convergence factor $k$ vs. $k^s$ (Theorem 3.5 proof, `main.tex:231`, `arXiv:2312.05938v1`)**
   - *Literal claim*: In the proof of the direct expansion theorem (Theorem 3.5, `main.tex:203-220`), the text states $\sum_{n=1}^\infty |b(n^s)|\, |c_k^{(s)}(n^s)| \le k \sum_{n=1}^\infty \sum_{m=1}^\infty |a(n^s m^s)|$. Since $|c_k^{(s)}(n^s)|$ is bounded by $k^s$ rather than $k$, the factor $k$ fails for $s \ge 2$.
   - *Refutation*: `Papers.arxiv_2312_05938.not_crExpansion_first_to_second_norm_bound_literal` proves for $s = 2, k = 3$ and the finite witness $a(9) = 1$ ($a(n) = 0$ otherwise) that all theorem hypotheses hold while $\sum_{n=1}^\infty \|b(n^2)\|\, \|c_3^{(2)}(n^2)\| = 9 > 6 = 3 \sum_{n,m \ge 1} \|a(n^2 m^2)\|$.
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.crExpansion_first_to_second_norm_bound` proves the sharp bound with factor $k^s$.

3. **Converse theorem omits double absolute summability (Theorem 3.6, `main.tex:237-239`, `arXiv:2312.05938v1`)**
   - *Literal claim*: The converse theorem (Theorem 3.6) assumes only $\sum_{k=1}^\infty b(k^s) < \infty$ and $b(n) = 0$ off $(\overline{n})^s$ when concluding $b(k^s) = \sum_{n=1}^\infty \mu(n) a(n^s k^s)$.
   - *Refutation*: `Papers.arxiv_2312_05938.not_crExpansion_converse_literal` proves for every $s \ge 1$ that there exist a nonnegative real sequence $b$ with $\sum_{k=1}^\infty \|b(k^s)\| < \infty$ and $b(n) = 0$ off $(\overline{n})^s$, an arithmetical function $f$ with an absolutely convergent $CR$-type expansion $\mu(k) f(k) = \sum_{n=1}^\infty b(n^s) c_k^{(s)}(n^s)$ for all squarefree $k$, and recursive coefficients `a = Papers.arxiv_2312_05938.crDualCoeff s f` satisfying Eq. (6) for all $k \ge 1$, yet at $k = 1$ the ordered partial sums $\sum_{n=1}^N \mu(n) a(n^s)$ diverge (have no finite limit in $\mathbb{C}$, and the series is not unconditionally `Summable`; constructed from disjoint Bertrand prime blocks in `Papers/arxiv_2312_05938/BertrandBlocks.lean`).
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.crExpansion_converse_repaired` recovers the conclusion with absolute convergence under `Papers.arxiv_2312_05938.HasDoubleAbsConv s b`.

4. **Weight $\xi_{n^*}(k)$ vs. unit divisibility indicator $\mathbf{1}_{n^* \mid k}$ in $CR'$-series (Theorem 3.9, `main.tex:88, 283`, `arXiv:2312.05938v1`)**
   - *Literal claim*: Both the introduction (`main.tex:88`) and Theorem 3.9 (`main.tex:283`) write the second-variable expansion as $\frac{\mu(\overline{n})}{(n^*)^s} \sum_{k=1}^\infty \xi_{n^*}(k)\, b(k/n^*) c_n^{(s)}(k^s)$ where $\xi_d(k) = d$ if $d \mid k$ and $0$ otherwise (`xiIndicator`). Because replacing $k$ by $m n^*$ already cancels $(n^*)^{-s}$ via $(n^*)^s$ in Theorem 3.8, retaining $\xi_{n^*}(k) = n^*$ introduces an extra factor of $n^*$ whenever $n$ is not squarefree.
   - *Refutation*: `Papers.arxiv_2312_05938.exists_crSeries_not_crPrimeSeriesLiteral` and `Papers.arxiv_2312_05938.exists_crSeries_not_crPrimeSeriesLiteral_squarefree` prove for every $s \ge 1$ that $f \equiv 1$ admits a $CR$-series expansion (`a 1 = 1`) yet admits no `HasCRPrimeSeriesLiteral` representation (evaluating at $n = 2$ and $n = 4$ gives $1 = 2$).
   - *Adjusted formulation*: Replacing `xiIndicator` with the unit divisibility indicator `Papers.arxiv_2312_05938.divIndicator`, `Papers.arxiv_2312_05938.crSeries_iff_crPrimeSeries` and `Papers.arxiv_2312_05938.crSeries_iff_crPrimeSeries_squarefree` establish the full equivalence.

5. **Klee-example formula for $c_k^{(s)}(n)$ (Example 3.10, `main.tex:322`, `arXiv:2312.05938v1`)**
   - *Literal claim*: In the concluding Example 3.10, $c_k^{(s)}(n) = \sum_{d \mid k} \xi_d^{(s)}(n) \frac{\mu(d)}{d^s}$, which misplaces the Möbius argument and inserts $1/d^s$.
   - *Refutation*: `Papers.arxiv_2312_05938.not_cohenRamanujanSum_eq_sum_xiPow_mul_moebius_div` shows for every $s \ge 1$ that at $(k, n) = (2, 1)$, $c_2^{(s)}(1) = -1$ whereas $\sum_{d \mid 2} \xi_d^{(s)}(1) \frac{\mu(d)}{d^s} = 1$.
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.cohenRamanujanSum_eq_sum_moebius_div_xiPow` proves $c_k^{(s)}(n) = \sum_{d \mid k} \mu(k/d)\, \xi_d^{(s)}(n)$.

6. **Klee $CR$-series denominator $\Phi_{2s}(k^s)$ (Example 3.10, Eq. (11), `main.tex:338`, `arXiv:2312.05938v1`)**
   - *Literal claim*: Applying $\Phi_{2s}(k^{2s}) = J_{2s}(k)$ to `main.tex:334`, Eq. (11) writes $\Phi_{2s}(k^s)$ instead of $\Phi_{2s}(k^{2s})$ in the denominators.
   - *Refutation*: `Papers.arxiv_2312_05938.not_kleeTotient_cr_series_literal` proves the literal identity fails at $s = 2, n = 1$, where the series converges absolutely (`Summable`) with nonnegative terms whose first two terms sum to $1 + \frac{1}{4} = \frac{5}{4} > \frac{\pi^4}{90} = \zeta(4)$.
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.kleeTotient_cr_series_sound` proves the valid expansion with $J_{2s}(k)$, and `Papers.arxiv_2312_05938.jordanTotient_cr_series_repaired` proves the version with $\Phi_{2s}(k^{2s})$.

7. **Jordan totient left-hand side substitution (Example 3.10, `main.tex:342`, `arXiv:2312.05938v1`)**
   - *Literal claim*: Rewriting the left-hand side of `main.tex:334` as $\frac{J_s(n^s)\zeta(2s)}{n}$ confuses $\Phi_s(n^s) = J_s(n)$ with replacing $\Phi_s(n)$ by $J_s(n^s)$ without substituting $n \mapsto n^s$.
   - *Refutation*: `Papers.arxiv_2312_05938.not_kleeTotient_jordan_lhs_literal` disproves the display at $n = 2$ for every $s \ge 2$ ($J_s(2^s) \ge 12 > 2 \ge \Phi_s(2)$).
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.jordanTotient_cr_series_repaired` proves the valid expansion for $f(n) = \frac{J_s(n)\zeta(2s)}{n^s} = \frac{\Phi_s(n^s)\zeta(2s)}{n^s}$.

8. **Concluding $CR'$-series expansion (Example 3.10, `main.tex:346-347`, `arXiv:2312.05938v1`)**
   - *Literal claim*: Applies the $CR'$ transformation to the misprinted display Eq. (11), combining $\Phi_{2s}(k^s)$, $\xi_{n^*}(k)$, and the un-substituted left-hand side $\frac{\Phi_s(n)\zeta(2s)}{n}$.
   - *Refutation*: `Papers.arxiv_2312_05938.not_kleeTotient_crPrime_literal` disproves `main.tex:347` at $s = 2, n = 1$, where the series converges absolutely (`Summable`) with nonnegative terms whose first two terms sum to $1 + \frac{1}{4} = \frac{5}{4} > \frac{\pi^4}{90} = \zeta(4)$.
   - *Adjusted formulation*: `Papers.arxiv_2312_05938.jordanTotient_crPrime_series_repaired` proves the valid `HasCRPrimeSeries` expansion of $f(n) = \frac{J_s(n)\zeta(2s)}{n^s}$ with coefficients $b(m) = \frac{1}{\Phi_{2s}(m^{2s})} = \frac{1}{J_{2s}(m)}$ for squarefree $m$ (and $0$ otherwise).

## Source & Attribution

- **Title**: *A reciprocity theorem for the Cohen-Ramanujan sums and its application to Cohen-Ramanujan expansions in the second variable*
- **Author(s)**: K Vishnu Namboothiri, Vinod Sivadasan
- **Copyright**: Copyright © 2023 K Vishnu Namboothiri, Vinod Sivadasan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05938 (`arXiv:2312.05938v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Context

- **Axioms**: Every theorem in `Papers.arxiv_2312_05938` depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Canonical shared carriers**: The formalization builds directly on `Mathlib` (notably `UniqueFactorizationMonoid.radical`, `ArithmeticFunction.moebius`, `riemannZeta`, and `Nat.exists_prime_lt_and_le_two_mul`) and `PaperLib` (`PaperLib.NumberTheory.CohenRamanujan.Basic`, `PaperLib.NumberTheory.CohenRamanujan.Sums`, `PaperLib.NumberTheory.ArithmeticFunction.JordanTotient`, and `PaperLib.NumberTheory.ArithmeticDirichletSeries.AnalyticIdentities`).
- **Statement discrepancies and adjusted formulations**: Several literal displays and theorem statements in `main.tex` require adjustments to hold verbatim (missing double absolute summability hypotheses in Hardy–Wright Theorem 270 and the converse theorem, a factor of $k$ in place of $k^s$ in an absolute-convergence bound, the $\xi_{n^*}(k)$ weight in place of the unit divisibility indicator $\mathbf{1}_{n^* \mid k}$ in $CR'$-series expansions, and exponent/divisor typos in the concluding Klee–Jordan example). Every such literal claim is explicitly shown not to hold as stated via counterexample theorem and proved in sharp amended form; see [Formalization Notes](#formalization-notes).
- **Minor statement/proof notes**:
  - In Theorem 3.8 (`main.tex:259-264`), the statement reads "square-free integers $k$ and $n$", whereas the proof (`main.tex:266-280`) and downstream Theorem 3.9 (`main.tex:294-305`) apply it to arbitrary positive integers $k, n \ge 1$. `Papers.arxiv_2312_05938.cohenRamanujanSum_reciprocity` proves the full positive-integer statement and `Papers.arxiv_2312_05938.cohenRamanujanSum_reciprocity_squarefree` provides the literal squarefree specialization.
  - Benign typographical misprints in proof steps ($f(n^s)$ written for $f(n)$ at `main.tex:301, 310`, and the dummy summation index typo $k = 1$ in $\sum_{k=1}^\infty \mu(kd)/d^{2s}$ at `main.tex:332`) are smoothed in the corresponding proofs; the unused background citation Eq. (4) (`main.tex:113`, citing Cohen 1959 Theorem 2) also contains a transcription typo ($J_s(n)$ and $m = n/(k,n)$) and is never referenced in §3.

## Module Architecture

- [Papers/arxiv_2312_05938/](Papers/arxiv_2312_05938/): Root umbrella module exporting the entire formalization.
- [Defs.lean](Papers/arxiv_2312_05938/Defs.lean): Core/star decomposition (`core`, `starPart`), divisor weights (`xiIndicator`, `divIndicator`, `xiPow`), double absolute summability and $CR$/$CR'$ expansion predicates (`HasDoubleProductSummable`, `HasDoubleAbsConv`, `HasCRSeries`, `HasCRPrimeSeriesLiteral`, `HasCRPrimeSeries`), and Hardy–Wright infinite Möbius inversion (`hardy_wright_inversion_forward`, `hardy_wright_inversion_backward`).
- [Reciprocity.lean](Papers/arxiv_2312_05938/Reciprocity.lean): Multiplicativity of $\mu(k) c_k^{(s)}(n)$ in $n$ for squarefree $k$, generalized-GCD divisor sum identity, vanishing off multiples of $(k^*)^s$, core reduction, squarefree symmetry, and the full Cohen–Ramanujan reciprocity theorem.
- [DirectExpansions.lean](Papers/arxiv_2312_05938/DirectExpansions.lean): Existence and uniqueness of recursive coefficients `crDualCoeff`, the direct $CR$-to-$CR'$ sufficient condition with sharp $k^s$ norm bound (plus disproof of the literal factor-$k$ inequality), and the repaired converse theorem under `HasDoubleAbsConv`.
- [ReciprocityExpansions.lean](Papers/arxiv_2312_05938/ReciprocityExpansions.lean): Disproof of the literal $\xi_{n^*}$-weighted $CR'$ equivalence (`exists_crSeries_not_crPrimeSeriesLiteral`) and proof of the repaired equivalence with `divIndicator` (`crSeries_iff_crPrimeSeries`).
- [BertrandBlocks.lean](Papers/arxiv_2312_05938/BertrandBlocks.lean): Disjoint squarefree Bertrand prime blocks $N_m$ and cutoffs $X_m$ with oscillating Möbius divisor sums and central binomial growth bounds.
- [ConverseCounterexample.lean](Papers/arxiv_2312_05938/ConverseCounterexample.lean): Counterexample to the literal converse theorem (`not_crExpansion_converse_literal`, Theorem 3.6, `main.tex:237-239`) and to the literal Hardy–Wright Theorem 270 restatement (`not_hardy_wright_inversion_literal`, `main.tex:125-126`).
- [KleeSeries.lean](Papers/arxiv_2312_05938/KleeSeries.lean): Finite Klee–totient identities, repaired $\xi_d^{(s)}$ representation, Ramanujan's Equation 9.5 (`ramanujan_eq_9_5`), and the convergent Klee-function $CR$-series (`kleeTotient_cr_series_sound`).
- [KleeExample.lean](Papers/arxiv_2312_05938/KleeExample.lean): Refutations of the literal example displays (Example 3.10, `main.tex:322, 338, 342, 346-347`) and proofs of the sharp repaired $CR$ and $CR'$ Klee–Jordan expansions.

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2312_05938` | Status |
|:--- |:--- |:--- |
| §1–2 (`86–88`) $\overline{n}$, $n^*$, $\xi_d(k)$ | `core`, `starPart`, `xiIndicator`, `divIndicator`, `xiPow` | Formalized |
| §2 (`125–126`) Hardy–Wright Thm 270 | `not_hardy_wright_inversion_literal`; `hardy_wright_inversion_forward`, `hardy_wright_inversion_backward` | Disproved literal; repaired |
| §3 (Theorem 3.1, `131–133`) | `moebius_mul_intCohenRamanujanSum_mul_coprime`, `moebius_mul_cohenRamanujanSum_mul_coprime` | Proved |
| §3 (Theorem 3.2, `157–162`) | `moebius_mul_intCohenRamanujanSum_eq_sum_genGcd`, `moebius_mul_cohenRamanujanSum_eq_sum_genGcd` | Proved |
| §3 (Lemma 3.3, `176–178`) Vanishing lemma | `intCohenRamanujanSum_eq_zero_of_not_starPart_pow_dvd`, `cohenRamanujanSum_eq_zero_of_not_starPart_pow_dvd` | Proved |
| §3 (Lemma 3.4, `181–183`) | `intCohenRamanujanSum_mul_starPart_pow`, `cohenRamanujanSum_mul_starPart_pow` | Proved |
| §3 (Theorem 3.5, `203–220`) Direct expansion | `crDualCoeff`, `exists_unique_crDualCoeff`, `crExpansion_first_to_second_of_squarefree` | Proved |
| §3 (Theorem 3.5 proof, `231`) Convergence bound | `not_crExpansion_first_to_second_norm_bound_literal`; `crExpansion_first_to_second_norm_bound` | Disproved $k$; proved $k^s$ |
| §3 (Theorem 3.6, `237–239`) Converse theorem | `not_crExpansion_converse_literal`; `crExpansion_converse_repaired` | Disproved literal; repaired |
| §3 (Lemma 3.7, `251–253`) | `moebius_mul_intCohenRamanujanSum_pow_symm`, `moebius_mul_cohenRamanujanSum_pow_symm` | Proved |
| §3 (Theorem 3.8, `259–264`) | `cohenRamanujanSum_reciprocity`, `cohenRamanujanSum_reciprocity_squarefree` | Proved (all $k,n \ge 1$) |
| §3 (Theorem 3.9, `282–284`) | `exists_crSeries_not_crPrimeSeriesLiteral`, `exists_crSeries_not_crPrimeSeriesLiteral_squarefree`; `crSeries_iff_crPrimeSeries`, `crSeries_iff_crPrimeSeries_squarefree` | Disproved literal $\xi_{n^*}$; repaired with `divIndicator` |
| §3 (Example 3.10, `315–320, 323–335`) | `kleeTotient_eq_mul_sum_moebius_div`, `xiPow_eq_sum_divisors_cohenRamanujanSum`, `kleeTotient_eq_finset_sum_cohenRamanujanSum`, `ramanujan_eq_9_5`, `kleeTotient_cr_series_sound` | Proved |
| §3 (Example 3.10, `322`) $\xi_d^{(s)}$ identity | `not_cohenRamanujanSum_eq_sum_xiPow_mul_moebius_div`; `cohenRamanujanSum_eq_sum_moebius_div_xiPow` | Disproved literal; repaired |
| §3 (Example 3.10, Eq. (11), `338`) | `not_kleeTotient_cr_series_literal`; `jordanTotient_cr_series_repaired` | Disproved literal; repaired |
| §3 (Example 3.10, `342`) Jordan LHS rewrite | `not_kleeTotient_jordan_lhs_literal`; `jordanTotient_cr_series_repaired` | Disproved literal; repaired |
| §3 (Example 3.10, `346–347`) Example $CR'$ series | `not_kleeTotient_crPrime_literal`; `jordanTotient_crPrime_series_repaired` | Disproved literal; repaired |
