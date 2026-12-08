# Large Lower-Bound Trees for the Radio Number (`arXiv:2303.06432`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Devsi Bantva and P L Vihol, *"Some techniques to find large lower bound trees for the radio number"* (`arXiv:2303.06432`, `NCETDM_Paper_DM-275.tex` and `Fig1.pdf`). All declarations live inside `namespace Papers.arxiv_2303_06432` and are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Some techniques to find large lower bound trees for the radio number*
- **Author(s)**: Devsi Bantva, P L Vihol
- **Copyright**: Copyright © 2023 Devsi Bantva, P L Vihol (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06432 (`arXiv:2303.06432v1`; `SOURCE_LICENSE.txt` records `Publication Date: 2023-03-11` and `Journal: arXiv math.CO`, leaving an explicit `vN` version suffix blank, and `arxiv_metadata.json` is not present).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.
- Built directly on canonical `Mathlib` and `PaperLib` carriers:
  - `SimpleGraph`, `SimpleGraph.IsTree`, `SimpleGraph.starGraph`, `SimpleGraph.pathGraph`, `SimpleGraph.diam` (`Mathlib.Combinatorics.SimpleGraph.*`);
  - `SimpleGraph.IsRadioLabeling`, `SimpleGraph.radioNumber` (`PaperLib.Combinatorics.SimpleGraph.RadioLabeling`);
  - `SimpleGraph.IsL21Labeling`, `SimpleGraph.labelSpan`, `SimpleGraph.lambdaNumber` (`PaperLib.Combinatorics.SimpleGraph.DistanceLabeling`);
  - `SimpleGraph.distWeight`, `SimpleGraph.graphWeight`, `SimpleGraph.weightCenterSet`, `SimpleGraph.centroidDist`, `SimpleGraph.totalCentroidDist`, `SimpleGraph.IsTree.InSameBranch`, `SimpleGraph.IsTree.commonAncestorLevel` (`PaperLib.Combinatorics.TreeCentroid.{Defs,Basic}` and `PaperLib.Combinatorics.SimpleGraph.TreeSplitting`);
  - `SimpleGraph.PointedWedgeVertex`, `SimpleGraph.multiWedge`, `SimpleGraph.multiWedgeVertexMap`, `SimpleGraph.multiWedge_isTree_iff` (`PaperLib.Combinatorics.ForestArboricity.Wedge`);
  - `SimpleGraph.doubleStar`, `SimpleGraph.doubleStarCommIso`, `SimpleGraph.ncard_leafSet_doubleStar` (`PaperLib.Combinatorics.Caterpillar.Basic`).
- All compiled definitions, preliminaries (Theorems 2.1, 2.2, 2.3 for nontrivial trees `n ≥ 2`), constructions (`*₁`, `*₂`, `T_{w_k}`, `T_{S_k}`, `T_{D_k}`), Observation 3.1, Algorithms 1–3, Theorems 3.2–3.4, and every concrete optimal radio labeling in the Section 3 Example (`Fig1.pdf`) are formalized, together with Lean counterexamples and repairs for minor source discrepancies in [`Errata.lean`](Papers/arxiv_2303_06432/Errata.lean).

## Module Map

| Module | Source Coverage | Key Declarations (`Papers.arxiv_2303_06432.*`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2303_06432/` | Package entry point | Re-exports all 12 submodules below |
| [`RadioLabeling.lean`](Papers/arxiv_2303_06432/RadioLabeling.lean) | Section 1 (`def:rn`, `L(2,1)`-labelings) | `isRadioLabeling_diam_iff_dist`, `maxLabel`, `radioNumber_le_maxLabel`, `IsOptimalRadioLabeling`, `exists_isOptimalRadioLabeling`, `exists_sorted_equiv_of_isRadioLabeling`, `isRadioLabeling_diam_iff_isL21Labeling_of_diam_eq_two`, `radioNumber_diam_eq_lambdaNumber_of_diam_eq_two` |
| [`WeightCenter.lean`](Papers/arxiv_2303_06432/WeightCenter.lean) | Section 2, Theorems 2.1–2.3 (`thm:lb`, `thm:ub`) | `centerParity`, `treeRadioLowerBound`, `IsLowerBoundTree`, `IsTree.two_mul_totalCentroidDist_add_card_eq_of_pair`, `IsTree.liu_lowerBound_eq_treeRadioLowerBound`, `IsTree.treeRadioLowerBound_le_radioNumber`, `IsTree.liu_lowerBound_le_radioNumber`, `IsLowerBoundOrder`, `labelingOfOrder`, `IsTree.radioNumber_eq_treeRadioLowerBound_iff` |
| [`LiuCharacterization.lean`](Papers/arxiv_2303_06432/LiuCharacterization.lean) | Section 2, Theorem 2.1 (`eq:lb0`), singleton bounds | `InSameBranch`, `InDifferentBranches`, `IsLiuLowerBoundOrder`, `IsTree.liu_lowerBound_eq_iff`, `IsLowerBoundOrder.two_mul_centroidDist_le_diam_add_one`, `two_le_diam_of_singleton_weightCenter_of_isLowerBoundOrder`, `two_mul_totalCentroidDist_le_of_singleton_lowerBound` |
| [`RootWedge.lean`](Papers/arxiv_2303_06432/RootWedge.lean) | Section 3 `*₁` (`T_{w_k}`), Observation 3.1 `(a)–(c)` | `card_pointedWedgeVertex`, `multiWedge_dist_map_{root,same,diff}`, `diam_le_multiWedge_diam`, `weightCenterSet_multiWedge`, `centerParity_multiWedge`, `centroidDist_multiWedge_{root,map}`, `totalCentroidDist_multiWedge`, `graphWeight_multiWedge` |
| [`LeafAttach.lean`](Papers/arxiv_2303_06432/LeafAttach.lean) | Section 3 `*₂`, `T_{S_k}`, `T_{D_k}`, Observation 3.1 `(a)` | `LeafAttachVert`, `leafAttach`, `leafAttachEmbed`, `leafAttach_isTree`, `starTree`, `doubleStarTree`, `card_starTree`, `card_doubleStarTree` |
| [`StarDoubleStarBounds.lean`](Papers/arxiv_2303_06432/StarDoubleStarBounds.lean) | Observation 3.1 `(b),(d),(e)`, `S_k, D_k ∈ 𝒯_{lb}` | `diam_add_two_le_starTree`, `diam_add_three_le_doubleStarTree`, `weightCenterSet_{starTree,doubleStarTree}`, `centroidDist_{starTree,doubleStarTree}_*`, `totalCentroidDist_{starTree,doubleStarTree}`, `isLowerBoundTree_starGraph`, `isLowerBoundTree_doubleStar` |
| [`RootWedgeTheorem.lean`](Papers/arxiv_2303_06432/RootWedgeTheorem.lean) | Section 3 Algorithm 1 & Theorem 3.2 (`thm:Twk`, `rn:Twk`) | `multiWedgeOrder`, `multiWedgeOrder_isLowerBoundOrder`, `multiWedge_isLowerBoundTree`, `radioNumber_multiWedge_add`, `radioNumber_multiWedge` |
| [`StarTreeTheorem.lean`](Papers/arxiv_2303_06432/StarTreeTheorem.lean) | Section 3 Algorithm 2 & Theorem 3.3 (`thm:TSk`, `rn:TSk`) | `starTreeOrder`, `starTreeOrder_isLowerBoundOrder`, `starTree_isLowerBoundTree`, `radioNumber_starTree` |
| [`DoubleStarTheorem.lean`](Papers/arxiv_2303_06432/DoubleStarTheorem.lean) | Section 3 Algorithm 3 & Theorem 3.4 (`thm:TDk`, `rn:TDk`) | `doubleStarLeaf`, `doubleStarTreeOrder`, `doubleStarTreeOrder_isLowerBoundOrder`, `doubleStarTree_isLowerBoundTree`, `radioNumber_doubleStarTree` |
| [`ExamplesBase.lean`](Papers/arxiv_2303_06432/ExamplesBase.lean) | Section 3 Example (`Fig1.pdf`: `T₁`, `T₂`, `T_{w₂}`) | `pathGraph_dist_eq`, `fig1T1`, `fig1T1_radioNumber`, `fig1LabelT1_optimal`, `fig1T2`, `fig1T2_radioNumber`, `fig1LabelT2_optimal`, `fig1Tw2`, `fig1Tw2_radioNumber`, `fig1LabelTw2_optimal` |
| [`Examples.lean`](Papers/arxiv_2303_06432/Examples.lean) | Section 3 Example (`Fig1.pdf`: `T`, `T_{S₃}`, `T_{D₂}`) | `fig1T`, `fig1T_radioNumber`, `fig1LabelT_optimal`, `fig1TS3`, `fig1TS3_radioNumber`, `fig1LabelTS3_optimal`, `fig1TD2`, `fig1TD2_radioNumber`, `fig1LabelTD2_optimal` |
| [`Errata.lean`](Papers/arxiv_2303_06432/Errata.lean) | Source discrepancy counterexamples and witnesses | `erratum_thm21_thm22_K1`, `erratum_eq163_P4`, `erratum_P3_in_lowerBoundTrees`, `erratum_obs31de_centers`, `erratum_obs31de_fig1_centers`, `erratum_alg1_index_offset`, `erratum_thm32_two_alpha_le_diam` |

## Formalization Notes

See [Formalization Notes](#formalization-notes) and [`Errata.lean`](Papers/arxiv_2303_06432/Errata.lean) for full details and Lean counterexample theorems covering the omitted `n ≥ 2` hypothesis on `K₁`, the bicentral identity sign slip on `P₄`, `P₃ ∈ 𝒯_{lb}`, center cases in Observation 3.1 `(c)–(e)`, Algorithm 1's index offset, the `2α ≤ d` intermediate step in Theorem 3.2's proof (sharpened to `2α ≤ d + 1`), and Theorem 3.4's final center-copy layer.

Source inspected: `NCETDM_Paper_DM-275.tex` and `Fig1.pdf` (`arXiv:2303.06432`; note `SOURCE_LICENSE.txt` omits an explicit `vN` version suffix and `arxiv_metadata.json` is not present).

All errata below are minor, repairable discrepancies or proof-step slips; every main result of the paper (Theorems 2.1–2.3 for nontrivial trees `n ≥ 2`, Observation 3.1 properly scoped, Theorems 3.2–3.4, and Section 3 Example / `Fig1.pdf`) holds and is formalized without `sorry` in `Papers/arxiv_2303_06432/` under standard Lean axioms. Concrete Lean counterexample and verification theorems live in [`Errata.lean`](Papers/arxiv_2303_06432/Errata.lean).

1. **`n ≥ 2` (`Nontrivial V`) boundary condition omitted in Theorems 2.1 and 2.2 (`NCETDM_Paper_DM-275.tex:123`, `:156`)**:
   - Line `:123` states Theorem 2.1 for any `n`-vertex tree `T` without excluding `K₁` (`n = 1, d = 0, w(K₁) = 0`), on which $\operatorname{rn}(K_1) = 0 < 1 = (n - 1)(d + 1) + 1 - 2w(T)$ and condition `(2)` requiring a vertex $v$ at distance $L_{w^*}(v) = 1$ fails. Line `:156` states Theorem 2.2 for `d ≥ 2`, while on `K₁` (`d = 0`), $lb(K_1) = 1 > 0 = \operatorname{rn}(K_1)$ (whereas on `K₂`, `d = 1`, both bounds hold with equality `1 = 1`).
   - Formalized witness: `Papers.arxiv_2303_06432.erratum_thm21_thm22_K1` (`Errata.lean`). Theorems 2.1–2.3 (`IsTree.treeRadioLowerBound_le_radioNumber`, `IsTree.liu_lowerBound_le_radioNumber`, `IsTree.radioNumber_eq_treeRadioLowerBound_iff`, `IsTree.liu_lowerBound_eq_iff`) assume `[Nontrivial V]` (`n ≥ 2`).

2. **Wrong sign in the bicentral identity `L(T) = w(T) + n/2` (`NCETDM_Paper_DM-275.tex:163`)**:
   - Line `:163` states that when $W(T) = \{w, w'\}$, $L(T) = w(T) + n/2$. On $P_4$, $W(P_4) = \{1, 2\}$, $L(P_4) = 2$, $w(P_4) = 4$, and $n = 4$, giving $2 \neq 4 + 4/2 = 6$. The true relation is $2L(T) + n = 2w(T)$, i.e. $L(T) = w(T) - n/2$.
   - Formalized counterexample and sharp repair: `Papers.arxiv_2303_06432.erratum_eq163_P4` (`Errata.lean`) and `Papers.arxiv_2303_06432.IsTree.two_mul_totalCentroidDist_add_card_eq_of_pair` (`WeightCenter.lean`).

3. **`P₃ ∈ 𝒯_{lb}` contradicts the blanket exclusion of `P_{2k+1}` (`k ≥ 1`) (`NCETDM_Paper_DM-275.tex:188`)**:
   - Line `:188` asserts that *"P_{2k+1} are not lower bound paths"* and repeats *"a path $P_{2k+1}\;(k \geq 1)$ is not a lower bound tree"*. At $k = 1$, $P_3$ is isomorphic to the $2$-star $S_2$, with $\operatorname{rn}(P_3) = lb(P_3) = 3$, so $P_3 \in \mathcal{T}_{lb}$. (Odd paths $P_{2k+1}$ with $k \ge 2$ do fail to be lower-bound trees.)
   - Formalized counterexample: `Papers.arxiv_2303_06432.erratum_P3_in_lowerBoundTrees` (`Errata.lean`).

4. **Missing domain restrictions in Observation 3.1 `(c)–(e)` (`NCETDM_Paper_DM-275.tex:204–206`)**:
   - Observation 3.1 `(c)` (`:204`) writes $L_{T_{w_k}}(u) = L_{T_i}(u)$ "for any $u \in V(T_{w_k})$" without qualifying $u \in V(T_i)$.
   - Observation 3.1 `(d)` (`:205`) and `(e)` (`:206`) assert $L_{T_{S_k}}(u) = L_T(u) + 1$ "for any $u \in V(T_{S_k})$" and $L_{T_{D_k}}(u) = L_T(u) + 1$ "for any $u \in V(T_{D_k})$", omitting the newly added star center $w$ of $T_{S_k}$ and centers $w_1, w_2$ of $T_{D_k}$, at which $L(u) = 0 \neq L_T(w_0) + 1 = 1$. The `+ 1` formula holds on the attached copies of $T$ (`centroidDist_starTree_embed`, `centroidDist_doubleStarTree_embed`), while the centers satisfy `centroidDist = 0` (`centroidDist_starTree_root`, `centroidDist_doubleStarTree_root_{left,right}`).
   - Formalized counterexamples: `Papers.arxiv_2303_06432.erratum_obs31de_centers` and `Papers.arxiv_2303_06432.erratum_obs31de_fig1_centers` (`Errata.lean`).

5. **Algorithm 1 index offset error (`NCETDM_Paper_DM-275.tex:229`)**:
   - Line 5 of Algorithm 1 (`:229`) sets $t \leftarrow j + \sum_{z=1}^{i} n_{z-1}$ (with $n_0 = 0$) for $1 \le i \le k$ and $1 \le j \le n_i - 1$. Because the branch centers $w_1, \dots, w_k$ are all identified with $u_0 = w$, block $i$ contains only $n_i - 1$ new vertices; summing $n_{z-1}$ rather than $n_{z-1} - 1$ shifts indices for $i \ge 2$ by $+(i - 1)$, skipping indices (e.g., index `4` on `fig1Tw2`) and exceeding $|V(T_{w_k})| - 1$ (reaching `10` on `fig1Tw2`). `RootWedgeTheorem.lean` (`multiWedgeOrder`) uses the exact prefix sum of $(n_z - 1)$.
   - Formalized witness: `Papers.arxiv_2303_06432.erratum_alg1_index_offset` (`Errata.lean`).

6. **False intermediate inequality `2α ≤ d` in the proof of Theorem 3.2 (`NCETDM_Paper_DM-275.tex:242`)**:
   - In the proof of Theorem 3.2 (`:242`), for $u_l \in V(T_i)$, $u_m \in V(T_j)$, and $\alpha = \max\{L_{T_{w_k}}(u_a) : l < a < m\}$, the text asserts $2\alpha \le d$ and uses $-(l - m - 1)(d + 1 - 2\alpha) \le 0$. When $d = \operatorname{diam}(T_{w_k})$ is odd and $T_{w_k}$ has a unique weight center, an asymmetric branch can reach level $\alpha = (d + 1)/2$, so $2\alpha = d + 1 > d$. For instance, combining the five-vertex spider $S(2, 1, 1)$ (`spider211`) with $S_2 = P_3$ satisfies all hypotheses of Theorem 3.2 and yields a lower-bound tree $W$ of diameter $3$ whose Algorithm 1 ordering attains $2\alpha = 4 > 3 = d$. The sharp bound is $2\alpha \le d + 1$ (`IsLowerBoundOrder.two_mul_centroidDist_le_diam_add_one` in `LiuCharacterization.lean`), which makes $(d + 1 - 2\alpha) \ge 0$ true and leaves Theorem 3.2 valid.
   - Formalized counterexample and sharp bound: `Papers.arxiv_2303_06432.erratum_thm32_two_alpha_le_diam` (`Errata.lean`) and `Papers.arxiv_2303_06432.IsLowerBoundOrder.two_mul_centroidDist_le_diam_add_one` (`LiuCharacterization.lean`).

7. **Sign/index typos and omitted final center-copy layer in Proofs of Theorems 3.2–3.4 (`NCETDM_Paper_DM-275.tex:218, :242, :270, :298, :323, :351–352`)**:
   - Lines `:218, :242, :270, :323` write `-(l - m)` instead of `-(m - l)` when quoting condition `(b)` of Theorem 2.3 (and similarly interchange `l - m` vs `m - l` and $S_{i,j}$ subscripts at `:242`, and `u_t, u_{t+1}` vs `x_t^s` at `:218, :298, :352`).
   - Lines `:351–352` (proof of Theorem 3.4) treat $u_i, u_j$ in interior copies of $T$ ($1 \le t \le n_0 - 1$) and omit the final copy-of-center layer $x^s$ (corresponding to $t = n_0$ in Algorithm 3, i.e., `p = Fintype.card V - 1` in `DoubleStarTheorem.lean`), where $L_{T_{D_k}}(x^s) = 1$, $d_{T_{D_k}}(u_i, x^s) = L_{T_{D_k}}(u_i) + 1$, and $j - i - 1 \ge 2k - 1 \ge 3$ completes the inequality.
