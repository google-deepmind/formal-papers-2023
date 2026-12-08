# Additive Transform of an Arithmetic Function: Part I (`arXiv:2312.08929v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Es-said En-naoui's preprint *Additive transform of an arithmetic function: Part I* (`arXiv:2312.08929v1`).

## Formalization Notes

The following notes document statement discrepancies observed while formalizing Es-said En-naoui, *Additive transform of an arithmetic function: Part I*, `arXiv:2312.08929v1` (`Additive_transform.tex`). Each item cites the compiled source location, states the mathematical discrepancy, and points to the compiling counterexample and sharp amended theorem in the Lean 4 formalization.

### 1. AM-GM Lower Bound for Multiplicative Functions (Section 2, Proposition 2.1, lines 162–187)

- **Source statement**: For a positive integer $n$ and a multiplicative arithmetic function $f$,
  $$\Phi_f(n) \ge n\omega(n)\left(\frac{f(n)}{n}\right)^{1/\omega(n)}.$$
- **Note**: The proof applies the AM-GM inequality to $x_i = f(p_i^{\alpha_i})/p_i^{\alpha_i} \in \mathbb{R}^{+*}$, which requires $f(p^\alpha) \ge 0$ (or $> 0$) on prime powers (and $n \ge 2$ so that $\omega(n) \ge 1$). Without prime-power nonnegativity, the inequality can fail even when $n \ge 2$ and $f(n) > 0$: taking the Möbius function $f = \mu$ and $n = 6 = 2 \cdot 3$ gives $\mu(6) = 1 > 0$, $\omega(6) = 2$, and right-hand side $12(1/6)^{1/2} > 0$, whereas $\Phi_\mu(6) = 3\mu(2) + 2\mu(3) = -5$.
- **Formalization**: `exists_additiveTransform_lt_of_isMultiplicative` (`Basic.lean`) constructs the $f = \mu, n = 6$ counterexample; `additiveTransform_ge_of_isMultiplicative` proves the amended bound assuming $2 \le n$ and $0 \le f(p^\alpha)$ for all prime powers $p^\alpha$.

### 2. Upper Bound for Additive Functions (Section 2, Proposition 2.2, lines 188–200)

- **Source statement**: For a positive integer $n$ and an additive arithmetic function $f$,
  $$\Phi_f(n) \le \frac{1}{2} n f(n).$$
- **Note**: In the proof (line 197), the step $1/p^\alpha \le 1/2 \implies f(p^\alpha)/p^\alpha \le f(p^\alpha)/2$ requires $f(p^\alpha) \ge 0$. When $f$ takes negative values on prime powers—for example, $f = -\Omega$ at $n = 3$—we have $\Phi_{-\Omega}(3) = -1 > -3/2 = \frac{1}{2} \cdot 3 \cdot (-\Omega(3))$.
- **Formalization**: `exists_additiveTransform_gt_of_isAdditive` (`Basic.lean`) gives the $f = -\Omega, n = 3$ counterexample; `additiveTransform_le_of_isAdditive` proves the amended bound assuming $0 \le f(p^\alpha)$ for all prime powers $p^\alpha$.

### 3. Pointwise vs. Global/Divisor-Local Equivalence for Multiplicative Functions (Section 2, Proposition 2.4, lines 212–217)

- **Source statement**: Given two multiplicative arithmetic functions $f$ and $g$, for every positive integer $n$,
  $$f(n) = g(n) \iff \Phi_f(n) = \Phi_g(n).$$
- **Note**: Neither implication holds pointwise at a single fixed integer $n$:
  - $(\Rightarrow)$ fails at $n = 6$ for $f = \mathrm{Id}$ ($f(2)=2, f(3)=3, f(6)=6$) and the multiplicative function $g$ with $g(2)=3, g(3)=2, g(6)=6$: $f(6) = g(6) = 6$, while $\Phi_f(6) = 12 \ne 13 = \Phi_g(6)$.
  - $(\Leftarrow)$ fails at $n = 6$ for $f = \zeta$ ($f(k)=1$ for $k \ge 1$) and the completely multiplicative function $g$ with $g(2) = 5/6, g(3) = 5/4$: $\Phi_f(6) = 5 = \Phi_g(6)$, while $f(6) = 1 \ne 25/24 = g(6)$.
  - The equivalence holds globally ($f = g \iff \Phi_f = \Phi_g$) or across all divisors of $n$ ($\forall d \mid n,\, f(d) = g(d) \iff \forall d \mid n,\, \Phi_f(d) = \Phi_g(d)$).
- **Formalization**: `exists_isMultiplicative_eq_at_additiveTransform_ne` and `exists_isMultiplicative_additiveTransform_eq_ne` (`Basic.lean`) formalize both pointwise counterexamples; `eq_iff_additiveTransform_eq_of_isMultiplicative` and `eqOn_divisors_iff_additiveTransform_eqOn_divisors` prove the global and divisor-local equivalences.

### 4. Nonvanishing Denominators in Prime-Factor Convolution Quotient (Section 2, Corollary 2.1, lines 268–318)

- **Source statement**: For a positive integer $n$ and a multiplicative function $f$,
  $$(f * \Phi_g)(n) = (\mathrm{Id} * f)(n) \sum_{p^\alpha \parallel n} \frac{(f * \Phi_g)(p^\alpha)}{(\mathrm{Id} * f)(p^\alpha)}.$$
- **Note**: Writing the product over $q^\beta \parallel n$ as $(\mathrm{Id} * f)(n) / (\mathrm{Id} * f)(p^\alpha)$ requires $(\mathrm{Id} * f)(p^\alpha) \ne 0$ for every $p^\alpha \parallel n$. For $n = 6$, $g = \zeta$, and the completely multiplicative function $f$ with $f(2) = -2$ and $f(3) = 1$, we have $(\mathrm{Id} * f)(2) = 0$ and $(\mathrm{Id} * f)(6) = 0$, so the right-hand side is undefined (or $0$ under totalized division) whereas $(f * \Phi_\zeta)(6) = 4$.
- **Formalization**: `exists_isMultiplicative_mul_additiveTransform_ne` (`Convolution.lean`) formalizes this counterexample; `mul_additiveTransform_eq_sum_erase` gives the unconditional division-free expansion, and `mul_additiveTransform_eq_mul_sum` proves the quotient formula under $(\mathrm{Id} * f)(p^\alpha) \ne 0$ for all $p \mid n$.

### 5. Omitted $\varphi(n)$ Factor for Completely Additive Functions (Section 2, Remark after Proposition 2.6, lines 386–391)

- **Source statement**: If $f$ is completely additive, then
  $$(\mu * \Phi_f)(n) = \sum_{p^\alpha \parallel n} \frac{f(p)}{p^\alpha - p^{\alpha-1}}$$
  (printed with a subscript typo $p_i^{\alpha-1}$ inside the sum).
- **Note**: Substituting $f(p^\alpha) - f(p^{\alpha-1}) = f(p)$ into Proposition 2.6 retains the leading Euler totient factor $\varphi(n)$, which was omitted here. For $f = \Omega$ and $n = 6$, $(\mu * \Phi_\Omega)(6) = 3$, whereas the sum without $\varphi(6) = 2$ equals $3/2$. (Similarly, line 435 in the proof of the final theorem prints $(\mu * \Phi_{\mathrm{Id}\cdot f})(n) = n f(n)$ in place of $\Phi_{\mathrm{Id}\cdot f}(n) = n f(n)$ from Proposition 2.7; the theorem statement itself at lines 410–413 is unaffected.)
- **Formalization**: `exists_isCompletelyAdditive_moebius_mul_additiveTransform_ne` (`Convolution.lean`) formalizes the $f = \Omega, n = 6$ counterexample (and `exists_isAdditive_moebius_mul_additiveTransform_id_pmul_ne` notes the proof-line typo); `moebius_mul_additiveTransform_of_isCompletelyAdditive` proves the amended identity with the `(n.totient : K)` factor restored.

## Source & Attribution

- **Title**: *Additive transform of an arithmetic function : Part I*
- **Author(s)**: E. En-naoui
- **Copyright**: Copyright © 2023 E. En-naoui (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08929 (`arXiv:2312.08929v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, remark, lemma, proposition, theorem, and corollary of `arXiv:2312.08929v1` is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2312_08929`. Five statements in the source preprint require additional hypotheses or slight reformulations to hold in full generality; for each of these, both the sharp amended theorem and a compiling Lean counterexample to the unguarded statement are included and documented in `## Formalization Notes`.

## Module Map

| Module | Paper Coverage | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_08929/` | Root export | Re-exports `Basic` and `Convolution` |
| `Papers/arxiv_2312_08929/Basic.lean` | Section 1 (Defs. 1.1–1.4) & Section 2 (Defs. 2.1–2.3, Remark, Thm. 2.1, Props. 2.1–2.4) | `IsLAdditive`, `IsAdditiveTransform`, `additiveTransform`, `IsCompletelyAdditiveTransform`, `additiveTransform_eq_mul_sum`, `arithmeticPartialDeriv`, `additiveTransform_ge_of_isMultiplicative`, `additiveTransform_le_of_isAdditive`, `additivePartner`, `eq_iff_additiveTransform_eq_of_isMultiplicative`, `eqOn_divisors_iff_additiveTransform_eqOn_divisors` |
| `Papers/arxiv_2312_08929/Convolution.lean` | Section 2 (Dirichlet convolution, Prop. 2.5, Cor. 2.1, Lem. 2.2, Prop. 2.6, Remark, Prop. 2.7, Main Theorem, Cor. 2.2) | `mul_apply_prime_pow_eq_sum_range`, `mul_additiveTransform_mul_of_coprime`, `mul_additiveTransform_eq_sum_erase`, `mul_additiveTransform_eq_mul_sum`, `moebius_mul_additiveTransform_prime_pow`, `moebius_mul_additiveTransform`, `moebius_mul_additiveTransform_of_isSquare`, `moebius_mul_additiveTransform_of_squarefree`, `moebius_mul_additiveTransform_of_isCompletelyAdditive`, `additiveTransform_id_pmul_of_isAdditive`, `moebius_mul_id_pmul_of_isAdditive`, `moebius_mul_id_pmul_of_isCompletelyAdditive` |
