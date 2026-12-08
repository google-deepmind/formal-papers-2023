# Parameterized Matroid-Constrained Maximum Coverage (`arXiv:2308.06520`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of François Sellier's paper *Parameterized Matroid-Constrained Maximum Coverage* (`arXiv:2308.06520`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Parameterized Matroid-Constrained Maximum Coverage*
- **Author(s)**: François Sellier
- **Copyright**: Copyright © 2023 François Sellier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06520 (`arXiv:2308.06520v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

Package modules: `Papers/arxiv_2308_06520/` (`Papers.arxiv_2308_06520`). All declarations live inside `namespace Papers.arxiv_2308_06520`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2308_06520/Defs.lean` | Subset density (`def:density`), `ρ`-Density-Balanced Subsets (`def:bounded-density`), contraction rank (`prop:rank-contraction`), `ρ`-fold matroid union `ρM` (`def:matroid-union`), bounded-frequency coverage & hypergraph equivalence, and `IsFPTAS` (Definition 4). |
| `Papers/arxiv_2308_06520/DensityBalanced.lean` | Edmonds' Partitioning Theorem (`thm:edm-partition`), DBS partitioning and contraction (`prop:dbs-partition`, `prop:dbs-contraction`), density monotonicity under contraction and insertion (`prop:subset_increased_rho`, `prop:add-one-densest` counterexample and sharp repair, `prop:largerdensity`), and canonical largest densest subsets (`prop:unique-densest`, `prop:non-increasing`). |
| `Papers/arxiv_2308_06520/SwapRounding.lean` | Self-contained finite-`PMF` proof of Randomized Swap Rounding (Chekuri–Vondrák–Zenklusen 2010), negative-correlation DBS sampling (`prop:random-sampling`), and its converse (`main.tex:276-282`). |
| `Papers/arxiv_2308_06520/KernelConstruction.lean` | Algorithm 1 (`algo:kernel-construction`), Algorithm 2 (`algo:simple-kernel-construction`), Claim 18 (`claim:line-ineg-kernel`), equivalence of Algorithms 1 and 2 (`prop:equiv-algo-kernel`), and Edmonds' greedy basis characterization. |
| `Papers/arxiv_2308_06520/KernelRatio.lean` | Independent product sampling over contracted DBS blocks, Claims 20–24 (`claim:s-properties`, `claim:x-greater`, `claim:ineg-k`, `claim:replace-greater`), Lemma 19 (`lem:ratio-kernel`), and Theorem 1 (`thm:ratio-union`). |
| `Papers/arxiv_2308_06520/Algorithms.lean` | Matroid-constrained maximum vertex cover (Corollary 2), hypergraph specialization, polynomial-query independence oracle for `ρM` (`matroidUnionIndepM`), and deterministic FPT-AS (`fptasMaxCoverage`, `cor:fpt-as`, `isFPTAS_maxCoverage`) in `Cslib.Query.ValueIndepQuery`. |
| `Papers/arxiv_2308_06520/SequentialSampling.lean` | Appendix A sequential random sampling (`prop:random-seq`), Figure 1 rank-2 laminar matroid `ρ`-DBS, Appendix Table 1 & Matrix (3) verification, and non-degenerate joint witnesses. |

## Statement Mapping

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2308_06520` |
| :--- | :--- |
| Definition (`def:density`, `main.tex:83-87`) | `density`, `density_empty`, `density_eq_top_iff`, `density_eq_natCast_iff` |
| Definition (`def:bounded-density`, `main.tex:91-94`) | `IsDBS`, `isDBS_iff`, `IsDBS.ncard_eq`, `IsDBS.isNonloop` |
| Figure 1 (`fig:laminar-matroid`, `main.tex:98-135`) | `laminarMatroid`, `laminarMatroid_rank`, `laminarMatroid_isDBS` |
| Proposition (`prop:random-sampling`, `main.tex:139-146, 261-273`) | `exists_swapRounding_pmf`, `exists_dbs_random_sampling` |
| Definition 4 (FPT-AS, `main.tex:162-164`) | `IsFPTAS` |
| Definition (`def:matroid-union`, `main.tex:169-173`) | `matroidUnionPow`, `matroidUnionPow_indep_iff_pairwiseDisjoint`, `matroidUnionPow_rank_le`, `matroidUnionIndepM`, `eval_matroidUnionIndepM_eq_true_iff`, `countQueries_matroidUnionIndepM_le` |
| **Theorem (`thm:ratio-union`, `main.tex:177-179, 566-570`)** | `maxWeightIndep_union_contains_approx`, `thm_ratio_union_nondegenerate_witness` |
| **Corollary (`cor:fpt-as`, `main.tex:188-192`)** | `fptasMaxCoverage`, `eval_fptasMaxCoverage_isApproxCoverageSol`, `countQueries_fptasMaxCoverage_le`, `isFPTAS_maxCoverage` |
| **Corollary (Vertex Cover, `main.tex:200-202`)** | `coveredEdges`, `coveredEdgeWeight`, `graphWeightedDegree`, `maxWeightIndep_union_vertexCover`, `maxWeightIndep_union_hypergraph` |
| Definitions (Restriction & Contraction, `main.tex:223-229`) | Mathlib `Matroid.restrict` (`↾`), `Matroid.contract` (`／`) |
| Proposition (`prop:rank-contraction`, `main.tex:233-235`) | `rk_contract_sdiff`, `rk_contract_sdiff_add_rk` |
| Theorem (`thm:edm-partition`, `main.tex:245-247`) | `edmonds_partition_iff` |
| Proposition (`prop:dbs-partition`, `main.tex:249-257`) | `isDBS_iff_exists_partition_indep`, `isDBS_of_exists_iUnion_indep`, `IsDBS.exists_partition_isBasis` |
| Proposition (Converse to sampling, `main.tex:276-282`) | `isDBS_of_exists_balanced_sampling` |
| Proposition (`prop:dbs-contraction`, `main.tex:286-296`) | `exists_dbs_contract` |
| Proposition (`prop:subset_increased_rho`, `main.tex:302-311`) | `density_contract_mono` |
| Proposition (`prop:add-one-densest`, `main.tex:315-323`) | `add_one_densest_counterexample_loop` (counterexample), `density_insert_le_of_lt` (sharp repair; see Formalization Notes) |
| Proposition (`prop:largerdensity`, `main.tex:325-333`) | `density_contract_ge_of_max_density` |
| Proposition (`prop:unique-densest`, `main.tex:337-348`) | `density_union_eq_of_max_density`, `density_union_eq_top`, `maxDensity`, `largestDensestSubset`, `eq_largestDensestSubset_of_largest` |
| Proposition (`prop:non-increasing`, `main.tex:350-358`) | `density_contract_lt_of_largest_densest` |
| Algorithm 1 (`algo:kernel-construction`, `main.tex:371-390`) | `KernelState`, `kernelStep`, `kernelRun`, `algo1Kernel` |
| Claim (`claim:line-ineg-kernel`, `main.tex:392-403`) | `kernelStep_trigger_density_eq`, `KernelInv`, `kernelRun_inv` |
| Lemma (`lem:ratio-kernel`, `main.tex:413-525`) | `algo1Kernel_contains_approx` |
| Claim (`claim:s-properties`, `main.tex:427-439`) | `prodUnionPMF`, `toOuterMeasure_prodUnionPMF_subset` (and inner verification in `algo1Kernel_contains_approx`) |
| Claim (Span decomposition, `main.tex:443-449`) | `oOutSlice`, `claim_oOut_span_decomp` |
| Claim (`claim:x-greater`, `main.tex:451-457`) | `claim_x_greater` |
| Claim (`claim:ineg-k`, `main.tex:459-465`) | `claim_ineg_k` |
| Claim (`claim:replace-greater`, `main.tex:471-477`) | `claim_replace_greater` |
| Algorithm 2 (`algo:simple-kernel-construction`, `main.tex:534-546`) | `matroidUnionIndepBool`, `algo2Kernel` |
| Proposition (`prop:equiv-algo-kernel`, `main.tex:548-564`) | `blocks_exists_partition_isBasis`, `notMem_closure_iff_union_indep`, `algo1Kernel_eq_algo2Kernel`, `algo2Kernel_isMaxWeightIndep`, `algo1Kernel_isMaxWeightIndep` |
| Proposition (`prop:random-seq`, `main.tex:581-634`) | `exists_dbs_sequential_sampling` |
| Appendix Table 1 & Matrix (3) (`tab:example`, `eq:matrix-example`, `main.tex:636-670`) | `appendixContractedSet`, `appendixTransitionMatrix`, `appendixStationaryDist`, `appendixTransitionMatrix_eq`, `appendixContractedSet_isDBS`, `appendixTransitionMatrix_mem_rowStochastic`, `appendixStationaryDist_spec` |

## Upstream Reuse

The formalization builds directly on canonical upstream declarations across `Mathlib`, `PaperLib`, `Cslib`, and `CslibFrontier`:

- **`Mathlib`**: `Matroid`, `Matroid.restrict`, `Matroid.contract`, `Matroid.closure`, `Matroid.sigma`, `IndepMatroid.ofFinite`, `SimpleGraph`, `PMF`, `Matrix.rowStochastic`.
- **`PaperLib`**: `Matroid.mulUnion`, `Matroid.exists_indep_iUnion_eq_ground_iff`, `Matroid.mulUnion_indep_iff_pairwiseDisjoint`, `Matroid.rk`, `Matroid.rank`, `Matroid.contract_rk_add_rk_eq`, `Matroid.restrict_rk_eq`, `Matroid.IsBase.symmetric_exchange`.
- **`Cslib` & `CslibFrontier`**: `Cslib.Algorithms.Lean.Matroid.matroidUnion`, `Cslib.Algorithms.Lean.Matroid.greedySelect`, `Cslib.Algorithms.Lean.Matroid.unitPartitionMatroid`, `Cslib.Algorithms.Lean.Submodular.weightedCoverage`, `Cslib.Algorithms.Lean.Submodular.isSubmodular_weightedCoverage`, `Cslib.Query.IndepQuery`, `Cslib.Query.ValueQuery`, `Cslib.Query.SumQuery`, `Cslib.Query.ValueIndepQuery`, `Cslib.Query.matroidGreedySelect`, `Cslib.Query.matroidGreedyMaxBasis`, `Cslib.Query.matroidIntersection`, `Cslib.Probability.PMF.uniformOfFinset`, `Cslib.Probability.PMF.toOuterMeasure_bind_toReal`, `Cslib.Probability.PMF.toOuterMeasure_toReal_biUnion_finset_le`, and `Matrix.exists_vecMul_eq_self_of_mem_rowStochastic`.

## Formalization Notes

- **Nonloop hypothesis in Proposition `prop:add-one-densest` (`main.tex:315-317`, `arXiv:2308.06520`)**:
  The statement in `main.tex:315-317` asserts that if $\max_{U \subseteq V'} \rho_{\mathcal{M}}(U) < \rho$ for a positive integer $\rho$, then for every $v \in V \setminus V'$, $\max_{U \subseteq V' \cup \{v\}} \rho_{\mathcal{M}}(U) \le \rho$. Under the paper's standing matroid conventions (which explicitly permit loops; see `main.tex:86, 219, 592`), if $v$ is a loop of $\mathcal{M}$, then $\{v\} \subseteq V' \cup \{v\}$ has rank $0$ and density $+\infty > \rho$ (the source proof at `main.tex:320` analyzes subsets $U \cup \{v\}$ with $U \subseteq V'$ non-empty, omitting the $U = \emptyset$ case).
  - Counterexample under all standing and local hypotheses (proved under standard Lean axioms): `Papers.arxiv_2308_06520.add_one_densest_counterexample_loop` in `DensityBalanced.lean` (on `Fin 2` with `M = Matroid.freeOn {0} ↾ Set.univ`, `V' = {0}`, `ρ = 2`, and loop `v = 1`).
  - Sharp repaired statement: `Papers.arxiv_2308_06520.density_insert_le_of_lt` in `DensityBalanced.lean`, adding the hypothesis `M.IsNonloop v`.
  - Downstream impact: none. Every application of Proposition `prop:add-one-densest` in the paper (`claim:line-ineg-kernel` and `prop:equiv-algo-kernel`) inserts an element $v_i \notin \operatorname{span}_{\mathcal{M}}(V')$ into the contracted matroid $\mathcal{M}/V'$, where $v_i$ is automatically a nonloop. Accordingly, all downstream claims, Lemma 19, Theorem 1, and both corollaries hold unconditionally without additional hypotheses.
