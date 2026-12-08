# Even shorter proofs without new variables (`arXiv:2307.12098`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Adrián Rebola-Pardo, *Even shorter proofs without new variables*
(`arXiv:2307.12098`), covering all definitions, lemmas, theorems, corollaries, proof systems,
translations, the `O(n²)` WSR refutation of the pigeonhole problem, and both concrete examples,
proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Even shorter proofs without new variables*
- **Author(s)**: Adrián Rebola-Pardo
- **Copyright**: \Copyright{Adri\'an Rebola-Pardo}
- **Source**: https://arxiv.org/abs/2307.12098 (`arXiv:2307.12098v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Reuse

The formalization builds directly on `Cslib.Logic.PL` carriers and results from `CslibFrontier`:

- `Cslib.Logic.PL.Literal`, `Cslib.Logic.PL.ClauseSet`, `Cslib.Logic.PL.CNF`, and
  `Cslib.Logic.PL.ClauseSet.Sat` (`CslibFrontier.Logics.Propositional.CNF`,
  `CslibFrontier.Logics.Propositional.ClauseSet.Basic`) for propositional literals, clauses,
  clause sets, and semantics.
- `Cslib.Logic.PL.CNF.unitPropagate` (`CslibFrontier.Logics.Propositional.CNF.UnitPropagation`),
  proved equivalent to RUP via `Papers.arxiv_2307_12098.isRUP_iff_nil_mem_unitPropagate`.
- `Cslib.Logic.PL.LineRule` and `Cslib.Logic.PL.LineProof`
  (`CslibFrontier.Logics.Propositional.LineProof`) for DAG-shaped mutation-logic derivations
  (Figure 2 and the DSR-to-mutation-logic translation).
- `Cslib.Logic.PL.CNF.pigeonhole` (`CslibFrontier.Logics.Propositional.Pigeonhole`), bridged to
  `Πₙ` via `Papers.arxiv_2307_12098.phpFormula_satisfiable_iff_cslib`.

## Module Structure

| Module | Paper Section | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_12098/Syntax.lean` | Section 2 (`sec:prelim`) | Atoms, non-tautological clauses, consistent cubes, CNF formulas, atomic substitutions, `Q^\star` bijection, reducts, Lemma 1 |
| `Papers/arxiv_2307_12098/Redundancy.lean` | Sections 2.1–2.2 (`ssc:interference`) | RUP, Figure 1 subsumption-merge chains, `unitPropagate` bridge, Definition 1 (RAT/PR/SR), Buss–Thapen Lemma 5, Theorem 1, DSR proof system |
| `Papers/arxiv_2307_12098/MutationLogic.lean` | Sections 2.3, 3, 3.1 (`ssc:overwrite`, `sec:mutation`, `ssc:entailment`) | Overwrite logic, Theorem 2, general and cubic mutation logic, Theorem 3, Figure 2 proof system, Theorem 4, DSR-to-mutation-logic translation |
| `Papers/arxiv_2307_12098/WSR.lean` | Sections 4, 5.2–5.3 (`sec:extensions`, `ssc:wsr`) | Definition 2 (WSR), Theorem 5, Corollary 1, WSR proof system, single-pass backwards checking, RAT non-contagion, interference-free lemmas |
| `Papers/arxiv_2307_12098/Pigeonhole.lean` | Section 5.1, Figure 3 (`ssc:php`, `fig:php`) | Pigeonhole formula `Πₙ`, swap `σ_{in}`, `O(n²)` WSR refutation `πₙ` of exact length `n(n - 1)`, unsatisfiability of `Πₙ` |
| `Papers/arxiv_2307_12098/Examples.lean` | Sections 5.2–5.3 (`ssc:cores`, `ssc:lemmas`, `exp:lemmas`) | Full verification of Example 1 (smaller unsatisfiable cores) and Example 2 (interference-free lemmas) |
| `Papers/arxiv_2307_12098/` | All | Umbrella module re-exporting the entire formalization |

## Main Results

| Source Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2307_12098.*`) |
| :--- | :--- |
| Lemma 1(i)–(iii) (`lem:reduct`, L289–305) | `trivializes_iff_forall_sat`, `sat_applySubst_clause_iff`, `sat_applySubst_cnf_iff` |
| Cube–substitution bijection (L322–328) | `Cube.toSubst_bijective` |
| Figure 1 RUP / SM-chain equivalence (`fig:smchain`, L347–364) | `isRUP_iff_smChain`, `isRUP_iff_nil_mem_unitPropagate` |
| Definition 1 (`def:redundancy`, L404–419, L438–443) | `IsRAT`, `IsPR`, `IsSR`, `isSR_iff_reduct_rup`, `isSR_iff_reduct_entails_or_rup` |
| Theorem 1 (L428–436) | `satEquiv_insert_of_redundancy`, `satEquiv_insert_of_isRAT`, `satEquiv_insert_of_isPR`, `satEquiv_insert_of_isSR` |
| Theorem 2 (L524–527) | `pr_overwrite_semantics` |
| Theorem 3 (`thm:srsemantics`, L595–618) | `sr_mutation_semantics` |
| Figure 2 & Theorem 4 (`fig:inferences`, L635–717) | `MutationRule`, `mutationRules_sound`, `mutationProof_sound` |
| DSR-to-mutation translation (L734–769) | `translate_dsrProof`, `translate_dsrRefutation` |
| Definition 2 (L818–827) | `IsWSR`, `isWSR_iff` |
| Theorem 5 (L829–838) | `wsr_mutation_semantics`, `wsr_satEntails`, `wsr_soundness` |
| Corollary 1 (L849–852) | `isRUP_iff_isWSR_id_empty` |
| Section 5.1 & Figure 3 (`fig:php`, L878–966) | `not_isSR_phpR`, `isWSR_phpR`, `isRUP_phpH_pred`, `phpRefutation_valid`, `phpRefutation_isRefutation`, `phpRefutation_length`, `not_satisfiable_phpFormula` |
| Section 5.2 & Example 1 (L968–1064) | `isWSR_backwards_check`, `isRUP_filter_not_neg_mem`, `ex1_plain_ok_over_M`, `ex1_bullet_fail_over_M`, `ex1_isWSR_M_union_Delta`, `ex1_not_isSR_M_union_Delta`, `ex1_isSR_F`, `ex1_not_satisfiable_M_union_Delta`, `ex1_satisfiable_M` |
| Section 5.3 & Example 2 (`exp:lemmas`, L1066–1118) | `isWSR_with_interference_lemmas`, `ex2_not_isRUP_C`, `ex2_not_isSR_F`, `ex2_isRUP_L1`, `ex2_isRUP_L2`, `ex2_isWSR_with_lemmas`, `ex2_wsrProof_intro_C`, `ex2_not_isSR_with_lemmas` |

## Formalization Notes

Three minor statement discrepancies in `main.tex` (`arXiv:2307.12098`) were identified and resolved
with compiling witnesses under standard Lean axioms:

1. **Definition 1(ii)–(iii) vs. the Buss–Thapen characterization (`main.tex:412-417` vs. `main.tex:439-443`)**:
   Definition 1(ii)–(iii) states that each clause in `F|_{Q^\star}` (resp. `F|_σ`) must be a RUP
   clause over `F|_{C̄^\star}`, omitting the side condition that clauses already satisfied by `C̄`
   are exempted (i.e., checking `(F|_σ)|_{C̄^\star}` rather than `F|_σ`). Under the literal wording
   (`IsPRLiteral` / `IsSRLiteral`), the claimed equivalence with `main.tex:439-443` fails even for
   RAT clauses: `Papers.arxiv_2307_12098.not_isPRLiteral_of_isRAT_counterexample` constructs
   `F = {[¬2, 1]}`, `C = [0, 2]`, `l = 0` where `C` is RAT upon `0` (hence PR/SR under
   `main.tex:439-443`), yet `F|_{C̄^\star} = ∅` so `IsPRLiteral` and `IsSRLiteral` both fail.
   We formalize `IsPR` and `IsSR` using the standard Buss–Thapen characterization (`main.tex:439-443`),
   prove its exact reduct equivalence (`isSR_iff_reduct_rup`, `isSR_iff_reduct_entails_or_rup`), and
   also verify that Theorems 1 and 2 hold under both the repaired and literal definitions
   (`satEquiv_insert_of_isPRLiteral`, `satEquiv_insert_of_isSRLiteral`,
   `prLiteral_overwrite_semantics`).

2. **Step 3(a) of the DSR-to-mutation-logic translation (`main.tex:750-752`)**:
   The informal translation prose states that when `σ` trivializes `D ∈ F ∪ {C}`, the mutated
   clause `∇ ε⃗. ∇(σ := C̄). D` can be derived as a zero-premise axiom via `∇taut`. While `∇taut`
   applies to `D = C`, for `D ≠ C` the clause `∇(σ := C̄). D` is not a tautology in general
   (witnessed by `Papers.arxiv_2307_12098.not_valid_nabla_taut_different_clause` on `C = [0]`,
   `D = [1]`, `σ = {0 ↦ ⊤, 1 ↦ ⊤}`, `I(0) = true`, `I(1) = false`). For `D ∈ F`, the premise
   `∇ ε⃗. D` has already been derived and `∇(σ := C̄). D` follows soundly by `∇intro` in the
   trivialized-reduct case (`MutationRule.nablaIntroTriv`), completing `translate_dsrProof` and
   `translate_dsrRefutation`.

3. **Final deletion clause in Figure 3 (`main.tex:963`)**:
   Line 963 of Figure 3 prints `w: H_{(n-1)(n-1)}, id \ ({R_{1n}} ∪ (Πₙ \ Π_{n-1}))`, repeating
   `R_{1n}` from line 960 instead of `R_{(n-1)n}`. For `n ≥ 3`, `R_{1n}` has already been deleted
   at line 960, so `{R_{1n}} ∪ (Πₙ \ Π_{n-1})` is not a subset of the accumulated formula
   (witnessed for `n = 3` by `Papers.arxiv_2307_12098.php_literal_line963_not_subset`) and
   `R_{(n-1)n}` would remain undeleted. Replacing `R_{1n}` with `R_{(n-1)n}` in `phpHSteps`
   satisfies `Δ ⊆ F` at every step and yields an exact WSR derivation of `Π₁ = {∅}` from `Πₙ`
   in `n(n - 1)` instructions (`phpRefutation_valid`, `phpRefutation_length`).
