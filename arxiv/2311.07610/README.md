# Fibonacci Sums Modulo 5 (`arXiv:2311.07610v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Fibonacci sums modulo 5** by Kunle Adegoke, Robert Frontczak, and Taras Goy (`arXiv:2311.07610v1`).

## Formalization Notes

This section records statement discrepancies identified while formalizing Kunle Adegoke, Robert Frontczak, and Taras Goy, *Fibonacci sums modulo 5* (`arXiv:2311.07610v1`). Each item references the compiled source location in `arXiv:2311.07610v1`, states the mathematical discrepancy on the paper's intended carriers, links a compiling Lean 4 counterexample satisfying all standing assumptions of the paper, and links the corresponding amended theorem.

---

### 1. Divisibility Restriction $5 \nmid n$ in Section 4, Theorem 17 and Corollary 18

- **Source location**: `arXiv:2311.07610v1`, `main.tex`, Section 4, Theorem 17 (lines 758–781), its proof (lines 782–792), and Corollary 18 (lines 795–824).
- **Note**: Theorem 17 and Corollary 18 state finite alternating trigonometric sums over $k \in \{1, \dots, n\}$ for every positive integer $n$, listing $0$ for the $n \equiv 0 \pmod{5}$ branch on the right-hand side. In the proof (lines 783–790), the identities are derived by specializing Hansen's cosecant-cosine identity (Lemma 11, Eq. (22)) at $x = \pi / 5$ and $x = 3\pi / 5$, which introduces $\sin(n\pi / 5)$ and $\sin(3n\pi / 5)$ in the denominator on the right-hand side and requires $5 \nmid n$. Whenever $1 \le n$ and $5 \mid n$:
  1. At $k = n / 5 \in \{1, \dots, n\}$ (and similarly at $k = 3n / 5$), $\cos(\pi k / n) = \cos(\pi / 5) = \alpha / 2$ (resp. $\beta / 2$), so the summand denominator $4\cos^2(\pi k / n) - 2\cos(\pi k / n) - 1 = (\alpha - 2\cos(\pi k / n))(\beta - 2\cos(\pi k / n))$ vanishes; meanwhile on the right-hand side the divergent factor $\sin(\pi / 5) / \sin(n\pi / 5)$ was replaced by $0$ (the value of its reciprocal $\sin(n\pi / 5) / \sin(\pi / 5)$ from Lemma 3).
  2. Even if the singular $k = n / 5$ and $k = 3n / 5$ terms are omitted (equivalently, evaluated under $a / 0 = 0$), the remaining finite sums at the positive integer $n = 5$ and shift $t = 0$ disagree with the stated right-hand sides: in Theorem 17, the Lucas sum evaluates to $1 / 2$ whereas the stated right-hand side is $1$, and the Fibonacci sum evaluates to $7 / 10$ whereas the stated right-hand side is $3 / 5$; in Corollary 18 at $n = 5$, the first, second, and fourth displays evaluate to $1 / 2 \neq 1$, $7 / 10 \neq 3 / 5$, and $3 / 10 \neq 2 / 5$, respectively (while the third display happens to evaluate to $1 / 2$ under $a / 0 = 0$, matching its right-hand side, even though its $k = n / 5$ and $k = 3n / 5$ terms remain zero-denominator singularities).
- **Lean counterexamples (`Papers/arxiv_2311_07610/Section4HansenSums.lean`)**:
  - `Papers.arxiv_2311_07610.exists_mem_Icc_four_mul_cos_sq_sub_two_mul_cos_sub_one_eq_zero_of_dvd`: proves that for every $n \ge 1$ with $5 \mid n$, there exists $k \in \{1, \dots, n\}$ where $4\cos^2(\pi k / n) - 2\cos(\pi k / n) - 1 = 0$.
  - `Papers.arxiv_2311_07610.not_forall_sum_lucas_div_four_mul_cos_sq_sub` and `Papers.arxiv_2311_07610.not_forall_sum_fib_div_four_mul_cos_sq_sub`: refute the unguarded universal $1 \le n$ statements of Theorem 17 at $n = 5, t = 0$.
  - `Papers.arxiv_2311_07610.not_forall_sum_four_mul_cos_sub_one_div`, `Papers.arxiv_2311_07610.not_forall_sum_one_div_four_mul_cos_sq_sub`, and `Papers.arxiv_2311_07610.not_forall_sum_cos_div_four_mul_cos_sq_sub`: refute the unguarded universal $1 \le n$ statements of the first, second, and fourth displays of Corollary 18 at $n = 5$.
- **Amended statements (`Papers/arxiv_2311_07610/Section4HansenSums.lean`)**:
  - Adding `h5 : ¬ 5 ∣ n` guarantees that all summand denominators are nonzero (`Papers.arxiv_2311_07610.four_mul_cos_sq_sub_two_mul_cos_sub_one_ne_zero`), and all six identities hold unconditionally for every $n \ge 1$ with $5 \nmid n$ and every $t \in \mathbb{Z}$:
    - `Papers.arxiv_2311_07610.sum_lucas_add_cos_div_four_mul_cos_sq_sub` and `Papers.arxiv_2311_07610.sum_fib_add_cos_div_four_mul_cos_sq_sub` (Theorem 17),
    - `Papers.arxiv_2311_07610.sum_four_mul_cos_sub_one_div_four_mul_cos_sq_sub`, `Papers.arxiv_2311_07610.sum_one_div_four_mul_cos_sq_sub`, `Papers.arxiv_2311_07610.sum_cos_half_sq_div_four_mul_cos_sq_sub`, and `Papers.arxiv_2311_07610.sum_cos_div_four_mul_cos_sq_sub` (Corollary 18).

---

### 2. Omitted $9^k$ Factor in Section 5, Theorem 20, Equation (29)

- **Source location**: `arXiv:2311.07610v1`, `main.tex`, Section 5, Theorem 20, Eq. (29) (lines 920–923).
- **Note**: Theorem 20 evaluates Leeming's odd Bernoulli polynomial series (Eq. (25)) at $t = 3\pi / 5$, so that $t^{2k} = (3\pi / 5)^{2k} = 9^k \pi^{2k} / 25^k$. The first four displays of Theorem 20 (lines 909–917, including Eq. (28)) and its immediate $m = 0$ specialization (line 929) include the factor $9^k$, whereas the fifth display (Eq. (29), line 921) prints $\pi^{2k} / 25^k$ without $9^k$:
  $$\sum_{k=0}^\infty (-1)^k \frac{2^{2k+1}}{(2k+1)!} \frac{\pi^{2k}}{25^k} B_{2k+1}\!\left(\frac{5m}{2} + 2\right) = (-1)^m \beta.$$
  Without the factor $9^k$, the left-hand side is identical to Eq. (24) of Theorem 19 (line 856, the $t = \pi / 5$ series) and converges to $(-1)^m \alpha$ rather than $(-1)^m \beta$ for every non-negative integer $m$ (for instance, at $m = 0$ it equals $\alpha = (1 + \sqrt{5}) / 2 \neq (1 - \sqrt{5}) / 2 = \beta$).
- **Lean counterexample (`Papers/arxiv_2311_07610/BernoulliSeries.lean`)**:
  - `Papers.arxiv_2311_07610.not_series2_ber2_without_nine_pow`: proves at $m = 0 \in \mathbb{N}$ that the printed series without $9^k$ does not equal $(-1)^m \beta$.
- **Amended statements (`Papers/arxiv_2311_07610/BernoulliSeries.lean`)**:
  - Restoring $9^k \pi^{2k} / 25^k$ yields the intended identity for all $m \in \mathbb{N}$: `Papers.arxiv_2311_07610.hasSum_bernoulliFun_five_mul_div_two_add_two_three_pi_div_five` and `Papers.arxiv_2311_07610.tsum_bernoulliFun_five_mul_div_two_add_two_three_pi_div_five` (matching the $m = 0$ specialization on line 929, formalized as `Papers.arxiv_2311_07610.hasSum_bernoulliFun_two_three_pi_div_five` and `Papers.arxiv_2311_07610.tsum_bernoulliFun_two_three_pi_div_five`).

---

### 3. Swapped Initial Pairs for $F_n$ and $L_n$ in Section 6

- **Source location**: `arXiv:2311.07610v1`, `main.tex`, Section 6 (*Concluding comments*, lines 938–939).
- **Note**: After defining the generalized Fibonacci (gibonacci) sequence $(G_n)_{n \in \mathbb{Z}}$ by $G_n = G_{n - 1} + G_{n - 2}$ with initial values $G_0 = a$ and $G_1 = b$, the introductory sentence writes:
  > Note that $F_n$ corresponds to the case of $G_n$ when $a = 1$ and $b = 0$, while $L_n$ to the case when $a = 1$ and $b = 2$.

  Since $F_0 = 0, F_1 = 1$ and $L_0 = 2, L_1 = 1$ (Section 1, lines 99–100), the initial pairs are swapped: $(a, b) = (1, 0)$ yields $G_n(1, 0) = F_{n - 1}$ (so $G_0(1, 0) = 1 \neq 0 = F_0$), and $(a, b) = (1, 2)$ yields $G_n(1, 2) = F_{n + 2}$ (so $G_0(1, 2) = 1 \neq 2 = L_0$). All three displayed modulo-5 gibonacci summation identities on lines 940–962 hold as stated for arbitrary $a$ and $b$.
- **Lean counterexamples (`Papers/arxiv_2311_07610/GibonacciModFive.lean`)**:
  - `Papers.arxiv_2311_07610.gibonacci_one_zero` and `Papers.arxiv_2311_07610.gibonacci_one_zero_ne_fib`: prove `gibonacci (1 : ℤ) 0 n = Int.fib (n - 1)` for all $n \in \mathbb{Z}$ and `gibonacci (1 : ℤ) 0 ≠ Int.fib`.
  - `Papers.arxiv_2311_07610.gibonacci_one_two` and `Papers.arxiv_2311_07610.gibonacci_one_two_ne_lucas`: prove `gibonacci (1 : ℤ) 2 n = Int.fib (n + 2)` for all $n \in \mathbb{Z}$ and `gibonacci (1 : ℤ) 2 ≠ Int.lucas`.
- **Amended statements (`Papers/arxiv_2311_07610/LucasGibonacci.lean` and `Papers/arxiv_2311_07610/GibonacciModFive.lean`)**:
  - The Fibonacci and Lucas sequences correspond to $(a, b) = (0, 1)$ and $(a, b) = (2, 1)$ respectively: `Papers.arxiv_2311_07610.gibonacci_zero_one` and `Papers.arxiv_2311_07610.gibonacci_two_one` over $\mathbb{Z}$, and `Papers.arxiv_2311_07610.gibonacci_zero_one_ring` and `Papers.arxiv_2311_07610.gibonacci_two_one_ring` over any ring $R$.

## Source & Attribution

- **Title**: *Fibonacci sums modulo 5*
- **Authors**: Kunle Adegoke, Robert Frontczak, and Taras Goy
- **Copyright**: Copyright © 2023 Kunle Adegoke, Robert Frontczak, and Taras Goy (retained under the Creative Commons Attribution 4.0 International License)
- **Source**: https://arxiv.org/abs/2311.07610 (`arXiv:2311.07610v1`, dated 2023-11-11; MSC 2020 Primary 11B39, Secondary 11B37)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical deed https://creativecommons.org/licenses/by/4.0/ and legal code https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is provided on an "as-is" and "as-available" basis without warranties or representations of any kind, as set forth in Section 5 of the CC BY 4.0 legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: All Lean 4 modules (`Papers/arxiv_2311_07610/` and `Papers/arxiv_2311_07610/*.lean`), together with `README.md`, constitute an AI-generated formalization adapted from `arXiv:2311.07610v1`, translating the paper's mathematical definitions, lemmas, theorems, corollaries, remarks, and proofs into machine-checked Lean 4 code (including formal counterexamples and repaired hypotheses, factors, and initial-pair specializations for three statement discrepancies documented in `## Formalization Notes`). No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Formalization Scope

Every definition, lemma, theorem, corollary, proof-intermediate identity, and mathematical remark in Sections 1–6 of `arXiv:2311.07610v1` is formalized without `sorry` inside `namespace Papers.arxiv_2311_07610` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero `megatheorem` assumptions, and zero unproved external hypotheses:

- **External identities proved from scratch**: All cited trigonometric, polynomial, and generating-series identities — Gradshteyn–Ryzhik `1.331(1)` and `1.331(3)` (Lemma 1, Eqs. (2) and (1)), the algebraic Waring and dual Waring formulas and their odd/even sine and cosine expansions (Lemma 4, Eqs. (10)–(12), and Lemma 5, Eq. (13)), the Chebyshev $T_n$ and $U_n$ binomial expansions from Adegoke–Frontczak–Goy (Eq. (16) and companions), Hansen's finite alternating cosecant-cosine sum `(41.2.16.1)` (Lemma 11, Eq. (22)) via split Chebyshev root factorizations and logarithmic derivatives, and Leeming's odd Bernoulli polynomial sine-quotient series (Eq. (25)) — are proved completely in Lean under standard Lean axioms.
- **Canonical mathematical carriers**: Integer-indexed Fibonacci and Lucas sequences (`Int.fib`, `Nat.lucas`, `Int.lucas : ℤ → ℤ` from `PaperLib.Data.Int.Lucas`, `LinearRecurrence.lucasV`), generalized Fibonacci / Horadam sequences (`LinearRecurrence.horadam` and `Papers.arxiv_2311_07610.gibonacci a b : ℤ → M`), `Real.goldenRatio` ($\alpha = (1 + \sqrt{5}) / 2$) and `Real.goldenConj` ($\beta = (1 - \sqrt{5}) / 2$), Mathlib Chebyshev polynomials (`Polynomial.Chebyshev.T`, `Polynomial.Chebyshev.U`), and Mathlib Bernoulli polynomials (`Polynomial.bernoulli`, `bernoulliFun`).
- **Documented statement discrepancies (`## Formalization Notes`)**: Three statement discrepancies in `arXiv:2311.07610v1` — the $5 \nmid n$ condition needed in Section 4, Theorem 17 and Corollary 18 (where $5 \mid n$ causes summand denominators $4\cos^2(\pi k / n) - 2\cos(\pi k / n) - 1$ and $\sin(n\pi / 5)$ to vanish), the omitted $9^k$ factor in Section 5, Theorem 20, Eq. (29), and the swapped initial pairs $(a, b) = (1, 0)$ and $(1, 2)$ for $F_n$ and $L_n$ in Section 6 (which should be $(0, 1)$ and $(2, 1)$) — are accompanied by compiling counterexamples and amended statements.

## Section-to-Module Mapping

| Paper Section (`arXiv:2311.07610v1`) | Lean Module | Mathematical Contents |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2311_07610/` | Public re-export of all paper modules |
| §1 Preliminaries & §6 Setup | `Papers/arxiv_2311_07610/LucasGibonacci.lean` | `Int.lucas` parity reflection $L_{-n} = (-1)^n L_n$ and $F_{-n} = (-1)^{n-1} F_n$, backward recurrences, real Binet formulas, $2\alpha^r = L_r + F_r\sqrt{5}$ and $2\beta^r = L_r - F_r\sqrt{5}$ (Eq. (5)), and `gibonacci` |
| §2 Lemmas 2–3 & §4 Lemmas 7, 10 | `Papers/arxiv_2311_07610/TrigModFive.lean` | Modulo-5 evaluations of $\cos(n\pi/5)$, $\cos(2n\pi/5)$, $\sin(n\pi/5)/\sin(\pi/5)$, $\sin(3n\pi/5)/\sin(3\pi/5)$, $\sin((2n+1)\pi/5)/\sin(\pi/5)$, $T_n(-\alpha/2)$, and $T_n(-\beta/2)$ |
| §2 Lemma 1 & §3 Lemmas 4–5 | `Papers/arxiv_2311_07610/WaringTrig.lean` | Algebraic Waring and dual Waring identities; multiple-angle cosine and sine expansions (Eqs. (1)–(2), (10)–(13), and odd/even sine companions) |
| §2 Theorems 1, 4 & Corollaries 2, 3, 5, 6 | `Papers/arxiv_2311_07610/Section2Sums.lean` | Modulo-5 Lucas and Fibonacci binomial sums (Theorems 1 and 4, Eqs. (8)–(9), and Corollaries 2, 3, 5, and 6) in `ℤ` and `[Field K] [CharZero K]` forms |
| §3 Theorem 7, Corollary 8 & Remark | `Papers/arxiv_2311_07610/Section3WaringSums.lean` | Modulo-5 Waring Fibonacci and Lucas sums (Theorem 7), golden-ratio/conjugate proof intermediates, $t \in \{0, 1\}$ corollaries (Corollary 8), and dual-Waring derivation of Eqs. (8)–(9) |
| §4 Lemmas 6, 8, 9 | `Papers/arxiv_2311_07610/ChebyshevTrigSums.lean` | Chebyshev $T_n$ and $U_n$ binomial expansions (Eq. (16) and $U$-analogues) and complex/real trigonometric sums (Eqs. (14)–(15), (19)–(20), and Lemma 9, Eq. (21)) |
| §4 Chebyshev Sums (lines 492–748) | `Papers/arxiv_2311_07610/Section4ChebyshevSums.lean` | Parity-split $5^k$ sums (Theorem 9, Eqs. (17)–(18), and Corollary 10), even-subscript $T_n$ sums (Theorem 11 and Corollary 12), $k/(n+k)$ $U_n$ sums (Theorem 13 + Remark + Corollaries 14–15), and unweighted $\binom{n+k}{n-k}$ integer sums (Theorem 16) |
| §4 Hansen Lemma (line 749) | `Papers/arxiv_2311_07610/HansenCosecantSums.lean` | Chebyshev Pell identity, split root factorizations of $U_{n-1}$ and $T_n \mp 1$, polynomial logarithmic derivative, Hansen `(41.2.16.1)` (Lemma 11, Eq. (22)) over `ℂ` and `ℝ`, and non-vanishing domain guards |
| §4 Hansen Sums (lines 756–825) | `Papers/arxiv_2311_07610/Section4HansenSums.lean` | Alternating quadratic-cosine Fibonacci/Lucas sums (Theorem 17 and Corollary 18) for $5 \nmid n$, proof intermediates at $\pi/5$ and $3\pi/5$, and $5 \mid n$ singularity/$n = 5$ counterexamples |
| §5 Bernoulli Polynomial Series | `Papers/arxiv_2311_07610/BernoulliSeries.lean` | Leeming's series (Eq. (25)), modulo-5 odd Bernoulli polynomial `HasSum`/`tsum` identities at $t = \pi/5$ (Theorem 19, Eqs. (23)–(24)) and $t = 3\pi/5$ (Theorem 20, Eqs. (28)–(29)), Raabe's relation, $B_{2k+1}(3/2)$, Eqs. (26)–(27), and Eq. (29) repair + counterexample |
| §6 Concluding Gibonacci Sums | `Papers/arxiv_2311_07610/GibonacciModFive.lean`, `Papers/arxiv_2311_07610/Section6GibonacciSums.lean` | Binomial divisibility, gibonacci finite-sum linearity transfer, swapped-initial-pair evaluations $(1, 0)$ and $(1, 2)$, and the three modulo-5 gibonacci sum families over characteristic-zero fields/modules and additive abelian groups |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2311_07610
```
