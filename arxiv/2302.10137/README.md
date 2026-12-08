# Formalization of `arXiv:2302.10137`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of **Martin Berger** and **Dominic P. Mulligan**, *"A modest proposal: explicit support for foundational pluralism"* (`arXiv:2302.10137`).

## Source & Attribution

- **Title**: *A modest proposal: explicit support for foundational pluralism*
- **Author(s)**: Martin Berger, Dominic P. Mulligan
- **Copyright**: \Copyright{Martin Berger and Dominic P.~Mulligan}
- **Source**: https://arxiv.org/abs/2302.10137 (`arXiv:2302.10137v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper presents a Higher-Order Logic (HOL) extended with **taint-labels** attached to Natural Deduction sequents $\Gamma \vdash \phi : \ell$. Taint-labels form an equational algebra $(\mathcal{L}, I, \sqcup)$ tracking which non-constructive foundational principles (such as Weak Excluded Middle $W$, Excluded Middle $C$, or the Axiom of Choice $Ch$) enter a derivation, allowing intuitionistic, weak classical, classical, and choice-based mathematics to coexist inside one proof calculus.

This formalization covers all 31 numbered lemmas and both figures of `main.tex`, together with the extended foundational systems (`{I, C}`, `{I, W, C, Ch}`, and `Bool`), Section 3 set and Boolean theorems, Peirce's Law (Section 5), standard HOL denotational soundness and consistency of the repaired systems, and compiling counterexamples for four omitted side conditions in the unamended Figure 1 and Figure 2 rules.

### Upstream Reuse

- Reuses `Cslib.Foundations.Data.HasFresh` (`HasFresh ℕ`, `Cslib.HasFresh.fresh`, `Cslib.HasFresh.fresh_notMem`, `Cslib.HasFresh.fresh_exists`) for canonical fresh-name generation in locally nameless variable opening, typing inversion, and denotational semantics.
- Reuses `Mathlib` finite sets (`Finset`), equivalences (`Equiv`), and function updates (`Function.update`).

## Module Structure

All declarations live in `namespace Papers.arxiv_2302_10137` under `Papers/arxiv_2302_10137/`:

- **`Papers/arxiv_2302_10137/Types.lean`**: Kinds (`Kind`, `kindEquivNat : Kind ≃ ℕ`), type formers (`TyFormer`), pre-types (`PreType`), free type variables, type-variable substitution, kinding (`HasKind`), and Lemmas 1–6.
- **`Papers/arxiv_2302_10137/Terms.lean`**: Constants (`ConstName`), typed variables (`TermVar`), locally nameless pre-terms (`PreTerm`) and locally closed `α`-quotiented terms (`Term`), logical connectives/quantifiers (with `⟷` coinciding with `=` at `Prop`), cofinite typing (`HasTypeRaw`, `HasType`), and Lemmas 7–18.
- **`Papers/arxiv_2302_10137/Taint.lean`**: Universe-polymorphic taint algebras (`TaintAlgebra`), unamended Figure 1 (`LiteralTaintEquiv`, `LiteralTaintLe`) with three counterexamples on `ThreeBand`, repaired Figure 1 with commutativity `(Lcomm)` (`TaintEquiv`, `TaintLe`), Lemmas 19–22, free taint-expression algebras (`TaintExpr`), and the `{I, C}` and `{I, W, C, Ch}` taint-label hierarchies (`plural_chain_le`, `plural_strict_separation`).
- **`Papers/arxiv_2302_10137/Deduction.lean`**: Contexts (`Context`, `Context.Valid`), repaired Figure 2 Natural Deduction (`ND`, `CoreND`), Lemmas 23–30, and derived rules (`ND.conjI_join`, `ND.disjE_join`, `ND.funExt`, `ND.setExt`).
- **`Papers/arxiv_2302_10137/Foundations.lean`**: `{I, C}` (`ClassicalND`, `lem`, `cases`, `raa`, `peirce`, `exists_of_not_forall`), `{I, W, C, Ch}` (`PluralND`, `choiceFormula`), Lemma 31 (`lemm.unwinding`: `unwinding_classical_to_core`, `unwinding_classical`, `unwinding_plural_to_core`, `unwinding_plural`), Section 3 set constructions (`setUnion_comm_I`, `setCmpl_empty_I`, `setCmpl_comp_setCmpl_C`), and `Bool` examples (`PluralBoolND`, `liftBool_true_I`, `liftBool_false_I`, `exists_bool_for_prop_C`, `exists_drop_Ch`).
- **`Papers/arxiv_2302_10137/Semantics.lean`**: Standard HOL denotational semantics (`SemType`, `interpTy`, `HOLModel`, `HOLModel.std`, `HOLModel.pullback`, `evalTerm`, `evalFormula`) and coincidence/substitution/type-substitution equations.
- **`Papers/arxiv_2302_10137/Soundness.lean`**: Semantic soundness (`pluralBoolND_sound`) and logical consistency (`pluralBoolND_consistent`, `pluralND_consistent`, `classicalND_consistent`, `coreND_consistent`).
- **`Papers/arxiv_2302_10137/SourceNotes.lean`**: Verbatim unamended Figure 2 calculus (`LiteralND`), four compiling disproofs of unamended Figure 2 (`literalND_not_wellTyped_of_lamCong`, `literalND_not_wellTyped_of_allI`, `literalND_not_wellTyped_of_exI`, `literalND_inconsistent`), and unconditional non-degenerate non-vacuity witnesses.

## Mapping to `main.tex`

### Numbered Lemmas (31 / 31)

| # | `main.tex` Location & Label | Lean Declaration (`Papers.arxiv_2302_10137.*`) | Notes |
|---|---|---|---|
| 1 | `main.tex:236-239` `lemm.pre-type.type-variable.substitution.identity` | `PreType.subst_id` | Faithful |
| 2 | `main.tex:241-244` `lemm.pre-type.type-variable.substitution.garbage.collection` | `PreType.subst_of_notMem_ftv` | Faithful |
| 3 | `main.tex:246-249` `lemm.pre-type.type-variable.substitution.commute` | `PreType.subst_comm` | Under permutative convention `β ≠ γ` (`main.tex:217`) |
| 4 | `main.tex:251-254` `lemm.pre-type.type-variable.substitution.free.type-variable.reducing` | `PreType.ftv_subst_subset` | Faithful |
| 5 | `main.tex:283-286` `lemm.pre-type.type-variable.substitution.preserves.kinding` | `HasKind.subst` | Faithful |
| 6 | `main.tex:288-291` `lemm.kinding.relation.unicity` | `HasKind.unique` | Faithful |
| 7 | `main.tex:343-346` `lemm.term.type-variable.substitution.identity` | `Term.typeSubst_id` | Faithful |
| 8 | `main.tex:348-351` `lemm.term.type-variable.substitution.garbage.collection` | `Term.typeSubst_of_notMem_ftv` | Faithful |
| 9 | `main.tex:353-356` `lemm.term.type-variable.substitution.commute` | `Term.typeSubst_comm` | Under permutative convention `β ≠ γ` (`main.tex:217`) |
| 10 | `main.tex:358-361` `lemm.term.type-variable.substitution.free.type-variable.reducing` | `Term.ftv_typeSubst_subset` | Faithful |
| 11 | `main.tex:366-369` `lemm.term.capture-avoiding.substitution.identity` | `Term.subst_id` | Faithful |
| 12 | `main.tex:371-374` `lemm.term.capture-avoiding.substitution.garbage.collect` | `Term.subst_of_notMem_fv` | Faithful |
| 13 | `main.tex:376-379` `lemm.term.capture-avoiding.substitution.reduces.free.variables` | `Term.fv_subst_subset` | Faithful |
| 14 | `main.tex:381-384` `lemm.term.capture-avoiding.substitution.commute` | `Term.subst_comm` | Under permutative convention `x:τ ≠ y:τ'` (`main.tex:300`) |
| 15 | `main.tex:424-427` `lemm.typing.relation.implies.kinding` | `HasType.implies_kinding` | Faithful |
| 16 | `main.tex:429-432` `lemm.typing.relation.unicity` | `HasType.unique` | Faithful |
| 17 | `main.tex:434-437` `lemm.typing.relation.type-variable.substitution` | `HasType.typeSubst` | Faithful |
| 18 | `main.tex:439-442` `lemm.typing.relation.capture-avoiding.substitution` | `HasType.subst` | Faithful |
| 19 | `main.tex:533-536` `lemm.derived.ordering.subsumes.equivalence` | `TaintLe.of_equiv`, `LiteralTaintEquiv.to_le` | Faithful |
| 20 | `main.tex:538-541` `lemm.derived.ordering.transitive` | `TaintLe.trans`, `LiteralTaintEquiv.le_trans` | Faithful |
| 21 | `main.tex:543-546` `lemm.derived.ordering.antisymmetric` | `TaintLe.antisymm` | Repaired with `(Lcomm)`; see Formalization Notes |
| 22 | `main.tex:548-551` `lemm.derived.ordering.respects.taint.label.binary.operation` | `TaintLe.join_mono` | Repaired with `(Lcomm)`; see Formalization Notes |
| 23 | `main.tex:556-565` `lemm.context.validity.basic.properties` | `Context.valid_empty`, `Context.valid_union` | Faithful |
| 24 | `main.tex:570-573` `lemm.context.validity.preserved.by.term.type-variable.substitution` | `Context.valid_typeSubst` | Faithful |
| 25 | `main.tex:859-861` (Well-typed conclusions) | `CoreND.wellTyped`, `ND.wellTyped` | Repaired Figure 2; see Formalization Notes |
| 26 | `main.tex:863-865` (Context validity) | `CoreND.context_valid`, `ND.context_valid` | Repaired Figure 2 |
| 27 | `main.tex:867-869` (Taint-label membership) | `CoreND.label_mem`, `ND.label_mem` | Repaired Figure 2 |
| 28 | `main.tex:871-873` (Context weakening) | `ND.weaken` | Faithful |
| 29 | `main.tex:935-937` (Taint equivalence invariance) | `ND.taint_equiv` | Faithful |
| 30 | `main.tex:942-949` (Cut rules, parts 1 & 2) | `ND.cut_same`, `ND.cut_join`, `CoreND.cut_join` | Faithful |
| 31 | `main.tex:1226-1229` `lemm.unwinding` | `unwinding_classical_to_core`, `unwinding_classical`, `unwinding_plural_to_core`, `unwinding_plural` | Faithful |

### Additional Formalized Results from Prose & Sections 2.3, 3, and 5

| `main.tex` Location | Topic | Lean Declaration (`Papers.arxiv_2302_10137.*`) |
|---|---|---|
| `main.tex:214` | Bijection between kinds and `ℕ` | `kindEquivNat` |
| `main.tex:466-523` | Figure 1 taint-label equational theory | `LiteralTaintEquiv`, `TaintEquiv`, `TaintLe` |
| `main.tex:575-854` | Figure 2 core Natural Deduction rules | `LiteralND`, `ND`, `CoreND` |
| `main.tex:905-931` | Derived join rules for `∧I` and `∨E` | `ND.conjI_join`, `ND.disjE_join` |
| `main.tex:951-991` | `{I, C}` classical extension, cases, RAA | `ClassicalLabel`, `ClassicalEq`, `classical_i_le_c`, `classical_not_c_le_i`, `ClassicalND`, `ClassicalND.lem`, `ClassicalND.cases`, `ClassicalND.raa` |
| `main.tex:993-1046` | `{I, W, C, Ch}` pluralistic hierarchy | `PluralLabel`, `PluralEq`, `plural_chain_le`, `plural_strict_separation`, `PluralND` |
| `main.tex:1086-1112` | Set operations, extensionality, and proofs | `ND.funExt`, `ND.setExt`, `setUnion_comm_I`, `setCmpl_empty_I`, `setCmpl_comp_setCmpl_C` |
| `main.tex:1129-1160` | `Bool`, `lift`, and `Prop`/`Bool` collapse in `Ch` | `PluralBoolND`, `liftBool_true_I`, `liftBool_false_I`, `exists_bool_for_prop_C`, `exists_drop_Ch` |
| `main.tex:1174-1178` | Classical existential derivation | `ClassicalND.exists_of_not_forall` |
| `main.tex:1284` | Peirce's Law in world `C` | `ClassicalND.peirce` |
| Metatheory | Standard HOL soundness and consistency | `pluralBoolND_sound`, `pluralBoolND_consistent`, `pluralND_consistent`, `classicalND_consistent`, `coreND_consistent` |

## Formalization Notes

During formalization of `arXiv:2302.10137` (`main.tex`), we identified four omitted rules/side conditions in Figures 1 and 2 under which the literal published rules fail to satisfy stated lemmas or logical consistency. In each case, the paper's intended system is cleanly restored by adding the standard missing rule or side condition; we formalize both the counterexamples to the literal rules and the repaired systems with full proofs of all downstream results.

1. **Missing commutativity `(Lcomm)` in Figure 1 (`main.tex:466-523`)**:
   - The seven rules in Figure 1 (`Lrefl`, `Lsym`, `Ltrns`, `Lidm`, `Lassc`, `Lcng`, `Lbase`) define a band with left identity `I`, without commutativity `ℓ ⊔ ℓ' ≡ ℓ' ⊔ ℓ`.
   - Under the unamended Figure 1 rules (`LiteralTaintEquiv` / `LiteralTaintLe`), the derived relation `ℓ ≤ ℓ'` (defined by `ℓ ⊔ ℓ' ≡ ℓ'`) fails antisymmetry (`lemm.derived.ordering.antisymmetric`, `main.tex:543-546`), fails monotonicity with respect to `⊔` (`lemm.derived.ordering.respects.taint.label.binary.operation`, `main.tex:548-551`), and fails the upper-bound property `ℓ' ≤ ℓ ⊔ ℓ'`.
   - **Compiling counterexamples** (`Papers.arxiv_2302_10137.Taint`, using 3-element bands `rightZeroBand` and `leftZeroBand` on `ThreeBand`):
     - `literalTaintLe_not_antisymm`
     - `literalTaintLe_not_respects_join`
     - `literalTaintLe_not_le_join_right`
   - **Repair**: Adding commutativity `(Lcomm) : ⊢ ℓ ⊔ ℓ' ≡ ℓ' ⊔ ℓ` in `TaintEquiv` restores `TaintLe.antisymm`, `TaintLe.join_mono`, `TaintLe.le_join_right`, the `{I, W, C, Ch}` ordering chain (`plural_chain_le`), and Cut part 2 (`ND.cut_join`).

2. **Missing kinding side condition `⊢ τ : ⋆` in Figure 2 `(Nlcong)` (`main.tex:636-643`) and `(NallI)` (`main.tex:825-832`)**:
   - Without `⊢ τ : ⋆`, an ill-kinded type constructor such as `PreType.arrFormer` (kind `⋆ → ⋆ → ⋆`) can be abstracted in `(Nlcong)` or quantified in `(NallI)`, producing derivable sequents whose conclusion is not well-typed at `Prop`, contradicting the well-typedness lemma at `main.tex:859-861`.
   - **Compiling counterexamples** (`Papers.arxiv_2302_10137.SourceNotes`):
     - `literalND_not_wellTyped_of_lamCong`
     - `literalND_not_wellTyped_of_allI`
   - **Repair**: Adding `HasKind τ .star` to `ND.lamCong` and `ND.allI`.

3. **Missing witness-typing side condition `⊢ r : τ` in Figure 2 `(NexI)` (`main.tex:834-839`)**:
   - Even when `τ = Prop` is well-kinded, omitting `⊢ r : τ` lets one abstract a well-typed substitution instance `(λ 1:Prop. 1:Prop) ⊤` into the ill-typed existential formula `∃ 0:Prop. (0:Prop) ⊤`, again contradicting `main.tex:859-861`.
   - **Compiling counterexample** (`Papers.arxiv_2302_10137.SourceNotes`):
     - `literalND_not_wellTyped_of_exI`
   - **Repair**: Adding `HasType r τ` to `ND.exI` (matching `(NallE)` and `(Nsubst)`), from which both `HasKind τ .star` and `HasType φ .prop` follow by typing reflection (`HasType.of_subst`).

4. **Missing freshness side condition `y:τ ∉ fv(ψ)` in Figure 2 `(NexE)` (`main.tex:841-850`)**:
   - Figure 2 requires `y:τ ∉ fv(Γ) ∪ fv(φ)` in `(NexE)` but omits `y:τ ∉ fv(ψ)`. Choosing `ψ = y:Prop` lets an arbitrary free variable `y:Prop` escape the existential scope and derive `∅ ⊢ y:Prop : I`, after which `(Nsubst)` with `[y:Prop := ⊥]` derives `∅ ⊢ ⊥ : I`.
   - **Compiling counterexample** (`Papers.arxiv_2302_10137.SourceNotes`):
     - `literalND_inconsistent` (deriving `LiteralND A extraEq ∅ Term.bot A.base` for every taint algebra `A`)
   - **Repair**: Requiring `⟨y, τ⟩ ∉ Γ.fv ∪ φ.fv ∪ ψ.fv` in `ND.exE`, which restores full standard HOL soundness (`pluralBoolND_sound`) and logical consistency (`pluralBoolND_consistent`, `pluralND_consistent`, `classicalND_consistent`, `coreND_consistent`).

5. **Minor prose and notation remarks**:
   - **Permutative convention** (`main.tex:217`, `main.tex:300`): Distinct metavariables (`β ≠ γ`, `x:τ ≠ y:τ'`) are assumed distinct throughout the paper; Lean formalizes these explicitly as hypotheses on `PreType.subst_comm`, `Term.typeSubst_comm`, and `Term.subst_comm`.
   - **Propositional equality and bi-implication** (`main.tex:444-445`): Following the paper's remark that `⟷` coincides with `=` at `Prop`, `Term.iff φ ψ` is defined as `Term.eq .prop φ ψ`, enabling extensionality proofs in Section 3 (`ND.setExt`, `setUnion_comm_I`, `setCmpl_empty_I`, `setCmpl_comp_setCmpl_C`).
   - **Prose alternative `(NdisjE)` label** (`main.tex:929`): The printed conclusion writes `(ℓ ⊔ ℓ') ⊔ ℓ'` with a repeated `ℓ'`; `ND.disjE_join` formalizes the intended conclusion `(ℓ ⊔ ℓ') ⊔ ℓ''`.
   - **Prose function/set extensionality freshness** (`main.tex:1106-1112`): `ND.funExt` and `ND.setExt` make explicit the standard freshness condition `x:τ ∉ fv(Γ) ∪ fv(f) ∪ fv(g)` required by `(Nlcong)` and `(Neta)`.
