# Formalization of `arXiv:2312.15677v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yalçın Can Kılıç, *A New Series for Rogers-Ramanujan-Gordon Identities when $k = 3$* (`arXiv:2312.15677v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *A New Series for Rogers-Ramanujan-Gordon Identities when k = 3*
- **Author(s)**: Yalçın Can Kılıç
- **Copyright**: Copyright © 2023 Yalçın Can Kılıç (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15677 (`arXiv:2312.15677v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

The paper introduces new bivariate generating series $T_a(x) = \sum_{m, n \ge 0} rrg_{3, a}(m, n) x^m q^n$ for the length-refined Rogers–Ramanujan–Gordon difference-condition partitions when $k = 3$ and $a \in \{1, 2, 3\}$:
$$T_a(x) = \sum_{m, n \ge 0} \frac{q^{w_a(m, n)} x^{2m + n}}{(q^2; q^2)_m (q; q)_n},$$
where $w_1(m, n) = 4\binom{m+1}{2} + 2mn + \binom{n+1}{2} + n$, $w_2(m, n) = 4\binom{m+1}{2} + 2mn + \binom{n+1}{2}$, and $w_3(m, n) = 4\binom{m+1}{2} + 2mn + \binom{n+1}{2} - 2m$.

Every compiled theorem, lemma, remark, and worked example in Sections 1–3 of `arxiv.tex` is formalized in Lean 4 on canonical `Nat.Partition`, `PowerSeries`, `Polynomial`, `QAnalogue.qPochhammer`, and `Nat.Partition.IsGordonA`/`IsGordonB` carriers under standard Lean axioms. Section 4 (`sec:Conc`) poses open research directions ($k > 3$, general $k$, and automated combinatorial interpretations) and contains no theorems. Two minor source prose typos (the modulus-vs.-difference slip at `arxiv.tex:207` and the off-by-one singleton index in the prose base-partition displays at `arxiv.tex:406, 455`) are formally documented with counterexamples and repairs in [Formalization Notes](#formalization-notes).

## Module Map

- `Papers/arxiv_2312_15677/`: Umbrella export module.
- `Papers/arxiv-2312.15677/Defs.lean`: Section 1 classical partition theorems (`euler_partition_theorem`, `rogers_ramanujan_first`, `rogers_ramanujan_second`, `rogers_ramanujan_gordon`, `andrews_gordon_formal`, `andrews_gordon_analytic`, `andrews_gordon_k_eq_three_exp`), concrete partition examples (`partitionCount_four`, `rogers_ramanujan_first_five`, `rogers_ramanujan_gordon_three_three_seven`), length-refined counts `rrgCount`, bivariate series `TSeries`, base weights `baseWeight1`/`2`/`3`, and the pair–singleton decomposition (`pairParts`, `singletonParts`, `IsValidPairSingleton`, `partitionOfPairSingleton`).
- `Papers/arxiv-2312.15677/BaseAndMoves.lean`: Base partitions `basePartition3`, `basePartition1`, `basePartition2`, reduced coordinates (`redPair3`/`redSingleton3` for $a \in \{1, 3\}$ and `redPair2`/`redSingleton2` for $a = 2$), exact weight conservation (`weightOfPairSingleton_red3`, `weightOfPairSingleton_red2`), and Lemma 3.2 (`lem:shape`, `lemma_shape_base3`, `lemma_shape_partition3`, `lemma_shape_base1`, `lemma_shape_base2`).
- `Papers/arxiv-2312.15677/Moves3.lean`: Contiguous singleton runs (`fwdRunLen3`, `bwdRunLen3`), single-step forward and backward pair moves (`forwardPairMove3`, `backwardPairMove3`), invariance and invertibility (`forwardPairMove3_spec`, `backwardPairMove3_spec`), the full move bijection for $a \in \{1, 3\}$ (`existsUnique_of_isValidRed3`), and explicit verification of Example 2.1 (`ex:a=3`, `example_a_eq_three`).
- `Papers/arxiv-2312.15677/Moves2.lean`: Contiguous pair runs (`fwdRunLen2`, `bwdRunLen2`), single-step forward and backward singleton moves for $a = 2$ (`forwardSingletonMove2`, `backwardSingletonMove2`), invariance and invertibility (`forwardSingletonMove2_spec`, `backwardSingletonMove2_spec`), the full move bijection for $a = 2$ (`existsUnique_of_isValidRed2`), and explicit verification of Example 2.2 (`example_a_eq_two`).
- `Papers/arxiv-2312.15677/Series.lean`: Monotone move-tuple generating series for $(q^d; q^d)_m^{-1}$ (`monoGenFun_mul_qPochhammer`, `invOfUnit_qPochhammer_X_pow`), bijection between gap-$d$ finite sets and monotone tuples (`card_gapSets`), formal bivariate Kılıç series (`kilicTerm`, `kilicSeries`, `hasSum_kilicSeries`, `kilicSeries_eq_tsum`), and the fiberwise pair–singleton counting bridge (`rrgCount_eq_sum_validPSFinset`, `card_gapSets_pair_singleton`).
- `Papers/arxiv-2312.15677/MainTheorem.lean`: Bijective cardinality formulas (`card_validPSFinset_three_or_one`, `card_validPSFinset_two`), Theorem 3.1 (`thm:main`, `theorem_main`, `theorem_main_hasSum`, `theorem_main_tsum`), Remark 3.3 (`remark_a_eq_one`), Remark 3.4 (`remark_a_eq_two`), Theorem 1.6 (`thm:yck`, `theorem_yck`, `theorem_yck_tsum`), $x = 1$ specializations (`eval_one_kilicSeries_eq_gordonASeries`, `eval_one_kilicSeries_eq_andrewsGordonSum`), and verified errata counterexamples.

## Paper-to-Lean Correspondence

| Paper Item (`arxiv.tex`) | Lean Declaration (`Papers.arxiv_2312_15677.*`) |
| --- | --- |
| $p(4) = 5$ (`arxiv.tex:165-166`) | `partitionCount_four` |
| Theorem 1.1: Euler's Theorem (`arxiv.tex:172-174`) | `euler_partition_theorem` |
| Theorem 1.2: Rogers–Ramanujan 1 (`thm:RR1`, `arxiv.tex:180-183`) | `rogers_ramanujan_first`, `isGordonA_two_two_iff`, `isGordonB_two_two_iff` |
| Theorem 1.3: Rogers–Ramanujan 2 (`thm:RR2`, `arxiv.tex:186-189`) | `rogers_ramanujan_second`, `isGordonA_two_one_iff`, `isGordonB_two_one_iff` |
| Theorem 1.4: Rogers–Ramanujan–Gordon (`RRG`, `arxiv.tex:198-201`) | `rogers_ramanujan_gordon` |
| Theorem 1.5: Andrews–Gordon Identity (`arxiv.tex:211-217`) | `andrews_gordon_formal`, `andrews_gordon_analytic`, `andrews_gordon_k_eq_three_exp` |
| Theorem 1.6 (`thm:yck`, `arxiv.tex:224-234`) | `theorem_yck`, `theorem_yck_tsum` |
| Example 2.1 (`ex:a=3`, `arxiv.tex:247-305`) | `example_a_eq_three` |
| Example 2.2 (`arxiv.tex:308-365`) | `example_a_eq_two` |
| Theorem 3.1 (`thm:main`, `arxiv.tex:371-376`) | `theorem_main`, `theorem_main_hasSum`, `theorem_main_tsum` |
| Lemma 3.2 (`lem:shape`, `arxiv.tex:380-383`) | `lemma_shape_base3`, `lemma_shape_partition3`, `lemma_shape_base1`, `lemma_shape_base2` |
| Remark 3.3 ($a = 1$, `arxiv.tex:454-456`) | `remark_a_eq_one`, `existsUnique_of_isValidRed3` |
| Remark 3.4 ($a = 2$, `arxiv.tex:458-497`) | `remark_a_eq_two`, `existsUnique_of_isValidRed2` |

## Formalization Notes

The following minor typographical discrepancies were identified in the compiled LaTeX source `arxiv.tex` (`arXiv:2312.15677v1`). Both are local prose/notation slips that are straightforwardly repaired without affecting any of the paper's main theorems.

### 1. Modulus vs. Difference Condition in the Definition of $rrg_{k, a}(m, n)$ (`arxiv.tex:207`)

- **Compiled text (`arxiv.tex:207`, `arXiv:2312.15677v1`)**:
  > "We will use the notation $rrg_{k,a}(m,n)$ to denote the number of partition of $n$ into $m$ parts which satisfy the modulus condition side of Theorem 1.4 (`RRG`)."
- **Discrepancy**: Counting by number of parts $m$ does not agree between the modulus-condition side and the difference-condition side of the Rogers–Ramanujan–Gordon identities, and the generating series $T_a(x)$ in Theorem 1.6 (`arxiv.tex:224-234`) and Theorem 3.1 (`arxiv.tex:371-376`) count partitions satisfying the *difference-condition* side (as used consistently throughout Sections 2–3, e.g., `arxiv.tex:243, 249, 373`). Specifically, at $k = 3, a = 3, n = 3, m = 1$, there are $0$ partitions of $3$ into $1$ part with parts $\not\equiv 0, \pm 3 \pmod 7$, whereas there is $1$ difference-condition partition of $3$ into $1$ part (namely $3$), matching the coefficient of $x^1 q^3$ in $T_3(x)$.
- **Formalized counterexample**: `Papers.arxiv_2312_15677.erratum_rrg_modulus_vs_difference_counterexample` (`Papers/arxiv-2312.15677/MainTheorem.lean`).
- **Repair**: Define $rrg_{3, a}(m, n)$ (`Papers.arxiv_2312_15677.rrgCount`) as the number of partitions of $n$ into $m$ parts satisfying the difference-condition side (`Nat.Partition.IsGordonB 3 a`).

### 2. Off-by-One Singleton Shift in Prose Base-Partition Displays (`arxiv.tex:406` and `arxiv.tex:455`)

- **Compiled text (`arxiv.tex:406` and `arxiv.tex:455`, `arXiv:2312.15677v1`)**:
  - In Proof Step 1 of Theorem 3.1 (`arxiv.tex:406`, repeated for comparison in Remark 3.3 at `arxiv.tex:455`), the base partition for $a = 3$ is written as
    $$(2n_1 + n_2 - 1) + \dots + (2n_1 + 1) + (2n_1) + [2n_1 - 1, 2n_1 - 1] + \dots + [3, 3] + [1, 1].$$
  - In Remark 3.3 (`arxiv.tex:455`), the base partition for $a = 1$ is written as
    $$(2n_1 + n_2) + \dots + (2n_1 + 2) + (2n_1 + 1) + [2n_1, 2n_1] + \dots + [4, 4] + [2, 2].$$
- **Discrepancy**: In both displays the singletons are shifted down by $1$, placing the smallest singleton only $1$ above the largest pair and violating the $k = 3$ difference condition $\lambda_i \ge \lambda_{i+2} + 2$ whenever $n_1, n_2 \ge 1$. At $n_1 = n_2 = 1$, $(2) + [1, 1]$ fails the $rrg_{3, 3}$ condition and has weight $4 \neq 5$, while $(3) + [2, 2]$ fails the $rrg_{3, 1}$ condition and has weight $7 \neq 8$. By contrast, Lemma 3.2 (`arxiv.tex:382`) and Example 2.1 (`arxiv.tex:256`) state the exact base partition for $a = 3$ with singletons $(2n_1 + n_2) + \dots + (2n_1 + 1)$, and the $q$-exponent in Theorem 1.6 (`arxiv.tex:227`) and Remark 3.3 (`arxiv.tex:455`) matches singletons $(2n_1 + n_2 + 1) + \dots + (2n_1 + 2)$ for $a = 1$.
- **Formalized counterexample**: `Papers.arxiv_2312_15677.erratum_base_partition_singletons_counterexample` (`Papers/arxiv-2312.15677/MainTheorem.lean`).
- **Repair**: Use `baseSingletons3 m n = {2m + 1, ..., 2m + n}` for $a = 3$ (matching Lemma 3.2) and `baseSingletons1 m n = {2m + 2, ..., 2m + n + 1}` for $a = 1$, verified valid and uniquely weight-minimal in `lemma_shape_base3` and `lemma_shape_base1` (`Papers/arxiv-2312.15677/BaseAndMoves.lean`).

### 3. Domain Restriction $k \ge 2$ in `andrews_gordon_formal` and `andrews_gordon_analytic` (`arxiv.tex:211-214`)

- **Compiled text (`arxiv.tex:211-214`, `arXiv:2312.15677v1`)**:
  States Theorem 1.5 (Andrews–Gordon identity) for all integers $1 \le a \le k$.
- **Adjustment**: Both `andrews_gordon_formal` and `andrews_gordon_analytic` (`Papers/arxiv-2312.15677/Defs.lean`) carry the explicit hypothesis `hk : 2 ≤ k`, matching the underlying library lemmas `PowerSeries.andrewsGordonSum_eq_gordonProduct_mul_partitionSeries` and `QSeries.tsum_andrewsGordon`. The excluded case $k = 1, a = 1$ is the trivial identity $1 = 1$ (empty multisum and empty product over $n \not\equiv 0, \pm 1 \pmod 3$).
