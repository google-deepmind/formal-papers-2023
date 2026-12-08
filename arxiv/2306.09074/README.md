# Category Theory in Isabelle/HOL as a Basis for Meta-logical Investigation

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Jonas Bayer, Aleksey Gonus, Christoph Benzmüller, and Dana S. Scott
- **Title**: *Category Theory in Isabelle/HOL as a Basis for Meta-logical Investigation*
- **Source**: `arXiv:2306.09074v2` (CICM 2023, Lecture Notes in Computer Science, vol. 14101, pp. 69–83, Springer, 2023, DOI: `10.1007/978-3-031-42753-4_5`)

All definitions, constructions, propositions, theorems, and concrete models from Sections 2–4 of `arXiv:2306.09074v2` (including Figures 1, 2, and 3) are formalized in `namespace Papers.arxiv_2306_09074` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Results are established both in the paper's one-sorted free-logic framework (`FreeCategory`, `FreeFunctor`, `FreeNatTrans1`, `FreeNatTrans2`, `FreeTopos`, `FreeMonoidalCategory`, `FreeBraidedMonoidalCategory`, `FreeSymmetricMonoidalCategory`, `FreeLeftClosedMonoidal`, `FreeSMCC`, `SymmetricMonClosedCat`) and on `Mathlib`'s canonical `CategoryTheory` carriers (`Category`, `Functor`, `NatTrans`, `NatIso`, `HasBinaryProducts`, `HasBinaryCoproducts`, `HasSubobjectClassifier`, `RegularMono`, `MonoidalCategory`, `BraidedCategory`, `SymmetricCategory`, `MonoidalClosed`).

Repairable typographical discrepancies in Definition 3(4) (`paper.tex:176`), Figure 2 (`paper.tex:215`), Definition 9(2,4,5) (`paper.tex:307, 309, 310`), and the bracketed heading of Proposition 2 (`paper.tex:378`) are documented in `## Formalization Notes`, together with formal obstruction lemmas for the literal printed formulas and complete proofs of the amended statements and all downstream results.

---

## Formalization Notes

**Paper**: Jonas Bayer, Aleksey Gonus, Christoph Benzmüller, and Dana S. Scott, *"Category Theory in Isabelle/HOL as a Basis for Meta-logical Investigation"*, `arXiv:2306.09074v2` (CICM 2023, LNCS vol. 14101, pp. 69–83, DOI: `10.1007/978-3-031-42753-4_5`).

All discrepancies noted below are repairable typographical slips in the LaTeX exposition or screenshot figures of `arXiv:2306.09074v2`. In each case, both the formal obstruction (and concrete counterexample) for the literal printed formula and the amended statement (together with all downstream results and concrete models) are proved in `namespace Papers.arxiv_2306_09074` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Definition 3, Item (4) (`def:nat1`, `paper.tex:176`, `arXiv:2306.09074v2`)

- **Location**: Section 2.2, Definition 3 (`def:nat1`, `paper.tex:168-179`), item (4) (`paper.tex:176`).
- **Printed formulas (`paper.tex:172-177`)**:
  1. $\mathbf{E}x \longrightarrow \mathbf{E}(\eta(x))$,
  2. $\neg\mathbf{E}x \longrightarrow \neg\mathbf{E}(\eta(x))$,
  3. $\mathrm{dom}_{\mathcal{D}}(\eta(x)) \cong \mathrm{dom}_{\mathcal{D}}(\mathbf{F}(x))$,
  4. $\mathrm{cod}_{\mathcal{D}}(\eta(x)) \cong \mathrm{cod}_{\mathcal{D}}(\mathbf{F}(x))$,
  5. $\mathbf{E}(x \cdot y) \longrightarrow \eta(x) \cdot_{\mathcal{D}} \mathbf{F}(y) \simeq \mathbf{G}(x) \cdot_{\mathcal{D}} \eta(y)$.
- **Note**:
  In Definition 3, a natural transformation $\eta$ from $\mathbf{F}$ to $\mathbf{G}$ is defined on all morphisms via the diagonal of the naturality square (`paper.tex:188`, $\eta(x) = \mathbf{G}(x) \cdot_{\mathcal{D}} \eta(\mathrm{dom}_{\mathcal{C}}(x))$), so its codomain should be $\mathrm{cod}_{\mathcal{D}}(\mathbf{G}(x))$ rather than $\mathrm{cod}_{\mathcal{D}}(\mathbf{F}(x))$.
  For any existing morphism $x$, taking $y = \mathrm{dom}_{\mathcal{C}}(x)$ in item (5) gives $\eta(x) \cdot_{\mathcal{D}} \mathbf{F}(\mathrm{dom}_{\mathcal{C}}(x)) \simeq \mathbf{G}(x) \cdot_{\mathcal{D}} \eta(\mathrm{dom}_{\mathcal{C}}(x))$. Taking codomains on both sides and combining with the literal item (4) forces
  $$\mathrm{cod}_{\mathcal{D}}(\mathbf{F}(x)) = \mathrm{cod}_{\mathcal{D}}(\eta(x)) = \mathrm{cod}_{\mathcal{D}}(\mathbf{G}(x)),$$
  and in particular $\mathbf{F}(A) = \mathbf{G}(A)$ for every existing identity $A$. Thus no literal Definition 3 natural transformation can exist between any two functors $\mathbf{F}, \mathbf{G}$ that differ on at least one object (witnessed on `FreeMor Bool` by `exists_freeNatTrans2_not_literal`), contradicting the paper's remark (`paper.tex:188`) that any Definition 4 natural transformation $\eta : \mathbf{F} \Rightarrow \mathbf{G}$ extends to a Definition 3 natural transformation via $\eta(x) = \mathbf{G}(x) \cdot_{\mathcal{D}} \eta(\mathrm{dom}_{\mathcal{C}}(x))$.
- **Formalization**:
  Replace item (4) with $\mathrm{cod}_{\mathcal{D}}(\eta(x)) \cong \mathrm{cod}_{\mathcal{D}}(\mathbf{G}(x))$. Under this repair, Definition 3 and Definition 4 correspond bidirectionally via $\eta(x) = \mathbf{G}(x) \cdot_{\mathcal{D}} \eta(\mathrm{dom}_{\mathcal{C}}(x))$ and $\eta_2(A) = \eta(A)$, as stated in `paper.tex:188`.
- **Formalized declarations**:
  - Literal structure, obstruction theorems, and concrete counterexample:
    `Papers.arxiv_2306_09074.FreeNatTrans1Literal`,
    `Papers.arxiv_2306_09074.freeNatTrans1Literal_cod_eq`,
    `Papers.arxiv_2306_09074.not_nonempty_freeNatTrans1Literal_of_ne`,
    `Papers.arxiv_2306_09074.exists_freeNatTrans2_not_literal`
  - Repaired structure and equivalence with Definition 4:
    `Papers.arxiv_2306_09074.FreeNatTrans1`,
    `Papers.arxiv_2306_09074.FreeNatTrans2.toFreeNatTrans1`,
    `Papers.arxiv_2306_09074.FreeNatTrans2.ofFreeNatTrans1`

---

### 2. Figure 2 Subobject Classifier Typing (`fig:topos`, `paper.tex:215`, `topos.png`, `arXiv:2306.09074v2`)

- **Location**: Section 3, Figure 2 (`fig:topos`, `paper.tex:213-218`, `topos.png`), `toposProperty`.
- **Printed formula**:
  In `locale topos`, the typing guard for the characteristic morphism $\chi$ of a monomorphism $s$ is printed as $\chi : \mathrm{dom}\, s \to \Omega$, followed by the pullback diagram with top arrow $!_1(\mathrm{dom}\, s)$, left arrow $s$, right arrow $t$, and bottom arrow $\chi$.
- **Note**:
  By Figure 1 (`fig:pullback`, `pullback.png`), the pullback diagram requires $\chi \cdot s \simeq t \cdot !_1(\mathrm{dom}\, s)$, so in particular $\mathbf{E}(\chi \cdot s)$, which holds if and only if $\mathrm{dom}\, \chi \simeq \mathrm{cod}\, s$. Combining this with the literal guard $\mathrm{dom}\, \chi = \mathrm{dom}\, s$ forces $\mathrm{dom}\, s = \mathrm{cod}\, s$ for every monomorphism $s$. In the concrete category of sets `FreeMor (Type u)`, the monomorphism $s : \mathrm{PEmpty} \to \mathrm{PUnit}$ has $\mathrm{dom}\, s \neq \mathrm{cod}\, s$, so no literal characteristic morphism exists (`exists_monic_not_toposPropertyLiteral`).
- **Formalization**:
  Type the characteristic morphism as $\chi : \mathrm{cod}\, s \to \Omega$, matching McLarty [27] (`paper.tex:191, 209`). With $\chi : \mathrm{cod}\, s \to \Omega$, the category of sets `FreeMor (Type u)` is a concrete model of `FreeTopos`, and every monomorphism $s$ in a `FreeTopos` is an equalizer of $\chi$ and $t \cdot !_1(\mathrm{cod}\, s)$ (`paper.tex:220`).
- **Formalized declarations**:
  - Obstruction theorem and concrete `Set` counterexample for literal typing:
    `Papers.arxiv_2306_09074.toposPropertyLiteral_dom_eq_cod`,
    `Papers.arxiv_2306_09074.exists_monic_not_toposPropertyLiteral`
  - Repaired class, theorem, and concrete model:
    `Papers.arxiv_2306_09074.FreeTopos`,
    `Papers.arxiv_2306_09074.FreeTopos.isEqualizer_of_isMonic`,
    `Papers.arxiv_2306_09074.instFreeToposSet`

---

### 3. Definition 9, Items (2), (4), and (5) (`def:left_cs_isa`, `paper.tex:307, 309, 310`, `arXiv:2306.09074v2`)

- **Location**: Section 4.2, Definition 9 (`def:left_cs_isa`, `paper.tex:302-312`).
- **Printed formulas**:
  - Items (2) and (4) (`paper.tex:307, 309`):
    $$(g : B \to A \multimap C) \land (\mathcal{C}.\mathit{IdEx}\, A) \land (\mathcal{C}.\mathit{IdEx}\, B) \longrightarrow \Psi(A, C, g) : A \otimes B \to C$$
  - Item (5) (`paper.tex:310`):
    $$\Phi(\mathrm{dom}\, x, \mathrm{dom}\, y, z \cdot (f \cdot (x \otimes y))) \simeq (z \multimap y) \cdot (\Phi(A, B, f) \cdot y)$$
- **Note**:
  1. In item (5) (`paper.tex:310`), for $f : A \otimes B \to C$, $x : A' \to A$, $y : B' \to B$, and $z : C \to C'$, the morphism $\Phi(A, B, f) \cdot y$ has type $B' \to (A \multimap C)$, whereas the printed factor $z \multimap y$ has type $(C' \multimap B') \to (C \multimap B)$. Consequently, the literal composite $(z \multimap y) \cdot (\Phi(A, B, f) \cdot y)$ is undefined (does not exist) whenever $C' \multimap B' \neq A \multimap C$ (witnessed in the concrete Boolean algebra SMCC `FreeMor Bool` by `exists_literal_def9_5_counterexample`). The intended contravariant-covariant internal-hom factor is $x \multimap z : (A \multimap C) \to (A' \multimap C')$.
  2. In items (2) and (4) (`paper.tex:307, 309`), the object guards repeat $(\mathcal{C}.\mathit{IdEx}\, A) \land (\mathcal{C}.\mathit{IdEx}\, B)$ from item (1) (where $\mathit{IdEx}\, B$ is already redundant with $g : B \to A \multimap C$ since $\mathrm{dom}\, g = B$) while omitting $\mathcal{C}.\mathit{IdEx}\, C$ for the second object argument $C$ of $\Psi(A, C, g)$ (cf. `paper.tex:298-300`). Since $\Psi(A, C, g) : A \otimes B \to C$ implies $\mathit{IdEx}\, C$, the guard $\mathit{IdEx}\, C$ is necessary whenever $A \multimap C$ can be an identity morphism for a non-identity $C$ (witnessed in `FreeMor Bool` by `exists_literal_def9_2_counterexample` with $A = \bot$ and $C$ the non-identity morphism $\bot \le \top$).
- **Formalization**:
  Replace $(z \multimap y)$ by $(x \multimap z)$ in item (5) and include $\mathcal{C}.\mathit{IdEx}\, C$ in items (2) and (4). Under this repair, $\Psi$ satisfies naturality (`paper.tex:313`), Definition 9 entails Definition 10 (`paper.tex:329`), every SMCC carries a right closed structure (`paper.tex:351`), and Propositions 1 and 2 (`paper.tex:369-381`) hold.
- **Formalized declarations**:
  - Obstruction theorems and concrete `FreeMor Bool` counterexamples:
    `Papers.arxiv_2306_09074.not_exists_literal_def9_rhs_of_ne`,
    `Papers.arxiv_2306_09074.not_isHom_psi_of_not_idEx`,
    `Papers.arxiv_2306_09074.exists_literal_def9_2_counterexample`,
    `Papers.arxiv_2306_09074.exists_literal_def9_5_counterexample`
  - Repaired class, downstream theorems, and concrete model:
    `Papers.arxiv_2306_09074.FreeLeftClosedMonoidal`,
    `Papers.arxiv_2306_09074.FreeLeftClosedMonoidal.psi_naturality`,
    `Papers.arxiv_2306_09074.FreeLeftClosedMonoidal.toFreeLeftClosedEval`,
    `Papers.arxiv_2306_09074.instFreeLeftClosedMonoidalBooleanAlgebra`

---

### 4. Proposition 2 Heading vs. Body (`prop:double_neg_as_nat_is`, `paper.tex:378-381`, `arXiv:2306.09074v2`)

- **Location**: Section 4.3, Proposition 2 (`prop:double_neg_as_nat_is`, `paper.tex:378-381`).
- **Note**:
  The bracketed environment title of Proposition 2 (`paper.tex:378`) reads `[Double Negation as a Natural Isomorphism]`, whereas the statement body (`paper.tex:380`) asserts that in every SMCC the constructed morphism $\delta_A : A \to (A \multimap \bot) \multimap \bot$ is a *natural transformation* (with no inline LaTeX proof in the preprint). In a general SMCC (corresponding to intuitionistic multiplicative linear logic), $\delta_A$ is a natural transformation (`SymmetricMonClosedCat.deltaNatTrans2`, `mathlibDeltaNatTrans`) and need not be an isomorphism — directly demonstrated on `mathlibDeltaNatTrans` in `Type` with `⊥ = Empty` (`not_isIso_mathlibDeltaNatTrans_empty_bool`, `not_isIso_mathlibDeltaNatTrans_empty`, `not_bijective_setDoubleNeg_empty_bool`) — whereas in Boolean algebra poset SMCCs it upgrades to a natural isomorphism (`booleanAlgebraDeltaInvNatTrans`).

## Source & Attribution

- **Title**: *Category Theory in Isabelle/HOL as a Basis for Meta-logical Investigation*
- **Authors / Creators**: Jonas Bayer, Aleksey Gonus, Christoph Benzmüller, and Dana S. Scott (attribution to the original authors)
- **Copyright**: Copyright © 2023 The Author(s) (Jonas Bayer, Aleksey Gonus, Christoph Benzmüller, Dana S. Scott)
- **Source URI**: https://arxiv.org/abs/2306.09074 (`arXiv:2306.09074v2`); published in *Intelligent Computer Mathematics (CICM 2023)*, LNCS vol. 14101, pp. 69–83, DOI: https://doi.org/10.1007/978-3-031-42753-4_5
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed under CC BY 4.0 without warranties or representations of any kind as described in Section 5 of the CC BY 4.0 legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Adaptation / Modification Notice**: This directory and `Papers/arxiv_2306_09074/` constitute an AI-generated adaptation (Lean 4 formalization and accompanying documentation) derived from the `arXiv:2306.09074v2` preprint. Mathematical definitions, figures, propositions, and proofs have been translated into Lean 4 and bridged to `Mathlib`.
- **Non-endorsement**: Nothing in this adaptation implies that the original authors or licensors endorse this formalization or any use made of the work.

---

## Module Map

- `Papers/arxiv_2306_09074/`: Umbrella module exporting the entire formalization.
- `Papers/arxiv-2306.09074/FreeLogicCategory.lean`:
  - Section 2.1, Definition 1 (`def:equalities`, `paper.tex:133-141`): Existing Identity (`exEq`, `≃`), Kleene Equality (`klEq`, `≅`), Directed Equality (`dirEq`, `≥`), equivalence relation properties, and characterizations (`klEq_iff_dirEq_and_dirEq`, `exEq_iff_klEq_and_exists`).
  - Section 2.2 (`paper.tex:149-151`): One-sorted category axioms (`FreeCategory`), existing identities (`FreeCategory.IdEx`, `FreeCategory.Id`), morphism typing (`FreeCategory.IsHom`), isomorphisms (`FreeCategory.IsIsoMor`), and bidirectional `Mathlib` bridges (`FreeMor`, `FreeObj`) together with `SetFreeCategory`, `CatFreeCategory`, and `PosetFreeCategory` (`paper.tex:205`).
- `Papers/arxiv-2306.09074/FreeFunctorNatTrans.lean`:
  - Section 2.2, Definition 2 (`def:func`, `paper.tex:155-163`): One-sorted functors (`FreeFunctor`), identity and composition (`FreeFunctor.id`, `FreeFunctor.comp`), and bidirectional equivalence with `CategoryTheory.Functor` (`FreeFunctor.toCatFunctor`, `FreeFunctor.ofCatFunctor`).
  - Section 2.2, Definitions 3 & 4 (`def:nat1`, `def:nat2`, `paper.tex:168-188`): Both definitions of natural transformations in free logic (`FreeNatTrans1Literal`, `FreeNatTrans1`, `FreeNatTrans2`), obstruction theorems and concrete counterexample (`freeNatTrans1Literal_cod_eq`, `not_nonempty_freeNatTrans1Literal_of_ne`, `exists_freeNatTrans2_not_literal`), bidirectional conversion via $\eta(x) = G(x) \cdot \eta(\mathrm{dom}\, x)$ (`FreeNatTrans2.toFreeNatTrans1`, `FreeNatTrans2.ofFreeNatTrans1`), and natural isomorphisms (`FreeInvNatTrans`, `FreeInvNatTrans.toCatNatIso`).
- `Papers/arxiv-2306.09074/ElementaryTopos.lean`:
  - Section 3 & Figure 1 (`fig:pullback`, `paper.tex:193-203`): Elementary categorical predicates (`isCorner`, `isPullback`, `isPullbackDiagram`, `isInitial`, `isTerminal`, `isMonic`, `isEpic`, `isEqualizer`, `isBinaryProduct`, `isBinaryCoproduct`) and relations (`isCorner_of_isPullback`, `isPullback_symm`, `isMonic_of_isEqualizer`, `isMonic_of_isPullback`).
  - Section 3 (`paper.tex:207-208`): Validation theorems that in a lattice poset category, binary products correspond to meets and binary coproducts correspond to joins (`lattice_hasBinaryProducts`, `lattice_hasBinaryCoproducts`, `posetFreeCategory_isBinaryProduct_inf`, `posetFreeCategory_isBinaryCoproduct_sup`).
  - Section 3 & Figure 2 (`fig:topos`, `paper.tex:209-220`): Cartesian categories, exponentials, cartesian closed categories, and elementary topoi (`FreeCartesianCategory`, `FreeCartesianClosedCategory`, `FreeTopos`), literal typing obstruction (`toposPropertyLiteral_dom_eq_cod`), the theorem that in a topos all monomorphisms are equalizers (`FreeTopos.isEqualizer_of_isMonic`, `topos_regularMono_of_mono`, `topos_exists_equalizer_fork_of_mono`), and the counterexample in arbitrary categories (`bool_homOfLE_mono_not_isRegularMono`, `exists_mono_not_isRegularMono`, `exists_freeCategory_isMonic_not_isEqualizer`).
- `Papers/arxiv-2306.09074/MonoidalClosed.lean`:
  - Section 4.2, Definitions 5–7 (`def:mc`, `def:braid_mc`, `def:sym_mc`, `paper.tex:245-276`): Monoidal, braided monoidal, and symmetric monoidal categories in free logic (`FreeMonoidalCategory`, `FreeBraidedMonoidalCategory`, `FreeSymmetricMonoidalCategory`).
  - Section 4.2, Definitions 8–10 (`def:left_cs`, `def:left_cs_isa`, `def:left_cs_isa2`, `paper.tex:282-329`): Left closed monoidal categories (`FreeLeftClosedHomBijection`, `FreeLeftClosedMonoidal`, `FreeLeftClosedEval`), literal obstruction theorems (`not_isHom_psi_of_not_idEx`, `not_exists_literal_def9_rhs_of_ne`), naturality of $\Psi$ (`FreeLeftClosedMonoidal.psi_naturality`), and the theorem that Definition 9 entails Definition 10 (`FreeLeftClosedMonoidal.toFreeLeftClosedEval`, `mathlib_monoidalClosed_eval_universal`).
- `Papers/arxiv-2306.09074/IMLLDoubleNegation.lean`:
  - Section 4.2, Definition 11 & Figure 3 (`def:smcc`, `fig:smcc`, `paper.tex:329, 346-359`): Symmetric monoidal closed categories (`FreeSMCC`, `SymmetricMonClosedCat`) and the theorem that any SMCC carries a right closed structure (`FreeRightClosedMonoidal`, `FreeSMCC.toFreeRightClosedMonoidal`, `mathlibRightClosedHomEquiv`).
  - Section 4.3, Propositions 1 & 2 (`prop:double_neg_in_smcc`, `prop:double_neg_as_nat_is`, `paper.tex:366-381`): Existence and naturality of the IMLL double-negation morphism $\delta_A : A \to (A \multimap \bot) \multimap \bot$ in any SMCC (`SymmetricMonClosedCat.delta`, `SymmetricMonClosedCat.prop_double_neg_in_smcc`, `SymmetricMonClosedCat.delta_naturality`, `SymmetricMonClosedCat.deltaNatTrans2`, `SymmetricMonClosedCat.deltaNatTrans1`, `mathlibDelta`, `prop_double_neg_in_smcc_mathlib`, `mathlibDelta_naturality`, `mathlibDeltaNatTrans`, `not_isIso_mathlibDeltaNatTrans_empty_bool`, `not_isIso_mathlibDeltaNatTrans_empty`, `not_bijective_setDoubleNeg_empty_bool`).
- `Papers/arxiv-2306.09074/SetToposModel.lean`:
  - Concrete elementary topos model on the one-sorted category of sets `FreeMor (Type u)` (`instFreeCartesianCategorySet`, `instFreeCartesianClosedCategorySet`, `instFreeToposSet`), concrete Figure 2 literal typing counterexample (`exists_monic_not_toposPropertyLiteral`), and identity natural isomorphisms (`FreeNatTrans2.id`, `FreeInvNatTrans.refl`).
- `Papers/arxiv-2306.09074/BooleanAlgebraSMCCModel.lean`:
  - Concrete SMCC model on the one-sorted poset category `FreeMor P` of any Boolean algebra `P` (`instFreeMonoidalCategoryBooleanAlgebra`, `instFreeBraidedMonoidalCategoryBooleanAlgebra`, `instFreeSymmetricMonoidalCategoryBooleanAlgebra`, `instFreeLeftClosedMonoidalBooleanAlgebra`, `instFreeSMCCBooleanAlgebra`, `instSymmetricMonClosedCatBooleanAlgebra`), concrete Definition 9 literal counterexamples (`exists_literal_def9_2_counterexample`, `exists_literal_def9_5_counterexample`), and the theorem that in a Boolean algebra SMCC, $\delta_A$ upgrades to a natural isomorphism (`booleanAlgebraDeltaInvNatTrans`).

---

## Fidelity Table

| Source Item | Location | Lean Declaration | Module | Status | Carriers | Notes |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| Definition 1 (Equalities with existence: $\simeq, \cong, \geq$) | `paper.tex:133-141` (`def:equalities`) | `Papers.arxiv_2306_09074.exEq`, `klEq`, `dirEq`, `klEq_equivalence`, `klEq_iff_dirEq_and_dirEq`, `exEq_iff_klEq_and_exists` | `FreeLogicCategory.lean` | Proved | `α → Prop` | Full equivalence and inter-definability API |
| Section 2.2 Category axioms & `IdEx` / `Id` | `paper.tex:149-151` | `Papers.arxiv_2306_09074.FreeCategory`, `FreeCategory.IdEx`, `FreeCategory.Id`, `FreeCategory.IsHom`, `FreeMor.instFreeCategory`, `FreeObj.instCategory` | `FreeLogicCategory.lean` | Proved | `FreeCategory`, `CategoryTheory.Category` | Bidirectional bridge between one-sorted `FreeCategory` and `Mathlib` `Category` |
| Definition 2 (Functor) | `paper.tex:155-163` (`def:func`) | `Papers.arxiv_2306_09074.FreeFunctor`, `FreeFunctor.toCatFunctor`, `FreeFunctor.ofCatFunctor` | `FreeFunctorNatTrans.lean` | Proved | `FreeFunctor`, `CategoryTheory.Functor` | Bidirectional bridge with `Mathlib` functors |
| Definition 3 (Natural Transformation, 1st version) | `paper.tex:168-179` (`def:nat1`) | `Papers.arxiv_2306_09074.FreeNatTrans1Literal`, `freeNatTrans1Literal_cod_eq`, `not_nonempty_freeNatTrans1Literal_of_ne`, `exists_freeNatTrans2_not_literal`, `FreeNatTrans1` | `FreeFunctorNatTrans.lean` | Proved (repaired) | `FreeFunctor`, `FreeMor Bool` | Literal obstruction + concrete counterexample + repaired codomain guard; see `## Formalization Notes` §1 |
| Definition 4 (Natural Transformation, 2nd version) & equivalence with Def. 3 & `NatIso` | `paper.tex:183-188` (`def:nat2`) | `Papers.arxiv_2306_09074.FreeNatTrans2`, `FreeNatTrans2.toFreeNatTrans1`, `FreeNatTrans2.ofFreeNatTrans1`, `FreeNatTrans2.toCatNatTrans`, `FreeInvNatTrans`, `FreeInvNatTrans.toCatNatIso` | `FreeFunctorNatTrans.lean` | Proved | `FreeNatTrans2`, `CategoryTheory.NatTrans`, `CategoryTheory.NatIso` | Extension formula $\eta(x) = G(x) \cdot \eta(\mathrm{dom}\, x)$ verified in both directions |
| Section 3 & Figure 1 (Pullbacks and elementary categorical notions) | `paper.tex:193-203` (`fig:pullback`) | `Papers.arxiv_2306_09074.FreeCategory.isCorner`, `isPullback`, `isPullbackDiagram`, `isInitial`, `isTerminal`, `isMonic`, `isEpic`, `isEqualizer`, `isBinaryProduct`, `isBinaryCoproduct`, `isCorner_of_isPullback`, `isPullback_symm`, `isMonic_of_isEqualizer`, `isMonic_of_isPullback` | `ElementaryTopos.lean` | Proved | `FreeCategory` | Exact translation of Figure 1 (`pullback.png`) |
| Section 3 Basic categories (`Set`, `Cat`, `Poset`) | `paper.tex:205` | `Papers.arxiv_2306_09074.SetFreeCategory`, `CatFreeCategory`, `PosetFreeCategory` | `FreeLogicCategory.lean` | Proved | `Type u`, `CategoryTheory.Cat`, `PartialOrder P` | Instantiated via `FreeMor` |
| Section 3 Lattice poset validation (products = meets, coproducts = joins) | `paper.tex:207-208` | `Papers.arxiv_2306_09074.lattice_hasBinaryProducts`, `lattice_hasBinaryCoproducts`, `posetFreeCategory_isBinaryProduct_inf`, `posetFreeCategory_isBinaryCoproduct_sup` | `ElementaryTopos.lean` | Proved | `Lattice P`, `CategoryTheory.Limits.HasBinaryProducts`, `HasBinaryCoproducts`, `FreeMor P` | Proved both in `Mathlib` `Limits` and one-sorted `FreeMor P` |
| Section 3 & Figure 2 (Cartesian closed category and elementary topos) | `paper.tex:209-218` (`fig:topos`) | `Papers.arxiv_2306_09074.FreeCartesianCategory`, `FreeCartesianClosedCategory`, `FreeTopos`, `toposPropertyLiteral_dom_eq_cod`, `exists_monic_not_toposPropertyLiteral`, `instFreeCartesianCategorySet`, `instFreeCartesianClosedCategorySet`, `instFreeToposSet` | `ElementaryTopos.lean`, `SetToposModel.lean` | Proved (repaired) | `FreeTopos`, `FreeMor (Type u)` | Literal obstruction + concrete `Set` counterexample + repaired $\chi : \mathrm{cod}\, s \to \Omega$ + concrete `Set` topos model; see `## Formalization Notes` §2 |
| Section 3 Topos theorem: all monomorphisms are equalizers (and counterexample in arbitrary categories) | `paper.tex:220` | `Papers.arxiv_2306_09074.FreeTopos.isEqualizer_of_isMonic`, `topos_regularMono_of_mono`, `topos_exists_equalizer_fork_of_mono`, `bool_homOfLE_mono_not_isRegularMono`, `exists_mono_not_isRegularMono`, `exists_freeCategory_isMonic_not_isEqualizer` | `ElementaryTopos.lean` | Proved | `FreeTopos`, `CategoryTheory.HasSubobjectClassifier`, `RegularMono`, `Bool` | Both positive theorem and negative counterexample proved in `FreeCategory` and `Mathlib` |
| Definition 5 (Monoidal Category) | `paper.tex:245-258` (`def:mc`) | `Papers.arxiv_2306_09074.FreeMonoidalCategory`, `instFreeMonoidalCategoryBooleanAlgebra` | `MonoidalClosed.lean`, `BooleanAlgebraSMCCModel.lean` | Proved | `FreeMonoidalCategory`, `BooleanAlgebra P` | Includes associator/unitor inverses, naturality, triangle, and pentagon identities |
| Definition 6 (Braided Monoidal Category) | `paper.tex:262-271` (`def:braid_mc`) | `Papers.arxiv_2306_09074.FreeBraidedMonoidalCategory`, `instFreeBraidedMonoidalCategoryBooleanAlgebra` | `MonoidalClosed.lean`, `BooleanAlgebraSMCCModel.lean` | Proved | `FreeBraidedMonoidalCategory`, `BooleanAlgebra P` | Includes both hexagonal axioms |
| Definition 7 (Symmetric Monoidal Category) | `paper.tex:273-276` (`def:sym_mc`) | `Papers.arxiv_2306_09074.FreeSymmetricMonoidalCategory`, `FreeSymmetricMonoidalCategory.braid_comp_braid`, `instFreeSymmetricMonoidalCategoryBooleanAlgebra` | `MonoidalClosed.lean`, `BooleanAlgebraSMCCModel.lean` | Proved | `FreeSymmetricMonoidalCategory`, `BooleanAlgebra P` | Symmetry $\gamma_{A,B} \simeq \gamma^{-1}_{B,A}$ and involutivity |
| Definition 8 (Left Closed Monoidal Category via Hom bijection) | `paper.tex:282-289` (`def:left_cs`) | `Papers.arxiv_2306_09074.FreeLeftClosedHomBijection`, `FreeLeftClosedMonoidal.toFreeLeftClosedHomBijection` | `MonoidalClosed.lean` | Proved | `FreeLeftClosedHomBijection` | Includes naturality `homEquiv_naturality`; induced from Definition 9 |
| Definition 9 (Left Closed Monoidal Category in Isabelle/HOL) & Naturality of $\Psi$ | `paper.tex:302-313` (`def:left_cs_isa`) | `Papers.arxiv_2306_09074.FreeLeftClosedMonoidal`, `not_isHom_psi_of_not_idEx`, `not_exists_literal_def9_rhs_of_ne`, `exists_literal_def9_2_counterexample`, `exists_literal_def9_5_counterexample`, `FreeLeftClosedMonoidal.psi_naturality`, `instFreeLeftClosedMonoidalBooleanAlgebra` | `MonoidalClosed.lean`, `BooleanAlgebraSMCCModel.lean` | Proved (repaired) | `FreeLeftClosedMonoidal`, `BooleanAlgebra P` | Literal obstructions + concrete `FreeMor Bool` counterexamples + repaired $(x \multimap z)$ naturality + $\Psi$ naturality theorem; see `## Formalization Notes` §3 |
| Definition 10 (Left Closed Structure via `eval`) & Entailment from Def. 9 | `paper.tex:320-329` (`def:left_cs_isa2`) | `Papers.arxiv_2306_09074.FreeLeftClosedEval`, `FreeLeftClosedMonoidal.evalMor`, `FreeLeftClosedMonoidal.toFreeLeftClosedEval`, `mathlib_monoidalClosed_eval_universal` | `MonoidalClosed.lean` | Proved | `FreeLeftClosedMonoidal`, `CategoryTheory.MonoidalClosed` | Proved in both `FreeLeftClosedMonoidal` and `Mathlib` `MonoidalClosed` |
| Definition 11, Figure 3 & Right Closed Structure in any SMCC | `paper.tex:329, 346-359` (`def:smcc`, `fig:smcc`) | `Papers.arxiv_2306_09074.FreeSMCC`, `SymmetricMonClosedCat`, `FreeRightClosedMonoidal`, `FreeSMCC.toFreeRightClosedMonoidal`, `mathlibRightClosedHomEquiv`, `instFreeSMCCBooleanAlgebra`, `instSymmetricMonClosedCatBooleanAlgebra` | `IMLLDoubleNegation.lean`, `BooleanAlgebraSMCCModel.lean` | Proved | `FreeSMCC`, `CategoryTheory.SymmetricCategory`, `MonoidalClosed`, `BooleanAlgebra P` | $\Phi_r(f) = \Phi(f \cdot \gamma_{A,B})$ and $\Psi_r(g) = \Psi(g) \cdot \gamma_{B,A}$ |
| Proposition 1 (Double Negation in an SMCC: $\delta_A : A \to (A \multimap \bot) \multimap \bot$) | `paper.tex:369-372` (`prop:double_neg_in_smcc`) | `Papers.arxiv_2306_09074.SymmetricMonClosedCat.delta`, `SymmetricMonClosedCat.delta_isHom`, `SymmetricMonClosedCat.prop_double_neg_in_smcc`, `mathlibDelta`, `prop_double_neg_in_smcc_mathlib` | `IMLLDoubleNegation.lean` | Proved | `SymmetricMonClosedCat`, `CategoryTheory.SymmetricCategory`, `MonoidalClosed` | Proved via $\delta_A = \Phi(\mathrm{eval}_{A,\bot} \cdot \gamma_{A \multimap \bot, A})$ |
| Proposition 2 (Double Negation as a Natural Transformation) | `paper.tex:378-381` (`prop:double_neg_as_nat_is`) | `Papers.arxiv_2306_09074.SymmetricMonClosedCat.delta_naturality`, `SymmetricMonClosedCat.doubleNegFreeFunctor`, `SymmetricMonClosedCat.deltaNatTrans2`, `SymmetricMonClosedCat.deltaNatTrans1`, `mathlibDoubleNegFunctor`, `mathlibDelta_naturality`, `mathlibDeltaNatTrans`, `not_isIso_mathlibDeltaNatTrans_empty_bool`, `not_isIso_mathlibDeltaNatTrans_empty`, `not_bijective_setDoubleNeg_empty_bool`, `booleanAlgebraDeltaInvNatTrans` | `IMLLDoubleNegation.lean`, `BooleanAlgebraSMCCModel.lean` | Proved | `SymmetricMonClosedCat`, `CategoryTheory.NatTrans`, `BooleanAlgebra P` | Proved in both `SymmetricMonClosedCat` and `Mathlib`; sharpness on `mathlibDeltaNatTrans`; see `## Formalization Notes` §4 |

## Related formalizations

- **Companion Isabelle/AFP formalization (Jonas Bayer, Aleksey Gonus, Christoph Benzmüller et al.)** ([https://github.com/HaskDev0/Linear-Logic-Cat-semantics](https://github.com/HaskDev0/Linear-Logic-Cat-semantics)) — Original Isabelle/AFP formalization referenced in arXiv:2306.09074; this Lean 4 package is an independent AI-generated formalization from the paper.
