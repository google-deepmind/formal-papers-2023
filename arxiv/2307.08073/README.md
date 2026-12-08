# Higher-Order Mersenne Numbers and Associated Binomial Transforms (`arXiv:2307.08073v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### Source Statement Notes (`arXiv:2307.08073v1`)

This document records statement discrepancies and index-boundary clarifications identified while
formalizing Kalika Prasad, Munesh Kumari, Rabiranjan Mohanta, and Hrishikesh Mahato,
*The sequence of higher order Mersenne numbers and associated binomial transforms*
(`arXiv:2307.08073v1`, submitted 2023-07-16).

### 1. Theorem 2.11 — Vajda's Identity (`main.tex:279-284`)

- **Printed statement (`main.tex:279-284`, `arXiv:2307.08073v1`)**:
  For every $n, m, r \ge 0$ (and fixed positive integer $k \ge 1$),
  $$M_{n+m}^{(k)} M_{n+r}^{(k)} - M_n^{(k)} M_{n+m+r}^{(k)}
    = -(2^k)^n \left(\frac{(2^k)^r + 1}{2^k - 1}\right) M_m^{(k)}.$$
- **Note**:
  Expanding the left-hand side via Binet's formula $M_j^{(k)} = \frac{(2^k)^j - 1}{2^k - 1}$ gives
  $$\begin{aligned}
  M_{n+m}^{(k)} M_{n+r}^{(k)} - M_n^{(k)} M_{n+m+r}^{(k)}
  &= \frac{((2^k)^{n+m} - 1)((2^k)^{n+r} - 1) - ((2^k)^n - 1)((2^k)^{n+m+r} - 1)}{(2^k - 1)^2} \\
  &= \frac{(2^k)^n \bigl((2^k)^r - 1\bigr)\bigl((2^k)^m - 1\bigr)}{(2^k - 1)^2} \\
  &= +(2^k)^n \left(\frac{(2^k)^r - 1}{2^k - 1}\right) M_m^{(k)}
   = (2^k)^n M_r^{(k)} M_m^{(k)}.
  \end{aligned}$$
  The printed right-hand side carries a leading minus sign instead of a plus sign and writes
  $(2^k)^r + 1$ instead of $(2^k)^r - 1$ in the Binet numerator for $M_r^{(k)}$.
  At $(k, n, m, r) = (1, 0, 1, 1)$, the left-hand side equals
  $M_1^{(1)} M_1^{(1)} - M_0^{(1)} M_2^{(1)} = 1 \cdot 1 - 0 \cdot 3 = 1$, whereas the printed
  right-hand side equals $-2^0 \cdot \frac{2^1 + 1}{2^1 - 1} \cdot 1 = -3$. More generally, for
  every integer $k \ge 1$, $(n, m, r) = (0, 1, 1)$ gives $1$ on the left-hand side and
  $-\frac{2^k + 1}{2^k - 1} < 0$ on the printed right-hand side.
- **Formalized counterexamples and adjusted formulation**:
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2307_08073.higherOrderMersenne_standing_nonvacuity`
    (`Papers/arxiv_2307_08073/ErrataCounterexamples.lean`).
  - Counterexamples and refutations under standard Lean axioms:
    `Papers.arxiv_2307_08073.vajda_source_counterexample_rat`,
    `Papers.arxiv_2307_08073.vajda_source_counterexample_real`,
    `Papers.arxiv_2307_08073.not_vajda_source_of_one_le`, and
    `Papers.arxiv_2307_08073.not_vajda_source`
    (`Papers/arxiv_2307_08073/ErrataCounterexamples.lean`).
  - Sharp amended identities:
    `Papers.arxiv_2307_08073.vajda_identity` and
    `Papers.arxiv_2307_08073.vajda_identity_binet`
    (`Papers/arxiv_2307_08073/MersenneIdentities.lean`).
  - Downstream impact: No later result in `arXiv:2307.08073v1` depends on Theorem 2.11.

### 2. Theorem 2.20(2) — Alternating Binomial Sum Boundary (`main.tex:471`)

- **Clarification**:
  The proof of Theorem 2.20(2) applies $\sum_{n=0}^{s-1} \binom{s-1}{n} (-1)^n = 0$ and uses the
  exponent $s - 2$, which tacitly requires $2 \le s$. In Lean,
  `Papers.arxiv_2307_08073.alternating_binomial_sum_higherOrderMersenne`
  (`Papers/arxiv_2307_08073/SumsAndGeneratingFunctions.lean`) makes the hypothesis `2 ≤ s`
  explicit. The boundary witness `Papers.arxiv_2307_08073.binomial_alternating_sum_s_one_ne`
  (`Papers/arxiv_2307_08073/ErrataCounterexamples.lean`) records that at $s = 1$ and $k = 1$,
  the left-hand sum equals $0$ whereas $(-1)^{s-1} M_1^{s-2} = 1$ over $\mathbb{Q}$.

## Source & Attribution

- **Title**: *The sequence of higher order Mersenne numbers and associated binomial transforms*
- **Author(s)**: Kalika Prasad, Munesh Kumari, Rabiranjan Mohanta, Hrishikesh Mahato
- **Copyright**: Copyright © 2023 Kalika Prasad, Munesh Kumari, Rabiranjan Mohanta, Hrishikesh Mahato (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08073 (`arXiv:2307.08073`, version `arXiv:2307.08073v1`, submitted 2023-07-16); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes all definitions, examples, tables, lemmas, corollaries, and theorems of
`arXiv:2307.08073v1` in Lean 4 inside `namespace Papers.arxiv_2307_08073`, verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

In Theorem 2.11 (Vajda's identity, `main.tex:279-284`), the printed
right-hand side contains a minor sign and constant typo (`-` instead of `+` and `(2^k)^r + 1`
instead of `(2^k)^r - 1`); both a counterexample/disproof of the printed formula for every `k ≥ 1`
and the sharp amended identity (`vajda_identity` and `vajda_identity_binet`) are proved. See
`## Formalization Notes` for details. Following the paper's notation where
$\mathbb{N} = \{1, 2, \dots\}$ denotes positive integers, the order parameter $k$ satisfies
`1 ≤ k` throughout, Theorem 2.20(2) takes `2 ≤ s` so the integer exponent $s - 2$ is nonnegative,
and Theorem 3.1 takes `1 ≤ n`.

## Module Map & Theorem Correspondence

- `Papers/arxiv_2307_08073/`: top-level umbrella module exporting all declarations in
  `Papers.arxiv_2307_08073`.
- `Papers/arxiv_2307_08073/Defs.lean`:
  - Section 1 (Eqs. (1.1)–(1.2), `main.tex:71-82`): classical Mersenne (`mersenne` from
    `Mathlib.NumberTheory.LucasLehmer`) and Mersenne–Lucas (`mersenneLucas`) recurrences, Binet
    formulas, and `LinearRecurrence.lucasU`/`lucasV` bridges.
  - Theorem 2.5 (`main.tex:146-148`): `mersenne_dvd_mersenne_mul`.
  - Definition 2.1 (Eq. (2.2), `main.tex:165-170`): `higherOrderMersenne`,
    `cast_higherOrderMersenne_eq_div`, initial values (`higherOrderMersenne_zero`,
    `higherOrderMersenne_one`, `higherOrderMersenne_two`), first-order recurrence
    (`higherOrderMersenne_succ`), and Binet's formula (Eq. (2.6), `higherOrderMersenne_binet`).
  - Theorem 2.6 (Eq. (2.3), `main.tex:199-204`): `higherOrderMersenne_add_two_nat`,
    `cast_higherOrderMersenne_add_two`, `isSolution_higherOrderMersenne`.
  - Higher-order Jacobsthal (`higherOrderJacobsthal`, Eq. (2.9)) and Jacobsthal–Lucas
    (`higherOrderJacobsthalLucas`, Eq. (2.10)), discrete binomial transform
    (`higherOrderMersenneBinomial`, Eq. (2.11), bridged to `Combinatorics.binomialTransform`),
    generator matrix (`mersenneGenMatrix`), and tridiagonal matrix (`mersenneTridiagMatrix`,
    bridged to `Matrix.tridiagonalMatrix`).
- `Papers/arxiv_2307_08073/MersenneIdentities.lean`:
  - Theorem 2.1, Corollary 2.2 (Eq. (2.1)), Example 1, Theorem 2.3, and Corollary 2.4
    (`main.tex:88-144`): `mersenne_mul_succ_add`, `mersenne_mul_succ`,
    `example_mersenne_three_mul`, `mersenne_add`, `mersenne_two_mul`, `mersenne_three_mul`,
    `mersenne_four_mul`, `mersenne_mul_eq_mul_sum`.
  - Table 1 (`main.tex:174-190`): `higherOrderMersenne_table`.
  - Theorem 2.7 (`main.tex:224-240`): `tendsto_higherOrderMersenne_succ_div`.
  - Theorem 2.8 (Eq. (2.7)), Corollary 2.9, Theorems 2.10, 2.11 (adjusted formulation), and 2.12
    (`main.tex:242-306`): `catalan_identity`, `cassini_identity`, `docagne_identity`,
    `vajda_identity`, `vajda_identity_binet`, `honsberger_identity`.
  - Theorems 2.15 and 2.16 (`main.tex:349-417`): `higherOrderMersenne_jacobsthal_relations`,
    `higherOrderMersenne_sq_eq`, `higherOrderMersenne_add_jacobsthal_of_even`,
    `higherOrderMersenne_add_jacobsthal_of_odd`, `higherOrderMersenne_mul_jacobsthal_of_even`,
    `higherOrderMersenne_mul_jacobsthal_of_odd`.
- `Papers/arxiv_2307_08073/SumsAndGeneratingFunctions.lean`:
  - Theorems 2.13 and 2.14 (`main.tex:309-347`): `higherOrderMersenneOGF_mul_eq_X`,
    `tsum_higherOrderMersenne_mul_pow`, `tsum_mersenne_mul_pow`, `egf_higherOrderMersenne`,
    `tsum_higherOrderMersenne_egf`.
  - Theorems 2.17–2.20 (`main.tex:423-494`): `sum_Icc_higherOrderMersenne`,
    `sum_Icc_higherOrderMersenne_two_mul`, `sum_range_higherOrderMersenne_two_mul_add_one`,
    `binomial_sum_higherOrderMersenne`, `alternating_binomial_sum_higherOrderMersenne`.
- `Papers/arxiv_2307_08073/BinomialTransforms.lean`:
  - Sequence tables `B_1, ..., B_5` (`main.tex:503-509`), Lemma 2.21, and forward difference
    (`main.tex:510-531`): `higherOrderMersenneBinomial_table`,
    `higherOrderMersenneBinomial_succ`, `higherOrderMersenneBinomial_succ_sub`.
  - Theorems 2.22 (Eq. (2.12)), 2.23, 2.24 (Eq. (2.15)), and 2.25 (`main.tex:532-607`):
    `cast_higherOrderMersenneBinomial_recurrence`, `higherOrderMersenneBinomial_binet`,
    `higherOrderMersenneBinomialOGF_mul_eq_X`, `tsum_higherOrderMersenneBinomial_mul_pow`,
    `tsum_higherOrderMersenneBinomial_eq_barry_prodinger`, `egf_higherOrderMersenneBinomial`,
    `tsum_higherOrderMersenneBinomial_egf`.
- `Papers/arxiv_2307_08073/MatrixRepresentation.lean`:
  - Theorems 3.1 (Eq. (3.1)) and 3.2 (`main.tex:620-683`): `mersenneGenMatrix_pow`,
    `det_mersenneGenMatrix_pow`, `trace_mersenneGenMatrix_pow`, `isUnit_mersenneGenMatrix_pow`,
    `charpoly_mersenneGenMatrix_pow`, `hasEigenvalue_mersenneGenMatrix_pow_iff`.
  - Theorem 3.3 (`main.tex:708-711`): `det_mersenneTridiagMatrix`,
    `isUnit_mersenneTridiagMatrix`.
  - Equation (3.2) and positive-definiteness remarks (`main.tex:712-718`):
    `splits_charpoly_mersenneTridiagMatrix`, `prod_roots_charpoly_mersenneTridiagMatrix`,
    `sum_roots_charpoly_mersenneTridiagMatrix`,
    `pos_of_mem_roots_charpoly_mersenneTridiagMatrix`,
    `pos_of_hasEigenvalue_mersenneTridiagMatrix`, `dotProduct_mersenneTridiagMatrix_pos`,
    `posDef_symmPart_mersenneTridiagMatrix`, `posDef_mersenneSymTridiagMatrix`.
- `Papers/arxiv_2307_08073/ErrataCounterexamples.lean`:
  - `higherOrderMersenne_standing_nonvacuity`, `vajda_source_counterexample_rat`,
    `vajda_source_counterexample_real`, `not_vajda_source_of_one_le`, `not_vajda_source`,
    `binomial_alternating_sum_s_one_ne`, `mersenneTridiagMatrix_det_zero`.
