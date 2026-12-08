# Formalization of Ballantine–Merca (`arXiv:2302.01253v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Cristina Ballantine and Mircea Merca, *"$6$-regular partitions: new combinatorial properties, congruences, and linear inequalities"* (`arXiv:2302.01253v1`).

## Source & Attribution

- **Title**: *$6$-regular partitions: new combinatorial properties, congruences, and linear inequalities*
- **Author(s)**: Cristina Ballantine, Mircea Merca
- **Copyright**: Copyright © 2023 Cristina Ballantine, Mircea Merca (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01253 (`arXiv:2302.01253`, formalized version `arXiv:2302.01253v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, examples, congruences, analytic and combinatorial theorems, recurrences, truncated identities, unconditional linear inequalities, and counterexamples in `main.tex` (`arXiv:2302.01253v1`) are formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatized theorems.

In Section 8 ("Inequalities and open problems"), the authors propose several open conjectures on truncated series:

- All **open conjectures** (Conjecture 1, the full modulo-$3$ series conjecture, Conjecture 2 / eq. (18), sharp Conjecture 3 / eq. (19), sharp Conjecture 4, Conjecture 5 / eq. (20), and Conjecture 6 / eq. (21)) are defined as explicit `Prop` predicates in `PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean` (`Nat.Partition.BallantineMerca*Conjecture`), bridged to the paper's notation in `Papers/arxiv-2302.01253/OpenConjectures.lean`.
- Conditional consequences (eq. (17) from `Nat.Partition.BallantineMercaEulerModThreeConjecture`, the weaker `m = 1, 3` double inequality from `Nat.Partition.BallantineMercaEulerConjecture`, cross-conjecture implications Conjecture 2 → Conjecture 3 and Conjecture 5 → Conjecture 6, and the $6$-regular triangular double inequality) are proved under those explicit `Prop` hypotheses under standard Lean axioms.
- Unconditional $k = 0$ inequalities and explicit disproofs of two over-optimistic strictness thresholds in the original text are proved unconditionally under standard Lean axioms; see [Formalization Notes](#formalization-notes) for all compiled source discrepancies and compiling counterexamples.

## Module Architecture

- **Shared mathematical infrastructure**:
  - [`PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean) — canonical `Nat.Partition` counts (`regularCount`, `distinctAvoidingTwoModSixCount`), periodic and polygonal indicator sequences (`triangularRho`, `sixPentagonalIndicator`, `octagonalSignedIndicator`, `oblongRhoIndicator`), truncated sums/differences, open-conjecture `Prop` predicates, unconditional `k = 0` bounds, conditional consequences, and raw strictness-threshold refutations.
- **Root umbrella**:
  - [`Papers/arxiv_2302_01253/`](Papers/arxiv_2302_01253/) — exports all 15 submodules under `Papers.arxiv_2302_01253`.
- **Paper submodules (`Papers/arxiv-2302.01253/`)**:
  - [`Defs.lean`](Papers/arxiv_2302_01253/Defs.lean) — partition counts (`partitionCount`, `bRegular`, `b6`, `b3`, `b6e`, `b6o`, `b6ee`, `b6eo`, `q2`, `cCount`, `dCount`), zero/rational extensions (`pInt`, `pDivThree`, `b6Int`, `q2Int`, `dInt`, `mInt`, `pTildeInt`), auxiliary statistics (`alphaPrime`, `mCount`, `pTildeCount`, `rho`, `alphaSeq`, `betaSeq`, `gammaSeq`, `mexEven`, `pmEven`, `pmEvenGt`), generating series, and concrete enumerations ($n = 7, 14, 17, 18$).
  - [`Congruences.lean`](Papers/arxiv_2302_01253/Congruences.lean) — modulo-$3$ theta factorizations, sum-of-squares Diophantine obstructions, infinite congruence families for $b_6(n)$ (Theorem 1.1, Corollary 1.2, Hou–Sun–Zhang identities (2)/(3)), and generalized modulo-$3$ congruences for $b_3(n)$.
  - [`ParityAnalytic.lean`](Papers/arxiv_2302_01253/ParityAnalytic.lean) — analytic generating-series proof of Theorem 1.3 (`(-1)^n Q_2(n) = b_{6,e}(n) - b_{6,o}(n)`), partition scaling/division, and Glaisher's explicit binary bijection $\varphi_{Gl}$.
  - [`ParityCombinatorics.lean`](Papers/arxiv_2302_01253/ParityCombinatorics.lean) — involutive/bijective combinatorial proof of Theorem 1.3, Corollary 1.4 (`Q_2(n) \equiv b_6(n) \pmod 2`), and Corollary 3.1 (`Q_2(n) = b_{6,ee}(n) - b_{6,eo}(n)`).
  - [`QuintupleRestricted.lean`](Papers/arxiv_2302_01253/QuintupleRestricted.lean) — Watson's quintuple product identity in formal power series and Laurent-polynomial power series (eq. (10)).
  - [`Restricted48.lean`](Papers/arxiv_2302_01253/Restricted48.lean) — mod-$48$ restricted partition identities (Theorem 1.5, Corollary 1.6, Corollary 1.7) relating $Q_2(n)$, $b_6(n)$, $c(n)$, $d(n)$, $b_{6,e}$, $b_{6,o}$, $b_{6,ee}$, and $b_{6,eo}$.
  - [`Recurrences.lean`](Papers/arxiv_2302_01253/Recurrences.lean) — partition expansion (7), Euler-type pentagonal recurrence (8) and $p_{< 6}(n)$ remark, and the triangular-number recurrence Theorem 1.10 with its generalized-octagonal parity corollary.
  - [`Q2Recurrences.lean`](Papers/arxiv_2302_01253/Q2Recurrences.lean) — analytic proofs of Theorem 1.12 (i)–(ii), $\mathrm{mex}_{2,2}$ interpretation (including counterexample and repair for the `pm_{2j}` indexing shift), mod-$2$/mod-$3$ congruences, and Theorem 1.14 (i)–(ii).
  - [`FranklinInvolution.lean`](Papers/arxiv_2302_01253/FranklinInvolution.lean) — Franklin's sign-reversing involution on distinct-parts partitions and combinatorial pentagonal number theorem.
  - [`WrightBijection.lean`](Papers/arxiv_2302_01253/WrightBijection.lean) — Wright's shifted-Durfee bijection $\xi_{6,1}$ and the combinatorial proof of Theorem 1.12 (ii).
  - [`Theorem10Combinatorial.lean`](Papers/arxiv_2302_01253/Theorem10Combinatorial.lean) — four-step combinatorial proof of Theorem 1.14 (ii) via families $\mathcal{A}(n)$, $\mathcal{B}(n)$, $\mathcal{C}(n)$ and involutions (`calAFranklinInv`, `calAMergeInv`, `zetaInv`), plus the compiling witness for the Section 7.3 involution-case parity typo.
  - [`TruncatedPentagonal.lean`](Papers/arxiv_2302_01253/TruncatedPentagonal.lean) — Andrews–Merca and Xia–Zhao truncated pentagonal series, Euler's first $q$-exponential theorem, and $q$-binomial quotient expansions.
  - [`TruncatedCombinatorics.lean`](Papers/arxiv_2302_01253/TruncatedCombinatorics.lean) — Gaussian polynomial rectangular-partition generating identity and bijective series identifications for $M_k(n)$ (eq. (11)) and $\widetilde{P}_k(n)$ (eq. (12)).
  - [`TruncatedRegular.lean`](Papers/arxiv_2302_01253/TruncatedRegular.lean) — Theorems 1.8 and 1.9, strict positivity witness for $M_k(k(3k+1)/2)$, Corollary 8.1, double inequality (16) (both $p(n)$ and $\mathrm{mex}_{2,2}$ forms), and the counterexample to the intermediate proof display of Theorem 1.9.
  - [`OpenConjectures.lean`](Papers/arxiv_2302_01253/OpenConjectures.lean) — Section 8 generating-series vanishing/divisibility results, series rewrites (18)–(21), unconditional $k = 0$ bounds, conditional double inequalities and implications, paper-notation conjecture bridges, and sharp threshold counterexamples.

## Verification

All declarations across `PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean`, `Papers/arxiv_2302_01253/`, and the 15 submodules under `Papers/arxiv-2302.01253/` build with zero warnings and zero `sorry`s under Lean `v4.36.0` (`warningAsError = true`), pass `lake exe runLinter --no-build`, pass scoped `lake exe module-system`, and depend exclusively on the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`.

## Formalization Notes

This file documents the compiled source discrepancies identified during formalization of Cristina Ballantine and Mircea Merca, *"$6$-regular partitions: new combinatorial properties, congruences, and linear inequalities"* (`main.tex`, version `arXiv:2302.01253v1`), along with the corresponding compiling Lean counterexamples and repaired statements.

All main proved theorems (Theorem 1.1, Corollary 1.2, Theorem 1.3, Corollary 1.4, Theorem 1.5, Corollary 1.6, Corollary 1.7, eq. (7), eq. (8), Theorem 1.8, Theorem 1.9, Theorem 1.10 and Corollary 1.11, Theorem 1.12, Theorem 1.14, Corollary 8.1, and eq. (16)) hold as stated. Five localized discrepancies occur in auxiliary remarks, intermediate proof steps, and two strictness-threshold conjectures in Section 8.

### 1. Even minimal excludant indexing in the Section 1 remark

- **Location**: `main.tex`, line 458 ($\mathrm{mex}_{2,2}$ remark following Theorem 1.12).
- **Printed claim**: $p\bigl(n - j(j + 1)\bigr) - p\bigl(n - (j + 1)(j + 2)\bigr) = pm_{2j}(n)$, where $pm_{2j}(n)$ counts partitions of $n$ with $\mathrm{mex}_{2,2}(\lambda) = 2j$.
- **Discrepancy**: As explained in the preceding sentence of the remark, appending $(2j, 2(j - 1), \dots, 4, 2)$ maps partitions of $n - j(j + 1)$ bijectively onto partitions of $n$ with $\mathrm{mex}_{2,2}(\lambda) > 2j$ (`pmEvenGt j n`). Consequently, $p\bigl(n - j(j + 1)\bigr) - p\bigl(n - (j + 1)(j + 2)\bigr) = pm_{> 2j}(n) - pm_{> 2(j + 1)}(n) = pm_{2(j + 1)}(n)$ (`pmEven (j + 1) n`), rather than $pm_{2j}(n)$. Note that the subsequent conclusions of the paper (the $\mathrm{mex}_{2,2}$ restatement of Theorem 1.12 (i), eq. (16), and eq. (17)) already use the shifted index $2(j + 1)$.
- **Lean counterexample**: `Papers.arxiv_2302_01253.mexEven_remark_counterexample_two` in [`Q2Recurrences.lean`](Papers/arxiv_2302_01253/Q2Recurrences.lean) shows that at $j = 0$ and $n = 2$, `pmEven 0 2 = 0` whereas `pInt 2 - pInt 0 = 1 = pmEven 1 2`.
- **Repaired identity**: `Papers.arxiv_2302_01253.pmEven_succ_eq_pInt_sub` and `Papers.arxiv_2302_01253.q2_eq_card_mexEven_mod_six` in [`Q2Recurrences.lean`](Papers/arxiv_2302_01253/Q2Recurrences.lean).

### 2. Intermediate expanded display in the proof of Theorem 1.9

- **Location**: `main.tex`, Section 5, lines 750–753.
- **Printed display**:
  $$(-1)^k\left(\Bigl(\sum_{n=1}^\infty p(n)\, q^n\Bigr)\Bigl(\sum_{n=-k}^k (-1)^n\, q^{n(3n-1)/2}\Bigr) - \sum_{n=1}^\infty b_6(n)\, q^n\right) = \Bigl(\sum_{n=1}^\infty b_6(n)\, q^n\Bigr)\Bigl(\sum_{n=0}^\infty \widetilde{P}_k(n)\, q^{6n}\Bigr).$$
- **Discrepancy**: Multiplying line 745 by $\sum_{n=0}^\infty b_6(n)\, q^n = (q^6; q^6)_\infty / (q; q)_\infty$ retains the $n = 0$ constant terms ($p(0) = b_6(0) = 1$) in all three series and keeps the dilated exponent $q^{3n(3n-1)}$ rather than $q^{n(3n-1)/2}$. With the $n = 0$ terms omitted and $q^{n(3n-1)/2}$ in place of $q^{3n(3n-1)}$, at $k = 1$ the coefficient of $q^2$ is $1$ on the printed left-hand side and $0$ on the printed right-hand side.
- **Lean counterexample**: `Papers.arxiv_2302_01253.thm5a_proof_display_counterexample` in [`TruncatedRegular.lean`](Papers/arxiv_2302_01253/TruncatedRegular.lean).
- **Repaired identity**: `Papers.arxiv_2302_01253.thm5a_series` and Theorem 1.9 (`thm5a_truncated_b6_eq_sum_Icc`, `thm5a_truncated_b6_eq_sum_Iic`) in [`TruncatedRegular.lean`](Papers/arxiv_2302_01253/TruncatedRegular.lean).

### 3. Parity condition in the second case of the $\mathcal{A}(n)$ involution

- **Location**: `main.tex`, Section 7.3, line 857 (combinatorial proof of Theorem 1.14 (ii)).
- **Printed text**: The first branch applies when $\ell(\lambda^{3\mid}) \not\equiv \ell(\mu) \pmod{2}$, and the second branch also prints "If $\ell(\lambda^{3\mid}) \not\equiv \ell(\mu) \pmod{2}$ and $\lambda^{3\mid} \neq \mu$, let $i$ be the smallest integer such that $\lambda^{3\mid}_i \neq \mu_i$...".
- **Discrepancy**: The second branch must carry the complementary condition $\ell(\lambda^{3\mid}) \equiv \ell(\mu) \pmod{2}$ and $\lambda^{3\mid} \neq \mu$. Under the literal printed text, the two cases overlap on $\ell(\lambda^{3\mid}) \not\equiv \ell(\mu) \pmod{2}$ while leaving pairs with $\lambda^{3\mid} \neq \mu$ and $\ell(\lambda^{3\mid}) \equiv \ell(\mu) \pmod{2}$ (such as $n = 9$, $\lambda = (6)$, $\mu = (3)$) unhandled.
- **Lean counterexample**: `Papers.arxiv_2302_01253.calAMergeInv_erratum_witness` in [`Theorem10Combinatorial.lean`](Papers/arxiv_2302_01253/Theorem10Combinatorial.lean).
- **Repaired involution**: `Papers.arxiv_2302_01253.calAMergeInv` and `sum_calA_eq_sum_calB` in [`Theorem10Combinatorial.lean`](Papers/arxiv_2302_01253/Theorem10Combinatorial.lean).

### 4. Strictness threshold in Conjecture 3 and eq. (19)

- **Location**: `main.tex`, Section 8.2, lines 990–996 (Conjecture 3) and lines 1000–1004 (eq. (19)).
- **Printed claim**: For $n \ge 0$ and $k > 0$,
  $$(-1)^{k-1}\left(\alpha_n - \sum_{j=-k}^k (-1)^j\, b_6\bigl(n - j(3j - 1)/2\bigr)\right) \ge 0 \qquad \Bigl(\text{equivalently } \sum_{j=-\infty}^\infty (-1)^j\, \widetilde{P}_k\bigl(n - 3j(3j - 1)\bigr) \ge 0\Bigr),$$
  with strict inequality if $n \ge k(3k + 1)/2$.
- **Discrepancy**: For the symmetric truncation $\sum_{j=-k}^k$, the generating-series difference has leading potentially nonzero term at $X^{(k+1)(3k+2)/2}$ (`Nat.Partition.truncatedSymPentagonalRegularDiff_eq_add`), not $X^{k(3k+1)/2}$. At $k = 1$ and $n = k(3k + 1)/2 = 2$, the expression evaluates to $0$ rather than a strictly positive integer; strict inequality first occurs at $n = 5 = (1 + 1)(3 \cdot 1 + 2)/2$.
- **Lean counterexample**: `Nat.Partition.truncatedSymPentagonalRegularDiff_one_two` and `Nat.Partition.not_ballantineMercaRegularSymPentagonalRawConjecture` in [`../../PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean), and `Papers.arxiv_2302_01253.cj2a_raw_counterexample_one_two` / `not_ballantineMercaRegularSymPentagonalRawConjecture_paper` in [`OpenConjectures.lean`](Papers/arxiv_2302_01253/OpenConjectures.lean).
- **Repaired conjecture**: `Nat.Partition.BallantineMercaRegularSymPentagonalConjecture` with the sharp threshold $n \ge (k + 1)(3k + 2)/2$ (bridged by `ballantineMercaRegularSymPentagonalConjecture_iff_paper` and proved from Conjecture 2 in `ballantineMercaRegularSymPentagonalConjecture_of_pentagonal_paper`).

### 5. Strictness threshold in Conjecture 4 (ii)

- **Location**: `main.tex`, Section 8.2, lines 1021–1029 (specifically line 1027).
- **Printed claim**: For $n, k \ge 0$, $\sum_{j=0}^{3k+2} \rho_j\, b_6\bigl(n - j(j + 1)/2\bigr) \le \beta_n$, with strict inequality if $n \ge (3k + 2)(3k + 3)/2$.
- **Discrepancy**: As stated in the paper's general series remark at line 1013 (and verified in Lean by `coeff_betaSeries_sub_bRegularSeries_mul_truncTriangular_eq_zero_of_lt`), truncating at $m = 3k + 2$ yields zero discrepancy for all $n < (m + 1)(m + 2)/2 = (3k + 3)(3k + 4)/2$. At $k = 0$ and $n = (3 \cdot 0 + 2)(3 \cdot 0 + 3)/2 = 3$, one has $b_6(3) - 2 b_6(2) + b_6(0) = 3 - 4 + 1 = 0 = \beta_3$, so strict inequality fails. The sharp threshold is $n \ge (3k + 3)(3k + 4)/2$ ($n \ge 6$ when $k = 0$).
- **Lean counterexample**: `Nat.Partition.truncatedTriangularRegularSum_six_two_three` and `Nat.Partition.not_ballantineMercaRegularTriangularRawConjecture` in [`../../PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Partition/TruncatedRegularConjectures.lean), and `Papers.arxiv_2302_01253.conj4_raw_counterexample_zero_three` / `not_ballantineMercaRegularTriangularRawConjecture_paper` in [`OpenConjectures.lean`](Papers/arxiv_2302_01253/OpenConjectures.lean).
- **Repaired conjecture**: `Nat.Partition.BallantineMercaRegularTriangularConjecture` with the sharp threshold $n \ge (3k + 3)(3k + 4)/2$ in part `(ii)` (bridged by `ballantineMercaRegularTriangularConjecture_iff_paper`).
