# Recurrences for Values of the Hurwitz Type Poly-Bernoulli Numbers and Polynomials

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Mohamed Amine Boutiche, Mohamed Mechacha, and Mourad Rahmani**,
*Recurrences for values of the Hurwitz type poly-Bernoulli numbers and polynomials*,
`arXiv:2310.02762v1` (2023-10-04).

## Formalization Notes

The notes below record statement and table discrepancies encountered while formalizing the compiled
LaTeX source `main.tex` of Mohamed Amine Boutiche, Mohamed Mechacha,
and Mourad Rahmani, *Recurrences for values of the Hurwitz type poly-Bernoulli numbers and
polynomials*, `arXiv:2310.02762v1` (2023-10-04). Each item below is accompanied by a compiling
counterexample on the paper's actual algebraic or analytic carriers satisfying all standing
hypotheses, together with the amended theorem proved in Lean 4.

---

### 1. Lower Summation Index in Theorem 3.2, Equation `(3.3)`

- **Source location**: `arXiv:2310.02762v1`, Section 3, Theorem 3.2, Equation `(3.3)`
  (`\label{F2}`, `main.tex`, lines 339–349).
- **Note**: Equation `(3.3)` writes the exponential generating series of the $m$-Stirling
  numbers of the second kind $\mathcal{R}_n^k(m)$ with lower summation limit $n \ge k$:
  $$e^z \left(e^{-z}\frac{\mathrm{d}}{\mathrm{d}z}\right)^m \left(\frac{1}{k!} e^{(m-1)z}
  (e^z - 1)^k\right) = \sum_{n \ge k} \mathcal{R}_n^k(m)\frac{z^n}{n!}.$$
  In the proof on line 358, the inner exponential series is expanded over all $n \ge 0$
  ($\sum_{n \ge 0} j^n z^n / n! = e^{jz}$), and in the proof of Theorem 3.3 on line 416 the same
  generating series is already written as $\sum_{n \ge 0} \mathcal{R}_n^k(m) z^n / n!$. When
  $m \ge 1$, $\mathcal{R}_n^k(m)$ vanishes only for $k > n + m$ rather than $k > n$ (for example,
  $\mathcal{R}_0^k(m) = \genfrac{\lfloor}{\rfloor}{0pt}{}{m}{k} > 0$ for $1 \le k \le m$), so
  omitting the indices $0 \le n < k$ drops nonzero initial terms whenever $m \ge 1$ and $k \ge 1$.
- **Counterexample in Lean**: `Papers.arxiv_2310_02762.mStirlingSecond_egf_from_k_discrepancy` and
  `Papers.arxiv_2310_02762.mStirlingSecond_egf_from_k_discrepancy_one` (`Papers/arxiv_2310_02762/MStirlingNumbers.lean`).
  At $m = 1$ and $k = 1$, for every $z \in \mathbb{C}$ (in particular at $z = 1$), the
  differential-operator left-hand side equals $e^z$, whereas the series summed over $n \ge 1$
  converges to $e^z - 1 \ne e^z$ (differing by $\mathcal{R}_0^1(1) = 1$).
- **Amended statement in Lean**: `Papers.arxiv_2310_02762.mStirlingSecondSeries_eq` (formal power series over
  any characteristic-zero field) and `Papers.arxiv_2310_02762.hasSum_mStirlingSecond_div_factorial` (entire
  complex `HasSum` summed over $n \ge 0$), together with
  `Papers.arxiv_2310_02762.hasSum_mStirlingSecond_zero_add_div_factorial` confirming the $n \ge k$ lower bound in
  the classical case $m = 0$.

---

### 2. Numerical Entry $(n, k) = (5, 5)$ in Section 3, Table 3

- **Source location**: `arXiv:2310.02762v1`, Section 3, Table 3 ("Some values for the
  $3$-Stirling numbers of the second kind", `main.tex`, line 618).
- **Note**: For $m = 3$, row $n = 5$, column $k = 5$, Table 3 prints `1550`. By Definition
  3.1 and the triangular recurrence of Theorem 3.6 using row $n = 4$ of Table 3
  ($\mathcal{R}_4^4(3) = 565$ and $\mathcal{R}_4^5(3) = 187$), one has
  $$\mathcal{R}_5^5(3) = \mathcal{R}_4^4(3) + 5\,\mathcal{R}_4^5(3) = 565 + 5 \cdot 187 = 1500,$$
  which is also the value used to obtain row $n = 6$, column $k = 5$ in Table 3
  ($\mathcal{R}_6^5(3) = 2881 + 5 \cdot 1500 = 10381$).
- **Counterexample and repaired evaluation in Lean**:
  `Papers.arxiv_2310_02762.mStirlingSecondNat_five_five_three_ne` ($\mathcal{R}_5^5(3) \ne 1550$) and
  `Papers.arxiv_2310_02762.mStirlingSecondNat_tables_sample` ($\mathcal{R}_5^5(3) = 1500$ and
  $\mathcal{R}_6^5(3) = 10381$) in `Papers/arxiv_2310_02762/MStirlingNumbers.lean`.

---

### 3. Parameter Specialization Note Following Equation `(3.7)`

- **Source location**: `arXiv:2310.02762v1`, Section 3, sentence following Equation `(3.7)`
  (`\label{xstirling}`, `main.tex`, line 646).
- **Note**: After defining the weighted $m$-Stirling numbers of the second kind
  $\mathcal{R}_n^k(x; m) = \frac{1}{k!}\sum_{j=0}^{k} (-1)^{k-j}\binom{k}{j}(j + x)^n (j)_m$, line
  646 writes: *"Setting $x = 0$ in (3.7) yields formula (1.2)"* (Carlitz's weighted Stirling
  numbers $\mathcal{S}_n^k(x)$). Setting $x = 0$ leaves the rising factorial $(j)_m$ intact and
  yields Equation `(3.2)` ($\mathcal{R}_n^k(0; m) = \mathcal{R}_n^k(m)$), whereas setting $m = 0$
  (so $(j)_0 = 1$) yields Equation `(1.2)` ($\mathcal{R}_n^k(x; 0) = \mathcal{S}_n^k(x)$).
- **Counterexample in Lean**: `Papers.arxiv_2310_02762.weightedMStirlingSecond_zero_var_ne_weightedStirlingSecond`
  (`Papers/arxiv_2310_02762/MStirlingNumbers.lean`), showing at $(n, k, x, m) = (0, 1, 0, 2)$ over
  $\mathbb{Q}$ that $\mathcal{R}_0^1(0; 2) = 2 \ne 0 = \mathcal{S}_0^1(0)$.
- **Amended statements in Lean**: `Papers.arxiv_2310_02762.weightedMStirlingSecond_zero_var`
  ($\mathcal{R}_n^k(0; m) = \mathcal{R}_n^k(m)$) and `Papers.arxiv_2310_02762.weightedMStirlingSecond_zero_m`
  ($\mathcal{R}_n^k(x; 0) = \mathcal{S}_n^k(x)$) in
  `Papers/arxiv_2310_02762/MStirlingNumbers.lean`.

---

### 4. Upper Summation Bound in Theorem 4.1

- **Source location**: `arXiv:2310.02762v1`, Section 4, Theorem 4.1 (`\label{ist1}`,
  `main.tex`, lines 719–727).
- **Note**: Theorem 4.1 states
  $$\mathbb{B}_{n,m}^{(-k)}(a) = \frac{a^k}{m!\,(m + a)^k} \sum_{l=0}^{\min(n, k)} (l!)^2\,
  \mathcal{S}_k^l(a)\,\mathcal{R}_{n+1}^{l+1}(m),$$
  carrying over the $m = 0$ upper summation limit $\min(n, k)$ from Cenkci–Young's formula for
  $\mathcal{HB}_n^{(-k)}(a)$. In the proof (lines 731–742), the inner sum ranges over
  $0 \le i \le m$ and contains $S(n + i + 1, l + 1)$, so $\mathcal{R}_{n+1}^{l+1}(m)$ vanishes in
  general only when $l + 1 > n + 1 + m$, i.e., $l > n + m$. When $m \ge 1$ and $n < k$, the terms
  with $n < l \le \min(n + m, k)$ can be nonzero.
- **Counterexample in Lean**: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_min_discrepancy` (over
  $\mathbb{Q}$) and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_min_discrepancy_complex` (over
  $\mathbb{C}$) in `Papers/arxiv_2310_02762/NegativeIndices.lean`. At $(n, m, k, a) = (1, 1, 2, 1)$
  (satisfying the standing condition $j + a \ne 0$ for all $j \in \mathbb{N}$),
  $\mathbb{B}_{1,1}^{(-2)}(1) = 7 / 2$, whereas the sum truncated at $\min(1, 2) = 1$ evaluates to
  $5 / 2 \ne 7 / 2$.
- **Amended statements in Lean**: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_eq_sum` (sharp upper
  bound $\min(n + m, k)$) and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_eq_sum_range` (upper
  bound $k$), together with `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_zero_right_eq_sum`
  confirming the $\min(n, k)$ bound when $m = 0$.

---

### 5. Linear Coefficient Sign and Initial-Condition Subscripts in Theorem 5.2

- **Source location**: `arXiv:2310.02762v1`, Section 5, Theorem 5.2, Equation `(5.2)` and initial-sequence display (`main.tex`, lines
  837–891).
- **Discrepancies**:
  1. **Sign of $x$ in Equation `(5.2)` (lines 840–846)**: Equation `(5.2)` writes
     $$\mathbb{B}_{n+1,m}^{(k)}(x; a) = \frac{(m + 1)(m + a)^k}{(m + a + 1)^k}
     \mathbb{B}_{n,m+1}^{(k)}(x; a) + (x - m)\,\mathbb{B}_{n,m}^{(k)}(x; a).$$
     Because Equation `(5.1)` (`\label{SSD}`, lines 778–781) defines
     $\mathbb{B}_{n,m}^{(k)}(x; a) = \sum_{i=0}^{n} (-1)^{n-i}\binom{n}{i}\mathbb{B}_{i,m}^{(k)}(a)
     x^{n-i}$ with generating function $e^{-xz}\sum_{n \ge 0}\mathbb{B}_{n,m}^{(k)}(a) z^n / n!$,
     its derivative with respect to $x$ satisfies
     $\frac{\mathrm{d}}{\mathrm{d}x}\mathbb{B}_{n,m}^{(k)}(x; a) =
     -n\,\mathbb{B}_{n-1,m}^{(k)}(x; a)$ (`Papers.arxiv_2310_02762.derivative_mHurwitzPolyBernoulliPoly`). In the
     proof of Theorem 5.2, passing from line 871 to line 884 substituted
     $+\,n x\,\mathbb{B}_{n-1,m}^{(k)}(x; a)$ rather than $-\,n x\,\mathbb{B}_{n-1,m}^{(k)}(x; a)$
     for $x\frac{\mathrm{d}}{\mathrm{d}x}\mathbb{B}_{n,m}^{(k)}(x; a)$, flipping the sign of $x$ in
     the final coefficient from $-(x + m)$ to $+(x - m)$.
  2. **Transposed subscripts in the initial condition (line 849)**: Line 849 writes the initial
     sequence for the recurrence in $n$ as $\mathbb{B}_{n,0}^{(k)}(x; a) = 1 / a^k$ rather than
     $\mathbb{B}_{0,m}^{(k)}(x; a) = 1 / a^k$ (compare Theorem 2.3 on line 271 and Corollary 4.2 on
     line 760); at $m = 0$, $\mathbb{B}_{n,0}^{(k)}(x; a) = \mathcal{HB}_n^{(k)}(x; a)$ depends
     nontrivially on $n$ and $x$ for $n \ge 1$.
- **Counterexamples in Lean**:
  - Sign in `(5.2)`: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_recx_sign_discrepancy` (over $\mathbb{Q}$)
    and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_recx_sign_discrepancy_complex` (over $\mathbb{C}$) in
    `Papers/arxiv_2310_02762/MHurwitzPolynomials.lean`. At $(k, n, m, x, a) = (1, 0, 1, 1, 1)$
    (satisfying $j + a \ne 0$ for all $j \in \mathbb{N}$), $\mathbb{B}_{1,1}^{(1)}(1; 1) = -2 / 3$,
    whereas the literal right-hand side of `(5.2)` evaluates to $4 / 3 \ne -2 / 3$.
  - Initial condition on line 849: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_zero_m_init_discrepancy`
    (over $\mathbb{Q}$) and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_zero_m_init_discrepancy_complex`
    (over $\mathbb{C}$) in `Papers/arxiv_2310_02762/MHurwitzPolynomials.lean`. At
    $(k, n, x, a) = (1, 1, 1, 1)$ (satisfying $j + a \ne 0$ for all $j \in \mathbb{N}$),
    $\mathbb{B}_{1,0}^{(1)}(1; 1) = -1 / 2 \ne 1 = 1 / 1^1$.
- **Amended statements in Lean**: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_succ_left` and
  `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliPoly_succ_left` (`Papers/arxiv_2310_02762/MHurwitzPolynomials.lean`):
  $$\mathbb{B}_{n+1,m}^{(k)}(x; a) = \frac{(m + 1)(m + a)^k}{(m + a + 1)^k}
  \mathbb{B}_{n,m+1}^{(k)}(x; a) - (x + m)\,\mathbb{B}_{n,m}^{(k)}(x; a),$$
  together with initial condition $\mathbb{B}_{0,m}^{(k)}(x; a) = 1 / a^k$ in
  `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_zero_index` (`Papers/arxiv_2310_02762/MHurwitzNumbers.lean`)
  and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliPoly_zero_index`
  (`Papers/arxiv_2310_02762/MHurwitzPolynomials.lean`).

---

### 6. Upper Summation Bound in Theorem 5.4

- **Source location**: `arXiv:2310.02762v1`, Section 5, Theorem 5.4 (`\label{Dual}`,
  `main.tex`, lines 933–943).
- **Note**: Substituting Theorem 4.1 on line 956 of the proof, Theorem 5.4 writes the upper
  summation limit as $\min(n, k)$:
  $$\mathbb{B}_{n,m}^{(-k)}(x; a) = \frac{a^k}{m!\,(m + a)^k}\sum_{l=0}^{\min(n, k)} (l!)^2\,
  \mathcal{S}_k^l(a)\left(\mathcal{R}_{n+1}^{l+1}(-x; m) + x\,\mathcal{R}_n^{l+1}(-x; m)\right).$$
  By Lemma 5.3, $\mathcal{R}_{n+1}^{l+1}(-x; m) + x\,\mathcal{R}_n^{l+1}(-x; m) =
  \sum_{i=0}^{n} (-1)^{n-i}\binom{n}{i}\mathcal{R}_{i+1}^{l+1}(m) x^{n-i}$, which vanishes in
  general only when $l > n + m$, so for $m \ge 1$ the sharp upper summation limit is
  $\min(n + m, k)$.
- **Counterexample in Lean**: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_min_discrepancy`
  (over $\mathbb{Q}$) and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_min_discrepancy_complex`
  (over $\mathbb{C}$) in `Papers/arxiv_2310_02762/MHurwitzPolynomials.lean`. At
  $(n, m, k, x, a) = (1, 1, 2, 1, 1)$ (satisfying $j + a \ne 0$ for all $j \in \mathbb{N}$),
  $\mathbb{B}_{1,1}^{(-2)}(1; 1) = 5 / 2$, whereas the sum truncated at $\min(1, 2) = 1$ evaluates
  to $3 / 2 \ne 5 / 2$.
- **Amended statements in Lean**: `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_eq_sum` (sharp
  upper bound $\min(n + m, k)$) and `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_eq_sum_range`
  (upper bound $k$), together with `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_zero_m_eq_sum`
  confirming the $\min(n, k)$ bound when $m = 0$.

## Source & Attribution

- **Title**: *Recurrences for values of the Hurwitz type poly-Bernoulli numbers and polynomials*
- **Authors**: Mohamed Amine Boutiche, Mohamed Mechacha, and Mourad Rahmani (Faculty of Mathematics,
  USTHB, Algiers, Algeria)
- **Copyright**: Copyright © 2023 Mohamed Amine Boutiche, Mohamed Mechacha, and Mourad Rahmani
  (retained under the license below)
- **Source**: https://arxiv.org/abs/2310.02762 (`arXiv:2310.02762v1`, submitted 2023-10-04)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical deed: https://creativecommons.org/licenses/by/4.0/ ; full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind, as set
  forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_02762/` and
  `Papers/arxiv_2310_02762/*.lean`) together with `README.md` are an AI-generated
  formalization adapted from the preprint `arXiv:2310.02762v1`, translating its definitions,
  theorems, and proofs into Lean 4 and documenting statement discrepancies encountered during
  verification. No endorsement by or affiliation with the original authors or licensors is implied.

## Mathematical Scope & Verification Status

All five sections of `arXiv:2310.02762v1` are formalized with `0` `sorry`s in **Lean with standard
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero megatheorem
axioms, and zero unproven conjecture assumptions:

1. **Hurwitz–Lerch zeta and generating bridges (`PaperLib/NumberTheory/LSeries/HurwitzLerchZeta.lean`)**:
   the complex Hurwitz–Lerch zeta function $\Phi(z, s, a)$ away from $a \in \{0, -1, -2, \dots\}$,
   absolute convergence on $\|z\| < 1$ (for all $s \in \mathbb{C}$) and on $\|z\| \le 1$ (for
   $\mathrm{Re}(s) > 1$), specializations to Hurwitz zeta $\zeta(s, a)$, Riemann zeta $\zeta(s)$,
   polylogarithms $\mathrm{Li}_s(z) = z\,\Phi(z, s, 1)$, and Dirichlet eta $\eta(s) = \Phi(-1, s, 1)$,
   formal power series `PowerSeries.hurwitzLerchSeries`, exponential differential operators
   $e^{\pm X}\frac{\mathrm{d}}{\mathrm{d}X}$, and complex analytic Taylor series transfer on the
   disk $\|z\| < \log 2$.
2. **Weighted and $r$-Stirling combinatorics (`PaperLib/Combinatorics/Enumerative/RStirling.lean`,
   `PaperLib/Combinatorics/Enumerative/WeightedStirling.lean`) and Stanley's chromatic reciprocity
   (`PaperLib/Combinatorics/SimpleGraph/ChromaticPolynomial.lean`,
   `PaperLib/Combinatorics/SimpleGraph/StanleyReciprocity.lean`)**:
   Broder's $r$-Stirling numbers of the second kind $\genfrac{\{}{\}}{0pt}{}{n}{k}_r$ and their
   restricted `Finpartition` counting theorem, Carlitz's weighted Stirling polynomials and numbers
   $\mathcal{S}_n^i(x)$ via iterated forward differences, alternating sums, and exponential
   generating functions, Rahmani's signed Stirling-first identity, chromatic polynomials
   $\chi_G(t) \in \mathbb{Z}[t]$, deletion–contraction, and Stanley's compatible-pair reciprocity
   theorem $\overline{P}(G, x) = (-1)^{|V|}\chi_G(-x)$.
3. **Sections 1–5 of `arXiv:2310.02762v1` (`Papers/arxiv_2310_02762/*.lean`)**:
   Hurwitz-type poly-Bernoulli numbers $\mathcal{HB}_n^{(k)}(a)$ and polynomials
   $\mathcal{HB}_n^{(k)}(X; a)$, $m$-Hurwitz-type poly-Bernoulli numbers $\mathbb{B}_{n,m}^{(k)}(a)$
   and polynomials $\mathbb{B}_{n,m}^{(k)}(X; a)$ (both formal power series and complex analytic
   `HasSum` identities on $\|z\| < \log 2$), $m$-Stirling and weighted $m$-Stirling numbers of the
   second kind $\mathcal{R}_n^k(m)$ and $\mathcal{R}_n^k(x; m)$ together with their graph-theoretic
   representation on $O_n \sqcup K_m$, explicit negative-upper-index formulas, three-term
   recurrences, Rahmani's Bernoulli-number algorithm, Kaneko's poly-Bernoulli duality, and
   Cenkci–Young's poly-Bernoulli polynomial identity.

Statement and table discrepancies in `arXiv:2310.02762v1` (such as summation bounds when $m \ge 1$
in Equation `(3.3)` and Theorems 4.1 and 5.4, the sign and initial-value subscript in Theorem 5.2,
entry $(5, 5)$ of Table 3, and the specialization note after Equation `(3.7)`) are documented with
compiling counterexamples and amended statements in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section (`arXiv:2310.02762v1`) | Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella re-export | `Papers/arxiv_2310_02762/` | Re-exports all four paper modules below |
| Section 1 (Introduction) & Section 2 ($m$-Hurwitz type poly-Bernoulli numbers) + Eq. `(5.1)` carrier | `Papers/arxiv_2310_02762/MHurwitzNumbers.lean` | `Papers.arxiv_2310_02762.hurwitzPolyBernoulli`, `Papers.arxiv_2310_02762.hasSum_hurwitzPolyBernoulli_div_factorial`, `Papers.arxiv_2310_02762.hasSum_hurwitzPolyBernoulli_one_div_factorial`, `Papers.arxiv_2310_02762.hurwitzPolyBernoulliPoly`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_eq_sum_signedStirlingFirst`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliSeries_eq`, `Papers.arxiv_2310_02762.hasSum_mHurwitzPolyBernoulli_div_factorial`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_succ_left`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_one_succ_one`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliPoly`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval` |
| Section 3 (The $m$-Stirling numbers of the second kind) | `Papers/arxiv_2310_02762/MStirlingNumbers.lean` | `Papers.arxiv_2310_02762.mStirlingSecond`, `Papers.arxiv_2310_02762.mStirlingSecond_eq_sum_ascPochhammer`, `Papers.arxiv_2310_02762.mStirlingSecondSeries_eq`, `Papers.arxiv_2310_02762.hasSum_mStirlingSecond_div_factorial`, `Papers.arxiv_2310_02762.mStirlingSecond_eq_sum_weightedStirlingSecond`, `Papers.arxiv_2310_02762.mStirlingSecond_eq_sum_signedStirlingFirst_mul_stirlingSecond`, `Papers.arxiv_2310_02762.mStirlingSecond_succ_left`, `Papers.arxiv_2310_02762.weightedMStirlingSecond`, `Papers.arxiv_2310_02762.weightedMStirlingSecond_succ_left`, `Papers.arxiv_2310_02762.mStirlingSecond_eq_sum_stanleyCompatCount` |
| Section 4 ($m$-Hurwitz type poly-Bernoulli numbers with negative upper indices) | `Papers/arxiv_2310_02762/NegativeIndices.lean` | `Papers.arxiv_2310_02762.hurwitzPolyBernoulli_neg_natCast_eq_sum`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_eq_sum`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_succ_left`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_zero_left`, `Papers.arxiv_2310_02762.hurwitzPolyBernoulli_neg_natCast_one_symm`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulli_neg_natCast_zero_right_one_symm` |
| Section 5 (The $m$-Hurwitz type poly-Bernoulli polynomials) | `Papers/arxiv_2310_02762/MHurwitzPolynomials.lean` | `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEvalSeries_eq`, `Papers.arxiv_2310_02762.hasSum_mHurwitzPolyBernoulliEval_div_factorial`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliPoly_eq_sum_weightedStirlingSecond`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_eq_sum_weightedStirlingSecond`, `Papers.arxiv_2310_02762.derivative_mHurwitzPolyBernoulliPoly`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_succ_left`, `Papers.arxiv_2310_02762.sum_neg_one_pow_choose_mStirlingSecond_mul_pow`, `Papers.arxiv_2310_02762.sum_neg_one_pow_choose_stirlingSecond_mul_pow`, `Papers.arxiv_2310_02762.mHurwitzPolyBernoulliEval_neg_natCast_eq_sum`, `Papers.arxiv_2310_02762.hurwitzPolyBernoulliEval_neg_natCast_one_eq_sum` |

## Building & Checking

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_02762'
```
