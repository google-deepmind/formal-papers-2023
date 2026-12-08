# Belief, Knowledge and Evidence (`arXiv:2304.01283`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the epistemic-evidence modal logic **S5BKE**, its algebraic Boolean-filter
semantics, its relational neighborhood-style frame-based semantics, and the soundness, completeness,
and representation theorems from Steffen Lewitzka and Vinícius Pinto, *"Belief, knowledge and
evidence"* (`arXiv:2304.01283`).

Every compiled definition, fact, lemma, theorem, remark, and corollary in
`main.tex` is formalized unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Belief, knowledge and evidence*
- **Author(s)**: Steffen Lewitzka, Vinícius Pinto
- **Copyright**: Copyright © 2023 Steffen Lewitzka, Vinícius Pinto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01283 (`arXiv:2304.01283v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2304_01283` and are re-exported by
`Papers/arxiv_2304_01283/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_01283/Syntax.lean` | Formula syntax `Fm`, classical tautologies, axiom schemes (i)–(x), finite-sequence derivations, deduction theorem, necessitation, Substitution Principle, and `□φ ↔ (φ ≡ ⊤)`. |
| `Papers/arxiv_2304_01283/AlgebraicSemantics.lean` | Boolean algebra ultrafilters (via `Order.PFilter` and `Order.Ideal`), Fact 3.3, algebraic models `Model`, satisfaction, logical consequence `SemConseq`, Soundness, and Lemma 3.5. |
| `Papers/arxiv_2304_01283/Completeness.lean` | Compactness, Lindenbaum's Lemma via Zorn's Lemma, Lindenbaum–Tarski quotient algebra, and algebraic Completeness. |
| `Papers/arxiv_2304_01283/FrameSemantics.lean` | Frames `Frame`, frame-based models `FrameModel`, recursive valuation extension, ultrafilter Stone representation, frame Completeness, frame Soundness, and a concrete 3-world non-collapsing introspective witness. |

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Section 2 (`main.tex:129-142`): Language `Fm` and axioms (i)–(x) | `Papers.arxiv_2304_01283.Formula`, `Formula.IsClassicalTautology`, `IsAxiom` |
| Definition 2.1 (`\label{100}`, `main.tex:150-152`): Derivation and `Φ ⊢ φ` | `Papers.arxiv_2304_01283.IsDerivation`, `Derivable`, `Provable` |
| Definition 3.1 (`\label{500}`, `main.tex:158-184`): Algebraic model `M`, valuation `γ`, `(M, γ) ⊨ φ` | `Papers.arxiv_2304_01283.BoolUltrafilter`, `Model`, `Model.knowSet`, `Model.belSet`, `Model.eval`, `Model.Satisfies`, `Model.SatisfiesSet` |
| Definition 3.2 (`\label{550}`, `main.tex:186-192`): Algebraic consequence `Φ ⊩ φ` | `Papers.arxiv_2304_01283.SemConseq` |
| Fact 3.3 (`\label{575}`, `main.tex:196-203`): Boolean algebra ultrafilter properties | `Papers.arxiv_2304_01283.filter_eq_sInter_ultrafilters`, `le_iff_forall_ultrafilter` |
| Theorem 3.4 (`\label{600}`, `main.tex:205-226`): Soundness (`Φ ⊢ φ → Φ ⊩ φ`) | `Papers.arxiv_2304_01283.soundness` |
| Lemma 3.5 (`\label{620}`, `main.tex:235-240`): `(M, γ) ⊨ φ ≡ ψ ↔ γ(φ) = γ(ψ)` | `Papers.arxiv_2304_01283.satisfies_equiv_iff` |
| Theorem 3.6 (`\label{640}`, `main.tex:244-249`): Substitution Principle | `Papers.arxiv_2304_01283.substitution_principle` |
| Theorem 3.7 (`\label{650}`, `main.tex:251-257`): `⊢ □φ ↔ (φ ≡ ⊤)` and `⊢ □φ ≡ (φ ≡ ⊤)` | `Papers.arxiv_2304_01283.box_iff_equiv_top`, `box_equiv_equiv_top` |
| Theorem 3.8 (`\label{660}`, `main.tex:259-305`): Completeness (`Φ ⊩ φ → Φ ⊢ φ`) | `Papers.arxiv_2304_01283.completeness`, `derivable_iff_semConseq` |
| Definition 3.9 (`\label{1000}`, `main.tex:307-315`): Frame `F = (W, P, E_K, E_B, w_T)` | `Papers.arxiv_2304_01283.Frame` |
| Definition 3.10 (`\label{1100}`, `main.tex:319-334`): Frame-based model `K`, `w ⊨ φ`, `Φ ⊩_f φ` | `Papers.arxiv_2304_01283.FrameModel`, `FrameModel.SatisfiesAt`, `FrameModel.truthSet`, `FrameModel.Satisfies`, `FrameConseq` |
| Remark 3.11 (`\label{1180}`, `main.tex:336-345`): Recursive valuation extension `g(φ) = φ* ∈ P` | `Papers.arxiv_2304_01283.FrameModel.eval`, `FrameModel.eval_mem_props`, `FrameModel.satisfiesAt_iff_mem_eval`, `FrameModel.eval_eq_truthSet`, `FrameModel.truthSet_mem_props` |
| Remark 3.12 (`\label{1190}`, `main.tex:347-349`): Non-collapsing introspective knowledge | `Papers.arxiv_2304_01283.introspectiveFrame`, `introspectiveFrameModel`, `introspective_non_collapse`, `not_provable_know_imp_box`, `modal_operators_strictly_separated` |
| Theorem 3.13 (`\label{1200}`, `main.tex:351-398`): Equivalent frame-based model for every algebraic interpretation | `Papers.arxiv_2304_01283.Model.toFrame`, `Model.toFrameModel`, `Model.satisfies_iff_toFrameModel`, `exists_frameModel_equiv` |
| Corollary 3.14 (`\label{1300}`, `main.tex:400-406`): Completeness w.r.t. frame-based semantics | `Papers.arxiv_2304_01283.frame_completeness`, `frame_soundness`, `derivable_iff_frameConseq` |

## Modeling Conventions

- **Primitive connectives and variables:** `Formula` uses `V = ℕ` (`x_0, x_1, ...`) and the exact
  primitive connectives `¬, →, □, K, B` of Section 2 (`main.tex:129`), with standard derived
  connectives `⊤ := x_0 → x_0`, `⊥ := ¬⊤`, `φ ∨ ψ := ¬φ → ψ`, `φ ∧ ψ := ¬(φ → ¬ψ)`,
  `φ ↔ ψ := (φ → ψ) ∧ (ψ → φ)`, `◇φ := ¬□¬φ`, and `φ ≡ ψ := □(φ ↔ ψ)`.
- **Classical tautologies:** `Formula.IsClassicalTautology` evaluates formulas over arbitrary
  Boolean assignments respecting `¬` and `→` while treating variables and modal/epistemic
  subformulas as independent atoms, matching the scheme "every formula having the form of a
  classical tautology" (`main.tex:132`).
- **Universe polymorphism:** `BoolUltrafilter`, `Model`, `Frame`, `FrameModel`, `SemConseq`, and
  `FrameConseq` are universe-polymorphic in `u`; algebraic and frame completeness hold across every
  universe level `u` via `Model.exists_ulift`.
- **Frame propositional complement:** In Definition 3.9 (`main.tex:311`) and Remark 3.11
  (`main.tex:339-340`), the source writes `P \ A` for the complement of a proposition `A ∈ P ⊆ Pow(W)`;
  the formalization uses the world-set complement `Aᶜ = W \ A` required by Definition 3.10
  (`main.tex:323`), Remark 3.11 (`main.tex:343-344`), and Theorem 3.13 (`main.tex:379`).
- **Fact 3.3(i) generality:** In `filter_eq_sInter_ultrafilters`, the intersection identity holds
  for every `Order.PFilter` (and for proper filters the family of extending ultrafilters is
  explicitly nonempty by `BoolUltrafilter.exists_subset_of_bot_notMem`).
