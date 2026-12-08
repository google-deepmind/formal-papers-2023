# Categorical Proof-Theoretic Semantics

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of David Pym, Eike Ritter, and Edmund Robinson, *Categorical Proof-Theoretic Semantics* (`arXiv:2302.09031v2`, `sn-cpts.tex`), all inside `namespace Papers.arxiv_2302_09031` and proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record verified mathematical discrepancies in David Pym, Eike Ritter, and Edmund Robinson, *Categorical Proof-Theoretic Semantics* (`arXiv:2302.09031v2`, `sn-cpts.tex`) identified while formalizing the paper under its standing assumptions, together with the Lean 4 counterexamples and amended statements proved in `Papers/arxiv_2302_09031/`.

1. **Definition 2, clause `(Inf)` (`sn-cpts.tex` L509–512)**
   - **Compiled statement**: For $\Theta \neq \emptyset$, $\Theta \Vdash_{\mathcal{B}} \phi$ holds iff for every $\mathcal{C} \supseteq \mathcal{B}$, if $\Vdash_{\mathcal{C}} \theta$ for every $\theta \in \Theta$, then $\Vdash_{\mathcal{B}} \phi$.
   - **Note**: Concluding $\Vdash_{\mathcal{B}} \phi$ instead of $\Vdash_{\mathcal{C}} \phi$ fails even for reflexivity $\{p\} \Vdash_{\emptyset} p$. Taking $\mathcal{B} = \emptyset$, $\Theta = \{\mathtt{var}\,0\}$, and $\mathcal{C} = \{\Rightarrow 0\}$ satisfies $\Vdash_{\mathcal{C}} \mathtt{var}\,0$ while $\not\Vdash_{\emptyset} \mathtt{var}\,0$.
   - **Counterexample & repair (`BaseExtension.lean`)**: `LiteralBConseq`, `not_literalBConseq_empty_var_self`, and repaired `BConseq` (`bConseq_self`).

2. **Definition 7, rule $\supset\mathrm{E}$ (`sn-cpts.tex` L575)**
   - **Compiled statement**: Lists $\supset\mathrm{E}$ as $(\phi \supset \psi)^\flat, (\Rightarrow \phi^\flat) \Rightarrow \psi^\psi$.
   - **Note**: The conclusion atom is printed as $\psi^\psi$ rather than $\psi^\flat$, and the first premise omits the empty premise prefix $\Rightarrow$ (intended rule: $(\Rightarrow (\phi \supset \psi)^\flat), (\Rightarrow \phi^\flat) \Rightarrow \psi^\flat$, matching the $\supset\mathrm{E}$ rule in Figure 1 (`sn-cpts.tex` L540) and Theorem 5.1 of Sandqvist [2015], cited on L1039–1042 and L1820). Without the repaired $\supset\mathrm{E}$ rule, flattening validity of $(\mathtt{var}\,0 \supset \mathtt{var}\,1)^\flat$ does not imply validity of $\mathtt{var}\,0 \supset \mathtt{var}\,1$.
   - **Counterexample & repair (`BaseExtension.lean`)**: `not_bValid_imp_elim_without_impE_rule` and `IsBaseNRule.impE` (`bValid_iff_bValid_flat_of_baseN_subset`).

3. **Theorem 5 (`sn-cpts.tex` L552–554) and Theorem 36 (`sn-cpts.tex` L1812–1814)**
   - **Compiled statements**: Both state unconditionally that $\Gamma \Vdash \phi$ (resp. $\Gamma \models \phi$) implies $\Gamma \vdash \phi$ in NJ, and Definition 6 (`sn-cpts.tex` L560–564) assumes the flattening atoms $\delta^\flat$ can always be chosen outside $\Delta$.
   - **Note**: Over an infinite atom carrier, $\Gamma$ must be finite (`Γ.Finite`), since NJ derivations use only finitely many hypotheses; over a finite atom carrier (e.g. `PUnit`), completeness fails even for a singleton context $\{\mathtt{var}\,()\} \Vdash \bot$.
   - **Counterexamples & repair (`BaseExtension.lean`, `LogicalMetatheory.lean`)**: `valid_range_var_bot` / `not_njProvable_range_var_bot`, `valid_singleton_var_bot_punit` / `not_njProvable_singleton_var_bot_punit`, `catValid_not_njProvable_infinite_ctx`, `catValid_not_njProvable_finite_atoms`, and repaired completeness theorems `njProvable_of_valid` and `njProvable_of_catValid`.

4. **Lemmas 14, 15, and 16 (`sn-cpts.tex` L859–1109)**
   - **Compiled statements**:
     - Lines 859–861 assume without loss of generality that the flattening atoms in $\mathcal{N}_{\Delta^\flat}$ avoid the atoms of $\mathcal{B}$; however, Lemmas 15 and 16 state their conclusions for an arbitrary base $\mathcal{B}$ (and `sn-cpts.tex` L473 permits countable bases $\mathcal{B}$), which can already mention all atoms of a countable atom set.
     - Line 1020–1021 in the $\bot$/$\vee\mathrm{E}$ proof of Lemma 14 omits the $\bot$-rule case of $\mathcal{N}_{\Delta^\flat}$ and writes $\mathop{Cur}(\mu^\phi)$ and $\mathop{Cur}(\mu^\psi)$ where $\mu^{\psi_1}$ and $\mu^{\psi_2}$ were bound on L1006–1011.
     - Lemma 16 (`L1065–1109`) assumes finite hypothesis contexts $\Gamma$ (`hΓ : Γ.Finite`) and infinite spare-atom complement `(baseAtoms B)ᶜ.Infinite`.
   - **Counterexamples & repair (`AlgebraicEquivalence.lean`)**: `not_algSoundInd_without_disjoint` (if flattening atoms are not disjoint from `baseAtoms B`, `algSoundIndList` fails), `exists_countable_base_no_disjoint_flattening` (a countable base on `ℕ` using every atom admits no base-disjoint flattening), `catBValid_empty_singleton_var_self`, and repaired `IsBaseDisjointFlattening` (`Infinite ↑(baseAtoms B)ᶜ` / `(baseAtoms B)ᶜ.Infinite`), `algSoundIndList`, `catBValid_of_bConseq`, and `bConseq_of_catBValid`.

5. **Validity-based semantics, Lemma 29(4) (`sn-cpts.tex` L1443)**
   - **Compiled statement**: States $\vsem{\phi} w = \{*\}$ iff $w \Vdash \phi$ in the sense of Sandqvist (Definition 2), where $w = (\mathcal{B}, (X : P))$ is an object of $\mathcal{W}$.
   - **Note**: Worlds $w = (\mathcal{B}, P)$ in $\mathcal{W}$ carry a non-empty atomic context $P$ as well as a base $\mathcal{B}$. At $w = (\emptyset, [p])$, $\vsem{p} w = \{*\}$ whereas $\not\Vdash_{\emptyset} p$. Moreover, the implication clause Lemma 29(3) (`L1442`) requires infinite spare flattening atoms `(baseAtoms w.base)ᶜ.Infinite`.
   - **Counterexample & repair (`SublocaleSheaves.lean`)**: `vsem_var_singleton_ctx_eq_univ_and_not_bValid`, empty-context equivalence `vsem_empty_ctx_eq_univ_iff_bValid`, and general world equivalence `vsem_obj_eq_univ_iff_bConseq`.

6. **Lemma 35 (`sn-cpts.tex` L1757–1810)**
   - **Compiled statement**: Defines $\mathcal{W}' = \mathcal{W}_{\mathcal{B}, (Y:Q)}$ for a fixed context $Q$ (`L1763`) and proves natural transformations between $\semwp{\phi}$ and $\semwp{\phi^\flat}$, treating $(\semwp{-})$ as a closed cartesian presheaf interpretation (`L1783–1790`), omitting the $\bot$ case, and on `L1806` applying the induction hypothesis to $\phi_1 \supset p$ and $\phi_2 \supset p$ for arbitrary atoms $p$ outside finite $\Delta$.
   - **Note**: $\mathcal{W}_{\mathcal{B}, (Y:Q)}$ is not upward-closed under incoming context-extending arrows in $\mathcal{W}$, so the restricted functor $\sem{\phi_1 \supset \phi_2}^{\mathcal{W}_{\mathcal{B}, (Y:Q)}}$ is not isomorphic to the intrinsic exponential $\sem{\phi_1}^{\mathcal{W}_{\mathcal{B}, (Y:Q)}} \Rightarrow \sem{\phi_2}^{\mathcal{W}_{\mathcal{B}, (Y:Q)}}$ in $[\mathcal{W}_{\mathcal{B}, (Y:Q)}^{\mathrm{op}}, \mathbf{Set}]$ (at empty base and empty context, `semRestrictImpIso` even breaks inhabitation of identity endomorphisms vs. duplicating trees). Furthermore, the $\vee\mathrm{E}$ step cannot reduce $\phi_1 \supset p$ to $\Delta$ since $p$ ranges over all atoms.
   - **Counterexamples & repair (`LogicalMetatheory.lean`)**: `not_isUpwardClosedWorldProp_extWorldCtxProp`, `isEmpty_semRestrict_imp_iso_functorHom_extWorldCtx`, and repaired construction `flatteningNatTransExtPair` proved first over upward-closed $\mathcal{W}_{\mathcal{B}}$ (handling $\bot$ and using the $\vee\mathrm{E}$ rule `IsBaseNRule.orE` directly) and restricted via `extWorldCtxInclusion` to `semToFlatCtx` and `flatToSemCtx`.

7. **Theorem 37 (`sn-cpts.tex` L1886–1939)**
   - **Compiled proof construction**: In proving existence of a natural transformation $\sem{p \supset (q \vee r)} \to \sem{(p \supset q) \vee (p \supset r)}$ (`L1906–1936`), evaluates $\eta$ on the base extension $\mathcal{C} = \mathcal{B} \cup \{\Rightarrow p\}$ rather than context extension $(\mathcal{B}, (p, P))$.
   - **Note**: Defining the component at $(\mathcal{B}, P)$ by adding $\Rightarrow p$ to $\mathcal{B}$ fails naturality along morphisms $(\mathcal{B}', P) \to (\mathcal{B}, P)$ whenever $\mathcal{B}'$ already contains $\Rightarrow p$ while $\mathcal{B}$ does not: on the $\mathcal{B}$-side the $\vee$-elimination replaces $\Rightarrow p$ (not present in $\mathcal{B}'$ in the naturality comparison), whereas on the $\mathcal{B}'$-side $\mathcal{C}' = \mathcal{B}'$ allows direct substitution of the variable hypothesis vs. keeping the base rule from $\mathcal{B}' \setminus \mathcal{B}$. Extending the context from $P$ to $(p, P)$ makes the evaluation naturally compatible with every arrow in $\mathcal{W}$.
   - **Counterexample & repair (`CoproductDisjunction.lean`)**: `not_natural_coprodAtomImpChainDisjMap_nil` and genuine natural transformation `coprodImpOrNatTrans` (`coprodCatValid_imp_or_distrib`).

## Source & Attribution

- **Title**: *Categorical Proof-Theoretic Semantics*
- **Author(s)**: David Pym, Eike Ritter, Edmund Robinson
- **Copyright**: Copyright © 2023 David Pym, Eike Ritter, Edmund Robinson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09031 (`arXiv:2302.09031v2`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable compiled definition, lemma, proposition, theorem, and corollary in `sn-cpts.tex` (Sections 2–6 and Appendix A) is proved unconditionally in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with **zero** extra axioms and **zero** `sorry`s.

Notes on explicit mathematical scope (documented in Lean docstrings and `## Formalization Notes`):

- Theorem 5, Lemmas 14–16, Proposition 17, and Theorem 36 carry the standing finiteness of hypothesis sets (`Γ.Finite`) and infinite spare-atoms hypotheses (`[Infinite A]` or `Infinite ↑(baseAtoms B)ᶜ`), together with sharp counterexamples when either condition is dropped.
- Section 1 (`Introduction`, `L184–450`), the concluding informal program-semantics analogy in Section 4 (`L1558–1591`), and the Acknowledgments (`L2001–2003`) are expository prose; uncompiled `%`-commented draft fragments in `sn-cpts.tex` are excluded.

## Reused Canonical Carriers

- Intuitionistic propositional syntax, Hilbert provability, and Kripke forcing: `IntFormula`, `IntProvable`, `IntFormula.Forces`, `IntFormula.eval`, `Order.ForkPoset` (`PaperLib.Logic.Intuitionistic.Lindenbaum`, `PaperLib.Logic.Intuitionistic.Kripke`).
- Presheaves and closed cartesian monoidal categories: `Cᵒᵖ ⥤ Type u`, `CartesianMonoidalCategory`, `MonoidalClosed`, `Functor.functorHom`, `Functor.HomObj`, `FunctorToTypes.functorHomEquiv`, `uliftYoneda`, `Limits.coprod`, `FunctorToTypes.binaryCoproductIso`, `ObjectProperty.FullSubcategory`.
- Subfunctors, sites, nuclei, sublocales, Lawvere–Tierney topologies, and sheaves: `CategoryTheory.Subfunctor`, `GrothendieckTopology.UniversalClosureOperator`, `Presheaf.LawvereTierney`, `Subfunctor.ClosedSubfunctor.orderIsoSubobjectSheaf`, `Nucleus`, `Sublocale`, `Presieve.IsSheaf`, `Sheaf`.

## Module Map

| Module | Compiled Source Scope | Key Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2302_09031/](Papers/arxiv_2302_09031/) | Umbrella re-export (`arXiv:2302.09031v2`) | Public imports of all 8 leaf modules |
| [BaseExtension.lean](Papers/arxiv_2302_09031/BaseExtension.lean) | Sec. 2 (`L452–589`), Fig. 1, Sec. 3 (`L659–690`) | `BaseRule`, `Base`, `BaseDeriv`, `BValid`, `BConseq`, `Valid`, `NJDeriv`, `FlatteningData`, `baseN`, `bValid_iff_bValid_flat_of_baseN_subset`, `Valid.of_njProvable`, `njProvable_of_valid` |
| [ConsequenceRelations.lean](Papers/arxiv_2302_09031/ConsequenceRelations.lean) | Sec. 4 (`L1182–1261`), Appendix A (`L2232–2305`) | `KripkeOmega`, `terminalPresheaf`, `kripkeOmegaOrderIsoSubfunctorOne`, `IsFinitaryConseqRel`, `generatedFinitaryConseq_max`, `IsInfinitaryConseqRel`, `maxInfinitaryConseq_max` |
| [WorldCategory.lean](Papers/arxiv_2302_09031/WorldCategory.lean) | Sec. 3 (`L710–858`), Sec. 4 (`L1269–1300`) | `BaseCtx`, `BaseCtx.instCategory`, `presheafRightAdjointObjEquiv`, `deltaAtomsAdjunction`, `ExtWorldCat`, `ExtWorldCtxCat`, `semObj`, `CatValid`, `CatBValid` |
| [AlgebraicEquivalence.lean](Papers/arxiv_2302_09031/AlgebraicEquivalence.lean) | Sec. 3 (`L859–1118`) | `IsBaseDisjointFlattening`, `exists_flatteningData_disjoint`, `algSoundIndList`, `catBValid_of_bConseq`, `bConseq_of_catBValid`, `valid_iff_catValid` |
| [DisjunctionSupport.lean](Papers/arxiv_2302_09031/DisjunctionSupport.lean) | Sec. 4 (`L1329–1427`) | `sandqvistOrInl`, `sandqvistOrInr`, `SupportsDisjunction`, `supportsDisjunction_semObj`, `not_supportsDisjunction_initialPresheaf`, `presheafSoundSem`, `presheaf_soundness` |
| [SublocaleSheaves.lean](Papers/arxiv_2302_09031/SublocaleSheaves.lean) | Sec. 4 (`L1430–1556`) | `vsem`, `vsem_imp_obj_eq`, `vsem_obj_eq_univ_iff_bConseq`, `nucleusK`, `OmegaK`, `mem_omegaKEval_empty_ctx_iff_bValid`, `lawvereTierneyK`, `grothendieckTopologyK`, `subobjectTerminalSheafKOrderIsoOmegaK`, `not_isSheaf_grothendieckTopologyK_semAtom`, `twoAtomBases_distinct_proofs_and_no_common_proof` |
| [LogicalMetatheory.lean](Papers/arxiv_2302_09031/LogicalMetatheory.lean) | Sec. 5 (`L1594–1821`) | `njDerivSem`, `catValid_of_njProvable`, `flatteningNatTransExtPair`, `semToFlatCtx`, `flatToSemCtx`, `njProvable_of_catValid`, `catValid_iff_njProvable` |
| [CoproductDisjunction.lean](Papers/arxiv_2302_09031/CoproductDisjunction.lean) | Sec. 6 (`L1838–1964`) | `coprodSemObj`, `CoprodCatValid`, `coprodImpOrNatTrans`, `atomImpChain`, `coprodAtomImpChainDisjMap`, `not_njProvable_imp_or_distrib`, `coprodCatValid_and_not_njProvable` |
