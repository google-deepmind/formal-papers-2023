# Rich doctrines and Henkin's Theorem (`arXiv:2310.08374v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Francesca Guffanti**, *Rich doctrines and Henkin's Theorem* (`arXiv:2310.08374v2`, 2023), covering every definition, construction, lemma, proposition, theorem, example, remark, and appendix result in `Rich_doct.tex`.

All theorems are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry` and no external axioms. Three minor repairable discrepancies in the source proofs/intermediate claims are documented under [`## Formalization Notes`](#formalization-notes) below alongside their formal counterexample and repairs; every proposition and theorem of the paper is proved in full.

## Source & Attribution

- **Title**: *Rich doctrines and Henkin's Theorem*
- **Author(s)**: Francesca Guffanti
- **Copyright**: Copyright © 2023 Francesca Guffanti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.08374 (`arXiv:2310.08374v2`); arXiv math.CT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion `README.md` (`## Formalization Notes`) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Shared Library Foundations (`PaperLib/`)

- `PaperLib.Order.Semilattice.Implicative`: implicative inf-semilattices (`Order.IsImplicativeSemilattice`, `Order.semilatticeImp`), pseudocomplements, filters, maximal filters, ultrafilters, and Zorn's Lemma extension.
- `PaperLib.CategoryTheory.Logic.Doctrine`: doctrines `CategoryTheory.Doctrine`, doctrine morphisms (`Doctrine.Hom`), 2-cells (`Doctrine.TwoCell`), and the ten logical structures (`IsPrimary`, `HasBot`, `IsBounded`, `HasFiniteJoins`, `IsImplicative`, `IsHeyting`, `IsBoolean`, `IsElementary`, `IsExistential`, `IsUniversal`) together with their morphism-preservation predicates and Lemma 2.8 / Remark 2.9 (`lemma:aeq`, `rmk:aeq`).

## Module Map (`Papers/arxiv_2310_08374/`)

Public umbrella: `Papers/arxiv_2310_08374/` (namespace `Papers.arxiv_2310_08374`).

| Module | Paper Section | Contents |
|---|---|---|
| `Powerset.lean` | §2 Ex. 2.3(a), 2.6(a), 2.10(a); §3 Def. 3.1–Rmk. 3.5; §3.4 Def. 3.14–Rmk. 3.16 | Powerset doctrines $\mathscr{P}$ and $\mathscr{P}_*$, richness (`IsRich`), $\varepsilon$-operators, consistency & two-valuedness (`IsConsistent`, `IsTwoValued`, `isConsistent_tfae`) |
| `Syntactic.lean` | §2 Ex. 2.3(b), 2.6(b), 2.10(b) | Context category $\mathbb{C}\mathrm{tx}_{\mathcal{L}}$ and Lindenbaum–Tarski doctrine $\mathtt{LT}^{\mathcal{L}}_{\mathcal{T}}$ on canonical `PaperLib.ModelTheory.Semantics.Lindenbaum` carriers |
| `AddConstant.lean` | §2 Eq. `def:const`, Thm. `coroll:const`, Prop. `prop:const` | Constant-adjunction doctrine $P_X$, Kleisli category $\mathbb{C}_X$, universal property, and preservation of all logical structures |
| `AddAxiom.lean` | §2 Eq. `def:ax`, Thm. `coroll:ax`, Prop. `prop:ax`; §3.4 Rmk. `sub:bool_compl` | Axiom-adjunction doctrine $P_\varphi$, universal property, preservation of all structures, Lawvere–Tierney topologies $P_j$, and double-negation Booleanization $P_{\neg\neg}$ |
| `DirectedColimitBase.lean` | §3 Prop. `prop:dir_colim`; App. A Prop. `prop:dir_colim_app` | Directed colimit base category $\mathbb{C}_\bullet$, finite products, and universal cocone |
| `DirectedColimit.lean` | §3 Prop. `prop:dir_colim`; App. A Prop. `prop:dir_colim_app` | Directed colimit doctrine $P_\bullet$ and cross-universe universal property (`directedColimit`, `hasColimitsOfShape_of_directed`) |
| `DirectedColimitAlgebraic.lean` | §3 Prop. `prop:addit_struct`; App. A.1 | Preservation and reflection of primary, bottom, bounded, finite joins, implicational, Heyting, and Boolean structures |
| `DirectedColimitQuantifiers.lean` | §3 Prop. `prop:addit_struct`; App. A.1 | Preservation and reflection of elementary, existential, and universal structures |
| `ConstantList.lean` | §3.1 | Directed preorder $J$ (`ConstList`), list products, projections, permutations, and constant evaluation |
| `ConstantColimit.lean` | §3.1, Rmk. 3.8 | Constant-adjunction colimit $\underline{P}$ (`constColimit`), canonical morphism $(\underline{F}, \underline{\mathfrak{f}})$, and universal property (`constColimitExtend_existsUnique`) |
| `DepConstantColimit.lean` | §3.1 Rmk. 3.9 | Object-dependent index-family variant $\Lambda_X$ (`depConstColimit`) |
| `ConstantColimitStructure.lean` | §3.1; §3.2 Eq. `eq:comp_impl`; §3.4 ($q = 0$) | Inherited structures on $\underline{P}$, explicit fiber/quantifier formulas, and base-case consistency (`constColimit_not_top_le_bot`) |
| `RichIndexing.lean` | §3.2 (`Rich_doct.tex:476–522`) | Regular cardinal $\Lambda$ (`richCard`), fiber enumeration, witness indices $d^B_j$ (`witnessIdx`), and Henkin axioms $\psi^B_j$ (`henkinAxiom_eq_imp`) |
| `AxiomColimit.lean` | §3.2 (`Rich_doct.tex:523–575`), Rmk. `rmk:recap`; §3.3 Thm. 3.11 | Directed diagram $\mathbf{\Delta}$, rich completion $\underrightarrow{P}$ (`richCompletion`), morphism $(F, \mathfrak{f})$ (`richCompletionHom`), universal property (`axiomColimitDesc`), and Theorem 3.11 (`richCompletion_isRich`) |
| `WeakUniversal.lean` | §3.3 Thm. `thm:weak_univ_prop`, Prop. 3.13 | Weak universal property of $(F, \mathfrak{f}) : P \to \underrightarrow{P}$ (`richWeakExtend`, `richCompletion_weak_universal`) and coslice equivalence (`richCosliceEquiv`) |
| `ConsistencyBool.lean` | §3.4 Claims `claim:wit` & `claim`, Prop. `prop:coher_bool` | Henkin witness claims with section / factor $B$, two-object counterexample without factor $B$ (`not_claim_without_factor_B`), and Boolean consistency (`richCompletion_isConsistent_of_isBoolean`) |
| `FilterQuotient.lean` | §4.1 (`lemma:ultraf`, `lemma:pres_filter`) | Filters, ultrafilters, Zorn's Lemma, 3-element chain counterexample (`ultrafilter_separation_counterexample`), quotient $P/\nabla$, universal property, isomorphism $P/{\uparrow\varphi} \cong P_\varphi$, and structure preservation |
| `RichModel.lean` | §4.2 Prop. `prop:mod`, Rmks. 4.12 & 4.14, Prop. `prop:mod_eq` | Term model $(\Gamma, \mathfrak{g}) : P/\nabla \to \mathscr{P}_*$ and elementary quotient model $(\Omega, \mathfrak{h}) : P/\nabla \to \mathscr{P}_*$ |
| `Realizability.lean` | §4.2 Ex. `ex:real` | Realizability doctrine over non-empty sets (using `Mathlib.Computability.PartrecCode`) and counterexample showing universal quantification need not be preserved (`exists_ultrafilter_not_isUniversal_richModelHom_realizability`) |
| `HenkinTheorem.lean` | §3.4 Prop. `prop:coher`; §4.2 Thm. `thm:mod_ex`, Thm. `thm:mod_ex_eq` | Implicational consistency (`richCompletion_isConsistent`), Henkin's Theorem for doctrines (`exists_model_nonemptyPowerset`), elementary Henkin's Theorem (`exists_elemModel_nonemptyPowerset`), Boolean corollaries, and concrete instantiations |

## Main Results Correspondence

| Paper Result | Lean Declaration (`Papers.arxiv_2310_08374.*`) |
|---|---|
| Theorem `coroll:const` & Prop. `prop:const` | `addConstDesc_existsUnique`, `addConstDesc_unique_iso`, `addConst_is*`, `addConstHom_is*`, `addConstDesc_is*` |
| Theorem `coroll:ax` & Prop. `prop:ax` | `addAxiom_universal`, `addAxiom_is*`, `addAxiomHom_is*`, `addAxiomDesc_is*` |
| Propositions `prop:dir_colim` & `prop:dir_colim_app` | `directedColimit`, `directedColimitIsColimit`, `hasColimitsOfShape_of_directed` |
| Proposition `prop:addit_struct` | `directedColimit_is*`, `directedColimitInj_is*`, `directedColimitDesc_is*` |
| Remark 3.8 & Remark 3.9 | `constColimitExtend_existsUnique`, `depConstColimit` |
| Theorem 3.11 (Richness of $\underrightarrow{P}$) | `richCompletion_isRich` |
| Theorem `thm:weak_univ_prop` | `richWeakExtend`, `richCompletion_weak_universal` (+ `_bounded`, `_universal`, `_elementary`) |
| Proposition 3.13 (Coslice equivalence) | `richPrecompFunctor_isEquivalence`, `richCosliceEquiv` |
| Lemma 3.15 & Remark 3.16 | `isConsistent_tfae`, `IsRich.nontrivial_fiber_of_isConsistent` |
| Claims `claim:wit` & `claim` (repaired + counterexample) | `top_le_existsQuant_henkinImp_of_section`, `claim_henkin_with_factor_B`, `not_claim_without_factor_B` |
| Proposition `prop:coher_bool` | `richCompletion_isConsistent_of_isBoolean` |
| Remark `sub:bool_compl` ($P_j$, $P_{\neg\neg}$) | `closedSubdoctrine`, `doubleNegDoctrine`, `doubleNegHom` |
| Proposition `prop:coher` | `richCompletion_isConsistent` |
| Lemma `lemma:ultraf` & Lemma `lemma:pres_filter` | `exists_terminalUltrafilter_of_bot_ne_top`, `filterQuotient_is*`, `filterQuotientHom_is*` |
| Proposition `prop:mod` & Proposition `prop:mod_eq` | `richModelHom`, `exists_richModel`, `elemModelHom`, `exists_elemModel` |
| Example `ex:real` (Counterexample to universality) | `realizabilityDoctrine`, `exists_ultrafilter_not_isUniversal_richModelHom_realizability` |
| **Theorem `thm:mod_ex`** (Henkin's Theorem) | `exists_model_nonemptyPowerset`, `exists_model_nonemptyPowerset_boolean` |
| **Theorem `thm:mod_ex_eq`** (Elementary Henkin's Theorem) | `exists_elemModel_nonemptyPowerset`, `exists_elemModel_nonemptyPowerset_boolean` |
| Intended-domain instantiations | `syntacticDoctrine_exists_elemModel`, `emptyLanguage_syntacticDoctrine_exists_elemModel`, `twoObjCounterexampleDoctrine_exists_model` |

## Formalization Notes

Three minor local discrepancies in `Rich_doct.tex` (`arXiv:2310.08374v2`) are repaired cleanly without altering any proposition or theorem statement of the paper:

1. **Choice of index cardinal $\Lambda$ in Section 3.2 (`Rich_doct.tex:482`, `Rich_doct.tex:500–506`, `Rich_doct.tex:1024`)**: The source sets $\Lambda = \mathrm{card}\big(\bigsqcup_{X \in \mathrm{ob}\mathbb{C}} P(X)\big)$ and recursively chooses ordinals $d^B_j < \Lambda$ strictly exceeding all preceding $d^B_h$ ($h < j$) and all labels $x_a^{(B,k)}$ ($k \le j$), and in Section 3.4 chooses a fresh label $k \in \Lambda$ avoiding a finite set. When $\mathbb{C}$ and all fibers of $P$ are finite (for instance, $\mathbb{C} = \mathbf{1}$ with $P(\mathbf{t}) = \mathrm{Bool}$, where $\Lambda = 2$), or when $\mathrm{card}\big(\bigsqcup_X P(X)\big)$ is a singular infinite cardinal, fresh ordinals below $\Lambda$ can fail to exist. In `Papers/arxiv_2310_08374/RichIndexing.lean`, we set $\Lambda := \mathrm{succ}\big(\max(\aleph_0, |\bigsqcup_{X \in \mathrm{ob}\mathbb{C}} P(X)|)\big)$ (`Papers.arxiv_2310_08374.richCard`), which is an uncountable regular cardinal (`richCard_isRegular`, `aleph0_lt_richCard`, `mk_sigma_fiber_lt_richCard`), so all downstream statements hold unchanged.
2. **Transfinite recursion order in the proof of Theorem `thm:weak_univ_prop` (`Rich_doct.tex:660–693`)**: The source recurses over $\mathrm{ob}\mathbb{C} \times \Lambda$ in the lexicographic order $(B, j)$, whereas $d^B_j$ is only guaranteed to exceed constant labels in $\bar{X}^{(B, k)}$ for the *same* object $B$ and could already appear in $\bar{X}^{(A, i)}$ for an earlier object $A < B$. In `Papers/arxiv_2310_08374/WeakUniversal.lean` (`richWeakConsts`), we recurse directly on the ordinal $\lambda \in \Lambda$ using well-foundedness of `<` on `RichIdx P`, so every entry of $\bar{X}^{(B,j)}$ is assigned at a strictly smaller stage $\mu < d^B_j$ (`lt_witnessIdx_of_mem`) and $(B, d^B_j)$ is assigned at stage $d^B_j$ via richness of $R$. Theorem `thm:weak_univ_prop` (`richCompletion_weak_universal`) holds unchanged.
3. **Missing factor $B$ (or section $\prod X \times \prod Y \to B$) in Claims `claim:wit` and `claim` (`Rich_doct.tex:968–970`, `Rich_doct.tex:989–991`)**: Claim `claim` asserts $\top \le \exists^B_{\prod X \times \prod Y}\big(P(\mathrm{pr}_1)\exists^B_{\prod X}\varphi \to P(\langle\mathrm{pr}_1, \mathrm{pr}_3\rangle)\varphi\big)$ in $P(\prod X \times \prod Y)$ for an arbitrary product $\prod Y$ prior to line 1024 enlarging $\{(Y_h, y_h)\}$ to include a factor $Y_{\bar{h}} = B$. Without a factor $B$ in $\prod Y$ (or a morphism $\prod X \times \prod Y \to B$), the inequality fails for a Boolean existential doctrine with non-trivial fibers and a small base category: in `Papers/arxiv_2310_08374/ConsistencyBool.lean`, `twoObjCounterexampleDoctrine` (the two-object preorder $\{0 \le 1\}$ with $P(1) = \mathrm{Bool} \times \mathrm{Bool}$, $P(0) = \mathrm{Bool}$, reindexing $(a, b) \mapsto a$, and $\exists^0_1(x) = (x, \mathrm{false})$) refutes the literal claim (`Papers.arxiv_2310_08374.claim_counterexample_without_factor_B` and `Papers.arxiv_2310_08374.not_claim_without_factor_B`, proved under standard Lean axioms). Assuming either a section $s : C \to B$ (`top_le_existsQuant_henkinImp_of_section`, `top_le_existsQuant_reindex_henkinImp_of_section`) or an explicit factor $B$ in $X \times (Y \times B)$ (`claim_henkin_with_factor_B`) recovers the inequality by the exact argument on lines 997–1046, and adjoining a fresh pair $(B, k)$ in the proof of Proposition `prop:coher_bool` (`richCompletion_isConsistent_of_isBoolean`, using `exists_fresh_richIdx`) preserves all downstream results unchanged.
