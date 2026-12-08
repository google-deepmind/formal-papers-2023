# A few more Hadamard Partitioned Difference Families

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement, arithmetic, and witness discrepancies identified while formalizing Anamari Nakić, *A few more Hadamard Partitioned Difference Families* (`arXiv:2307.09852v1`, `main.tex`). Each entry gives the exact compiled source location, the discrepancy, a compiling Lean counterexample on genuine objects satisfying the applicable hypotheses, and the sharp amended statement formalized in Lean.

### 1. Section 4: Admissible Parameter Family with a Singleton Block (`main.tex:295-297`)

- **Source location**: Section 4, `main.tex:295-297` (`arXiv:2307.09852v1`).
- **Note**: For every $n \ge 2$, the paper states that
  $$\left(\frac{3^{2n-1}+1}{2}, \left[\frac{3^{2n-1}+3^n}{2}, \frac{3^{2n-1}-3^n}{2}, 1\right], \frac{3^{2n-1}+1}{4}\right)$$
  is an admissible parameter set for a HPDF. Here $v$ and $\lambda$ are halved an extra time: since $3^{2n-1} \equiv 3 \pmod 8$ for all $n \ge 1$, the block sizes sum to $k_1 + k_2 + 1 = 3^{2n-1} + 1 \ne \frac{3^{2n-1}+1}{2}$, $\lambda_{\text{printed}} = \frac{3^{2n-1}+1}{4}$ is always odd (violating Proposition 3.1(iii)), and $k_1^2 + k_2^2 + 1^2 \ne \lambda_{\text{printed}}(2\lambda_{\text{printed}} + 1)$. At $n = 2$, the printed formula produces $(14, [18, 9, 1], 7)$, whereas Table 3.1 (`main.tex:225`) correctly lists $(28, [18, 9, 1], 14)$.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_09852.printed_triple_not_admissible` (`PartialDifferenceNecessary.lean`): proves for all $n \ge 2$ that $k_1 + k_2 + 1 \ne v$, `Odd l`, and $k_1^2 + k_2^2 + 1^2 \ne l(2l+1)$.
  - `Papers.arxiv_2307_09852.printed_triple_two_not_admissible`, `not_isMulHPDF_printed_triple`, `not_isHPDF_printed_triple` (`PartialDifferenceNecessary.lean`): exhibit the concrete $n = 2$ discrepancy and prove no finite group admits an HPDF with the printed parameters.
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.repaired_triple_admissible` (`PartialDifferenceNecessary.lean`): proves that for all $n \ge 2$,
    $$\left(3^{2n-1}+1, \left[\frac{3^{2n-1}+3^n}{2}, \frac{3^{2n-1}-3^n}{2}, 1\right], \frac{3^{2n-1}+1}{2}\right)$$
    satisfies $k_1, k_2 > 0$, $v = 2\lambda$, $k_1 + k_2 + 1 = v$, $k_1^2 + k_2^2 + 1^2 = \lambda(2\lambda+1)$, `Even l`, and $2\lambda(2 \cdot 1 + 1) - 3 \cdot 1^2 = (3^n)^2$.

### 2. Section 4, Lemma 4.1 (`main.tex:306-310`): Omitted Regularity Hypotheses on PDSs

- **Source location**: Section 4, Lemma 4.1 (Ma's PDS dichotomy, `main.tex:304-310`, citing Proposition 3(d) of S. L. Ma (1994), `arXiv:2307.09852v1`).
- **Note**: After introducing $(v, k, \alpha, \beta)$-PDSs without requiring regularity ($0 \notin B$ and $-B = B$, i.e., $1 \notin B$ and $B^{-1} = B$), Lemma 4.1 is stated for an arbitrary $(v, k, \alpha, \beta)$-PDS whenever $\gamma := (\alpha - \beta)^2 + 4(k - \beta)$ is not a square. While line 305 refers in prose to non-trivial PDSs, regularity is omitted from both the PDS definition (`main.tex:301-302`) and Lemma 4.1 (`main.tex:306-310`). Without both regularity conditions (and group nontriviality $v \ge 2$), the dichotomy fails on non-trivial PDSs in non-trivial cyclic groups.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_09852.counterexample_ma_zmod_seven` (`PartialDifferenceNecessary.lean`): $B = \{1, 2, 4\} \subseteq \mathbb{Z}_7$ is a non-trivial $(7, 3, 1, 1)$-PDS satisfying $0 \notin B$ (failing $-B = B$) with non-square discriminant $\gamma = 8$, yet $7 \ne 4t + 1$ for all $t \in \mathbb{Z}$.
  - `Papers.arxiv_2307_09852.counterexample_ma_zmod_thirteen` (`PartialDifferenceNecessary.lean`): $B = \{0, 1, 3, 4, 9, 10, 12\} \subseteq \mathbb{Z}_{13}$ is a non-trivial, negation-closed ($-B = B$) $(13, 7, 4, 3)$-PDS (failing $0 \notin B$) with non-square discriminant $\gamma = 17$, yet $(13, 7, 4, 3) = (4t+1, 2t, t-1, t)$ has no integer solution $t$.
  - (Boundary note: `counterexample_ma_unit` also records that $\emptyset \subseteq \mathrm{Unit}$ is a regular $(1, 0, 0, 1)$-PDS with $\gamma = -3$, illustrating why non-triviality `Nontrivial G` is explicitly needed.)
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.IsRegularMulPDS.params_eq_of_not_isSquare` and `Papers.arxiv_2307_09852.IsRegularPDS.params_eq_of_not_isSquare` (`PartialDifferenceNecessary.lean`): prove the sharp dichotomy with `0 < t` for any regular PDS (`0 ∉ D`, `-D = D`) in any nontrivial finite group `[Nontrivial G]` (benchmarked on the Paley `(5, 2, 0, 1)`-PDS at `paleyFive_params_eq`).

### 3. Section 4, Proof of Corollary 4.3 (`main.tex:408-413`): Discriminant Sign Arithmetic

- **Source location**: Section 4, Proof of Corollary 4.3, `main.tex:408-413` (`arXiv:2307.09852v1`).
- **Note**: For a $(2\lambda, k_1, \alpha, \alpha + 1)$-PDS with $\alpha = k_1 - \lambda/2$ (and $\beta = \alpha + 1 = k_1 - \lambda/2 + 1$), the proof computes the PDS discriminant $\gamma = (\alpha - \beta)^2 + 4(k_1 - \beta)$ as $1 + 4(k_1 - k_1 + \frac{\lambda}{2}) = 2\lambda + 1$ (`main.tex:409`), dropping the $+1$ in $\beta = \alpha + 1$. The actual value is
  $$\gamma = 1 + 4\left(k_1 - \left(k_1 - \frac{\lambda}{2} + 1\right)\right) = 2\lambda - 3.$$
  Consequently, the deduction $6\lambda - 3 = 3(2\lambda - 1) = 3(\mu^2 - 2)$ from $2\lambda + 1 = \mu^2$ does not hold; for example, at the admissible triple $(28, [18, 9, 1], 14)$ ($\lambda = 14$, $k_1 = 18$, $\alpha = 11$, $\beta = 12$), both $\gamma = 2\lambda - 3 = 25 = 5^2$ and $6\lambda - 3 = 81 = 9^2$ are squares, whereas $2\lambda + 1 = 29$ is not.
- **Lean verification and complete proof of Corollary 4.3**:
  - `Papers.arxiv_2307_09852.pdsDiscriminant_three_block_even_eq` and `Papers.arxiv_2307_09852.corollary_discriminant_discrepancy_at_fourteen` (`PartialDifferenceNecessary.lean`): prove `pdsDiscriminant k₁ α (α + 1) = 2 * l - 3` whenever `2 * α + l = 2 * k₁`, and exhibit the $\lambda = 14$ numerical witness.
  - `Papers.arxiv_2307_09852.not_isMulHPDF_one_last`, `not_isHPDF_one_last`, `not_isMulHPDFOfSizes_one`, and `not_isHPDFOfSizes_of_card_three_of_one_mem` (`PartialDifferenceNecessary.lean`): Corollary 4.3 itself remains unconditionally true and is proved for all finite groups directly from the strongly regular Cayley graph multiplicity identity $(q^2 - 3)(2\lambda - 3) = 6$.

### 4. Section 5 (`main.tex:452-454`): Index-2 Subgroup Hypothesis in the Exclusion List

- **Source location**: Section 5, `main.tex:452-454` (applying Corollary 5.2, the Diophantine index-2 obstruction, `main.tex:439-450`, `arXiv:2307.09852v1`).
- **Note**: Corollary 5.2 (the Diophantine index-2 obstruction) proves that if a finite group $G$ admits a $(G, [k_1, \dots, k_t], \lambda)$-HPDF and $G$ **has a subgroup of index $2$**, then the Diophantine system $\sum x_i = \lambda$, $\sum 2x_i(k_i - x_i) = \lambda^2$ has a solution $0 \le s_i \le k_i$. Lines 452–454 then apply Corollary 5.2 unconditionally to state that none of the seven admissible multisets $[50, 20, 5, 1]$ ($v = 76$), $[52, 23, 2, 1, 1, 1]$ ($v = 80$), $[73, 38, 3, 2]$ ($v = 116$), $[77, 28, 8, 3]$ ($v = 116$), $[79, 31, 7, 3]$ ($v = 120$), $[81, 21, 16, 1, 1]$ ($v = 120$), and $[104, 35, 14, 3]$ ($v = 156$) can be the block-size multiset of an HPDF in any group $G$ (whereas the paper studies HPDFs in arbitrary finite groups, including non-abelian groups). For all even-order abelian groups and all finite groups of order $4p$ with prime $p \ge 5$ (covering $v = 76 = 4 \cdot 19$ and $v = 116 = 4 \cdot 29$), a subgroup of index $2$ always exists. However, finite groups of orders $80$, $120$, and $156$ need not possess a subgroup of index $2$, so Corollary 5.2 does not exclude the four multisets of orders $80$, $120$, and $156$ without assuming an index-2 subgroup.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_09852.GroupOrder80`, `fintypeCard_groupOrder80`, `groupOrder80_not_exists_index_two` (`IndexTwoObstruction.lean`): construct $\mathbb{F}_2^4 \rtimes \mathbb{Z}_5$ of order $80$ (matching `[52, 23, 2, 1, 1, 1]`) and prove it has no subgroup of index $2$.
  - `fintypeCard_sl25`, `sl25_not_exists_index_two` (`IndexTwoObstruction.lean`): prove $SL(2, 5)$ has order $120$ (matching `[79, 31, 7, 3]` and `[81, 21, 16, 1, 1]`) and no subgroup of index $2$.
  - `Papers.arxiv_2307_09852.GroupOrder156`, `fintypeCard_groupOrder156`, `groupOrder156_not_exists_index_two` (`IndexTwoObstruction.lean`): construct $\mathbb{Z}_{13} \times A_4$ of order $156$ (matching `[104, 35, 14, 3]`) and prove it has no subgroup of index $2$.
- **Amended statements**:
  - `Papers.arxiv_2307_09852.excludedIndexTwoTable_not_isMulHPDF_of_exists_index_two` (`excludedIndexTwoTable_not_isHPDF_of_exists_index_two`, `excludedIndexTwoTable_not_isMulHPDFOfSizes_of_exists_index_two`, `excludedIndexTwoTable_not_isHPDFOfSizes_of_exists_index_two`, `IndexTwoObstruction.lean`): exclude all seven multisets in `excludedIndexTwoTable` under the explicit hypothesis that $G$ possesses a subgroup of index $2$.
  - `Papers.arxiv_2307_09852.excludedIndexTwoTable_not_isMulHPDF_of_commGroup` and `excludedIndexTwoTable_not_isHPDF_of_addCommGroup` (`IndexTwoObstruction.lean`): exclude all seven multisets unconditionally in all finite commutative groups.
  - `Papers.arxiv_2307_09852.not_isMulHPDF_seventySix_or_hundredSixteen` (`not_isHPDF_seventySix_or_hundredSixteen`, `not_isMulHPDFOfSizes_seventySix_or_hundredSixteen`, `not_isHPDFOfSizes_seventySix_or_hundredSixteen`, `IndexTwoObstruction.lean`): exclude the three $v \in \{76, 116\}$ multisets unconditionally across all finite groups via Sylow theory (`exists_subgroup_index_two_of_card_eq_four_mul_prime`).

### 5. Subsection 6.3 (`main.tex:628`): Block $A = \{13\}$ vs $A = \{35\}$ in $\mathbb{Z}_{40}$

- **Source location**: Subsection 6.3, `main.tex:624-628` (`arXiv:2307.09852v1`).
- **Note**: Starting from the Singer $(40, 13, 4)$-difference set $D = \{1, 2, 3, 5, 6, 9, 14, 15, 18, 20, 25, 27, 35\} \subseteq \mathbb{Z}_{40}$ (`main.tex:624`), line 628 partitions $D$ as $A = \{13\}$, $B = \{5, 15, 25\}$, $C = \{1, 2, 3, 6, 9, 14, 18, 20, 27\}$. However, $13 \notin D$, whereas $D \setminus (B \cup C) = \{35\}$. With $A = \{13\}$, neither $\{A, B, C, \mathbb{Z}_{40} \setminus D\}$ (disjointness fails at $13$) nor $\{A, B, C, \mathbb{Z}_{40} \setminus (A \cup B \cup C)\}$ (does not have uniform difference count $20$) is a $(40, [1, 3, 9, 27], 20)$-HPDF.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_09852.thirteen_notMem_singerForty`, `not_isHPDF_zmod40_thirteen_compl_singerForty`, `not_isHPDF_zmod40_thirteen_sdiff` (`Examples24And40.lean`).
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.thirtyFive_mem_singerForty`, `isHPDF_zmod40_thirtyFive`, `isHPDFOfSizes_zmod40_thirtyFive` (`Examples24And40.lean`): prove that $A = \{35\}$ yields the intended cyclic $(40, [1, 3, 9, 27], 20)$-HPDF in $\mathbb{Z}_{40}$.

### 6. Section 7 (`main.tex:695`): Order of Minimal Order-24 Descendant at $n = 18$

- **Source location**: Section 7, `main.tex:694-695` (`arXiv:2307.09852v1`).
- **Note**: Applying the order-24 descendant corollary (`main.tex:687-692`, producing a $(48n + 24, [34^n, 4^{2n}, 2^{3n}, 24], 24)$-PDF in $G \times \mathbb{F}_{2n+1}$) at the smallest admissible $n = 18$ ($2n + 1 = 37$), line 695 prints the group order as $984$ instead of $888$: in fact $48 \cdot 18 + 24 = 24 \cdot 37 = 888$, and the block sizes sum to $34 \cdot 18 + 4 \cdot 36 + 2 \cdot 54 + 24 = 888 \ne 984$.
- **Lean counterexample**:
  - `Papers.arxiv_2307_09852.order24_printed_order_984_discrepancy` (`Descendants.lean`): proves $48 \cdot 18 + 24 = 888 \ne 984$, the multiset sum is $888$, and no finite group of order $984$ admits a PDF with block-size multiset $[34^{18}, 4^{36}, 2^{54}, 24]$.
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.order24_min_n_thirtyFour` and `Papers.arxiv_2307_09852.order24_thirtySeven_descendants` (`Descendants.lean`): confirm $n = 18$ ($v = 37$) is minimal positive and construct the $(888, [34^{18}, 4^{36}, 2^{54}, 24], 24)$-PDF in $G \times \mathbb{F}_{37}$ for all three order-24 groups.

### 7. Section 8, Proposition 8.1 (`main.tex:725-734`): Integer Sign in $k(k - 1) = \lambda(2\lambda - 1)$

- **Source location**: Section 8, Proposition 8.1 and proof, `main.tex:725-734` (`arXiv:2307.09852v1`).
- **Note**: Proposition 8.1 is stated for arbitrary integers $k, \lambda \in \mathbb{Z}$ (`If k and λ are integers such that k(k-1) = λ(2λ-1), then k - λ is a square`). In the proof (`main.tex:732-733`), from $d = \gcd(k, \lambda) > 0$ and $d(e - 2f) = g(f - e)$ with $\gcd(d, g) = 1$, line 733 deduces $d = f - e$ and $k - \lambda = d(e - f) = d^2$ without accounting for sign ($d = \pm(f - e)$). For negative integers satisfying $k(k - 1) = \lambda(2\lambda - 1)$, $k - \lambda = -d^2 < 0$, which is not a square in $\mathbb{Z}$.
- **Lean counterexample**:
  - `Papers.arxiv_2307_09852.pell_int_counterexample` (`Examples24And40.lean`): shows $(k, \lambda) = (-2, 2)$ satisfies $(-2)(-2 - 1) = 6 = 2(2 \cdot 2 - 1)$, while $-2 - 2 = -4$ is not a square in $\mathbb{Z}$.
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.pell_int_repaired` and `Papers.arxiv_2307_09852.pell_nat_square_sub` (`Examples24And40.lean`): prove for all $k, \lambda \in \mathbb{Z}$ with $k(k-1) = \lambda(2\lambda-1)$ that $|k - \lambda| = \gcd(k, \lambda)^2$, `IsSquare |k - l|`, and `IsSquare (k - l) ↔ 0 ≤ k`, and prove unconditionally for all $k, \lambda \in \mathbb{N}$ that $\lambda \le k$ and `IsSquare (k - l)`.

### 8. Section 8, Question 8.3 Algebraic Display (`main.tex:782`): Exponent $2n - 1$ vs $2n$

- **Source location**: Section 8, Question 8.3 admissibility verification, `main.tex:782` (`arXiv:2307.09852v1`).
- **Note**: When checking $\sum_{i=0}^{2n-1} q^i(q^i - 1) = \lambda(v - 1)$ for $v = \frac{q^{2n}-1}{q-1}$ and $\lambda = \frac{q^{2n}-1}{q+1}$, line 782 prints the intermediate numerator as
  $$\frac{q^{4n}-1}{q^2-1} - \frac{q^{2n}-1}{q-1} = \frac{(q^{2n}-1)(q^{2n-1}-q)}{q^2-1} = \lambda(v - 1),$$
  printing $q^{2n-1} - q$ instead of $q^{2n} - q$ (since $(q^{2n} + 1) - (q + 1) = q^{2n} - q$). For every $q \ge 2$ and $n \ge 1$, the printed expression is strictly less than $\lambda(v - 1)$; for example, at $q = 3, n = 1$, it evaluates to $0$ instead of $6$.
- **Lean counterexample**:
  - `Papers.arxiv_2307_09852.geomProg_printed_numerator_lt` (`Examples24And40.lean`): proves `((q^(2*n) - 1) * (q^(2*n - 1) - q)) / (q^2 - 1) < geomProgLambda q n * (geomProgSum q n - 1)` for all $q \ge 2, n \ge 1$, together with the $q = 3, n = 1$ values `0` and `6`.
- **Formalized statement**:
  - `Papers.arxiv_2307_09852.geomProg_mul_sub_one_eq_sum` and `Papers.arxiv_2307_09852.geomProg_mul_sub_one_eq_div` (`Examples24And40.lean`): prove the admissibility identity $\sum_{i=0}^{2n-1} q^i(q^i - 1) = \lambda(v - 1)$ for all $q \ge 1$ and $n \in \mathbb{N}$ (and in closed division form for $q \ge 2$).

## Source & Attribution

- **Title**: *A few more Hadamard Partitioned Difference Families*
- **Author(s)**: Anamari Nakić (arXiv metadata: Anamari Nakic)
- **Copyright**: Copyright © 2023 Anamari Nakic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09852 (`arXiv:2307.09852v1`, dated 2023-07-19); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Lean Code License**: Apache-2.0
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory formalizes Anamari Nakić, *A few more Hadamard Partitioned Difference Families* (`arXiv:2307.09852v1`) in Lean 4 (`v4.36.0`, `module` system), verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Every general definition and theorem is proved in full finite-group generality (for both multiplicative `[Group G]` and additive `[AddGroup G]` groups, without assuming commutativity), alongside concrete constructions and `Finpartition` characterizations.

### Formalization Notes

- **External computer-search remark (`main.tex:245`)**: Section 3 notes in prose that an exhaustive computer search ruled out the six "red" parameter sets in Table 3.1 (`(20, [1,2,3,14], 10)`, `(28, [1,9,18], 14)`, `(28, [3,6,19], 14)`, `(36, [3,4^2,25], 18)`, `(36, [1^5,6,25], 18)`, `(40, [1^4,4^2,28], 20)`). Of these, `(28, [1, 9, 18], 14)` follows unconditionally in Lean from Corollary 4.3 (`not_isMulHPDFOfSizes_one` / `not_isHPDFOfSizes_one`), while the remaining five red entries appear in the paper solely as a computational prose remark without a mathematical proof.
- **Index-2 subgroup exclusion list (`main.tex:452-454`)**: Corollary 5.2 (`IsMulHPDF.exists_index_two_diophantine_solution`, `IsHPDF.exists_index_two_diophantine_solution`) is proved for any finite group having a subgroup of index 2, and all seven parameter multisets in `excludedIndexTwoTable` fail the resulting Diophantine system (`excludedIndexTwoTable_no_solution`). Consequently, none of the seven multisets can arise in any finite group with an index-2 subgroup (`excludedIndexTwoTable_not_isMulHPDF_of_exists_index_two`), in particular any even-order finite abelian group (`exists_subgroup_index_two_of_even_commGroup`, `excludedIndexTwoTable_not_isMulHPDF_of_commGroup`, `excludedIndexTwoTable_not_isHPDF_of_addCommGroup`). For the three order-$4p$ parameter sets ($v = 76 = 4 \cdot 19$ and $v = 116 = 4 \cdot 29$), Sylow theory guarantees an index-2 subgroup unconditionally (`exists_subgroup_index_two_of_card_eq_four_mul_prime`), yielding unconditional nonexistence across all finite groups (`not_isMulHPDF_seventySix_or_hundredSixteen` and additive/partition variants). For the four remaining parameter sets of orders $v \in \{80, 120, 156\}$, finite groups without an index-2 subgroup exist — explicitly $\mathbb{F}_2^4 \rtimes \mathbb{Z}_5$ (`GroupOrder80`, `fintypeCard_groupOrder80`, `groupOrder80_not_exists_index_two`), $SL(2, 5)$ (`fintypeCard_sl25`, `sl25_not_exists_index_two`), and $\mathbb{Z}_{13} \times A_4$ (`GroupOrder156`, `fintypeCard_groupOrder156`, `groupOrder156_not_exists_index_two`) — so Corollary 5.2 excludes those four multisets under the hypothesis `∃ H : Subgroup G, H.index = 2`.
- **Unprinted order-36 witnesses (`main.tex:531-616`)**: Subsection 6.2 states explicit blocks for the first five groups of order 36 (`Group1`–`Group5`) and announces `(36, [3, 9, 24], 18)`-HPDFs in four additional groups (`Group6`–`Group9`) without printing their blocks. The formalization supplies verified explicit block partitions for all nine groups (including both the $\mathbb{Z}_2 \times (\mathbb{Z}_3^2 \rtimes \mathbb{Z}_2)$ and $\mathbb{Z}_2 \times (\mathbb{Z}_3 \rtimes D_6)$ realizations of Group 9) and proves all $\binom{9}{2} = 36$ pairwise non-isomorphisms (`nineOrder36HPDFs`).
- **Open questions (`main.tex:736-795`)**: Section 8 poses two open questions (`ExistsNonTrivialPellDS` and `ExistsGeomProgressionPDF`), which are defined as predicates without assuming or resolving them globally; the trivial `(4, 3, 2)`-Pell difference set, the first five nontrivial admissible Pell triples, the `(120, 35, 10)` complement arithmetic, the Hadamard characterization $v = 2\lambda \iff q = 3$, and positive realizations of `ExistsGeomProgressionPDF` for `(1, n)` ($n \ge 1$), `(3, 1)`, and `(3, 2)` are all verified.
- **Minor typographical notes in source**: Pure LaTeX typesetting typos (`main.tex:202` missing `+`; `main.tex:431` writing $B''_i - B_i$ for $B''_i - B'_i$; `main.tex:547,563,580,611` using an opening `{` in place of `(` on the first ordered pair of $B$; `main.tex:625` citing `Corollary 2.1` instead of `Proposition 2.1`; `main.tex:704` repeating `], 36`) are handled silently by standard reading; mathematical discrepancies together with compiling Lean disproofs and adjusted formulations are documented in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sections 1–2 (`main.tex:47-184`): difference multisets, PDF/HPDF definitions, complement counting (Propositions 2.1–2.2), two-block classification (Proposition 2.3) | [`DefsAndTwoBlocks.lean`](Papers/arxiv_2307_09852/DefsAndTwoBlocks.lean) | `IsMulDifferenceFamily`, `IsMulPDF`, `IsMulHPDF`, `IsMulPDFOfSizes`, `IsMulHPDFOfSizes`, `IsMulHadamardDifferenceSet` (plus additive variants), `isMulDifferenceSet_sdiff_univ`, `isMulHPDF_snoc_sdiff_iff`, `isSquare_sub_of_isMulDifferenceSet_of_even`, `two_block_isMulPDF`, `two_block_isMulHPDF`, `two_block_isMulHPDFOfSizes` |
| Section 3 (`main.tex:185-287`): elementary necessary conditions (Proposition 3.1), involution parity proof, admissible table, 3-block discriminant (Proposition 3.2) & `p ≡ 5 [MOD 6]` obstruction (Corollary 3.3) | [`NecessaryConditions.lean`](Papers/arxiv_2307_09852/NecessaryConditions.lean) | `IsMulHPDF.sum_eq_two_mul`, `IsMulHPDF.sum_sq_eq`, `IsMulHPDF.even_l`, `IsMulHPDF.even_l_of_involution`, `IsMulHPDF.even_l_via_cauchy`, `IsAdmissibleHPDFParams`, `smallAdmissibleHPDFTable_admissible`, `IsMulHPDF.three_blocks_real_formula`, `IsMulHPDF.three_blocks_not_prime_dvd_mod_six_eq_five`, `IsMulHPDF.three_blocks_notMem_excluded_sizes` |
| Section 4 (`main.tex:288-415`): PDS dichotomy (Lemma 4.1), 3-block singleton PDFs (Proposition 4.2), nonexistence of `(v, [k₁, k₂, 1], l)`-HPDFs (Corollary 4.3) | [`PartialDifferenceNecessary.lean`](Papers/arxiv_2307_09852/PartialDifferenceNecessary.lean) | `printed_triple_not_admissible`, `repaired_triple_admissible`, `counterexample_ma_zmod_seven`, `counterexample_ma_zmod_thirteen`, `IsRegularMulPDS.params_eq_of_not_isSquare`, `three_block_one_isMulPDF`, `pdsDiscriminant_three_block_even_eq`, `not_isMulHPDF_one_last`, `not_isMulHPDFOfSizes_one`, `not_isHPDFOfSizes_of_card_three_of_one_mem` |
| Section 5 (`main.tex:417-460`): index-2 subgroup identities (Proposition 5.1), Diophantine system (Corollary 5.2), 7 excluded multisets, abelian & index-2-free witnesses | [`IndexTwoObstruction.lean`](Papers/arxiv_2307_09852/IndexTwoObstruction.lean) | `IsMulHPDF.index_two_block_counts`, `IsMulHPDF.exists_index_two_diophantine_solution`, `excludedIndexTwoTable_no_solution`, `excludedIndexTwoTable_not_isMulHPDF_of_exists_index_two`, `exists_subgroup_index_two_of_card_eq_four_mul_prime`, `not_isMulHPDF_seventySix_or_hundredSixteen`, `exists_subgroup_index_two_of_even_commGroup`, `excludedIndexTwoTable_not_isMulHPDF_of_commGroup`, `groupOrder80_not_exists_index_two`, `sl25_not_exists_index_two`, `groupOrder156_not_exists_index_two` |
| Subsections 6.1 & 6.3 (`main.tex:462-529, 618-664`): three order-24 HPDFs (Subsection 6.1 and ratio rule) and cyclic order-40 HPDF (Subsection 6.3) | [`Examples24And40.lean`](Papers/arxiv_2307_09852/Examples24And40.lean) | `Semidirect24`, `semidirect_mul_inv_rule`, `isMulHPDF_semidirect24`, `isMulHPDF_sl23`, `isMulHPDF_zmod3_dihedral4`, pairwise non-isomorphisms, `singerForty`, `rdsForty`, `isRelativeDifferenceSet_rdsForty`, `not_isHPDF_zmod40_thirteen_*`, `isHPDF_zmod40_thirtyFive` |
| Subsection 6.2 (`main.tex:531-616`): nine non-isomorphic order-36 HPDFs | [`Examples36.lean`](Papers/arxiv_2307_09852/Examples36.lean) | `Group1`–`Group9`, `Group9Alt`, `group9Iso`, `isHPDF_group1`–`isHPDF_group2`, `isMulHPDF_group1`–`isMulHPDF_group9Alt`, `groupSignature_order36Group`, `order36Group_pairwise_not_mulEquiv`, `nineOrder36HPDFs` |
| Section 7 (`main.tex:667-713`): component rings `\mathbb{F}_v`, Buratti's descendant theorem, infinite descendant families & minimal examples | [`Descendants.lean`](Papers/arxiv_2307_09852/Descendants.lean) | `FiniteComponentRing`, `fintypeCard_finiteComponentRing`, `finiteComponentRingSixtyThreeEquiv`, `HasComponentsGt`, `buratti_isMulPDF_of_isMulHPDF`, `buratti_isPDF_of_isHPDF`, `order24_descendants`, `order24_thirtySeven_descendants`, `order24_printed_order_984_discrepancy`, `order36_descendants`, `order36_fortyNine_descendants`, `zmod40_descendants`, `zmod40_fiftyNine_descendants` |
| Section 8 (`main.tex:715-795`): Pell difference sets, Proposition 8.1, Questions 8.2–8.3 | [`Examples24And40.lean`](Papers/arxiv_2307_09852/Examples24And40.lean) | `IsPellDifferenceSet`, `IsPellDifferenceSet.exists_isHPDF`, `pell_int_counterexample`, `pell_int_repaired`, `pell_nat_square_sub`, `isPellDifferenceSet_zmod4`, `first_five_nontrivial_pell_triples`, `ExistsNonTrivialPellDS`, `ExistsGeomProgressionPDF`, `geomProg_mul_sub_one_eq_sum`, `geomProg_printed_numerator_lt`, `geomProg_hadamard_iff`, `existsGeomProgressionPDF_{one,three_one,three_two}` |
| Root umbrella module | [`Papers/arxiv_2307_09852/`](Papers/arxiv_2307_09852/) | Re-exports all seven submodules |

## Building

From the repository root:

```bash
lake build
```
