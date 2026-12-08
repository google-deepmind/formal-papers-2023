# Finding Nontrivial Minimum Fixed Points in Discrete Dynamical Systems (`arXiv:2301.04090`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, observations, claims, propositions, algorithms, and theorems in *Finding Nontrivial Minimum Fixed Points in Discrete Dynamical Systems* by Zirou Qiu, Chen Chen, Madhav V. Marathe, S. S. Ravi, Daniel J. Rosenkrantz, Richard E. Stearns, and Anil Vullikanti (`arXiv:2301.04090`).

## Scope & Completeness

All formal mathematical definitions, observations, claims, propositions, algorithms, and theorems across Sections 3–5 of `main.tex` are formalized without `sorry` under standard Lean axioms. Section 6 reports empirical heuristic experiments on real-world and synthetic networks and contains no formal theorems.

## Module Structure

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2301_04090/` | Package umbrella re-exporting all submodules |
| `Papers/arxiv_2301_04090/Defs.lean` | Abstract and encoded `(Bool, Thresh)`-SyDS definitions (undirected, progressive, directed), monotonicity (Observation 5.1), greatest fixed point existence characterization, and polynomial-time executable transitions |
| `Papers/arxiv_2301_04090/InapproxAbstract.lean` | Abstract bipartite reduction `inapproxSyDS` from `VertexCover`, Claims 3.1.1 and 3.1.2, and the `n^{1 - ε}` gap inequality |
| `Papers/arxiv_2301_04090/InapproxReduction.lean` | Graph-connecting gadget `connectSimpleGraph` and exact isomorphism between `mvcToSyDS` and `inapproxSyDS` |
| `Papers/arxiv_2301_04090/Inapprox.lean` | Theorem 4.1 (`n^{1 - ε}`-inapproximability on bipartite and general graphs unless `P = NP`) and `NP`-completeness of `NMIN-FPE` |
| `Papers/arxiv_2301_04090/W1Hard.lean` | Theorem 4.2 and Claim 3.2.1 (`W[1]`-hardness parameterized by fixed-point Hamming weight `q` via subdivision reduction from `Clique`) |
| `Papers/arxiv_2301_04090/SpecialCases.lean` | Theorem 5.2 (`thm:special_poly`), Claims 4.1.1–4.1.4, Algorithms 1–2 (polynomial-time algorithms for zero-threshold, progressive, DAG, and complete-graph instances), and Section 5.2 polynomial-time existence test |
| `Papers/arxiv_2301_04090/FPT.lean` | Theorem 5.3 (`thm:fpt`, fixed-parameter tractability w.r.t. the number `k` of vertices with threshold strictly greater than `1`) |
| `Papers/arxiv_2301_04090/GeneralNetworks.lean` | Section 5.2 ILP equivalence (`ilp_min`), connectedness of nontrivial minimum fixed points, greedy heuristic framework (Proposition 5.4, residual recurrence, Algorithms 3–4), and concrete non-degenerate joint-hypothesis witnesses |

## Theorem & Claim Correspondence (`main.tex`)

All declarations live in `namespace Papers.arxiv_2301_04090`.

| Paper Item (`arXiv:2301.04090`) | Source Location | Lean Declaration(s) |
| --- | --- | --- |
| `(Bool, Thresh)`-SyDS, fixed points, `NMIN-FPE` | `main.tex:270-324` | `ThreshSyDS`, `DirThreshSyDS`, `SyDSInstance`, `NMinFPEInstance`, `NMinFPE`, `BipartiteNMinFPE`, `ProgNMinFPE`, `DirNMinFPE` |
| Theorem 4.1 (`thm:hard-to-approx`, `n^{1 - ε}`-inapproximability) | `main.tex:338-413` | `nmin_fpe_bipartite_inapprox`, `nmin_fpe_inapprox`, `nmin_fpe_npComplete`, `bipartite_nmin_fpe_npHard` |
| Claim 3.1.1 (state-`1` in `X ∪ Y ∪ {z}` iff all `y_e = 1` when `w = 0`) | `main.tex:373-376` | `claim_3_1_1` |
| Claim 3.1.2 (all `r_i ∈ R` have state `1` in NO-instances, weight `≥ β`) | `main.tex:378-383` | `claim_3_1_2` |
| Theorem 4.2 (`thm:w1`, `W[1]`-hardness in Hamming weight `q`) | `main.tex:428-456` | `nmin_fpe_w1_hard`, `bipartite_nmin_fpe_w1_hard`, `fptReducible_clique_nmin_fpe` |
| Claim 3.2.1 (`claim:6:10`, lower bound `k(k + 1) / 2`) | `main.tex:446-450` | `claim_3_2_1` |
| Observation 5.1 (`obs:monotone`, monotonicity) | `main.tex:477-479` | `ThreshSyDS.successor_monotone`, `ThreshSyDS.progressiveSuccessor_monotone`, `DirThreshSyDS.successor_monotone` |
| Theorem 5.2 (`thm:special_poly`, prefixed `{4.1}` in source) | `main.tex:483-493` | `nmin_fpe_special_cases_mem_P` |
| Claim 4.1.1 (`claim1:nminfpe_p`, zero-threshold vertex) | `main.tex:499-507` | `zeroThresh_least_nontrivialFixedPoint`, `nmin_fpe_zeroThresh_mem_P` |
| Claim 4.1.2 (`claim2:nminfpe_p`, progressive threshold model) | `main.tex:510-516` | `progressive_minFixedPoint_correct`, `prog_nmin_fpe_mem_P` |
| Claim 4.1.3 & Algorithm 1 (`claim4:nminfpe_p`, `alg:nminfpe_dag_supp`, DAGs) | `main.tex:518-525, 539-571` | `dag_no_nontrivial_of_ge_two`, `dag_alg1_correct`, `dag_alg1_correct_of_pos_threshold`, `dag_nmin_fpe_mem_P` |
| Claim 4.1.4 & Algorithm 2 (`alg:nminfpe_complete`, complete graphs) | `main.tex:526-537, 573-618` | `complete_alg2_optimal`, `complete_nmin_fpe_iff`, `complete_nmin_fpe_mem_P` |
| Theorem 5.3 (`thm:fpt`, `FPT` in number of threshold-`> 1` vertices) | `main.tex:625-645` | `threshOne_component_evolve_correct`, `highThresh_induced_fixedPoint_iff`, `fpt_decomposition_iff`, `nmin_fpe_mem_FPT` |
| Nontrivial fixed point existence in `P` | `main.tex:648` | `exists_nontrivialFixedPoint_iff_greatest`, `hasNontrivialFixedPoint_mem_P` |
| ILP formulation (`ilp_min`, constraints (5a)–(5e)) | `main.tex:650-665` | `IsILPFeasible`, `IsILPOptimal`, `ilp_feasible_iff_nontrivialFixedPoint`, `ilp_optimal_iff_nontrivialMinFixedPoint` |
| Proposition 5.4 (fixed-point condition iff `δ^{(k)} = 0`) | `main.tex:702-704` | `fixedPoint_iff_totalResidual_eq_zero`, `totalResidual_step_eq` |
| Connectedness of nontrivial minimum fixed points | `main.tex:709` | `nontrivialMinFixedPoint_induced_connected` |
| Algorithms 3 & 4 (`alg:main`, `alg:sub`, greedy framework) | `main.tex:669-747` | `objGreedyFull`, `objGreedyNP`, `objGreedyThresh`, `greedySeeded`, `greedySeeded_isNontrivialFixedPoint`, `greedyNM1FPE`, `greedyNM1FPE_spec` |

## Upstream Libraries Reused

- **Mathlib**: `SimpleGraph`, `Digraph`, `SimpleGraph.IsBipartite`, `SimpleGraph.IsNClique`, `SimpleGraph.IsVertexCover`, `SimpleGraph.Connected`, `SimpleGraph.induce`, `Real.rpow`, `Finset`.
- **CslibFrontier**: `Cslib.Complexity.P`, `Cslib.Complexity.NP`, `Cslib.Complexity.NPHard`, `Cslib.Complexity.NPComplete`, `Cslib.Complexity.FPT`, `Cslib.Complexity.WHard`, `Cslib.Complexity.FPTReducible`, `Cslib.Complexity.DecidableInExpTime.of_exhaustiveSearch`, `Cslib.Complexity.Graph`, `Cslib.Complexity.Graph.IsDirAcyclic`, `Cslib.Complexity.VertexCover`, `Cslib.Complexity.VertexCover_npComplete`, `Cslib.Complexity.Clique`, `Cslib.Complexity.Clique_wHard`, and `Turing.MultiTapeTM.ComputableInPolyTime`.

## Source & Attribution

- **Title**: *Finding Nontrivial Minimum Fixed Points in Discrete Dynamical Systems*
- **Author(s)**: Zirou Qiu, Chen Chen, Madhav V. Marathe, S. S. Ravi, Daniel J. Rosenkrantz, Richard E. Stearns, Anil Vullikanti
- **Copyright**: Copyright © 2023 Zirou Qiu, Chen Chen, Madhav V. Marathe, S. S. Ravi, Daniel J. Rosenkrantz, Richard E. Stearns, Anil Vullikanti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04090 (`arXiv:2301.04090v5`); arXiv:2301.04090
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
