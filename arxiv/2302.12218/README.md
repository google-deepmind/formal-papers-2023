# An Elementary Proof of the Prime Number Theorem based on Möbius Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Junda Pan's paper *"An Elementary Proof of the Prime Number Theorem based on Möbius Function"* (`arXiv:2302.12218v1`).

## Formalization Notes

This note records five local statement discrepancies encountered while formalizing Junda Pan's
preprint *"An Elementary Proof of the Prime Number Theorem based on Möbius Function"*
(`arXiv:2302.12218v1`, `main.tex`) in Lean 4—together with the
corresponding sharp statements proved in the formalization and self-contained counterexamples in
`Papers/arxiv_2302_12218/ErrataExamples.lean`—as well as two downstream statement and proof
adaptations in Lemma 2 and Theorem 1 (§6–§7).

---

### 1. Proposition 3, Equation (5): Reordering of the Divisor Sum

- **Source location**: `main.tex`, Proposition 3, Eq. (5) (line 88).
- **Compiled source statement**:
  $$\sum_{n \le x} \mathcal{F}\left(\frac{x}{n}\right) = \sum_{n \le x} \mu(n) \left\lfloor \frac{x}{n} \right\rfloor \log \frac{x}{n} = \mathcal{O}(\log x),$$
  where $\mathcal{F}(x) = \sum_{n \le x} \mu(n) \log(x/n)$.
- **Note**: Expanding the left-hand side gives
  $$\sum_{1 \le n \le x} \mathcal{F}\left(\frac{x}{n}\right) = \sum_{1 \le n \le x} \sum_{1 \le k \le x/n} \mu(k) \log \frac{x}{n k}.$$
  Exchanging the order of summation in $(n, k)$ weights each pair by $\log(x/(nk))$ rather than $\log(x/k)$, so the middle expression $\sum_{1 \le n \le x} \mu(n) \lfloor x/n \rfloor \log(x/n)$ does not match $\sum_{1 \le n \le x} \mathcal{F}(x/n)$. At $x = 2$:
  - $\sum_{1 \le n \le 2} \mathcal{F}(2/n) = \mathcal{F}(2) + \mathcal{F}(1) = \mu(1)\log 2 + \mu(2)\log 1 = \log 2$, whereas
  - $\sum_{1 \le n \le 2} \mu(n) \lfloor 2/n \rfloor \log(2/n) = \mu(1) \cdot 2 \log 2 + \mu(2) \cdot 1 \log 1 = 2 \log 2$.
  More generally, $\sum_{1 \le n \le x} \mu(n) \lfloor x/n \rfloor \log(x/n) = \psi(x) + \log x \sim x$ as $x \to \infty$, rather than $\mathcal{O}(\log x)$.
- **Formalized counterexample**: `Papers.arxiv_2302_12218.eq5_middle_sum_ne_left_sum_at_two` in `Papers/arxiv_2302_12218/ErrataExamples.lean` proves that at $x = 2$, the left-hand side equals $\log 2$, the middle sum equals $2 \log 2$, and the two quantities are distinct.
- **Sharp amended statement**: Grouping by the product $m = n k$ gives
  $$\sum_{1 \le n \le x} \mathcal{F}\left(\frac{x}{n}\right) = \sum_{1 \le m \le x} \left(\sum_{d \mid m} \mu(d)\right) \log \frac{x}{m} = \log x = \mathcal{O}(\log x)$$
  for all $x \ge 1$. Thus the outer equality $\sum_{1 \le n \le x} \mathcal{F}(x/n) = \log x = \mathcal{O}(\log x)$ holds unconditionally and is formalized as `Papers.arxiv_2302_12218.sum_Ioc_mertensLogAvg_div_eq_log` and `Papers.arxiv_2302_12218.sum_Ioc_mertensLogAvg_div_isBigO` in `Papers/arxiv_2302_12218/Preliminaries.lean`.

---

### 2. Proposition 3, Equation (6): Omitted Jacobian Factor in the Change of Variables

- **Source location**: `main.tex`, Proposition 3, Eq. (6) (line 102).
- **Compiled source statement**: From $\int_1^x \mathcal{F}(x/t)\,dt = \mathcal{O}(x)$ and $\mathcal{H}(y) = e^{-\sqrt{y}} \mathcal{F}(e^{\sqrt{y}})$, the text concludes
  $$\left|\int_{x_1}^{x_2} \mathcal{H}(y)\,dy\right| \le M$$
  for a constant $M$ and arbitrary non-negative $x_1, x_2$.
- **Note**: Substituting $x = e^{u_2}$ and $t = e^{u_2 - u}$ ($dt = -e^{u_2 - u}\,du$) in $\int_1^x \mathcal{F}(x/t)\,dt = \mathcal{O}(x)$ yields a uniform bound $\left|\int_0^{u_2} g(u)\,du\right| \le 4$ for $g(u) = e^{-u}\mathcal{F}(e^u) = \mathcal{H}(u^2)$ ($u \ge 0$). Passing from $u$ to $y = u^2$ ($u = \sqrt{y}$) introduces the Jacobian factor $du = dy / (2\sqrt{y})$, which was omitted in Eq. (6). Indeed, the bounded smooth test function $h_0(y) = \sin(\sqrt{y})$ satisfies $|h_0(y)| \le 1$, satisfies the logarithmic-scale bound
  $$\left|\int_1^{e^{\sqrt{x}}} \frac{e^{\sqrt{x}}}{t}\,h_0\!\left(\left(\log \frac{e^{\sqrt{x}}}{t}\right)^2\right) dt\right| = e^{\sqrt{x}}\left|1 - \cos\sqrt{x}\right| \le 2 e^{\sqrt{x}} \qquad (x \ge 0),$$
  and has uniformly bounded weighted integrals $\left|\int_{x_1}^{x_2} h_0(y)/\sqrt{y}\,dy\right| \le 4$ for all $x_1, x_2 \ge 0$, whereas its unweighted integrals
  $$\int_0^{((2k+1)\pi)^2} \sin(\sqrt{y})\,dy = 2(2k+1)\pi \qquad (k \in \mathbb{N})$$
  grow without bound as $k \to \infty$.
- **Formalized counterexample**: `Papers.arxiv_2302_12218.eq6_unweighted_integral_not_implied` in `Papers/arxiv_2302_12218/ErrataExamples.lean` verifies all four properties of $h_0(y) = \sin(\sqrt{y})$ simultaneously.
- **Sharp amended statement**: Retaining the change-of-variables factor gives the uniform bound
  $$\left|\int_{u_1}^{u_2} g(u)\,du\right| \le M_0 \qquad (u_1, u_2 \ge 0)$$
  in logarithmic coordinates (`Papers.arxiv_2302_12218.exists_bound_abs_integral_logCoordMertensAvg` in `Papers/arxiv_2302_12218/Preliminaries.lean`, with $M_0 = 8$) and the weighted uniform bound
  $$\left|\int_{x_1}^{x_2} \frac{\mathcal{H}(y)}{\sqrt{y}}\,dy\right| \le M \qquad (x_1, x_2 \ge 0)$$
  (`Papers.arxiv_2302_12218.exists_bound_abs_integral_scaledMertensLogAvg_div_sqrt` in `Papers/arxiv_2302_12218/Preliminaries.lean`, with $M = 34$). Working either in logarithmic coordinates $g(u)$ or with the $1/\sqrt{y}$ weight provides the exact uniform integral estimate used in Lemma 2 and Theorem 1.

---

### 3. Lemma 1 Proof, Line 165 and Equation (13): Pointwise Bounds for $\Lambda_2^-$

- **Source location**: `main.tex`, proof of Lemma 1, line 165 and Eq. (13) (line 169).
- **Compiled source statement**: From the summatory estimate $\sum_{n \le x} \{\Lambda_2^-(n) - 2\Lambda(n)\log(x/n)\} = \mathcal{O}(x \log x)$ (line 161), where $\Lambda_2^- = \Lambda * \Lambda - \Lambda \log$, the text concludes pointwise
  $$\Lambda_2^-(n) - 2\Lambda(n)\log\frac{x}{n} = \mathcal{O}(\log n) \qquad\text{and}\qquad 2\Lambda(n)\log\frac{x}{n} = |\Lambda_2^-(n)| + \mathcal{O}(\log n).$$
- **Note**: Neither pointwise estimate holds as stated. For every prime number $n = p$ and $x = p^2$, one has $(\Lambda * \Lambda)(p) = 0$ and $\Lambda(p) = \log p$, so $\Lambda_2^-(p) = -(\log p)^2$ and $\log(x/p) = \log p$. Thus
  $$\Lambda_2^-(p) - 2\Lambda(p)\log\frac{p^2}{p} = -3(\log p)^2, \qquad 2\Lambda(p)\log\frac{p^2}{p} - |\Lambda_2^-(p)| = (\log p)^2,$$
  both of which grow faster than $\mathcal{O}(\log p)$ as $p \to \infty$.
- **Formalized counterexample**: `Papers.arxiv_2302_12218.eq13_pointwise_signedLambdaTwo_not_bigO_log` in `Papers/arxiv_2302_12218/ErrataExamples.lean` proves both exact prime identities and shows that neither remainder is bounded by $C \log p$ for any $C \in \mathbb{R}$.
- **Resolution in formalization**: The elementary proof of Theorem 1, Corollary 1, and Eq. (2) in `Papers/arxiv_2302_12218/Lemmas.lean` and `Papers/arxiv_2302_12218/MainResults.lean` bypasses line 165 and Eq. (13) by applying discrete summation by parts directly to Eq. (12) using Selberg's asymptotic formula (Eq. 3), yielding Eq. (15) (`abs_mertensLogAvg_mul_log_sq_le_sum_log`) and the logarithmic-coordinate smoothing inequality (`lemma1_logCoordMertensAvg_bound`, `lemma1_scaledMertensLogAvg_bound`). In addition, the literal statements of Eqs. (16)–(18) and Eq. (7) are proved independently under standard Lean axioms in `Papers/arxiv_2302_12218/SmoothingEq7.lean` via `PaperLib.NumberTheory.ExplicitPrimeAbundancy.MoebiusReciprocal`.

---

### 4. Lemma 1 Proof, Equation (14): Pointwise vs. Summatory Selberg Asymptotic

- **Source location**: `main.tex`, proof of Lemma 1, Eq. (14) (line 173).
- **Compiled source statement**: Within the proof of Lemma 1, the text states
  $$2 \log n = \Lambda_2(n) + \mathcal{O}(1),$$
  where $\Lambda_2 = \mu * \log^2 = \Lambda * \Lambda + \Lambda \log$.
- **Note**: While Selberg's asymptotic formula (Proposition 2, Eq. (3)) gives the summatory relation $\sum_{1 \le n \le x} \Lambda_2(n) = 2x \log x + \mathcal{O}(x)$, the pointwise difference $\Lambda_2(n) - 2\log n$ is not bounded as $n \to \infty$. For every prime number $n = p$, $(\Lambda * \Lambda)(p) = 0$ and $\Lambda(p) = \log p$, so $\Lambda_2(p) = (\log p)^2$ and
  $$\Lambda_2(p) - 2\log p = (\log p)^2 - 2\log p \longrightarrow +\infty \qquad (p \to \infty).$$
- **Formalized counterexample**: `Papers.arxiv_2302_12218.eq14_pointwise_selbergLambdaTwo_not_bigO_one` in `Papers/arxiv_2302_12218/ErrataExamples.lean` proves $\Lambda_2(p) - 2\log p = (\log p)^2 - 2\log p$ for every prime $p$ and deduces that $|\Lambda_2(n) - 2\log n|$ is unbounded over $n \in \mathbb{N}$.
- **Sharp amended statement**: Passing from Eq. (12) to Eq. (15) in the proof of Lemma 1 uses only the summatory form of Selberg's asymptotic formula $\sum_{1 \le n \le x} \Lambda_2(n) = 2x \log x + \mathcal{O}(x)$ (`Papers.arxiv_2302_12218.selberg_asymptotic_formula` in `Papers/arxiv_2302_12218/Preliminaries.lean`) combined with discrete Abel summation against the $1$-Lipschitz weight $|\mathcal{F}(x/n)|$, formalized as `Papers.arxiv_2302_12218.abs_mertensLogAvg_mul_log_sq_le_sum_log` in `Papers/arxiv_2302_12218/Lemmas.lean`.

---

### 5. Lemma 1 Proof, Line 189: Pointwise vs. Summatory Asymptotic for $\Theta + \Lambda$

- **Source location**: `main.tex`, proof of Lemma 1, line 189.
- **Compiled source statement**: Within the derivation of Eq. (17), the text writes
  $$\Theta(n) + \Lambda(n) = \mathcal{O}(1),$$
  describing it as a corollary of Eq. (4) ($\sum_{n \le x} (\Lambda(n) + \Theta(n)) = 2x + \mathcal{O}(x/\log x)$).
- **Note**: Although the summatory average of $\Theta(n) + \Lambda(n)$ is $2 + \mathcal{O}(1/\log x)$ by Eq. (4), the sequence $\Theta(n) + \Lambda(n)$ itself is unbounded. At every prime $n = p$, $(\Lambda * \Lambda)(p) = 0$ so $\Theta(p) = 0$, whereas $\Lambda(p) = \log p$, giving
  $$\Theta(p) + \Lambda(p) = \log p \longrightarrow +\infty \qquad (p \to \infty).$$
- **Formalized counterexample**: `Papers.arxiv_2302_12218.line189_theta_add_vonMangoldt_not_bigO_one` in `Papers/arxiv_2302_12218/ErrataExamples.lean` proves $\Theta(p) + \Lambda(p) = \log p$ for all primes $p$ and deduces unboundedness of $|\Theta(n) + \Lambda(n)|$.
- **Sharp amended statement**: Proposition 2 Eq. (4) holds in summatory form (`Papers.arxiv_2302_12218.selberg_vonMangoldt_add_theta_asymptotic` in `Papers/arxiv_2302_12218/Preliminaries.lean`), while the literal smoothing inequalities Eqs. (16)–(18) and Eq. (7) are proved unconditionally in `Papers/arxiv_2302_12218/SmoothingEq7.lean` and the elementary PNT proof in `Papers/arxiv_2302_12218/MainResults.lean` uses only Eq. (15) (`lemma1_scaledMertensLogAvg_bound`).

---

### 6. Lemma 2, Equation (19): Weighted Contraction Factor and Interval-Length Guard

- **Source location**: `main.tex`, Lemma 2, Eq. (19) and proof (lines 209–240).
- **Compiled source statement**: For successive zeros $a, b$ of $\mathcal{H}(x)$, the text claims positive constants $\kappa, \varepsilon$ such that
  $$\int_a^b |\mathcal{H}(x)|\,dx \le \alpha(b-a)(1 - \kappa |\mathcal{H}(\xi)|) + o(b - a - \varepsilon)$$
  for some $a < \xi < b$, asserting $b - a \ge 1$ in the proof and relying on the unweighted Eq. (6) bound.
- **Adaptation in formalization**:
  - In logarithmic coordinates $g(u) = e^{-u}\mathcal{F}(e^u)$, where the uniform integral bound $\left|\int_{u_1}^{u_2} g(u)\,du\right| \le M_0$ holds directly (see §2 above), `Papers.arxiv_2302_12218.lemma2_logCoordMertensAvg_zeroInterval` in `Papers/arxiv_2302_12218/Lemmas.lean` establishes the uniform contraction factor $1 - \kappa |g(\xi)|$.
  - In the original $\mathcal{H}(y)$-coordinates, `Papers.arxiv_2302_12218.lemma2_scaledMertensLogAvg_zeroInterval` replaces the uniform constant $\kappa$ in Eq. (19) with $\kappa / \sqrt{b}$ (`kappa / Real.sqrt b`), a consequence of the $1/\sqrt{y}$ Jacobian in the repaired Eq. (6) bound (`exists_bound_abs_integral_scaledMertensLogAvg_div_sqrt`). In addition, rather than assuming $b - a \ge 1$ between successive zeros, the theorem explicitly guards the contraction by the hypotheses $\varepsilon \le b - a$ (`epsilon ≤ b - a`) and $1 \le a$ (`1 ≤ a`).

---

### 7. Theorem 1: Fixed-Block Contraction in Logarithmic Coordinates

- **Source location**: `main.tex`, Section 4, Theorem 1, Case 2 (lines 244–314).
- **Source proof structure**: In the case where $\mathcal{H}(x)$ has infinitely many zeros $x_1 < x_2 < \cdots$ and $\xi_i \in (x_i, x_{i+1})$ satisfies $\int_{x_i}^{x_{i+1}} |\mathcal{H}(y)|\,dy = (x_{i+1} - x_i)|\mathcal{H}(\xi_i)|$, Case 2 of the source proof treats the situation where $\lim_{n \to \infty} |\mathcal{H}(\xi_n)| > 0$ or the limit does not exist by assuming that $\iota := \min_i |\mathcal{H}(\xi_i)| > 0$ exists. However, when $\lim_{n \to \infty} |\mathcal{H}(\xi_n)|$ fails to exist, one can have $\liminf_{n \to \infty} |\mathcal{H}(\xi_n)| = 0$, so no positive minimum $\min_i |\mathcal{H}(\xi_i)| > 0$ need exist.
- **Resolution in formalization**: `Papers.arxiv_2302_12218.theorem1_limsup_abs_scaledMertensLogAvg_eq_zero` in `Papers/arxiv_2302_12218/MainResults.lean` proves Theorem 1 ($\limsup_{x \to +\infty} |\mathcal{H}(x)| = 0$) unconditionally via fixed-block contraction in logarithmic coordinates $g(u) = e^{-u}\mathcal{F}(e^u)$, avoiding the source paper's Case 2 assumption that $\min_i |\mathcal{H}(\xi_i)| > 0$ whenever $\lim_{n \to \infty} |\mathcal{H}(\xi_n)|$ fails to exist.

## Source & Attribution

- **Title**: *An Elementary Proof of the Prime Number Theorem based on Möbius Function*
- **Author(s)**: Junda Pan
- **Copyright**: Copyright © 2023 Junda Pan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12218 (`arXiv:2302.12218v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This project formalizes all definitions, preliminary identities, analytic lemmas, and main theorems of `arXiv:2302.12218v1` (`main.tex`) unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), using the canonical Mertens function `ArithmeticFunction.mertens` (`PaperLib.NumberTheory.ArithmeticFunction.Mertens.Basic`) and Selberg's asymptotic formulas (`PaperLib.NumberTheory.Analytic.SelbergAsymptotic`).

Specifically, the formalization proves:
- **Prime Number Theorem in Möbius form** (`Papers.arxiv_2302_12218.tendsto_mertens_div_zero`):
  $$\lim_{x \to +\infty} \frac{M(x)}{x} = 0, \qquad M(x) = \sum_{1 \le n \le x} \mu(n).$$
- **Corollary 1 and Equations (24)–(25)** (`Papers.arxiv_2302_12218.corollary1_tendsto_scaledMertens_zero`, `Papers.arxiv_2302_12218.scaledMertens_sub_cesaro_tendsto_zero`, `Papers.arxiv_2302_12218.limsup_abs_scaledMertens_eq_zero`):
  $$\lim_{x \to +\infty} H(x) = 0, \qquad H(x) = e^{-\sqrt{x}} M\!\left(e^{\sqrt{x}}\right).$$
- **Theorem 1** (`Papers.arxiv_2302_12218.theorem1_limsup_abs_scaledMertensLogAvg_eq_zero`, `Papers.arxiv_2302_12218.tendsto_scaledMertensLogAvg_zero`):
  $$\limsup_{x \to +\infty} |\mathcal{H}(x)| = 0, \qquad \mathcal{H}(x) = e^{-\sqrt{x}} \mathcal{F}\!\left(e^{\sqrt{x}}\right), \qquad \mathcal{F}(x) = \sum_{1 \le n \le x} \mu(n)\log\frac{x}{n}.$$
- **Lemmas 1–2 and Propositions 1–4**: the Tatuzawa–Iseki Möbius inversion identity, Selberg's asymptotic formulas for $\Lambda_2 = \mu * \log^2$ and $\Lambda + \Theta$, divisor-sum and integral bounds for $\mathcal{F}$, $g(u) = e^{-u}\mathcal{F}(e^u)$, and $\mathcal{H}(y)/\sqrt{y}$, the quadratic integral bound, the logarithmic-coordinate smoothing inequality for $|\mathcal{H}(x)|$, and the zero-interval contraction estimate.
- **Literal Smoothing Equations (16)–(18) and (7)** (`Papers/arxiv_2302_12218/SmoothingEq7.lean`): proved unconditionally under standard Lean axioms using `PaperLib.NumberTheory.ExplicitPrimeAbundancy.MoebiusReciprocal`. Note that `MainResults.lean` does **not** import `SmoothingEq7.lean` or `MoebiusReciprocal`; its elementary proof of Theorem 1, Corollary 1, and Eq. (2) rests strictly on Selberg's asymptotic formula (`SelbergAsymptotic`) and the logarithmic-coordinate smoothing inequality (`lemma1_logCoordMertensAvg_bound` / `lemma1_scaledMertensLogAvg_bound` in `Lemmas.lean`).

Five statement discrepancies in the source preprint (in Proposition 3 Eqs. (5)–(6) and the proof of Lemma 1 at line 165 / Eq. (13), Eq. (14), and line 189) are documented with self-contained Lean counterexamples in `Papers/arxiv_2302_12218/ErrataExamples.lean`, and downstream adaptations in Lemma 2 and Theorem 1 are detailed in `## Formalization Notes`.

## Module Map

| File | Role |
|:--- |:--- |
| `Papers/arxiv_2302_12218/` | Top-level umbrella importing all modules of the formalization. |
| `Papers/arxiv_2302_12218/Defs.lean` | Uses canonical `ArithmeticFunction.mertens` ($M(x)$), proves `abs_mertens_sub_le`, defines $\mathcal{F}(x)$, $g(u)$, $\mathcal{H}(x)$, $H(x)$, and $\Lambda_2^-$, proves Abel summation $\mathcal{F}(x) = \int_1^x M(y)/y\,dy$, global Lipschitz/boundedness properties, and `continuous_mertensLogAvg`. |
| `Papers/arxiv_2302_12218/Preliminaries.lean` | Propositions 1–4: Tatuzawa–Iseki identity, Selberg's asymptotic formulas, divisor sum $\sum_{n \le x} \mathcal{F}(x/n) = \log x$, integral bounds for $\mathcal{F}(x/t)$, $g(u)$, and $\mathcal{H}(y)/\sqrt{y}$, and the quadratic integral bound. |
| `Papers/arxiv_2302_12218/Lemmas.lean` | Eqs. (8), (11), (12), (15), the logarithmic-coordinate smoothing inequality (`lemma1_logCoordMertensAvg_bound`, `lemma1_scaledMertensLogAvg_bound`), the Jacobian identity (`two_mul_integral_abs_mertensLogAvg_mul_log_div_eq`), and Lemma 2 (`lemma2_logCoordMertensAvg_zeroInterval`, `lemma2_scaledMertensLogAvg_zeroInterval`). |
| `Papers/arxiv_2302_12218/MainResults.lean` | Elementary PNT proof (no dependency on `SmoothingEq7.lean` or `MoebiusReciprocal`): Theorem 1 ($\limsup_{x \to +\infty} |\mathcal{H}(x)| = 0$), Main Result Eq. (2) ($\lim_{x \to +\infty} M(x)/x = 0$), Corollary 1 ($\lim_{x \to +\infty} H(x) = 0$), and Eqs. (24)–(25). |
| `Papers/arxiv_2302_12218/SmoothingEq7.lean` | Unconditional verification of literal Eqs. (16)–(18) and Lemma 1 Eq. (7) via `MoebiusReciprocal` (`abs_mertens_le_div_log`, `abs_mertensLogAvg_le_div_log`). |
| `Papers/arxiv_2302_12218/ErrataExamples.lean` | Counterexamples (`eq5_middle_sum_ne_left_sum_at_two`, `eq6_unweighted_integral_not_implied`, `eq13_pointwise_signedLambdaTwo_not_bigO_log`, `eq14_pointwise_selbergLambdaTwo_not_bigO_one`, `line189_theta_add_vonMangoldt_not_bigO_one`) to the five source discrepancies. |
| `## Formalization Notes` | Mathematical analysis of the five compiled statement discrepancies, their sharp amended statements, and downstream proof adaptations in Lemma 2 and Theorem 1. |

## Theorem Correspondence

All Lean declarations below live in `namespace Papers.arxiv_2302_12218` unless qualified otherwise.

| Compiled Source Item (`main.tex`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| $M(x) = \sum_{n \le x} \mu(n)$ (Abstract, line 17) | `ArithmeticFunction.mertens` (`PaperLib.NumberTheory.ArithmeticFunction.Mertens.Basic`), `abs_mertens_sub_le` | `Defs.lean` |
| $\mathcal{F}(x) = \sum_{n \le x} \mu(n)\log(x/n) = \int_1^x \frac{M(y)}{y}\,dy$ (Sec. 1, line 29) | `mertensLogAvg`, `mertensLogAvg_eq_integral`, `abs_mertensLogAvg_le`, `continuous_mertensLogAvg` | `Defs.lean` |
| $\mathcal{H}(x) = e^{-\sqrt{x}}\mathcal{F}(e^{\sqrt{x}})$, $|\mathcal{H}(x)| \le 1$ (Sec. 1, lines 30, 41) | `scaledMertensLogAvg`, `logCoordMertensAvg`, `abs_scaledMertensLogAvg_le_one` | `Defs.lean` |
| Proposition 1: Tatuzawa–Iseki identity (Sec. 2, lines 58–65) | `tatuzawa_iseki_identity` | `Preliminaries.lean` |
| Proposition 2: Selberg's asymptotic formula, Eqs. (3)–(4) (Sec. 2, lines 67–78) | `selbergLambdaTwo_eq`, `selberg_asymptotic_formula`, `selberg_vonMangoldt_add_theta_asymptotic` | `Preliminaries.lean` |
| Proposition 3: $\sum_{n \le x} \mathcal{F}(x/n) = \mathcal{O}(\log x)$, Eq. (5) (Sec. 2, lines 85–89; see `## Formalization Notes` §1) | `sum_Ioc_mertensLogAvg_div_eq_log`, `sum_Ioc_mertensLogAvg_div_isBigO` | `Preliminaries.lean` |
| Proposition 3: $\int_1^x \mathcal{F}(x/t)\,dt = \mathcal{O}(x)$ and weighted Eq. (6) (Sec. 2, lines 92–104; see `## Formalization Notes` §2) | `integral_mertensLogAvg_div_isBigO`, `exists_bound_abs_integral_logCoordMertensAvg`, `exists_bound_abs_integral_scaledMertensLogAvg_div_sqrt` | `Preliminaries.lean` |
| Proposition 4: $\int_a^b f(x)\,dx \le \frac{1}{2}m(b-a)^2$ (Sec. 2, lines 106–110) | `integral_le_half_mul_sq` | `Preliminaries.lean` |
| Lemma 1 intermediate estimates: Eqs. (8), (11), (12), (15) & change of variables (Sec. 3, lines 118–178, 199–205) | `mertensLogAvg_mul_log_add_sum_isBigO`, `mertensLogAvg_mul_log_sq_sub_signedLambdaTwo_isBigO`, `abs_mertensLogAvg_mul_log_sq_le_selbergLambdaTwo`, `abs_mertensLogAvg_mul_log_sq_le_sum_log`, `lemma1_logCoordMertensAvg_bound`, `lemma1_scaledMertensLogAvg_bound`, `two_mul_integral_abs_mertensLogAvg_mul_log_div_eq` | `Lemmas.lean` |
| Lemma 1 literal Eqs. (16)–(18) and Eq. (7) (Sec. 3, lines 113–116, 179–206) | `abs_mertensLogAvg_mul_log_sq_le_vonMangoldt_log_div`, `abs_mertensLogAvg_mul_log_sq_le_selbergTheta_log_div`, `abs_mertensLogAvg_mul_log_sq_le_sum_log_div`, `lemma1_scaledMertensLogAvg_eq7` | `SmoothingEq7.lean` |
| Lemma 2: Contraction on $[a, b]$ between successive zeros, Eq. (19) (Sec. 3, lines 209–240; see `## Formalization Notes` §6) | `lemma2_logCoordMertensAvg_zeroInterval`, `lemma2_scaledMertensLogAvg_zeroInterval` | `Lemmas.lean` |
| Theorem 1: $\ell = \limsup_{x \to +\infty} |\mathcal{H}(x)| = 0$ (Sec. 4, lines 244–314; see `## Formalization Notes` §7) | `theorem1_limsup_abs_scaledMertensLogAvg_eq_zero`, `tendsto_scaledMertensLogAvg_zero`, `tendsto_logCoordMertensAvg_zero`, `tendsto_mertensLogAvg_div_zero` | `MainResults.lean` |
| Corollary 1 and Eqs. (24)–(25): $\lim_{x \to +\infty} H(x) = 0$ with $H(x) = e^{-\sqrt{x}} M(e^{\sqrt{x}})$ (Sec. 4, lines 316–330) | `scaledMertens` (`Defs.lean`), `scaledMertens_sub_cesaro_tendsto_zero`, `limsup_abs_scaledMertens_eq_zero`, `corollary1_tendsto_scaledMertens_zero` | `MainResults.lean` |
| Main Result, Eq. (2): $\lim_{x \to +\infty} M(x)/x = 0$ (Abstract, line 19; Sec. 1, line 44; Sec. 4, line 329) | `tendsto_mertens_div_zero` | `MainResults.lean` |
