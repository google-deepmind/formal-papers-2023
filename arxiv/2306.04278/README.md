# The permuton limit of random recursive separable permutations

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Valentin Féray and Kelvin Rivera-Lopez, *The permuton limit of random recursive separable permutations* (`arXiv:2306.04278v2`, submitted 2023-06-07, updated 2024-01-17), `IncreasingSeparablePermutations.tex`.

## Source & Attribution

- **Title**: *The permuton limit of random recursive separable permutations*
- **Author(s)**: Valentin Féray, Kelvin Rivera-Lopez
- **Copyright**: Copyright © 2023 Valentin Féray, Kelvin Rivera-Lopez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04278 (`arXiv:2306.04278v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All 31 numbered theorems, propositions, lemmas, and corollaries of `IncreasingSeparablePermutations.tex` (Sections 1–4, covering permuton convergence, self-similarity, expected pattern densities, intensity measure & explicit Beta-integral density, mutual singularity vs. the Brownian separable permuton, and all four cograph/cographon analogues) are formalized faithfully on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers under standard Lean axioms with zero `sorry`s. Literature/simulation remarks (Remarks 1.1, 1.4, 1.5, 1.8, 3.1, and 4.4) and numerical/SageMath visualization figures (Figures 2, 6, 7, 8, and 12) are expository and contain no formal theorem claims of the paper.

## Formalization Notes

- **Proposition 4.2 (`prop:self_similarity_discrete`) domain (`n ≥ 2`)**: The source paper states Proposition 4.2 "for any fixed $n \ge 1$" while sampling $I$ uniformly from $\{1, \ldots, n - 1\}$, which is empty when $n = 1$. In `SelfSimilarity.lean` (`map_recSepPerm_eq_discreteBlockGlueLaw` and `map_recSepPerm_eq_add_discreteBlockGlue`), the formalization restricts to the non-vacuous domain $n = m + 2 \ge 2$ ($m : \mathbb{N}$), matching the base case $n = 2$ ($m = 0$) used in the paper's proof.

## Module Architecture

| Module | Role |
| :--- | :--- |
| `Papers/arxiv_2306_04278/` | Top-level entry point re-exporting all 16 paper modules |
| `Papers/arxiv-2306.04278/Defs.lean` | Probability spaces `ΩSeq`, `ΩMarkov`, order statistics, `goodEvent`, `recRel`, `recPhi`, `recPermuton`, `recSepPerm`, `recCograph`, `recGraphon`, `betaGlueLaw`, corner sets |
| `Papers/arxiv-2306.04278/GlivenkoCantelli.lean` | Equation (1), Proposition 2.1 (`prop characterization pushforward convergence`), and Proposition 3.2 (Glivenko–Cantelli consequences) |
| `Papers/arxiv-2306.04278/RandomOrder.lean` | Lemma 3.3, Corollary 3.4, Proposition 3.5, Corollary 3.6, Proposition 3.7, and joint Borel measurability |
| `Papers/arxiv-2306.04278/PermutationsAndConvergence.lean` | Equations (3)–(4), Proposition 3.8 (inflation recursion), and Proposition 3.9 (`λ_n =^d σ^{(n),p}`) |
| `Papers/arxiv-2306.04278/Convergence.lean` | Proposition 3.10 (consistency) and Theorem 1.2 (almost-sure permuton convergence) |
| `Papers/arxiv-2306.04278/SelfSimilarity.lean` | Lemma 4.1 (`Φ_p` contraction), Proposition 4.2 (discrete self-similarity), and Proposition 1.6 (recursive permuton self-similarity) |
| `Papers/arxiv-2306.04278/ExpectedDensities.lean` | Increasing history trees `recTreePath` and Proposition 1.7 (expected pattern densities and annealed sample laws) |
| `Papers/arxiv-2306.04278/IntensityFixedPoint.lean` | Lemma 4.3 (`I μ^{rec}_p = Law(U, φ(U))`), Lemma 4.5 (`Ψ_p` contraction and unique fixed point `ν_p`), and thinning/splitting machinery |
| `Papers/arxiv-2306.04278/IntensityMeasure.lean` | Proposition 4.6, Lemma 4.7, Proposition 1.9 (Beta characterization), and Corollary 1.10 (Lebesgue density) |
| `Papers/arxiv-2306.04278/Singularity.lean` | Lemma 4.8, Corollary 4.9, Lemma 4.10, Lemma 4.11, Corollary 4.12, and Proposition 1.3 (mutual singularity of permutons) |
| `Papers/arxiv-2306.04278/GraphonBlockGlue.lean` | Block gluing `graphonBlockGlue`, quotient lift `graphonBlockGlueOnSpace`, continuity, and `graphonBlockGlueLaw` |
| `Papers/arxiv-2306.04278/CographCoupling.lean` | Step-wise and path-level inversion-graph isomorphism between `σ^{(n),p}` and `G^{(n),p}` |
| `Papers/arxiv-2306.04278/CographConvergence.lean` | Theorem 1.11 (almost-sure cut-distance convergence of `G^{(n),p}` to `W^{rec}_p`) |
| `Papers/arxiv-2306.04278/CographSelfSimilarity.lean` | Proposition 1.13 (fixed-point invariance and Stone–Weierstrass uniqueness for `W^{rec}_p`) |
| `Papers/arxiv-2306.04278/CographSingularity.lean` | Proposition 1.12 (mutual singularity of `W^{rec}_p`, `W^{rec}_q`, `W^{Br}_p`, `W^{Br}_q`) |
| `Papers/arxiv-2306.04278/Cographs.lean` | Proposition 1.14 (expected unlabeled graph densities in `W^{rec}_p`) and cographon law measures |

## Source-to-Lean Correspondence

| Paper Item (`IncreasingSeparablePermutations.tex`) | Lean Declaration(s) (in `Papers.arxiv_2306_04278`) |
| :--- | :--- |
| Theorem 1.2 (`thm:convergence`) | `Convergence.ae_tendsto_empiricalPermuton_recLambda`, `Convergence.ae_tendsto_empiricalPermuton_recSepPermPath`, `Convergence.ae_exists_tendsto_empiricalPermuton_recSepPermPath`, `Convergence.map_recMarkovPermutonLimit` |
| Proposition 1.3 (`prop:singularity`) | `Singularity.prop_singularity` |
| Proposition 1.6 (`prop:self_similarity`) | `SelfSimilarity.recPermutonW1_isFixedPt`, `SelfSimilarity.eq_recPermutonW1_of_isFixedPt` |
| Proposition 1.7 (`prop:expected_densities_murec`) | `ExpectedDensities.expected_patternDensity_recPermuton`, `ExpectedDensities.annealedSampledPermLaw_recPermuton`, `ExpectedDensities.ae_patternDensity_eq_zero_of_not_isSeparablePerm` |
| Proposition 1.9 (`prop:intensity_beta`) | `IntensityMeasure.recIntensityMeasure_eq_map_betaMeasure` |
| Corollary 1.10 (`corol:intensity_density`) | `IntensityMeasure.recIntensityDensity`, `IntensityMeasure.recIntensityMeasure_eq_withDensity`, `IntensityMeasure.recIntensityMeasure_absolutelyContinuous` |
| Theorem 1.11 (`thm:convergence_graphs`) | `CographConvergence.goodEvent_tendsto_cutDist_recLambda_inversionGraph`, `CographConvergence.ae_tendsto_cutDist_recLambda_recGraphon`, `CographConvergence.ae_tendsto_recCographGraphon`, `CographConvergence.map_recMarkovGraphonLimit` |
| Proposition 1.12 (`prop:singularity_graphs`) | `CographSingularity.prop_singularity_graphs` |
| Proposition 1.13 (`prop:self_similarity_graphs`) | `CographSelfSimilarity.recCographonLawMeas_isFixedPt`, `CographSelfSimilarity.eq_recCographonLawMeas_of_isFixedPt`, `CographSelfSimilarity.prop_self_similarity_graphs` |
| Proposition 1.14 (`prop:expected_densities_Wrec`) | `Cographs.unlabeledGraphDensity`, `Cographs.expected_unlabeledGraphDensity_recGraphon` |
| Equation (1) (`remark describing permutations as pushforwards`) | `GlivenkoCantelli.wassersteinEDist_graphMeasure_empiricalStepFun_le`, `GlivenkoCantelli.wassersteinDist_graphMeasure_empiricalStepFun_le` |
| Proposition 2.1 (`prop characterization pushforward convergence`) | `GlivenkoCantelli.prop_pushforward_convergence_tfae`, `GlivenkoCantelli.prop_pushforward_convergence_iff` |
| Proposition 3.2 (`prop consequences Glivenko-Cantelli`) | `GlivenkoCantelli.ae_goodEvent`, `GlivenkoCantelli.goodEvent_tendsto_uOrderStat`, `GlivenkoCantelli.goodEvent_tendsto_gapMax`, `GlivenkoCantelli.goodEvent_tendsto_empMeas_unionIntervals` |
| Lemma 3.3 (`lem extrema and the random order`) | `RandomOrder.recInterval_triple_partition`, `RandomOrder.recFirstIdx_triple`, `RandomOrder.recRel_same_side_of_recFirstIdx_eq` |
| Corollary 3.4 (`cor partial order`) | `Defs.recRel_irrefl`, `Defs.recRel_asymm`, `RandomOrder.recRel_trans`, `RandomOrder.recRel_isStrictOrder` |
| Proposition 3.5 (`prop characterization of discrete order`) | `RandomOrder.recFirstIdx_gt_iff_recPhiK_eq`, `RandomOrder.recRel_and_recFirstIdx_le_iff_recPhiK_lt`, `RandomOrder.recPhiK_eq_measureReal_lt`, `RandomOrder.recPhiK_const_on_gap` |
| Corollary 3.6 (`cor discretization estimate`) | `RandomOrder.abs_measureReal_recRel_sub_recPhiK_le`, `RandomOrder.abs_recPhi_sub_recPhiK_le_gapMax`, `RandomOrder.goodEvent_tendsto_sup_abs_recPhi_sub_empMeas` |
| Proposition 3.7 (`properties of phi`) | `RandomOrder.recRel_total_of_goodEvent`, `RandomOrder.tendsto_uniform_recPhiK_of_goodEvent`, `RandomOrder.continuousWithinAt_recPhi_of_notMem`, `RandomOrder.continuousAt_recPhi_of_notMem`, `RandomOrder.isAEContinuumTotalOrder_recRel_of_goodEvent`, `RandomOrder.map_recPhi_eq_unitUniformMeasure_of_goodEvent`, `RandomOrder.isPermuton_graphMeasure_recPhi_of_goodEvent` |
| Equations (3)–(4) & Proposition 3.8 (`prop permutation recursion`) | `PermutationsAndConvergence.permOfRel_spec`, `PermutationsAndConvergence.permOfRel_perm_lt_iff`, `PermutationsAndConvergence.val_permOfRel`, `PermutationsAndConvergence.val_permOfRel_add_one`, `PermutationsAndConvergence.permOfRel_subperm`, `PermutationsAndConvergence.recLambda_succ_eq_inflate`, `PermutationsAndConvergence.recLambda_succ_eq_inflate_of_goodEvent` |
| Proposition 3.9 (`prop these are recursive separable permutations`) | `PermutationsAndConvergence.map_recLambdaPath_recProbMeasure`, `PermutationsAndConvergence.map_recLambda_recProbMeasure` |
| Proposition 3.10 (`prop consistency of permutations`) | `Convergence.isConsistentPermSeq_recSepPermPath`, `Convergence.isConsistentPermSeq_recLambda` |
| Lemma 4.1 (`lem:PhiP_contraction`) | `SelfSimilarity.contractingWith_blockGlueLaw`, `SelfSimilarity.existsUnique_fixedPoint_blockGlueLaw` |
| Proposition 4.2 (`prop:self_similarity_discrete`) | `SelfSimilarity.discreteBlockGlueLaw`, `SelfSimilarity.map_recSepPerm_eq_discreteBlockGlueLaw`, `SelfSimilarity.map_recSepPerm_eq_add_discreteBlockGlue` |
| Lemma 4.3 (`lem:Mickael`) | `IntensityFixedPoint.recIntensityMeasure_eq_map_pair_recPhi` |
| Lemma 4.5 (`lem:Xp`) | `IntensityFixedPoint.edist_betaGlueLaw_le`, `IntensityFixedPoint.contractingWith_betaGlueLaw`, `IntensityFixedPoint.betaFixedPt`, `IntensityFixedPoint.existsUnique_betaGlueLaw` |
| Proposition 4.6 (`prop:intensity_UXp`) | `IntensityMeasure.recIntensityMeasure_eq_betaFixedPt`, `IntensityMeasure.recIntensityMeasure_eq_unitUniform_prod_betaFixedPt` |
| Lemma 4.7 (`lem:density_Xp`) | `IntensityMeasure.map_val_betaFixedPt_eq_betaMeasure` |
| Lemma 4.8 (`lem:number-of-descents`) | `Singularity.map_des_recSepPerm_eq_binomial`, `Singularity.ae_tendsto_descentDensity_recPermuton`, `Singularity.ae_tendsto_descentDensity_brownianSeparable` |
| Corollary 4.9 | `Singularity.mutuallySingular_rec_brownian_ne` |
| Lemma 4.10 (`lem:corners_recursive`) | `Singularity.measure_corners_recursive_le`, `Singularity.measureReal_corners_recursive_le` |
| Lemma 4.11 (`lem:corners_Brownian`) | `Singularity.ae_corners_brownian`, `Singularity.ae_corners_brownianPermutonLawMeas`, `Singularity.measure_corners_brownian` |
| Corollary 4.12 | `Singularity.mutuallySingular_rec_brownian_same` |
