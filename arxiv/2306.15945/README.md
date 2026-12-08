# `arxiv-2306.15945` — Permutation Polynomial Interleaved Zadoff-Chu Sequences

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, standard Lean axioms) formalization of:

> Fredrik Berggren and Branislav M. Popović, *Permutation Polynomial Interleaved Zadoff-Chu
> Sequences*, *IEEE Transactions on Information Theory* (Aug. 2024, DOI
> `10.1109/tit.2024.3394872`; `arXiv:2306.15945`, 2024 journal-accepted revision; the staged source
> archive `NOTICE` records `arXiv:2306.15945` without a version suffix).

## Formalization Notes

Source examined: Fredrik Berggren and Branislav M. Popović, *Permutation Polynomial Interleaved
Zadoff-Chu Sequences*, *IEEE Transactions on Information Theory* (Aug. 2024, DOI
`10.1109/tit.2024.3394872`; `arXiv:2306.15945`, 2024 journal-accepted revision; the staged archive
`NOTICE` records `arXiv:2306.15945` without a version suffix).

All main results — Theorem 1, Theorem 2, Corollary 1, Appendices A–B (Lemmas 1–4), and Examples 1–4
and 6 — hold as stated. Four minor typographical omissions and boundary-index details in displayed
equations of Sections III-C and IV were identified during formalization, verified by Lean
counterexamples on genuine quadratic permutation polynomials satisfying all standing assumptions of
the paper, and formalized in their exact amended forms.

---

### 1. Odd-Length Parity Term in Modulation Sequence Phase (`Section III-C, Eq. (32))

- **Source location**: `Permutation_Polynomial_Interleaved_Zadoff-Chu_Sequences.tex`,
  Section III-C, lines 308 and 314–316 (`\label{eq:wmod}`, Eq. (32) in `arXiv:2306.15945`).
- **Note**: For $q = 0$ and $\pi[k] = f_2 k^2 + f_1 k + f_0 \pmod N$, Eq. (32) writes the
  modulation sequence $w[k] = x[\pi[k]]\,x^*[k]$ as
  $$w[k] = W_N^{u\left(f_2^2 k^4 + 2 f_1 f_2 k^3 + (2 f_2 f_0 + f_1^2 - 1)k^2 + (2 f_1 f_0 + (f_1 - 1)(N \bmod 2))k + f_0(f_0 + (N \bmod 2))\right)/2}.$$
  Expanding $(\pi[k] + (N \bmod 2))\pi[k] - (k + (N \bmod 2))k$ produces an additional parity term
  $+ f_2 (N \bmod 2) k^2$ from the linear $(N \bmod 2)\pi[k]$ contribution, which vanishes for even
  $N$ (`ZMod.qppModulationSeq_qppPoly_zero_eq_literalWmodSeq_of_even`) but is nonzero when $N$ is
  odd and $2 \nmid f_2 k$.
- **Counterexample in Lean**: `ZMod.qppModulationSeq_nine_ne_literalWmodSeq` (with irreducibility
  verified in `ZMod.isIrreducibleQPP_nine_three_one`) in `UniquenessModulation.lean`. For $N = 9$,
  coprime root index $u = 1$, $q = 0$, and the irreducible QPP $\pi[k] = 3k^2 + k \pmod 9$
  ($f_2 = 3, f_1 = 1, f_0 = 0$) at $k = 1$, one has $\pi[1] = 4$, $x[4] = W_9^{10} = W_9^1 = x[1]$,
  and $w[1] = 1$, whereas the printed right-hand side evaluates to $W_9^{15/2} \neq 1$.
- **Formalized statement**: `ZMod.qppModulationSeq_qppPoly_zero_intCast` in
  `UniquenessModulation.lean`, restoring $(2 f_2 f_0 + f_1^2 - 1 + f_2 (N \bmod 2))k^2$ for all
  $N \ge 1$.

---

### 2. Shift Expansion Coefficients of the Modulation Sequence (`Section III-C, Eq. (33))

- **Source location**: `Permutation_Polynomial_Interleaved_Zadoff-Chu_Sequences.tex`,
  Section III-C, lines 309 and 320–322 (`\label{eq:wperiodt}`, Eq. (33) in `arXiv:2306.15945`).
- **Note**: Eq. (33) writes the shift factorization of $w[k + \delta]$ at $q = 0$ as
  $$w[k + \delta] = w[k]\,w[\delta]\,W_N^{u\left(2\delta f_2 k^3 + 3 f_2 \delta(f_2 \delta + f_1)k^2 + \delta(2 f_2 \delta^2 + 3 f_1 f_2 \delta + f_1^2 - 1 + 2 f_2 f_0)k - f_0(f_0 + (N \bmod 2))\right)}.$$
  Computing the phase difference between $k + \delta$ and $(k, \delta)$ shows that:
  (i) the $k^3$ and $\delta^3 k$ coefficients carry $f_2^2$ rather than $f_2$
  ($2\delta f_2^2 k^3$ and $2 f_2^2 \delta^3 k$),
  (ii) the linear $k$ coefficient includes $+ f_2 (N \bmod 2)\delta$ when $N$ is odd, and
  (iii) the constant term is $-\frac{1}{2} f_0(f_0 + (N \bmod 2))$ (half-turn exponent rather than
  full-turn exponent). Note that in Example 4 ($N = 2^{n_0}$, $f_2 = 2^v$, $f_0 = 0$,
  $\delta = N / f_2$), $f_2 \delta = N$ makes both $2\delta f_2^2 k^3$ and $2 f_2^2 \delta^3 k$
  integer multiples of $N$, so Example 4's period $T = 2^{n_0 - v}$ remains completely valid.
- **Counterexample in Lean**: `ZMod.qppModulationSeq_thirtyTwo_ne_literalWperiodtRhs` (with
  irreducibility verified in `ZMod.isIrreducibleQPP_thirtyTwo_two_one`) in
  `UniquenessModulation.lean`. For $N = 32$, $u = 1$, $q = 0$, and the irreducible QPP
  $\pi[k] = 2k^2 + k \pmod{32}$ at $k = 1, \delta = 1$, one has $w[1] = W_{32}^4$ and
  $w[2] = W_{32}^{16} = -1$, whereas the printed right-hand side evaluates to
  $w[1]^2 W_{32}^{32} = W_{32}^8 \cdot 1 = W_{32}^8 = -i$ (the true shift twiddle factor
  $w[2] / w[1]^2$ is $W_{32}^{40} = W_{32}^8 = -i$ rather than the printed $W_{32}^{32} = 1$).
- **Formalized statement**: `ZMod.qppModulationSeq_qppPoly_zero_add_intCast` in
  `UniquenessModulation.lean`, proving the exact shift identity for all $N \ge 1$ and all integers
  $u, f_2, f_1, f_0, k, \delta$.

---

### 3. Root Index $u$ in Periodic Cross-Correlation Factorization (`Section IV, Eq. (36))

- **Source location**: `Permutation_Polynomial_Interleaved_Zadoff-Chu_Sequences.tex`,
  Section IV, lines 339–342 (`\label{eq:pccf}`, Eq. (36) in `arXiv:2306.15945`).
- **Note**: For two interleaved sequences $y_i[k] = w_i[k]\,x[k]$ sharing a Zadoff–Chu
  carrier $x[k] = W_N^{u(k + (N \bmod 2) + 2q)k/2}$, Eq. (36) writes
  $$\theta_{ij}(d) = C(d)\sum_{k=0}^{N-1} w_i[k]\,w_j^*[k + d]\,W_N^{-d k}, \qquad C(d) = W_N^{-(d + (N \bmod 2) + 2q)d/2},$$
  which specializes to unit root index $u = 1$
  (`ZMod.periodicCrossCorr_interleavedZadoffChu_one_eq_literal`). For a general coprime root index
  $u$, the carrier lag ratio $x[k]\,x^*[k + d]$ scales both exponents by $u$, giving
  $C_u(d) = W_N^{-u(d + (N \bmod 2) + 2q)d/2}$ and $W_N^{-u d k}$. At zero lag $d = 0$, both factors
  equal $1$ for every $u$, so Section IV's zero-lag orthogonality criterion is unaffected
  (`ZMod.periodicCrossCorr_interleavedZadoffChu_zero`).
- **Counterexample in Lean**: `ZMod.periodicCrossCorr_eight_ne_literalPccfRhs` (with irreducibility
  verified in `ZMod.isIrreducibleQPP_example2QPP0` and `ZMod.isIrreducibleQPP_eight_two_three_one`)
  in `OrthogonalSets.lean`. For $N = 8$, coprime root index $u = 3$, $q = 0$, lag $d = 3$, and the
  irreducible QPPs $\pi_0[k] = 2k^2 + k \pmod 8$ and $\pi_1[k] = 2k^2 + 3k + 1 \pmod 8$, the actual
  cross-correlation $\theta_{0,1}(3)$ equals $8$, whereas the $u$-omitted expression evaluates to
  $0$.
- **Formalized statement**: `ZMod.periodicCrossCorr_interleavedZadoffChu_intCast` and
  `ZMod.periodicCrossCorr_interleavedZadoffChu` in `OrthogonalSets.lean`.

---

### 4. Exponent Threshold $n_0 \ge 3$ in Example 5 (`Section IV, Example 5`)

- **Source location**: `Permutation_Polynomial_Interleaved_Zadoff-Chu_Sequences.tex`,
  Section IV, Example 5, lines 344–346 (`arXiv:2306.15945`).
- **Note**: Example 5 considers $N = 2^{n_0}$ with $n_0 \ge 2$ and the two QPPs
  $\pi_0[k] = 2k^2 + k \pmod N$ and $\pi_1[k] = 2k^2 + (N/2 + 1)k \pmod N$ (with $q = 0$, inserting
  Eq. (32) into Eq. (36) at $d = 0$), stating that the cross-correlation reduces to
  $\sum_{k=0}^{N-1} (-1)^{k^2} = 0$. Since
  $$\frac{\pi_1[k]^2 - \pi_0[k]^2}{2} = N k^3 + \left(\frac{N^2}{8} + \frac{N}{2}\right)k^2,$$
  the term $\frac{N^2}{8} k^2$ is a multiple of $N$ when $n_0 \ge 3$ ($8 \mid N$), leaving
  $W_N^{u(N/2)k^2} = (-1)^{k^2}$; however, at the boundary $n_0 = 2$ ($N = 4$),
  $\frac{N^2}{8} + \frac{N}{2} = 2 + 2 = 4 = N$, so both QPPs produce the identical sequence and
  $\theta_{0,1}(0) = 4 \neq 0$.
- **Counterexample in Lean**: `ZMod.periodicCrossCorr_example5_two` (with QPP validity verified in
  `ZMod.isQuadraticPermPoly_example5QPP0_two` and `ZMod.isQuadraticPermPoly_example5QPP1_two`) in
  `OrthogonalSets.lean`, proving $\theta_{0,1}(0) = 4$ at $n_0 = 2$ for every integer $u$.
- **Formalized statement**: `ZMod.qppModulationSeq_example5_mul_star`,
  `ZMod.periodicCrossCorr_qppModulationSeq_example5_zero`, and `ZMod.periodicCrossCorr_example5_zero`
  in `OrthogonalSets.lean`, proving irreducibility, $w_0[k]\,\overline{w_1[k]} = (-1)^{k^2}$, and
  $\theta_{0,1}(0) = 0$ for all $n_0 \ge 3$ and every coprime root index $\gcd(u, 2^{n_0}) = 1$.

## Source & Attribution

- **Title**: *Permutation Polynomial Interleaved Zadoff-Chu Sequences*
- **Author(s)**: Fredrik Berggren, Branislav M. Popovic
- **Copyright**: Copyright © 2023 Fredrik Berggren, Branislav M. Popovic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.15945 (`arXiv:2306.15945v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Deductive coverage**: Every analytical definition, theorem, corollary, appendix lemma, algebraic
  identity, and numbered example (`Examples 1–6`) across Sections II–IV and Appendices A–B is
  formalized on canonical carriers (`ZMod N → ℂ`, `ZMod.dft`, `ZMod.stdAddChar`, and univariate
  polynomials `(ZMod N)[X]` with `Polynomial.IsPermutation`).
- **Conjecture and numerical plots**: The authors' empirical odd prime-power uniqueness conjecture
  in Section III-B ($N = p^n$ with prime $p > 3$ and $n > 1$) is formalized as the `Prop` definition
  `ZMod.PrimePowerQPPUniquenessConjecture`, paired with an analytic proof of the $N = 9 = 3^2$
  collapse (`ZMod.isBasicManipulatedZC_nine_of_isQuadraticPermPoly`). Exhaustive numerical search
  summaries up to $N \le 128$ (`Figs. 1–3`, full $N!$ permutation counts in `Table I`, and empirical
  maximum orthogonal-set sizes for $N = 25, 81, 98$) are computational illustrations outside the
  deductive theorem statements; the three qualitative cubic permutation polynomial regimes in
  `Table I` ($N = 3$ universal preservation, $N = 5$ mixed preservation, and $N = 7$ non-existence
  of CPPs) are proved analytically.
- **Statement notes**: Four minor typographical coefficient and boundary-index discrepancies in
  displayed expressions of Sections III-C and IV (Eqs. (32), (33), (36), and the $n_0 = 2$ case of
  Example 5) are documented with genuine-QPP counterexamples and repaired in full; see `## Formalization Notes`.

## Module Overview

| Module | Mathematical Scope |
|:--- |:--- |
| `PaperLib/InformationTheory/Cazac/Basic.lean` | Periodic cross-correlation `ZMod.periodicCrossCorr` and autocorrelation `ZMod.periodicAutoCorr`, `ZMod.IsConstantAmplitude`, `ZMod.IsZeroAutoCorr`, `ZMod.IsCazac`, discrete Wiener–Khinchin identity, Benedetto's spectral self-duality, classical CAZAC symmetries, and length-$4$ witnesses. |
| `PaperLib/InformationTheory/Cazac/ZadoffChu.lean` | Half-turn and full-turn twiddle characters `ZMod.twiddleHalf` and `ZMod.twiddle`, Zadoff–Chu sequences `ZMod.zadoffChu`, central reflection symmetries, Chu–Popović CAZAC theorem, Generalized Chirp-Like sequences `ZMod.gclSeq`, and Popović's 1992 GCL CAZAC theorem. |
| `Papers/arxiv_2306_15945/QuadraticPermPoly.lean` | Inverse permutation polynomial existence `Polynomial.exists_isPermutation_inverse`, LPPs/QPPs/CPPs over `ZMod N`, Takeshita–Trifina prime-power QPP characterization (`\label{eq:qppc1}`–`\label{eq:qppc3}`), odd-prime QPP and $N = 7$ CPP non-existence, Takeshita's irreducibility criterion, and Trifina's non-existence characterization. |
| `Papers/arxiv_2306_15945/AppendixLemmas.lean` | Cubic PACF difference coefficients `ZMod.qppPacfG3`, `ZMod.qppPacfG2`, `ZMod.qppPacfG1`, critical shift `ZMod.qppShiftTc`, Appendix A Lemmas 1–3, and Appendix B Lemma 4. |
| `Papers/arxiv_2306_15945/InterleavedCazac.lean` | Section III-A LPP interleaving, Theorem 1 (QPP-interleaved Zadoff–Chu CAZAC theorem), Theorem 2 (inverse-QPP/LPP spectral proof), Corollary 1, Example 1 ($N = 32$ CPP witnesses), and `Table I` regime theorems ($N = 3, 5$). |
| `Papers/arxiv_2306_15945/UniquenessModulation.lean` | Section III-B Example 2 ($N = 8$ square coincidence), `\label{eq:eqcond}` (`ZMod.IsBasicManipulatedZC`), Example 3 ($N = 8$ second-difference uniqueness proof), `ZMod.PrimePowerQPPUniquenessConjecture`, $N = 9$ collapse, and Section III-C GCL modulation `ZMod.qppModulationSeq`, repaired `\label{eq:wmod}` and `\label{eq:wperiodt}`, and Example 4 minimal periods. |
| `Papers/arxiv_2306_15945/OrthogonalSets.lean` | Section IV repaired cross-correlation factorization `\label{eq:pccf}`, zero-lag orthogonality equivalence, Example 5 ($N = 2^{n_0}$ orthogonal pairs for $n_0 \ge 3$ and $n_0 = 2$ counterexample), and Example 6 ($N = 32$ four-QPP orthonormal set and explicit $16$-periodic modulation vectors `\label{eq:w0}`–`\label{eq:w3}`). |
| `Papers/arxiv_2306_15945/` | Top-level re-export module for `arxiv-2306.15945`. |

## Source-to-Lean Correspondence

| Compiled Source Item | Lean Declaration(s) |
|:--- |:--- |
| Sec. II, Eq. (1) & CAZAC definition | `ZMod.periodicCrossCorr`, `ZMod.periodicAutoCorr`, `ZMod.IsConstantAmplitude`, `ZMod.IsZeroAutoCorr`, `ZMod.IsCazac` |
| Sec. II, Basic operations (i)–(v) | `ZMod.IsCazac.const_mul`, `ZMod.IsCazac.comp_add_right`, `ZMod.IsCazac.comp_intCast_mul`, `ZMod.IsCazac.stdAddChar_neg_mul`, `ZMod.IsCazac.star` |
| Sec. II, Eq. (2) & $q$-modulation | `ZMod.zadoffChu`, `ZMod.zadoffChu_intCast`, `ZMod.zadoffChu_eq_twiddle_mul`, `ZMod.isCazac_zadoffChu` |
| Sec. II, Eqs. (3)–(4) & polynomial inverses | `ZMod.interleavedZadoffChu`, `Polynomial.IsInversePermPoly`, `Polynomial.exists_isPermutation_inverse`, `ZMod.IsLinearPermPoly`, `ZMod.IsQuadraticPermPoly`, `ZMod.IsCubicPermPoly`, `ZMod.isPermutation_lppPoly_intCast_iff` |
| Sec. II, Eqs. (5)–(7) (`\label{eq:qppc1}`–`\label{eq:qppc3}`) & odd-prime infeasibility | `ZMod.IsQPPCoeffMod`, `ZMod.isPermutation_qppPoly_intCast_iff`, `ZMod.isQuadraticPermPoly_qppPoly_intCast_iff`, `ZMod.not_exists_isQuadraticPermPoly_of_odd_prime` |
| Sec. II, Irreducible QPPs (Takeshita & Trifina criteria) | `ZMod.IsIrreducibleQPP`, `ZMod.isIrreducibleQPP_qppPoly_iff`, `ZMod.not_exists_isIrreducibleQPP_iff` |
| Sec. III-A, LPP interleaving & **Theorem 1** (`\label{eq:zcp}`–`\label{eq:cond2a}`) | `ZMod.IsCazac.comp_lppPoly`, `ZMod.isCazac_zadoffChu_comp_of_isLinearPermPoly`, `ZMod.zadoffChu_qppPoly_eq_twiddleHalf_mul`, `ZMod.periodicAutoCorr_zadoffChu_comp_qppPoly_zero`, `ZMod.isCazac_zadoffChu_comp_qppPoly`, `ZMod.isCazac_zadoffChu_comp_of_isQuadraticPermPoly`, `ZMod.isCazac_zadoffChu_comp_of_natDegree_le_two` |
| Sec. III-A, **Theorem 2** & **Corollary 1** | `ZMod.isCazac_iff_isConstantAmplitude_and_norm_dft`, `ZMod.isCazac_zadoffChu_comp_of_inv_qpp_or_lpp`, `ZMod.isCazac_zadoffChu_comp_inv_of_isQuadraticPermPoly`, `ZMod.isCazac_zadoffChu_comp_toEquiv_symm_of_isQuadraticPermPoly` |
| Sec. III-A, **Example 1** ($N = 32$) & `Table I` regimes ($N = 3, 5, 7$) | `ZMod.cppExample1A`, `ZMod.isCazac_zadoffChu_comp_cppExample1A`, `ZMod.cppExample1B`, `ZMod.not_exists_qpp_or_lpp_inverse_cppExample1B`, `ZMod.isCazac_zadoffChu_comp_cppExample1B`, `ZMod.exists_isCubicPermPoly_cazac_not_exists_qpp_or_lpp_inv`, `ZMod.forall_isCubicPermPoly_three_isCazac`, `ZMod.exists_good_and_bad_isCubicPermPoly_five`, `ZMod.not_exists_isCubicPermPoly_seven` |
| Sec. III-B, **Example 2**, central symmetry, Eq. (29), **Example 3**, conjecture & $N = 9$ collapse | `ZMod.interleavedZadoffChu_eight_example2_eq`, `ZMod.zadoffChu_neg_of_even`, `ZMod.zadoffChu_neg_one_sub_of_odd`, `ZMod.IsBasicManipulatedZC`, `ZMod.card_qpp_pairs_eight`, `ZMod.not_isBasicManipulatedZC_eight_of_mem`, `ZMod.PrimePowerQPPUniquenessConjecture`, `ZMod.isBasicManipulatedZC_nine_of_isQuadraticPermPoly` |
| Sec. III-C, Eqs. (30)–(33) (`\label{eq:gcl}`–`\label{eq:wperiodt}`), Popović GCL theorem & **Example 4** | `ZMod.qppModulationSeq`, `ZMod.gclSeq_qppModulationSeq`, `ZMod.qppModulationSeq_qppPoly_zero_intCast`, `ZMod.qppModulationSeq_qppPoly_zero_add_intCast`, `ZMod.isCazac_gclSeq_zadoffChu`, `ZMod.qppModulationSeq_two_pow_periodic`, `ZMod.not_qppModulationSeq_thirtyTwo_periodic_of_lt`, `ZMod.not_exists_mul_sq_eq_thirtyTwo_of_period_eight_or_sixteen` |
| Sec. IV, Eqs. (34)–(36), **Example 5** & **Example 6** (`\label{eq:w0}`–`\label{eq:w3}`) | `ZMod.periodicCrossCorr_interleavedZadoffChu_intCast`, `ZMod.periodicCrossCorr_interleavedZadoffChu_zero`, `ZMod.qppModulationSeq_example5_mul_star`, `ZMod.periodicCrossCorr_example5_zero`, `ZMod.periodicCrossCorr_example6`, `ZMod.qppModulationSeq_example6_zero`–`ZMod.qppModulationSeq_example6_three` |
| Appendix A, **Lemmas 1–3** & Appendix B, **Lemma 4** | `ZMod.gcd_alpha_mul_add_eq_two`, `ZMod.gcd_alpha_mul_add_eq_one`, `ZMod.qppPacf_div_gcd_lemma_two`, `ZMod.qppPacf_ite_div_gcd_lemma_three`, `ZMod.qppShiftTc_spec`, `ZMod.not_dvd_add_two_mul_of_isPermutation_qppPoly` |
