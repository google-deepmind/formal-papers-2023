module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization; shared prerequisite from arXiv:2402.00964
   imported by arxiv:2311.09780) from: Ignacio Fábregas, David de Frutos Escrig, Miguel
   Palomino, "Logics for Contravariant Simulations", arXiv:2402.00964,
   https://arxiv.org/abs/2402.00964v1.
   Original paper copyright (c) 2024 the author(s), licensed under CC BY 4.0
   (https://creativecommons.org/licenses/by/4.0/), provided without warranties.
   Modifications: mathematical statements and proofs formalized in Lean 4; no endorsement by
   the original authors is implied. See README.md.
-/

public import PaperLib.Logic.TransitionSystem.Defs

/-!
# Infinitary Simulation Logic and Extended Simulation Logic

This module formalizes the positive infinitary modal simulation logic $\mathcal{L}_S$
(`SimFormula`) and its extended variant $\bar{\mathcal{L}}_S$ (`ExtSimFormula`) with $\bot$ and
arbitrary disjunctions over an action alphabet $A$, interpreted on action-labeled transition systems
`T : A → SetRel P P`:
- Syntax, Tarskian satisfaction (`SimFormula.Satisfies`, `ExtSimFormula.Satisfies`), truth sets,
  satisfied-formula theories (`satisfiedFormulas`), and logical preorders (`SimFormula.SimPreorder`,
  `ExtSimFormula.ExtSimPreorder`).
- Embedding `SimFormula.toExtSimFormula` ($\mathcal{L}_S \hookrightarrow \bar{\mathcal{L}}_S$),
  modal-disjunction distribution ($\langle a \rangle \bigvee_{i \in I} \varphi_i \equiv
  \bigvee_{i \in I} \langle a \rangle \varphi_i$),
  and equivalence of the induced logical preorders.
- Soundness and completeness (Hennessy–Milner characterization without finitary assumptions) for
  both $\mathcal{L}_S$ and $\bar{\mathcal{L}}_S$: $p \lesssim_S q \iff p \preceq_S q$
  (`SetRel.simulates_iff_simPreorder`, `SetRel.simulates_iff_extSimPreorder`).
- Finitary fragment `FinSimFormula` ($\top$, $\varphi \land \psi$, $\langle a \rangle \varphi$)
  and characterization `SetRel.IsFinitary.simulates_iff_finSimPreorder` for finitary target LTSs.

## Main declarations

- `SimFormula`, `SimFormula.Satisfies`, `SimFormula.truthSet`, `SimFormula.satisfiedFormulas`,
  `SimFormula.SimPreorder`: positive infinitary simulation logic $\mathcal{L}_S$.
- `ExtSimFormula`, `ExtSimFormula.Satisfies`, `ExtSimFormula.truthSet`,
  `ExtSimFormula.satisfiedFormulas`, `ExtSimFormula.ExtSimPreorder`,
  `SimFormula.toExtSimFormula`, `ExtSimFormula.satisfies_dia_disj_iff`: extended simulation logic
  $\bar{\mathcal{L}}_S$ with falsum and arbitrary disjunctions.
- `SetRel.Simulates.simPreorder`, `SimFormula.isSimulation_simPreorder`,
  `SetRel.simulates_iff_simPreorder`, `SetRel.Simulates.extSimPreorder`,
  `ExtSimFormula.isSimulation_extSimPreorder`, `SetRel.simulates_iff_extSimPreorder`,
  `ExtSimFormula.extSimPreorder_iff_simPreorder`: soundness and completeness theorems.
- `FinSimFormula`, `FinSimFormula.Satisfies`, `FinSimFormula.FinSimPreorder`,
  `SetRel.IsFinitary.simulates_iff_finSimPreorder`: finitary simulation logic characterization.
-/

@[expose] public section

section SimulationLogic

universe u v w w₁ w₂ w₃

/-- Positive infinitary simulation formulas $\mathcal{L}_S$ over action alphabet `A : Type v`
with conjunctions indexed by `I : Type u`. -/
inductive SimFormula (A : Type v) : Type (max v (u + 1)) where
  /-- Verum $\top$. -/
  | tt : SimFormula A
  /-- Infinitary conjunction $\bigwedge_{i \in I} \varphi_i$. -/
  | conj {I : Type u} (φ : I → SimFormula A) : SimFormula A
  /-- Existential action modality $\langle a \rangle \varphi$. -/
  | dia (a : A) (φ : SimFormula A) : SimFormula A

namespace SimFormula

instance instInhabited (A : Type v) : Inhabited (SimFormula.{u, v} A) := ⟨.tt⟩

variable {A : Type v} {P : Type w} {P₁ : Type w₁} {P₂ : Type w₂} {P₃ : Type w₃}

/-- Tarskian satisfaction relation `(T, p) ⊨ φ` for $\mathcal{L}_S$-formulas on an LTS
`T : A → SetRel P P`. -/
def Satisfies (T : A → SetRel P P) : P → SimFormula.{u, v} A → Prop
  | _, .tt => True
  | p, .conj φ => ∀ i, Satisfies T p (φ i)
  | p, .dia a φ => ∃ p' : P, (p, p') ∈ T a ∧ Satisfies T p' φ

/-- Definitional expansion of `SimFormula.Satisfies`. -/
lemma satisfies_def (T : A → SetRel P P) (p : P) (φ : SimFormula.{u, v} A) :
    φ.Satisfies T p = match φ with
      | .tt => True
      | .conj ψ => ∀ i, (ψ i).Satisfies T p
      | .dia a ψ => ∃ p' : P, (p, p') ∈ T a ∧ ψ.Satisfies T p' := by
  cases φ <;> rfl

@[simp]
theorem satisfies_tt (T : A → SetRel P P) (p : P) : (tt : SimFormula.{u, v} A).Satisfies T p :=
  trivial

@[simp, grind =]
theorem satisfies_conj {T : A → SetRel P P} {p : P} {I : Type u}
    {φ : I → SimFormula.{u, v} A} :
    (conj φ).Satisfies T p ↔ ∀ i, (φ i).Satisfies T p := Iff.rfl

@[simp, grind =]
theorem satisfies_dia {T : A → SetRel P P} {p : P} {a : A} {φ : SimFormula.{u, v} A} :
    (dia a φ).Satisfies T p ↔ ∃ p' : P, (p, p') ∈ T a ∧ φ.Satisfies T p' := Iff.rfl

/-- Truth set `{p : P | φ.Satisfies T p}` of an $\mathcal{L}_S$-formula. -/
def truthSet (T : A → SetRel P P) (φ : SimFormula.{u, v} A) : Set P :=
  {p : P | φ.Satisfies T p}

lemma truthSet_def (T : A → SetRel P P) (φ : SimFormula.{u, v} A) :
    φ.truthSet T = {p : P | φ.Satisfies T p} := rfl

@[simp, grind =]
theorem mem_truthSet_iff {T : A → SetRel P P} {φ : SimFormula.{u, v} A} {p : P} :
    p ∈ φ.truthSet T ↔ φ.Satisfies T p := Iff.rfl

/-- Set of $\mathcal{L}_S$-formulas satisfied at state `p` in `T`. -/
def satisfiedFormulas (T : A → SetRel P P) (p : P) : Set (SimFormula.{u, v} A) :=
  {φ | φ.Satisfies T p}

lemma satisfiedFormulas_def (T : A → SetRel P P) (p : P) :
    satisfiedFormulas T p = {φ : SimFormula.{u, v} A | φ.Satisfies T p} := rfl

@[simp, grind =]
theorem mem_satisfiedFormulas_iff {T : A → SetRel P P} {p : P} {φ : SimFormula.{u, v} A} :
    φ ∈ satisfiedFormulas T p ↔ φ.Satisfies T p := Iff.rfl

/-- Logical preorder `SimPreorder`: every $\mathcal{L}_S$-formula satisfied at `(T₁, p₁)` is
satisfied at `(T₂, p₂)`. -/
def SimPreorder (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) : Prop :=
  ∀ φ : SimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂

lemma simPreorder_def (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) :
    SimPreorder.{u, v} T₁ p₁ T₂ p₂ =
      (∀ φ : SimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂) := rfl

theorem simPreorder_iff {T₁ : A → SetRel P₁ P₁} {p₁ : P₁} {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    SimPreorder.{u, v} T₁ p₁ T₂ p₂ ↔
      ∀ φ : SimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := Iff.rfl

theorem simPreorder_iff_subset {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    SimPreorder.{u, v} T₁ p₁ T₂ p₂ ↔
      satisfiedFormulas.{u, v} T₁ p₁ ⊆ satisfiedFormulas.{u, v} T₂ p₂ := Iff.rfl

theorem SimPreorder.refl (T : A → SetRel P P) (p : P) : SimPreorder.{u, v} T p T p :=
  fun _ h ↦ h

theorem SimPreorder.trans {T₁ : A → SetRel P₁ P₁} {p₁ : P₁} {T₂ : A → SetRel P₂ P₂} {p₂ : P₂}
    {T₃ : A → SetRel P₃ P₃} {p₃ : P₃}
    (h₁₂ : SimPreorder.{u, v} T₁ p₁ T₂ p₂) (h₂₃ : SimPreorder.{u, v} T₂ p₂ T₃ p₃) :
    SimPreorder.{u, v} T₁ p₁ T₃ p₃ :=
  fun φ h ↦ h₂₃ φ (h₁₂ φ h)

/-- Every simulation preserves $\mathcal{L}_S$-satisfaction (soundness). -/
theorem _root_.SetRel.IsSimulation.satisfies_simFormula {T₁ : A → SetRel P₁ P₁}
    {T₂ : A → SetRel P₂ P₂} {S : SetRel P₁ P₂} (hS : SetRel.IsSimulation T₁ T₂ S)
    {p₁ : P₁} {p₂ : P₂} (hp : (p₁, p₂) ∈ S) (φ : SimFormula.{u, v} A) :
    φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := by
  induction φ generalizing p₁ p₂ with
  | tt => intro _; trivial
  | conj φ ih =>
    intro h i
    exact ih i hp (h i)
  | dia a φ ih =>
    rintro ⟨p₁', hp₁', hφ⟩
    obtain ⟨p₂', hp₂', hp'⟩ := hS.step hp hp₁'
    exact ⟨p₂', hp₂', ih hp' hφ⟩

/-- Simulation implies $\mathcal{L}_S$-logical preorder at every index universe `u`. -/
theorem _root_.SetRel.Simulates.simPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} (h : SetRel.Simulates T₁ p₁ T₂ p₂) :
    SimPreorder.{u, v} T₁ p₁ T₂ p₂ := by
  obtain ⟨S, hS, hp⟩ := h
  exact fun φ hφ ↦ hS.satisfies_simFormula hp φ hφ

/-- Completeness witness: the $\mathcal{L}_S$-logical preorder at index universe `max w₁ w₂` is a
plain simulation from `T₁` to `T₂`. -/
theorem isSimulation_simPreorder (T₁ : A → SetRel P₁ P₁) (T₂ : A → SetRel P₂ P₂) :
    SetRel.IsSimulation T₁ T₂
      {r : P₁ × P₂ | SimPreorder.{max w₁ w₂, v} T₁ r.1 T₂ r.2} := by
  classical
  rintro p₁ p₂ hpre a p₁' hp₁'
  by_contra hnone
  push Not at hnone
  have hsep : ∀ q' : {q' : P₂ // (p₂, q') ∈ T₂ a},
      ∃ φ : SimFormula.{max w₁ w₂, v} A, φ.Satisfies T₁ p₁' ∧ ¬ φ.Satisfies T₂ q'.1 := by
    intro q'
    have hnot : ¬ SimPreorder.{max w₁ w₂, v} T₁ p₁' T₂ q'.1 := fun hq ↦ hnone q'.1 q'.2 hq
    simp only [simPreorder_iff] at hnot
    push Not at hnot
    exact hnot
  choose φ hφ₁ hφ₂ using hsep
  let ι := ULift.{max w₁ w₂} {q' : P₂ // (p₂, q') ∈ T₂ a}
  let big : SimFormula.{max w₁ w₂, v} A := .dia a (.conj fun x : ι ↦ φ x.down)
  have hp₁_sat : big.Satisfies T₁ p₁ := ⟨p₁', hp₁', fun x ↦ hφ₁ x.down⟩
  obtain ⟨q₀, hq₀, hconj⟩ := satisfies_dia.mp (hpre big hp₁_sat)
  exact hφ₂ ⟨q₀, hq₀⟩ (hconj ⟨⟨q₀, hq₀⟩⟩)

/-- Logical characterization of plain simulation via $\mathcal{L}_S$:
$p_1 \lesssim_S p_2 \iff p_1 \preceq_S p_2$. -/
theorem _root_.SetRel.simulates_iff_simPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    SetRel.Simulates T₁ p₁ T₂ p₂ ↔ SimPreorder.{max w₁ w₂, v} T₁ p₁ T₂ p₂ :=
  ⟨SetRel.Simulates.simPreorder, fun hpre ↦
    ⟨{r | SimPreorder.{max w₁ w₂, v} T₁ r.1 T₂ r.2},
      isSimulation_simPreorder T₁ T₂, hpre⟩⟩

end SimFormula

/-- Extended infinitary simulation formulas $\bar{\mathcal{L}}_S$ over action alphabet `A : Type v`
with $\top$, $\bot$, set-indexed conjunctions $\bigwedge_{i \in I}$, set-indexed disjunctions
$\bigvee_{i \in I}$, and $\langle a \rangle \varphi$. -/
inductive ExtSimFormula (A : Type v) : Type (max v (u + 1)) where
  /-- Verum $\top$. -/
  | tt : ExtSimFormula A
  /-- Falsum $\bot$. -/
  | ff : ExtSimFormula A
  /-- Infinitary conjunction $\bigwedge_{i \in I} \varphi_i$. -/
  | conj {I : Type u} (φ : I → ExtSimFormula A) : ExtSimFormula A
  /-- Infinitary disjunction $\bigvee_{i \in I} \varphi_i$. -/
  | disj {I : Type u} (φ : I → ExtSimFormula A) : ExtSimFormula A
  /-- Existential action modality $\langle a \rangle \varphi$. -/
  | dia (a : A) (φ : ExtSimFormula A) : ExtSimFormula A

namespace ExtSimFormula

instance instInhabited (A : Type v) : Inhabited (ExtSimFormula.{u, v} A) := ⟨.tt⟩

instance instNontrivial (A : Type v) : Nontrivial (ExtSimFormula.{u, v} A) :=
  ⟨⟨.tt, .ff, by rintro ⟨⟩⟩⟩

variable {A : Type v} {P : Type w} {P₁ : Type w₁} {P₂ : Type w₂} {P₃ : Type w₃}

/-- Tarskian satisfaction relation `(T, p) ⊨ φ` for $\bar{\mathcal{L}}_S$-formulas. -/
def Satisfies (T : A → SetRel P P) : P → ExtSimFormula.{u, v} A → Prop
  | _, .tt => True
  | _, .ff => False
  | p, .conj φ => ∀ i, Satisfies T p (φ i)
  | p, .disj φ => ∃ i, Satisfies T p (φ i)
  | p, .dia a φ => ∃ p' : P, (p, p') ∈ T a ∧ Satisfies T p' φ

/-- Definitional expansion of `ExtSimFormula.Satisfies`. -/
lemma satisfies_def (T : A → SetRel P P) (p : P) (φ : ExtSimFormula.{u, v} A) :
    φ.Satisfies T p = match φ with
      | .tt => True
      | .ff => False
      | .conj ψ => ∀ i, (ψ i).Satisfies T p
      | .disj ψ => ∃ i, (ψ i).Satisfies T p
      | .dia a ψ => ∃ p' : P, (p, p') ∈ T a ∧ ψ.Satisfies T p' := by
  cases φ <;> rfl

@[simp]
theorem satisfies_tt (T : A → SetRel P P) (p : P) :
    (tt : ExtSimFormula.{u, v} A).Satisfies T p := trivial

@[simp]
theorem satisfies_ff (T : A → SetRel P P) (p : P) :
    ¬ (ff : ExtSimFormula.{u, v} A).Satisfies T p := id

@[simp, grind =]
theorem satisfies_conj {T : A → SetRel P P} {p : P} {I : Type u}
    {φ : I → ExtSimFormula.{u, v} A} :
    (conj φ).Satisfies T p ↔ ∀ i, (φ i).Satisfies T p := Iff.rfl

@[simp, grind =]
theorem satisfies_disj {T : A → SetRel P P} {p : P} {I : Type u}
    {φ : I → ExtSimFormula.{u, v} A} :
    (disj φ).Satisfies T p ↔ ∃ i, (φ i).Satisfies T p := Iff.rfl

@[simp, grind =]
theorem satisfies_dia {T : A → SetRel P P} {p : P} {a : A} {φ : ExtSimFormula.{u, v} A} :
    (dia a φ).Satisfies T p ↔ ∃ p' : P, (p, p') ∈ T a ∧ φ.Satisfies T p' := Iff.rfl

/-- Falsum $\bot$ is semantically equivalent to the empty disjunction
$\bigvee_{\emptyset} \varphi_i$. -/
theorem satisfies_ff_iff_disj_empty (T : A → SetRel P P) (p : P)
    (φ : ULift.{u} PEmpty → ExtSimFormula.{u, v} A) :
    (ff : ExtSimFormula.{u, v} A).Satisfies T p ↔ (disj φ).Satisfies T p :=
  ⟨False.elim, fun ⟨i, _⟩ ↦ PEmpty.elim i.down⟩

/-- Distribution of $\langle a \rangle$ over arbitrary disjunctions:
$\langle a \rangle \bigvee_{i \in I} \varphi_i \equiv \bigvee_{i \in I} \langle a \rangle
\varphi_i$. -/
theorem satisfies_dia_disj_iff (T : A → SetRel P P) (p : P) (a : A) {I : Type u}
    (φ : I → ExtSimFormula.{u, v} A) :
    (dia a (disj φ)).Satisfies T p ↔ (disj (fun i ↦ dia a (φ i))).Satisfies T p := by
  simp only [satisfies_dia, satisfies_disj]
  exact ⟨fun ⟨p', hp', i, hi⟩ ↦ ⟨i, p', hp', hi⟩, fun ⟨i, p', hp', hi⟩ ↦ ⟨p', hp', i, hi⟩⟩

/-- Truth set `{p : P | φ.Satisfies T p}` of an $\bar{\mathcal{L}}_S$-formula. -/
def truthSet (T : A → SetRel P P) (φ : ExtSimFormula.{u, v} A) : Set P :=
  {p : P | φ.Satisfies T p}

lemma truthSet_def (T : A → SetRel P P) (φ : ExtSimFormula.{u, v} A) :
    φ.truthSet T = {p : P | φ.Satisfies T p} := rfl

@[simp, grind =]
theorem mem_truthSet_iff {T : A → SetRel P P} {φ : ExtSimFormula.{u, v} A} {p : P} :
    p ∈ φ.truthSet T ↔ φ.Satisfies T p := Iff.rfl

/-- Set of $\bar{\mathcal{L}}_S$-formulas satisfied at state `p` in `T`. -/
def satisfiedFormulas (T : A → SetRel P P) (p : P) : Set (ExtSimFormula.{u, v} A) :=
  {φ | φ.Satisfies T p}

lemma satisfiedFormulas_def (T : A → SetRel P P) (p : P) :
    satisfiedFormulas T p = {φ : ExtSimFormula.{u, v} A | φ.Satisfies T p} := rfl

@[simp, grind =]
theorem mem_satisfiedFormulas_iff {T : A → SetRel P P} {p : P} {φ : ExtSimFormula.{u, v} A} :
    φ ∈ satisfiedFormulas T p ↔ φ.Satisfies T p := Iff.rfl

/-- Logical preorder induced by $\bar{\mathcal{L}}_S$. -/
def ExtSimPreorder (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) :
    Prop :=
  ∀ φ : ExtSimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂

lemma extSimPreorder_def (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) :
    ExtSimPreorder.{u, v} T₁ p₁ T₂ p₂ =
      (∀ φ : ExtSimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂) := rfl

theorem extSimPreorder_iff {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    ExtSimPreorder.{u, v} T₁ p₁ T₂ p₂ ↔
      ∀ φ : ExtSimFormula.{u, v} A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := Iff.rfl

/-- Canonical syntactic embedding $\mathcal{L}_S \hookrightarrow \bar{\mathcal{L}}_S$. -/
@[simp, grind =]
def _root_.SimFormula.toExtSimFormula : SimFormula.{u, v} A → ExtSimFormula.{u, v} A
  | .tt => .tt
  | .conj φ => .conj (fun i ↦ (φ i).toExtSimFormula)
  | .dia a φ => .dia a φ.toExtSimFormula

lemma _root_.SimFormula.toExtSimFormula_def (φ : SimFormula.{u, v} A) :
    φ.toExtSimFormula = match φ with
      | .tt => .tt
      | .conj ψ => .conj (fun i ↦ (ψ i).toExtSimFormula)
      | .dia a ψ => .dia a ψ.toExtSimFormula := by
  cases φ <;> rfl

/-- Syntactic embedding $\mathcal{L}_S \hookrightarrow \bar{\mathcal{L}}_S$ preserves
satisfaction verbatim. -/
@[simp, grind =]
theorem _root_.SimFormula.satisfies_toExtSimFormula_iff (T : A → SetRel P P) (p : P)
    (φ : SimFormula.{u, v} A) :
    φ.toExtSimFormula.Satisfies T p ↔ φ.Satisfies T p := by
  induction φ generalizing p with
  | tt => simp
  | conj _ ih => simp [ih]
  | dia a _ ih => simp [ih]

/-- Every simulation preserves $\bar{\mathcal{L}}_S$-satisfaction (soundness). -/
theorem _root_.SetRel.IsSimulation.satisfies_extSimFormula {T₁ : A → SetRel P₁ P₁}
    {T₂ : A → SetRel P₂ P₂} {S : SetRel P₁ P₂} (hS : SetRel.IsSimulation T₁ T₂ S)
    {p₁ : P₁} {p₂ : P₂} (hp : (p₁, p₂) ∈ S) (φ : ExtSimFormula.{u, v} A) :
    φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := by
  induction φ generalizing p₁ p₂ with
  | tt => intro _; trivial
  | ff => exact False.elim
  | conj _ ih => intro h i; exact ih i hp (h i)
  | disj _ ih => rintro ⟨i, hi⟩; exact ⟨i, ih i hp hi⟩
  | dia a _ ih =>
    rintro ⟨p₁', hp₁', hφ⟩
    obtain ⟨p₂', hp₂', hp'⟩ := hS.step hp hp₁'
    exact ⟨p₂', hp₂', ih hp' hφ⟩

/-- Simulation implies $\bar{\mathcal{L}}_S$-logical preorder at every index universe `u`. -/
theorem _root_.SetRel.Simulates.extSimPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} (h : SetRel.Simulates T₁ p₁ T₂ p₂) :
    ExtSimPreorder.{u, v} T₁ p₁ T₂ p₂ := by
  obtain ⟨S, hS, hp⟩ := h
  exact fun φ hφ ↦ hS.satisfies_extSimFormula hp φ hφ

/-- $\bar{\mathcal{L}}_S$-logical preorder implies $\mathcal{L}_S$-logical preorder at the same
index universe `u`. -/
theorem simPreorder_of_extSimPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} (h : ExtSimPreorder.{u, v} T₁ p₁ T₂ p₂) :
    SimFormula.SimPreorder.{u, v} T₁ p₁ T₂ p₂ :=
  fun φ hφ ↦ (SimFormula.satisfies_toExtSimFormula_iff T₂ p₂ φ).mp
    (h φ.toExtSimFormula ((SimFormula.satisfies_toExtSimFormula_iff T₁ p₁ φ).mpr hφ))

/-- Completeness for $\bar{\mathcal{L}}_S$: the $\bar{\mathcal{L}}_S$-preorder at index
universe `max w₁ w₂` is a simulation from `T₁` to `T₂`. -/
theorem isSimulation_extSimPreorder (T₁ : A → SetRel P₁ P₁) (T₂ : A → SetRel P₂ P₂) :
    SetRel.IsSimulation T₁ T₂
      {r : P₁ × P₂ | ExtSimPreorder.{max w₁ w₂, v} T₁ r.1 T₂ r.2} := by
  rintro p₁ p₂ hpre a p₁' hp₁'
  have hsim : SetRel.Simulates T₁ p₁ T₂ p₂ :=
    SetRel.simulates_iff_simPreorder.mpr (simPreorder_of_extSimPreorder hpre)
  obtain ⟨p₂', hp₂', hsim'⟩ := (SetRel.isSimulation_simulates T₁ T₂).step hsim hp₁'
  exact ⟨p₂', hp₂', hsim'.extSimPreorder⟩

/-- Logical characterization of plain simulation via $\bar{\mathcal{L}}_S$. -/
theorem _root_.SetRel.simulates_iff_extSimPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    SetRel.Simulates T₁ p₁ T₂ p₂ ↔ ExtSimPreorder.{max w₁ w₂, v} T₁ p₁ T₂ p₂ :=
  ⟨SetRel.Simulates.extSimPreorder, fun hpre ↦
    ⟨{r | ExtSimPreorder.{max w₁ w₂, v} T₁ r.1 T₂ r.2},
      isSimulation_extSimPreorder T₁ T₂, hpre⟩⟩

/-- $\bar{\mathcal{L}}_S$ and $\mathcal{L}_S$ induce the exact same preorder at index universe
`max w₁ w₂` (both equal plain simulation $\lesssim_S$). -/
theorem extSimPreorder_iff_simPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    ExtSimPreorder.{max w₁ w₂, v} T₁ p₁ T₂ p₂ ↔
      SimFormula.SimPreorder.{max w₁ w₂, v} T₁ p₁ T₂ p₂ :=
  SetRel.simulates_iff_extSimPreorder.symm.trans SetRel.simulates_iff_simPreorder

end ExtSimFormula

/-- Finitary positive simulation formulas over action alphabet `A : Type v`, using only $\top$,
binary conjunction $\varphi \land \psi$, and $\langle a \rangle \varphi$. -/
inductive FinSimFormula (A : Type v) : Type v where
  /-- Verum $\top$. -/
  | tt : FinSimFormula A
  /-- Binary conjunction $\varphi \land \psi$. -/
  | and (φ ψ : FinSimFormula A) : FinSimFormula A
  /-- Existential action modality $\langle a \rangle \varphi$. -/
  | dia (a : A) (φ : FinSimFormula A) : FinSimFormula A

namespace FinSimFormula

instance instInhabited (A : Type v) : Inhabited (FinSimFormula A) := ⟨.tt⟩

variable {A : Type v} {P : Type w} {P₁ : Type w₁} {P₂ : Type w₂}

/-- Tarskian satisfaction relation `(T, p) ⊨ φ` for `FinSimFormula`. -/
def Satisfies (T : A → SetRel P P) : P → FinSimFormula A → Prop
  | _, .tt => True
  | p, .and φ ψ => Satisfies T p φ ∧ Satisfies T p ψ
  | p, .dia a φ => ∃ p' : P, (p, p') ∈ T a ∧ Satisfies T p' φ

lemma satisfies_def (T : A → SetRel P P) (p : P) (φ : FinSimFormula A) :
    φ.Satisfies T p = match φ with
      | .tt => True
      | .and ψ χ => ψ.Satisfies T p ∧ χ.Satisfies T p
      | .dia a ψ => ∃ p' : P, (p, p') ∈ T a ∧ ψ.Satisfies T p' := by
  cases φ <;> rfl

@[simp]
theorem satisfies_tt (T : A → SetRel P P) (p : P) : (tt : FinSimFormula A).Satisfies T p :=
  trivial

@[simp, grind =]
theorem satisfies_and {T : A → SetRel P P} {p : P} {φ ψ : FinSimFormula A} :
    (and φ ψ).Satisfies T p ↔ φ.Satisfies T p ∧ ψ.Satisfies T p := Iff.rfl

@[simp, grind =]
theorem satisfies_dia {T : A → SetRel P P} {p : P} {a : A} {φ : FinSimFormula A} :
    (dia a φ).Satisfies T p ↔ ∃ p' : P, (p, p') ∈ T a ∧ φ.Satisfies T p' := Iff.rfl

/-- Finite conjunction over a list of `FinSimFormula`s, defaulting to `.tt` on `[]`. -/
def conjList : List (FinSimFormula A) → FinSimFormula A
  | [] => .tt
  | φ :: l => .and φ (conjList l)

lemma conjList_def (l : List (FinSimFormula A)) :
    conjList l = match l with | [] => .tt | φ :: tl => .and φ (conjList tl) := by
  cases l <;> rfl

@[simp, grind =]
theorem conjList_nil : conjList ([] : List (FinSimFormula A)) = .tt := rfl

@[simp, grind =]
theorem conjList_cons (φ : FinSimFormula A) (l : List (FinSimFormula A)) :
    conjList (φ :: l) = .and φ (conjList l) := rfl

@[simp, grind =]
theorem satisfies_conjList {T : A → SetRel P P} {p : P} {l : List (FinSimFormula A)} :
    (conjList l).Satisfies T p ↔ ∀ φ ∈ l, φ.Satisfies T p := by
  induction l with
  | nil => simp
  | cons ψ tl ih => simp [ih]

/-- Logical preorder induced by finitary positive simulation formulas `FinSimFormula`. -/
def FinSimPreorder (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) : Prop :=
  ∀ φ : FinSimFormula A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂

lemma finSimPreorder_def (T₁ : A → SetRel P₁ P₁) (p₁ : P₁) (T₂ : A → SetRel P₂ P₂) (p₂ : P₂) :
    FinSimPreorder T₁ p₁ T₂ p₂ =
      (∀ φ : FinSimFormula A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂) := rfl

theorem finSimPreorder_iff {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} :
    FinSimPreorder T₁ p₁ T₂ p₂ ↔
      ∀ φ : FinSimFormula A, φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := Iff.rfl

/-- Simulation preserves finitary simulation formulas. -/
theorem _root_.SetRel.IsSimulation.satisfies_finSimFormula {T₁ : A → SetRel P₁ P₁}
    {T₂ : A → SetRel P₂ P₂} {S : SetRel P₁ P₂} (hS : SetRel.IsSimulation T₁ T₂ S)
    {p₁ : P₁} {p₂ : P₂} (hp : (p₁, p₂) ∈ S) (φ : FinSimFormula A) :
    φ.Satisfies T₁ p₁ → φ.Satisfies T₂ p₂ := by
  induction φ generalizing p₁ p₂ with
  | tt => intro _; trivial
  | and _ _ ih₁ ih₂ => rintro ⟨h₁, h₂⟩; exact ⟨ih₁ hp h₁, ih₂ hp h₂⟩
  | dia a _ ih =>
    rintro ⟨p₁', hp₁', hφ⟩
    obtain ⟨p₂', hp₂', hp'⟩ := hS.step hp hp₁'
    exact ⟨p₂', hp₂', ih hp' hφ⟩

theorem _root_.SetRel.Simulates.finSimPreorder {T₁ : A → SetRel P₁ P₁} {p₁ : P₁}
    {T₂ : A → SetRel P₂ P₂} {p₂ : P₂} (h : SetRel.Simulates T₁ p₁ T₂ p₂) :
    FinSimPreorder T₁ p₁ T₂ p₂ := by
  obtain ⟨S, hS, hp⟩ := h
  exact fun φ hφ ↦ hS.satisfies_finSimFormula hp φ hφ

/-- On a finitary target LTS `T₂` (`SetRel.IsFinitary T₂`), the finitary simulation preorder is
already a simulation. -/
theorem _root_.SetRel.IsFinitary.isSimulation_finSimPreorder {T₁ : A → SetRel P₁ P₁}
    {T₂ : A → SetRel P₂ P₂} (hfin : SetRel.IsFinitary T₂) :
    SetRel.IsSimulation T₁ T₂ {r : P₁ × P₂ | FinSimPreorder T₁ r.1 T₂ r.2} := by
  classical
  rintro p₁ p₂ hpre a p₁' hp₁'
  by_contra hnone
  push Not at hnone
  have hsep : ∀ q' : (T₂ a).succ p₂,
      ∃ φ : FinSimFormula A, φ.Satisfies T₁ p₁' ∧ ¬ φ.Satisfies T₂ q'.1 := by
    intro q'
    have hnot : ¬ FinSimPreorder T₁ p₁' T₂ q'.1 := fun hq ↦ hnone q'.1 q'.2 hq
    simp only [finSimPreorder_iff] at hnot
    push Not at hnot
    exact hnot
  choose φ hφ₁ hφ₂ using hsep
  let _ : Fintype ((T₂ a).succ p₂) := (hfin a p₂).fintype
  let l : List (FinSimFormula A) := Finset.univ.toList.map φ
  let big : FinSimFormula A := .dia a (conjList l)
  have hp₁_sat : big.Satisfies T₁ p₁ := by
    refine ⟨p₁', hp₁', satisfies_conjList.mpr ?_⟩
    rintro ψ hψ
    rcases List.mem_map.mp hψ with ⟨q', -, rfl⟩
    exact hφ₁ q'
  obtain ⟨q₀, hq₀, hconj⟩ := satisfies_dia.mp (hpre big hp₁_sat)
  have hq₀_mem : φ ⟨q₀, hq₀⟩ ∈ l :=
    List.mem_map.mpr ⟨⟨q₀, hq₀⟩, Finset.mem_toList.mpr (Finset.mem_univ _), rfl⟩
  exact hφ₂ ⟨q₀, hq₀⟩ (satisfies_conjList.mp hconj _ hq₀_mem)

/-- For any LTS `(P₁, T₁)` and any finitary LTS `(P₂, T₂)`, simulation coincides with the finitary
simulation preorder `FinSimPreorder` (binary conjunctions suffice). -/
theorem _root_.SetRel.IsFinitary.simulates_iff_finSimPreorder {T₁ : A → SetRel P₁ P₁}
    {T₂ : A → SetRel P₂ P₂} (hfin : SetRel.IsFinitary T₂) {p₁ : P₁} {p₂ : P₂} :
    SetRel.Simulates T₁ p₁ T₂ p₂ ↔ FinSimPreorder T₁ p₁ T₂ p₂ :=
  ⟨SetRel.Simulates.finSimPreorder, fun hpre ↦
    ⟨{r | FinSimPreorder T₁ r.1 T₂ r.2}, hfin.isSimulation_finSimPreorder, hpre⟩⟩

end FinSimFormula

/-- There exist an infinite nontrivial labeled transition system and distinct states `p ≠ q`
such that `p` is below `q` in the $\mathcal{L}_S$-preorder while `q` is not below `p`. -/
theorem exists_nontrivial_simPreorder_separation :
    ∃ (A P : Type) (_ : Nontrivial P) (_ : Infinite P) (T : A → SetRel P P) (p q : P)
      (_ : p ≠ q), SimFormula.SimPreorder.{0, 0} T p T q ∧
        ¬ SimFormula.SimPreorder.{0, 0} T q T p := by
  obtain ⟨A, P, hnt, hinf, T, p, q, hne, hsim, hnsim⟩ :=
    SetRel.exists_nontrivial_simulates_not_simulates_symm
  exact ⟨A, P, hnt, hinf, T, p, q, hne, hsim.simPreorder,
    fun hpre ↦ hnsim (SetRel.simulates_iff_simPreorder.mpr hpre)⟩

end SimulationLogic
