# `arxiv_2306_10895` — Formalization Overview

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shoichi Kamada, *On the construction of a family of sets of positive
integers closed under taking subsets* (`arXiv:2306.10895v2`).

## Source & Attribution

- **Title**: *On the construction of a family of sets of positive integers closed under taking
  subsets*
- **Author(s)**: Shoichi Kamada
- **Copyright**: Copyright © 2023 Shoichi Kamada (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10895 (`arXiv:2306.10895v2`); arXiv math.CO (2023; v2
  2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_10895/`,
  `Papers/arxiv_2306_10895/*.lean`) and companion documentation (`README.md`,
  `formalization.yaml`) are an AI-generated mathematical formalization adapted from the source
  preprint, translating its definitions, statements, and proofs into Lean 4 with repaired
  hypotheses and compiling counterexamples where noted under `## Formalization Notes` below. No
  endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

This package formalizes the compiled LaTeX source
(`Construction2025.tex`, stopping at `\end{document}` and excluding
commented-out material; `arXiv:2306.10895v2`) strictly inside `namespace Papers.arxiv_2306_10895`,
with zero `sorry`s and standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).

All valid definitions, constructions, lemmas, propositions, theorems, remarks, and corollaries
from Sections 1–6 are proved faithfully; where a literal compiled-source statement or proof
identity fails under the stated hypotheses, a compiling standard-Lean-axioms counterexample or
disproof, sharp repaired theorem, and intended-domain non-vacuity witness are provided and
documented under `## Formalization Notes` below, with zero downstream results omitted.

## Formalization Notes

All line references below refer strictly to the compiled text of
`Construction2025.tex` (`arXiv:2306.10895v2`) prior to
`\end{document}`.

1. **Section 4, Eq. `(4.1)`–`(4.4)` (`Construction2025.tex:520-563`)**:
   Revision `v2` introduced `plusOp` ($\mathcal{J}^+$) and replaced Eq. `(4.2)` with
   $A \cap \mathcal{J}^+(A) = \emptyset$ (Eq. `(4.4)`), which coincides with
   `forbFamily J` whenever `J ∅ = ∅` and `Monotone J`
   (`Papers.arxiv_2306_10895.disjoint_plusOp_iff_mem_forbFamily`), and satisfies
   `plusOp (fun S ↦ S + S) A = A + A` (`Papers.arxiv_2306_10895.plusOp_add_eq`, confirming line
   548). Without monotonicity, `{A | A ∩ plusOp J A = ∅}` need not satisfy Condition `(I)`
   (`Papers.arxiv_2306_10895.not_isLowerSet_disjoint_plusOp_counterexample`). Moreover, line 553
   still prints $\mathcal{J} = \bigcup_{i=1}^\infty \mathcal{J}_i$ for $\mathcal{J}(A) = A + A$,
   which fails on $A = \{1, 2\}$ (`Papers.arxiv_2306_10895.sumOp_ne_iUnion_prefixOp_witness`;
   `Papers.arxiv_2306_10895.inter_iUnion_prefixOp_eq_empty` shows
   $A \cap \bigcup_{i=1}^\infty \mathcal{J}_i(A) = \emptyset$ identically, and
   `Papers.arxiv_2306_10895.iUnion_prefixOp_add_eq_sdiff` proves
   $\bigcup_{i=1}^\infty \mathcal{J}_i(A) = (A + A) \setminus A$).
2. **Section 4, Theorem 4.1 (Main Theorem, `Construction2025.tex:652-665`)**:
   Assuming only `J ∅ = ∅` and `IsLowerSet 𝒜`, `ℱ` need not map into `forbFamily J`,
   `Set.range (greedyF J)` need not satisfy Condition `(I)`
   (`Papers.arxiv_2306_10895.nonMono_greedyF_counterexample`, where `forbFamily J` is even
   `Perfect` and `IsLowerSet`), and `greedyF J` need not surject onto `𝒜` when `𝒜 ≠ forbFamily J`
   (`Papers.arxiv_2306_10895.greedyF_not_surjective_univ_witness`). Adding `Monotone J`,
   `CoInfiniteOnFinset J`, and `𝒜 = forbFamily J` yields `forbFamilyHomeomorph` and
   `isCantorSpace_forbFamily`.
3. **Section 4, Ultimate Completeness Definition (`Construction2025.tex:669-673`)**:
   Line 671 writes "for any $a \in \mathbb{N} \setminus A$" without "for all sufficiently large",
   contrasting with line 672 ($\sigma = \mathbf{w} \| \mathbf{1}_\infty$) and Sections 3, 5.2, and
   5.3. `Papers.arxiv_2306_10895.exists_ultimatelyComplete_not_forall_prefixOp` exhibits
   $A = \mathcal{F}_7(\chi_{\mathbb{N}_{\ge 2}})$ satisfying eventual ultimate completeness
   (`IsUltimatelyComplete`) while $1 \notin A$ and $1 \notin \bigcup_i \mathcal{J}_i^{(7)}(A)$. Under
   the eventual definition, `Papers.arxiv_2306_10895.isUltimatelyComplete_greedyF_iff_concatOnes`
   proves the exact equivalence with $\sigma = \mathbf{w} \| \mathbf{1}_\infty$.
4. **Subsection 5.1, Proposition 5.1 and Eq. `(5.1)` (`Construction2025.tex:741-773`)**:
   Revision `v2` moved Proposition 5.1 from the norm-$k$ subsection to Subsection 5.1
   and fixed Eq. `(5.1)` to $b \ge 2a_1 + 1$ (proved for `disjLinEqsOp` in
   `Papers.arxiv_2306_10895.greedyF_disjLinEqsOp_two_mul_last_ge` and for `normKOp k`, `k ≥ 7`, in
   `Papers.arxiv_2306_10895.greedyF_normKOp_two_mul_last_ge`). The
   fixed-point bound holds for disjunctions containing $x - 2y = 0$
   (`Papers.arxiv_2306_10895.fixedPoint_disjLinEqsOp_finite_and_lt_two_mul`, positive witness
   `Papers.arxiv_2306_10895.disjLinEqsOp_twoMulEq_singleton_witness`), whereas for conjunctions
   (`conjLinEqsOp`) the system $x_0 - 2x_1 = 0,\ x_0 + x_1 - 4x_2 = 0$ admits the infinite odd
   fixed point in `Papers.arxiv_2306_10895.conjLinEqsOp_fixedPoint_counterexample`.
5. **Subsection 5.2, Remark 5.2 on $\mathcal{J} = \mathrm{FS}$ (`Construction2025.tex:802-805`)**:
   Because `finiteSumsOp` is monotone, co-infinite on finite sets, and maps `∅` to `∅`,
   `Set.range (greedyF finiteSumsOp)` equals `forbFamily finiteSumsOp` and satisfies Condition `(I)`
   (`Papers.arxiv_2306_10895.isLowerSet_range_greedyF_finiteSumsOp`); non-monotone operators
   still witness the remark's first sentence (`nonMono_greedyF_counterexample`).
6. **Subsection 5.3, Eq. `(5.2)` and Proof of Proposition 5.3 (Limit/Partition Proposition,
   `Construction2025.tex:818-837, 922-967`)**:
   Eq. `(5.2)` (line 827) prints `$w_{a,i} \neq 0$` (normalized to `w ≠ 0`,
   matching $w_a$ on lines 818, 826, 836). Proposition 5.3 (lines 922–931) holds
   unconditionally (`tendsto_normKGSet_iterate`, `infinite_normKLimit`, `fixed_normKGSet_normKLimit`,
   `exists_partition_fixed_normKLimit` with $A_{\mathrm{fixed}} = \{a_1\}$), while the displayed
   proof identities on lines 943–952 fail at $k = 14, a = 4$
   (`Papers.arxiv_2306_10895.normKGSet_fourteen_four_nine_eq`,
   `Papers.arxiv_2306_10895.normKGSet_fourteen_four_ge_nine_counterexample`).
7. **Subsection 5.3, Proposition 5.4 (Ultimate Completeness Proposition,
   `Construction2025.tex:969-1032`, Eq. `(5.4)`)**:
   Even with $A \in \mathcal{A}_k$, $A \cup \{1\} \notin \mathcal{A}_{k-1}$, and a small-norm
   witness $(y, w_1) \in \mathbb{Z}^A \times \mathbb{Z}$ with $w_1 = 1$, iterating
   $\mathcal{G}_k$ may drop elements of $\operatorname{supp}(y)$ from $A_\infty$: at $k = 8$ with
   $A = \mathcal{F}_8(\chi_{3\mathbb{N}_+})$ and $y = 2e_3 - e_7$,
   `Papers.arxiv_2306_10895.exists_not_ultimatelyComplete_of_normK_conditions` verifies all three
   conditions while $A_\infty = 3\mathbb{N}_+$ and $\mathcal{F}_8(A_\infty) = A$ is not ultimately
   complete. Requiring $\operatorname{supp}(y) \subseteq A_\infty$ yields
   `Papers.arxiv_2306_10895.ultimatelyComplete_greedyF_normKLimit_of_limit_witness`, verified on
   the joint $k = 7$ witness
   `Papers.arxiv_2306_10895.ultimatelyComplete_greedyF_normKLimit_seven_ge_two_witness`.

## Section-to-Module Mapping

| Source section | Lean module | Key formalized items (`Papers.arxiv_2306_10895.*`) |
| :--- | :--- | :--- |
| Umbrella re-export | [`Papers/arxiv_2306_10895/`](Papers/arxiv_2306_10895/) | Re-exports all 12 submodules |
| Sections 1–2 (Condition `(I)`, metric `ρ`) | [`Preliminaries.lean`](Papers/arxiv_2306_10895/Preliminaries.lean) | `isLowerSet_setPNat_iff`, `charEquiv`, `firstDiffPos`, `rho`, `instMetricSpaceSetPNat`, `charEquivHomeomorph`, `nthPos` |
| Section 4 (`𝒥⁺`, greedy map `ℱ`, family `𝒜_𝒥`) | [`GeneralFramework.lean`](Papers/arxiv_2306_10895/GeneralFramework.lean) | `CoInfiniteOnFinset`, `forbFamily`, `prefixPlusOp`, `plusOp`, `disjoint_plusOp_iff_mem_forbFamily`, `isLowerSet_forbFamily`, `perfect_forbFamily`, `greedyF`, `lipschitz_greedyF`, `continuous_greedyF` |
| Section 4 (`𝒥_i`, inverse `𝒢`, Cantor space) | [`GeneralInverse.lean`](Papers/arxiv_2306_10895/GeneralInverse.lean) | `prefixOp`, `ternarySeq`, `nonStarSet`, `greedyG`, `continuous_greedyG`, `surjective_greedyG`, `greedyG_greedyF`, `greedyF_greedyG`, `forbFamilyHomeomorph`, `isCantorSpace_forbFamily` |
| Section 4 & Subsection 5.2 (`FS`, Eq. `(4.1)`–`(4.4)`) | [`UltimateCompleteness.lean`](Papers/arxiv_2306_10895/UltimateCompleteness.lean) | `IsUltimatelyComplete`, `concatOnes`, `isUltimatelyComplete_greedyF_iff_concatOnes`, `plusOp_add_eq`, `finiteSumsOp`, `IsUltimatelyCompleteFS`, `isLowerSet_range_greedyF_finiteSumsOp`, `inter_iUnion_prefixOp_eq_empty`, `sumOp_ne_iUnion_prefixOp_witness` |
| Section 3 (Sum-free sets, Calkin–Finch) | [`SumFree.lean`](Papers/arxiv_2306_10895/SumFree.lean) | `coInfiniteOnFinset_add`, `isSumFree_iff_inter_eq_empty`, `forbFamily_add_eq`, `sumFreeHomeomorph`, `isCantorSpace_sumFree`, `IsUltimatelyCompleteSumFree`, `calkinFinch_ultimatelyComplete_iff` |
| Subsection 5.1 (Finite sets of linear equations, Proposition 5.1) | [`LinearEquations.lean`](Papers/arxiv_2306_10895/LinearEquations.lean) | `HomLinEq`, `twoMulEq`, `linEqOp`, `disjLinEqsOp`, `conjLinEqsOp`, `isLowerSet_conjLinEqsFamily`, `disjLinEqsHomeomorph`, `isCantorSpace_disjLinEqsFamily`, `fixedPoint_finite_and_lt_two_mul_of_two_mul`, `greedyF_two_mul_last_ge`, `conjLinEqsOp_fixedPoint_counterexample` |
| Subsection 5.3 (Norm `k` operator & fixed points) | [`NormK.lean`](Papers/arxiv_2306_10895/NormK.lean) | `normKOp`, `normKFamily`, `normKFamily_eq_disjoint_plusOp`, `normKHomeomorph`, `isCantorSpace_normKFamily`, `fixedPoint_finite_and_lt_two_mul`, `greedyF_normKOp_two_mul_last_ge`, `greedyF_normKOp_singleton` |
| Subsection 5.3 (Dynamics, limit & ultimate completeness) | [`NormKDynamics.lean`](Papers/arxiv_2306_10895/NormKDynamics.lean) | `normKGSet`, `normKLimit`, `tendsto_normKGSet_iterate`, `infinite_normKLimit`, `fixed_normKGSet_normKLimit`, `exists_partition_fixed_normKLimit`, `ultimatelyComplete_greedyF_normKLimit_of_limit_witness`, `one_notMem_of_mem_normKFamily_not_insert` |
| Subsection 5.4 (Coprime sets, Sieve of Eratosthenes) | [`Coprime.lean`](Papers/arxiv_2306_10895/Coprime.lean) | `IsPairwiseCoprime`, `primeFactorsSet`, `coprimeOp`, `coprimeHomeomorph`, `isCantorSpace_pairwiseCoprime`, `primesPosSet`, `greedyF_coprimeOp_zeroConsOnes`, `greedyF_coprimeOp_allOnes` |
| Section 4 & Subsection 5.2 Remark counterexamples | [`FrameworkCounterexamples.lean`](Papers/arxiv_2306_10895/FrameworkCounterexamples.lean) | `nonMono_greedyF_counterexample`, `greedyF_not_surjective_univ_witness`, `not_isLowerSet_disjoint_plusOp_counterexample` |
| Section 4 & Subsection 5.3 counterexamples | [`NormKCounterexamples.lean`](Papers/arxiv_2306_10895/NormKCounterexamples.lean) | `normKGSet_fourteen_four_nine_eq`, `normKGSet_fourteen_four_ge_nine_counterexample`, `exists_ultimatelyComplete_not_forall_prefixOp` |
| Subsection 5.3 witnesses & ultimate-completeness counterexample | [`NormKWitnesses.lean`](Papers/arxiv_2306_10895/NormKWitnesses.lean) | `fixedPoint_seven_two_three`, `exists_not_ultimatelyComplete_of_normK_conditions`, `ultimatelyComplete_greedyF_normKLimit_seven_ge_two_witness` |
