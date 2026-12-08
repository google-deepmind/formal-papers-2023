# Wright's Strict Finitistic Logic in the Classical Metatheory: The Propositional Case (`arXiv:2301.12070`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Takahiro Yamada
- **Paper**: *Wright's Strict Finitistic Logic in the Classical Metatheory: The Propositional Case*, *Journal of Philosophical Logic* (2023), DOI `10.1007/s10992-022-09698-w`
- **Source**: [`arXiv:2301.12070v1`](https://arxiv.org/abs/2301.12070) (`SF_Prop_26Dec2022.tex`, dated 26 December 2022 / submitted 2023-01-27)
- **Package modules**: `Papers/arxiv_2301_12070/` (`Papers.arxiv_2301_12070`)

## Source & Attribution

- **Title**: *Wright's Strict Finitistic Logic in the Classical Metatheory: The Propositional Case*
- **Author(s)**: Takahiro Yamada
- **Copyright**: Copyright © 2023 Takahiro Yamada (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12070 (`arXiv:2301.12070v1`); DOI: https://doi.org/10.1007/s10992-022-09698-w; Journal of Philosophical Logic (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Foundations

This formalization covers all formalizable definitions, propositions, lemmas, and corollaries in the compiled LaTeX source strictly before `\end{document}` (`SF_Prop_26Dec2022.tex`, Sections 1.5 and 2.1–2.5; Section 3 *Ending remarks: Further topics* contains informal commentary on future extensions without formal statements). All declarations live strictly in `namespace Papers.arxiv_2301_12070`.

- **Library foundations**: Built over `Mathlib`, intuitionistic logic infrastructure from `PaperLib.Logic.Intuitionistic` (`IntFormula`, `IntProvable`, `ClassicIntProvable`, `IntermediateLogic`, `htLogic`, `cpcLogic`, `ipcLogic`, finite tree unraveling), and forest-poset utilities from `PaperLib.Order.Extension.ForestPoset`.
- **Source discrepancies**: Five statement discrepancies discovered in `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`) are resolved via compiling intended-domain counterexamples and sharp repaired theorems; see [Formalization Notes](#formalization-notes) and [`Errata.lean`](Papers/arxiv_2301_12070/Errata.lean).

## Module Breakdown

| Module (`Papers/arxiv_2301_12070/`) | Role |
| :--- | :--- |
| `Syntax.lean` | Languages $\mathcal{L}_{\mathbf{SF}}$ (`SFForm`) and $\mathcal{L}_{\mathcal{S}}$ (`ClForm`), `NDE`, `ArithEq`, `ClForm.subst`, `varFinset`, and uniform stable fragment `IsST` ($\mathrm{ST}$, $\mathrm{ClST}$) |
| `Arithmetic.lean` | Prefix-history tree $S_\infty$ (`SInftyNode`), forcing, assertibility/validity/prevalence/consequence, LEM & MP failures, $\mathrm{ClST}$ stability, $\mathcal{S}_{\mathrm{fin}}$ (`SFinModel`), and $S_\infty \vert t$ model contraction |
| `KripkeSemantics.lean` | Strict finitistic Kripke models $\mathcal{W}$ (`SFModel`), forcing, validity/assertibility/prevalence/consequence, $\mathrm{ST}$ stability, and 2-node models $\mathcal{W}_2$ (`SFModel.ofBoolValuation`, `SFModel.twoNodeVarZero`) |
| `KripkeEmbeddings.lean` | Faithful substitutions (`IsFaithful`), order-embeddings $W \hookrightarrow S_\infty$ (`exists_orderEmbedding_sInfty`), and copy models $W_S$ (`SFModel.copyOfSFin`, `SFModel.copyOfSInfty`) |
| `KripkeContraction.lean` | Generated submodels (`SFModel.submodel`), contractions $W \vert k \in \mathcal{W}_2$ (`SFModel.contract`), strong contraction to $\mathcal{W}_2$, and $\mathcal{W} \leftrightarrow \mathcal{S}$ equivalence (`conseq_iff_forall_subst_sFin_and_sInfty`, `valid_iff_forall_subst_sFin_and_sInfty`) |
| `SequentCalculus.lean` | Sequent calculus $\mathbf{SF}$ (`SFDeriv`), soundness in $\mathcal{W}$ and $\mathbf{CPC}$, admissible $\neg\neg\mathrm{L}/\neg\neg\mathrm{R}/\to\mathrm{L}^*/\to\mathrm{R}^*$ rules, Henkin prime-theory extension, canonical 2-node model, and completeness |
| `IntermediateComparison.lean` | Theorem set `sfLogic`, $\mathcal{W}_2$-stability criterion, classical part `SFModel.classicalPart`, $\models_{\mathcal{W}}^A A \iff \vdash_{\mathbf{CPC}} A$, $\mathbf{HT} \subsetneq \mathbf{SF} \subsetneq \mathbf{CPC}$, containment of all proper intermediate logics, and MP failure |
| `GenerationStructures.lean` | Ambient finite models (`EmbeddedSFModel`), generation structures $\mathcal{G}$ (`GStructure`), generation forcing $\Vvdash_G$, $\mathcal{J}$ (`JModel`), $G \leftrightarrow J$ correspondences, $\mathbf{IPC}$ completeness, and `GStructure.twoGen` / `GStructure.nonSharedRoot` witnesses |
| `Errata.lean` | Compiling intended-domain counterexamples and repaired theorem invocations for five source discrepancies |
| `Papers/arxiv_2301_12070/` | Umbrella module re-exporting all nine submodules |

## Source-to-Lean Correspondence

All declarations below are exported under `Papers.arxiv_2301_12070`:

| Paper Item (`SF_Prop_26Dec2022.tex`) | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- |
| Sec. 1.5, $L \subsetneq \mathbf{SF}$ & Footnote 12 (lines 206–211) | `IntermediateComparison.lean` | `ssubset_sfLogic_of_lt_cpcLogic`, `not_mp_closed_sfLogic`, `not_exists_intermediateLogic_eq_sfLogic` |
| Sec. 2.1, Languages $\mathcal{L}_{\mathbf{SF}}$, $\mathrm{NDE}$, $\mathrm{Eq}$, $\mathcal{L}_{\mathcal{S}}$ (lines 217–233) | `Syntax.lean` | `SFForm`, `NDE`, `NDE.denote`, `ArithEq`, `ArithEq.Holds`, `ClForm`, `IntFormula.neg` |
| Sec. 2.2, $S_\infty$ and Verification Conditions (lines 238–259) | `Arithmetic.lean` | `SInftyStep`, `SInftyState`, `SInftyNode`, `SInftyNode.Forces`, `SInftyNode.Forces.mono` |
| Sec. 2.2, Validity, Assertibility, Prevalence & Consequence (lines 261–274) | `Arithmetic.lean` | `SInftyNode.Valid`, `SInftyNode.Assertible`, `SInftyNode.PrevalentNDE`, `SInftyNode.Prevalent`, `SInftyNode.Conseq` |
| Sec. 2.2, Prevalence Property & Assertibility/Validity Calculations (lines 275–299) | `Arithmetic.lean` | `SInftyNode.prevalent_nde`, `SInftyNode.prevalent_of_assertible`, `SInftyNode.assertible_{and,or,imp}_iff`, `SInftyNode.not_valid_var`, `SInftyNode.valid_{and,or}_iff`, `SInftyNode.valid_imp_iff_assertible` |
| Sec. 2.2, Failure of LEM and MP & $\mathrm{ClST}$ Stability (lines 302–320) | `Syntax.lean`, `Arithmetic.lean` | `IsST`, `SInftyNode.not_valid_em_zeroEqZero`, `SInftyNode.mp_counterexample_zeroEqZero`, `SInftyNode.IsStable`, `SInftyNode.isStable_of_isST` |
| Sec. 2.2, $\mathcal{S}_{\mathrm{fin}}$, Full Prevalence & Model Contraction in $\mathcal{S}$ (lines 322–352) | `Arithmetic.lean` | `SFinModel`, `SFinModel.prevalent_of_assertible`, `SFinModel.twoNodeZeroEqZero`, `SFinModel.exists_sFin_not_valid_{em,mp}`, `SInftyNode.contract`, `SInftyNode.assertible_iff_forces_contract`, `SInftyNode.valid_iff_bot_forces_contract`, `SInftyNode.valid_in_S_iff_valid_in_SFin` |
| Sec. 2.3, Strict Finitistic Kripke Semantics $\mathcal{W}$ & $\mathrm{ST}$ (lines 355–372) | `KripkeSemantics.lean` | `SFModel`, `SFModel.Forces`, `SFValid`, `SFAssertible`, `SFConseq`, `SFModel.prevalent_of_assertible`, `SFModel.isStable_of_isST`, `SFModel.twoNodeVarZero` |
| Sec. 2.3, Embeddings $W \hookrightarrow S_\infty$, Copy Models & $\mathcal{W} \leftrightarrow \mathcal{S}$ (lines 373–399) | `KripkeEmbeddings.lean`, `KripkeContraction.lean`, `Errata.lean` | `IsFaithful`, `exists_injective_faithful`, `exists_orderEmbedding_sInfty`, `IsFaithful.exists_orderEmbedding_forces_iff`, `SFModel.copyOfSFin`, `SFModel.copyOfSInfty`, `conseq_iff_forall_subst_sFin_and_sInfty`, `valid_iff_forall_subst_sFin_and_sInfty` |
| Sec. 2.3, Contractions $W \vert k \in \mathcal{W}_2$ & Strong Contraction (lines 401–415) | `KripkeContraction.lean`, `Errata.lean` | `SFModel.submodel`, `SFModel.forces_submodel_iff`, `SFModel.contract`, `SFModel.isTwoNode_contract`, `SFModel.IsContractionNode`, `valid_iff_forall_twoNode_valid`, `conseq_iff_forall_twoNode_conseq` |
| Sec. 2.4, Sequent Calculus $\mathbf{SF}$, Soundness & Admissible Rules (lines 418–529) | `SequentCalculus.lean` | `SFDeriv`, `SFDeriv.sound`, `SFDeriv.classicIntProvable_of_empty`, `SFDeriv.negNegL`, `SFDeriv.negNegR`, `SFDeriv.of_isST_negNeg`, `SFDeriv.em_of_isST`, `SFDeriv.impL_st`, `SFDeriv.impR_st` |
| Sec. 2.4, Prime Theories, Truth Lemma & Completeness (lines 531–562) | `SequentCalculus.lean` | `SFDeriv.IsPrimeTheory`, `SFDeriv.IsPairConsistent`, `SFDeriv.exists_primeTheory_extension`, `SFDeriv.neg_or_negNeg_mem_of_primeTheory`, `SFDeriv.canonicalModel`, `SFDeriv.truth_lemma`, `SFDeriv.complete`, `SFDeriv.complete_twoNode`, `sfDeriv_iff_sfConseq` |
| Sec. 2.5 pt. 1, $\mathbf{SF}$ vs. $\mathbf{CPC}$ and $\mathbf{HT}$ (lines 565–597) | `IntermediateComparison.lean` | `sfLogic`, `forall_twoNode_isStable_iff_sfDeriv_negNeg`, `SFModel.classicalPart`, `mem_sfLogic_of_mem_cpcLogic_of_twoNode_isStable`, `sfAssertible_iff_mem_cpcLogic`, `intForces_true_iff_ofBoolValuation`, `ofBoolValuation_forces_false_of_intForces`, `htLogic_ssubset_sfLogic_ssubset_cpcLogic` |
| Sec. 2.5 pt. 2, Generation Structures $\mathcal{G}$, $\mathcal{J}$ & $\mathbf{IPC}$ Completeness (lines 599–662) | `GenerationStructures.lean`, `Errata.lean` | `EmbeddedSFModel`, `GStructure`, `GStructure.HasSharedRoot`, `GStructure.ForcesGen`, `GStructure.ForcesGen.var_mono`, `GStructure.prevalent_forcesGen`, `GStructure.forcesGen_root_imp_iff_exists`, `JModel`, `GStructure.toJModel`, `GStructure.forces_toJModel_iff`, `GStructure.valid_toJModel_iff_root_forces`, `JModel.toGStructure`, `JModel.forces_toGStructure_iff`, `forall_gStructure_valid_iff_intProvable`, `GStructure.twoGen`, `GStructure.nonSharedRoot` |

## Verification

Run scoped build, linter, and module-system checks from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2301_12070
```

## Formalization Notes

This section provides mathematical explanations, compiling Lean counterexamples (`Papers.arxiv_2301_12070.Errata`), and sharp repaired theorems for five discrepancies in `SF_Prop_26Dec2022.tex`:

1. Missing finite principal down-set and assertible-variable injectivity hypotheses in Proposition 2.11 ($W \hookrightarrow S_\infty$ embedding).
2. Missing finite-preimage condition on substitutions in Proposition 2.12 (copy models $W_S$), recovered globally via finite-support clipping.
3. Degeneracy of `{r, k}` at $k = r$ in Proposition 2.14 (contraction models $W \vert k$), resolved by realizing `SFModel.contract` on `Bool`.
4. Non-persistence of roots across generations in `GStructure` (Section 2.5), resolved unconditionally via `GStructure.valid_iff_forall_root_forces` and conditionally via `GStructure.HasSharedRoot`.
5. Missing `[Countable I.carrier]` and `∀ u, (Set.Iic u).Finite` hypotheses in Proposition 2.31 (`JModel.toGStructure`), while preserving unconditional $\mathbf{IPC}$ completeness across $\mathcal{G}$.

This note documents five statement discrepancies in the compiled text of Takahiro Yamada, *Wright's Strict Finitistic Logic in the Classical Metatheory: The Propositional Case*, `SF_Prop_26Dec2022.tex` (lines 1–742 before `\end{document}`, `arXiv:2301.12070v1`). Each item states the exact source location, mathematical explanation, compiling Lean 4 counterexample on genuine intended-domain structures in [`Errata.lean`](Papers/arxiv_2301_12070/Errata.lean) (proved under standard Lean axioms `propext`, `Classical.choice`, `Quot.sound`), and sharp repaired theorem. All Lean declarations live in `namespace Papers.arxiv_2301_12070`.

---

### 1. Embedding `W` into $S_\infty$ (Proposition 2.11, Section 2.3, lines 373–385)

1. **Source location**: `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`), Section 2.3, lines 373–385 (Proposition 2.11 and preceding construction of $f_\sigma$).
2. **Mathematical explanation**: Given an arbitrary strict finitistic model `W : SFModel` and a faithful substitution $\sigma : \mathbb{N} \to \mathrm{Eq}$, the text asserts that there exist $T' \subseteq T$ and a valuation-preserving order-embedding $f_\sigma : K \to T'$. Two independent obstructions arise:
   - *(a) Infinite principal down-sets*: The defining axioms of `SFModel` allow countable chains with nodes lying above infinitely many predecessors, such as the ordinal $\omega + 1$ (`WithTop ℕ`) equipped with empty valuation (`Errata.omegaPlusOneSFModel`). In $S_\infty$, by contrast, every node is a finite transition history so `Set.Iic t` is finite (`SInftyNode.instFiniteIic`). Hence no order-embedding $f : \omega + 1 \hookrightarrow S_\infty$ exists at all.
   - *(b) Non-injectivity on assertible variables*: Even for a finite 2-node model on `Bool` (`Errata.twoNodeSplitVal`) where `false ∉ val 0` and `false ∈ val 1` while both variables `0` and `1` are assertible at `true`, faithfulness (`IsFaithful W σ`) only equates assertibility ($\exists k$) between $W$ and $S_\infty$, not nodewise valuations. Mapping both `0` and `1` to $\overline{0} = \overline{0}$ and all other variables to $\overline{0} = S(\overline{0})$ (`Errata.constZeroTwoSubst`) yields a faithful substitution for which no function $f : \mathrm{Bool} \to S_\infty$ can satisfy $\forall p\, k,\, k \in W.\mathrm{val}\, p \iff \sigma(p) \in (f\, k).\mathrm{eSet}$.
3. **Compiling Lean counterexamples** (`Papers.arxiv_2301_12070.Errata` in `Papers/arxiv_2301_12070/Errata.lean`):
   - `Errata.omegaPlusOneSFModel`, `Errata.omegaPlusOneSFModel_infinite_Iic_top`, `Errata.no_orderEmbedding_omegaPlusOneSFModel_sInfty`
   - `Errata.twoNodeSplitVal`, `Errata.constZeroTwoSubst`, `Errata.isFaithful_twoNodeSplitVal_constZeroTwoSubst`, `Errata.no_valuation_map_twoNodeSplitVal_constZeroTwoSubst`, `Errata.not_forall_faithful_exists_orderEmbedding`
4. **Sharp repaired statements** (`Papers/arxiv_2301_12070/KripkeEmbeddings.lean`, `Errata.lean`):
   - `Papers.arxiv_2301_12070.exists_orderEmbedding_sInfty`, `Papers.arxiv_2301_12070.IsFaithful.exists_orderEmbedding_forces_iff`, and `Papers.arxiv_2301_12070.Errata.repaired_exists_orderEmbedding_sInfty`: under the additional hypotheses `(∀ k : W.carrier, (Set.Iic k).Finite)` and `Set.InjOn σ {p : ℕ | W.Assertible (.var p)}`, a faithful substitution induces an order-embedding $f_\sigma : W \hookrightarrow_o S_\infty$ preserving forcing for every formula. Moreover, `Papers.arxiv_2301_12070.exists_injective_faithful` always produces an injective faithful substitution, so the consequence equivalence with $\mathcal{S}$ (`conseq_iff_forall_subst_sFin_and_sInfty`) holds in full via contraction to finite 2-node models.

---

### 2. Copy Models $W_S$ Without Finite Preimage Guard (Proposition 2.12, Section 2.3, lines 386–399)

1. **Source location**: `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`), Section 2.3, lines 386–399 (Proposition 2.12, definition of $W_S$, and Proposition 2.13 on $\mathcal{W} \leftrightarrow \mathcal{S}$ consequence).
2. **Mathematical explanation**: For $S \in \mathcal{S}$ and an unrestricted substitution $\sigma : \mathbb{N} \to \mathrm{Eq}$, defining $t \in v_S(p) \iff \sigma(p) \in E(t)$ does not guarantee the finite verification condition `{p : ℕ | t ∈ v_S(p)}.Finite` required of `SFModel`. For instance, under the constant substitution `Errata.constZeroArithSubst` ($\sigma(p) \equiv (\overline{0} = \overline{0})$), every variable is mapped to an equation verified at `SFinModel.twoNodeChild` (both in $S_\infty$ and in `SFinModel.twoNodeZeroEqZero`), so the preimage is `Set.univ`.
3. **Compiling Lean counterexamples** (`Papers.arxiv_2301_12070.Errata` in `Papers/arxiv_2301_12070/Errata.lean`):
   - `Errata.constZeroArithSubst`, `Errata.twoNodeChild_constZero_infinite`, `Errata.twoNodeZeroEqZero_constZero_infinite`, `Errata.no_sfModel_copy_twoNodeZeroEqZero_constZero`
4. **Sharp repaired statements** (`Papers/arxiv_2301_12070/KripkeEmbeddings.lean`, `KripkeContraction.lean`, `Errata.lean`):
   - `Papers.arxiv_2301_12070.SFModel.copyOfSFin`, `Papers.arxiv_2301_12070.SFModel.forces_copyOfSFin_iff`, `Papers.arxiv_2301_12070.SFModel.copyOfSInfty`, `Papers.arxiv_2301_12070.SFModel.forces_copyOfSInfty_iff`: copy models require `∀ t, {p : ℕ | σ p ∈ t.eSet}.Finite`.
   - `Papers.arxiv_2301_12070.conseq_iff_forall_subst_sInfty`, `Papers.arxiv_2301_12070.conseq_iff_forall_subst_sFin`, `Papers.arxiv_2301_12070.conseq_iff_forall_subst_sFin_and_sInfty`, `Papers.arxiv_2301_12070.Errata.repaired_conseq_iff_forall_subst`: for any finite consequence pair $(\Gamma, \Delta)$, clipping $\sigma$ outside `(Γ ∪ Δ).biUnion varFinset` satisfies the finite preimage guard without altering substituted formulas, recovering the unrestricted equivalence between $\mathcal{W}$ and $\mathcal{S}$.

---

### 3. Contraction Model Set `{r, k}` Degeneracy at `k = r` (Proposition 2.14, Section 2.3, lines 401–415)

1. **Source location**: `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`), Section 2.3, lines 401–415 (Propositions 2.14 and 2.15).
2. **Mathematical explanation**: The text defines the contraction model $W \vert k \in \mathcal{W}_2$ with frame carrier $\{r, k\}$ ordered by $r <' k$. Whenever $k = r \in K_A$ (for example, $k = W.\mathrm{root}$ is always in $K_\bot$, or in $K_A$ when every assertible variable of $A$ is already verified at the root), `{r, k}` collapses to the singleton `{r}` of cardinality `1` rather than belonging to $\mathcal{W}_2$, and $r <' k$ contradicts irreflexivity.
3. **Compiling Lean counterexamples** (`Papers.arxiv_2301_12070.Errata` in `Papers/arxiv_2301_12070/Errata.lean`):
   - `Errata.twoNodeVarZero_isContraction_bot_root`, `Errata.card_pair_root_root`
4. **Sharp repaired statements** (`Papers/arxiv_2301_12070/KripkeContraction.lean`, `Errata.lean`):
   - `Papers.arxiv_2301_12070.SFModel.contract` models $W \vert k$ over the canonical two-element chain `Bool` (`false < true`, where `false` carries the valuation at `W.root` and `true` carries the valuation at `k`). It unconditionally has cardinality `2` (`SFModel.isTwoNode_contract`, `Errata.contract_twoNodeVarZero_root_isTwoNode`), validating `SFModel.assertible_iff_forces_contract`, `SFModel.valid_iff_root_forces_contract`, `valid_iff_forall_twoNode_valid`, and `conseq_iff_forall_twoNode_conseq`.

---

### 4. Generation Order and Root Validity (Section 2.5, lines 599–632)

1. **Source location**: `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`), Section 2.5 (Relations with intermediate logics), lines 599–632 (definition of generation order $\preceq$, validity equivalence claim $\Vvdash_G^V A \iff R_G, r_G \Vvdash_G A$ on line 619, and Corollary 2.29 on line 627).
2. **Mathematical explanation**: Clauses (i)–(iii) of the generation order $W_1 \preceq W_2$ enforce subset inclusion of node sets, restriction of orders, and inclusion of valuations, without requiring $r_{W_2} = r_{W_1}$. Consequently a later generation $W_2 \succeq W_1$ may adjoin a new world strictly below $r_{W_1}$. In the two-generation structure `GStructure.nonSharedRoot` (`{1}` with $v(p_0) = \{1\}$ followed by `{0 < 1}` with $v(p_0) = \{1\}$), the root generation forces $p_0$ at $r_G = 1$, yet $(W_2, 0)$ does not force $p_0$. In addition, line 628 writes $W, r_G \Vvdash_G A \to B$, using $r_G$ in an arbitrary generation $W$.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2301_12070/GenerationStructures.lean`, `Errata.lean`):
   - `Papers.arxiv_2301_12070.GStructure.nonSharedRoot`, `Papers.arxiv_2301_12070.GStructure.nonSharedRoot_not_hasSharedRoot`, `Papers.arxiv_2301_12070.GStructure.exists_forcesGen_root_not_valid`, `Papers.arxiv_2301_12070.Errata.gStructure_root_not_valid_witness`
4. **Sharp repaired statements** (`Papers/arxiv_2301_12070/GenerationStructures.lean`, `Errata.lean`):
   - Unconditionally: `Papers.arxiv_2301_12070.GStructure.valid_iff_forall_root_forces` (`Errata.gStructure_unconditional_valid_iff`) characterizes validity in `G` by forcing at each generation's own root `(W, W.root)`.
   - Under shared roots: `Papers.arxiv_2301_12070.GStructure.HasSharedRoot.valid_iff_root_forces` (`Errata.gStructure_sharedRoot_valid_iff`) recovers the single-root criterion at `(G.root, G.root.root)`.
   - Corollary 2.29 holds unconditionally both at `W.root` (`GStructure.forcesGen_root_imp_iff_exists`) and at `G.root.root` (`GStructure.forcesGen_globalRoot_imp_iff_exists`), because `G.root ≤ W` puts `G.root.root ∈ W.nodes`. Both `GStructure.forces_toJModel_iff` and `forall_gStructure_valid_iff_intProvable` hold unconditionally.

---

### 5. Countability and Finite Principal Down-Sets in $J \to G$ (Proposition 2.31, Section 2.5, lines 644–650)

1. **Source location**: `SF_Prop_26Dec2022.tex` (`arXiv:2301.12070v1`), Section 2.5, lines 644–650 (Proposition 2.31 and preceding definition of $G_I$).
2. **Mathematical explanation**: Given an intuitionistic model `I : JModel` with finite verification, constructing $W_u = \{u' \in U^* \mid u' \preceq^* u\} \in \mathcal{W}_{\mathrm{fin}}$ and $\mathcal{U} = \{W_u \mid u \in U^*\}$ requires two properties not guaranteed by `JModel`:
   - *(a) Finite principal down-sets*: `JModel` requires rootedness, forest-poset structure, and finite verification, allowing $\omega + 1$ (`WithTop ℕ` with empty valuation, `Errata.omegaPlusOneJModel`), whose principal down-set `Set.Iic ⊤` is infinite so $W_\top \notin \mathcal{W}_{\mathrm{fin}}$.
   - *(b) Countable carrier*: Even when every principal down-set `Set.Iic u` is finite (in fact of cardinality at most `2`), the poset `I.carrier` may be uncountable. On `Errata.StarTree (ℕ → Bool)` (one root below $2^{\aleph_0}$ pairwise incomparable leaves, `Errata.uncountableStarJModel`), every down-set has at most `2` nodes while `u ↦ W_u` is injective (`JModel.toEmbeddedSFModel_injective`), making $\mathcal{U}$ uncountable and outside $\mathcal{G}$.
3. **Compiling Lean counterexamples** (`Papers.arxiv_2301_12070.Errata` in `Papers/arxiv_2301_12070/Errata.lean`):
   - `Errata.omegaPlusOneJModel`, `Errata.omegaPlusOneJModel_infinite_Iic_top`
   - `Errata.StarTree`, `Errata.uncountableStarJModel`, `Errata.uncountableStarJModel_finite_Iic`, `Errata.uncountableStarJModel_range_uncountable`
4. **Sharp repaired statements** (`Papers/arxiv_2301_12070/GenerationStructures.lean`, `Errata.lean`):
   - `Papers.arxiv_2301_12070.JModel.toGStructure`, `Papers.arxiv_2301_12070.JModel.forces_toGStructure_iff`, and `Papers.arxiv_2301_12070.Errata.repaired_jModel_toGStructure_forces_iff`: equipping `I : JModel` with `[Countable I.carrier]` and `(∀ u : I.carrier, (Set.Iic u).Finite)` places `I.toGStructure` in $\mathcal{G}$ and preserves intuitionistic forcing at every world. Because finite tree unraveling in `forall_gStructure_valid_iff_intProvable` yields finite forest-poset countermodels satisfying both conditions automatically, unconditional $\mathbf{IPC}$ completeness of $\mathcal{G}$-validity (`forall_gStructure_valid_iff_intProvable`, `gStructure_valid_tfae`) remains intact.
