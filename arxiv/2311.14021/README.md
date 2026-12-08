# The Fourth Positive Element in the Greedy $B_h$-Set (`arXiv:2311.14021v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Melvyn B. Nathanson and Kevin O'Bryant's paper
*"The fourth positive element in the greedy $B_h$-set"* (`arXiv:2311.14021v1`).

## Formalization Notes

**Authors:** Melvyn B. Nathanson and Kevin O'Bryant  
**Source:** `arXiv:2311.14021v1` (https://arxiv.org/abs/2311.14021; *Journal of Integer Sequences* 27 (2024), Article 24.7.3, pp. 1–10)

None.

## Source & Attribution

- **Title:** The fourth positive element in the greedy $B_h$-set
- **Authors:** Melvyn B. Nathanson and Kevin O'Bryant
- **Copyright:** Copyright © 2023 Melvyn B. Nathanson and Kevin O'Bryant (retained under the Creative Commons Attribution 4.0 International license)
- **Source:** https://arxiv.org/abs/2311.14021 (`arXiv:2311.14021v1`, submitted November 23, 2023; published in *Journal of Integer Sequences* 27 (2024), Article 24.7.3, pp. 1–10)
- **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties:** The original work is provided "as-is" and "as-available" without representations or warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice:** The Lean 4 modules (`Papers/arxiv_2311_14021/` and `Papers/arxiv_2311_14021/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2311.14021v1`, translating the paper's mathematical definitions, lemmas, theorems, and proofs into machine-checked Lean 4 code. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, lemma, theorem, and proof of `arXiv:2311.14021v1` — together with the cited initial-term results $a_0(h) = 0$, $a_1(h) = 1$, $a_2(h) = h + 1$, $a_3(h) = h^2 + h + 1$, the geometric upper bound $a_k(h) \le \sum_{i=0}^{k-1} h^i$, and the $h = 1$ and $h = 2$ (shifted Mian–Chowla) specializations — is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms or unproved assumptions.

For each integer $h \ge 1$, a set $A \subseteq \mathbb{N}$ is an additive $B_h$-set (`Set.IsAddSidonOfOrder A h 1`) if every integer has at most one representation as an unordered sum of $h$ elements of $A$ (equivalently, sorted $h$-tuples in $A$ with equal sums coincide). The greedy $B_h$-sequence $\{a_k(h)\}_{k \ge 0}$ (`Nat.greedyBhSeq h`) starts at $a_0(h) = 0$ and inductively defines $a_{k+1}(h)$ as the least positive integer $b \notin \{a_0(h), \dots, a_k(h)\}$ (equivalently, the least integer $b > a_k(h)$) such that $\{a_0(h), \dots, a_k(h), b\}$ remains a $B_h$-set. The main theorem of the paper (`Papers.arxiv_2311_14021.greedyBhSeq_four`) proves that for every integer $h \ge 1$,
$$a_4(h) = \begin{cases} \dfrac{1}{2}\bigl(h^3 + 3h^2 + 3h + 1\bigr) & \text{if } h \text{ is odd,} \\[6pt] \dfrac{1}{2}\bigl(h^3 + 2h^2 + 3h + 2\bigr) & \text{if } h \text{ is even,} \end{cases}$$
or equivalently in closed floor-function form (`Papers.arxiv_2311_14021.greedyBhSeq_four_eq_div_add`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_eq_floor_rat`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_eq_floor_real`),
$$a_4(h) = \left\lfloor \frac{h + 3}{2} \right\rfloor h^2 + \left\lfloor \frac{3h}{2} \right\rfloor + 1.$$

## Section-to-Module Mapping

| Paper Section / Item | Module | Main Lean Declarations |
|:--- |:--- |:--- |
| Section 1: $B_h$-sets, greedy construction, $h = 1$, $h = 2$ (shifted Mian–Chowla), geometric upper bound, and $a_0(h), a_1(h), a_2(h), a_3(h)$ | `PaperLib.Combinatorics.Additive.GreedyHigherSidon` | `Set.isAddSidonOfOrder_one_iff_monotone_sum_eq`, `Nat.IsBhExt`, `Nat.greedyBhSeq`, `Nat.greedyBhSet`, `Nat.isAddSidonOfOrder_greedyBhSet`, `Nat.greedyBhSeq_one_left`, `Nat.greedyBhSeq_two_add_one`, `Nat.greedyBhSeq_le_sum_pow`, `Nat.greedyBhSeq_lt_pow_add_two_mul_pow`, `Nat.greedyBhSeq_one_right`, `Nat.greedyBhSeq_two_right`, `Nat.greedyBhSeq_three_right` |
| Section 1: Main theorem (Theorem 1), floor-function formula, strict monotonicity at $k = 4$, and concrete evaluations | `Papers.arxiv_2311_14021.FourthElement` | `Papers.arxiv_2311_14021.greedyBhSeq_four`, `Papers.arxiv_2311_14021.greedyBhSeq_four_of_odd`, `Papers.arxiv_2311_14021.greedyBhSeq_four_of_even`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_rat`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_real`, `Papers.arxiv_2311_14021.greedyBhSeq_four_eq_div_add`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_eq_floor_rat`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_eq_floor_real`, `Papers.arxiv_2311_14021.greedyBhPrefix_four`, `Papers.arxiv_2311_14021.greedyBhSeq_four_lt_succ` |
| Section 2: Lower bound for $a_4(h)$ (Lemma 1 and interval unions (1)–(13)) | `Papers.arxiv_2311_14021.LowerBound` | `Papers.arxiv_2311_14021.greedyBhFourForbidden`, `Papers.arxiv_2311_14021.mem_greedyBhFourForbidden_of_linear_eq`, `Papers.arxiv_2311_14021.Icc_yint_subset_greedyBhFourForbidden`, `Papers.arxiv_2311_14021.Icc_xint_subset_greedyBhFourForbidden`, `Papers.arxiv_2311_14021.greedyBhFourInterval`, `Papers.arxiv_2311_14021.Icc_odd_subset_greedyBhFourForbidden`, `Papers.arxiv_2311_14021.Icc_even_subset_greedyBhFourForbidden`, `Papers.arxiv_2311_14021.greedyBhSeq_four_ge`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_ge_rat` |
| Section 3: Upper bound for $a_4(h)$ (Lemma 2 and equation reductions (14), (17), (18)) | `Papers.arxiv_2311_14021.UpperBound` | `Papers.arxiv_2311_14021.greedyBhFourFactor`, `Papers.arxiv_2311_14021.two_mul_greedyBhFourFactor`, `Papers.arxiv_2311_14021.mul_greedyBhFourFactor_eq`, `Papers.arxiv_2311_14021.not_exists_reduced_eq_greedyBhFourFactor`, `Papers.arxiv_2311_14021.not_exists_collision_greedyBhFourFactor`, `Papers.arxiv_2311_14021.isBhExt_mul_greedyBhFourFactor`, `Papers.arxiv_2311_14021.greedyBhSeq_four_le`, `Papers.arxiv_2311_14021.cast_greedyBhSeq_four_le_rat` |
| Paper Umbrella | `Papers.arxiv_2311_14021` | Re-exports `FourthElement`, `LowerBound`, and `UpperBound` |

## Verification Commands

```bash
lake build --no-ansi -q PaperLib.Combinatorics.Additive.GreedyHigherSidon Papers.arxiv_2311_14021
lake exe runLinter --no-build PaperLib.Combinatorics.Additive.GreedyHigherSidon Papers.arxiv_2311_14021
lake exe axioms --module Papers.arxiv_2311_14021
```
