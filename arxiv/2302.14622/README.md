# Now It Compiles! Certified Automatic Repair of Uncompilable Protocols

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Now It Compiles! Certified Automatic Repair of Uncompilable Protocols*
by Luís Cruz-Filipe and Fabrizio Montesi (`arXiv:2302.14622`). All definitions, syntactic and
semantic properties of choreography amendment, Endpoint Projection (EPP) correspondence,
counterexamples to earlier literature claims, and Turing completeness theorems for Core
Choreographies (CC), projectable CC, and Stateful Processes (SP) are proved unconditionally under
standard Lean axioms.

## Source & Attribution

- **Title**: *Now It Compiles! Certified Automatic Repair of Uncompilable Protocols*
- **Author(s)**: Luís Cruz-Filipe, Fabrizio Montesi
- **Copyright**: \Copyright{Luís Cruz-Filipe and Fabrizio Montesi}
- **Source**: https://arxiv.org/abs/2302.14622 (`arXiv:2302.14622v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2302_14622` and are re-exported by
`Papers/arxiv_2302_14622/`.

| Module | Contents |
| :--- | :--- |
| `CoreChoreographies.lean` | CC syntax (`Choreography`, `DefSet`, `CCProgram`), stores (`Cslib.Mech.GlobalStore`), well-formedness (`Choreography.WF`, `ProgramWF`), and LTS semantics (`CCTr`, `ccLTS`, `CCMTr`). |
| `CoreChoreographiesConfluence.lean` | Determinism, strong 1-step/multi-step diamond (`ccTr_diamond`, `ccMTr_diamond`), unique final state, strong termination (`ccTr_acc_of_terminates`), `ProgramWF` preservation, and deadlock-freedom. |
| `StatefulProcesses.lean` | SP syntax (`Behaviour`, `Network`, `DefSetB`, `SPProgram`), network algebra, `NetworkWF`, and LTS semantics (`SPTr`, `spLTS`, `SPMTr`). |
| `EPP.lean` | Merging (`Merge`, `mergeOpt`), `MoreBranches`, behaviour projection (`BProj`, `bprojOpt`), projectability (`ProjectableB`, `ProjectableC`, `ProjectableP`), and `epp`. |
| `EPPCorrespondence.lean` | Full 1-step and multi-step completeness and soundness of EPP (`epp_complete`, `epp_complete_many`, `epp_sound`, `epp_sound_many`). |
| `Amendment.lean` | Amendment (`upList`, `addSels`, `amend`, `amendD`, `amendP`), syntactic preservation (`amend_choreographyWF`, `amend_programWF`, `amend_projectableC`), `SelExp`, and corrected completeness/soundness (`amend_complete`, `amend_complete_many`, `amend_sound`, `amend_sound_many`). |
| `RegisterMachine.lean` | Relocatable 4-instruction register machine (`RMInstr`, `RMProg`) compiling all `Nat.Primrec'`, `Nat.Partrec'`, and Mathlib `Partrec` functions (`rm_compile_partrec`). |
| `TuringCompleteness.lean` | Minimal signature (`TCVar`, `TCExpr`, `TCBExpr`), `Implements`, `SPImplements`, `amend_implements`, `epp_implements`, and Turing completeness (`cc_turing_complete`, `projCC_turing_complete`, `sp_turing_complete`). |
| `Examples.lean` | Buyer-seller, out-of-order execution, and proxy examples; formal refutations of [CM20]'s Amendment Lemma item 3 (`amendment_lemma_cm20_false`) and of the intermediate correspondence diagram (`intermediate_correspondence_false`); joint non-vacuity witnesses. |

## Correspondence with Source Paper (`main.tex`)

| Paper Item (`main.tex` lines) | Lean Declaration (`Papers.arxiv_2302_14622.*`) |
| :--- | :--- |
| CC syntax & semantics (§2.1, L290–440) | `Choreography`, `DefSet`, `CCProgram`, `CCTr`, `ccLTS`, `CCMTr` |
| Buyer-seller examples (`eq:bs-unprojectable`, `eq:bs-projectable`, `ex:bs-epp`, §1–§2.3) | `bsUnprojectable`, `bsProjectable`, `bsUnprojectable_wf`, `bsProjectable_wf`, `bsUnprojectable_not_projectable`, `amend_bsUnprojectable`, `bsProjectable_epp_buyer`, `bsProjectable_epp_seller` |
| Out-of-order example (`ex:ooe`, `eq:ooe-example`, L372–381, L441–453) | `ooeChoreography`, `ooe_exec_in_order`, `ooe_exec_out_of_order` |
| SP syntax & semantics (§2.2, L460–595) | `Behaviour`, `Network`, `DefSetB`, `SPProgram`, `NetworkWF`, `SPTr`, `spLTS`, `SPMTr` |
| Merge, `BProj`, projectability, `epp` (§2.3, L605–686) | `Merge`, `OptMerge`, `mergeOpt`, `BProj`, `bprojOpt`, `ProjectableB`, `ProjectableC`, `ProjectableP`, `projectableBDec`, `epp`, `epp_proof_irrel`, `epp_networkWF` |
| EPP operational correspondence (§2.3, citing [CMP21b]) | `epp_complete`, `epp_complete_many`, `epp_sound`, `epp_sound_many` |
| Counterexample to [CM20] Amendment Lemma (`ex:amend-fail`, `lem:amend-wrong`, L714–750) | `amendFailC`, `amendFailA`, `amendFailC'`, `amend_amendFailC`, `amendFailC_step`, `amendment_lemma_cm20_false` |
| Amendment functions (§3.1, L767–804) | `upList`, `addSels`, `amend`, `amendD`, `amendP` |
| Proxy example (§3.1, L808–820) | `proxyC`, `proxyA`, `amend_proxyC`, `proxyA_projectableC` |
| `amend_Choreography_WF` (§3.2, L828) | `amend_choreographyWF` |
| `amend_Program_WF` (§3.2, L830) | `amend_programWF` |
| `amend_projectable_C` (§3.2, L836) | `amend_projectableC` |
| Minimal `delayCond` counterexample (§3.3, L867–884) | `delayCondC`, `delayCondA`, `delayCondC'`, `amend_delayCondC`, `delayCondC_step`, `intermediate_correspondence_false` |
| `sel_exp`, `amend_complete_many`, `amend_sound_many` (§3.3, L892–924) | `SelExp`, `amend_complete`, `amend_complete_many`, `amend_sound`, `amend_sound_many` |
| `CC_Turing_Complete` (§4, L937–938) | `cc_turing_complete` |
| `projCC_Turing_Complete` (§4, L945–946) | `projCC_turing_complete` |
| `amend_implements` (§4, L950–951) | `amend_implements` |
| `SP_Turing_Complete` & `epp_implements` (§4, L959–963) | `sp_turing_complete`, `epp_implements` |

## Upstream Libraries Reused

- **CSLib**: `Cslib.LTS` and `Cslib.LTS.MTr` (`Cslib.Foundations.Semantics.LTS.Basic`) for both
  the CC and SP labelled transition systems; `Cslib.Mech.LocalStore`, `Cslib.Mech.GlobalStore`,
  and `Cslib.HasSubstitution` (`Cslib.Languages.Mech.LocalComputation`) for local/global stores
  and single-variable updates.
- **Mathlib**: `Partrec`, `Nat.Partrec'`, `Nat.Primrec'`, and `List.Vector`
  (`Mathlib.Computability.PartrecBasis`) for Kleene partial recursive functions; `List.Perm`
  (`Mathlib.Data.List.Perm.Basic`) for trace permutations in confluence and `SelExp`.
