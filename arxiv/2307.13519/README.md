# Higher-Order LCTRSs and Their Termination

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Liye Guo and Cynthia Kop, *Higher-Order LCTRSs and Their Termination*
(`arXiv:2307.13519`, presented at HOR 2023). All definitions, termination criteria, the four HORPO
soundness properties (left as future work in Section 4 of the preprint), the resulting HORPO
termination theorem, the concrete rewrite sequence, and the continuation-passing-style (CPS)
factorial termination example are formalized and proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with one subtle formalization note regarding the
constraint `[⊤]` vs. `[n = n]` on the first CPS factorial rule under clause (U6) (see
[Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *Higher-Order LCTRSs and Their Termination*
- **Author(s)**: Liye Guo, Cynthia Kop
- **Copyright**: Copyright © 2023 Liye Guo and Cynthia Kop
- **Source**: https://arxiv.org/abs/2307.13519 (`arXiv:2307.13519v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2307_13519` and are re-exported by
`Papers/arxiv_2307_13519/`:

- **`Papers/arxiv_2307_13519/Syntax.lean`**: Simple types (`Ty`), theory types (`IsTheoryTy`,
  `TheoryTy`), signatures (`Signature`), well-typed applicative terms (`PreTerm`, `Term`),
  ground theory typing (`Term.isTheoryTy_of_isTheory_of_isGround`), spine decompositions
  (`Term.spineHead`, `Term.spineArgs`), and type-preserving substitutions (`Subst`).
- **`Papers/arxiv_2307_13519/Semantics.lean`**: Interpretations (`Interpretation`), ground theory
  evaluation (`evalGround`, `evalSort`, `evalBool`), logical constraints (`LogicalConstraint`),
  entailment (`Entails`), rewrite rules (`RewriteRule`, `Respects`), rewrite steps (`RewriteStep`),
  calculation steps (`CalcStep`, termination, confluence, convergence, unique normal forms),
  joinability (`CalcJoinable`), orientation (`Orients`), rule-monotonicity (`IsRuleMonotonic`),
  and the abstract LCSTRS termination criterion (`terminating_of_orienting_relation`).
- **`Papers/arxiv_2307_13519/Horpo.lean`**: Precedence/status/theory-ordering parameters
  (`Status`, `HorpoParams`), lexicographic and generalized multiset extensions (`LexExt`,
  `GenMultisetExt`), the mutually inductive HORPO relations `(≽_φ, ≻_φ, ▷_φ)` (`HorpoRel`,
  `HorpoWeak`, `HorpoStrict`, `HorpoUntyped`), Property 1 (`horpoStrict_top_orients`), and
  Property 2 (`horpoStrict_top_ruleMonotonic`).
- **`Papers/arxiv_2307_13519/HorpoCalc.lean`**: Left and right calculation-step compatibility,
  Property 4 (`calcStep_comp_horpoStrict_top`), the structural characterization
  `horpoWeak_top_iff` (`s ≽_⊤ t ↔ s ↓_∅ t ∨ s ≻_⊤ t`), and normal-form preservation
  (`horpoStrict_top_calcNf`).
- **`Papers/arxiv_2307_13519/Termination.lean`**: Tait–Girard computability proof of Property 3
  (`horpoStrict_top_terminating`) using Dershowitz–Manna multiset well-foundedness, together with
  the main HORPO soundness theorems (`terminating_of_horpo_orients`, `terminating_of_horpo`).
- **`Papers/arxiv_2307_13519/Example.lean`**: The CPS factorial LCSTRS (`exampleSig`,
  `exampleInterp`, `exampleRules`, `exampleRulesEq`), its concrete rewrite sequence
  (`example_rewrite_sequence`), universal orientation and termination for any parameter tuple
  satisfying the paper's conditions (`exampleRules_terminating_of_params`,
  `exampleRulesEq_terminating_of_params`), unconditional termination (`exampleRules_terminating`,
  `exampleRulesEq_terminating`), and the Rule 1 formalization-note theorems.
- **`Papers/arxiv_2307_13519/MulWitness.lean`**: Concrete non-degenerate multiset-status witness
  (`swap n m → swap m (n - 1) [n > 0]`) exercising `Status.mul 2` and `HorpoRel.untypedMul`
  (`mulWitnessRule_horpo`, `mulWitness_terminating`).

### Upstream Library Reuse

- **`Cslib.Foundations.Relation.{Defs,Termination,Confluence}`**: `Relation.Terminating`,
  `Relation.SN`, `Relation.Confluent`, `Relation.Convergent`, `Relation.StronglyConfluent`,
  `Relation.Join`, `Relation.Comp`, `SN.transGen`, `SN.of_rel`, `SN.intro`,
  `Terminating.iff_forall_sn`, `Terminating.of_le`, `StronglyConfluent.to_confluent`,
  `Convergent.unique_normal`, and `Confluent.equivalence_join_reflTransGen`.
- **`Mathlib.Data.Multiset.{DershowitzManna,ZeroCons}`**: `Multiset.IsDershowitzMannaLT`,
  `Multiset.wellFounded_isDershowitzMannaLT`, and `Multiset.Rel`.

## Source-to-Lean Correspondence

| Source (`main.tex`) | Mathematical item | Lean declaration(s) in `Papers.arxiv_2307_13519` |
| :--- | :--- | :--- |
| §2 (`153–204`) | Sorts, types, theory types, pre-terms, typing, terms, variables, ground terms | `Ty`, `IsTheoryTy`, `TheoryTy`, `Signature`, `PreTerm`, `Term`, `Term.vars`, `Term.IsGround`, `Term.IsTheory` |
| §2 (`206`) | Ground theory terms always have theory types | `Term.isTheoryTy_of_isTheory_of_isGround` |
| §2 (`215–235`) | Interpretations, values, ground theory evaluation | `Interpretation`, `Term.IsValue`, `Interpretation.evalGround`, `Interpretation.evalSort`, `Interpretation.evalBool` |
| §2 (`239–268`) | Substitutions, Boolean sort `𝔹`, logical constraints, rewrite rules, respecting substitutions | `Subst`, `LogicalConstraint`, `RewriteRule`, `Respects` |
| §2 (`270–288`) | Rewrite relation `→_R` | `IsCalcRoot`, `RewriteStep` |
| §2 (`305–329`) | CPS factorial LCSTRS example | `exampleSig`, `exampleInterp`, `exampleRule1`–`exampleRule4`, `exampleRules` |
| §2 (`332–340`) | Concrete rewrite sequence from `fact 1 exit` | `example_rewrite_step1`–`example_rewrite_step5_calc`, `example_rewrite_sequence` |
| §2 (`342–353`) | Calculation steps `→_∅` and joinability `↓_∅` | `CalcStep`, `CalcJoinable`, `calcStep_confluent`, `calcStep_convergent`, `calcJoinable_iff_calcNf_eq` |
| §3 (`369–383`) | Orientation and rule-monotonicity | `IsTypePreserving`, `Orients`, `IsRuleMonotonic`, `terminating_of_orienting_relation` |
| §3 (`388–469`) | HORPO parameters, `(≽_φ, ≻_φ, ▷_φ)`, `≻^l_φ`, `≻^m_φ`, entailment `φ ⊨ φ'` | `Status`, `HorpoParams`, `Entails`, `LexExt`, `GenMultisetExt`, `HorpoRel`, `HorpoWeak`, `HorpoStrict`, `HorpoUntyped` |
| §3 (`475–480`) | Main HORPO termination theorem for LCSTRSs | `terminating_of_horpo_orients`, `terminating_of_horpo` |
| §3 (`484–485`) | Property 1: `≻_⊤` orients `ℓ → r [φ]` whenever `ℓ ≻_φ r` | `horpoStrict_top_orients` |
| §3 (`486`) | Property 2: `≻_⊤` is rule-monotonic | `horpoStrict_top_ruleMonotonic` |
| §3 (`487`) | Property 3: `≻_⊤` is well-founded (terminating) | `horpoStrict_top_terminating` |
| §3 (`488`) | Property 4: `(→_∅ ; ≻_⊤) ⊆ ≻_⊤` | `calcStep_comp_horpoStrict_top` |
| §3 (`491–492`) | `→_∅` is well-founded (size strictly decreases) | `calcStep_size_lt`, `calcStep_terminating` |
| §3 (`496–505`) | Termination of CPS factorial for any `P` satisfying the stated conditions | `exampleRule2_horpo`–`exampleRule4_horpo`, `exampleRule1_oriented_by_top`, `exampleRules_terminating_of_params`, `exampleRules_terminating` |

## Formalization Notes

### Constraint `[⊤]` vs. `[n = n]` on the First CPS Factorial Rule (`main.tex:307, 456, 496–505`)

In `arXiv:2307.13519`, the first rule of the CPS factorial LCSTRS (`main.tex:307`) is written

$$\mathsf{init} \to \mathsf{fact}\ n\ \mathsf{exit} \quad [\top],$$

where `n ∈ Var(r) \ Var(ℓ)` is a fresh integer variable modeling user input, while `Var(⊤) = ∅`.
In the definition of the untyped HORPO relation `▷_φ` (`main.tex:436–457`), the base clause (U6)
(`main.tex:456`) states that `s ▷_φ t` holds when "`t` is a value or `t ∈ Var(φ)`". Because
`init` has no arguments, `n` is neither a value nor in `Var(⊤) = ∅`, and every term `t` with
`init ▷_⊤ t` is ground (`t.vars = ∅`), the literal symbolic comparison
`init ≻_⊤ fact n exit` does **not** hold for any choice of `HorpoParams`:

- `Papers.arxiv_2307_13519.exampleRule1_not_horpo_top` proves unconditionally under standard Lean
  axioms that
  `¬ HorpoStrict P (LogicalConstraint.top exampleSig) exampleRule1.lhs exampleRule1.rhs` (where
  `exampleRule1.constraint = LogicalConstraint.top exampleSig`) for every
  `P : HorpoParams exampleInterp`.

However, the paper's termination claim for the CPS factorial LCSTRS (`main.tex:496–505`) holds in
full for every parameter tuple `P` satisfying the paper's conditions (`main.tex:501–504`), in two
complementary ways:

1. **Direct orientation of the literal rule set (`exampleRules`)**: Every substitution `σ`
   respecting `exampleRule1` must instantiate `n ∈ Var(r) \ Var(ℓ)` to a value `v`
   (`main.tex:265–268`). For every such value `v`, `init ≻_⊤ fact v exit` holds via clause (U6), so
   `≻_⊤` directly orients the literal rule `exampleRule1`
   (`Papers.arxiv_2307_13519.exampleRule1_oriented_by_top`). Combining this with symbolic
   orientation of Rules 2–4 (`exampleRule2_horpo`, `exampleRule3_horpo`, `exampleRule4_horpo`) and
   `terminating_of_horpo_orients` proves termination of the literal rule set `exampleRules` for all
   matching `P` (`Papers.arxiv_2307_13519.exampleRules_terminating_of_params`) and unconditionally
   (`Papers.arxiv_2307_13519.exampleRules_terminating`).
2. **Semantically identical constraint `[n = n]` (`exampleRulesEq`)**: Replacing `[⊤]` with the
   tautological constraint `[n = n]` (`exampleRule1Eq`) preserves the class of respecting
   substitutions identically (`Papers.arxiv_2307_13519.exampleRule1_respects_iff_eq`) while
   placing `n ∈ Var(n = n)` so that symbolic HORPO orientation `init ≻_{n = n} fact n exit` holds
   literally (`Papers.arxiv_2307_13519.exampleRule1Eq_horpo`), yielding termination directly via
   `terminating_of_horpo` (`Papers.arxiv_2307_13519.exampleRulesEq_terminating_of_params` and
   `Papers.arxiv_2307_13519.exampleRulesEq_terminating`).

(Equivalently, relaxing clause (U6) to allow any theory-sort variable in
`Var(φ) ∪ (Var(r) \ Var(ℓ))` would cover Rule 1 directly; we keep the literal clause (U6) from
`main.tex:456` in `HorpoRel` so that the formalized ordering matches the paper's definition
verbatim.)

### Additional Witness for Multiset Status

Because the CPS factorial example in Section 3 only exercises lexicographic status (`stat(fact) = l`),
`Papers/arxiv_2307_13519/MulWitness.lean` provides a concrete two-argument LCSTRS rule
`swap n m → swap m (n - 1) [n > 0]` oriented using `Status.mul 2` and `HorpoRel.untypedMul`
(`mulWitnessRule_horpo`) and proved terminating via `terminating_of_horpo`
(`mulWitness_terminating`).
