# A Continued Fraction-Hyperbola Based Attack on the RSA Cryptosystem

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gilda Rech Bansimba, Regis Freguin Babindamana, and Basile Guy R. Bossoto,
*"A Continued Fraction-Hyperbola based Attack on RSA cryptosystem"* (`arXiv:2304.03957v2`).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing the compiled source
`Attack_Hyperbola_RSA.tex` of `arXiv:2304.03957v2` (*"A Continued Fraction-Hyperbola based Attack
on RSA cryptosystem"* by Gilda Rech Bansimba, Regis Freguin Babindamana, and Basile Guy R. Bossoto),
along with the corresponding Lean 4 counterexamples and amended statements under standard Lean
axioms.

1. **Polynomial coordinate expansions of $P_1$, $P_2$, and $P_3$ (`Attack_Hyperbola_RSA.tex`,
   Section 1, Theorem 1.3(5), lines 182–184 and 258)**:
   - For $P_1$, line 182 displays the ordinate $4\alpha_2^2 - 4\alpha_3^2 + 4\alpha_2 - 4\alpha_3 =
     p^2 - q^2$. Under the ordering $2 < p < q$ ($\alpha_2 < \alpha_3$, consistent with Theorem
     1.3(7) on line 208 and Table 1 on lines 328–350), $p^2 - q^2 < 0$, so the resulting pair lies
     outside $\mathcal{B}_n(x, y)|_{x \ge 4n}$ (giving $(64, -16)$ at $n = 15 = 3 \times 5$).
     Moreover, for *any* distinct odd primes $p \neq q$ regardless of factor ordering, the ratio
     $(p + q)^2 / (p^2 - q^2) = -(\alpha_3 + \alpha_2 + 1) / (\alpha_3 - \alpha_2)$ has the
     opposite sign from Theorem 1.3(2) (line 169) and Theorem 1.3(4) (line 176). See
     `rsaPoint1_verbatim_snd_lt_zero_and_not_mem`, `pointRatio_rsaPoint1_verbatim_ne_alpha`, and
     the repaired expansion `rsaPoint1_eq_alpha_poly` with ordinate
     $4\alpha_3^2 - 4\alpha_2^2 + 4\alpha_3 - 4\alpha_2 = q^2 - p^2 > 0$.
   - For $P_2$ and $P_3$, with $2\alpha_2 + 1 = p$ and $2\alpha_3 + 1 = q$ (Theorem 1.3(3), line
     170), the polynomials displayed on lines 183 and 184 transpose $P_2 = (q(p + 1)^2, q(p^2 - 1))$
     and $P_3 = (p(q + 1)^2, p(q^2 - 1))$ relative to $\langle X_{\alpha_2}, P_2 \rangle = 0$ and
     $\langle X_{\alpha_3}, P_3 \rangle = 0$ (Theorem 1.3(1), line 168); at $n = 15 = 3 \times 5$,
     the inner product of $X_{\alpha_2}$ with the line-183 pair evaluates to $36 \neq 0$. See
     `rsaPoint2_verbatim_dotProd_ne_zero` and the repaired expansions `rsaPoint2_eq_alpha_poly` and
     `rsaPoint3_eq_alpha_poly` in `HyperbolaSystem.lean`.

2. **Omitted cubic term $+ 4\alpha_2^3$ in the $(\alpha_2, \alpha_3)$ abscissa equation
   (`Attack_Hyperbola_RSA.tex`, Section 1, Theorem 1.3(6)(b), lines 193 and 281)**:
   - Inside the outer factor of $4$, the expanded degree-six polynomial in $(\alpha_2, \alpha_3)$
     includes $+ 4\alpha_3^3$ while omitting the symmetric term $+ 4\alpha_2^3$, falling strictly
     short of $n(n + 1)^2$ by $16\alpha_2^3 > 0$ for every RSA modulus ($3824 \neq 3840$ at
     $n = 15 = 3 \times 5$). By contrast, the symmetric system in $(P, S) = (\alpha_2\alpha_3,
     \alpha_2 + \alpha_3)$ on lines 203 and 290 retains $+ 4S^3$ and holds verbatim. See
     `rsaAlpha_system_b_verbatim_lt`, `rsaAlpha_system_b_verbatim_fifteen`, the amended identity
     `rsaAlpha_system_b_repaired`, and the verbatim $(P, S)$ systems `rsaSym_system_int` and
     `rsaSym_system_rat` in `HyperbolaSystem.lean`.

3. **Boundary case $q = 5$ and digit-count range in the Section 2.2 discussion
   (`Attack_Hyperbola_RSA.tex`, Section 2.2, lines 447 and 463–464)**:
   - Line 447 writes $0 < 1/\alpha_{j3} < 0.5$, whereas at the smallest ordered RSA modulus
     $n = 15 = 3 \times 5$ ($q = 5$, $\alpha_{j3} = 2$) one has $1/\alpha_{j3} = 1/2$, as listed
     in the first column of Table 2 (`\label{table:alphaj3}`, line 456). Across all ordered RSA
     moduli, $0 < 1/\alpha_{j3} \le 1/2$, with strict inequality if and only if $q > 5$
     (`inv_pointRatioDen_rsaPoint3_bounds` and `rsa15_convergent_benchmark`).
   - Lines 463–464 state that if $\alpha_{j4}$ has $k$ base-$10$ digits then $\alpha_{j3}$ has
     $\lfloor k / 2 \rfloor + 1$ base-$10$ digits. For the Table 1 modulus $n = 35 = 5 \times 7$,
     $\alpha_{j4} = 17$ has $k = 2$ digits while $\alpha_{j3} = 3$ has $1 \neq \lfloor 2/2 \rfloor +
     1 = 2$ digits (`digits_length_pointRatioDen_rsaPoint3_35_ne`). Across all ordered RSA moduli,
     the base-$10$ digit count $d_3$ of $\alpha_{j3}$ satisfies $\lfloor k / 2 \rfloor \le d_3 \le k$,
     with $d_3 = \lfloor k / 2 \rfloor + 1$ if and only if
     $10^{\lfloor k / 2 \rfloor} \le \alpha_{j3} < 10^{\lfloor k / 2 \rfloor + 1}$
     (`digits_length_pointRatioDen_rsaPoint3_bounds` in `ContinuedFractionAttack.lean`).

4. **Unreduced factor-pair and Euler-totient expressions in Algorithm 1
   (`Attack_Hyperbola_RSA.tex`, Section 2.3, Algorithm 1 `\label{attack}`, lines 484 and 492)**:
   - When a convergent $c = \alpha'_{i3} / \alpha'_{j3}$ satisfies
     $g = \gcd(n, \alpha'_{i3} + \alpha'_{j3}) \notin \{1, n\}$, line 484 returns
     $(\alpha'_{i3} + \alpha'_{j3}, g)$ and line 492 sets
     $\psi = (\alpha'_{i3} + \alpha'_{j3} - 1)(g - 1)$. On the Table 3 benchmark
     $n = 14893 = 53 \times 281$ ($c = 141/140$, line 511), $\alpha'_{i3} + \alpha'_{j3} = 281 = g$,
     so the unreduced expressions return $(281, 281)$ (omitting $53$) and
     $\psi = 78400 \neq 14560 = \varphi(14893)$ (`example_14893_verbatim_discrepancy`). On the
     second Table 3 benchmark $n = 439007603 = 13931 \times 31513$ ($c = 122935301/122932918$,
     line 512), $\alpha'_{i3} + \alpha'_{j3} = 245868219 = 17649 \times 13931$ does not divide $n$
     and $\psi \neq \varphi(n)$ (`example_439007603_verbatim_discrepancy`). Replacing the factor
     pair by $(n / g, g)$ and the totient formula by $(n / g - 1)(g - 1)$ recovers $\{p, q\}$,
     $\varphi(n)$, and a valid RSA private exponent $d$ (`repairedFactors_correct`,
     `attackStep2RecoverKey_mem`, and `attackStep1Repaired_decrypt_encrypt` in
     `AttackAlgorithm.lean`).

5. **Dependence of the convergent-count bound on the search parameter $b = 10^y$
   (`Attack_Hyperbola_RSA.tex`, Section 2.3, Proposition 2.6 `\label{complexity}`, lines 530–540)**:
   - Line 536 states that $\alpha_{i4}/\alpha_{j4} + \delta$ has $\mathcal{O}(\log \alpha_{j4})$
     convergents without restricting $b = 10^y$ relative to $\alpha_{j4}$ (and omits $\log$ in an
     intermediate inline expression $\mathcal{O}(\alpha_{i3} + \alpha_{j3})$ before using
     $\log(\alpha_{i3} + \alpha_{j3})$ in the product on the same line). Because the denominator of
     $\delta(n, i)$ scales with $10^{\lfloor k / 2 \rfloor + 1 + d(i)}$, for the fixed RSA modulus
     $n = 14893 = 53 \times 281$ ($\alpha_{j4} = 7446$) and every threshold $M \in \mathbb{N}$ there
     exist $y \ge 2$ and $1 \le i \le 10^y$ with $\delta(14893, i) > 0$ such that
     $\alpha_{i4}/\alpha_{j4} + \delta(14893, i)$ has strictly more than $M$ convergents
     (`unbounded_convergents_of_fixed_modulus_14893` and
     `exists_isRSAModulus_unbounded_convergents`). Unconditionally for all $b \ge 1$, the total
     Euclidean step count is bounded by
     $C \cdot b (\log \alpha_{j4} + \log(b + 2)) \log(\alpha_{i3} + \alpha_{j3})$
     (`attackTotalSteps_le_unconditional`), specializing to
     $\mathcal{O}(b \log \alpha_{j4} \log(\alpha_{i3} + \alpha_{j3}))$ in every polynomial search
     regime $b \le \alpha_{j4}^M$ (`attackTotalSteps_le_of_poly_bound` and
     `attackTotalSteps_isBigO_poly_bound` in `AlgorithmComplexity.lean`).

## Source & Attribution

- **Title**: *A Continued Fraction-Hyperbola based Attack on RSA cryptosystem*
- **Author(s)**: Gilda Rech Bansimba, Regis Freguin Babindamana, Basile Guy R. Bossoto
- **Copyright**: Copyright © 2023 Gilda Rech Bansimba, Regis Freguin Babindamana, Basile Guy R. Bossoto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03957 (`arXiv:2304.03957v2`); arXiv cs.CR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All mathematical definitions, theorems, lemmas, propositions, conjectures, algorithms, remarks, and
worked examples in `arXiv:2304.03957v2` (`Attack_Hyperbola_RSA.tex`) are formalized in Lean 4 under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or
unproved hypotheses:

- **Hyperbola lattice geometry and divisor structure**: exact bijection between the upper branch
  $\mathcal{B}_n(x, y)|_{x \ge 4n}$ of $y^2 = x^2 - 4nx$ and divisors $d \mid n^2$ with $d \le n$,
  prime-square enumeration of cardinality $3$, and five-point enumeration
  $\{P_0, P_1, P_2, P_3, P_4\}$ for ordered RSA moduli $n = pq$ ($2 < p < q$).
- **Algebraic identities and Conjecture 1.4**: orthogonality $\langle X_{\alpha_i}, P_i \rangle = 0$
  for $i \in \{0, 2, 3, 4\}$, hyperbola chord addition $P_2 + P_3 = P_4$, polynomial systems in
  $(\alpha_2, \alpha_3)$ and $(P, S) = (\alpha_2\alpha_3, \alpha_2 + \alpha_3)$, slope/ratio
  monotonicity, divisor parametrization, and an unconditional proof of Conjecture 1.4
  ($\alpha_{i1} + \alpha_{j1} = \alpha_{i3} + \alpha_{j3} = q$ and
  $\alpha_{ik} + \alpha_{jk} \in \{p, q, n\}$ for all $k \in \{1, 2, 3, 4\}$). The empirical plots
  in Figure 1 (`alpha.png`, `other.png`) illustrate sample coordinate ratios; the underlying
  ordering and $1 + 1/\alpha_i$ decay laws are proved analytically in `HyperbolaSystem.lean`.
- **Continued-fraction perturbation and RSA key recovery**: Legendre's Diophantine approximation
  bound $|(\alpha_{i4}/\alpha_{j4} + \delta) - \alpha_{i3}/\alpha_{j3}| < 1 / (2\alpha_{j3}^2)$
  showing that $\alpha_{i3}/\alpha_{j3}$ is a convergent of $\alpha_{i4}/\alpha_{j4} + \delta$ for
  every $\delta \in \left((\alpha_{j4} - \alpha_{j3})/(\alpha_{j4}\alpha_{j3}),\,
  (1 + \alpha_{j4} - \alpha_{j3})/(\alpha_{j4}\alpha_{j3})\right]$, base-$10$ leading-zeros bounds
  for $1/\alpha_{j3}$, computable continued-fraction search and Bézout private-key recovery on
  `ZMod n`, stride-$M$ parallelization, and `Computability.euclidSteps` complexity bounds.

Statement discrepancies identified during formalization, together with genuine-carrier
counterexamples and adjusted formulations, are documented in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2304_03957/Defs.lean` — Hyperbola sets, $n^2$-divisor bijection, scaling
  homomorphisms, chord-addition law, RSA points $P_0, \dots, P_4$, reduced ratios, and RSA
  encryption/decryption inverse theorems on `ZMod n`.
- `Papers/arxiv_2304_03957/HyperbolaAlgebra.lean` — Theorem 1.1, Theorem 1.2, and Theorem 1.3
  items (1)–(4).
- `Papers/arxiv_2304_03957/HyperbolaSystem.lean` — Theorem 1.3 items (5)–(9), unconditional proof
  of Conjecture 1.4, and Table 1 benchmarks ($n = 15$ and $n = 14893$).
- `Papers/arxiv_2304_03957/ContinuedFractionAttack.lean` — Lemma 2.1, Theorem 2.2, Remark 2.3
  continuant recurrences, and Section 2.2 decimal leading-zero and digit-count bounds.
- `Papers/arxiv_2304_03957/AttackAlgorithm.lean` — Algorithm 1, end-to-end non-vacuity witness
  ($n = 669$), Example 2.4 benchmarks ($n = 14893$ and $n = 439007603$), and Remark 2.5 stride-$M$
  multi-processor partition.
- `Papers/arxiv_2304_03957/AlgorithmComplexity.lean` — Proposition 2.6 complexity analysis on
  `Computability.euclidSteps` and unbounded convergent-count witnesses for fixed moduli.
- `Papers/arxiv_2304_03957/` — Top-level umbrella module re-exporting all six modules.
