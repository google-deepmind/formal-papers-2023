# Formalization of `arXiv:2303.03762v4` (Furuya–Tsuchiya)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A New Strategy for Finding Spanning Trees without Small Degree Stems*
- **Author(s)**: Michitaka Furuya, Shoichi Tsuchiya
- **Copyright**: Copyright © 2023 Michitaka Furuya, Shoichi Tsuchiya (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03762 (`arXiv:2303.03762v4`); DOI: https://doi.org/10.37236/13074; The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers Michitaka Furuya and Shoichi Tsuchiya's paper on `[2, k]`-spanning trees (`[2, k]`-STs) and homeomorphically irreducible spanning trees (HISTs), pinned to `arXiv:2303.03762v4` (Part2_202505.tex, together with figures fig2.tex and fig-Gkn.tex, published in *The Electronic Journal of Combinatorics*, DOI `10.37236/13074`).

Every theorem, proposition, lemma, claim, and extremal graph construction proved in `Part2_202505.tex` (Theorems 1–3, Lemmas 4–7, Propositions 8–9, and Claims 3.1–3.7, 4.1–4.3)—together with the two cited background minimum-degree theorems (Albertson–Berman–Hutchinson–Thomassen Theorem B and Furuya–Saito–Tsuchiya Theorem C)—is formalized in Lean 4 without `sorry` strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). All declarations for the paper reside inside `namespace Papers.arxiv_2303_03762`, built on shared universe-polymorphic `SimpleGraph` APIs in `PaperLib/Combinatorics/SimpleGraph/IrreducibleSpanningTree/`.

**Scope notes**:
- Section 1 recalls Ito–Tsuchiya's degree-sum criterion (Theorem A: every connected graph of order $n \ge 8$ with $\sigma_2(G) \ge n - 1$ admits a HIST) purely as historical context (unused in the proofs). Its large-order regime $n \ge 295$ follows directly from Theorem 1 (`Papers.arxiv_2303_03762.exists_isHIST_of_sigmaTwo_sub_one_of_large`), while the remaining small-order cases $8 \le n \le 294$ from the separate 2022 paper are not formalized here.

## Formalization Notes

- In the proof of Theorem 3 in `Part2_202505.tex` (lines 1227–1230), $\sqrt{p_n}$ is a minor typographical subscript slip for $\sqrt{p_k}$. All theorem statements and the formalized proof in `Papers/arxiv_2303_03762/DegreeProductTheorem.lean` use $p_k$.

## Shared Library Modules (`PaperLib/`)

Reusable paper-independent simple graph theory is formalized under `PaperLib/Combinatorics/SimpleGraph/IrreducibleSpanningTree/`:

- [`Defs.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/IrreducibleSpanningTree/Defs.lean):
  degree-sum invariant `SimpleGraph.sigmaTwo`, degree-product invariant `SimpleGraph.piTwo`, `[2, k]`-spanning trees (`SimpleGraph.IsStemFreeTree`, `SimpleGraph.IsSpanningStemFreeTree`), HISTs (`SimpleGraph.IsHIST`), rooted parent trees (`SimpleGraph.parentTree`), and the threshold constant `SimpleGraph.stemFreeConst` ($c_k = \sqrt{k(k-1)(k + 2\sqrt{2k} + 2)}$ with $c_2 = 4$).
- [`CutBound.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/IrreducibleSpanningTree/CutBound.lean):
  cut-vertex count `SimpleGraph.cutVertexCount`, the end-block inductive inequality `SimpleGraph.cutVertexCount_add_card_connectedComponent_sub_one_le` (Lemma 4: $\mathrm{cut}(G) + \mathrm{compo}(G) - 1 \le 2\sqrt{n}$), and non-cut-vertex neighborhood extraction `SimpleGraph.exists_subset_neighborSet_sdiff_ncard_connected` (Lemma 5).
- [`MinDegree.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/IrreducibleSpanningTree/MinDegree.lean):
  full proofs from first principles of Furuya–Saito–Tsuchiya's minimum-degree theorem `SimpleGraph.exists_isSpanningStemFreeTree_of_stemFreeConst_mul_sqrt_le_minDegree` (Theorem C) and Albertson–Berman–Hutchinson–Thomassen's HIST theorem `SimpleGraph.exists_isHIST_of_four_mul_sqrt_two_mul_le_minDegree` (Theorem B).

## Paper Module & Theorem Map (`Papers/arxiv_2303_03762/`)

Root entry module: [`Papers/arxiv_2303_03762/`](Papers/arxiv_2303_03762/) (`Papers.arxiv_2303_03762`).

| Module | Source correspondence | Key declarations (`Papers.arxiv_2303_03762.*`) |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2303_03762/Defs.lean) | §1, §1.1, §3 Proposition 8 & exceptional family (`fig2.tex`) | `IsCutset`, `IsBlockingSet`, `IsExceptionalPartition` (`(L1)`–`(L5)`), `IsExceptionalGraph`, `exceptionalFamily` ($\mathcal{G}_{k,n}$), `connected_and_sigmaTwo_eq_of_mem_exceptionalFamily`, `canonicalExceptionalGraph`, `IsGoodTree`, `IsSpanningGoodTree` |
| [`Thresholds.lean`](Papers/arxiv_2303_03762/Thresholds.lean) | §1 $n_0(k)$, $n_1(k)$, $p_k$; §3 `(N1)`, `(N'1)`–`(N'3)`; §4 `(M1)`–`(M3)` | `degSumOrderThreshold0`, `degSumOrderThreshold0_two` (`295`), `degSumOrderThreshold1`, `degSumOrderThreshold1_two` (`1091`), `degProdConst`, `degProdConst_eq_sq`, `one_lt_stemFreeConst_mul_sub`, `sqrt_degProdConst_sub_mul_sub`, `div_lt_degProdConst` |
| [`SharpnessGraph.lean`](Papers/arxiv_2303_03762/SharpnessGraph.lean) | §3 Proposition 9 sharpness graph $G'_{k,n}$ (`fig-Gkn.tex`) | `IsSharpnessPartition`, `IsSharpnessGraph`, `sharpnessGraph`, `sharpnessGraph_connected`, `sharpnessGraph_sigmaTwo`, `not_exists_isBlockingSet_sharpnessGraph`, `not_exists_isSpanningStemFreeTree_sharpnessGraph`, `sharpnessGraph_two_1091` |
| [`ForestGluing.lean`](Papers/arxiv_2303_03762/ForestGluing.lean) | §2 spanning good forest assembly & gluing | `exists_spanningGoodForest_of_singletonGoodTree`, `exists_spanningGoodForest_of_star_and_components`, `exists_isSpanningStemFreeTree_of_coreTree_and_forest`, `exists_isSpanningStemFreeTree_of_coreTree_and_componentForests`, `exists_isSpanningStemFreeTree_of_coreTree_and_componentGoodTrees` |
| [`KeyLemmas.lean`](Papers/arxiv_2303_03762/KeyLemmas.lean) | §1 Theorems B & C; §2 Lemmas 4–7 (cut-vertex, forest, and good-tree lemmas) | `exists_spanningGoodForest`, `exists_isSpanningGoodTree`, `exists_isSpanningStemFreeTree_of_goodTree_compl` |
| [`SmallCliqueSetup.lean`](Papers/arxiv_2303_03762/SmallCliqueSetup.lean) | §3 `(G1)`/`(G2)` setup & Claims 3.1–3.4 | `DegSumCase1`, `DegSumCase2`, `smallDegSet`, `DominatesComps`, `card_component_eq_one_of_case1`, `card_component_le_three_of_case2`, `card_component_le_two_of_case2_of_ncard_le`, `exists_isSpanningStemFreeTree_of_singleton_dominates`, `compNeighbors`, `card_component_eq_one_and_compNeighbors_eq_of_case2` |
| [`DegreeSumClaims.lean`](Papers/arxiv_2303_03762/DegreeSumClaims.lean) | §3 `(S1)`–`(S3)` optimal dominating sets, Case 1 (Claims 3.5–3.6), & Claim 3.7 | `IsMinDomSet`, `degSum`, `IsOptimalDomSet`, `exists_isOptimalDomSet`, `exists_isSpanningStemFreeTree_of_optimal_ncard_eq_one`, `exists_isSpanningStemFreeTree_of_two_comps_all_le` |
| [`DegreeSumCase2.lean`](Papers/arxiv_2303_03762/DegreeSumCase2.lean) | §3 Case 2 ($\lvert \tilde{S} \rvert \in \{2, 3\}$) | `exists_isSpanningStemFreeTree_of_case2_large_smallDegSet`, `exists_isSpanningStemFreeTree_of_case2_small_smallDegSet` |
| [`DegreeProductTheorem.lean`](Papers/arxiv_2303_03762/DegreeProductTheorem.lean) | §4 Theorem 3 (degree-product setup, Claims 4.1–4.3, & main theorem) | `degProdLowDegSet`, `isClique_degProdLowDegSet`, `card_connectedComponent_compl_degProdLowDegSet_lt`, `le_ncard_neighborSet_of_degProd`, `exists_isSpanningStemFreeTree_of_degProdConst_mul_le_piTwo`, `exists_isHIST_of_degProdConst_two_mul_le_piTwo` |
| [`DegreeSumMain.lean`](Papers/arxiv_2303_03762/DegreeSumMain.lean) | §1 Theorems 1 & 2, $n \ge 295$ Theorem A corollary, & non-vacuity/sharpness witnesses | `exists_isSpanningStemFreeTree_of_degSumCase`, `exists_isSpanningStemFreeTree_iff_not_exists_iso_exceptionalFamily`, `exists_isHIST_iff_not_exists_iso_exceptionalFamily`, `exists_isHIST_of_sigmaTwo_sub_one_of_large`, `exists_isSpanningStemFreeTree_iff_not_exists_isBlockingSet`, `exists_isHIST_iff_not_exists_isBlockingSet`, `witness_thm2_pos_noncomplete`, `witness_thm2_exceptional`, `witness_thm3_pos_noncomplete`, `witness_thm4_min_order`, `witness_thm4_noncomplete` |

## Verification

Verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using scoped `lake build --no-ansi -q`, `lake exe runLinter --no-build`, `lake exe module-system`, and `lake exe axioms --module`.
