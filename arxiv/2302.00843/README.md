# Computational Dualism and Objective Superintelligence (`arXiv:2302.00843v7`)

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, structural properties, and theorems in Sections 2 and 3 of Michael Timothy Bennett, *Computational Dualism and Objective Superintelligence* (`arXiv:2302.00843v7`), verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All references below refer to the compiled source `main.tex` of Michael Timothy Bennett, *Computational Dualism and Objective Superintelligence* (`arXiv:2302.00843v7`). Every item is accompanied by a compiling Lean counterexample on finite carriers satisfying the paper's standing assumptions (`[Nonempty Φ]`, `v.Finite`) and a sharp amended theorem in `namespace Papers.arxiv_2302_00843`.

### 1. Section 2, Definition 3 (`v`-task, `main.tex` lines 207–208) — Generational Level Direction

- **Source text**: Definition 3 defines task `α` to be a child of `ω` (`α ⊑ ω`) when `I_α ⊂ I_ω` and `O_α ⊆ O_ω`, defines the level of `α` as the largest `k` admitting an ascending chain `α = α₀ ⊑ α₁ ⊑ ... ⊑ α_k` of `v`-tasks, and remarks: *"A child is always "lower level" than its parents."*
- **Note**: Under the explicit ascending-chain formula (`α₀ = α` with `αᵢ ⊑ αᵢ₊₁`), any ascending chain starting from a parent `ω` can be prepended by its child `α`, so the parent has strictly smaller numerical level than the child:
  - `Papers.arxiv_2302_00843.taskLevel_parent_lt_child` proves `taskLevel v ω < taskLevel v α` whenever `IsChild α ω` (assuming `v.Finite`, `IsTask v α`, `IsTask v ω`).
  - `Papers.arxiv_2302_00843.exampleTaskHierarchy_witness` (`Tasks.lean`) gives an explicit finite witness on `Φ = Fin 3` with `¬ HasNoAbstraction v`, `IsTask v α`, `IsTask v ω`, `IsChild α ω`, and `taskLevel v ω < taskLevel v α`.
- **Formalized statement**: Defining level via descending chains `α₀ = α` with `αᵢ₊₁ ⊑ αᵢ` (`Papers.arxiv_2302_00843.descTaskLevel`) satisfies `descTaskLevel v α < descTaskLevel v ω` (`Papers.arxiv_2302_00843.descTaskLevel_child_lt_parent`).

### 2. Section 2, Definition 5 (learning, `main.tex` lines 234–248) — Orientation of the Weakness Proxy

- **Source text**: Definition 5 defines `l₁ <_w l₂ ↔ |E_{l₁}| < |E_{l₂}|`, defines `l₁ <_g l₂` by strict inequality of uniform generalisation probability over `Γ_v`, defines `MoreSampleEfficient`, and states under `(optimal proxy)` that *"There is no proxy more sample efficient than `<_w`, so we call `<_w` optimal."*
- **Note**: Under Definitions 3–5, a statement `l ∈ language v` generalises to a valid `v`-task `α ∈ taskSet v` iff `α.inputs ⊂ language v`, `¬ (α.inputs ⊆ stmtExt v l)`, and `α.correctOutputs = setExt v α.inputs ∩ stmtExt v l`. Counting over finite `v` yields:
  - `Papers.arxiv_2302_00843.ncard_generalisingTasks_eq_zero_of_eq`: `0` generalising tasks when `stmtExt v l = language v`;
  - `Papers.arxiv_2302_00843.ncard_generalisingTasks_eq_of_ssubset`: `(2 ^ (language v).ncard - 1) - 2 ^ (stmtExt v l).ncard` generalising tasks when `stmtExt v l ⊂ language v`.
  Consequently, generalisation count strictly *decreases* as `|E_l|` increases, so `genProbOrder v` coincides on `language v` with `dualWeaknessProxy v` (`weaknessProxy v l₂ l₁`) rather than `weaknessProxy v`.
- **Counterexamples**:
  - `Papers.arxiv_2302_00843.exists_moreSampleEfficient_than_weaknessProxy` (`Learning.lean`) constructs `Φ = Bool` with `v = Set.univ` where both `genProbOrder v` and `dualWeaknessProxy v` are strictly more sample efficient than `weaknessProxy v`.
  - `Papers.arxiv_2302_00843.exampleLearning_witness` (`Learning.lean`) constructs a proper finite abstraction layer (`¬ HasNoAbstraction v`) on `Φ = Fin 3` with the same separation.
- **Formalized statement**: `Papers.arxiv_2302_00843.genProbOrder_iff_dualWeaknessProxy`, `Papers.arxiv_2302_00843.sampleEfficiencyError_dualWeaknessProxy` (`= 0`), and `Papers.arxiv_2302_00843.not_exists_moreSampleEfficient_than_dualWeakness`.

### 3. Section 3, Definition 6 (utility of intelligence, `main.tex` lines 258–259) — Weakness Span vs Excess Formula

- **Source text**: Definition 6 opens with *"Utility is the difference in weakness between the weakest and strongest correct policies of a task"* and then defines `ε(γ) = max_{π ∈ Π_γ} (|E_π| - |O_γ|)`.
- **Note**: For a task `γ` that has no correct policy satisfying `stmtExt v π = γ.correctOutputs`, the weakest-vs-strongest policy span `policyWeaknessSpan v γ` can be strictly smaller than `utility v γ`.
- **Counterexample**: `Papers.arxiv_2302_00843.exists_policyWeaknessSpan_lt_utility` (`Utility.lean`) constructs a proper finite abstraction layer `v` on `Φ = Fin 3` and a valid `v`-task `γ` whose correct policy set `correctPolicies v γ` is a singleton (`policyWeaknessSpan v γ = 0`), while `utility v γ = 1`.
- **Amended relation**: `Papers.arxiv_2302_00843.policyWeaknessSpan_le_utility` (`policyWeaknessSpan v γ ≤ utility v γ`) and `Papers.arxiv_2302_00843.policyWeaknessSpan_eq_utility_of_exists_stmtExt_eq`.

### 4. Section 3, Definition 7 (uninstantiated-tasks, `main.tex` lines 262–264) — Domain of Uninstantiated-Task Maps

- **Source text**: Definition 7 asserts: *"For every `P`-task `ρ ∈ Γ_P` there exists a function `λ_ρ : 2^P → Γ_P` that takes a vocabulary `v' ∈ 2^P` and returns a `v'`-task `ω ⊑ ρ`."*
- **Note**: No such total function exists in general, for two independent reasons:
  1. When `v' = ∅`, `taskSet ∅ = ∅` (`Papers.arxiv_2302_00843.taskSet_empty_vocab`), so no `∅`-task exists for any `ρ`.
  2. When `ρ.inputs` has cardinality `≤ 1`, any `ω ⊑ ρ` must satisfy `ω.inputs ⊂ ρ.inputs`, forcing `ω.inputs = ∅` and `setExt v' ω.inputs = ∅`, which admits no strict subset `ω.correctOutputs ⊂ ∅` (`Papers.arxiv_2302_00843.not_exists_isChild_of_ncard_inputs_le_one`).
- **Counterexample**: `Papers.arxiv_2302_00843.exists_isTask_univ_not_exists_isChild` (`Limits.lean`) exhibits a valid `Set.univ`-task `ρ` on `Φ = Bool` that has no strict child `ω` in `taskSet Set.univ` and hence no `IsUninstantiatedTask ρ lam`.
- **Formalized statement**: `Papers.arxiv_2302_00843.exists_isUninstantiatedTaskOn_iff` and `Papers.arxiv_2302_00843.exists_child_of_two_le_ncard_inter_language` give exact existence criteria on admissible vocabulary domains `D`, and `Papers.arxiv_2302_00843.restrictTask` provides a canonical `IsWeakChild` restriction (`restrictTask_isWeakChild`).

### 5. Section 3, Proposition 1 (upper bound, `main.tex` lines 266–273) — Layer Generalisation and Utility Maximisation

- **Source text**: Proposition 1 selects `π` and `v` maximising `utility` for `λ_ρ(v)` and maximising weakness in `Π_{λ_ρ(v)}`, and line 273 adds: *"Put another way, utility is maximised for `λ_ρ(v)` when `v = P`. When utility is maximised there must exist `π ∈ Π_{λ_ρ(v)}` which is a weakest policy in `Π_{λ_ρ(P)}`."*
- **Discrepancies**:
  1. **Within a fixed finite vocabulary `v`**: As in Item 2, maximising `weaknessProxy v` in `correctPolicies v γ` *minimises* `genProb v` among correct policies (`Papers.arxiv_2302_00843.genProb_min_of_isMaximalUnder_weaknessProxy`), whereas maximising `dualWeaknessProxy v` *maximises* `genProb v` (`Papers.arxiv_2302_00843.genProb_max_of_isMaximalUnder_dualWeaknessProxy`).
  2. **Maximality of utility at `v = Set.univ` under `restrictTask`**: When the task varies with `v` via `restrictTask v ρ`, shrinking the vocabulary can remove inputs/outputs in a way that *strictly increases* utility (`Papers.arxiv_2302_00843.exists_utility_univ_lt_of_restrictTask` on `Φ = Fin 3`, giving `utility Set.univ ρ = 0 < 1 ≤ utility v (restrictTask v ρ)`).
  3. **Realizability in `Set.univ` for fixed `γ`**: Even for a fixed task `γ ∈ taskSet v`, `correctPolicies Set.univ γ` can become empty when `v` is enlarged to `Set.univ` (`Papers.arxiv_2302_00843.exists_utility_pos_correctPolicies_univ_empty` on `Φ = Fin 3`, giving `0 < utility v γ` while `correctPolicies Set.univ γ = ∅` and `utility Set.univ γ = 0`).
- **Amended theorems**: For a fixed task `γ ∈ taskSet v` that remains realizable (`(correctPolicies Set.univ γ).Nonempty` and `(correctPolicies v γ).Nonempty`) on finite `Φ`, utility is monotone and maximised at `Set.univ` (`Papers.arxiv_2302_00843.utility_mono_vocab`, `Papers.arxiv_2302_00843.utility_le_univ`), and whenever `utility v γ = utility Set.univ γ` there exists `π ∈ correctPolicies v γ` maximising `weaknessProxy Set.univ` in `correctPolicies Set.univ γ` with `stmtExt v π = stmtExt Set.univ π` (`Papers.arxiv_2302_00843.exists_maximal_weaknessProxy_univ_of_utility_eq`, converse `Papers.arxiv_2302_00843.utility_eq_univ_of_exists_maximal_weaknessProxy`).

## Source & Attribution

- **Title**: *Computational Dualism and Objective Superintelligence*
- **Author(s)**: Michael Timothy Bennett
- **Copyright**: Copyright © 2023 Michael Timothy Bennett (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00843 (`arXiv:2302.00843v7`); DOI: https://doi.org/10.1007/978-3-031-65572-2_3; Proceedings of the 17th International Conference on Artificial General Intelligence. 2024. Lecture Notes in Computer Science, vol 14951. Springer. pp. 22–32.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Formalized source**: `main.tex` (`arXiv:2302.00843v7`, all 7 definitions and Proposition 1 across Sections 2–3; uncompiled auxiliary TeX files are excluded).
- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); zero external axioms or `sorry`s.
- **Namespace**: All declarations live strictly inside `namespace Papers.arxiv_2302_00843`.
- **Statement discrepancies & repairs**: Five mathematical discrepancies in `arXiv:2302.00843v7` (generational level direction in Definition 3, sample-efficiency orientation of `<_w` vs `dualWeaknessProxy` in Definition 5, policy weakness span vs `utility` in Definition 6, total existence of uninstantiated-task maps in Definition 7, and boundary conditions for utility maximisation and policy selection in Proposition 1) are documented with compiling finite counterexamples on `Bool` / `Fin 3` and sharp amended theorems in `## Formalization Notes`.

## Module Map

| Module | Source Coverage | Main Contents |
|:--- |:--- |:--- |
| [Environment.lean](Papers/arxiv_2302_00843/Environment.lean) | Section 2, Definitions 1–2 | `IsFactAbout`, `IsStateAspect`, `IsEnvAspect`, `IsRealisedBy`, `HasNoAbstraction`, `language`, `IsTrueAt`, `IsCompletion`, `stmtExt`, `setExt`, `StmtEquiv`, finiteness & cardinality bounds, `Fin 3` witness |
| [Tasks.lean](Papers/arxiv_2302_00843/Tasks.lean) | Section 2, Definitions 3–4 | `Task`, `outputs`, `IsTask`, `taskSet`, `IsWeakTask`, `IsChild`, `taskLevel`, `descTaskLevel`, `IsPolicy`, `IsCorrectPolicy`, `correctPolicies`, inference soundness, `Fin 2` & `Fin 3` witnesses |
| [Learning.lean](Papers/arxiv_2302_00843/Learning.lean) | Section 2, Definition 5 | `weaknessProxy`, `dualWeaknessProxy`, `Generalises`, `IsMaximalUnder`, `LearnsFrom`, `generalisingTasks`, `genProbOrder`, `genProb`, `genUniformPMF`, `sampleEfficiencyError`, `MoreSampleEfficient`, exact combinatorial count `(2^|L_v| - 1) - 2^|E_l|`, optimality of `dualWeaknessProxy`, counterexamples for `weaknessProxy` |
| [Utility.lean](Papers/arxiv_2302_00843/Utility.lean) | Section 3, Definition 6 | `utility`, `policyWeaknessSpan`, attainment at `weaknessProxy`-maximal policies, `policyWeaknessSpan_le_utility`, `Fin 3` separation & empty-`Set.univ`-policy witnesses |
| [Limits.lean](Papers/arxiv_2302_00843/Limits.lean) | Section 3, Definition 7 & Proposition 1 | `taskSet_univ_eq_iUnion`, `IsUninstantiatedTaskOn`, `IsUninstantiatedTask`, `IsWeakChild`, `restrictTask`, existence obstructions & sufficient criteria, `utility_mono_vocab`, `utility_le_univ`, `exists_maximal_weaknessProxy_univ_of_utility_eq`, `genProb` bounds, `Bool` & `Fin 3` boundary counterexamples |
| [Papers/arxiv_2302_00843/](Papers/arxiv_2302_00843/) | Umbrella entrypoint | Re-exports all five modules under `Papers.arxiv_2302_00843` |
