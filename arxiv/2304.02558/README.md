# Formalization of arXiv:2304.02558

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Gergely Csáji, *"A Simple 1.5-approximation Algorithm for a Wide Range of Maximum Size Stable Matching Problems"* (`arXiv:2304.02558`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A Simple 1.5-approximation Algorithm for a Wide Range of Maximum Size Stable Matching Problems*
- **Author(s)**: Gergely Csáji
- **Copyright**: Copyright © 2023 Gergely Csáji (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02558 (`arXiv:2304.02558v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all compiled definitions, lemmas, claims, theorems, remarks, and the worked example in `main.tex` under `namespace Papers.arxiv_2304_02558`, exported through [Papers/arxiv_2304_02558/](Papers/arxiv_2304_02558/):

- **Section 2 (`Defs.lean`)**: Bipartite multigraphs allowing parallel contracts, weak stability, $\Delta$-min and $\Delta$-max stability, critical vertices and critical edges, free agents and free edges, $c\gamma$-min, $c\gamma$-max, and unified $c\gamma$-stability, together with exact reductions between them.
- **Section 3.1 (`AllCritical.lean`)**: The $E_c = E$ edge-duplication construction ($s + t + 4$ copies), Claims 1–3, and **Theorem 1** ($\frac{3}{2}$-approximation in $\mathcal{O}((s + t)|E|)$ Gale–Shapley rounds), plus the worked example (`main.tex:224-230`) in `Witnesses.lean`.
- **Section 3.2 (`CopyOrder.lean`, `CopyBlocking.lean`, `GeneralOneToOne.lean`)**: The general $\textsc{Max-}c\gamma\textsc{-smti}$ edge-duplication construction ($s + t + 20$ copies), exact $U \leftrightarrow W$ duality, Claims 4–6, and **Theorem 2** ($\frac{3}{2}$-approximation in $\mathcal{O}((s + t)|E|)$ Gale–Shapley rounds).
- **Remark 1 (`MultiThresholdDefs.lean`, `MultiThresholdOrder.lean`, `MultiThreshold.lean`)**: Generalized $k$-threshold stability ($6k + s + t + 8$ copies), constructive exact reduction from $\gamma$-sum stability ($k \le 2|E| + 3$, and $k \le |U| + |W| + 3$ on simple graphs), and $\frac{3}{2}$-approximation theorems for both models.
- **Section 4.1 (`MatroidPrelims.lean`)**: Ordered matroids, optimal bases (weight optimality and fundamental-circuit characterization), **Theorem 3** (Csáji–Király–Yokoi), **Lemma 1**, laminar matroids with pullback preservation under parallel copies, and the iterative Fleiner matroid-kernel algorithm ($\mathcal{O}(|E'|^2)$ independence-oracle queries and $\mathcal{O}(|E'|)$ rejections).
- **Sections 4.2–4.3 (`MatroidKernelDefs.lean`, `MatroidKernel.lean`)**: Two-sided matroid constraint model $\textsc{Max-}c\gamma\textsc{-kernel}$, lifted extended matroids, Claims 7–9, and **Theorem 4** ($\frac{3}{2}$-approximation in $\mathcal{O}((s + t)^2 |E|^2)$ oracle queries and preservation of laminar matroids).
- **Worked Example & Witnesses (`Witnesses.lean`)**: Concrete verification of the 18-copy preference chain (`main.tex:224-230`) and non-degenerate joint non-vacuity witnesses for Theorems 1, 2, and 4, Section 4.1, and Remark 1.

### Upstream Library Reuse

- **`Mathlib`**: `Matroid` (`Basic`, `Circuit`, `IndepAxioms`, `Map`, `Sum`, `Minor.Contract`, `Minor.Restrict`, `Rank.ENat`) and finite Hall's marriage theorem (`Finset.all_card_le_biUnion_card_iff_existsInjective'`).
- **`TauCeti`**: `TauCeti.Data.Finset.Laminar` (`Finset.NestedOrDisjoint` and laminar-family predicates).
- **`PaperLib`**: `PaperLib.Combinatorics.Matroid.Kernel` (`Matroid.domSet`, `Matroid.IsMatroidKernel`, and `Matroid.Indep.sum_le_sum_of_subset_domSet`).

## Module Layout

| File | Description |
| :--- | :--- |
| [Papers/arxiv_2304_02558/](Papers/arxiv_2304_02558/) | Top-level umbrella re-exporting all submodules |
| [Defs.lean](Papers/arxiv_2304_02558/Defs.lean) | Section 2 models, stability notions, and reductions |
| [GaleShapley.lean](Papers/arxiv_2304_02558/GaleShapley.lean) | Strict multigraphs and iterative Gale–Shapley algorithm |
| [Combinatorics.lean](Papers/arxiv_2304_02558/Combinatorics.lean) | Alternating-chain bound and 3-edge symmetric-difference bound |
| [AllCritical.lean](Papers/arxiv_2304_02558/AllCritical.lean) | Section 3.1 ($E_c = E$): Claims 1–3 and Theorem 1 |
| [CopyOrder.lean](Papers/arxiv_2304_02558/CopyOrder.lean) | General $s + t + 20$ copy order and $U \leftrightarrow W$ duality |
| [CopyBlocking.lean](Papers/arxiv_2304_02558/CopyBlocking.lean) | Blocking-copy extraction for parallel and distinct pairs |
| [GeneralOneToOne.lean](Papers/arxiv_2304_02558/GeneralOneToOne.lean) | Section 3.2 ($\textsc{Max-}c\gamma\textsc{-smti}$): Claims 4–6 and Theorem 2 |
| [MatroidPrelims.lean](Papers/arxiv_2304_02558/MatroidPrelims.lean) | Section 4.1: Theorem 3, Lemma 1, laminar matroids, Fleiner algorithm |
| [MatroidKernelDefs.lean](Papers/arxiv_2304_02558/MatroidKernelDefs.lean) | Sections 4.2–4.3: $\textsc{Max-}c\gamma\textsc{-kernel}$ defs and dominance lemmas |
| [MatroidKernel.lean](Papers/arxiv_2304_02558/MatroidKernel.lean) | Section 4.3: Claims 7–9 and Theorem 4 |
| [MultiThresholdDefs.lean](Papers/arxiv_2304_02558/MultiThresholdDefs.lean) | Remark 1: $k$-threshold and $\gamma$-sum models and exact reduction |
| [MultiThresholdOrder.lean](Papers/arxiv_2304_02558/MultiThresholdOrder.lean) | Remark 1: $6k + s + t + 8$ copy order and blocking extraction |
| [MultiThreshold.lean](Papers/arxiv_2304_02558/MultiThreshold.lean) | Remark 1: $\frac{3}{2}$-approximation for $k$-threshold and $\gamma$-sum stability |
| [Witnesses.lean](Papers/arxiv_2304_02558/Witnesses.lean) | Worked example (`main.tex:224-230`) and non-degenerate witnesses |

## Theorem Correspondence

All Lean declarations below live in `namespace Papers.arxiv_2304_02558`.

| Source Item (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Section 2 stability models (`main.tex:140-179`) | `BipartiteMultigraph`, `MaxCGSMTIInstance`, `MaxCGSMTIInstance.IsWeaklyStable`, `MaxCGSMTIInstance.IsDeltaMinStable`, `MaxCGSMTIInstance.IsDeltaMaxStable`, `MaxCGSMTIInstance.IsCriticalMatching`, `MaxCGSMTIInstance.IsFreeEdgeStable`, `MaxCGSMTIInstance.IsCGMinStable`, `MaxCGSMTIInstance.IsCGStable` | `Defs.lean` |
| Section 2 reductions (`main.tex:154, 162, 166, 173`) | `MaxCGSMTIInstance.exists_delta_isDeltaMinStable_iff_isWeaklyStable`, `MaxCGSMTIInstance.exists_delta_isDeltaMaxStable_iff_isWeaklyStable`, `MaxCGSMTIInstance.isFreeEdgeStable_iff_no_freeAgents`, `MaxCGSMTIInstance.not_cgBlocks_of_large_gamma`, `MaxCGSMTIInstance.isCGStable_iff_isCGMaxStable_of_small_gamma`, `MaxCGSMTIInstance.isCGStable_iff_isCGMinStable_of_close_delta` | `Defs.lean` |
| Worked example (`main.tex:224-230`) | `workedExampleInstance`, `workedExample_ranking_chain` | `Witnesses.lean` |
| Theorem 1 (`main.tex:233-235`) | `theorem_allCritical_three_halves_approx` | `AllCritical.lean` |
| Claim 1 (`main.tex:240-242`) | `allCritApproxMatching_isCritical` | `AllCritical.lean` |
| Claim 2 (`main.tex:253-256`) | `allCritApproxMatching_isCGStable` | `AllCritical.lean` |
| Claim 3 (`main.tex:268-270`) | `two_mul_card_le_three_mul_allCritApproxMatching`, `two_mul_card_le_three_mul_allCritApproxMatching_of_cgMinStable` | `AllCritical.lean` |
| Theorem 2 (`main.tex:321-323`) | `theorem_general_three_halves_approx` | `GeneralOneToOne.lean` |
| Claim 4 (`main.tex:328-330`) | `genApproxMatching_isCritical` | `GeneralOneToOne.lean` |
| Claim 5 (`main.tex:341-344`) | `genApproxMatching_isCGStable` | `GeneralOneToOne.lean` |
| Claim 6 (`main.tex:363-365`) | `two_mul_card_le_three_mul_genApproxMatching`, `two_mul_card_le_three_mul_genApproxMatching_of_minStable` | `GeneralOneToOne.lean` |
| Remark 1 (`main.tex:391-394`) | `MultiThresholdInstance`, `GammaSumInstance`, `GammaSumInstance.gammaSumToMultiThreshold`, `GammaSumInstance.isGammaSumStable_iff_isMultiThresholdStable`, `MultiThresholdInstance.theorem_multiThreshold_three_halves_approx`, `GammaSumInstance.theorem_gammaSum_three_halves_approx` | `MultiThresholdDefs.lean`, `MultiThreshold.lean` |
| Optimal base properties (`main.tex:415`) | `IsOptimalBase`, `isOptimalBase_iff_forall_fundCircuit`, `IsOptimalBase.sum_le_of_isBase` | `MatroidPrelims.lean` |
| Theorem 3 (`main.tex:417-420`) | `exists_optimalBase_exchange_bijection` | `MatroidPrelims.lean` |
| Lemma 1 (`main.tex:423-426`) | `ncard_biUnion_fundCircuit_ge`, `ncard_biUnion_fundCircuit_inter_ge`, `exists_hall_injection_fundCircuit_sdiff` | `MatroidPrelims.lean` |
| Laminar matroids & comap (`main.tex:431, 571`) | `IsLaminarFamily`, `laminarMatroid`, `IsLaminarMatroid`, `capacityMatroid_isLaminar`, `comapOn_isLaminarMatroid` | `MatroidPrelims.lean` |
| Fleiner's algorithm (`main.tex:457, 571`) | `fleinerKernel`, `fleinerKernel_isMatroidKernel`, `fleinerOracleQueries_le`, `fleinerRejections_le_card` | `MatroidPrelims.lean` |
| Theorem 4 (`main.tex:482-484`) | `MaxCGKernelInstance.theorem_matroidKernel_three_halves_approx` | `MatroidKernel.lean` |
| Claim 7 (`main.tex:489-491`) | `MaxCGKernelInstance.matKernelApproxSet_isCritical` | `MatroidKernel.lean` |
| Claim 8 (`main.tex:519-522`) | `MaxCGKernelInstance.matKernelApproxSet_isCGStable` | `MatroidKernel.lean` |
| Claim 9 (`main.tex:540-542`) | `MaxCGKernelInstance.two_mul_card_le_three_mul_matKernelApproxSet`, `MaxCGKernelInstance.two_mul_card_le_three_mul_matKernelApproxSet_of_minStable` | `MatroidKernel.lean` |
| Non-vacuity witnesses | `witness_theorem_allCritical`, `witness_theorem_general`, `witness_ordered_matroid_theorems`, `witness_theorem_matroidKernel`, `witness_remark1_gammaSum` | `Witnesses.lean` |

## Implementation Notes

- **Stronger stability scope on Claims 3, 6, and 9**: While the statements of Claims 3, 6, and 9 (`main.tex:268-270, 363-365, 540-542`) mention $c\gamma$-min stable matchings / common independent sets, their proofs work for all $c\gamma$-stable matchings / common independent sets (as used in Theorems 1, 2, and 4). We prove the stronger $c\gamma$-stable theorems directly and export the $c\gamma$-min stable versions as immediate corollaries.
- **No WLOG restriction on critical edges**: The formalization does not assume that every $e \in E_c$ has a critical endpoint (`main.tex:295, 439`); `critWeight` naturally assigns weight `0` to any edge in $E_c$ with neither endpoint critical, making all statements strictly more general.
- **Parallel edges and standing blocking convention**: All blocking and approximation proofs handle parallel edges uniformly (`f = g` as well as `f ≠ g`), and `MatCGBlocks` explicitly carries the standing `e ∉ M` blocking convention (`main.tex:143, 443`).
- **Matroid proofs in Section 4.3**: Claim 7 handles common edges $M_c \cap N_c$ explicitly via per-vertex Hall injections between $N_c \setminus M_c$ and $M_c \setminus N_c$, and Claim 9 performs the matroid contraction and `exists_optimalBase_exchange_injection` vertex-by-vertex so that per-vertex rank bounds compose cleanly without cross-vertex truncation interactions.
- **Remark 2 (`main.tex:581-583`)**: Remark 2 is an informal observation noting that the $k$-threshold copy construction extends conceptually to matroid constraints.

## Building

```bash
lake build
```
