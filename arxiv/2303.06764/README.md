# Combinatorial Proofs of Merca's Identities Involving the Sum of Different Parts Congruent to $r$ Modulo $m$ in All Partitions of $n$

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Cristina Ballantine, *"Combinatorial proofs of Merca's identities involving the sum of different parts congruent to $r$ modulo $m$ in all partitions of $n$"* (`arXiv:2303.06764v2`, `arXiv:2303.06764v2`).

## Formalization Notes

Source preprint: Cristina Ballantine, *"Combinatorial proofs of Merca's identities involving the sum of different parts congruent to $r$ modulo $m$ in all partitions of $n$"*, `arXiv:2303.06764v2` (`arXiv:2303.06764v2`, 2023-03-12; `main.tex`).

All items below concern minor typographical slips or boundary-case omissions in compiled statements of `main.tex` under the paper's standing assumptions ($0 \le r < m$ for $a_{r,m}(n)$ and $0 < m$ for $s_m(n)$, with $p(x) = 0$ for $x < 0$). Each item is paired with a compiling counterexample to the literal printed formula on `Nat.Partition` and a proof of the amended identity.

### 1. Theorem 2.5 (, Merca Corollary 4.7(i), `main.tex` line 144): Unbound Shift $-r$

- **Compiled statement**: For nonnegative integers $m, n$,
  $$s_m(n) + 2 \sum_{j=1}^{\infty} (-1)^j s_m(n - 2j^2) = \sum_{j=0}^{\infty} j\, q_{\mathrm{odd}}(n - mj - r).$$
- **Note**: The variable $r$ is not introduced in Theorem 2.5 and appears on the right-hand side as a typographical carryover from Theorem 2.4. Even if $r$ is quantified under $0 \le r < m$, at $m = 2, r = 1, n = 2$ the left-hand side equals $s_2(2) = 1$ (from $(1, 1) \vdash 2$) while the right-hand side equals $0 \cdot q_{\mathrm{odd}}(1) + \sum_{j \ge 1} j \cdot 0 = 0$.
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_4_7_spurious_r` and proved with argument $n - mj$ in `Papers.arxiv_2303_06764.merc_cor_4_7` (`Papers/arxiv_2303_06764/MercaThetaCorollaries.lean`).

### 2. Theorem 2.6 (, `\eqref{C4.9}`, Merca Corollary 4.9, `main.tex` line 149): Lower Limit $j = 0$ vs. $j = 1$

- **Compiled statement**: For $0 \le r < m$,
  $$\sum_{j=1}^{\infty} (-1)^{j(j+1)/2} a_{m,r}\!\left(n - \frac{j(j+1)}{2}\right) = \sum_{j=0}^{\infty} (mj + r)\, q\!\left(\frac{n - mj - r}{2}\right).$$
- **Note**: In the proof (`main.tex`, line 150), the triangular-number series $\sum_{j=0}^{\infty} (-1)^{j(j+1)/2} q^{j(j+1)/2} = \sum_{n=0}^{\infty} \mathrm{ped}_{e,o}(n) q^n$ has constant term $\mathrm{ped}_{e,o}(0) = 1$ at $j = 0$ (noting also that line 150 writes the dummy index of the left-hand sum as $n = -\infty \dots \infty$ with summand in $j$; the standard unilateral Gauss/Andrews series is indexed over $j \ge 0$). Starting `\eqref{C4.9}` at $j = 1$ omits the $j = 0$ summand $a_{r,m}(n)$. At $m = 2, r = 1, n = 1$, starting at $j = 1$ gives $0$ on the left whereas the right-hand side equals $1 \cdot q(0) = 1$.
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_4_9_lower_limit` and proved with lower summation limit $j = 0$ in `Papers.arxiv_2303_06764.merc_cor_4_9` (`Papers/arxiv_2303_06764/MercaThetaCorollaries.lean`).

### 3. Theorem 2.7 (, `\eqref{C4.10}`, Merca Corollary 4.10, `main.tex` line 169): Lower Limit $j = 0$ vs. $j = 1$

- **Compiled statement**: For nonnegative integers $m, n$,
  $$\sum_{j=1}^{\infty} (-1)^{j(j+1)/2} s_m\!\left(n - \frac{j(j+1)}{2}\right) = \sum_{j=0}^{\infty} j\, q\!\left(\frac{n - mj}{2}\right).$$
- **Note**: As in Theorem 2.6, starting the left-hand sum at $j = 1$ omits the $j = 0$ term $s_m(n)$. At $m = 1, n = 3$, starting at $j = 1$ yields $-s_1(2) - s_1(0) = -3$, whereas the right-hand side equals $1 \cdot q(1) + 3 \cdot q(0) = 4$. Moreover, in the remark immediately following the proof (`main.tex`, line 173), the author notes that for $n = 10$ and $m = 3$ the left-hand side of `\eqref{C4.10}` equals $2$: indeed $s_3(10) - s_3(9) - s_3(7) + s_3(4) = 28 - 20 - 7 + 1 = 2 = 2\,q(2)$, whereas starting at $j = 1$ gives $-26 \neq 2$, confirming that $j = 0$ was intended.
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_4_10_lower_limit` (with the $(n = 10, m = 3)$ evaluation formalized in `Papers.arxiv_2303_06764.merc_cor_4_10_example_10_3`) and proved with lower summation limit $j = 0$ in `Papers.arxiv_2303_06764.merc_cor_4_10` (`Papers/arxiv_2303_06764/MercaThetaCorollaries.lean`).

### 4. Theorem 2.10(i) (, Merca Corollary 6.2, `main.tex` line 206): Lower Limit $j = 1$ vs. $j = 0$

- **Compiled statement**: For $0 \le r < m$,
  $$\sum_{j=0}^{\infty} (-1)^{j+1} a_{m,r}\!\left(n - \frac{3j(j+1)}{2}\right) = \sum_{j=0}^{\infty} (mj + r)\, G(n - mj - r).$$
- **Note**: The proof (`main.tex`, line 210) combines Theorem 1.3(i) with the Hopkins–Sellers identity $G(n) = \sum_{j \ge 1} (-1)^{j+1} p(n - 3j(j+1)/2)$, which starts at $j = 1$ (Just as Theorem 2.10(ii) on line 207 prints $\sum_{j=1}^{\infty}$). Printing $j = 0$ in part (i) introduces the extra $j = 0$ term $-a_{r,m}(n)$. At $m = 2, r = 1, n = 1$, starting at $j = 0$ gives $-a_{1,2}(1) = -1$, whereas the right-hand side equals $1 \cdot G(0) = 0$ (as the empty partition of $0$ has Dyson rank $0 > -2$).
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_6_2_i_lower_limit` (with explicit witness values in `erratum_cor_6_2_i_witness`) and proved with lower summation limit $j = 1$ in `Papers.arxiv_2303_06764.merc_cor_6_2_i` (`Papers/arxiv_2303_06764/RankAndGardenOfEden.lean`).

### 5. Theorem 2.11(ii) (, Merca Corollary 7.2(ii), `main.tex` lines 218–221): $k = 1$ Crank-Symmetry Boundary

- **Compiled statement**: For $0 \le r < m$,
  $$\sum_{j=1}^{\infty} (-1)^{j+1} a_{m,r}\!\left(n - \frac{j(j+1)}{2}\right) = \sum_{j=0}^{\infty} (mj + r)\, D(n - mj - r),$$
  where $D(k) = \lvert\{\lambda \vdash k \mid cr(\lambda) > 0\}\rvert$.
- **Note**: The proof (`main.tex`, line 221) deduces part (ii) from $a_{r,m}(n) - \sum_{j=0}^{\infty} (-1)^j a_{r,m}(n - j(j+1)/2)$ by citing Berkovich–Garvan symmetry between $D(k)$ and the negative-crank count $\lvert\{\lambda \vdash k \mid cr(\lambda) < 0\}\rvert = p(k) - C(k)$. By Andrews–Garvan and Berkovich–Garvan (`posCrankCount_eq_negCrankCount_of_ne_one`), crank sign symmetry holds for all $k \neq 1$, whereas at $k = 1$ the unique partition $(1) \vdash 1$ has $m_{(1)}(1) = 1$, $w((1)) = 0$, and $cr((1)) = -1$, so $D(1) = 0$ while $p(1) - C(1) = 1$ (`posCrankCount_one`, `negCrankCount_one`). Whenever $1 \le n$ and $n - 1 \equiv r \pmod{m}$, the summand $k = n - mj - r = 1$ contributes $(n - 1)(p(1) - C(1)) = n - 1$ to the left-hand side but $(n - 1) D(1) = 0$ to the right-hand side. At $m = 2, r = 1, n = 2$, the left-hand side equals $a_{1,2}(1) = 1$ while the right-hand side equals $1 \cdot D(1) = 0$.
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_7_2_ii` and proved in full generality via negative-crank counts in `merc_cor_7_2_ii_negCrank`, in terms of $D(n - mj - r)$ with the explicit $(n - 1)$ boundary term when $1 \le n \wedge n - 1 \equiv r \pmod{m}$ in `merc_cor_7_2_ii`, and without correction whenever $n = 0$ or $n - 1 \not\equiv r \pmod{m}$ in `merc_cor_7_2_ii_of_not_modEq` (`Papers/arxiv_2303_06764/CrankTriangularIdentities.lean`).

### 6. Theorem 2.12(ii) (, Merca Corollary 7.3(ii), `main.tex` lines 229–232): $k = 1$ Crank-Symmetry Boundary

- **Compiled statement**: For nonnegative integers $m, n$,
  $$\sum_{j=1}^{\infty} (-1)^{j+1} s_m\!\left(n - \frac{j(j+1)}{2}\right) = \sum_{j=0}^{\infty} j\, D(n - mj).$$
- **Note**: For the same reason as in Theorem 2.11(ii), $p(1) - C(1) = 1 \neq 0 = D(1)$. Whenever $1 \le n$ and $m \mid (n - 1)$, the index $j = (n - 1)/m$ has $n - mj = 1$ and contributes $(n - 1)/m$ to the left-hand side but $0$ to $\sum_{j=0}^{\infty} j\, D(n - mj)$. At $m = 2, n = 3$, the left-hand side equals $s_2(2) - s_2(0) = 1$ while the right-hand side equals $0 \cdot D(3) + 1 \cdot D(1) = 0$.
- **Counterexample and formalization**: Disproved in `Papers.arxiv_2303_06764.erratum_cor_7_3_ii` and proved in full generality via negative-crank counts in `merc_cor_7_3_ii_negCrank`, in terms of $D(n - mj)$ with the explicit $(n - 1)/m$ boundary term when $1 \le n \wedge m \mid (n - 1)$ in `merc_cor_7_3_ii`, and without correction whenever $n = 0$ or $m \nmid (n - 1)$ in `merc_cor_7_3_ii_of_not_dvd` (`Papers/arxiv_2303_06764/CrankTriangularIdentities.lean`).

## Source & Attribution

- **Title**: *Combinatorial proofs of theorems of Merca on the sum of different parts congruent to $r$ modulo $m$ in all partitions of $n$* (compiled `main.tex` title: *Combinatorial proofs of Merca's identities involving the sum of different parts congruent to $r$ modulo $m$ in all partitions of $n$*)
- **Author(s)**: Cristina Ballantine
- **Copyright**: Copyright © 2023 Cristina Ballantine (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06764 (`arXiv:2303.06764v2`, `arXiv:2303.06764v2`, 2023-03-12); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, combinatorial bijection, sign-reversing involution, generating-series identity, and numbered theorem/corollary in `main.tex` is formalized in `namespace Papers.arxiv_2303_06764` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero unproved conjecture hypotheses.

- **Canonical carriers**: All partition statistics, bijections, and recurrences are stated directly on `Nat.Partition n` (`Mathlib.Combinatorics.Enumerative.Partition.Basic`), `Nat.Partition.overpartitions n`, `Nat.Partition.evenDistinctParts n`, and generating series in `R⟦X⟧` / `(LaurentPolynomial ℚ)⟦X⟧` from `Mathlib`, `TauCeti`, and `PaperLib` (`Nat.Partition.largestPart`, `Nat.Partition.conjugate`, `Nat.Partition.mex`, `PowerSeries.ramanujanPhi`, `PowerSeries.signedTriangularSeries`, `PowerSeries.pentagonalSeries`, `QAnalogue.qPochhammer`, `QAnalogue.qBinom`, and `Int.extendZero`).
- **Standing conventions**: Following Section 1 (`main.tex`, line 66), arithmetic sequences $f : \mathbb{N} \to \mathbb{Z}$ evaluated at shifted integer arguments $n - d(j)$ are extended by $0$ on negative arguments via `Int.extendZero`. For the frequent-part statistic $s_m(n)$ (the sum of distinct parts occurring with multiplicity at least $m$ in partitions of $n$), the step $m$ satisfies $0 < m$ so that parts have positive multiplicity and sums $\sum_{j=0}^\infty j f(n - mj)$ have finite support (`merc_cor_6_2_ii` preserves the $r < m$ binder of Theorem 2.10, while `merc_cor_6_2_ii_of_pos` drops the unused $r$ binder under $0 < m$). Six minor summation-limit, index-shift, and $k = 1$ crank-symmetry boundary discrepancies in the compiled preprint are documented with counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_06764/` | Top-level umbrella exporting the full formalization (`Papers.arxiv_2303_06764`). |
| `Papers/arxiv_2303_06764/Defs.lean` | Core statistics $a_{r,m}(n)$, $s_m(n)$, $p_e(n)$, $p_o(n)$, $p_{e,o}(n)$, $\overline{p}_e(n)$, $\overline{p}_o(n)$, $\overline{p}_{e,o}(n)$, $q(n)$, $q_{\mathrm{odd}}(n)$, $q_{\mathrm{even}}(n)$, Dyson rank $r(\lambda)$, $N(n)$, $R(n)$, Garden of Eden predicate and $G(n)$, Andrews–Garvan crank $cr(\lambda)$, $C(n)$, $D(n)$, single-overlined bijection $\mathcal{A}_{r,j,m}(n) \simeq \mathcal{P}(n - mj - r)$, Merca's Theorem 1.3, and linear transfer lemmas. |
| `Papers/arxiv_2303_06764/QSeriesIdentities.lean` | Ballantine's involution $\psi$ on $\mathcal{PQ}(n)$, part-halving bijection $q_{\mathrm{even}}(n) = q(n/2)$, Andrews' overpartition identity, odd/even part-splitting bijection and Gupta's identity $p_e(n, 2) - p_o(n, 2) = q_{\mathrm{odd}}(n)$, Andrews' $\mathrm{ped}_{e,o}(n)$ signed-triangular identity, and Ballantine–Welch Proposition 4. |
| `Papers/arxiv_2303_06764/MercaThetaCorollaries.lean` | Merca's Corollaries 4.2, 4.4(i), 4.6, 4.7(i), 4.9, and 4.10, Ballantine's $(n = 10, m = 3)$ evaluation remark (`merc_cor_4_10_example_10_3`), and formalization notes counterexamples. |
| `Papers/arxiv_2303_06764/RankAndGardenOfEden.lean` | Unified Bressoud–Zeilberger ($\delta = 0$) and Hopkins–Sellers ($\delta = 1$) rank-tail involution `bzHsInv`, pentagonal/triangular recurrences for $R(n)$, $N(n)$, and $G(n)$, Merca's Corollaries 5.2, 5.3, and 6.2 & 6.3, and the Corollary 6.2(i) lower-limit counterexample. |
| `Papers/arxiv_2303_06764/QBinomialSeries.lean` | Cauchy's $q$-binomial theorem $\sum_{m \ge 0} \left[\begin{smallmatrix} k + m \\ m \end{smallmatrix}\right]_X z^m = \prod_{j=0}^k (1 - z X^j)^{-1}$ in `(LaurentPolynomial ℚ)⟦X⟧`. |
| `Papers/arxiv_2303_06764/CrankGeneratingSeries.lean` | Bivariate Andrews–Garvan crank generating series `(1 - X) / ((zX; X)_∞ (z⁻¹X; X)_∞)` and crank sign symmetry $D(n) = \lvert\{\lambda \vdash n \mid cr(\lambda) < 0\}\rvert$ for $n \neq 1$, together with the $n = 1$ values $D(1) = 0$ and $\lvert\{\lambda \vdash 1 \mid cr(\lambda) < 0\}\rvert = 1$. |
| `Papers/arxiv_2303_06764/CrankPartialFractions.lean` | Finite Andrews–Garvan partial-fraction identity modulo $X^{N+1}$ proved via polynomial interpolation over `ℚ`. |
| `Papers/arxiv_2303_06764/CrankTriangularIdentities.lean` | Nonnegative Laurent projection of the crank series, $C(n) = \sum_{j \ge 0} (-1)^j p(n - j(j+1)/2)$, Ballantine's minimal excludant staircase bijection, the Hopkins–Sellers–Yee / Konan identity $C(n) = \lvert\{\lambda \vdash n \mid \mathrm{mex}(\lambda) \text{ odd}\}\rvert$, and Merca's Corollaries 7.2 and 7.3 with $k = 1$ boundary repairs and counterexamples. |
