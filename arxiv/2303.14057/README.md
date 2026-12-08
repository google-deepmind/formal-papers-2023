# Reciprocals of Thinned Exponential Series (`arXiv:2303.14057v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All items below refer to the compiled source `4-arxiv-submission-2.tex` (`arXiv:2303.14057v2`, dated `2023-03-24`) of John Engbers, David Galvin, and Cliff Smyth, *"Reciprocals of thinned exponential series"*. Each discrepancy is accompanied by a compiling Lean 4 counterexample on genuine mathematical carriers under all standing assumptions of the paper and a sharp amended theorem.

---

### 1. Run-Weight Formula in Example 3.14 (`4-arxiv-submission-2.tex`, ll. 531–534)

- **Compiled source statement**: For $A \cup B = \{1\} \cup [5, \infty)$ (so $A = \{1, 5, 7, 9, \ldots\}$ and $B = \{6, 8, 10, \ldots\}$), Example 3.14 states that maximal increasing runs use blocks of sizes $1$ and $5$ only, that no block of size $5$ can have a block of size $1$ to its right, and hence that the single-run weight is $w_\ell = \lfloor \ell / 5 \rfloor + 1$.
- **Note**: Because $2 \notin A \cup B$, the integer $1$ is a top endpoint ($1 \in A$ with $2 \notin A \cup B$). Under the involution (Section 3.1, Algorithm: Case $r = 2$, Case C at l. 310), two adjacent singleton blocks in increasing order form a frozen pair rather than merging into a block of size $2 \notin A \cup B$. Consequently, a block of size $5$ may be followed on the right by an even number of singleton blocks (paired into adjacent size-$2$ freeze-skip pairs), and valid single-run block-size compositions of $\ell$ correspond to compositions of $\ell$ into parts from $\{2, 5\}$ with an optional leading part $1$. At $\ell = 7$, there are $3$ valid single-run partitions ($1/2/3/4/5/6/7$, $1/2/34567$, and $12345/6/7$, with block-size compositions $[1,1,1,1,1,1,1]$, $[1,1,5]$, and $[5,1,1]$), so $w_7 = 3$, whereas $\lfloor 7 / 5 \rfloor + 1 = 2$.
- **Lean counterexamples & repair (`Papers/arxiv_2303_14057/SpecializationsR2.lean`)**:
  - `Papers.arxiv_2303_14057.errata_example_3_14_weight_seven` proves `weightR2 ({1} ∪ {a ∈ oddPosSet | 5 ≤ a}) {b ∈ evenPosSet | 6 ≤ b} 7 = 3 ∧ 7 / 5 + 1 = 2`.
  - `Papers.arxiv_2303_14057.errata_example_3_14_third_fixed_partition` verifies on `OrderedSetPartition (Finset.Icc 1 7)` that $P = 12345/6/7$ satisfies all standing assumptions (`A ⊆ oddPosSet`, `B ⊆ evenPosSet`, `1 ∈ A`, `IsOddEnded A B`), has increasing underlying permutation $1234567$, is `(A, B)`-good (`IsABGood A B P`), and is fixed by `involutionR2 A B`.
  - `Papers.arxiv_2303_14057.example_3_14_weightR2_repaired` proves for all $\ell \in \mathbb{N}$ that `weightR2 ({1} ∪ {a ∈ oddPosSet | 5 ≤ a}) {b ∈ evenPosSet | 6 ≤ b} ℓ` equals the number of positive compositions of $\ell$ into parts in $\{2, 5\}$ with an optional leading part $1$.

---

### 2. Base Block Size in Theorem 1.5 (`4-arxiv-submission-2.tex`, l. 172)

- **Compiled source statement**: For parameters $b \ge 1$ and $r \ge 2$, $A \subseteq \mathcal{O}^* = \{b, b(r+1), b(2r+1), \ldots\}$, $B \subseteq \mathcal{E}^* = \{br, 2br, \ldots\}$ with $b \in A$ and $A \cup B$ stretched odd-ended, Theorem 1.5 states that $c_n$ counts ordered set partitions of $[n]$ *"whose blocks are either size $1$ or size that is an endpoint of the stretched maximal intervals"*.
- **Note**: In the $b$-blowup construction (Section 4.1 and Definition 4.4, ll. 754–764), each element of $[n/b]$ is blown up to a block of size $b$, so the base block size is $b$ rather than $1$. When $b > 1$ and $b \nmid n$, no ordered set partition has block sizes in $A \cup B$, so $c_n = 0$, whereas ordered set partitions of $[n]$ into blocks of size $1$ still exist (e.g. for $b = 2, r = 2, A = \{2\}, B = \emptyset$, and $n = 1$, $c_1 = 0$, while $[1]$ has $1$ ordered set partition into blocks of size $1$).
- **Lean counterexample & repair (`Papers/arxiv_2303_14057/StretchedInterpretations.lean`)**:
  - `Papers.arxiv_2303_14057.errata_thm_odd_endedstretched_b2_n1` proves `(1 : ℚ) * PowerSeries.coeff 1 (PowerSeries.invOfUnit (PowerSeries.thinnedExp ℚ {2} ∅) 1) = 0` while the cardinality of ordered set partitions of `Finset.Icc 1 1` whose blocks all have size `1` is `1`.
  - `Papers.arxiv_2303_14057.thm_odd_endedstretched` and `Papers.arxiv_2303_14057.cor_partitioninterp_stretched` formalize the amended statement with base block size $b$ matching Definition 4.4 (`IsStretchedGood`).

---

### 3. Odd-Degree Remainder Indices in the Proof of Theorem 5.4 (`4-arxiv-submission-2.tex`, ll. 962 & 980)

- **Compiled source statement**: In the proof of Theorem 5.4 for $f(x) = 1 - x + \frac{x^2}{2!} - \frac{x^3}{3!} + \sum_{k \text{ even}, k \ge 6} \frac{x^k}{k!}$ and $g(x) = 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!} + \sum_{k \ge 4} a^k x^k$ with $a = 1/2$, line 962 writes for $n \ge 4$:
  $$[x^{2n+1}] f(x) g(x) \le a^{2n+1} f(1/a) + \frac{1}{3!(2n-3)!} + \frac{1}{(2n-1)!},$$
  and line 980 writes the inductive step as
  $$a^{2n+3} f(1/a) + \frac{1}{3!(2n-1)!} + \frac{1}{(2n+1)!} \le \frac{1}{4}\left(a^{2n+1} f(1/a) + \frac{1}{2!(2n-3)!} + \frac{1}{(2n-1)!}\right) < 0.$$
- **Note**: In the convolution $[x^{2n+1}] f(x) g(x) = \sum_{k=0}^{2n+1} ([x^k] f(x))([x^{2n+1-k}] g(x))$, the terms with $k \ge 2n - 2$ and $[x^k] f(x) \ne 0$ occur at $k = 2n - 2$ (contributing $\frac{1}{(2n-2)!} \cdot \frac{1}{3!}$) and $k = 2n$ (contributing $\frac{1}{(2n)!} \cdot 1$), whereas $k = 2n - 1$ and $k = 2n + 1$ are odd ($\ge 5$) so $[x^k] f(x) = 0$. The true remainder terms are therefore $\frac{1}{3!(2n-2)!} + \frac{1}{(2n)!}$ (which matches the $n = 4$ numerical check at line 971), rather than $\frac{1}{3!(2n-3)!} + \frac{1}{(2n-1)!}$. At $n = 4$ and $a = 1/2$, the printed expressions $(1/2)^9 f(2) + \frac{1}{3! \cdot 5!} + \frac{1}{7!}$ and $\frac{1}{4}\bigl((1/2)^9 f(2) + \frac{1}{2! \cdot 5!} + \frac{1}{7!}\bigr)$ are strictly positive rather than negative.
- **Lean counterexamples & repair (`Papers/arxiv_2303_14057/AnalyticCases.lean`)**:
  - `Papers.arxiv_2303_14057.odd_unrepaired_bound_pos_at_four` proves `0 < (1 / 2) ^ (2 * 4 + 1) * f2AtTwo + 1 / (3! * (2 * 4 - 3)!) + 1 / (2 * 4 - 1)!` and `0 < (1 / 4) * ((1 / 2) ^ (2 * 4 + 1) * f2AtTwo + 1 / (2! * (2 * 4 - 3)!) + 1 / (2 * 4 - 1)!)`.
  - `Papers.arxiv_2303_14057.coeff_two_mul_add_one_thinnedExp_two_mul_g2_le`, `Papers.arxiv_2303_14057.odd_bound_neg_of_four_le`, and `Papers.arxiv_2303_14057.thm_analytic2` establish the repaired odd-degree bound $\frac{1}{3!(2n-2)!} + \frac{1}{(2n)!}$, its inductive negativity for all $n \ge 4$, and Theorem 5.4.

## Source & Attribution

- **Title**: *Reciprocals of thinned exponential series*
- **Author(s)**: David Galvin, John Engbers, Clifford Smyth (listed on the title page of `4-arxiv-submission-2.tex` as John Engbers, David Galvin, and Cliff Smyth)
- **Copyright**: Copyright © 2023 David Galvin, John Engbers, Clifford Smyth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14057 (`arXiv:2303.14057v2`, `4-arxiv-submission-2.tex`, `2023-03-24`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of Engbers, Galvin, and Smyth, *"Reciprocals of thinned exponential series"* (`arXiv:2303.14057v2`, `4-arxiv-submission-2.tex`), inside `namespace Papers.arxiv_2303_14057` and exported via `Papers/arxiv_2303_14057/`.

- **Axioms**: Every theorem and lemma in `Papers.arxiv_2303_14057` and its supporting `PaperLib` modules is proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.
- **Open Conjecture 1.7**: Conjecture 1.7 is an open problem in the source paper. It is formalized as the canonical `Prop` definition `Combinatorics.ThinnedExpReciprocalConjecture` in `PaperLib.Combinatorics.Analytic.ThinnedExp` (proved equivalent to the paper's formulation in `conj_sufficient_iff_thinnedExpReciprocalConjecture`), reduced to the extremal initial-gap series $(A_m, B_m)$ (`lem_conjreduce`, `cor_sufficientreduce`), and proved unconditionally under standard Lean axioms for $m = 1$ (`thm_analytic`, `conj_sufficient_m_one`) and $m = 2$ (`thm_analytic2`, `conj_sufficient_m_two`).
- **Source Discrepancies (`## Formalization Notes`)**: Three minor statement discrepancies in `arXiv:2303.14057v2` (`4-arxiv-submission-2.tex`)—concerning the run weight $w_\ell$ in Example 3.14, the base block size $b$ vs. $1$ in Theorem 1.5, and the odd-degree remainder indices in the proof of Theorem 5.4—are documented in `## Formalization Notes` together with compiling Lean counterexamples and adjusted formulations.

## Supporting `PaperLib` Modules

Reusable, paper-independent infrastructure developed for this formalization lives in three `PaperLib` leaf modules:

1. `PaperLib.Combinatorics.Analytic.ThinnedExp` (`PaperLib/Combinatorics/Analytic/ThinnedExp.lean`): thinned exponential series `PowerSeries.thinnedExp` over commutative $\mathbb{Q}$-algebras, unit-inverse non-negativity and monotonicity criteria (`PowerSeries.hasNonnegCoeffs_invOfUnit_of_mul_eq_one_sub`, `PowerSeries.hasNonnegCoeffs_invOfUnit_thinnedExp_of_sub_eq`), and `Combinatorics.ThinnedExpReciprocalConjecture`.
2. `PaperLib.Combinatorics.Enumerative.OrderedSetPartition` (`PaperLib/Combinatorics/Enumerative/OrderedSetPartition.lean`): `Combinatorics.OrderedSetPartition s`, block operations (`snoc`, `dropLast`, `mergeLast`, `splitLast`), order-isomorphism transport (`transport`, `sortedUnderlying`), multinomial shape counting, and the exponential generating function reciprocal identity (`Combinatorics.coeff_invOfUnit_egf_eq_sum`).
3. `PaperLib.Combinatorics.NoncommSymmetricFunction.RunTheorem` (`PaperLib/Combinatorics/NoncommSymmetricFunction/RunTheorem.lean`): maximal non-decreasing runs and run compositions of words and permutations, ribbon run counts $\beta(L)$, completed noncommutative symmetric functions, Gessel's Run Theorem, and its exponential specialization (`NSym.coeff_invOfUnit_egf_eq_sum_betaCount`).

## Paper Modules (`Papers/arxiv_2303_14057/`)

| Module | Source correspondence (`4-arxiv-submission-2.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| `Defs.lean` | Sec. 1–4 definitions, signed partition formula (ll. 119–127), Def. 1.2, Conj. 1.7 | `IsOddEnded`, `isTop`, `isBottom`, `IsStretchedOddEnded`, `validPartitions`, `posPartitions`, `negPartitions`, `factorial_mul_coeff_invOfUnit_thinnedExp_eq_sub`, `conj_sufficient_iff_thinnedExpReciprocalConjecture` |
| `AnalyticCases.lean` | Sec. 5.3: Lemma 5.1, Cor. 5.2, Thm. 5.3, Thm. 5.4, $m = 5$ obstruction | `lem_conjreduce`, `cor_sufficientreduce`, `thm_analytic`, `conj_sufficient_m_one`, `thm_analytic2`, `conj_sufficient_m_two`, `odd_unrepaired_bound_pos_at_four`, `not_exists_a_m_five` |
| `InvolutionR2.lean` | Sec. 3.1 (`r = 2` involution $i_n$, Cases A–E), Remark 3.2, Example 3.4 | `involutionR2`, `sortedUnderlying_involutionR2`, `involutionR2_involutive`, `negBlockCount_involutionR2`, `involutionR2_example_Icc6`, `involutionR2_example_Icc9` |
| `RunTheoremProofs.lean` | Sec. 1 Thm. 1.1, `{1, 5, 6, 7}` OGF witness; Sec. 6 Thm. 6.1–Cor. 6.4 | `thm_Gessel`, `isOddEnded_witness_1567`, `thm_run_theorem`, `cor_run_theorem`, `thm_ogf_reciprocal`, `cor_ogf_reciprocal`, `thm_odd_endedstretched_via_run_theorem` |
| `CombinatorialR2.lean` | Sec. 1 Thm. 1.4; Sec. 3.1 Lemma 3.3; Sec. 3.2 Def. 3.5, Cor. 3.6 | `lem_topbottomelts`, `IsABGood`, `abGoodPartitions`, `cor_partitioninterp`, `thm_odd_ended` |
| `SpecializationsR2.lean` | Sec. 3.2–3.3: Defs. 3.8–3.9, Lemma 3.10, Cor. 3.12, Gessel `[2m - 1]` & unthinned recoveries, Ex. 3.14 | `weightR2`, `permWeightR2`, `lem_w_sigma`, `cor_perminterp`, `gessel_truncation_recovery`, `unthinned_perm_interp`, `example_3_14_weightR2_repaired`, `errata_example_3_14_weight_seven` |
| `NecessaryAndLimitations.lean` | Sec. 1 & 5.1 Thm. 1.6; Sec. 5.2 limitation of permutation-preserving involutions | `thm_necessary`, `thm_necessary_real`, `coeff_two_mul_add_two_invOfUnit_thinnedExp_eq`, `not_exists_permPreserving_posFixed_involution` |
| `StretchedPrimitives.lean` | Sec. 4.1–4.2 $b$-element and $(r - 1)$-iterated split/merge primitives | `splitFinsetInit`, `splitFinsetTop`, `splitLastBlock`, `splitLastR`, `dropLastR`, `replacePrefixR`, `mergeLastR` |
| `StretchedInvolution.lean` | Sec. 4.1–4.2 $(b, r)$-stretched involution $i_n$ (Cases A1, A2, B1–B5, C1, C2, D), word invariance, validity | `CanRGroup`, `involutionStretched`, `involutionStretched_induct`, `sortedUnderlying_involutionStretched`, `involutionStretched_mem_validPartitions` |
| `StretchedInvolutionProps.lean` | Sec. 4.2 involutivity and sign-reversal of `involutionStretched` | `involutionStretched_involutive`, `negBlockCount_involutionStretched` |
| `StretchedEquivariance.lean` | Sec. 4.1–4.2 order-isomorphism transport, `(1, 2)` agreement, Examples 4.1–4.2 | `transport_orderIso_involutionStretched`, `involutionStretched_one_two_eq_involutionR2`, `involutionStretched_example_b3`, `involutionStretched_example_r6` |
| `StretchedInterpretations.lean` | Sec. 1 Thm. 1.5; Sec. 4.2 Lemma 4.3; Sec. 4.3 Def. 4.4, Cor. 4.5 | `lem_topbottomeltsstretched`, `IsStretchedGood`, `IsABrGood`, `cor_partitioninterp_stretched`, `thm_odd_endedstretched`, `errata_thm_odd_endedstretched_b2_n1` |
| `StretchedSpecializations.lean` | Sec. 4.3 Defs. 4.6–4.7, Cor. 4.8; Sec. 4.4 Gessel & David–Barton recoveries | `weightStretched`, `weightR`, `permWeightStretched`, `permWeightR`, `cor_perminterp_stretched`, `gessel_r_stretched_recovery`, `david_barton_recovery` |
| `PaperExamples.lean` | Concrete Examples 1.3, 2.1, 3.1, 3.7, 3.11, and 3.13 | `example_1_3_interval`, `example_1_3_four_intervals`, `example_2_1_items_1_and_2`, `example_3_1_cases`, `example_3_7_six_factorial_coeff`, `example_3_11_perm_weight`, `example_3_13_fixed_partitions` |
