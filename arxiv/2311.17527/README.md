# On $(n, \sigma)$-Equivalence Relation Between Skew Constacyclic Codes

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the preprint `arXiv:2311.17527v2` in `Papers.arxiv_2311_17527`.

## Formalization Notes

The notes below record mathematical statement discrepancies encountered while formalizing
Hassan Ou-azzou, Mustapha Najmeddine, and Nuh Aydin,
*"On $(n,\sigma)-$equivalence relation between skew constacyclic codes"*,
`arXiv:2311.17527v2` (`main.tex`), together with the
corresponding formal counterexamples and amended statements in
`Papers.arxiv_2311_17527`.

---

### 1. Theorem 4 (Item 2) and Corollary 1: Algebraic Structure of $\mathbb{F}_q[x, \sigma] / \langle x^n - \mu \rangle$

- **Source location**: `main.tex`, Theorem 4, Item 2
  (lines 318–328), proof of `(1) => (2)` (lines 339–393), Corollary 1 (lines 425–434), and
  Corollary 2 (lines 441–443).
- **Note**: As noted in Section 1 of `arXiv:2311.17527v2` (line 131), the principal left
  ideal $\langle x^n - \mu \rangle = \mathbb{F}_q[x, \sigma](x^n - \mu)$ is in general not a
  two-sided ideal of $\mathbb{F}_q[x, \sigma]$, so the left-module quotient
  $\mathbb{F}_q[x, \sigma] / \langle x^n - \mu \rangle$ does not inherit an associative ring or
  $\mathbb{F}_q$-algebra structure. In the proof of Theorem 4 (`main.tex`, lines 343–391), two
  representatives of degree $< n$ are multiplied in $\mathbb{F}_q[x, \sigma]$ and reduced via
  $x^{j+n} \equiv \sigma^j(\mu) x^j \pmod{x^n - \mu}$, and $\varphi_\alpha : f(x) \mapsto f(\alpha x)$
  is described as an "$\mathbb{F}_q$-algebra isometry". However, this remainder product on
  $\mathbb{F}_q[x, \sigma] / \langle x^n - \mu \rangle$ is non-associative in general: over
  $\mathbb{F}_4$ with Frobenius $\sigma(a) = a^2$, length $n = 2$, and $\mu = \omega \in \mathbb{F}_4 \setminus \mathbb{F}_2$,
  $$((x \star_\mu x) \star_\mu x) = \omega x \neq \omega^2 x = (x \star_\mu (x \star_\mu x)).$$
- **Counterexample**: `Papers.arxiv_2311_17527.exists_not_assoc_skewQuotRemMul_gf4`
  (`Papers/arxiv-2311.17527/SkewEquivalence.lean`).
- **Formalization**: On the left-module quotients `SkewQuot F σ n μ`, the scaling map
  `skewQuotScaleMap` is formalized as an $F$-linear Hamming-weight isometry that intertwines the
  left `SkewPoly F σ`-module action via `skewPolyScaleAlgEquiv σ α` and preserves the degree-$< n$
  remainder product `skewQuotRemMul` (`isSkewNEquiv_tfae`, `cor2_isSkewNEquiv_of_coprime`). In
  addition, on the two-sided quotient rings
  `SkewPoly F σ ⧸ TwoSidedIdeal.span {X ^ n - C (μ : F)}`, variable scaling induces a unital ring
  isomorphism `twoSidedQuotientScaleRingEquiv`.

---

### 2. Proposition 3: Exponent $d = \gcd([n]_s, q - 1)$ Instead of $(q - 1) / \gcd([n]_s, q - 1)$

- **Source location**: `main.tex`, unlabelled Proposition 3
  and its proof (lines 452–460).
- **Note**: Proposition 3 sets $d = \gcd([n]_s, q - 1)$ and states that whenever
  $\lambda \in \mathbb{F}_q^\times$ satisfies $\lambda^d = 1$, all skew $(\sigma, \lambda)$-constacyclic
  codes of length $n$ over $\mathbb{F}_q$ are equivalent to skew $\sigma$-cyclic codes, citing
  Item (5) of Theorem 4 at $\mu = 1$. In Theorem 4(5) (line 333), the exponent is
  $d' = \frac{q - 1}{\gcd([n]_s, q - 1)}$ rather than $\gcd([n]_s, q - 1)$.
  1. Over $\mathbb{F}_4$ ($q = 4$, $p = 2$, $s = 1$, $\sigma(a) = a^2$) at length $n = 2$,
     $d = \gcd([2]_1, 3) = 3$, and a primitive element $\lambda = \omega \in \mathbb{F}_4^\times$
     satisfies $\lambda^3 = 1$, whereas $N_2(\alpha) = \alpha^3 = 1$ for all
     $\alpha \in \mathbb{F}_4^\times$ so $\lambda \not\sim_{2, \sigma} 1$.
  2. Over $\mathbb{F}_3$ ($q = 3$, $p = 3$, $s = 0$, $\sigma = \mathrm{id}$) at length $n = 4$,
     $d = \gcd([4]_0, 2) = \gcd(4, 2) = 2$ and $\lambda = -1$ satisfies $\lambda^2 = 1$; the
     ternary tetracode (`TauCeti.tetracode`) is a skew $(\mathrm{id}, -1)$-constacyclic code of
     length $4$ and dimension $2$ with minimum Hamming weight $3$, whereas every $2$-dimensional
     cyclic code of length $4$ over $\mathbb{F}_3$ has minimum Hamming weight at most $2$, so the
     tetracode is not monomially equivalent to any skew $\mathrm{id}$-cyclic code of length $4$.
- **Counterexamples**: `Papers.arxiv_2311_17527.not_prop3_param_gf4` and
  `Papers.arxiv_2311_17527.not_prop3_code_tetracode`
  (`Papers/arxiv-2311.17527/SkewEquivalence.lean`).
- **Formalization**: Replacing $d$ by $d' = (q - 1) / \gcd([n]_s, q - 1)$ yields both $\lambda \sim_{n, \sigma} 1$
  and monomial equivalence of every skew $(\sigma, \lambda)$-constacyclic code to a skew
  $\sigma$-cyclic code; proved in `repaired_prop3_isSkewNEquiv_one` and
  `repaired_prop3_equiv_skewCyclicCode` (`Papers/arxiv-2311.17527/SkewEquivalence.lean`).

---

### 3. Theorem 5 (Item 2): Uniqueness of Exponent $j$ for $\lambda \sim_{n, \sigma} \xi^j$ vs. Monomial Code Equivalence

- **Source location**: `main.tex`, Theorem 5, Item 2
  (lines 474–475) and its proof (lines 483–489).
- **Note**: For $q = 2^r$, Frobenius $\sigma(a) = a^2$, and $d = \gcd(n, r) \neq 1$,
  Theorem 5(2) states that for a $(\sigma, \lambda)$-constacyclic code $C$ of length $n$ over
  $\mathbb{F}_q$ there is a *unique* $0 \le j \le 2^d - 2$ such that $C$ is equivalent to a skew
  $(\sigma, \xi^j)$-constacyclic code. The proof (lines 483–488) actually establishes that there is
  a unique $0 \le j \le 2^d - 2$ such that $\lambda \in \xi^j \langle N_n(\xi) \rangle$, i.e.,
  $\lambda \sim_{n, \sigma} \xi^j$ (from which Corollary 1 gives monomial equivalence of $C$ to a
  skew $(\sigma, \xi^j)$-constacyclic code). Monomial equivalence of a specific code $C$ does not
  determine $j$ uniquely: over $\mathbb{F}_4$ ($r = 2$) at length $n = 4$ ($d = \gcd(4, 2) = 2$,
  $2^d - 2 = 2$), the proper non-zero $2$-dimensional skew $(\sigma, 1)$-constacyclic code
  $C = \{(a, b, a, b) : a, b \in \mathbb{F}_4\}$ is mapped by the diagonal monomial transformation
  $\mathrm{diag}(1, 1, \mu, \mu^2)$ ($\mu = \xi^j$) onto a skew $(\sigma, \xi^j)$-constacyclic
  code for *every* $j \in \{0, 1, 2\}$.
- **Counterexample**: `Papers.arxiv_2311_17527.not_unique_monomialEquivalent_pow_gf4_fin4`
  (`Papers/arxiv-2311.17527/BinarySkewCodes.lean`).
- **Formalization**: Unique coset representation $\lambda \sim_{n, \sigma} \xi^j$ ($0 \le j < 2^{\gcd(n, r)} - 1$)
  and the resulting monomial code equivalence are proved in `thm5_existsUnique_pow_isSkewNEquiv`
  and `thm5_exists_monomialEquivalent_pow` (`Papers/arxiv-2311.17527/BinarySkewCodes.lean`).

---

### 4. Corollary 4: Omitted Coprimality Hypothesis $\gcd(n, k) = 1$

- **Source location**: `main.tex`, Corollary 4 and its
  proof (lines 496–502).
- **Note**: For $q = 2^{2k}$ and Frobenius $\sigma(a) = a^2$, Corollary 4 states that all
  skew $(\sigma, \lambda)$-constacyclic codes of odd length $n$ over $\mathbb{F}_q$ are equivalent
  to cyclic codes of length $n$. In the proof (line 501), oddness of $n$ is used to assert
  $\gcd(n, 2k) = 1$ (alongside a typographical $\gcd([n]_1, 2k)$ for $\gcd([n]_1, 2^{2k} - 1)$),
  which holds only when $\gcd(n, k) = 1$. When $k = 7$ ($q = 2^{14}$) and $n = 7$ (odd, with
  $\gcd(7, 14) = 7$), $x^7 - 1 \in \mathbb{F}_{2^{14}}[x, \sigma]$ admits two distinct linear right
  factors $x - 1$ and $x - \alpha$ ($\alpha = \xi^{129} \neq 1$, $\alpha^{127} = 1$) whose least
  common left multiple has degree $2$, producing a $5$-dimensional skew $(\sigma, 1)$-constacyclic
  code of length $7$. Meanwhile, over $\mathbb{F}_{2^{14}}$,
  $x^7 - 1 = (x - 1)(x^3 + x + 1)(x^3 + x^2 + 1)$ splits into factors of degrees $1, 3, 3$ in
  $\mathbb{F}_{2^{14}}[x]$ (since $\gcd(7, 2^{14} - 1) = 1$), so no cyclic code of length $7$ over
  $\mathbb{F}_{2^{14}}$ has dimension $5$.
- **Counterexample**: `Papers.arxiv_2311_17527.not_cor4_unrepaired_gf_two_fourteen`
  (`Papers/arxiv-2311.17527/BinarySkewCodes.lean`).
- **Formalization**: Adding `Nat.Coprime n k` ensures $\gcd(n, 2k) = 1$ for odd $n$, so every skew
  $(\sigma, \lambda)$-constacyclic code of length $n$ over $\mathbb{F}_{2^{2k}}$ is monomially
  equivalent to a cyclic code; proved in `repaired_cor4_equiv_cyclicCode_of_odd_of_coprime`
  (`Papers/arxiv-2311.17527/BinarySkewCodes.lean`), from which Corollary 5 ($k = 1$,
  $\mathbb{F}_4$) follows unconditionally for all odd $n$ (`cor5_equiv_cyclicCode_of_odd_gf4`).

## Source & Attribution

- **Title**: *On $(n,\sigma)-$equivalence relation between skew constacyclic codes*
- **Author(s)**: Hassan Ou-azzou, Mustapha Najmeddine, Nuh Aydin
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.17527 (`arXiv:2311.17527v2`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, remark, proposition, theorem, corollary, and worked example in Sections 2–5 of
`arXiv:2311.17527v2` is formalized in `Papers.arxiv_2311_17527` on shared `Mathlib`, `TauCeti`,
and `PaperLib` algebraic and coding-theoretic carriers (`TauCeti.LinearCode`,
`TauCeti.IsConstacyclicCode`, `TauCeti.IsCyclicCode`, `TauCeti.IsQuasiTwistedCode`,
`TauCeti.IsMonomialEquivalent`, `TauCeti.OreExtension`, `TwoSidedIdeal`, and `GaloisField`).

- **Statement discrepancies**: Four statement discrepancies in `arXiv:2311.17527v2` — the
  left-module vs. associative-algebra structure on $\mathbb{F}_q[x, \sigma] / \langle x^n - \mu \rangle$
  in Theorem 4(2) and Corollary 1, the exponent $(q - 1) / \gcd([n]_s, q - 1)$ in Proposition 3,
  parameter vs. monomial-equivalence uniqueness in Theorem 5(2), and the coprimality hypothesis
  $\gcd(n, k) = 1$ in Corollary 4 — are documented with formal counterexamples and repaired
  theorems in `## Formalization Notes`. In Example 2 over $\mathbb{F}_8$, the identity
  $\gcd([n]_2, 7) = 2^{\gcd(n, 3)} - 1$ (checked computationally up to $n = 10^8$ in the preprint)
  is proved algebraically for all $n \in \mathbb{N}$.

## Module Map

| Module | Source Coverage | Key Contents |
|:--- |:--- |:--- |
| `Papers/arxiv-2311.17527/SkewShift.lean` | Sec. 2 (Def. 1, Rem. 1, Def. 3, Rem. 2, Thms. 2–3) | $(\sigma, \lambda)$-constacyclic shift, semilinearity, monomial matrix equivalence, parameter invariance, quasi-twisted and constacyclic reductions |
| `Papers/arxiv-2311.17527/SkewPolynomials.lean` | Sec. 2 (Prop. 1, Def. 2, eqs. (1)–(3)) | Skew polynomial ring `SkewPoly F σ`, Ore's commutativity/center/two-sided ideal/Euclidean division theorems, Lam–Leroy norms $N_i(\alpha)$, $q$-brackets $[i]_s$, right evaluation, scaling automorphism |
| `Papers/arxiv-2311.17527/CodeStructure.lean` | Sec. 2 (Thm. 1, eq. (4)) | Left-submodule characterization, unique monic right-divisor generator polynomial of least degree, basis, dimension $n - \deg(g)$, generator matrix, divisor bijection |
| `Papers/arxiv-2311.17527/SkewEquivalence.lean` | Sec. 3 (Def. 4, Prop. 2, Thm. 4, Cor. 1, Rem. 3, Cors. 2–3, Prop. 3) | $(n, \sigma)$-equivalence setoid, five-way characterization, class count $\gcd([n]_s, q - 1)$, quotient scaling isometry and two-sided ring isomorphism, code equivalences, repaired Prop. 3 and counterexamples |
| `Papers/arxiv-2311.17527/BinarySkewCodes.lean` | Sec. 4 (Thm. 5, Cor. 4, Cor. 5) | Frobenius order $r$ on $\mathbb{F}_{2^r}$, class count $2^{\gcd(n, r)} - 1$, cyclic reduction for $\gcd(n, r) = 1$, unique $\xi^j$ coset representative, repaired Cor. 4, Cor. 5, and counterexamples |
| `Papers/arxiv-2311.17527/Examples.lean` | Sec. 2 (Frobenius generation) & Sec. 5 (Examples 1–2) | Cyclic generation of $\mathrm{Aut}(\mathbb{F}_{p^r})$ by $\theta(a) = a^p$, classifications over $\mathbb{F}_4$ and $\mathbb{F}_8$ ($\theta$ and $\theta^2$), and concrete length-3 non-vacuity code over $\mathbb{F}_4$ |
| `Papers/arxiv_2311_17527/` | Umbrella | Re-exports all six modules of `Papers.arxiv_2311_17527` |
