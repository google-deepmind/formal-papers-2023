# Spaces Not Distinguishing Ideal Pointwise and $\sigma$-Uniform Convergence (`arXiv:2308.09557v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rafał Filipów and Adam Kwela, *Spaces not distinguishing ideal pointwise and $\sigma$-uniform convergence*, [`arXiv:2308.09557v1`](https://arxiv.org/abs/2308.09557).

## Formalization Notes

The notes below record two statement discrepancies identified during formalization of Rafał Filipów and Adam Kwela, *Spaces not distinguishing ideal pointwise and $\sigma$-uniform convergence* (`arXiv:2308.09557v1`, `paper.tex`), together with compiling Lean 4 counterexamples under all standing assumptions and the amended statements proved in the formalization.

---

### 1. Section 7 (`paper.tex:1986-1988`): Projection Domain vs. Vojtáš Relation Triple

- **Source text (`arXiv:2308.09557v1`, `paper.tex:1986-1990`, Section 7, and Theorem 7.3(3), `paper.tex:2063-2065`)**:
  Section 7 introduces binary relations $R$ by defining
  $$\mathrm{dom}(R) = \{x : \exists y\, ((x, y) \in R)\}, \qquad \mathrm{ran}(R) = \{y : \exists x\, ((x, y) \in R)\},$$
  and defines $\mathfrak{b}(R) = \min\{|B| : B \subseteq \mathrm{dom}(R) \text{ is } R\text{-unbounded}\}$. Theorem 7.3(3) then asserts that for arbitrary ideals $\mathcal{I}, \mathcal{J}, \mathcal{K}$ on $\omega$,
  $$\mathfrak{b}_s(\mathcal{I}, \mathcal{J}, \mathcal{K}) = \mathfrak{b}(\ge_{\mathcal{I}} \cap (\mathcal{D}_{\mathcal{K}} \times \mathcal{D}_{\mathcal{J}})).$$

- **Note**:
  In Vojtáš (1993, `[MR1234291]`), a relation is given as a triple $(A, B, R \subseteq A \times B)$ with prescribed domain $A$ and range $B$, so that an element $x \in A$ with no $R$-witness $y \in B$ makes $\{x\}$ itself an $R$-unbounded subset of size $1$. Using the literal projection $\mathrm{dom}(R \cap (\mathcal{D}_{\mathcal{K}} \times \mathcal{D}_{\mathcal{J}}))$ instead of the prescribed domain $\mathcal{D}_{\mathcal{K}}$ discards elements $x \in \mathcal{D}_{\mathcal{K}}$ that are not $\ge_{\mathcal{I}}$-related to any $y \in \mathcal{D}_{\mathcal{J}}$. Whenever $\mathcal{K} \not\subseteq \mathcal{I}$ (and $\mathcal{I}, \mathcal{J}, \mathcal{K}$ are free), $\mathfrak{b}_s(\mathcal{I}, \mathcal{J}, \mathcal{K}) = 1$, whereas $\mathfrak{b}$ of the literal-projection relation can be at least $\aleph_0$. (The source proof of Theorem 7.3(3) cites `[MR4472525, Theorem 3.10]`, where the prescribed-triple convention is used.)

- **Lean 4 counterexample (`Papers/arxiv_2308_09557/VojtasRelations.lean`)**:
  - `Papers.arxiv_2308_09557.VojtasRel.ofLiteralProj` models the projection domain/range shrinkage $\mathrm{dom}(R) = \{x \in A \mid \exists y \in B,\, R(x,y)\}$, $\mathrm{ran}(R) = \{y \in B \mid \exists x \in A,\, R(x,y)\}$.
  - `Papers.arxiv_2308_09557.erratum_sec7_literal_proj_counterexample` constructs free ideals $\mathcal{I} = \mathrm{Fin}$, $\mathcal{J} = \{S \subseteq \mathbb{N} \mid (S \cap \{n \mid \mathrm{Even}\, n\})\text{ finite}\}$, and $\mathcal{K} = \{S \subseteq \mathbb{N} \mid (S \cap \{n \mid \mathrm{Odd}\, n\})\text{ finite}\}$, and proves under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) that $\mathfrak{b}_s(\mathcal{I}, \mathcal{J}, \mathcal{K}) = 1$ and $\mathfrak{b}(\ge_{\mathcal{I}} \restriction (\mathcal{D}_{\mathcal{K}} \times \mathcal{D}_{\mathcal{J}})) = 1$, while
    $$\aleph_0 \le \mathfrak{b}\!\left(\mathrm{ofLiteralProj}\!\left(\ge_{\mathcal{I}} \restriction (\mathcal{D}_{\mathcal{K}} \times \mathcal{D}_{\mathcal{J}})\right)\right) \neq \mathfrak{b}_s(\mathcal{I}, \mathcal{J}, \mathcal{K}).$$

- **Amended formalization**:
  `Papers.arxiv_2308_09557.VojtasRel` (`Papers/arxiv_2308_09557/Defs.lean`) models a Vojtáš relation as an explicit triple `(dom : Set α, ran : Set β, relSet : Set (α × β))` (with relation predicate `VojtasRel.rel`) and restriction operator `VojtasRel.restrict`. With this canonical triple convention, `Papers.arxiv_2308_09557.thm_bSubS_eq_vojtasB_ge` holds unconditionally for all ideals $\mathcal{I}, \mathcal{J}, \mathcal{K}$.

---

### 2. Corollary 5.5 (`paper.tex:1451-1454`): Regularity of $\mathrm{add}_\omega(\mathcal{I})$ for Countably Generated Ideals

- **Source text (`arXiv:2308.09557v1`, `paper.tex:1451-1454`, Corollary 5.5)**:
  Corollary 5.5 states without qualification:
  > The cardinals $\mathfrak{b}_s(\mathcal{I})$, $\mathfrak{b}_\sigma(\mathcal{I})$ and $\mathrm{add}_\omega(\mathcal{I})$ are regular for every ideal $\mathcal{I}$.

- **Note**:
  For any countably generated ideal $\mathcal{I}$ (for instance $\mathcal{I} = \mathrm{Fin}$), Proposition 5.3(2)(c) (`paper.tex:1349`) establishes $\mathrm{add}_\omega(\mathcal{I}) = \infty$, which represents $\min \emptyset$ in $\mathrm{Card} \cup \{\infty\}$ (`paper.tex:748`) rather than a regular cardinal. The source proof of Corollary 5.5 (`paper.tex:1483-1492`) selects a witness family $\mathcal{B} \subseteq \mathcal{I}$ of cardinality $\mathrm{add}_\omega(\mathcal{I})$ and requires $\omega_1 \le \mathrm{add}_\omega(\mathcal{I})$, implicitly assuming $\mathrm{add}_\omega(\mathcal{I}) < \infty$ (equivalently, $\mathcal{I}$ is not countably generated).

- **Lean 4 counterexample (`Papers/arxiv_2308_09557/CardinalBounds.lean`)**:
  - `Papers.arxiv_2308_09557.erratum_cor55_finite_addOmegaOne_eq_top` proves `addOmegaOne (Order.Ideal.finite ℕ) = ⊤` ($\infty$).
  - `Papers.arxiv_2308_09557.erratum_cor55_literal_false` proves under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) that even restricted to free ideals $\mathcal{I}$ on $\mathbb{N}$, it is false that $\mathrm{add}_\omega(\mathcal{I})$ is always equal to a regular cardinal.

- **Amended formalization**:
  Adding the sharp hypothesis `¬ I.IsCountablyGenerated` guarantees `addOmegaOne I < ⊤`. `Papers.arxiv_2308_09557.addOmegaOne_isRegular_of_not_isCountablyGenerated` proves that $\mathrm{add}_\omega(\mathcal{I})$ is a regular cardinal for every non-countably generated ideal $\mathcal{I}$ on $\mathbb{N}$, and `Papers.arxiv_2308_09557.cor_cardinals_isRegular_repaired` bundles this with `bSubSOne_isRegular` and `bSigmaOne_isRegular` (which hold unconditionally for every free ideal on $\mathbb{N}$).

## Source & Attribution

- **Title**: *Spaces not distinguishing ideal pointwise and $\sigma$-uniform convergence*
- **Author(s)**: Rafał Filipów, Adam Kwela
- **Copyright**: Copyright © 2023 Rafał Filipów, Adam Kwela (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09557 (`arXiv:2308.09557v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

- **Scope**: All compiled definitions, notations, propositions, lemmas, theorems, corollaries, examples, and mathematical remarks of Sections 2–9 of `paper.tex` (`arXiv:2308.09557v1`, including the three TikZ implication diagrams `fig:diag-1`, `fig:diag-2`, and `fig:diag-3`) are formalized under `namespace Papers.arxiv_2308_09557` and re-exported by [`Papers/arxiv_2308_09557/`](Papers/arxiv_2308_09557/).
- **Explicit conditional set-theoretic hypotheses**: Three independent set-theoretic statements take explicit hypotheses:
  - `Cardinal.ContinuumHypothesis` ($\mathsf{CH}$, Theorem 6.6(2) in `SierpinskiConvergence.lean`)
  - `Cardinal.addLebesgueNull < Cardinal.boundingNumber` ($\mathrm{add}(\mathcal{N}) < \mathfrak{b}$, Section 5.3 remark in `KnownIdeals.lean` and Proposition 9.1(1)(a) in `DistinguishingSpaces.lean`)
  - `Cardinal.aleph 1 < Cardinal.boundingNumber` ($\aleph_1 < \mathfrak{b}$, Example 5.14 in `KnownIdeals.lean` and Proposition 9.1(1)(b) in `DistinguishingSpaces.lean`)
- **Open problems & source notes**: The two open problems posed in the paper (Section 6.1 Problem, `paper.tex:1971-1973`; Question 9.2, `paper.tex:2435-2437`) are recorded as unformalized open questions rather than axioms. Two literal statement discrepancies in `arXiv:2308.09557v1` (Section 7 Vojtáš domain/range projection vs. prescribed relation triple, and Corollary 5.5 missing $\neg\,\mathcal{I}$ countably generated hypothesis on $\mathrm{add}_\omega(\mathcal{I})$) are documented with formal counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Paper Section | Key Formalized Results |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2308_09557/Defs.lean) | Sec. 2, 5, 7 | Ideal convergences (`IdealTendstoZero`, `TendstoIdealPointwise`, `TendstoIdealUniform`, `TendstoIdealUniformOn`, `TendstoIdealSigmaUniform`, `TendstoIdealQuasiNormal`), `InConvClass`, `nonConv`, `hatPI`, `partI`, `monoI`, `bSubS`, `bSigma`, `addOmega`, `VojtasRel`, `vojtasB`, `succeqRel`, `leOmegaRel`, `leIdealRel`, `ltIdealRel`, `geIdealRel`, `gtIdealRel`, `cSet`, `dSet` |
| [`UniformConvergence.lean`](Papers/arxiv_2308_09557/UniformConvergence.lean) | Sec. 3, Figs. 1–2 | Prop. 3.1 (`prop_easy_implications_one_ideal`), Prop. 3.2 & Fig. 1 (`prop_uniform_implies_pointwise_tfae`), Prop. 3.3 & Fig. 2 (`prop_sigmaUniform_implies_uniform_tfae`), Cors. 3.4–3.6 (`cor_pointwise_vs_uniform_two_ideals_tfae`, `cor_nonConv_uniform_of_ne`, `cor_inConvClass_uniform_iff_finite`, `cor_nonConv_uniform_eq_aleph0`, `cor_inConvClass_pointwise_sigmaUniform_iff`, `cor_nonConv_pointwise_sigmaUniform_eq_min`) |
| [`SigmaUniform.lean`](Papers/arxiv_2308_09557/SigmaUniform.lean) | Sec. 4, Fig. 3 | Thm. 4.2 & Fig. 3 (`thm_pointwise_implies_quasiNormal_necessary`, `thm_quasiNormal_implies_sigmaUniform_necessary`, `thm_pointwise_implies_sigmaUniform_necessary`), Cor. 4.3 (`cor_nonConv_ne_ideal_eq_one`), Prop. 4.4 (`prop_quasiNormal_iUnion_of_card_lt_bSubSOne`, `prop_sigmaUniform_iUnion_of_card_lt_bSigmaOne`), Thm. 4.5 (`thm_discrete_*_iff`), Cor. 4.6 (`cor_nonConv_*_eq_*`) |
| [`CardinalIdentities.lean`](Papers/arxiv_2308_09557/CardinalIdentities.lean) | Sec. 5.0–5.1a | Prop. 5.1 (`prop_monotonicity_of_b_numbers`), Thm. 5.2 (`thm_bSigma_eq_min`, `thm_bSigmaOne_eq_min`), Prop. 5.3(1)(a–d) (`bSubS_inf_eq_one_of_not_le`, `aleph_one_le_bSubS_inf_of_le`, `aleph_one_le_bSubSOne`, `bSubSOne_le_continuum`, `bSubS_finite_eq_boundingNumber`, `prop_bounds_for_bSubS`) |
| [`CardinalBounds.lean`](Papers/arxiv_2308_09557/CardinalBounds.lean) | Sec. 5.1b, 5.1.1 | Prop. 5.3(2–4) (`prop_bounds_for_addOmega`, `prop_bounds_for_bSigma`, `prop_bounds_for_bSigma_bSubS`), Cor. 5.4 (`cor_bounds_for_bSigmaOne`), Cor. 5.5 regularity + counterexample/repair (`bSubSOne_isRegular`, `bSigmaOne_isRegular`, `erratum_cor55_literal_false`, `addOmegaOne_isRegular_of_not_isCountablyGenerated`, `cor_cardinals_isRegular_repaired`), Prop. 5.6 (`prop_addOmegaOne_eq_addStar_of_isPIdeal`), Cor. 5.7 (`cor_bSigmaOne_of_isPIdeal`) |
| [`FubiniProducts.lean`](Papers/arxiv_2308_09557/FubiniProducts.lean) | Sec. 5.2 | Equivalence transport (`*_mapEquiv`, `vojtasB_le_of_galoisTukey`), Lemmas 5.8–5.10, Thm. 5.11 (`thm_bSubSOne_fubiniProd`, `thm_bSigmaOne_fubiniProd`, `thm_addOmegaOne_fubiniProd`, `thm_bnumbers_fubiniProd`), Exm. 5.12 (`exm_addOmegaOne_finite_fubiniProd_finite`), $\{\emptyset\} \otimes \mathrm{Fin}$ identities (`addStar_bot_fubiniProd_finite_eq_boundingNumber`, `bSubSOne_bot_fubiniProd_finite_eq_boundingNumber`) |
| [`KnownIdeals.lean`](Papers/arxiv_2308_09557/KnownIdeals.lean) | Sec. 5.3 | Unconditional $\mathfrak{b}_s(\mathcal{I}_{1/n}) = \mathfrak{b}_s(\mathcal{I}_d) = \mathfrak{b}$, Solecki's ideal $\mathcal{S}$, Thm. 5.13 (`thm_known_ideals_*`, `thm_value_of_bsigma_bs_add_omega_for_known_ideals`), Sec. 5.3 remarks (`remark_zfc_bSigmaOne_eq_bSubSOne_lt_addOmegaOne`, `remark_addNullLtBounding_bSigmaOne_eq_addOmegaOne_lt_bSubSOne`), Exm. 5.14 (`exm_finite_fubiniProd_soleckiIdeal`) |
| [`ArbitraryCardinality.lean`](Papers/arxiv_2308_09557/ArbitraryCardinality.lean) | Sec. 6.0 | Lemmas 6.1–6.2 (`lem_sigmaUniform_of_const_outside_lt_bSigma`, `lem_sigmaUniform_of_point_nhd_lt_bSigma`), Thm. 6.3 (`thm_exists_t4_compact_of_card`), Thm. 6.4 (`thm_exists_separable_seqCompact_countable_isolated` via one-point compactification of Mrówka–Isbell $\Psi$-spaces), Cor. 6.5 (`cor_inConvClass_arbitrary_card`) |
| [`SierpinskiConvergence.lean`](Papers/arxiv_2308_09557/SierpinskiConvergence.lean) | Sec. 6.1 | Thm. 6.6(1) (`thm_sierpinski_inConvClass_botProdFinite`, `thm_sierpinski_inConvClass_mapEquiv_botProdFinite` proved under standard Lean axioms via Kuratowski–Lavrentiev and Egorov), Thm. 6.6(2) under $\mathsf{CH}$ (`thm_exists_uncountable_real_subspace_botProdFinite_of_ch`, `thm_exists_uncountable_real_subspace_of_ch`) |
| [`VojtasRelations.lean`](Papers/arxiv_2308_09557/VojtasRelations.lean) | Sec. 7, Lem. 8.1 | Prop. 7.2 (`isPreorder_succeqPred`), Thm. 7.3 (`thm_bSigma_eq_vojtasB`, `thm_addOmega_eq_vojtasB`, `thm_bSubS_eq_vojtasB_ge`, `thm_bSubS_eq_vojtasB_gt`), Sec. 7 counterexample (`VojtasRel.ofLiteralProj`, `erratum_sec7_literal_proj_counterexample`), Lem. 8.1 (`lem_baireRecip_*_iff`, `lem_cantorCoord_*_iff`) |
| [`RealSubspaces.lean`](Papers/arxiv_2308_09557/RealSubspaces.lean) | Sec. 8.2–8.4 | Thm. 8.2 (`thm_baire_not_inConvClass_pointwise_sigmaUniform`, `thm_cantor_not_inConvClass_quasiNormal_sigmaUniform`, `thm_baire_not_inConvClass_pointwise_quasiNormal`), Rem. 8.3 (`toRealCantor`, `toRealBaire`, `rem_real_subspace_*`), Rem. 8.4 (`mk_dSet_eq_continuum`, `mk_cSet_eq_continuum`, `rem_continuum_real_subspace_*`, `rem_real_subspace_pointwise_sigmaUniform_lt_continuum`), separation bridges |
| [`DistinguishingSpaces.lean`](Papers/arxiv_2308_09557/DistinguishingSpaces.lean) | Sec. 9 | `mapEquiv` invariance, countable-index separation (`exists_real_subspace_separating_*_of_countable`), Prop. 9.1 (`prop_distinguishing_p_sigma_u_of_addNull_lt_b`, `prop_distinguishing_p_qn_of_aleph_one_lt_b`, `prop_distinguishing_qn_sigma_u`, `prop_distinguishing_between_spaces`), limitation remark (`not_bSigmaOne_lt_of_eq_boundingNumber`, `not_bSigmaOne_finite_lt`) |

## Upstream Reusable Modules

Upstream general-purpose formalizations imported from `PaperLib` include `PaperLib.Order.Filter.FreeIdeal`, `PaperLib.Order.Filter.ClassicalIdeals`, `PaperLib.SetTheory.Descriptive.SierpinskiSet`, `PaperLib.SetTheory.Descriptive.SierpinskiTransfinite`, `PaperLib.SetTheory.Descriptive.BaireCantorEmbedding`, `PaperLib.SetTheory.Cardinal.ContinuumInvariants`, `PaperLib.SetTheory.Cardinal.NullAdditivity`, `PaperLib.SetTheory.Cardinal.BartoszynskiAdditivity`, `PaperLib.Topology.SelectionPrinciples.MrowkaIsbell`, and `PaperLib.Topology.Baire.Lavrentiev`.
