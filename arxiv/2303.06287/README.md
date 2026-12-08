# Singleton-Optimal LRCs and Perfect LRCs via Cyclic and Constacyclic Codes (`arXiv:2303.06287v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Singleton-Optimal LRCs and Perfect LRCs via Cyclic and Constacyclic Codes*
- **Author(s)**: Weijun Fang, Fang-Wei Fu, Bin Chen, Shu-Tao Xia
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2303.06287 (`arXiv:2303.06287v1`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of Weijun Fang, Fang-Wei Fu, Bin Chen, and
Shu-Tao Xia, *Singleton-Optimal LRCs and Perfect LRCs via Cyclic and Constacyclic Codes*
(`arXiv:2303.06287v1`, `main.tex`).

Every definition, bound, lemma, proposition, theorem, remark, and concrete example in the paper
is proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no
`sorry`s and no additional axioms or external megatheorems, built on canonical `Mathlib`,
`TauCeti`, and `PaperLib` carriers (`TauCeti.LinearCode`, `TauCeti.cyclicCodeOfGenPoly`,
`TauCeti.IsCyclicCode`, `TauCeti.IsConstacyclicCode`, `TauCeti.HasLocality`,
`TauCeti.HasBoundedLocality`, `TauCeti.IsSingletonOptimalLRC`, `TauCeti.HasDisjointRepairGroups`,
and `Polynomial.artinSchreier` / `ExpChar.frobeniusTrace`).

Five locally repairable discrepancies in the source preprint (the inline rate formula in
Section 1, Remark 2 at $b = 1$, Example 4, the odd-characteristic weight-$5$ candidate in the
proof of Theorem 4, and Example 5) are formally disproved and sharply repaired under standard Lean
axioms; see [Formalization Notes](#formalization-notes). Section 5 is a prose-only conclusion.

## Module Structure

All declarations live in `namespace Papers.arxiv_2303_06287` and are re-exported by the
umbrella module `Papers/arxiv_2303_06287/`:

| Module | Paper Section | Key Formalized Results |
| :--- | :--- | :--- |
| `Defs.lean` | Sections 1–2 | Singleton-type bound (Eq. (1): `singleton_type_bound_ceil`, `singleton_type_bound`), Definition 1 (`IsSingletonOptimalLRCAt`), repaired rate identity & counterexample (`singleton_optimal_rate_eq`, `exists_singletonOptimalLRCAt_rate_ne_unscaled`), monic reciprocal (`monicReciprocal`), Frobenius descent (`descendToBase`, `genPolyOfRoots`). |
| `HammingBound.lean` | Section 1 | Ambient-subspace sphere-packing bound (Eq. (2): `subspaceWeightBall`, `subspace_sphere_packing_bound`), Wang–Zhang–Lin Hamming-type bound (Eq. (3): `hammingBeta`, `hammingLRCBallVolume`, `card_subspaceWeightBall_disjointRepairDual`, `hamming_lrc_sphere_packing_bound`), distance-5/6 specialization (Eq. (4): `hammingLRCDistFiveSixDenom`, `hamming_lrc_bound_dist_five_or_six`), Definition 2 (`IsPerfectLRC`, `IsPerfectLRCAt`, `isPerfectLRCAt_dist_five_iff`, `isPerfectLRCAt_dist_six_iff`). |
| `ReciprocalDual.lean` | Section 2 | Lemma 1 (`natDegree_monicReciprocal_eq`, `card_support_monicReciprocal_eq`, `hammingNorm_polyToCodeword_monicReciprocal`, `dvd_iff_monicReciprocal_dvd`) and Lemma 2 (`euclideanDual_cyclicCodeOfGenPoly_constacyclic`, `isConstacyclicCode_inv_euclideanDual`). |
| `HartmannTzeng.lean` | Section 2 | Lemma 3 (`bch_bound_constacyclic`, `bch_bound_constacyclic_nat`) and Lemma 4 (`hartmannTzeng_bound_constacyclic`, `hartmannTzeng_bound_constacyclic_nat`) in full integer-exponent generality. |
| `ConstacyclicLocality.lean` | Section 2 | Proposition 1 (`HasSymbolLocality`, `symbolLocality_iff_exists_dual_codeword`, `coordLocality_iff_exists_dual_codeword`) and Proposition 2 (`hasBoundedLocality_constacyclic_of_zpow_roots`, `hasLocality_constacyclic_of_zpow_roots`, `hasDisjointRepairGroups_constacyclic_of_roots`). |
| `SingletonOptimalEven.lean` | Section 3.1 | Theorem 1 (`even_q_cyclic_singletonOptimalLRC`, `exists_even_q_cyclic_singletonOptimalLRC`), Example 1 (`example1_q_four_n_fifteen`), Proposition 3 (`odd_q_section3Code_hammingMinDist_eq_five`), and Example 2 (`example2_q_seven_n_twentyfour`, including the explicit generator polynomial over $\mathbb{F}_7$). |
| `SingletonOptimalOdd.lean` | Section 3.2 | Remark 2 repair, witness & `b = 1` disproof (`odd_q_two_pow_mul_cyclic_singletonOptimalLRC`, `exists_odd_q_two_pow_mul_cyclic_singletonOptimalLRC`, `remark2_b_eq_one_erratum`), Theorem 2 (`odd_q_mod_four_cyclic_singletonOptimalLRC`, `exists_odd_q_mod_four_cyclic_singletonOptimalLRC`), and Example 3 (`example3_q_thirteen_n_twentyone`, including the explicit generator polynomial over $\mathbb{F}_{13}$). |
| `CyclicPerfectLRC.lean` | Section 4.1 | Lemma 5 (`irreducible_artinSchreier_iff_frobeniusTrace_ne_zero`, `irreducible_artinSchreier_iff_algebraTrace_ne_zero`), Theorem 3 (`even_q_cyclic_perfectLRC`, `even_q_cyclic_perfectLRC_exists`), Example 4 errata disproofs (`example4_exponent_256_erratum`, `example4_primitiveElement_erratum`), and repaired Example 4 (`example4_q_eight_m_four`). |
| `ConstacyclicPerfectLRC.lean` | Section 4.2 | Theorem 4 (`constacyclic_perfectLRC`, `constacyclic_perfectLRC_exists`), odd-characteristic proof-step erratum disproof & witness (`constacyclic_paperWeightFivePoly_not_codeword_of_odd_char`, `exists_odd_char_constacyclic_erratum_witness`), and Example 5 disproofs & instantiations (`irreducible_example5MinPoly`, `example5_q_five_m_six_lambda_two`, `example5_unexpanded_product_erratum`, `example5_explicit_poly_not_three_constacyclic`, `example5_q_five_m_six`). |

## Main Theorems

- **Theorem 1**: `Papers.arxiv_2303_06287.even_q_cyclic_singletonOptimalLRC`
  (and existential witness `exists_even_q_cyclic_singletonOptimalLRC`) — for even $q$ with
  $3 \mid (q - 1)$ and $n = 3(q + 1)$, constructs a $q$-ary cyclic Singleton-optimal
  $(3(q + 1), 2q - 1, 6; 2)$-LRC with disjoint local repair groups.
- **Proposition 3**: `Papers.arxiv_2303_06287.odd_q_section3Code_hammingMinDist_eq_five`
  — shows that the same length-$3(q + 1)$ construction has minimum Hamming distance $5$ whenever
  $q$ is odd and $3 \mid (q - 1)$.
- **Theorem 2 & Remark 2**:
  `Papers.arxiv_2303_06287.odd_q_mod_four_cyclic_singletonOptimalLRC`,
  `Papers.arxiv_2303_06287.odd_q_two_pow_mul_cyclic_singletonOptimalLRC` (with existential
  witness `exists_odd_q_two_pow_mul_cyclic_singletonOptimalLRC` and `b = 1` disproof
  `remark2_b_eq_one_erratum`) — constructs $q$-ary cyclic Singleton-optimal $(3b, 2b - 3, 6; 2)$-LRCs
  when $3 \mid (q - 1)$ and $q + 1 = 2^a b$ ($b > 1$ odd), specializing to
  $(3(q + 1)/2, q - 2, 6; 2)$-LRCs for $q \equiv 1 \pmod 4$.
- **Theorem 3**: `Papers.arxiv_2303_06287.even_q_cyclic_perfectLRC` (and
  `even_q_cyclic_perfectLRC_exists`) — for even $q \ge 4$ with $3 \mid (q + 1)$ and even $m > 0$
  with $\gcd(m, q - 1) = 1$, constructs a $q$-ary cyclic $(n, \frac{2}{3}n - m, 5; 2)$-perfect
  LRC of length $n = \frac{q^m - 1}{q - 1}$.
- **Theorem 4**: `Papers.arxiv_2303_06287.constacyclic_perfectLRC` (and
  `constacyclic_perfectLRC_exists`) — for any $q > 2$ with $3 \mid (q + 1)$ and even $m > 0$,
  constructs a $q$-ary $\lambda$-constacyclic $(n, \frac{2}{3}n - m, 5; 2)$-perfect LRC of length
  $n = \frac{q^m - 1}{q - 1}$.

## Formalization Notes

1. **Section 1 (`main.tex:86`)**: Rate formula $\frac{k}{n} = \frac{r}{r + 1} - \frac{d - 2}{n}$
   misses the factor $\frac{r}{r + 1}$ on $\frac{d - 2}{n}$
   (`exists_singletonOptimalLRCAt_rate_ne_unscaled`, repaired by `singleton_optimal_rate_eq`).
2. **Section 3.2, Remark 2 (`main.tex:384-388`)**: Omits the sharp bound $1 < b$; fails for
   Mersenne prime powers $q = 2^a - 1$ such as $q = 7, a = 3, b = 1, n = 3$
   (`remark2_b_eq_one_erratum`, repaired by `odd_q_two_pow_mul_cyclic_singletonOptimalLRC`).
3. **Section 4.1, Example 4 (`main.tex:492-494`)**: Exponent $256 \neq 8^3 = 512$ and primitive
   element of $\mathbb{F}_{8^4}$ instead of primitive $585$-th root of unity
   (`example4_exponent_256_erratum`, `example4_primitiveElement_erratum`, repaired by
   `example4_q_eight_m_four`).
4. **Section 4.2, Theorem 4 proof (`main.tex:541-548`)**: Candidate weight-$5$ polynomial fails to
   vanish at $\theta\alpha$ in odd characteristic
   (`constacyclic_paperWeightFivePoly_not_codeword_of_odd_char`,
   `exists_odd_char_constacyclic_erratum_witness`; repaired in `constacyclic_perfectLRC`).
5. **Section 4.2, Example 5 (`main.tex:553-555`)**: Unexpanded product has degree $1307$ and does
   not lie in $\mathbb{F}_5[x]$, and the explicit degree-$1308$ polynomial is $2$-constacyclic
   rather than $3$-constacyclic (`example5_unexpanded_product_erratum`,
   `example5_explicit_poly_not_three_constacyclic`, repaired by `example5_q_five_m_six_lambda_two`
   and `example5_q_five_m_six`).

---

### 1. Inline Code-Rate Formula for Singleton-Optimal LRCs (`main.tex:86`, Section 1)

- **Compiled claim (`arXiv:2303.06287v1`, `main.tex:86`)**: For a Singleton-optimal
  $(n, k, d; r)$-LRC with $r \mid k$, the introduction states
  $$\frac{k}{n} = \frac{r}{r + 1} - \frac{d - 2}{n}.$$
- **Discrepancy**: Substituting $r \mid k$ into the Singleton-type bound
  $d = n - k + 2 - \frac{k}{r}$ gives $\frac{r + 1}{r} k = n - (d - 2)$, so dividing by
  $\frac{r + 1}{r} n$ yields
  $$\frac{k}{n} = \frac{r}{r + 1}\left(1 - \frac{d - 2}{n}\right) = \frac{r}{r + 1} - \frac{r}{r + 1} \cdot \frac{d - 2}{n},$$
  where the factor $\frac{r}{r + 1}$ on $\frac{d - 2}{n}$ was omitted. For $d > 2$, the two
  expressions differ.
- **Formal counterexample & repair (`Papers/arxiv_2303_06287/Defs.lean`)**:
  - Counterexample: `Papers.arxiv_2303_06287.exists_singletonOptimalLRCAt_rate_ne_unscaled`
    exhibits the binary linear code `Papers.arxiv_2303_06287.rateCounterexampleCode`, a
    Singleton-optimal $(6, 2, 4; 1)$-LRC with $r = 1 \mid 2 = k$, whose rate is
    $\frac{2}{6} = \frac{1}{3} \neq \frac{1}{2} - \frac{2}{6} = \frac{1}{6}$.
  - Repair: `Papers.arxiv_2303_06287.singleton_optimal_rate_eq` proves
    $\frac{k}{n} = \frac{r}{r + 1}\left(1 - \frac{d - 2}{n}\right)$ for every Singleton-optimal
    $(n, k, d; r)$-LRC with $n > 0$ and $r \mid k$.

---

### 2. Remark 2: Missing Lower Bound $b > 1$ (`main.tex:384-388`, Section 3.2)

- **Compiled claim (`arXiv:2303.06287v1`, `main.tex:384-388`)**: For odd $q$ with $3 \mid (q - 1)$
  and $q + 1 = 2^a \cdot b$ with $b$ odd, Remark 2 sets $n = 3b$, takes a primitive $n$-th root
  of unity $\alpha \in \mathbb{F}_{q^2}$, defines
  $g(x) = (x^{n/3} - 1)(x - \alpha)(x - \alpha^q)(x - \alpha^{q+1})$, and claims
  $C = \langle g(x) \rangle$ is a $q$-ary cyclic Singleton-optimal LRC of length $n$, minimum
  distance $d = 6$, and locality $r = 2$.
- **Discrepancy**: Whenever $q = 2^a - 1$ is a Mersenne prime power with odd $a \ge 3$ (starting
  at $q = 7$, $a = 3$, $b = 1$, $n = 3$), all stated hypotheses hold with positive $a, b, n$ and
  primitive $3$-rd root of unity $\alpha \in \mathbb{F}_7^* \hookrightarrow \mathbb{F}_{7^2}$,
  yet $\alpha^q = \alpha$ causes the literal product
  $(x^1 - 1)(x - \alpha)(x - \alpha^7)(x - \alpha^8)$ to have degree $4 > 3$ (so it does not
  divide $x^3 - 1$), the deduplicated root set $\{1, \alpha, \alpha^2\}$ yields
  $g(x) = x^3 - 1$ and $C = \{0\}$, and no length-$3$ code over $\mathbb{F}_7$ can have minimum
  distance $d = 6$.
- **Formal disproof & repair (`Papers/arxiv_2303_06287/SingletonOptimalOdd.lean`)**:
  - Disproof: `Papers.arxiv_2303_06287.remark2_b_eq_one_erratum` proves at $q = 7, a = 3, b = 1,
    n = 3$ over $\mathbb{F}_7 \hookrightarrow \mathbb{F}_{7^2}$ with $\alpha = 2$ that all literal
    hypotheses of Remark 2 hold while the literal degree-$4$ product does not divide $x^3 - 1$,
    `section32GenPoly (ZMod 7) 3 α = X ^ 3 - 1`, `section32Code (ZMod 7) 3 α = ⊥`, and no
    `LinearCode (ZMod 7) (Fin 3)` satisfies `IsSingletonOptimalLRCAt C k 6 2`.
  - Repair: `Papers.arxiv_2303_06287.odd_q_two_pow_mul_cyclic_singletonOptimalLRC` (and
    existential witness `exists_odd_q_two_pow_mul_cyclic_singletonOptimalLRC`) proves Remark 2
    under the sharp hypothesis $1 < b$ (which also holds for all $q$ with $3 \mid (q - 1)$ and
    $q + 1 = 2^a b$, $b > 1$ odd).

---

### 3. Example 4: Frobenius Exponent and Root Order (`main.tex:492-494`, Section 4.1)

- **Compiled claim (`arXiv:2303.06287v1`, `main.tex:492-494`)**: For $q = 8$, $m = 4$, and
  $n = \frac{8^4 - 1}{8 - 1} = 585$, Example 4 takes $\alpha \in \mathbb{F}_{8^4}$ to be a
  *primitive element* (multiplicative order $8^4 - 1 = 4095$) and writes
  $$g(x) = (x^{195} - 1)(x - \alpha)(x - \alpha^8)(x - \alpha^{64})(x - \alpha^{256}) \in \mathbb{F}_8[x],$$
  claiming $C = \langle g(x) \rangle$ has $d(C) = 5$ in agreement with Theorem 3.
- **Discrepancies**:
  1. **Missing Frobenius conjugate ($256 \neq 8^3 = 512$)**: The fourth term in the
     $q$-Frobenius orbit of $\alpha$ is $\alpha^{8^3} = \alpha^{512}$, not $\alpha^{256}$. For
     either a primitive $585$-th root of unity or a primitive element of $\mathbb{F}_{8^4}$,
     $(x^{195} - 1)(x - \alpha)(x - \alpha^8)(x - \alpha^{64})(x - \alpha^{256})$ is not
     invariant under the $8$-power Frobenius map and does not belong to $\mathbb{F}_8[x]$.
  2. **Primitive element vs. primitive $585$-th root of unity**: Theorem 3 requires $\alpha$ to
     be a primitive $n$-th ($585$-th) root of unity, not a primitive element of $\mathbb{F}_{8^4}$
     (order $4095$). Even with the corrected orbit $\{\alpha, \alpha^8, \alpha^{64}, \alpha^{512}\}$,
     if $\alpha$ has order $4095$ then $\alpha^{585} \neq 1$, so $g(x) \nmid x^{585} - 1$, the
     minimal polynomial of $\alpha$ over $\mathbb{F}_8$ is coprime to $x^{585} - 1$, and the
     generated ideal $\langle g(x) \rangle \subseteq \mathbb{F}_8[x]/(x^{585} - 1)$ collapses to
     $\langle x^{195} - 1 \rangle$, which has dimension $390 \neq 386$ and minimum Hamming
     distance $2 \neq 5$.
- **Formal disproofs & repair (`Papers/arxiv_2303_06287/CyclicPerfectLRC.lean`)**:
  - Exponent disproof: `Papers.arxiv_2303_06287.example4_exponent_256_erratum` proves that
    `Papers.arxiv_2303_06287.example4LiteralPoly` does not lie in the image of $\mathbb{F}_8[x]$
    for any primitive $585$-th or $4095$-th root of unity $\alpha$.
  - Primitive-element disproof: `Papers.arxiv_2303_06287.example4_primitiveElement_erratum`
    proves that for any primitive element $\alpha$ of order $4095$,
    `Papers.arxiv_2303_06287.example4PrimGenPoly` does not divide $x^{585} - 1$, generates the
    same quotient ideal as $x^{195} - 1$ in $\mathbb{F}_8[x]/(x^{585} - 1)$, and the resulting
    cyclic code has dimension $390$ and minimum distance $2$.
  - Repair: `Papers.arxiv_2303_06287.example4_q_eight_m_four` proves that for a primitive
    $585$-th root of unity $\alpha \in \mathbb{F}_{8^4}$, `section41GenPoly` factors as
    $(x^{195} - 1)(x - \alpha)(x - \alpha^8)(x - \alpha^{64})(x - \alpha^{512})$ and generates an
    $8$-ary cyclic $(585, 386, 5; 2)$-perfect LRC.

---

### 4. Weight-5 Codeword in the Proof of Theorem 4 for Odd Characteristic (`main.tex:541-548`, Section 4.2)

- **Compiled claim (`arXiv:2303.06287v1`, `main.tex:541-548`)**: In the proof of Theorem 4
  ($q > 2$, $3 \mid (q + 1)$, even $m > 0$, $n = \frac{q^m - 1}{q - 1}$, primitive element
  $\pi \in \mathbb{F}_{q^m}$), the authors exhibit
  $$c(x) = 1 + a\theta^{-n/3}x^{n/3} - (1 + a)\theta^{-2n/3}x^{2n/3} + b x^{k_3} - b\theta^{k_3 - k_4}x^{k_4} \in \mathbb{F}_q[x]$$
  and evaluate $c(\theta\alpha) = 1 + a\omega - (1 + a)\omega^2 + b\pi^{k_3}(1 - \omega) = -(a + \omega) + (a + \omega) = 0$.
- **Discrepancy**: Because $\omega^2 = -1 - \omega$, we have
  $$1 + a\omega - (1 + a)\omega^2 = (2 + a) + (2a + 1)\omega,$$
  so adding $b\pi^{k_3}(1 - \omega) = a + \omega$ gives
  $$c(\theta\alpha) = 2(a + 1)(\omega + 1).$$
  This vanishes in characteristic $2$, but for every odd-characteristic field $F$ satisfying the
  hypotheses of Theorem 4 (and $a \neq -1$), $2(a + 1)(\omega + 1) \neq 0$, so $g(x) \nmid c(x)$
  and $c(x)$ is not a codeword of $C$.
- **Formal disproof, non-vacuity witness & repair (`Papers/arxiv_2303_06287/ConstacyclicPerfectLRC.lean`)**:
  - Disproof: `Papers.arxiv_2303_06287.constacyclic_paperWeightFivePoly_not_codeword_of_odd_char`
    proves under all hypotheses of Theorem 4 together with `(2 : F) ≠ 0` and `a ≠ -1` that the
    literal polynomial `Papers.arxiv_2303_06287.section42PaperWeightFivePoly` evaluates at
    $\theta\alpha$ to $2(a + 1)(\omega + 1) \neq 0$, is not divisible by `section42GenPoly`, and
    does not yield a codeword of `section42Code`.
  - Non-vacuity witness: `Papers.arxiv_2303_06287.exists_odd_char_constacyclic_erratum_witness`
    instantiates the hypotheses over $\mathbb{F}_5$ and $\mathbb{F}_{5^2}$ ($q = 5, m = 2, n = 6,
    a = 1$, satisfying $a \neq 0, -1, 2$ and $2a - 1 \neq 0$).
  - Repair: Because $3 \mid (q + 1)$ implies $3 \neq 0$ in $\mathbb{F}_q$, replacing the first
    three coefficients $(1, a, -(1 + a))$ by
    $\left(\frac{1 - 2a}{3}, \frac{a - 2}{3}, \frac{a + 1}{3}\right)$ (all nonzero since
    $a \neq -1, 2$ and $2a - 1 \neq 0$, and reducing to $(1, a, -(1 + a))$ in characteristic $2$)
    satisfies both $A + B + C_0 = 0$ and $A + B\omega + C_0\omega^2 = -(a + \omega)$ in every
    characteristic, completing the proof of Theorem 4
    (`Papers.arxiv_2303_06287.constacyclic_perfectLRC`).

---

### 5. Example 5: Unexpanded Product and Constacyclic Parameter $\lambda$ (`main.tex:553-555`, Section 4.2)

- **Compiled claim (`arXiv:2303.06287v1`, `main.tex:553-555`)**: For $q = 5$, $m = 6$,
  $n = 3906$, $\pi \in \mathbb{F}_{5^6}$ primitive, $\theta = \pi^{-3}$, $\lambda = \theta^n = 3$,
  and $\alpha = \pi^4$, Example 5 writes
  $$g(x) = (x^{1302} - \theta\alpha)(x - \theta\alpha)(x - (\theta\alpha)^5)(x - (\theta\alpha)^{25})(x - (\theta\alpha)^{125})(x - (\theta\alpha)^{625})$$
  $$= x^{1308} + x^{1306} + 4x^{1305} + x^{1304} + 2x^{1302} + 2x^6 + 2x^4 + 3x^3 + 2x^2 + 4 \in \mathbb{F}_5[x].$$
- **Discrepancies**:
  1. **Unexpanded product**: The first factor writes $x^{1302} - \theta\alpha$ (where
     $\theta\alpha = \pi \notin \mathbb{F}_5$) instead of $x^{1302} - \theta^{1302}$, and the
     Frobenius orbit omits the sixth linear factor $(x - (\theta\alpha)^{3125})$. Consequently,
     the unexpanded product has degree $1307 \neq 1308$, does not lie in $\mathbb{F}_5[x]$, and
     does not equal the expanded degree-$1308$ polynomial.
  2. **Constacyclic parameter $\lambda = 2$ vs. $\lambda = 3$**: The explicit expanded polynomial
     factors in $\mathbb{F}_5[x]$ as
     $$(x^{1302} - 3)(x^6 + x^4 + 4x^3 + x^2 + 2),$$
     where $f(x) = x^6 + x^4 + 4x^3 + x^2 + 2$ is a primitive irreducible polynomial over
     $\mathbb{F}_5$ whose roots $\pi$ satisfy $\pi^{3906} = 2$, hence
     $\theta^{1302} = \pi^{-3906} = 3$ and $\lambda = \theta^{3906} = 3^3 = 2 \pmod 5$ (not $3$).
     Accordingly, this explicit polynomial divides $x^{3906} - 2$ and does *not* divide
     $x^{3906} - 3$; conversely, any primitive element $\pi \in \mathbb{F}_{5^6}$ with
     $\lambda = 3$ has $\theta^{1302} = 2 \neq 3$ and yields a different generator polynomial.
- **Formal disproofs & repairs (`Papers/arxiv_2303_06287/ConstacyclicPerfectLRC.lean`)**:
  - Unexpanded-product disproof:
    `Papers.arxiv_2303_06287.example5_unexpanded_product_erratum` proves for every primitive
    element $\pi \in \mathbb{F}_{5^6}$ that `example5UnexpandedPoly π` has degree $1307$, neither
    its first factor nor the full product lies in $\mathbb{F}_5[x]$, and it differs from
    `example5ExplicitGenPoly`.
  - Parameter-$\lambda$ disproof:
    `Papers.arxiv_2303_06287.example5_explicit_poly_not_three_constacyclic` proves that
    `example5ExplicitGenPoly` divides $x^{3906} - 2$, does not divide $x^{3906} - 3$, and differs
    from `section42GenPoly (ZMod 5) 3906 6 π` for every primitive $\pi$ with $\lambda = 3$
    (for which $\theta^{1302} = 2$).
  - Repairs: `Papers.arxiv_2303_06287.example5_q_five_m_six_lambda_two` (using
    `Papers.arxiv_2303_06287.irreducible_example5MinPoly`) proves that the printed explicit
    polynomial `example5ExplicitGenPoly` equals `section42GenPoly (ZMod 5) 3906 6 π` for a root
    $\pi$ of $x^6 + x^4 + 4x^3 + x^2 + 2$ and generates a $5$-ary **$2$-constacyclic**
    $(3906, 2598, 5; 2)$-perfect LRC. In addition,
    `Papers.arxiv_2303_06287.example5_q_five_m_six` exhibits a primitive element $\pi$ giving a
    $5$-ary **$3$-constacyclic** $(3906, 2598, 5; 2)$-perfect LRC.

## Building

```bash
lake build
```
