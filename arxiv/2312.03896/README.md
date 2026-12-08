# A Tight Threshold Bound for Search Trees with 2-way Comparisons (`arXiv:2312.03896v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Sunny Atalig, Marek Chrobak
- **Reference**: *Theoretical Computer Science*, 2025 (DOI: `10.1016/j.tcs.2025.115589`); `arXiv:2312.03896v1`
- **Lean Entrypoint**: `Papers.arxiv_2312_03896` ([`Papers/arxiv_2312_03896/`](Papers/arxiv_2312_03896/))

## Formalization Notes

None.

All theorems, lemmas, claims, rotations, and case analyses in Sunny Atalig and Marek Chrobak, *A Tight Threshold Bound for Search Trees with 2-way Comparisons* (`arXiv:2312.03896v1`) hold as stated under the paper's standing assumptions (nonnegative key weights and irreducibility / key normalization of search trees).

## Source & Attribution

- **Title**: *A Tight Threshold Bound for Search Trees with 2-way Comparisons*
- **Author(s)**: Sunny Atalig, Marek Chrobak
- **Copyright**: Copyright © 2023 Sunny Atalig, Marek Chrobak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03896 (`arXiv:2312.03896v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization is verified in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms. All paper-specific declarations live in `namespace Papers.arxiv_2312_03896`. The formalization covers every mathematical definition, preliminary lemma, rotation, cost identity, claim, case analysis, and the main theorem $\lambda^+ \le \frac{3}{7}$ (`Papers.arxiv_2312_03896.upperRootThreshold_le_three_sevenths`) proved in `arXiv:2312.03896v1`.

The general structural theory of 2-way comparison search trees—including set-test rotations (`SetTestTree`), irreducibility, key normalization, existence of optimal trees, order-dual reflection, side-weight monotonicity (Anderson, Kannan, Karloff, and Ladner 2002), the root-maximum-weight (RMLK) property, and the baseline threshold bounds $\lambda^+ \in [\frac{1}{4}, 1]$ and $\lambda^- \in [0, \frac{1}{3}]$—is proved under standard Lean axioms in `PaperLib.Combinatorics.SimpleGraph.ComparisonSearchTree`. The matching lower-threshold identity $\lambda^- = \frac{1}{4}$ and lower bound $\frac{3}{7} \le \lambda^+$ from Anderson et al. (2002), recalled in the introduction for background context, are not formalized here.

## Section-to-Module Mapping

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1–2 (Figure 1, Figure 3a–3b) & Sec. 3 (fracturing and structural reductions) | `Papers.arxiv_2312_03896.Preliminaries` | `Papers.arxiv_2312_03896.exampleTree`, `Papers.arxiv_2312_03896.exampleTree_cost_eq`, `Papers.arxiv_2312_03896.doubleOutcome1_isSearchTreeOn_of_isIrreducibleOn`, `Papers.arxiv_2312_03896.doubleOutcome2_isSearchTreeOn_of_isIrreducibleOn`, `Papers.arxiv_2312_03896.cost_filter_lt_add_ge`, `Papers.arxiv_2312_03896.exists_eqNode_of_ltNode_card_left_eq_one`, `Papers.arxiv_2312_03896.exists_eqNode_of_ltNode_card_right_eq_one`, `Papers.arxiv_2312_03896.exists_mkNode_nonleaf_neLt_of_three_le` |
| Sec. 2 (Lemma 2.1, Lemma 2.2, Figure 2) | `PaperLib.Combinatorics.SimpleGraph.ComparisonSearchTree` | `SetTestTree.rotate_isSearchTreeOn_iff_subset`, `TwoWaySearchTree.IsOptimalOn.hasMonotoneSideWeights`, `TwoWaySearchTree.IsOptimalOn.le_root_eqNode`, `TwoWaySearchTree.upperRootThreshold`, `TwoWaySearchTree.lowerRootThreshold` |
| Sec. 3 (Case 1, Figure 4; Case 2 small-$T_4$ subcases) | `Papers.arxiv_2312_03896.CaseOne` | `Papers.arxiv_2312_03896.caseOne_rotated_isSearchTreeOn`, `Papers.arxiv_2312_03896.caseOne_rotated_cost_diff`, `Papers.arxiv_2312_03896.caseOne_exists_eqNode`, `Papers.arxiv_2312_03896.caseTwo_card_one_T4_exists_eqNode`, `Papers.arxiv_2312_03896.caseTwo_card_two_T4_le` |
| Sec. 3 (Claim 3.1, Claim 3.2, Conditions (j1)–(j2), Cases 2.1–2.2, Figures 5–7) | `Papers.arxiv_2312_03896.CaseTwo` | `Papers.arxiv_2312_03896.sortThree`, `Papers.arxiv_2312_03896.caseTwo_r_lt_b2`, `Papers.arxiv_2312_03896.caseTwo_cost_le_of_j1`, `Papers.arxiv_2312_03896.caseTwo_cost_le_of_j2`, `Papers.arxiv_2312_03896.caseTwo_cost_le_zero_of_claim`, `Papers.arxiv_2312_03896.caseTwo_subcase1_exists_eqNode`, `Papers.arxiv_2312_03896.caseTwo_subcase2_exists_eqNode`, `Papers.arxiv_2312_03896.caseTwo_claim_exists_eqNode`, `Papers.arxiv_2312_03896.caseTwo_exists_eqNode` |
| Sec. 1 & Sec. 3 (Theorem 1.1) | `Papers.arxiv_2312_03896.ThresholdBound` | `Papers.arxiv_2312_03896.exists_normal_optimal_eqNode_of_three_sevenths`, `Papers.arxiv_2312_03896.exists_optimal_eqNode_of_three_sevenths`, `Papers.arxiv_2312_03896.exists_optimal_eqNode_of_three_sevenths_fin`, `Papers.arxiv_2312_03896.exists_optimal_eqNode_of_three_sevenths_Icc`, `Papers.arxiv_2312_03896.isUpperRootThreshold_three_sevenths`, `Papers.arxiv_2312_03896.upperRootThreshold_le_three_sevenths`, `Papers.arxiv_2312_03896.upperRootThreshold_mem_Icc`, `Papers.arxiv_2312_03896.boundaryFive_exists_optimal_eqNode` |
