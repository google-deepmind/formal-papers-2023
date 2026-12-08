# Heronian Elliptic Curves and the Size of the 2-Selmer Group

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Debopam Chakraborty, Vinodkumar Ghale
- **Title**: *Heronian elliptic curves and the size of the $2$-Selmer group*
- **Preprint**: `arXiv:2301.08099v1` (`https://arxiv.org/abs/2301.08099`, dated 2023-01-19)

## Overview & Scope

This formalization covers all definitions, lemmas, theorems, and Table 1 computations in Sections 1–4 of `arXiv:2301.08099v1` unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on `WeierstrassCurve.Affine.selmerGroup₂` and the split-cubic descent infrastructure in `PaperLib.AlgebraicGeometry.EllipticCurve.SplitTwoSelmer`.

For a positive squarefree integer $n$, the specialized Heronian elliptic curve associated with a Heron triangle of area $n$ and angle $\theta$ satisfying $\tan(\theta/2) = n^{-1}$ is

$$E_n : y^2 = x(x - 1)(x + n^2)$$

over $\mathbb{Q}$. Its rational $2$-torsion points map onto a $4$-element subgroup of $\ker(\mathrm{norm}_M) \subseteq \bigl(\mathbb{Q}^\times / (\mathbb{Q}^\times)^2\bigr)^2$, so $|S^{(2)}(E_n/\mathbb{Q})| = 2^{2 + s^{(2)}(E_n/\mathbb{Q})}$. Writing $\Omega_{k, n}$ for the number of prime factors of $n$ congruent to $k \pmod 8$, the formalization establishes:

1. **Odd $n$ with $n^2 + 1 = 2q$ ($q$ prime) and $\Omega_{5, n} = 0$ (Theorem 1.1[a])**:
   $|S^{(2)}(E_n/\mathbb{Q})| = 2^{2 + (\Omega_{1, n} + 1)}$, i.e., $s^{(2)}(E_n/\mathbb{Q}) = \Omega_{1, n} + 1$.
2. **Odd $n$ with $n^2 + 1 = 2q$ ($q$ prime) and $\Omega_{5, n} \ne 0$ (Theorem 1.1[b], sharp repair)**:
   $|S^{(2)}(E_n/\mathbb{Q})| = 2^{2 + (\Omega_{1, n} + \Omega_{5, n} - 1)}$, i.e., $s^{(2)}(E_n/\mathbb{Q}) = \Omega_{1, n} + \Omega_{5, n} - 1$. In `arXiv:2301.08099v1`, Theorem 1.1[b] states the exponent as $\Omega_{1, n} + \frac{\Omega_{5, n}(\Omega_{5, n} - 1)}{2}$, counting the $\binom{\Omega_{5, n}}{2}$ pairwise generators $(t_i t_j, 1)$ rather than the $\mathbb{F}_2$-dimension $\Omega_{5, n} - 1$ of the even-cardinality subspace they span. See `## Formalization Notes` below for details and the formal counterexample at $n = 2405 = 5 \cdot 13 \cdot 37$.
3. **Even $n$ with $n^2 + 1 = q$ ($q$ prime) (Theorem 1.2)**:
   $|S^{(2)}(E_n/\mathbb{Q})| = 2^{2 + (\Omega_{1, n} + \Omega_{5, n})}$, i.e., $s^{(2)}(E_n/\mathbb{Q}) = \Omega_{1, n} + \Omega_{5, n}$.

## Formalization Notes

1. **Theorem 1.1[b] (`main.tex:146`, `main.tex:232`, `arXiv:2301.08099v1`)**:
   For a squarefree odd integer $n$ with $n^2 + 1 = 2q$ ($q$ prime) and $\Omega_{5, n} \ne 0$, Theorem 1.1[b] states the $2$-Selmer rank as $\Omega_{1, n} + \frac{\Omega_{5, n}(\Omega_{5, n} - 1)}{2}$, counting the $\binom{\Omega_{5, n}}{2}$ unordered pairs $\{t_i, t_j\}$ of distinct prime factors $t_i \equiv 5 \pmod 8$ of $n$. Because the elements $(t_i t_j, 1)$ satisfy multiplicative relations $(t_1 t_2, 1) \cdot (t_2 t_3, 1) = (t_1 t_3, 1)$ in $\mathbb{Q}^\times / (\mathbb{Q}^\times)^2$ once $\Omega_{5, n} \ge 3$, they span the $\mathbb{F}_2$-subspace of squarefree products of an even number of primes $t \mid n$ with $t \equiv 5 \pmod 8$, which has $\mathbb{F}_2$-dimension $\Omega_{5, n} - 1$ rather than $\binom{\Omega_{5, n}}{2}$. The two formulas agree when $\Omega_{5, n} \in \{1, 2\}$ (covering all odd rows of Table 1) and diverge starting at $\Omega_{5, n} = 3$. At $n = 2405 = 5 \cdot 13 \cdot 37$ ($q = 2892013$ prime, $\Omega_{1, 2405} = 0$, $\Omega_{5, 2405} = 3$), the true $2$-Selmer rank is $2$ ($|S^{(2)}(E_{2405}/\mathbb{Q})| = 16$) rather than $3$ ($32$). This is proved under standard Lean axioms in `Papers.arxiv_2301_08099.theorem_1_1_b_counterexample_2405`, `Papers.arxiv_2301_08099.theorem_1_1_b_false`, and `Papers.arxiv_2301_08099.theorem_1_1_b_quotient_false`, alongside the sharp repaired statements `Papers.arxiv_2301_08099.card_heronianSelmerGroup_odd_of_omega5_ne_zero`, `Papers.arxiv_2301_08099.heronianSelmerQuotientEquivOddOfOmega5NeZero`, `Papers.arxiv_2301_08099.heronianSelmerGroupEquivOddOfOmega5NeZero`, and `Papers.arxiv_2301_08099.heronianSelmerGroup_closure_odd_of_omega5_ne_zero`.
2. **Table 1, Row 16 (`main.tex:277`, `arXiv:2301.08099v1`)**:
   For $n = 2 \cdot 3 \cdot 5 \cdot 7 \cdot 37 = 7770$, Table 1 prints $q = 7452901$ (repeated from Row 15, where $2730^2 + 1 = 7452901$). In fact $7770^2 + 1 = 60372901 \ne 7452901$, and $60372901$ is prime (`Papers.arxiv_2301_08099.table1_row16_q_disproof`). With $q = 60372901$, the listed $2$-Selmer rank $2$ and generators $(5, 1), (37, 1)$ hold (`Papers.arxiv_2301_08099.table1_row16_n7770`).
3. **Table 1, Row 18 (`main.tex:281`, `arXiv:2301.08099v1`)**:
   For $n = 17 \cdot 73 = 1241$ with $q = 770041$, Table 1 lists the third generator as $(1, 77041)$ (missing a zero). The prime $77041$ does not divide $2 \cdot 1241 \cdot 770041$, so $(1, 77041) \notin S^{(2)}(E_{1241}/\mathbb{Q})$, whereas $(1, 770041) \in S^{(2)}(E_{1241}/\mathbb{Q})$ (`Papers.arxiv_2301_08099.table1_row18_generator_disproof`). With $(1, 770041)$, the listed $2$-Selmer rank $3$ and generators $(17, 1), (73, 1), (1, 770041)$ hold (`Papers.arxiv_2301_08099.table1_row18_n1241`).

## Section-to-Module Mapping

| Paper Section / Result | Source Reference (`main.tex`) | Lean Module | Key Declarations |
| :--- | :--- | :--- | :--- |
| General & specialized Heronian curves $E, E_n$, counters $\Omega_{k, n}$ | Sec. 1, lines 141–142 | `Papers/arxiv_2301_08099/HeronianCurve.lean`, `Examples.lean` | `generalHeronianCurve`, `heronianCurve`, `isElliptic_heronianCurve`, `isElliptic_generalHeronianCurve`, `primeModEightCount` |
| Rational $2$-torsion image, $2$-Selmer group, & normalized pairs (Assumptions 1–2) | Sec. 2, lines 155–168 | `Papers/arxiv_2301_08099/HeronianCurve.lean` | `heronianTorsionSubgroup`, `map_torsion_heronianCurve_eq`, `card_heronianTorsionSubgroup`, `heronianSelmerGroup`, `IsNormalizedPair`, `existsUnique_normalizedPair_coset` |
| Lemma 2.1: joint $l$-adic denominator valuation dichotomy | Sec. 2, lines 160–165 | `Papers/arxiv_2301_08099/HeronianCurve.lean`, `Examples.lean` | `homogSol_padic_val_cases`, `homogSol_padic_val_cases_witness_nonneg`, `homogSol_padic_val_cases_witness_neg` |
| $p$-adic square lifting, norm obstructions, & Legendre reciprocity helpers | Sec. 2–3, lines 169–227 | `Papers/arxiv_2301_08099/PadicTools.lean` | `isSquare_padic_two_of_intCast_mod_eight`, `isSquare_padic_of_odd_prime_intCast`, `homogSol_dvd_iff_of_one_lt_norm`, `homogSol_not_both_dvd_of_dvd_n`, `isSquare_zmod_q_iff_even_five_count` |
| Lemma 2.2: congruence & Legendre bounds for odd $n$ | Sec. 2, lines 169–184 | `Papers/arxiv_2301_08099/SelmerBounds.lean` | `selmer_odd_bounds`, `one_q_notMem_selmerGroup₂` |
| Lemma 2.3: congruence bounds for even $n$ | Sec. 2, lines 185–193 | `Papers/arxiv_2301_08099/SelmerBounds.lean` | `selmer_even_bounds` |
| Lemma 3.1: $(p, 1) \in S^{(2)}(E_n/\mathbb{Q})$ ($p \equiv 1 \pmod 8$) | Sec. 3, lines 199–207 | `Papers/arxiv_2301_08099/LocalSolvability.lean` | `prime_one_mod_eight_mem_selmerGroup₂` |
| Lemma 3.2: $(p_1 p_2, 1) \in S^{(2)}(E_n/\mathbb{Q})$ ($p_i \equiv 5 \pmod 8$) | Sec. 3, lines 208–211 | `Papers/arxiv_2301_08099/LocalSolvability.lean` | `prime_mul_five_mod_eight_mem_selmerGroup₂` |
| Lemma 3.3: $(p, 1) \in S^{(2)}(E_n/\mathbb{Q})$ for even $n$ | Sec. 3, lines 212–218 | `Papers/arxiv_2301_08099/LocalSolvability.lean` | `even_prime_mem_selmerGroup₂` |
| Lemma 3.4: $(1, q) \in S^{(2)}(E_n/\mathbb{Q})$ when $\Omega_{5, n} = 0$ | Sec. 3, lines 219–227 | `Papers/arxiv_2301_08099/LocalSolvability.lean` | `one_q_mem_selmerGroup₂` |
| Theorem 1.1[a]: $2$-Selmer rank, isomorphism, & generators ($\Omega_{5, n} = 0$) | Sec. 1 & 4, lines 145, 230–231 | `Papers/arxiv_2301_08099/MainTheorems.lean` | `card_heronianSelmerGroup_odd_of_omega5_eq_zero`, `heronianSelmerQuotientEquivOddOfOmega5EqZero`, `heronianSelmerGroupEquivOddOfOmega5EqZero`, `heronianSelmerGroup_closure_odd_of_omega5_eq_zero` |
| Theorem 1.1[b]: sharp $2$-Selmer rank, isomorphism, generators, & $n = 2405$ refutation | Sec. 1 & 4, lines 146, 232 | `Papers/arxiv_2301_08099/MainTheorems.lean` | `card_heronianSelmerGroup_odd_of_omega5_ne_zero`, `heronianSelmerQuotientEquivOddOfOmega5NeZero`, `heronianSelmerGroup_closure_odd_of_omega5_ne_zero`, `theorem_1_1_b_counterexample_2405`, `theorem_1_1_b_false`, `theorem_1_1_b_quotient_false` |
| Theorem 1.2: $2$-Selmer rank, isomorphism, & generators for even $n$ | Sec. 1 & 4, lines 149–151, 235–236 | `Papers/arxiv_2301_08099/MainTheorems.lean` | `card_heronianSelmerGroup_even`, `heronianSelmerQuotientEquivEven`, `heronianSelmerGroupEquivEven`, `heronianSelmerGroup_closure_even` |
| Table 1 examples (all $20$ rows) & Row 16 / Row 18 corrections | Sec. 4, lines 238–289 | `Papers/arxiv_2301_08099/Examples.lean` | `table1_row1_n15`–`table1_row20_n2210`, `table1_row16_q_disproof`, `table1_row18_generator_disproof` |

## Source & Attribution

- **Title**: *Heronian elliptic curves and the size of the $2$-Selmer group*
- **Authors**: Debopam Chakraborty, Vinodkumar Ghale
- **Source**: `arXiv:2301.08099v1` (<https://arxiv.org/abs/2301.08099>, submitted 2023-01-19)
- **Copyright**: Copyright © 2023 Debopam Chakraborty and Vinodkumar Ghale (retained by the authors under the source license).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>; full legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>), the original work and this adapted formalization are provided "as-is" without representations or warranties of any kind.
- **Modification Notice**: The Lean 4 files in `Papers/arxiv_2301_08099/` and `Papers/arxiv_2301_08099/`, as well as `Papers/arxiv_2301_08099/README.md`, are an AI-generated Lean 4 formalization adapted from `arXiv:2301.08099v1`.
- **Non-Endorsement**: Neither the original authors nor arXiv endorse this formalization or its modifications.
