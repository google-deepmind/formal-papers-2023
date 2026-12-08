# Shifted Convolution Sums Motivated by String Theory (`arXiv:2307.03144`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Ksenia Fedosova and Kim Klinger-Logan, *"Shifted convolution sums
motivated by string theory"* (`arXiv:2307.03144`, 2023-07-06 arXiv preprint, unversioned source
`Draft3.tex` — `SOURCE_LICENSE.txt` carries no `vN` version suffix; subsequently published in
*Journal of Number Theory*, 2024, DOI `10.1016/j.jnt.2024.01.012`).

## Scope

- Every compiled definition, lemma, corollary, and theorem in `Draft3.tex`
  (Lemma 2.1, Lemma 2.2, Corollary 2.3, Lemma 2.4, Lemma 3.1, Lemma 3.2, Theorem 1.1, Theorem 1.2,
  Eq. (1.1), Conjecture 1.3, and Footnote 3) is formalized under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems and zero `sorry`s.
- Open conjectures stated in the paper — Eq. (1.1) (Chester–Green–Pufu–Wang–Wen) and Conjecture 1.3
  (Fedosova–Klinger-Logan) — are defined as canonical `Prop` statements in
  `PaperLib.NumberTheory.ArithmeticFunction.ShiftedDivisorConjectures`, equipped with
  unconditional absolute summability proofs and exact equivalences with the paper's complex
  divisor-sum formulation (`Papers.arxiv_2307_03144.Conjectures`). Numerical Pari/GP observations
  reported in Footnote 3 are non-theorem remarks outside the formal proof scope; the algebraic
  formal-interchange derivation of Footnote 3 is formalized unconditionally.
- Discrepancies found in `Draft3.tex` (with compiling counterexample witnesses and adjusted formulations)
  are documented in `## Formalization Notes`. Unambiguous notation typos and convergence conventions
  in `Draft3.tex` (such as $\mathrm{Re}(t_2)$ for $\mathrm{Re}(r_2)$ on line 629, using the
  sharp absolute-convergence bound $\mathrm{Re}(r_2) + Q < -1$ with integer $Q \le -2$ in place of
  $\mathrm{Re}(r_2) < -2 - Q$, $\gcd(c' d, d) \mid n$ for $\gcd(c', d) \mid n$ on line 203,
  $\sum_{d \mid Q}$ for $\sum_{d \mid n}$ on line 719, and the index scope of $c$ and
  $\gcd(c', d)^{-Q}$ in lines 188–189 and 642–643) are handled directly in the formal statements.

## Module Map

### Paper-Independent `PaperLib` Foundations

- `PaperLib.NumberTheory.LSeries.ComplexHurwitz`: global complex-shift Hurwitz zeta
  continuation `HurwitzZeta.complexHurwitzZeta` via adaptive binomial-Euler–Maclaurin subtraction,
  holomorphy away from $s = 1$, residue $1$, termwise differentiation, Bernoulli polynomial values
  at non-positive integers, reflection symmetry, and bilateral lattice power and logarithmic series.
- `PaperLib.NumberTheory.LSeries.GcdDirichlet`: finite GCD Euler products
  `LSeries.gcdEulerProduct` and two-variable continuations `LSeries.gcdDirichletSeries`, Möbius
  factorization, von Mangoldt logarithmic GCD Dirichlet series, special values, and partial
  derivatives.
- `PaperLib.NumberTheory.ArithmeticFunction.ShiftedDivisorConjectures`: canonical nonzero
  shifted-convolution pair carrier `ArithmeticFunction.ShiftedConvPair`, explicit weight kernels,
  unconditional divisor power bounds ($\sigma_0(k) \le 256 k^{1/3}$, $\sigma_2(k) \le 256 k^{7/3}$),
  high-order logarithmic Taylor cancellation, unconditional absolute summability, canonical `Prop`
  definitions of the open shifted-convolution conjectures, and reduction to positive shifts $n > 0$.

### Paper Modules (`Papers.arxiv_2307_03144`)

- `Papers/arxiv_2307_03144/`: umbrella exporting all paper modules.
- `Papers/arxiv-2307.03144/Defs.lean`: complex integer divisor sums `intSigma`, parity/divisibility
  indicators `evenDelta`, `evenDeltaCont`, `evenDeltaCosCont`, `dvdDelta`, Diophantine coset
  `diophantineCoset`, choice-free minimal-modulus representatives `minBStar`, `aStar`, shift/scale
  parameters `shiftU`, `scaleV`, and `DiophantinePair`.
- `Papers/arxiv-2307.03144/Preliminaries.lean`: Section 2 — bilateral Hurwitz continuations
  (`bilateralHurwitz`, `bilateralHurwitzCos`, `bilateralHurwitzLog`), Lemma 2.1, Lemma 2.2,
  Corollary 2.3, and Lemma 2.4 (`diophantinePairEquiv`, `diophantineSum_eq`).
- `Papers/arxiv-2307.03144/DivisorUnfolding.lean`: Section 3 shared summation infrastructure —
  divisor unfolding bijection `divisorUnfoldEquiv`, quadruple Fubini summability, residue-class
  regrouping, divisor/non-divisor outer split, and uniform shifted-lattice bounds.
- `Papers/arxiv-2307.03144/Conjectures.lean`: Section 1 — formal analytic-continuation-interchange
  evaluators (`formalPolyEval`, `formalLogEval`), exact weight-kernel decompositions, formal
  linearity derivations for Eq. (1.1), Conjecture 1.3, and Footnote 3, and canonical conjecture
  equivalences.
- `Papers/arxiv-2307.03144/PolynomialConvolution.lean`: Lemma 3.1 and Theorem 1.1 — exact
  three-term evaluation of the polynomial-weighted shifted convolution sum, meromorphic
  continuations, special values, off-divisor inner-sum vanishing, and removable-singularity
  analysis at $P = -1$.
- `Papers/arxiv-2307.03144/LogarithmicConvolution.lean`: Lemma 3.2 and Theorem 1.2 exact identities —
  absolute summability and exact five-term evaluation of the logarithmic shifted convolution sum,
  with the corrected $\partial_{t_1} - \partial_{t_2}$ derivative sign and counterexample witnesses.
- `Papers/arxiv-2307.03144/LogarithmicContinuation.lean`: Theorem 1.2 meromorphic continuations,
  holomorphy in $r_1$ and $Q$, special-value simplifications (Cases 1–3), fourth- and fifth-term
  inner-sum vanishing, and counterexample witnesses for the omitted parity hypotheses.

## Formalization Notes

The notes below record mathematical discrepancies found in the compiled LaTeX source
`Draft3.tex` (`arXiv:2307.03144`, Ksenia Fedosova and Kim
Klinger-Logan, *"Shifted convolution sums motivated by string theory"*). Every entry cites the exact
compiled location, provides a compiling Lean 4 counterexample witness on the paper's actual objects
under all standing hypotheses, and records the sharp amended theorem formalized in
`Papers/arxiv-2307.03144/`.

### 1. Midpoint tie-breaking for $b^*$ and $u_{d - c', d} = -u_{c', d}$ (`Draft3.tex`, Section 1.1 Eq. (1.3) & Section 3.1, lines 131–136 and 605–607)

- **Printed claim**: `b^* := \arg\min_{b \in B} |b|` and `u_{c, d} := b^* \gcd(c, d) / d` are
  treated as single-valued with $u_{d - c', d} = -u_{c', d}$ for all $0 < c' < d$ with
  $\gcd(c', d) \mid n$.
- **Note**: When $d \nmid n$, $2 \mid d$, $c' = d / 2$, and $(d / 2) \mid n$ (for instance
  $(n, c', d) = (1, 1, 2)$), the coset $B = 1 + 2\mathbb{Z}$ has two minimal-modulus elements
  $b^* = \pm 1$, giving $u_{1, 2} \in \{\pm 1 / 2\}$. Because $d - c' = c' = 1$, no single-valued
  choice can satisfy $u_{d - c', d} = -u_{c', d}$ since $1/2 \neq -1/2$.
- **Counterexample witness**: `Papers.arxiv_2307_03144.shiftU_one_one_two` and
  `Papers.arxiv_2307_03144.shiftU_sub_self_one_one_two_ne_neg` (`Defs.lean`).
- **Formalization**: Choosing the canonical representative in $(-L/2, L/2]$ ($L = d / \gcd(c, d)$) gives
  $u_{d - c', d} \in -u_{c', d} + \mathbb{Z}$ universally
  (`Papers.arxiv_2307_03144.shiftU_sub_self_add_int`), with exact negation whenever
  $u_{c', d} \neq 1 / 2$ (`shiftU_sub_self_of_ne_half`). Because the bilateral sums are
  $\mathbb{Z}$-periodic in the shift, congruence modulo $1$ suffices for all pairing arguments in
  Theorems 1.1 and 1.2.

### 2. Sign discrepancy and real-shift requirement in the bilateral logarithmic regularization (`Draft3.tex`, Section 2, Eq. (2.2) & Lemma 2.1 Eq. (2.5), lines 278–280 and 299–301)

- **Printed claims**:
  1. Eq. (2.2) (lines 278–280): For $a \in \mathbb{C}$ with $\mathrm{Re}(a) \in (0, 1)$ and
     $s \in \mathbb{Z}$ sufficiently large,
     $\sum_{m \in \mathbb{Z}} (m + a)^{-s} \log |m + a| = \partial_s \zeta(s, a) + e^{\pi i s}
     \partial_s \zeta(s, 1 - a)$.
  2. Lemma 2.1 Eq. (2.5) (lines 299–301): The meromorphic continuation satisfies the reflection
     identity for all $a \in \mathbb{C} \setminus \mathbb{Z}$ and $s \in \mathbb{Z}$.
- **Note**:
  1. Differentiating $(m + a)^{-s} = e^{-s \mathrm{Log}(m + a)}$ with respect to $s$
     introduces a minus sign, so at real $a \in (0, 1)$ the printed right-hand side is the negative
     of the left-hand side.
  2. Even after restoring the global minus sign, differentiation produces the complex logarithm
     $\mathrm{Log}(m + a) = \log |m + a| + i \arg(m + a)$ rather than the real modulus
     logarithm $\log |m + a|$. For non-real $a$ with $\mathrm{Re}(a) \in (0, 1)$, the imaginary
     argument contributions do not cancel: at $s = 2$ and $a = 1 / 2 + i$, the difference between
     $-(\partial_s \zeta(2, a) + e^{2\pi i}\partial_s \zeta(2, 1 - a))$ and
     $\sum_{m \in \mathbb{Z}} (m + a)^{-2}\log |m + a|$ has strictly positive real part
     $4 \sum_{m = 0}^{\infty} \frac{(m + 1/2)\arg(m + 1/2 + i)}{((m + 1/2)^2 + 1)^2} > 0$.
     Similarly, continuing the $\log |m + u|$ bilateral sum $\mathbb{Z}$-periodically across
     $\mathbb{R} \setminus \mathbb{Z}$ requires real shifts reduced modulo $\mathbb{Z}$ via the
     fractional part $\{u\} = \mathrm{Int.fract}\,u$.
- **Counterexample witnesses** (`Preliminaries.lean`):
  - Sign discrepancy at real $a = 1 / 2, s = 2$:
    `Papers.arxiv_2307_03144.tsum_int_add_half_zpow_neg_two_mul_log_ne_printed_rhs`.
  - Non-real shift failure at $a = 1 / 2 + i, s = 2$ (even with the corrected minus sign):
    `Papers.arxiv_2307_03144.tsum_int_add_zpow_neg_two_mul_log_half_add_I_ne_neg_deriv`.
- **Formalization**: For real shifts $u \in \mathbb{R} \setminus \mathbb{Z}$ and integer $s \ge 2$,
  $\sum_{m \in \mathbb{Z}} (m + u)^{-s} \log |m + u| =
  -(\partial_s \zeta(s, \{u\}) + e^{\pi i s}\partial_s \zeta(s, 1 - \{u\}))$
  (`HurwitzZeta.tsum_int_add_zpow_neg_mul_log_eq_neg_deriv` on $u \in (0, 1)$ and
  `Papers.arxiv_2307_03144.tsum_int_add_zpow_neg_mul_log_eq_bilateralHurwitzLog` on
  $\mathbb{R} \setminus \mathbb{Z}$), with holomorphic continuation `bilateralHurwitzLog` on
  $\mathbb{C} \setminus \{1\}$ satisfying reflection parity for all $s \in \mathbb{Z} \setminus \{1\}$
  (`bilateralHurwitzLog_intCast_neg`).

### 3. Singularities at $s = 1$ ($P = -1$, $Q = -1$) under $e^{\pi i s}$ continuation (`Draft3.tex`, Lemma 2.1 Eqs. (2.4)–(2.5), Theorem 1.1 Footnote 1, & Theorem 1.2, lines 153–162, 190–204, 294–301, 591–616)

- **Printed claims**:
  1. Using $F_a(w) = \zeta(w, a) + e^{\pi i w}\zeta(w, 1 - a)$ (Eq. (2.1)), Lemma 2.1 Eq. (2.4)
     states $F_a(s) = (-1)^s F_{-a}(s)$ for all $s \in \mathbb{Z}$ and $a \in \mathbb{C} \setminus \mathbb{Z}$.
  2. Lemma 2.1 Eq. (2.5) likewise states the logarithmic reflection identity for all $s \in \mathbb{Z}$.
  3. In Theorem 1.1, continuing $2\delta_{2 \mid P}$ via Footnote 1 as $e^{\pi i P} + 1$, the second
     term and the off-divisor inner sum in the third term are asserted to vanish whenever
     $r_2 \in 2\mathbb{Z}$ and $r_2 + P \in \mathbb{N}$ (or $\mathbb{N}_0$ for the inner sum),
     which includes $P = -1$ (e.g. $r_2 = 2, P = -1$).
  4. In the proof of Theorem 1.1 (line 591), the continuation of $2\delta_{2 \mid P}$ is written
     $1 + e^{2\pi i P}$ instead of $1 + e^{\pi i P}$.
- **Note**:
  - Near $w = 1$, $\zeta(w, a)$ and $\zeta(w, 1 - a)$ each have simple-pole residue $1$, while
    $1 + e^{\pi i w} = -\pi i (w - 1) + O((w - 1)^2)$ has a simple zero with nonzero derivative
    $-\pi i$. Thus $\lim_{w \to 1} (F_{-a}(w) + F_a(w)) = -2\pi i \neq 0$, and at $a = 1/2$,
    $\lim_{w \to 1} F_{1/2}(w) = -\pi i \neq 0$.
  - Differentiating the pole yields $\partial_w \zeta(w, a) = -(w - 1)^{-2} + O(1)$, so
    `bilateralHurwitzLog w (1 / 2)` has a **genuine simple pole** at $w = 1$ with nonzero residue:
    $\lim_{w \to 1} (w - 1)\,\mathrm{bilateralHurwitzLog}(w, 1/2) = -\pi i \neq 0$. Thus Lemma 2.1
    Eq. (2.5) fails at $s = 1$ (and correspondingly $Q = -1$ is a genuine pole of `logInnerSum`).
  - Likewise, at $(n, r_2, P) = (1, 2, -1)$, the Footnote 1 continuation `polyTermTwo 1 r₁ 2 w` has
    punctured limit $\pi i / 12 \neq 0$ as $w \to -1$, and at $(n, d, r_2, P) = (1, 2, 2, -1)$,
    `polyInnerSum 1 2 2 w` has punctured limit $-\pi i / 24 \neq 0$.
  - For $1 + e^{2\pi i P}$, at $P = 1$ it evaluates to $2 \neq 0 = 2\delta_{2 \mid 1}$.
- **Counterexample witnesses**:
  - `Papers.arxiv_2307_03144.tendsto_bilateralHurwitz_half_nhdsNE_one`,
    `Papers.arxiv_2307_03144.neg_pi_mul_I_ne_neg_one_zpow_one_mul`,
    `Papers.arxiv_2307_03144.tendsto_bilateralHurwitz_neg_add_nhdsNE_one`,
    `Papers.arxiv_2307_03144.tendsto_sub_one_mul_bilateralHurwitzLog_half_nhdsNE_one`, and
    `Papers.arxiv_2307_03144.neg_pi_mul_I_ne_zero` (`Preliminaries.lean`).
  - `Papers.arxiv_2307_03144.tendsto_polyTermTwo_one_two_neg_one`,
    `Papers.arxiv_2307_03144.pi_mul_I_div_twelve_ne_zero`,
    `Papers.arxiv_2307_03144.tendsto_polyInnerSum_one_two_two_neg_one`,
    `Papers.arxiv_2307_03144.neg_pi_mul_I_div_twentyfour_ne_zero`,
    `Papers.arxiv_2307_03144.one_add_exp_two_pi_mul_I_one`,
    `Papers.arxiv_2307_03144.one_add_exp_two_pi_mul_I_one_ne_zero`, and
    `Papers.arxiv_2307_03144.one_add_exp_two_pi_mul_I_one_ne_two_mul_evenDelta`
    (`PolynomialConvolution.lean`).
- **Formalization**:
  - For $s \in \mathbb{Z} \setminus \{1\}$ (i.e. $P \neq -1$, $Q \neq -1$), the Footnote 1
    continuations are holomorphic and satisfy the exact parity reflection and vanishing statements
    (`bilateralHurwitz_intCast_neg`, `bilateralHurwitzLog_intCast_neg`, `polyTermTwo_of_add_pos`,
    `polyInnerSum_eq_zero`, `logInnerSum_eq_zero`, `logInnerSumUnweighted_eq_zero`).
  - Replacing $e^{\pi i w}$ by the real-symmetric entire continuation $\cos(\pi w)$
    (`evenDeltaCosCont`, `bilateralHurwitzCos`, `polyTermTwoCos`, `polyInnerSumCos`) creates a
    double zero of $1 + \cos(\pi w)$ at odd integers, eliminating the residue offset and making the
    punctured $w \to 1$ / $w \to -1$ limits vanish for all $r_2 \in 2\mathbb{Z}$, $r_2 + P \in
    \mathbb{N}$ (resp. $\mathbb{N}_0$) including $P = -1$
    (`limUnder_bilateralHurwitzCos_one_neg`, `tendsto_polyTermTwoCos_of_add_pos`,
    `tendsto_polyInnerSumCos_eq_zero`).

### 4. Derivative sign in Lemma 3.2 and Theorem 1.2 (`Draft3.tex`, Section 1.1 Eq. (1.7) & Section 3.2 Lemma 3.2, lines 186, 636, 681–685)

- **Printed claim**: In the $d \mid n$ branch of Lemma 3.2 and the second term of Theorem 1.2
  Eq. (1.7), the partial-derivative operator is written
  $\left(\frac{\partial}{\partial t_1} + \frac{\partial}{\partial t_2}\right)\left(\sum_{c \in \mathbb{N}} c^{t_1} \gcd(c, d)^{t_2}\right)\big|_{t_1 = r_2 + Q,\ t_2 = -Q}$.
- **Note**: Because $\log\!\left(\frac{c d}{\gcd(c, d)}\right) = \log c + \log d -
  \log \gcd(c, d)$, the third term on lines 681–683 carries a minus sign
  $-2\zeta(-Q)\delta_{2 \mid Q} d^Q \sum_{c \ge 1} c^{r_2 + Q}\gcd(c, d)^{-Q} \log\gcd(c, d)$.
  Since $\frac{\partial}{\partial t_2}(c^{t_1}\gcd(c, d)^{t_2}) =
  c^{t_1}\gcd(c, d)^{t_2} \log\gcd(c, d)$ has a plus sign, the minus sign in line 683 produces
  $-\frac{\partial}{\partial t_2}$, not $+\frac{\partial}{\partial t_2}$ (line 684 drops the
  leading minus sign).
- **Counterexample witnesses** (`LogarithmicConvolution.lean`):
  - `Papers.arxiv_2307_03144.deriv_gcdDirichletSeries_right_two_neg_three_two` and
    `Papers.arxiv_2307_03144.deriv_gcdDirichletSeries_sub_ne_add`, showing
    $\partial_{t_2}\widetilde{\mathcal{D}}_2(-3, 2) = \frac{1}{2}\zeta(3)\log 2 \neq 0$.
  - `Papers.arxiv_2307_03144.tsum_pnat_cpow_mul_diophantineSum_zpow_log_ne_printed_add_sign` at
    $(n, d, r_2, Q) = (2, 2, -1, -2)$ and
    `Papers.arxiv_2307_03144.shiftedConv_zpow_log_ne_printed_add_sign` at
    $(n, r_1, r_2, Q) = (2, -2, -1, -2)$.
- **Formalization**: Replacing $\partial_{t_1} + \partial_{t_2}$ with
  `gcdDirichletLogDiff` ($\partial_{t_1} - \partial_{t_2}$) makes both Lemma 3.2 and Theorem 1.2
  Eq. (1.7) exact identities (`tsum_pnat_cpow_mul_diophantineSum_zpow_log_of_dvd` and
  `shiftedConv_zpow_log_eq`), and is also consistent with the $Q = 0$ evaluation in lines 727–730 of
  `Draft3.tex` (where $-2\zeta(0) \cdot (-\partial_{t_2}) = -\partial_{t_2}$ vs.
  $-2\zeta(0) \sum c^{r_2}\log\gcd(c, d) = +\zeta(-r_2)\sum_{\ell \mid d}\Lambda(\ell)\ell^{r_2}$).

### 5. Omitted parity hypotheses in Theorem 1.2 Cases 1–2 and fifth-term vanishing (`Draft3.tex`, Section 1.1 lines 191–204 & Section 3.2 lines 717–745)

- **Printed claims**:
  1. **Case 1** (lines 194, 721): For $Q \in \mathbb{N}$ and $r_2 + Q \in \mathbb{N}$, the first
     three terms simplify to $-\zeta(-r_1)\sigma_{r_2}(n)n^Q\log|n|$ (claimed via
     $\delta_{2 \mid Q}\zeta(-r_2 - Q) = 0$).
  2. **Case 2** (lines 195, 739): For $Q = 0$ and $r_1, r_2 \in \mathbb{N}$, the first three terms
     simplify to $\sigma_{r_1}(n)\zeta'(-r_2)$.
  3. **Fifth-term inner-sum vanishing** (lines 203, 745): For $Q \in \mathbb{N}_0$, the continued
     fifth-term inner sum vanishes.
- **Note**: Each simplification relies on trivial zeros of $\zeta(-k)$ at negative even
  integers (or Bernoulli reflection sign matching $(-1)^{-r_2 - Q + 1}(-1)^{-Q} = -1$), which
  requires evenness of $r_2$ (and independently of $r_1$ in Case 2):
  1. At $(n, Q, r_2) = (1, 2, -1)$ ($Q = 2 \in \mathbb{N}$, $r_2 + Q = 1 \in \mathbb{N}$, $r_2$
     odd), $\delta_{2 \mid 2} = 1$ and $\zeta(-1) = -1/12 \neq 0$, so `logFirstThreeTerms 1 r₁ (-1) 2 =
     \zeta'(-2) / 6 \neq 0 = logTermOne 1 r₁ (-1) 2`.
  2. In Case 2, both parities are independently required:
     - Odd $r_2$ at $(n, r_1, r_2, Q) = (1, 1, 1, 0)$: $\zeta(-1) = -1/12 \neq 0$ gives
       `logFirstThreeTerms 1 1 1 0 = \zeta'(-1) - \frac{1}{12}\log(2\pi) \neq \sigma_1(1)\zeta'(-1)`.
     - Odd $r_1$ with even $r_2$ at $(n, r_1, r_2, Q) = (2, 1, 2, 0)$ ($|n| \ge 2$):
       $-\zeta(-1)\sigma_2(2)\log 2 = \frac{5}{12}\log 2 \neq 0$ gives
       `logFirstThreeTerms 2 1 2 0 = \frac{5}{12}\log 2 + \sigma_1(2)\zeta'(-2) \neq \sigma_1(2)\zeta'(-2)`.
  3. At $(n, d, r_2, Q) = (1, 2, 1, 0)$ ($Q = 0 \in \mathbb{N}_0$, $r_2 = 1$ odd), both the
     weighted and unweighted fifth-term inner sums equal $\frac{1}{24}\log 2 \neq 0$.
- **Counterexample witnesses** (`LogarithmicContinuation.lean`):
  - Case 1: `logFirstThreeTerms_one_neg_one_two` and
    `logFirstThreeTerms_one_neg_one_two_ne_logTermOne`.
  - Case 2: `logFirstThreeTerms_one_one_one_zero`,
    `logFirstThreeTerms_one_one_one_zero_ne_printed`,
    `logFirstThreeTerms_two_one_two_zero`, and
    `logFirstThreeTerms_two_one_two_zero_ne_printed`.
  - Fifth-term vanishing: `logInnerSum_one_two_one_zero`,
    `logInnerSum_one_two_one_zero_ne_zero`, `logInnerSumUnweighted_one_two_one_zero`, and
    `logInnerSumUnweighted_one_two_one_zero_ne_zero`.
- **Repair** (`LogarithmicContinuation.lean`):
  - Case 1 holds under $Q \in \mathbb{N}_+$, $2 \mid r_2$, and $r_2 + Q > 0$
    (`logFirstThreeTerms_of_pos_of_even`; and for odd $Q \neq -1$ with $n \neq 0$ and
    $r_2 + Q \neq -1$, holomorphy and reduction hold via `logFirstThreeTerms_of_odd_int`).
  - Case 2 holds for $Q = 0$ and $r_1, r_2 \in 2\mathbb{N}_+$
    (`logFirstThreeTerms_zero_of_even_pos`).
  - Fifth-term inner-sum holomorphy and vanishing hold (both weighted and unweighted) for
    $2 \mid r_2$, $r_2 + Q \in \mathbb{N}_0$, and $Q \neq -1$ (`logInnerSum_eq_zero`,
    `logInnerSumUnweighted_eq_zero`).

## Source & Attribution

- **Title**: *Shifted convolution sums motivated by string theory*
- **Author(s)**: Kim Klinger-Logan, Ksenia Fedosova (`Draft3.tex` lists Ksenia Fedosova & Kim Klinger-Logan)
- **Copyright**: Copyright © 2024 Kim Klinger-Logan, Ksenia Fedosova (2024 published *Journal of Number Theory* DOI `10.1016/j.jnt.2024.01.012`; formalized from the 2023 arXiv preprint `arXiv:2307.03144`, submitted 2023-07-06, unversioned `Draft3.tex`; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03144 (`arXiv:2307.03144v1`, 2023-07-06 preprint, `Draft3.tex` with no `vN` version suffix in `SOURCE_LICENSE.txt`); DOI: https://doi.org/10.1016/j.jnt.2024.01.012 (*Journal of Number Theory*, 2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the 2023 source preprint (`Draft3.tex`). No endorsement by or affiliation with the original authors or copyright holders is implied.
