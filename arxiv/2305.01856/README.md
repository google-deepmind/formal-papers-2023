# Prime Power Residue and Linear Coverings of Vector Space over $\mathbb{F}_{q}$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

- **Kernel-vector domain in Section 2, Lemma 2, item B**: Line 245 of `elsarticle-template-num.tex` writes $(f_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$ rather than $(f_j)_{j=1}^l \in \mathbb{F}_q^l$. Quantifying over $\mathbb{F}_q^l$ matches the duality argument on lines 254–257 and gives the three-way equivalence `Papers.arxiv_2305_01856.skalbaSeqCondition_scaledExponentMatrix_tfae`, whereas requiring every coordinate of $f$ to be nonzero is refuted under all standing assumptions by `Papers.arxiv_2305_01856.counterexample_literal_nonzero_kernel_witness`; see Section 1 below.
- **Typographical wording in Proposition 2, item 2 (line 175)**: Item 2 ends with "modulo almost every prime" where "modulo $p$" (for each prime $p \neq q$ with $p \nmid \prod_{j=1}^l b_j$) is intended, matching the abstract, lines 183–184, and item 2 of Theorem 1. `Papers.arxiv_2305_01856.skalba_seq_tfae` and `Papers.arxiv_2305_01856.skalba_tfae` formalize this unramified prime condition directly.
- **Generality in $k$ and in example primes**: Theorem 1 is proved for all $k : \mathbb{N}$ without assuming $k \ge 2$ (`Papers.arxiv_2305_01856.powResidue_hyperplaneCovering_seq_tfae`, `Papers.arxiv_2305_01856.powResidue_hyperplaneCovering_tfae`), since for $k < 2$ both the arithmetic condition and the existence of a linear covering of $\mathbb{F}_q^k$ are false; this allows Corollary 1 (`Papers.arxiv_2305_01856.card_ge_add_one_of_containsPowModAlmostAllPrimes`) to deduce $2 \le k$ and $q + 1 \le |B|$ simultaneously. Likewise, the cubic and quintic families in `CubicExamples.lean` and `QuinticExamples.lean` are proved for arbitrary distinct primes $p_i$ without requiring $p_i \neq q$, and instantiated on concrete primes $p_i \neq q$ in `Papers.arxiv_2305_01856.cubic_example_two_five` and `Papers.arxiv_2305_01856.quintic_example_two_three_seven`.
- **Exponentiation by $\mathbb{F}_q \setminus \{0\}$**: In Corollary 2 and Section 3.2 (items 2 and 4), nonzero field elements $a_j \in \mathbb{F}_q \setminus \{0\}$ act as integer exponents via their canonical representatives `a_j.val ∈ {1, ..., q - 1}`.

**Paper**: *Prime Power Residue and Linear Coverings of Vector Space over $\mathbb{F}_{q}$*
**Author**: Bhawesh Mishra
**Source version**: `arXiv:2305.01856v1` (*Finite Fields and Their Applications* 89 (2023), 102199, DOI `10.1016/j.ffa.2023.102199`)

---

### 1. Domain of the Kernel Vector in Section 2, Lemma 2, Item B

- **Source location**: `elsarticle-template-num.tex`, Section 2, Lemma 2, item B (lines 239–249, specifically line 245) in `arXiv:2305.01856v1`.
- **Statement in source**: Under the standing assumptions of Section 2 ($q$ an odd prime, $B = \{b_1, \dots, b_l\} \subset \mathbb{Z} \setminus \{0\}$ positive and $q$-free with $b_j > 1$, distinct prime divisors $p_1, \dots, p_k$ with $k \ge 2$, and exact prime-power exponents $p_i^{\nu_{ij}} \parallel b_j$), Lemma 2 states the equivalence of:
  - **A.** Condition 3 of Proposition 2.
  - **B.** For every $(c_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$, there exists $(f_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$ such that $\sum_{j=1}^l \nu_{ij} c_j f_j \equiv 0 \pmod{q}$ for every $1 \le i \le k$ and $\sum_{j=1}^l f_j \not\equiv 0 \pmod{q}$.
  - **C.** For every $(c_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$, the row space of $M((c_j)_{j=1}^l)$ does not contain $\begin{bmatrix} 1 & 1 & \dots & 1 \end{bmatrix}$.
- **Note**: In item B, the existential witness $(f_j)_{j=1}^l$ is written as belonging to $(\mathbb{F}_q \setminus \{0\})^l$ rather than $\mathbb{F}_q^l$. As shown in the proof on lines 254–257 of `elsarticle-template-num.tex`, condition C is equivalent via subspace duality to $\mathrm{Null}(M((c_j)_{j=1}^l)) \not\subseteq \mathrm{Null}(\begin{bmatrix} 1 & 1 & \dots & 1 \end{bmatrix})$, which produces a vector $F = (f_j)_{j=1}^l \in \mathbb{F}_q^l$ satisfying $M((c_j)_{j=1}^l) F = 0$ and $\sum_{j=1}^l f_j \neq 0$ in $\mathbb{F}_q$, without requiring every coordinate $f_j$ to be nonzero. When $B$ contains an element divisible by a prime $p_{i_0}$ that divides no other element of $B$, the $i_0$-th row of $M((c_j)_{j=1}^l)$ has a single nonzero entry, forcing the corresponding coordinate of every kernel vector $F$ to vanish in $\mathbb{F}_q$.
- **Counterexample under all standing hypotheses**: Take $q = 3$, $k = 3 \ge 2$, $l = 5$, $B = \{2, 5, 10, 50, 7\}$ with $b = (2, 5, 10, 50, 7)$, prime divisors $p = (2, 5, 7)$, and exact exponent matrix
  $$
  \nu = \begin{bmatrix} 1 & 0 & 1 & 1 & 0 \\ 0 & 1 & 1 & 2 & 0 \\ 0 & 0 & 0 & 0 & 1 \end{bmatrix}.
  $$
  The first four elements $\{2, 5, 10, 50\}$ induce the hyperplanes $x_1 = 0$, $x_2 = 0$, $x_1 + x_2 = 0$, and $x_1 + 2x_2 = 0$, which already cover $\mathbb{F}_3^3$, so both Skalba's condition (item A) and row-span exclusion (item C) hold. However, for $c = (1, 1, 1, 1, 1) \in (\mathbb{F}_3 \setminus \{0\})^5$, the third row equation $\nu_{3,5} c_5 f_5 = f_5 = 0$ in $\mathbb{F}_3$ forces $f_5 = 0$ for every vector $f \in \mathrm{Null}(M(c))$, so no witness $f \in (\mathbb{F}_3 \setminus \{0\})^5$ exists. This counterexample is formalized in Lean with standard Lean axioms as `Papers.arxiv_2305_01856.counterexample_literal_nonzero_kernel_witness` in `Papers/arxiv_2305_01856/LinearBridge.lean`.
- **Formalized statement**: Replacing $(f_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$ by $f \in \mathbb{F}_q^l$ (`f : Fin l → ZMod q`) restores the three-way equivalence among items A, B, and C, matching the proof in Section 2 and leaving Theorem 1 and all downstream results unaffected. The repaired equivalence is proved in Lean with standard Lean axioms as `Papers.arxiv_2305_01856.skalbaSeqCondition_scaledExponentMatrix_tfae` (together with `Papers.arxiv_2305_01856.skalbaSeqCondition_iff_forall_exists_mulVec_scaledExponentMatrix` and `Papers.arxiv_2305_01856.forall_exists_mulVec_scaledExponentMatrix_iff_forall_notMem_span`) in `Papers/arxiv_2305_01856/LinearBridge.lean`.

## Source & Attribution

- **Title**: Prime Power Residue and Linear Coverings of Vector Space over $\mathbb{F}_{q}$
- **Author**: Bhawesh Mishra
- **Copyright**: Copyright © 2023 Bhawesh Mishra (retained under CC BY 4.0)
- **Source**: `arXiv:2305.01856v1` ([https://arxiv.org/abs/2305.01856](https://arxiv.org/abs/2305.01856)), published in *Finite Fields and Their Applications* 89 (2023), 102199, DOI [`10.1016/j.ffa.2023.102199`](https://doi.org/10.1016/j.ffa.2023.102199)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)), legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode), provided as-is without warranties (see CC BY 4.0 Section 5).
- **Adaptation notice**: This directory contains an AI-generated Lean 4 formalization and documentation adapted from the original preprint/article (the source archive), translating and formalizing the mathematical definitions, proofs, and statements in Lean 4. No endorsement by the original author is implied.
- **Package modules**: `Papers/arxiv_2305_01856/` (`Papers.arxiv_2305_01856`)

## Scope

This directory provides a complete formalization of `arXiv:2305.01856v1` in Lean with standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), stated on canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib` (`Submodule.IsLinearCovering`, `Submodule.linearCoveringNumber_eq_natCard_add_one`, `Nat.powerFreePart`, `Int.powerFreePart`, `Int.ExactPrimePowDvd`, `Nat.ContainsPowerResidueAlmostEveryPrime`, `Nat.kummer_chebotarev_avoidance`, `ZMod.coordHyperplane`, and `Monoid.IsPower`). Every compiled definition, proposition, lemma, theorem, corollary, Chebotarev density calculation, and explicit family of examples in `elsarticle-template-num.tex` — including the cited external results of Fried / Filaseta–Richman, Skalba, Clark, and Hoffman–Kunze — is proved under standard Lean axioms without custom axioms or unproved assumptions. All paper declarations reside in `namespace Papers.arxiv_2305_01856`. A minor repairable domain error in Section 2, Lemma 2, item B (`elsarticle-template-num.tex:245`) has a counterexample formalized in its literal form and repaired with all downstream theorems verified in `## Formalization Notes`.

## Mathematical Summary

For an odd prime $q$ and a finite subset $B = \{b_1, \dots, b_l\} \subset \mathbb{Z} \setminus \{0\}$ containing no perfect $q$-th power, let $p_1, \dots, p_k$ be the distinct prime factors of $\{\mathrm{rad}_q(|b_j|) : 1 \le j \le l\}$ and let $p_i^{\nu_{ij}} \parallel \mathrm{rad}_q(|b_j|)$. Mishra shows that the following three conditions are equivalent:

1. $B$ contains a $q$-th power residue modulo almost every prime $p$.
2. For every prime $p \neq q$ with $p \nmid \prod_{j=1}^l b_j$, $B$ contains a $q$-th power residue modulo $p$.
3. The associated family of hyperplanes $\bigl\{\sum_{i=1}^k \nu_{ij} x_i = 0 : 1 \le j \le l\bigr\}$ in $\mathbb{F}_q^k$ contains a linear covering of $\mathbb{F}_q^k$.

Combined with Clark's theorem that every $\mathbb{F}_q$-vector space of dimension at least $2$ has linear covering number $q + 1$ (and no space of dimension less than $2$ admits a linear covering), this characterization yields:

- **Cardinality lower bound (Corollary 1)**: Any subset $B \subset \mathbb{Z} \setminus \{0\}$ with $|B| < q + 1$ contains a $q$-th power modulo almost every prime if and only if $B$ contains a perfect $q$-th power (and when $B$ contains no perfect $q$-th power, any $q$-th power-residue set satisfies $k \ge 2$ and $|B| \ge q + 1$).
- **Multiplicative exponent invariance (Corollary 2)**: For $(a_j)_{j=1}^l \in (\mathbb{F}_q \setminus \{0\})^l$, $\{b_1, \dots, b_l\}$ contains a $q$-th power modulo almost every prime if and only if $\{b_1^{a_1}, \dots, b_l^{a_l}\}$ does.
- **Cubic and quintic families (Section 3.2)**: Explicit hyperplane coverings of $\mathbb{F}_3^2$ and $\mathbb{F}_5^3$ produce the $4$-element cubic residue family $\{p_1, p_2, p_1 p_2, p_1 p_2^2\}$ together with $15$ additional scaled sets, and the $6$-element quintic residue family $\{p_1, p_2 p_3, p_1 p_2 p_3, p_1^2 p_2 p_3, p_1^3 p_2 p_3, p_1^4 p_2 p_3\}$ together with $4095$ additional scaled sets.

## Section-to-Module Mapping

| Paper section | Source items (`elsarticle-template-num.tex`) | Lean module | Key declarations (`Papers.arxiv_2305_01856.*`) |
|:--- |:--- |:--- |:--- |
| Section 1.1 & 1.2 | Power-residue predicates, Skalba's condition, $\mathrm{rad}_q$, sign and $q$-free reductions (Section 1.2) | `Papers/arxiv_2305_01856/Defs.lean` | `IsPowResidueMod`, `ContainsPowModPrime`, `ContainsPowModAlmostAllPrimes`, `skalbaSeqCondition`, `skalbaCondition`, `isPowResidueMod_powerFreePart_iff`, `containsPowModAlmostAllPrimes_image_powerFreePart_iff`, `powerFreePart_three_example` |
| Section 1.3 | Linear coverings, linear covering number, Proposition 3, Proposition 4 | `Papers/arxiv_2305_01856/LinearCovering.lean` | `linearCoveringNumber_zmod`, `linearCoveringNumber_pi_zmod`, `card_ge_add_one_of_isLinearCovering_zmod`, `mem_span_range_iff_iInf_ker_le_ker` |
| Section 1.1 | Proposition 2, Eq. (1.1), Kummer duality and Chebotarev criterion | `Papers/arxiv_2305_01856/Skalba.lean` | `skalba_seq_tfae`, `skalba_tfae`, `containsPowModAlmostAllPrimes_iff_forall_unramified`, `containsPowModAlmostAllPrimes_iff_skalbaCondition`, `containsPowModAlmostAllPrimes_iff_almostEveryPrime`, `containsPowerResidueAlmostEveryPrime_iff_skalbaCondition` |
| Section 1.1 | Proposition 1, $q = 2$ specialization | `Papers/arxiv_2305_01856/QuadraticResidue.lean` | `skalbaSeqCondition_two_iff`, `skalbaCondition_two_iff`, `quadratic_residue_seq_tfae`, `quadratic_residue_tfae`, `almostEveryPrime_two_iff_exists_odd_isPower` |
| Section 1.4 | Rank-$1$ Chebotarev density $1/q$ discussion preceding Theorem 1 | `Papers/arxiv_2305_01856/RankOneDensity.lean` | `irreducible_X_pow_sub_C_prime_rat`, `discr_X_pow_sub_C_prime_ne_zero`, `hasNaturalDensity_not_isPowResidueMod_prime`, `hasDirichletDensity_not_isPowResidueMod_prime`, `hasNaturalDensity_irreducible_X_pow_sub_C_prime`, `not_containsPowModAlmostAllPrimes_image_Ico_pow_prime`, `not_almostEveryPrime_image_Ico_pow_prime` |
| Section 2 | Congruence restatement (Eq. (2.1)), matrix $M((c_j))$ (Eq. (2.2)), Lemma 2, and equivalence `(I) ↔ (II)` | `Papers/arxiv_2305_01856/LinearBridge.lean` | `exists_rat_pow_prod_zpow_iff_sum_mul_eq_zero`, `skalbaSeqCondition_scaledExponentMatrix_tfae`, `counterexample_literal_nonzero_kernel_witness`, `forall_notMem_span_scaledExponentMatrix_iff_exists_subset_isLinearCovering`, `skalbaSeqCondition_iff_isLinearCovering_associatedHyperplaneSet` |
| Section 1.4 & 3.1 | Theorem 1, Corollary 1, Corollary 2 | `Papers/arxiv_2305_01856/MainTheorem.lean` | `powResidue_hyperplaneCovering_seq_tfae`, `powResidue_hyperplaneCovering_tfae`, `almostEveryPrime_iff_isLinearCovering_canonicalHyperplaneSet`, `card_ge_add_one_of_containsPowModAlmostAllPrimes`, `exists_isPower_of_card_lt_add_one`, `containsPowModAlmostAllPrimes_iff_exists_isPower_of_card_lt`, `almostEveryPrime_iff_exists_isPower_of_card_lt`, `containsPowModAlmostAllPrimes_image_pow_val_iff`, `almostEveryPrime_image_pow_val_iff`, `forall_unramified_image_pow_val_iff` |
| Section 1.1 & 3.2 | Introductory example (Eq. (1.2)) and Examples 1–2 ($q = 3$) | `Papers/arxiv_2305_01856/CubicExamples.lean` | `cubicBaseSet`, `isLinearCovering_cubicExponentMatrix`, `containsPowModAlmostAllPrimes_cubicBaseSet`, `almostEveryPrime_cubicBaseSet`, `card_cubicAdditionalSets`, `containsPowModAlmostAllPrimes_of_mem_cubicAdditionalSets`, `cubic_example_two_five` |
| Section 3.2 | Examples 3–4 ($q = 5$) | `Papers/arxiv_2305_01856/QuinticExamples.lean` | `quinticBaseSet`, `isLinearCovering_quinticExponentMatrix`, `containsPowModAlmostAllPrimes_quinticBaseSet`, `almostEveryPrime_quinticBaseSet`, `card_quinticAdditionalSets`, `containsPowModAlmostAllPrimes_of_mem_quinticAdditionalSets`, `quintic_example_two_three_seven` |
