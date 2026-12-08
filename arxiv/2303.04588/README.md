# The Group Vertex Magicness of Unicyclic and Bicyclic Graphs (`arXiv:2303.04588v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Qianfen Liao and Weijun Liu, *The group vertex magicness of unicyclic and
bicyclic graphs* (`arXiv:2303.04588v2`), covering every compiled definition, lemma, proposition,
theorem, and corollary in Sections 1–4 under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with verified counterexamples and adjusted formulations logged in
`## Formalization Notes`.

## Formalization Notes

The notes below record verified statement discrepancies observed in the compiled LaTeX source
(`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex`,
`arXiv:2303.04588v2`, Qianfen Liao and Weijun Liu, *The group vertex magicness of unicyclic and
bicyclic graphs*). Every counterexample and adjusted formulation below is proved in Lean 4 under standard
Lean axioms.

1. **Theorem 3.3 (`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex:268–271`,
   `arXiv:2303.04588v2`) — omitted pure cycles `C_6` and `C_7`**
   - *Source statement*: Claims that a unicyclic graph `G` of diameter `3` is group vertex magic if
     and only if `G = G_1(p_1, p_2, p_3)` with `p_i ≥ 1` odd for `1 ≤ i ≤ 3`.
   - *Discrepancy*: Every `2`-regular cycle `C_k` (`k ≥ 3`) is group vertex magic by Proposition 2.2.
     In particular, `C_6` (`cycleGraph 6`) and `C_7` (`cycleGraph 7`) are
     unicyclic of diameter `3` and group vertex magic, yet contain no pendant vertices and are not
     isomorphic to any `G_1(p_1, p_2, p_3)` with `p_1, p_2, p_3 ≥ 1`.
   - *Formalization*: Verified in `Papers.arxiv_2303_04588.thm_3_3_counterexample_cycleGraph_six`
     and `Papers.arxiv_2303_04588.thm_3_3_counterexample_cycleGraph_seven`; the restricted
     pendant-bearing characterization is proved in
     `Papers.arxiv_2303_04588.thm_3_3_unicyclic_diam_three_with_pendant_iff` and the full
     classification in `Papers.arxiv_2303_04588.thm_3_3_unicyclic_diam_three_isGroupVertexMagic_iff`
     (`Papers/arxiv_2303_04588/UnicyclicSmallDiam.lean`).

2. **Proposition 3.7 (`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex:343–351`,
   `arXiv:2303.04588v2`) — `p_2 = p_3 = 0` regime when `v_1` has `k ≥ 2` outside support neighbors**
   - *Source statement*: Claims for finite abelian groups `A` with `|A| ≥ 3` that `H_2(p_1, p_2, p_3)`
     is `A`-vertex magic if and only if both `p_2 ≠ 0` and `p_3 ≠ 0` and one of (i)–(iii) holds,
     stating at line 354 that `p_2` and `p_3` cannot both vanish because the diameter is `4`.
   - *Discrepancy*: When `v_1` has `k ≥ 2` support neighbors `u_1, …, u_k` outside `{v_2, v_3}`,
     pendants on distinct `u_i` lie at distance `4`, so `H_2(0, 0, 0)` still has diameter `4`. In
     this regime `H_2(0, 0, 0)` is `A`-vertex magic if and only if there exist distinct nonzero
     `g, h ∈ A` satisfying `(d(v_1) - 1) • g = 2 • h`. For `k = 2` with `q = ![1, 1]` and
     `A = ZMod 4` (`g = 2`, `h = 1`), `unicyclicH2 2 ![1, 1] 0 0 0` is unicyclic of diameter `4` and
     `(ZMod 4)`-vertex magic even though `p_2 = p_3 = 0`. (Corollary 3.8 remains
     valid for all `k ≥ 1`, since `(ZMod 2)` parity and non-divisibility still force `p_2, p_3` odd.)
   - *Formalization*: Verified in `Papers.arxiv_2303_04588.prop_3_7_counterexample_k_two`; the
     sharp characterization across all `(p_1, p_2, p_3)` is
     `Papers.arxiv_2303_04588.prop_3_7_unicyclicH2_repaired_iff` and the `p_2 ≠ 0 ∨ p_3 ≠ 0`
     specialization is `Papers.arxiv_2303_04588.prop_3_7_unicyclicH2_pos_isVertexMagic_iff`
     (`Papers/arxiv_2303_04588/UnicyclicDiamFourH2.lean`).

3. **Theorem 3.12 (`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex:461–473`, and
   line 458, `arXiv:2303.04588v2`) — omitted pure cycles `C_8`, `C_9` and four-parameter `H_4`**
   - *Source statement*: Claims that a group vertex magic unicyclic graph of diameter `4` satisfies
     (i) `H_2`, (ii) `H_4(p_1, p_2, p_3)` with `p_i ≥ 1` odd for `1 ≤ i ≤ 3`, or (iii)
     `H_6(p_1, p_2, p_3, p_4, p_5)` with `p_i ≥ 1` odd for `1 ≤ i ≤ 5`.
   - *Discrepancies*:
     (a) The `2`-regular cycles `C_8` (`cycleGraph 8`) and `C_9` (`cycleGraph 9`) are unicyclic of
     diameter `4` and group vertex magic by Proposition 2.2, yet have no pendant
     vertices and are not isomorphic to `H_2`, `H_4`, or `H_6`.
     (b) Item (ii) (line 468, and likewise line 458) writes `H_4(p_1, p_2, p_3)` with `1 ≤ i ≤ 3`
     for the `4`-cycle generalized sun drawn as `H_4(p_1, p_2, p_3, p_4)` in Figure 3;
     by Lemma 2.5, all four pendant counts `p_1, p_2, p_3, p_4`
     must be positive and odd.
   - *Formalization*: Verified in
     `Papers.arxiv_2303_04588.thm_3_12_counterexample_cycleGraph_eight` and
     `Papers.arxiv_2303_04588.thm_3_12_counterexample_cycleGraph_nine`, with repaired pendant-free
     plus pendant-bearing classifications in
     `Papers.arxiv_2303_04588.thm_3_12_unicyclic_diam_four_with_pendant_iff` and
     `Papers.arxiv_2303_04588.thm_3_12_unicyclic_diam_four_isGroupVertexMagic_iff`
     (`Papers/arxiv_2303_04588/UnicyclicDiamFourClass.lean`).

4. **Proposition 4.1 (`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex:486–489`,
   `arXiv:2303.04588v2`) — order-`3` obstruction for `M_1(p_1, p_2, p_3)`**
   - *Source statement*: Claims for `|A| ≥ 3` that `M_1(p_1, p_2, p_3)` is `A`-vertex magic if and
     only if `p_1 = 0`, `p_2 ≠ 0`, `p_3 ≠ 0`, and `A` contains a square element (`2 • h ≠ 0`).
   - *Discrepancy*: Necessity yields `ℓ(v_1) = 3 • h` where `2 • h = g`, so `3 • h ≠ 0` is also
     required. Over `A = ZMod 3` (`|A| = 3`), `1 = 2 • 2 ≠ 0` is a square element, yet `3 • h = 0`
     for every `h ∈ ZMod 3`, so `M_1(0, 1, 1)` (bicyclic of diameter `3`) is not `(ZMod 3)`-vertex
     magic. The sharp condition is `p_1 = 0 ∧ p_2 ≠ 0 ∧ p_3 ≠ 0 ∧ ∃ h : A, 2 • h ≠ 0 ∧ 3 • h ≠ 0`.
   - *Formalization*: Verified in `Papers.arxiv_2303_04588.prop_4_1_counterexample_zmod_three` and
     `Papers.arxiv_2303_04588.prop_4_1_bicyclicM1_isVertexMagic_iff`
     (`Papers/arxiv_2303_04588/BicyclicProps.lean`).

5. **Proposition 4.4 (`The-group-vertex-magicness-of-unicyclic-and-bicyclic-graphs.tex:543–546`,
   `arXiv:2303.04588v2`) — magic constant `g = 0` on `M_4(0, 0)`**
   - *Source statement*: Claims for `|A| ≥ 3` that `M_4(p_1, p_2)` is `A`-vertex magic if and only
     if `p_1 = p_2 = 0` and there exist distinct `g, h ∈ A \ {0}` satisfying `g ≠ 2 • h`,
     `2 • g ≠ 2 • h`, and `3 • g = 3 • h`.
   - *Discrepancy*: Because `M_4(0, 0)` has no support vertices, its magic constant `g` need not be
     nonzero. Over `A = ZMod 3` (`|A| = 3`), taking magic constant `g = 0` and `h = 1` gives the
     valid `(ZMod 3)`-vertex magic labeling `v_1 ↦ 2, v_2 ↦ 1, v_3 ↦ 2, v_4 ↦ 2, v_5 ↦ 1, v_6 ↦ 1`,
     even though no `g, h ∈ (ZMod 3) \ {0}` satisfy `g ≠ h` and `g ≠ 2 • h`. Removing the extraneous
     `g ≠ 0` condition yields the sharp characterization.
   - *Formalization*: Verified in `Papers.arxiv_2303_04588.prop_4_4_counterexample_zmod_three` and
     `Papers.arxiv_2303_04588.prop_4_4_bicyclicM4_isVertexMagic_iff`
     (`Papers/arxiv_2303_04588/BicyclicProps.lean`).

## Source & Attribution

- **Title**: *The group vertex magicness of unicyclic and bicyclic graphs*
- **Author(s)**: Qianfen Liao, Weijun Liu
- **Copyright**: Copyright © 2023 Qianfen Liao, Weijun Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04588 (`arXiv:2303.04588v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All declarations in `PaperLib.Combinatorics.SimpleGraph.GroupMagic` and
  `Papers.arxiv_2303_04588` depend strictly on standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`).
- Reuses canonical `SimpleGraph` and finite abelian group infrastructure from `Mathlib`,
  `TauCeti`, and `PaperLib` (`SimpleGraph.cycleGraph`, `SimpleGraph.IsRegularOfDegree`,
  `SimpleGraph.IsUnicyclic`, `SimpleGraph.IsBicyclic`, `SimpleGraph.IsPendant`,
  `SimpleGraph.deletePendants`, `SimpleGraph.attachPendants`, `SimpleGraph.neighborSum`,
  `chainGraph`, and `bowtieChain`).
- Five source discrepancies in Theorem 3.3, Proposition 3.7, Theorem 3.12, Proposition 4.1, and
  Proposition 4.4 are witnessed by compiling counterexample theorems and paired with sharp
  repaired characterizations in `## Formalization Notes`.

## Module Map

| File | Contents |
|:--- |:--- |
| [PaperLib/Combinatorics/SimpleGraph/GroupMagic.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/GroupMagic.lean) | Paper-independent `IsGroupEdgeMagicLabeling`, `IsVertexMagicLabeling`, `IsVertexMagic`, `IsGroupVertexMagic`, weak/strong support vertices, regularity theorem, `ZMod 2` parity characterization, and Kamatchi intersection obstruction |
| [Papers/arxiv_2303_04588/](Papers/arxiv_2303_04588/) | Root export umbrella for `Papers.arxiv_2303_04588` |
| [Defs.lean](Papers/arxiv_2303_04588/Defs.lean) | `IsGroupSquare`, `HasGroupSquare`, `IsInvolution`, `IsGeneralizedSun` (Def 2.1), `attachPendants` neighborhood-sum/support API, `finEdgeListGraph`, `stemHubCore`, and families `G_1`–`G_4`, `H_1`–`H_9`, `M_1`–`M_{14}` (Figures 1–4) |
| [GeneralizedSun.lean](Papers/arxiv_2303_04588/GeneralizedSun.lean) | Section 2: support-vertex rigidity, Proposition 2.2, Lemma 2.3, Lemma 2.4, `ZMod 2` remark, Lemma 2.5, Lemma 2.6 |
| [UnicyclicSmallDiam.lean](Papers/arxiv_2303_04588/UnicyclicSmallDiam.lean) | Diameter-`1` (`C_3`), diameter-`2` classification (Theorem 3.1), diameter-`3` families `G_1`–`G_4` (Proposition 3.2, Theorem 3.3 + `C_6`, `C_7` counterexamples), and iterated pruning dichotomy for `(ZMod 2)`-magic unicyclic graphs of diameter `≤ 4` |
| [UnicyclicDiamFourProps.lean](Papers/arxiv_2303_04588/UnicyclicDiamFourProps.lean) | `stemHubCore` distance/degree/sum API and `H_1(p_1, p_2)` (Propositions 3.4, 3.5, Corollary 3.6) |
| [UnicyclicDiamFourH2.lean](Papers/arxiv_2303_04588/UnicyclicDiamFourH2.lean) | `H_2(p_1, p_2, p_3)` (Proposition 3.7, Corollary 3.8, and `ZMod 4` counterexample for `k ≥ 2`, `p_2 = p_3 = 0`) |
| [UnicyclicDiamFourSun.lean](Papers/arxiv_2303_04588/UnicyclicDiamFourSun.lean) | `H_3` (Proposition 3.9), `H_5` (Proposition 3.10, Corollary 3.11), and generalized suns `H_4`, `H_6`, `H_7`, `H_8`, `H_9` |
| [UnicyclicDiamFourClass.lean](Papers/arxiv_2303_04588/UnicyclicDiamFourClass.lean) | Theorem 3.12 classification of diameter-`4` group vertex magic unicyclic graphs (`H_2`, four-parameter `H_4`, `H_6`, and `C_8`, `C_9` counterexamples) |
| [BicyclicProps.lean](Papers/arxiv_2303_04588/BicyclicProps.lean) | Section 4: Propositions 4.1–4.14 and Corollaries 4.6, 4.12 across `M_1`–`M_{14}` (+ `ZMod 3` counterexamples to Propositions 4.1 and 4.4) |
| [BicyclicClass.lean](Papers/arxiv_2303_04588/BicyclicClass.lean) | Iterated bicyclic `2`-core projection and Theorem 4.15 classification (`G ≃g bicyclicM11 0 0`) |

## Source-to-Lean Correspondence

| Paper item | Lean declaration(s) |
|:--- |:--- |
| Section 1 defs & support remarks | `IsGroupEdgeMagicLabeling`, `IsVertexMagicLabeling`, `IsVertexMagic`, `IsGroupVertexMagic`, `IsWeakSupportVertex`, `IsStrongSupportVertex`, `IsGroupSquare`, `HasGroupSquare`, `IsInvolution`, `apply_eq_magicConstant_of_isSupportVertex`, `magicConstant_ne_zero_of_exists_isSupportVertex` |
| Definition 2.1, Proposition 2.2 | `IsGeneralizedSun`, `prop_2_2_regular_isGroupVertexMagic` |
| Lemmas 2.3, 2.4, 2.5, 2.6 | `lemma_2_3_not_isVertexMagic`, `lemma_2_4_exists_nonzero_sum_of_two_le`, `lemma_2_4_exists_nonzero_sum_of_one_le`, `lemma_2_5_isGeneralizedSun_isVertexMagic_iff`, `lemma_2_5_isGeneralizedSun_isGroupVertexMagic_iff`, `lemma_2_6_cauchy`, `lemma_2_6_cauchy_add` |
| Diameter 1 & Theorem 3.1 | `unicyclic_diam_one_iff`, `cycleGraph_three_isGroupVertexMagic`, `unicyclic_diam_two_iff`, `thm_3_1_unicyclic_diam_two_isGroupVertexMagic_iff` |
| Proposition 3.2 & Theorem 3.3 | `prop_3_2_unicyclicG2_isVertexMagic_iff`, `not_isGroupVertexMagic_unicyclicG2`, `not_isGroupVertexMagic_unicyclicG3`, `not_isGroupVertexMagic_unicyclicG4`, `thm_3_3_unicyclic_diam_three_with_pendant_iff`, `thm_3_3_unicyclic_diam_three_isGroupVertexMagic_iff`, `thm_3_3_counterexample_cycleGraph_{six,seven}` |
| Propositions 3.4–3.5 & Corollary 3.6 | `prop_3_4_unicyclicH1_zero_isVertexMagic_iff`, `prop_3_5_unicyclicH1_pos_isVertexMagic_iff`, `cor_3_6_unicyclicH1_not_isGroupVertexMagic` |
| Proposition 3.7 & Corollary 3.8 | `prop_3_7_unicyclicH2_repaired_iff`, `prop_3_7_unicyclicH2_pos_isVertexMagic_iff`, `prop_3_7_counterexample_k_two`, `cor_3_8_unicyclicH2_params_iff`, `cor_3_8_unicyclicH2_isGroupVertexMagic_iff` |
| Proposition 3.9–3.10, Cor 3.11, `H_4, H_6..H_9` | `prop_3_9_unicyclicH3_isVertexMagic_iff`, `not_isGroupVertexMagic_unicyclicH3`, `prop_3_10_unicyclicH5_isVertexMagic_iff`, `cor_3_11_unicyclicH5_zero_deg_three_isVertexMagic_iff`, `not_isGroupVertexMagic_unicyclicH5`, `unicyclicH4_isGroupVertexMagic_iff`, `unicyclicH6_isGroupVertexMagic_iff`, `not_isVertexMagic_unicyclicH7`, `not_isVertexMagic_unicyclicH8`, `not_isVertexMagic_unicyclicH9` |
| Theorem 3.12 | `thm_3_12_unicyclic_diam_four_params_iff`, `thm_3_12_unicyclic_diam_four_with_pendant_iff`, `thm_3_12_unicyclic_diam_four_isGroupVertexMagic_iff`, `thm_3_12_counterexample_cycleGraph_{eight,nine}` |
| Propositions 4.1–4.14 & Corollaries 4.6, 4.12 | `prop_4_1_bicyclicM1_isVertexMagic_iff` (`prop_4_1_counterexample_zmod_three`), `prop_4_2_bicyclicM2_isVertexMagic_iff`, `prop_4_3_bicyclicM3_not_isVertexMagic`, `prop_4_4_bicyclicM4_isVertexMagic_iff` (`prop_4_4_counterexample_zmod_three`), `prop_4_5_bicyclicM5_isVertexMagic_iff`, `cor_4_6_bicyclicM{1,2,4,5}_not_isGroupVertexMagic`, `prop_4_7_bicyclicM{6,7,8}_not_isVertexMagic`, `prop_4_8_bicyclicM9_isVertexMagic_iff`, `prop_4_9_bicyclicM10_isVertexMagic_iff`, `prop_4_10_bicyclicM12_isVertexMagic_iff`, `cor_4_11_bicyclicM{9,10,12,14}_not_isGroupVertexMagic`, `prop_4_12_bicyclicM11_isVertexMagic_iff`, `prop_4_12_bicyclicM11_zero_isGroupVertexMagic`, `prop_4_13_bicyclicM14_isVertexMagic_iff`, `prop_4_14_bicyclicM13_not_isVertexMagic` |
| Theorem 4.15 | `thm_4_15_bicyclic_diam_three_isGroupVertexMagic_core_iff`, `thm_4_15_bicyclic_diam_three_isGroupVertexMagic_iff` |
