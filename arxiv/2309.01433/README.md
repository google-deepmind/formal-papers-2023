# Lifting the Reasoning Level in Generic Weak Memory Verification (Extended Version)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Lara Bargmann and Heike Wehrheim, *"Lifting the Reasoning Level in Generic Weak Memory Verification (Extended Version)"* (`arXiv:2309.01433`).

All definitions, lemmas, proof rules, soundness theorems, the Write-to-Read-Causality (WRC) litmus-test proof outline, and concrete memory-model instantiations are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2309_01433`, building directly on `Mathlib.Basic.Rel` (`SetRel`, `SetRel.core`) and `Cslib.Foundations.Semantics.LTS.Basic` (`Cslib.LTS`, `Cslib.LTS.MTr`).

## Source & Attribution

- **Title**: *Lifting the Reasoning Level in Generic Weak Memory Verification (Extended Version)*
- **Author(s)**: Lara Bargmann, Heike Wehrheim
- **Copyright**: Copyright © 2023 Lara Bargmann, Heike Wehrheim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01433 (`arXiv:2309.01433v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_01433/Syntax.lean` | Program syntax (`AtomCmd`, `Cmd`, `ConcurrentProgram`), actions (`Act`, `ExtAct`, `Act.var`, `Act.rdval`, `Act.wrval`, `Rd`, `Wr`, `ActOn`, `IsSyncPair`), local register expressions/predicates (`LocalExpr`, `LocalPred`, `regs`, `subst`), and `wlp`/`dis` algebra (Figure 2). |
| `Papers/arxiv_2309_01433/Axioms.lean` | Generic weak-memory transition systems (`WeakMemoryTS` on `Cslib.LTS`), view-preserving simulation `β` (Definition 1), six atomic view-based assertions (Definition 2), `GlobalAssertion`/`Assertion`, `β`-stability (Definition 3), all 15 memory-model axioms (**C1**–**C4**, **SV1**–**SV2**, **RW1**–**RW7**, **FNC**, **MP**), `HasLocalSemantics`, Lemma 1 (`fence_stable`), and Lemma 2 (`read_stable`). |
| `Papers/arxiv_2309_01433/Rules.lean` | Command transition semantics `cmdRel`, Hoare triples `HoareTriple`, Owicki-Gries proof outlines (Definition 4) with operational soundness via `Cslib.LTS.MTr` (`ProofOutline.invariant_of_mTr`, `ProofOutline.terminating_post`), backward substitution, Lemma 3 (`global_fence`), Lemma 4 (`global_read`), and Theorems 1–4 (`general_rules_sound`, `fence_rules_sound`, `read_rules_sound`, `write_rules_sound`). |
| `Papers/arxiv_2309_01433/WRC.lean` | Figure 1 WRC litmus-test proof outline (`wrcOutline`, `wrcPre`, `wrcPost`, `wrcP11`–`wrcP32`), Section 3.2 axiom-level example (`wrc_axiom_level_step`), all 31 Hoare triples from Tables 1–2, Lemma 5 (`wrc_proofOutline_valid`), and operational corollary (`wrc_terminating_post`). |
| `Papers/arxiv_2309_01433/SCModel.lean` | Register-independent `MemoryModel` product lifting (`MemoryModel.toWeakMemoryTS`, `MemoryModel.hasLocalSemantics`) and Sequential Consistency (`scSystem`), proving all 15 axioms (`scSystem_all_axioms`) and WRC non-vacuity (`scSystem_wrc_valid_and_inhabited`). |
| `Papers/arxiv_2309_01433/ViewModel.lean` | Non-SC modification-order view-based weak memory model (`viewSystem`), proving all 15 axioms (`viewSystem_all_axioms`), non-SC multi-value observation and nontrivial `β` (`viewSystem_nontrivial_weak_state`), and WRC non-vacuity (`viewSystem_wrc_valid_and_inhabited`). |
| `Papers/arxiv_2309_01433/` | Root re-export module for `Papers.arxiv_2309_01433`. |

## Paper-to-Lean Correspondence

All declarations live inside `namespace Papers.arxiv_2309_01433`:

| Paper Item (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Section 2 syntax & actions (`sec:axiom`, L184–202) | `AtomCmd`, `Cmd`, `ConcurrentProgram`, `Act`, `ExtAct`, `Act.var`, `Act.rdval`, `Act.wrval`, `Act.Rd`, `Act.Wr`, `Act.RdVal`, `Act.WrVal`, `Act.ActOn`, `Act.RdOn`, `Act.WrOn`, `Act.RdOnVal`, `Act.WrOnVal`, `Act.IsSyncPair` |
| Figure 2 `wlp` properties (`fig:wlp`, L216–235) | `wlp`, `dis`, `wlp_univ`, `wlp_mono`, `wlp_comp`, `image_wlp_subset`, `wlp_inter`, `wlp_union_subset` |
| Definition 1 (`def:beta`, L273–287) | `WeakMemoryTS.IsViewPreservingSim`, `WeakMemoryTS.beta`, `WeakMemoryTS.isViewPreservingSim_beta`, `WeakMemoryTS.subset_beta_of_isViewPreservingSim` |
| Figure 3 Core axioms (`fig:core-axioms`, L289–302) | `WeakMemoryTS.AxiomC1`, `AxiomC2`, `AxiomC3`, `AxiomC4` |
| Definition 2 (`def:assertions`, L313–331) | `WeakMemoryTS.impossibleVal`, `definiteVal`, `maxView`, `maxVal`, `syncCondObs`, `condObs`, `GlobalAssertion`, `Assertion` |
| Figure 4 Shared-variable axioms (`fig:sv-axioms`, L333–352) | `WeakMemoryTS.AxiomSV1`, `AxiomSV2`, `AxiomRW1`–`AxiomRW7` |
| Definition 3 (`β`-stability, L365–370) | `WeakMemoryTS.IsBetaStable`, `WeakMemoryTS.evalGlobal_isBetaStable` |
| Axioms **FNC** and **MP** (L398–408) | `WeakMemoryTS.AxiomFNC`, `WeakMemoryTS.AxiomMP` |
| Lemma 1 (`lem:fencestable`, L418–420) | `WeakMemoryTS.fence_stable` |
| Lemma 2 (`lem:readstable`, L423–425) | `WeakMemoryTS.read_stable` |
| Definition 4 (`def:correct`, L446–450) | `ThreadOutline`, `ProofOutline`, `WeakMemoryTS.LocallyCorrect`, `WeakMemoryTS.GloballyCorrect`, `WeakMemoryTS.ValidProofOutline` |
| Section 3.2 axiom-level step (L453–478) | `wrc_axiom_level_step` |
| Theorem 1 & Figure 5 (`th:general`, `fig:genrules`, L487–525) | `WeakMemoryTS.rule_true`, `rule_false`, `rule_mono`, `rule_conj`, `rule_disj`, `WeakMemoryTS.general_rules_sound` |
| Lemma 3 (`lem:globalfence`, L545–548) | `WeakMemoryTS.global_fence` |
| Theorem 2 & Figure 6 (`th:fence`, `fig:fencerules`, L529–553) | `WeakMemoryTS.rule_fence1`, `rule_fence2`, `rule_fence3`, `WeakMemoryTS.fence_rules_sound` |
| Lemma 4 (`lem:globalread`, L575–578) | `WeakMemoryTS.global_read`, `WeakMemoryTS.global_readSync` |
| Theorem 3 & Figure 7 (`th:read`, `fig:readrules`, L555–591) | `WeakMemoryTS.rule_read1`–`rule_read3`, `rule_conRead1`, `rule_conRead2`, `rule_readReg`, `rule_locRead`, `WeakMemoryTS.read_rules_sound` |
| Theorem 4 & Figure 8 (`th:write`, `fig:writerules`, L594–635) | `WeakMemoryTS.rule_write1`–`rule_write6`, `rule_conWrite1`, `rule_conWrite2`, `rule_writeReg`, `WeakMemoryTS.write_rules_sound` |
| Figure 1 & Lemma 5 (`fig:wrc`, `th:proofoutline`, L126–178, L641–753) | `wrcOutline`, `wrc_proofOutline_valid`, `wrc_terminating_post` |

## Scope & Generalization Remarks

- **Sharper axiom hypotheses in `Fence3` and `ConWrite2`**: The paper's Appendix proves the view-transfer inclusion `[x = v]_t ∩ x_{↑t'} ⊆ [x = v]_{t'}` via **RW6** and **C2**. Proving it directly by contrapositive (`WeakMemoryTS.maxVal_inter_maxView_subset`) requires only **C2**, so `rule_fence3` and `rule_conWrite2` hold without **RW6** (strictly generalizing Figures 6 and 8; **RW6** remains required in `rule_write6`, `rule_conWrite1`, and Lemma 5 `wrc_proofOutline_valid`).
- **Owicki-Gries interference-freedom and operational soundness**: Following Tables 1–2 and the 31-triple count in Section 5, `GloballyCorrect` ranges over distinct thread pairs `t ≠ t'`, and `ProofOutline.terminating_post` connects any valid proof outline directly to interleaved multistep executions (`Cslib.LTS.MTr`).
- **Concrete memory-model instantiations**: Both Sequential Consistency (`scSystem`) and a non-SC modification-order view model (`viewSystem`) are proved to satisfy `HasLocalSemantics` and all 15 axioms simultaneously, confirming non-vacuity of all rules and of Lemma 5 on both SC and genuine weak memory states.
