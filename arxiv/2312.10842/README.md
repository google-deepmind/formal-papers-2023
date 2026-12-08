# Compositional Inductive Invariant Based Verification of Neural Network Controlled Systems (`arXiv:2312.10842`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Yuhao Zhou and Stavros Tripakis, *Compositional Inductive Invariant Based Verification of Neural Network Controlled Systems* (`arXiv:2312.10842`). All formalized mathematical definitions, theorems, algorithm soundness/non-termination proofs, counterexamples, and case-study verifications are proved unconditionally under standard Lean axioms with zero `sorry`s.

## Source & Attribution

- **Title**: *Compositional Inductive Invariant Based Verification of Neural Network Controlled Systems*
- **Author(s)**: Yuhao Zhou, Stavros Tripakis
- **Copyright**: Copyright © 2023 Yuhao Zhou, Stavros Tripakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10842 (`arXiv:2312.10842v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, equation, theorem, algorithm correctness/non-termination property, counterexample, and symbolic case-study specification in `main.tex` is formalized in `namespace Papers.arxiv_2312_10842` and proved under standard Lean axioms:

- **Section 2 (Preliminaries & Problem Statement)**: Symbolic transition systems (`STS`), infinite traces (`STS.IsTrace`), reachable state sets (`STS.reachableSet`), invariants (`STS.IsInvariant`), inductive invariants (`STS.IsInductiveInvariant`), soundness of the inductive invariant method (`STS.IsInductiveInvariant.isInvariant_safe`), feed-forward neural networks with per-layer activations and ReLU (`FeedForwardNN`, `relu`), and deadlock-free closed-loop neural network controlled systems (`NNCS`) with temporary action-variable elimination (`NNCS.next_iff_nextEnv_fNN`).
- **Sections 3.1–3.3 (Compositional Method & Falsification)**: Theorem 1 (Soundness), Theorem 2 (Completeness), the Mod-4 counterexample showing incompleteness of naive bridge predicates and completeness of generalized bridge predicates, Theorem 3 (Condition (6) holds by construction via `AllPosts` postconditions and decompositions), clause-wise environment decomposition (Equation (14)), Theorem 4 (Falsifying Inductiveness, under the Section 2 standing assumptions of a functional controller and deadlock-free environment, together with a general relational version and a sharpness witness for deadlock-freedom), and the remark that failing a single bridge check does not disprove inductiveness.
- **Section 3.4 (Algorithm 1)**: Non-deterministic small-step operational semantics (`AlgStep`) of `CheckInductiveness`, loop invariant preservation (`algInv_preserved`), partial correctness for both `(True, Bridge)` (`alg_verified_sound`, `nncs_alg_verified_sound`) and `(False, p)` (`alg_falsified_sound_rel`, `alg_falsified_sound`), and an infinite-state non-termination execution witness (`alg_nontermination_exists`).
- **Section 4 (Case Studies & Splitting)**: Closed hyperrectangles (`Hyperrectangle`), binary midpoint splitting along one or all dimensions (`Hyperrectangle.splitDim`, `Hyperrectangle.splitAll`, and the `[1, 2]` example), the deterministic and non-deterministic 2D maze NNCS specifications (`detMazeNNCS`, `ndetMazeNNCS`), verification of Conditions (2) and (4) (`maze_init_imp_indInv`, `maze_indInv_imp_safe`), and concrete 2-layer ReLU `FeedForwardNN` controllers witnessing compositional safety verification and falsification.

**Unformalized empirical content**: Section 4.2 Table 1 (execution times, split counts, and Z3/AutoLIRPA query counts on externally trained PyTorch models of sizes $2 \times 32$ through $2 \times 1024$) and Appendix A (ONNX/NNet model conversion experiments and 50-step JuliaReach/NNV reachability plots) report empirical tool benchmarks on external binary weights not present in `main.tex`, and are not formalized.

## Module Structure

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2312_10842/](Papers/arxiv_2312_10842/) | Public root umbrella importing all four modules |
| [Defs.lean](Papers/arxiv_2312_10842/Defs.lean) | `STS`, `FeedForwardNN`, `relu`, `NNCS`, compositional and falsification predicates |
| [Compositional.lean](Papers/arxiv_2312_10842/Compositional.lean) | Theorems 1–4, clause-wise decomposition, deadlock sharpness, failed-bridge remark |
| [Algorithm.lean](Papers/arxiv_2312_10842/Algorithm.lean) | Algorithm 1 small-step semantics, loop invariant, soundness, infinite-state non-termination |
| [Examples.lean](Papers/arxiv_2312_10842/Examples.lean) | Figure 1(a)–(b) Mod-4 systems, naive-bridge incompleteness, hyperrectangle splitting, 2D mazes, ReLU NNCS witnesses |

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2312_10842.*`) |
| :--- | :--- |
| §2 STS, traces, `Reach(M)` (L128–143) | `STS`, `STS.IsTrace`, `STS.reachableSet`, `STS.reachableSet_eq_reflTransGen_of_serial` |
| §2 Invariants & Inductive Invariants, Eqs. (2)–(4) (L180–200) | `STS.IsInvariant`, `STS.IsInductive`, `STS.IsInductiveInvariant`, `STS.IsInductiveInvariant.isInvariant_safe` |
| §2 Feed-Forward NNs & ReLU (L202–211) | `relu`, `FeedForwardNN`, `FeedForwardNN.evalPrefix`, `FeedForwardNN.eval`, `FeedForwardNN.eval_eq_mlpSpec_realize` |
| §2 NNCS & deadlock-freedom (L213–225) | `NNCS`, `NNCS.nextNNC`, `NNCS.next`, `NNCS.next_iff_nextEnv_fNN`, `NNCS.serial_next` |
| Fig. 1(a) Mod-4 counter (L145–158, 185) | `mod4Counter`, `mod4Counter_safe_isInductiveInvariant`, `mod4Counter_nonneg_isInvariant`, `mod4Counter_reachableSet_eq` |
| Fig. 1(b) Mod-4 NNCS (L160–174) | `mod4EnvNext`, `mod4NNCS`, `mod4ControllerNNCS` |
| Theorem 1 (Soundness, `thm:sufficiency_of_bridge_predicate`, L265–268) | `sufficiency_of_bridge_predicate`, `nncs_inductive_of_bridge`, `nncs_safe_of_bridge` |
| Theorem 2 (Completeness, `thm:existence_of_bridge_predicate`, L272–275) | `existence_of_bridge_predicate`, `nncs_existence_of_bridge_predicate`, `monolithicInductive_iff_exists_bridge` |
| §3.1 Naive bridge incompleteness (L282–304) | `IsNaiveBridge`, `mod4RelationalNextNNC`, `mod4StrongestNaiveBridge_strongest`, `no_naive_bridge_mod4Relational`, `no_naive_bridge_mod4NNCS` |
| §3.1 Generalized bridge example, Eqs. (9)–(10) (L306–325) | `mod4GenBridge`, `mod4GenBridge_valid_relational`, `mod4GenBridge_valid_nncs` |
| §3.2 `AllPosts`, Eqs. (11)–(13) & Theorem 3 (`thm:nnc_check_valid_by_construction`, L332–377) | `allPosts`, `disjBridge`, `IsDecomposition`, `nncCheck_disjBridge_iff_forall_clause`, `nnc_check_valid_by_construction` |
| §3.2 Clause-wise `EnvCheck`, Eq. (14) (L379–403) | `envCheck_disjBridge_iff`, `monolithicInductive_of_decomposition`, `monolithicInductive_of_single_post` |
| §3.3 Eqs. (15)–(18) & Theorem 4 (`thm:falsifying_predicate`, L405–432) | `FalsifyingNncCheck`, `FalsifyingEnvCheck`, `falsifying_combined`, `falsifying_predicate_rel`, `falsifying_predicate`, `not_isInductive_of_falsifying` |
| §3.4 Algorithm 1 (`alg:inductiveness_check`, L465–492) | `AlgState`, `AlgStep`, `algLTS`, `AlgInv`, `algInv_preserved`, `alg_verified_sound`, `nncs_alg_verified_sound`, `alg_falsified_sound`, `mod4ControllerNNCS_alg_verified` |
| §3.4 Termination remark (L496–499) | `alg_nontermination_exists` |
| §4.1 Hyperrectangle midpoint splitting (L538–541) | `Hyperrectangle`, `Hyperrectangle.splitDim`, `Hyperrectangle.splitDim_cover`, `Hyperrectangle.splitDim_unitInterval_example`, `Hyperrectangle.splitAll_spec` |
| §4.2 Deterministic & non-deterministic 2D mazes (L546–603) | `mazeInitBox`, `mazeIndInvBox`, `mazeSafeBox`, `detMazeNNCS`, `ndetMazeNNCS`, `maze_init_imp_indInv`, `maze_indInv_imp_safe`, `safeMazeReLUNN_ndet_safe_via_compositional`, `unsafeMazeReLUNN_ndet_falsified_via_thm4` |

## Upstream Libraries Reused

- **Cslib**: `Cslib.LTS`, `Cslib.LTS.TrInv`, `Cslib.LTS.CanReach`, `Cslib.LTS.OmegaExecution`, `Cslib.LTS.reflTransGen_unlabelledTr_iff`, `Cslib.ωSequence`, `Cslib.ωSequence.iterate`, `Relation.Preserves`, `Relation.Serial`, `Relation.preserves_reflTransGen_iff`.
- **TauCeti**: `TauCeti.Neuromanifold.MLPSpec`, `TauCeti.Neuromanifold.MLPSpec.realize`, `TauCeti.Neuromanifold.reluActivation`.
- **Mathlib**: `Relation.ReflTransGen`, `Matrix.mulVec`, `ℝ`, and standard order/set libraries.

## Modeling Notes

- **Theorem 4 and standing NNCS assumptions**: Theorem 4 (`thm:falsifying_predicate`) relies on the standing assumptions stated in Section 2 (`main.tex:221, 224`) that `Next_NNC` is defined by a controller function `a = f_NN(s)` and `Next_ENV` is deadlock-free. Both the NNCS specialization (`falsifying_predicate`) and a strictly more general relational version (`falsifying_predicate_rel`) are formalized, alongside `falsifying_predicate_deadlock_necessary` confirming that deadlock-freedom cannot be dropped.
- **Algorithm 1 satisfiability at Line 11**: In the exact semantic operational semantics `AlgStep`, entering the `else if` branch (`AlgStep.falsify`) requires Line 8 to fail, which automatically yields a witness `∃ s, p s` without requiring an additional satisfiability hypothesis on the initial candidate `IndInv`.
