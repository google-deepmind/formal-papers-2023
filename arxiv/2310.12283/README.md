# Formalization of *A Characterization of $4$-Connected Graphs with no $K_{3,3}+v$-Minor* (`arXiv:2310.12283`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

> **Important Notice (Source Discrepancies & Adjusted Formulations):** Several literal statements in the source paper (Theorem 1.1, Theorem 2.3, and Lemma 3.5 in `A_characterization_of_4-connected_graphs_with_no_K3,3+v-minor.tex`, `arXiv:2310.12283`) do not hold as stated. Specifically, $\Gamma_3$ already contains a $K_{3,3}+v$ minor, and repeated $4$-splits of $C_5^2$ (such as $K_7$) need not be $(K_{3,3}+v)$-minor-free. This repository proves explicit zero-`sorry` refutations of those literal statements under standard Lean axioms (`Papers.arxiv_2310_12283.not_literal_thm_1_1_with_gamma3`, `Papers.arxiv_2310_12283.not_literal_thm_jia`, `Papers.arxiv_2310_12283.not_literal_lem3_5`), proves standing-hypothesis non-vacuity (`Papers.arxiv_2310_12283.standing_hypotheses_nonvacuous`), and proves the sharp repaired classification (`Papers.arxiv_2310_12283.thm_1_1_classification_iff`). See [Formalization Notes](#formalization-notes).

## Formalization Notes

All references below refer to the compiled LaTeX source `A_characterization_of_4-connected_graphs_with_no_K3,3+v-minor.tex` of Wei, Xu, Yang, and Zhang, *A Characterization of $4$-Connected Graphs with no $K_{3,3}+v$-Minor* (`arXiv:2310.12283`, submitted 2023-10-17, revised 2023-10-19; published in *The Electronic Journal of Combinatorics*, 2025-08-22).

### 1. Inclusion of $\Gamma_3$, Undefined $\mathcal{M}$, and Redundant $DW_4$ in Theorem 1.1 (lines 56–58)

- **Compiled source statement** (`A_characterization_of_4-connected_graphs_with_no_K3,3+v-minor.tex`, lines 56–58, referred to as Theorem 1.1 at line 100): states that a $4$-connected graph $G$ is $(K_{3,3}+v)$-minor-free if and only if $G$ is planar or belongs to $\mathcal{DW} \cup \mathcal{C}_1 \cup \mathcal{M} \cup \{L(K_{3,3}), K_6, K_6 \setminus e, DW_4, \Gamma_1, \Gamma_2, \Gamma_3\}$.
- **Note**:
  1. The graph $\Gamma_3$ (Figure 1, obtained from $\Gamma_2 \cong K_4 \square K_2$ by adding a single diagonal edge such as $a v_1$) is $4$-connected (`isVertexConnected_four_gamma3`), yet **already contains $K_{3,3}+v$ as a minor**: contracting the matching edge $v_2 v_6$ (`s(1, 4)` in `ExceptionalGraphs.lean`) merges two endpoints into a degree-$6$ vertex adjacent to the remaining $6$ vertices, leaving $K_{3,3}+v$ as a subgraph. Because $\mathrm{Aut}(\Gamma_2)$ acts transitively on all $12$ non-edges of $\Gamma_2$, every single-edge addition $\Gamma_2 + e$ is isomorphic to $\Gamma_3$ and contains $K_{3,3}+v$ as a minor.
  2. The symbol $\mathcal{M}$ is never defined anywhere in the compiled text.
  3. The graph $DW_4$ already belongs to $\mathcal{DW} = \{DW_n : n \ge 3\}$ (`inDoubleWheelClass_doubleWheel_four`).
- **Disproof & Counterexample (standard Lean axioms)**:
  - `Papers.arxiv_2310_12283.isMinor_k33PlusV_gamma3` and `Papers.arxiv_2310_12283.isVertexConnected_four_and_isFourSplitAt_and_isMinor_k33PlusV_gamma3` (`Gamma2Splits.lean`).
  - `Papers.arxiv_2310_12283.not_literal_thm_1_1_with_gamma3` (`Classification.lean`): proves under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) that no predicate `M` can make the literal equivalence with $\Gamma_3$ hold on finite $4$-connected simple graphs.
  - `Papers.arxiv_2310_12283.inDoubleWheelClass_doubleWheel_four` and `Papers.arxiv_2310_12283.standing_hypotheses_nonvacuous` (`Classification.lean`).
- **Formalization**: `Papers.arxiv_2310_12283.thm_1_1_classification_iff` (`Classification.lean`) removes $\Gamma_3$, $\mathcal{M}$, and the redundant $DW_4$.

### 2. Missing Minor-Freeness Hypothesis on Repeated $4$-Splits of $C_5^2$ in Theorem 2.3 (lines 86–88)

- **Compiled source statement** (`A_characterization_of_4-connected_graphs_with_no_K3,3+v-minor.tex`, lines 86–88, citing Jia, Kou, Qin, and Yang): states that a $4$-connected graph $G$ is $(K_{3,3}+v)$-minor-free if and only if $G$ is planar, $C_{2k+1}^2$ ($k \ge 2$), $L(K_{3,3})$, or obtained from $C_5^2$ by repeatedly $4$-splitting vertices.
- **Note**: While the forward direction holds, the converse ("obtained from $C_5^2$ by repeatedly $4$-splitting vertices implies $(K_{3,3}+v)$-minor-free") is false. Indeed, $C_5^2 \cong K_5$ has $K_6$ as a single $4$-split (`lem2_1_isFourSplit_cyclePowerFive_iff`) and $K_7$ (`completeGraph (Fin 7)`) as a $4$-split of $K_6$; thus $K_7$ is $4$-connected and obtained from $C_5^2$ by two $4$-splits, yet $K_7$ contains $K_{3,3}+v$ as a spanning subgraph (`k33PlusV` has $7$ vertices).
- **Disproof & Counterexample (standard Lean axioms)**:
  - `Papers.arxiv_2310_12283.isVertexConnected_four_and_isRepeatedFourSplit_and_isMinor_k33PlusV_completeGraph_fin7` (`ChainReduction.lean`).
  - `Papers.arxiv_2310_12283.not_literal_thm_jia` (`Classification.lean`).
- **Formalization**: `Papers.arxiv_2310_12283.thm_jia_forward`, `Papers.arxiv_2310_12283.thm_jia_converse_three`, and `Papers.arxiv_2310_12283.thm_jia_repaired_iff` (`ChainReduction.lean`), restricting the repeated-$4$-split disjunct to $(K_{3,3}+v)$-minor-free splits (`(cyclePowerGraph 5 2).IsRepeatedFourSplit G ∧ ¬ IsMinor k33PlusV G`).

### 3. Inaccurate $(K_{3,3}+v)$-Minor-Freeness Claim for $\Gamma_3$ in Lemma 3.4's Proof (`:237`) and Lemma 3.5 (`:256-258`)

- **Compiled source statements**:
  - Proof of Lemma 3.4 (`:237`): states that $\Gamma_2 + a v_1$ is $\Gamma_3$, described as "a $K_{3,3}+v$-minor-free graph".
  - Statement and proof of Lemma 3.5 (`:256-258`, `:290-296`): states that every $4$-split of a degree-$6$ vertex in $\Gamma_1$ contains $K_{3,3}+v$ as a minor besides $\Gamma_2$ and $\Gamma_3$.
- **Note**: As noted in Section 1 above, $\Gamma_3 = \Gamma_2 + a v_1$ is obtained by $4$-splitting the degree-$6$ vertex of $\Gamma_1$ (`gamma1.IsFourSplitAt 3 gamma3`), is $4$-connected, and contains $K_{3,3}+v$ as a minor. Consequently, Lemma 3.5 holds only for $\Gamma_2$ alone. Note that the statement of Lemma 3.4 itself (every single-edge addition to $\Gamma_3$ contains a $K_{3,3}+v$ minor) remains true, since $K_{3,3}+v$ is already a minor of $\Gamma_3$ and hence of $\Gamma_3 + e$.
- **Disproof & Counterexample (standard Lean axioms)**:
  - `Papers.arxiv_2310_12283.isMinor_k33PlusV_gamma3` and `Papers.arxiv_2310_12283.isVertexConnected_four_and_isFourSplitAt_and_isMinor_k33PlusV_gamma3` (`Gamma2Splits.lean`).
  - `Papers.arxiv_2310_12283.not_literal_lem3_5` (`Classification.lean`).
- **Adjusted formulations**: `Papers.arxiv_2310_12283.lem3_4_isMinor_k33PlusV_of_edgeAddition_gamma3` and `Papers.arxiv_2310_12283.lem3_5_isFourSplitAt_gamma1_deg_six_iff` (`Gamma2Splits.lean`), together with `Papers.arxiv_2310_12283.isMinor_k33PlusV_of_edgeAddition_gamma2` for single-edge additions to $\Gamma_2$.

### 4. Hub-Degree Typo ($n - 1$ vs. $n + 1$) in Lemma 3.12 (lines 544–547)

- **Compiled source statement** (`A_characterization_of_4-connected_graphs_with_no_K3,3+v-minor.tex`, lines 544–547): states "The graph obtained by splitting the vertex of degree $n-1$ in $DW_n$ ($n \ge 6$) contains a $K_{3,3}+v$-minor."
- **Note**: By definition (`:54`), $DW_n$ has $n + 2$ vertices consisting of an $n$-cycle of rim vertices (each of degree $4$) and two adjacent hub vertices (each adjacent to all $n$ rim vertices and the other hub, hence of degree $n + 1$). For $n \ge 6$, we have $4 < 5 \le n - 1 < n + 1$, so no vertex in $DW_n$ has degree $n - 1$ (rendering the literal degree-$n-1$ condition vacuous).
- **Non-existence proofs (standard Lean axioms)**: `Papers.arxiv_2310_12283.degree_doubleWheel_ne_sub_one` and `Papers.arxiv_2310_12283.ncard_neighborSet_doubleWheel_ne_sub_one` (`DoubleWheelAdditions.lean`).
- **Formalization**: `Papers.arxiv_2310_12283.lem3_11_isMinor_k33PlusV_of_isFourSplitAt_doubleWheel_hub` (`DoubleWheelHubSplits.lean`) proves the intended exclusion for $4$-splits at a hub vertex of degree $n + 1$ in $DW_n$ ($n \ge 6$).

### 5. Minor Typographical Slips in Proofs (Lemmas 3.9, 3.15, and 3.16)

- **Proof of Lemma 3.9 (`:443`)**: writes `"with the exception of DW_4"` where the lemma statement (`:439`) and Figure 34 refer to $DW_5$; the statement itself is accurately formalized in `lem3_16_isFourSplitAt_doubleWheel_four_deg_four_iff` (`DoubleWheelRimSplits.lean`).
- **Proofs of Lemmas 3.15 and 3.16 (`:623`, `:634`)**: write `"adding an edge to \Gamma_1 or M_7"` when citing Lemma 3.8 (`:420-423`), where $M_7$ is an undefined notation typo for $DW_5$. Both statements are proved independently in `K6Splits.lean` (`lem3_14_isMinor_k33PlusV_of_isFourSplit_k6MinusEdge`, `lem3_15_isMinor_k33PlusV_of_isFourSplit_completeGraph_fin6`).

## Source & Attribution

- **Title**: *A Characterization of $4$-Connected Graphs with no $ K_{3,3}+v $-Minor*
- **Author(s)**: Linsong Wei, Yuqi Xu, Weihua Yang, Yunxia Zhang
- **Copyright**: Copyright © 2023 Linsong Wei, Yuqi Xu, Weihua Yang, Yunxia Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12283 (`arXiv:2310.12283v2`); The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

All declarations for the paper live strictly inside `namespace Papers.arxiv_2310_12283` on shared canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib`:
- `SimpleGraph`, `completeGraph`, `completeBipartiteGraph`, `lineGraph`, `deleteEdges` (`Mathlib.Combinatorics.SimpleGraph.*`)
- `SimpleGraph.IsVertexConnected` (`TauCeti.Combinatorics.SimpleGraph.Connectivity.VertexConnectivity`)
- `SimpleGraph.IsMinor`, `SimpleGraph.IsMinorModel`, `SimpleGraph.contractEdge`, `SimpleGraph.IsTopologicallyPlanar`, `SimpleGraph.cyclePowerGraph` (`PaperLib`)
- `SimpleGraph.fourSplit`, `SimpleGraph.IsFourSplitAt`, `SimpleGraph.IsFourSplit`, `SimpleGraph.IsRepeatedFourSplit`, `SimpleGraph.IsFourConnectedChain`, `SimpleGraph.IsCyclicallyFourConnected`, `SimpleGraph.doubleWheel`, `SimpleGraph.k33PlusV` (`PaperLib.Combinatorics.GraphMinor.VertexSplit`)

## Module Map

- [Papers/arxiv_2310_12283/](Papers/arxiv_2310_12283/) — root export importing all 16 paper modules.
- [Defs.lean](Papers/arxiv_2310_12283/Defs.lean) — `k33PlusVAt`, `k33PlusVSet`, uniqueness up to isomorphism (`nonempty_iso_k33PlusV_of_four_cycle`), minor-witness helpers, `isVertexConnected_four_of_radius_two`, graph families (`InDoubleWheelClass`, `InEvenCycleSquareClass`, `InOddCycleSquareClass`, `InCycleSquareClass`, `InCubicCycFourLineGraphClass`), and `IsEdgeAddition`.
- [ExceptionalGraphs.lean](Papers/arxiv_2310_12283/ExceptionalGraphs.lean) — `k6MinusEdge`, `gamma1`, `gamma2`, `gamma3`, $4$-connectivity, non-planarity, and $(K_{3,3}+v)$-minor-freeness of $K_6 \setminus e$ and $\Gamma_1$.
- [MinorFreeness.lean](Papers/arxiv_2310_12283/MinorFreeness.lean) — $(K_{3,3}+v)$-minor-freeness of $\Gamma_2$ (`not_isMinor_k33PlusV_gamma2`) and all double wheels $DW_n$ (`not_isMinor_k33PlusV_doubleWheel`).
- [MinimalSplitReduction.lean](Papers/arxiv_2310_12283/MinimalSplitReduction.lean) — minimal $(3,3)$-split reduction, `Finset`-backed split decidability, and automorphism/edge-addition upgrade helpers.
- [Gamma1Splits.lean](Papers/arxiv_2310_12283/Gamma1Splits.lean) — Lemmas 3.1, 3.2, and 3.3 (`lem3_1_isMinor_k33PlusV_of_edgeAddition_gamma1`, `lem3_2_isFourSplitAt_doubleWheel_four_deg_five_iff`, `lem3_3_isMinor_k33PlusV_of_isFourSplitAt_gamma1_deg_four`).
- [Gamma2Splits.lean](Papers/arxiv_2310_12283/Gamma2Splits.lean) — `isMinor_k33PlusV_gamma3`, $\Gamma_2+e$ minor containment, Lemma 3.4 (`lem3_4_isMinor_k33PlusV_of_edgeAddition_gamma3`), amended Lemma 3.5 (`lem3_5_isFourSplitAt_gamma1_deg_six_iff`), counterexample `isVertexConnected_four_and_isFourSplitAt_and_isMinor_k33PlusV_gamma3`, and Lemmas 3.6–3.7 (`lem3_6_isMinor_k33PlusV_of_isFourSplit_gamma2`, `lem3_7_isMinor_k33PlusV_of_isFourSplit_gamma3`).
- [DoubleWheelAdditions.lean](Papers/arxiv_2310_12283/DoubleWheelAdditions.lean) — double-wheel symmetries, hub-degree `n - 1` vacuity disproofs (`degree_doubleWheel_ne_sub_one`, `ncard_neighborSet_doubleWheel_ne_sub_one`), and Lemmas 3.8 and 3.10 (`lem3_8_isMinor_k33PlusV_of_edgeAddition_doubleWheel_five`, `lem3_9_isMinor_k33PlusV_of_edgeAddition_doubleWheel`).
- [DoubleWheelRimSplits.lean](Papers/arxiv_2310_12283/DoubleWheelRimSplits.lean) — general degree-$4$ rim-split characterization (`isFourSplitAt_doubleWheel_deg_four_iff_of_four_le`) covering Lemmas 3.9 (`DW_4`), 3.13 (`DW_5`), and 3.14 (`DW_n`, $n \ge 6$).
- [DoubleWheelHubSplits.lean](Papers/arxiv_2310_12283/DoubleWheelHubSplits.lean) — Lemmas 3.11–3.12 (`lem3_10_isMinor_k33PlusV_of_isFourSplitAt_doubleWheel_five_deg_six`, `lem3_11_isMinor_k33PlusV_of_isFourSplitAt_doubleWheel_hub`) and full $4$-split characterization for $DW_n$ (`isFourSplit_doubleWheel_not_isMinor_k33PlusV_iff`).
- [K6Splits.lean](Papers/arxiv_2310_12283/K6Splits.lean) — Lemmas 3.15 and 3.16 (`lem3_14_isMinor_k33PlusV_of_isFourSplit_k6MinusEdge`, `lem3_15_isMinor_k33PlusV_of_isFourSplit_completeGraph_fin6`).
- [CycleSquarePlanarity.lean](Papers/arxiv_2310_12283/CycleSquarePlanarity.lean) — $4$-connectivity of $C_n^2$ ($n \ge 5$), Euler-characteristic-$2$ rotation system and planarity of $C_{2k}^2$ ($k \ge 3$), and minor-freeness of planar graphs (`not_isMinor_k33PlusV_of_isTopologicallyPlanar`).
- [CycleSquareMinor.lean](Papers/arxiv_2310_12283/CycleSquareMinor.lean) — $(K_{3,3}+v)$-minor-freeness of all $C_n^2$ for $n \ge 5$ (`not_isMinor_k33PlusV_cyclePowerGraph`).
- [CubicLineGraphMinor.lean](Papers/arxiv_2310_12283/CubicLineGraphMinor.lean) — $(K_{3,3}+v)$-minor-freeness of $L(K_{3,3})$ (`not_isMinor_k33PlusV_lineGraph_completeBipartiteGraph_fin3`).
- [C5SquareSplits.lean](Papers/arxiv_2310_12283/C5SquareSplits.lean) — Lemma 2.4 classifying all $4$-splits of $C_5^2 \cong K_5$ (`lem2_1_isFourSplit_cyclePowerFive_iff`).
- [ChainReduction.lean](Papers/arxiv_2310_12283/ChainReduction.lean) — Theorems 2.1–2.2 (`thm_chain1`, `thm_chain2*`), forward and amended Theorem 2.3 (`thm_jia_forward`, `thm_jia_converse_three`, `thm_jia_repaired_iff`), and $K_7$ counterexample (`isVertexConnected_four_and_isRepeatedFourSplit_and_isMinor_k33PlusV_completeGraph_fin7`).
- [Classification.lean](Papers/arxiv_2310_12283/Classification.lean) — $K_6$ facts, standard-Lean-axiom refutations (`not_literal_thm_1_1_with_gamma3`, `not_literal_thm_jia`, `not_literal_lem3_5`), non-vacuity (`standing_hypotheses_nonvacuous`), and sharp repaired main theorem (`thm_1_1_classification_iff`).
- Reusable upstream foundations in `PaperLib`:
  - `PaperLib.Combinatorics.GraphMinor.VertexSplit` — `fourSplit`, `IsFourSplitAt`, `IsFourSplit`, `IsRepeatedFourSplit`, `IsFourConnectedChain`, `IsCyclicallyFourConnected`, `doubleWheel`, `k33PlusV`.
  - `PaperLib.Combinatorics.GraphMinor.FourConnectedChain` — Qin–Ding (2019), Martinov (1982), and Jia–Kou–Qin–Yang (2022) pillars plus standard-Lean-axiom base-case and sharpness theorems.
