# Speculative SAT Modulo SAT (`arXiv:2306.17765v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Speculative SAT Modulo SAT*
- **Author(s)**: Hari Govind V K, Isabel Garcia-Contreras, Sharon Shoham, Arie Gurfinkel
- **Copyright**: Copyright © 2023 Hari Govind V K, Isabel Garcia-Contreras, Sharon Shoham, Arie Gurfinkel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17765v1 (`arXiv:2306.17765v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes all definitions, algorithms, lemmas, theorems, and worked examples of *Speculative SAT Modulo SAT* (`arXiv:2306.17765v1`) in Lean 4 (`v4.36.0`). All results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`.

The formalization builds directly on upstream propositional logic carriers from `Cslib` and `CslibFrontier`:

- `Cslib.Logic.PL.{Literal, Clause, CNF, eval, Satisfiable, vars}` from `CslibFrontier.Logics.Propositional.CNF` (and `CslibFrontier.Logics.Propositional.CNF.Eval`) for clauses, CNF databases, and semantic satisfiability.
- `Cslib.Logic.PL.Proposition` from `Cslib.Logics.Propositional.Defs` for propositional Craig interpolants.
- The polymorphic polynomial CDCL trail measure (`cdclMeasure`, `cdclMeasure_backjump_lt`) generalizes the `ℕ`-indexed CDCL measure in `CslibFrontier.Algorithms.Lean.CDCL.System` to arbitrary variable types `{V : Type*}`.

## Module Structure

All declarations live in `namespace Papers.arxiv_2306_17765` (modules under `Papers/arxiv_2306_17765/`) under `Papers/arxiv_2306_17765/`:

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2306_17765/ModDRUP.lean` | `RUPDerives`, `IsRUP`, computable `chkRup` (sound & complete), `ValidDRUP`, `ValidModDRUP`, `ValidModDRUPStrict`, `modDRUP2DRUP`, Theorem 2, repaired Lemma 1, and literal Lemma 1 counterexamples. |
| `Papers/arxiv_2306_17765/Trimming.lean` | Repaired Algorithm 2 (`trimModDRUP`), Theorem 4 (`trimModDRUP_valid`), and literal Algorithm 2 pseudocode counterexamples. |
| `Papers/arxiv_2306_17765/Interpolation.lean` | `IsInterpolant`, `backwardClauses` ($L_B$), `forwardClauses` ($L_F$), Lemmas 2–3, computable Algorithm 3 (`interpolateModDRUP`), and Theorem 5. |
| `Papers/arxiv_2306_17765/SpecSMS/Trail.lean` | Synchronized two-solver trails (`JointTrail`, `TrailWF`), trail join (`joinTrails`), and polymorphic CDCL measure (`cdclMeasure`). |
| `Papers/arxiv_2306_17765/SpecSMS/Analyze.lean` | `ValidModDRUPPrefix`, `analyzeFinalS`, `analyzeFinalM`, Algorithm 1 (`reasonFromM`, `reasonFromS`), and refinement-literal existence (`analyzeFinalM_exists_ext_above`). |
| `Papers/arxiv_2306_17765/SpecSMS/Resolution.lean` | Inter-modular conflict resolution (`resolveInterModM`, `resolveSpecS`) and asserting-clause backjump extraction. |
| `Papers/arxiv_2306_17765/SpecSMS/System.lean` | `ValidInterface`, `SpecMode`, `SpecSMSState`, full `SpecStep` operational semantics, and global inductive invariant `SpecInv`. |
| `Papers/arxiv_2306_17765/SpecSMS/Invariants.lean` | Proof of `SpecStep.inv` across all 19 transition rules. |
| `Papers/arxiv_2306_17765/SpecSMS/Termination.lean` | Bounded 4-component lexicographic rank `specRank`, `SpecStep.rank_lt`, and well-founded termination `specsms_terminates`. |
| `Papers/arxiv_2306_17765/SpecSMS/Theorems.lean` | Progress (`SpecInv.exists_step`), Theorems 1 & 3, end-to-end `specsms_produces_interpolant`, and Section 5 `NextSplit` callbacks (`GuidedStep`, `example5NextSplit`, `example6NextSplit`). |
| `Papers/arxiv_2306_17765/Examples.lean` | Concrete Example 3 speculation/refinement trace, Figure 2 18-step modular DRUP proof, Example 4 interpolant `(s₂ ⇒ s₃) ⇒ (s₁ ⇒ s₄)`, and joint non-vacuity witnesses. |

## Formalized Results

| Paper Item | Source Location | Lean Declaration (`Papers.arxiv_2306_17765.*`) |
| --- | --- | --- |
| Algorithm 1 (`Reason`) | `main.tex:558-576` | `reasonFromM`, `reasonFromS`, `resolveSpecS` |
| Example 3 (Refinement) | `main.tex:478-529` | `ex3PhiS`, `ex3PhiM`, `ex3_specsms_sat_trace` |
| **Theorem 1** (`thm:specsms`) | `main.tex:578-581` | `theorem_specsms`, `specsms_terminates`, `SpecInv.sat_sound`, `SpecInv.unsat_sound` |
| **Theorem 2** (ModDRUP soundness) | `main.tex:629-631` | `modDRUP_unsat`, `unsat_of_isModDRUPProofOf` |
| **Lemma 1** (`modDRUP2DRUP`) | `main.tex:643-646` | `modDRUP2DRUP_valid` (repaired under `main.tex:648`; see Formalization Notes) |
| **Theorem 3** (`specSMS` proofs) | `main.tex:657-659` | `specsms_produces_modDRUP` |
| Algorithm 2 (`alg:smstrim`) | `main.tex:662-699` | `trimModDRUP`, `trimModDRUPAux` (repaired; see Formalization Notes) |
| **Theorem 4** (Trimming validity) | `main.tex:726-728` | `trimModDRUP_valid`, `trimModDRUP_noDel`, `trimModDRUP_copyOverInterface` |
| Figure 2 (`fig:drup`) | `main.tex:730-760` | `fig2Proof`, `fig2Proof_strict`, `fig2Proof_modDRUP2DRUP_valid`, `fig2Proof_unsat` |
| Algorithm 3 (`alg:smsitp`) | `main.tex:764-792` | `interpolateModDRUPClauses`, `interpolateModDRUP` |
| Example 4 (Interpolation) | `main.tex:809-821` | `fig2Proof_example4_interpolant` |
| **Lemma 2** (`lm:itpinv`) | `main.tex:824-827` | `itp_copy_invariant` |
| **Lemma 3** (`lm:itpindinv`) | `main.tex:832-836` | `itp_inductive_invariant`, `itp_prefix_inductive_invariant` |
| **Theorem 5** (Interpolation) | `main.tex:841-844` | `modDRUP_interpolant_of_support`, `unoptimized_modDRUP_interpolant`, `interpolateModDRUP_isInterpolant`, `trim_then_interpolate_isInterpolant`, `specsms_produces_interpolant` |
| Section 5 Callbacks (`NextSplit`) | `main.tex:854-910` | `isFixed`, `NextSplit`, `GuidedStep`, `guided_specsms_terminates`, `example5NextSplit`, `example6NextSplit`, `ex3_guided_speculate_trace` |
| Appendix A Rules | `main.tex:998-1131` | `SpecStep`, `NormalConflictStep`, `SpecSConflictStep`, `SpecStep.inv` |

## Formalization Notes

During formalization of `arXiv:2306.17765v1`, two small discrepancies in the preprint's formal statements and pseudocode were identified and resolved with explicit Lean witnesses and sharp repairs:

1. **Lemma 1 (`main.tex:643-646`) and the modular DRUP copy condition (`main.tex:624` vs. `main.tex:648`):**
   - At `main.tex:624`, the definition of a valid modular DRUP proof (`ValidModDRUP`) validates a copy step `(cp(src), dst, cls)` by requiring only `act_clauses(π^i, src) ⊢_UP cls`, whereas the lock-step modular validator described at `main.tex:648` (and relied on by Algorithms 2 and 3) checks membership `cls ∈ act_clauses(π^i, src)` (`ValidModDRUPStrict`).
   - Under the weaker RUP-only copy condition of `main.tex:624`, literal Lemma 1 (`ValidModDRUP π → ValidDRUP (modDRUP2DRUP π)`) does not hold in general: (i) removing a `cp` step that introduced a non-member RUP unit clause breaks subsequent RUP steps because RUP is not transitive without adding intermediate clauses (witnessed by `Papers.arxiv_2306_17765.modDRUP2DRUP_literal_counterexample_rup`), and (ii) a proof ending with `(cp(s), m, ⊥)` is left without a final `⊥` step after `modDRUP2DRUP` strips all `cp` steps (witnessed by `Papers.arxiv_2306_17765.modDRUP2DRUP_literal_counterexample_bot`).
   - Under the membership copy condition of `main.tex:648` (`ValidModDRUPStrict`), Lemma 1 holds cleanly (`Papers.arxiv_2306_17765.modDRUP2DRUP_valid`), handling both final step shapes `(rup, m, ⊥)` and `(cp(s), m, ⊥)`. Moreover, **Theorem 2** (`modDRUP_unsat`) and **Lemmas 2–3** (`itp_copy_invariant`, `itp_inductive_invariant`) hold even under the weaker literal `main.tex:624` definition.

2. **Algorithm 2 (`alg:smstrim`, `main.tex:662-699`) initialization and deletion-revival order:**
   - Line 669 initializes the marked sets as `M_s, M_m ← {⊥}, ∅`, which swaps the two modules: because the final step of every valid modular DRUP proof adds `⊥` to module `m` (`main.tex:625`), `⊥ ∉ M_m` causes the literal loop to skip the final step and return the empty proof `[]` (witnessed by `Papers.arxiv_2306_17765.smstrim_literal_swapped_init_counterexample`). The repaired initialization is `M_s, M_m ← ∅, {⊥}`.
   - Lines 671–676 check `if cls ∉ M_idx then continue` before `if type = del then S_idx.Revive(cls); continue`. When a deleted clause is needed to justify an earlier `rup` step (and therefore is not yet marked when the backward scan passes the `del` step), the literal check skips reviving it, causing the earlier `rup` step to fail validation (witnessed by `Papers.arxiv_2306_17765.smstrim_literal_del_order_counterexample`). Checking `type = del` and reviving `cls` before the unmarked skip restores validity; Theorem 4 (`Papers.arxiv_2306_17765.trimModDRUP_valid`) is proved for this repaired Algorithm 2.

3. **Minor notation clarifications:**
   - Prefix indexing `π^i` (`main.tex:612, 623-624`) is formalized as `π.take i` (0-indexed steps strictly preceding `π[i]`), preventing vacuous self-justification of `rup`/`cp` steps.
   - In the discussion before Theorem 5 (`main.tex:839`), the parenthetical `sup(cls) ∧ Φ_s ⊢_UP cls` is semantic entailment (`∀ σ, sup(cls).eval σ = true → Φ_s.eval σ = true → cls.eval σ = true`) rather than single-step RUP in general, since `sup(cls)` collects backward supports transitively across multiple `rup` steps; semantic entailment is exactly what the proof of Theorem 5 uses (`modDRUP_interpolant_of_support`, `interpolateModDRUP_isInterpolant`).
   - Example 3 (`main.tex:518-524`) notes that `c₂ = (j ∨ k)` is already over interface variables; our `reasonFromM` runs `analyzeFinalM` directly, triggering `REFINE` on the same conflict in clause (4) (`ex3_specsms_sat_trace`) and converging to `⟨F, F⟩`.
