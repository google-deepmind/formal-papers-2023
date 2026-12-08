# A Measure-Theoretic Axiomatisation of Causality (`arXiv:2305.17139v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Junhyung Park, Simon Buchholz, Bernhard Schölkopf, Krikamol Muandet
- **Title**: *A Measure-Theoretic Axiomatisation of Causality*
- **Source**: `arXiv:2305.17139v3` (`https://arxiv.org/abs/2305.17139`), Advances in Neural
  Information Processing Systems 36 (NeurIPS 2023)

All declarations reside in `namespace Papers.arxiv_2305_17139` and are proved under **standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom or megatheorem axioms
and zero unproved conjecture hypotheses.

---

## Scope & Mathematical Summary

Park, Buchholz, Schölkopf, and Muandet propose *causal spaces* as a measure-theoretic foundation for
causality in the spirit of Kolmogorov's probability spaces. Over an arbitrary index set $T$ and
measurable state spaces $(E_t)_{t \in T}$ with product space $(\Omega, \mathscr{H}) = \prod_{t \in T} (E_t, \mathscr{E}_t)$
and coordinate sub-$\sigma$-algebras $\mathscr{H}_S$ (`MeasureTheory.cylinderEvents`), a causal space
$(\Omega, \mathscr{H}, \mathbb{P}, \mathbb{K})$ (`ProbabilityTheory.CausalSpace`) pairs an
observational probability measure $\mathbb{P}$ (`C.obs`) with a family of Markov *causal kernels*
$K_S : (\Omega, \mathscr{H}_S) \leadsto (\Omega, \mathscr{H})$ (`C.kernel S`, $S \subseteq T$)
governed by two axioms:
1. $K_\emptyset(\omega, A) = \mathbb{P}(A)$ for all $\omega \in \Omega$ and $A \in \mathscr{H}$;
2. $K_S(\omega, A \cap B) = \mathbf{1}_A(\omega)\,K_S(\omega, B)$ for all $\omega \in \Omega$,
   $A \in \mathscr{H}_S$, and $B \in \mathscr{H}$.

This formalization covers all compiled mathematical definitions, constructions, remarks, worked
examples, lemmas, theorems, and corollaries in Sections 1–5 and Appendices A–F of
`neurips2023_final.tex` (`arXiv:2305.17139v3`):

- **Causal spaces and soft interventions (Section 2 & Appendix F)**: product sub-$\sigma$-algebras
  `MeasureTheory.cylinderEvents`, cylinder generating sets and projections (`isFiniteCylinderOn`,
  `projSU`), `ProbabilityTheory.CausalSpace` (Definition 2.2) with causal-kernel consequences,
  `SubCausalMechanism`, interventional probability measures `CausalSpace.interveneObs` and soft
  interventional causal kernels `doSoftKernel` (Definition 2.3), Remark 2.4 identities
  (`interveneObs_empty`, `interveneObs_apply_of_measurableSet`), and Theorem 2.6 (`softIntervene`)
  proving that intervening on $\mathscr{H}_U$ via $(\mathbb{Q}, \mathbb{L})$ yields a valid causal
  space.
- **Existing frameworks as special cases (Section 3)**:
  - *Finite acyclic structural causal models (Section 3.1)*: `AcyclicSCM` over `Digraph.IsAcyclic`
    (Definition 3.1), unique observational and interventional fixed-point structural-equation
    solvers (`AcyclicSCM.solveObs`, `AcyclicSCM.solve`), canonical embedding
    `AcyclicSCM.toCausalSpace` matching pushforward observational and interventional distributions
    (`toCausalSpace_obs_pi`, `toCausalSpace_obs_prefix_pi`, `toCausalSpace_kernel_pi`), uniqueness
    on cylinder rectangles (`eq_toCausalSpace_of_pi`), and Remark 3.2(iii) establishing universal
    Effectiveness (`satisfiesEffectiveness`) alongside explicit counterexamples to Galles–Pearl
    Composition (`exists_acyclicSCM_not_satisfiesComposition`) and Reversibility (including the
    explicit disproof of Reversibility at $S = \emptyset$ on Example 4.2 `riceMarketCausalSpace` in
    `ConfoundersAndCycles.lean`).
  - *Potential outcomes / Rubin causal model (Section 3.2)*: `PotentialOutcomesModel` and its
    three-coordinate causal space `PotentialOutcomesModel.toCausalSpace` on
    `∀ i : Fin 3, POFiber Z Y X i` ($\mathcal{Z} \times \mathcal{Y} \times \mathcal{X}$),
    consistency (`observedOutcome_eq_realizedOutcome`), observational rectangle and
    treatment-intervention kernel laws (`toCausalSpace_obs_rect`, `toCausalSpace_kernel_singleton_zero`),
    and exact recovery of `ProbabilityTheory.avgTreatmentEffect` and integrated
    `ProbabilityTheory.condAvgTreatmentEffect` from interventional expectations
    (`interveneObs_integral_sub_eq_avgTreatmentEffect`,
    `integral_condAvgTreatmentEffect_covariate_eq_interveneObs_sub`).
- **Confounders, cyclic causality, and continuous-time stochastic processes (Section 4)**:
  - *Example 2.5 & Appendix D (`altitudeTempCausalSpace`)*: bivariate Gaussian causal space for
    altitude and temperature (`AltitudeTemperature.lean`), proving observational moments,
    interventional marginals, active altitude-to-temperature effect, trivial temperature-to-altitude
    kernel, global source property of altitude (`altitudeTempCausalSpace_isGlobalSource_zero`), and
    non-source property of temperature (`altitudeTempCausalSpace_not_isSourceOn_one_zero`).
  - *Example 4.1 (`iceCreamSharkCausalSpace`)*: positively correlated bivariate Gaussian variables
    (`¬ IndepFun`) with trivial causal kernels in both directions (confounding without latent
    variables in the causal space, in `ConfoundersAndCycles.lean`).
  - *Example 4.2 & Remark 3.2(iii) (`riceMarketCausalSpace`)*: negatively correlated Gaussian
    supply–price model with mutual active causal effects in both directions (cyclic causation),
    proved to violate Reversibility already at $S = \emptyset$
    (`riceMarketCausalSpace_not_reversibility_at_empty`,
    `riceMarketCausalSpace_not_satisfiesReversibility` in `ConfoundersAndCycles.lean`).
  - *Section 4.3 (`RespectsTime`, `brownianCausalSpace`, Definition 4.3, Example 4.4 & Remark 4.5)*:
    time-respecting causal spaces over ordered time sets, construction of the continuous-time Wiener
    causal space on `ℝ≥0 × Unit → ℝ` via pathwise splicing of `gluedWienerProcess` on
    `stdWienerInfinitePi`, proof of `RespectsTime` and forward/backward Gaussian interventional
    marginals, and proof that every past time $t < t_0$ has an active causal effect on $t_0$ while
    being screened off (`HasNoCausalEffectGiven`) by every intermediate time $t' \in (t, t_0)$.
- **Causal effects, hard interventions, sources, valid adjustments, and counterfactuals
  (Appendices B–F)**:
  - *Appendix B*: unconditional and conditional no-effect, active, dormant, and causal-effect
    predicates (Definitions B.1 & B.4, building on `CausalSpace.HasNoCausalEffect*` and
    defining `HasNoCausalEffectGivenEvent` / `HasNoCausalEffectGiven`) and all properties in
    Remarks B.2 and B.5, plus trivial causal kernels (`IsTrivialCausalKernel`, Definition B.3).
  - *Appendix C*: Remark C.1 kernel identities (including sequential disjoint intervention
    `interveneObs_softIntervene_of_disjoint`), hard interventions (`hardSubMechanism`,
    `hardIntervene`, Definition C.2), unique characterization and kernel formula (Theorem C.3) with
    canonical bridge `hardIntervene_eq_intervene`, post-intervention causal-effect invariance and
    dormant-effect activation (Lemmas C.4 & C.5), conditional causal-effect preservation under soft
    interventions on conditioning coordinates (Lemma C.6), and preservation of `RespectsTime` under
    hard interventions (Theorem C.7).
  - *Appendix D*: local and global source $\sigma$-algebras (`CausalSpace.IsLocalSource`,
    `IsSourceOn`, `IsGlobalSource`, Definition D.1), upward/downward non-heredity counterexamples,
    creation of global sources via soft and factorized hard interventions (Theorem D.2), and
    observational identifiability via valid adjustments (Lemma D.3, Remark D.4
    `interveneObs_eq_of_le_cylinderEvents`, and Corollary D.5, with the positivity/overlap
    qualification documented under `## Formalization Notes` below).
  - *Appendix E*: interventional counterfactual causal spaces (`CounterfactualCausalSpace`,
    Definition E.1), specialization to `ProbabilityTheory.CausalSpace` at $\mathscr{F} = \bot$, and
    canonical construction on standard Borel spaces (`CounterfactualCausalSpace.ofStandardBorel`).
    Uncompiled `%`-commented draft lines in `neurips2023_final.tex` (lines 748–763 and 826–893) are
    excluded.

---

## Section-to-Module Mapping

| Paper Section (`neurips2023_final.tex`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Core structures & predicates (Defs. 2.3, 3.1, 4.3, B.1, B.3, B.4, E.1 & Sec. 3.2) | `Papers/arxiv_2305_17139/Defs.lean` | `isFiniteCylinderOn`, `projSU`, `SubCausalMechanism`, `HasCausalEffectOnEvent`, `IsTrivialCausalKernel`, `HasNoCausalEffectGivenEvent`, `HasNoCausalEffectGiven`, `RespectsTime`, `CounterfactualCausalSpace`, `AcyclicSCM`, `POFiber`, `PotentialOutcomesModel` |
| Section 2, Defs. 2.2, 2.3, Rem. 2.4, Thm. 2.6 & App. F proof | `Papers/arxiv_2305_17139/CausalSpace.lean` | `cylinderEvents_eq_generateFrom_cylinders`, `interveneObs_empty`, `interveneObs_apply_of_measurableSet`, `SubCausalMechanism.toSubspaceCausalSpace`, `doSoftKernel`, `softIntervene`, `buildExogenousCausalSpace` |
| Appendix B, Defs. B.1, B.3, B.4, Rems. B.2, B.5 | `Papers/arxiv_2305_17139/CausalEffect.lean` | `hasNoCausalEffect_apply_eq_obs`, `hasActiveCausalEffectSigma_of_inf_ne_bot`, `isTrivialCausalKernel_apply_inter`, `isTrivialCausalKernel_eq_of_same_obs`, `hasNoCausalEffectGiven_empty_iff`, `exists_hasActiveCausalEffect_and_hasNoCausalEffectGivenEvent` |
| Appendix C, Rem. C.1, Def. C.2, Thms. C.3, C.7, Lems. C.4, C.5, C.6 & App. F proofs | `Papers/arxiv_2305_17139/HardIntervention.lean` | `doSoftKernel_of_subset`, `doSoftKernel_eq_comp_of_subset`, `interveneObs_softIntervene_of_disjoint`, `hardSubMechanism`, `hardIntervene`, `hardIntervene_eq_intervene`, `doHardKernel_apply`, `exists_hardIntervene_hasActiveCausalEffect_of_dormant`, `hasNoCausalEffectGivenEvent_softIntervene`, `respectsTime_hardIntervene` |
| Appendix D, Def. D.1, Thm. D.2, Lem. D.3, Rem. D.4, Cor. D.5 & App. F proof | `Papers/arxiv_2305_17139/Sources.lean` | `isLocalSource_iff_forall_setLIntegral_eq`, `softIntervene_isGlobalSource`, `hardIntervene_isGlobalSource_of_subset`, `interveneObs_eq_of_validAdjustment`, `interveneObs_eq_of_le_cylinderEvents`, `interveneObs_eq_of_validAdjustment_coord`, `exists_localSource_not_identifiable_without_ac` |
| Appendix E, Def. E.1 | `Papers/arxiv_2305_17139/Counterfactuals.lean` | `CounterfactualCausalSpace.nonempty_space`, `CounterfactualCausalSpace.K_empty_bot`, `CounterfactualCausalSpace.toCausalSpace`, `CounterfactualCausalSpace.ofStandardBorel` |
| Section 3.1, Def. 3.1 & Rem. 3.2(iii) | `Papers/arxiv_2305_17139/SCM.lean` | `AcyclicSCM.solveObs`, `AcyclicSCM.solve`, `AcyclicSCM.toCausalSpace`, `AcyclicSCM.eq_toCausalSpace_of_pi`, `exists_acyclicSCM_not_satisfiesComposition`, `satisfiesEffectiveness`, `exists_causalSpace_not_satisfiesReversibility` |
| Section 3.2, Potential Outcomes framework | `Papers/arxiv_2305_17139/PotentialOutcomes.lean` | `PotentialOutcomesModel.observedOutcome_eq_realizedOutcome`, `PotentialOutcomesModel.toCausalSpace`, `PotentialOutcomesModel.toCausalSpace_obs_rect`, `PotentialOutcomesModel.toCausalSpace_kernel_singleton_zero`, `PotentialOutcomesModel.interveneObs_integral_sub_eq_avgTreatmentEffect`, `PotentialOutcomesModel.integral_condAvgTreatmentEffect_covariate_eq_interveneObs_sub` |
| Two-coordinate causal space & bivariate Gaussian helpers | `Papers/arxiv_2305_17139/TwoCoordGaussian.lean` | `twoCoordCausalSpace`, `twoCoordCausalSpace_isTrivialCausalKernel_zero`, `twoCoordCausalSpace_isTrivialCausalKernel_one`, `gaussianKernel`, `bivariateGaussianPi` |
| Section 2, Ex. 2.5 & Appendix D (Ex. 2.5 sources) | `Papers/arxiv_2305_17139/AltitudeTemperature.lean` | `altitudeTempCausalSpace`, `altitudeTempCausalSpace_obs_map_fst`, `altitudeTempCausalSpace_mean`, `altitudeTempCausalSpace_cov`, `altitudeTempCausalSpace_interveneObs_zero_dirac`, `altitudeTempCausalSpace_isGlobalSource_zero`, `altitudeTempCausalSpace_not_isSourceOn_one_zero` |
| Sections 4.1–4.2 (Exs. 4.1, 4.2) & Rem. 3.2(iii) | `Papers/arxiv_2305_17139/ConfoundersAndCycles.lean` | `iceCreamSharkCausalSpace`, `iceCreamSharkCausalSpace_not_indepFun`, `riceMarketCausalSpace`, `riceMarketCausalSpace_mutual_active`, `riceMarketCausalSpace_not_reversibility_at_empty`, `riceMarketCausalSpace_not_satisfiesReversibility` |
| Section 4.3, Ex. 4.4 & Rem. 4.5 | `Papers/arxiv_2305_17139/BrownianMotion.lean` | `HasMaxIntervened`, `brownianSplice`, `brownianCausalSpace`, `brownianCausalSpace_respectsTime`, `brownianCausalSpace_kernel_lt`, `brownianCausalSpace_kernel_gt`, `brownianCausalSpace_active_and_screened_off` |
| Top-level export | `Papers/arxiv_2305_17139/` | Re-exports all twelve modules |

---

## Upstream Carriers Reused

- **Mathlib**: `MeasurableSpace.pi`, `MeasureTheory.Measure.pi`, `Set.domRestrict`,
  `ProbabilityTheory.Kernel`, `ProbabilityTheory.IsMarkovKernel`, `ProbabilityTheory.condExpKernel`,
  `MeasureTheory.condExp` (`P⟦A | m⟧`), `ProbabilityTheory.IndepFun`,
  `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`,
  `ProbabilityTheory.IsGaussian`.
- **TauCeti**: `MeasurableSpace.sup_eq_generateFrom_inter_measurableSet`,
  `MeasurableSpace.isPiSystem_inter_measurableSet` (`TauCeti.MeasureTheory.MeasurableSpace.Sup`),
  `MeasureTheory.Measure.ext_pi` (`TauCeti.MeasureTheory.Constructions.Pi`).
- **PaperLib**: `ProbabilityTheory.CausalSpace`, `MeasureTheory.cylinderEvents`,
  `ProbabilityTheory.patchConfig`, `ProbabilityTheory.CausalSpace.interveneObs`,
  `ProbabilityTheory.CausalSpace.intervene`, `ProbabilityTheory.CausalSpace.HasNoCausalEffect`,
  `ProbabilityTheory.CausalSpace.HasActiveCausalEffect`,
  `ProbabilityTheory.CausalSpace.HasDormantCausalEffect`,
  `ProbabilityTheory.CausalSpace.HasNoCausalEffectSigma`,
  `ProbabilityTheory.CausalSpace.HasActiveCausalEffectSigma`,
  `ProbabilityTheory.CausalSpace.HasDormantCausalEffectSigma`,
  `ProbabilityTheory.CausalSpace.IsLocalSource`, `ProbabilityTheory.CausalSpace.IsSourceOn`,
  `ProbabilityTheory.CausalSpace.IsGlobalSource`,
  `ProbabilityTheory.CausalSpace.isGlobalSource_intervene`
  (`PaperLib.Statistics.Causal.CausalSpace`); `Digraph`, `Digraph.IsAcyclic`,
  `Digraph.isAcyclic_iff_exists_equiv_fin` (`PaperLib.Combinatorics.Digraph.Acyclic`);
  `ProbabilityTheory.realizedOutcome`, `ProbabilityTheory.avgTreatmentEffect`,
  `ProbabilityTheory.condAvgTreatmentEffect` (`PaperLib.Statistics.Causal.PotentialOutcome`);
  and `ProbabilityTheory.stdWienerInfinitePi`, `ProbabilityTheory.gluedWienerProcess`,
  `ProbabilityTheory.hasLaw_sub_gluedWienerProcess`
  (`PaperLib.Probability.FunctionalLimit.Donsker`).

---

## Formalization Notes

### Overlap ($\mathbb{Q} \ll \mathbb{P}|_{\mathscr{H}_U}$) in Observational Identifiability from a Local Source (`neurips2023_final.tex`, lines 684–685 & Corollary D.5(a), lines 705–713, `arXiv:2305.17139v3`)

In Appendix D, the discussion preceding Lemma D.3 (`neurips2023_final.tex:684-685`)
and Corollary D.5(a) (`neurips2023_final.tex:705-713`) state that if
$\mathscr{H}_U$ is a local source of $A$ (respectively, of $\mathscr{H}_V$, together with condition
(i) of Lemma D.3 for $\mathscr{G} = \mathscr{H}_V$), then $\mathbb{P}^{\mathrm{do}(U,\mathbb{Q})}(A)$
is determined by $\mathbb{P}$ and $\mathbb{Q}$.

Because Definition D.1 (`neurips2023_final.tex:670`) defines a local source by
requiring $K_U(\cdot, A)$ to be a version of the conditional probability
$\mathbb{P}_{\mathscr{H}_U}(\cdot, A)$ — which is unique only
$\mathbb{P}|_{\mathscr{H}_U}$-almost everywhere — substituting $\mathbb{P}_{\mathscr{H}_U}(\omega, A)$
for $K_U(\omega, A)$ inside $\int \mathbb{Q}(d\omega)\,K_U(\omega, A)$ requires the standard causal
positivity / overlap condition $\mathbb{Q} \ll \mathbb{P}|_{\mathscr{H}_U}$. Without this overlap
assumption, two causal spaces sharing the same observational distribution $\mathbb{P}$ can both have
$\mathscr{H}_U$ as a local source of $\mathscr{H}_V$ (and share a common
$(\mathscr{H}_U \vee \mathscr{H}_V)$-measurable version of the interventional conditional
probability) yet disagree on a $\mathbb{P}$-null set in $\mathscr{H}_U$ charged by $\mathbb{Q}$,
yielding distinct interventional probabilities $\mathbb{P}^{\mathrm{do}(U,\mathbb{Q})}(A)$. By
contrast, the zero-effect case (Corollary D.5(b)) and the interventional-determinism case
$V \subseteq U$ (Remark D.4 / Corollary D.5(c)) hold pointwise everywhere without any absolute
continuity hypothesis.

- **Counterexample in Lean**:
  `Papers.arxiv_2305_17139.exists_localSource_not_identifiable_without_ac`
  (`Papers/arxiv_2305_17139/Sources.lean`) constructs two causal spaces `C₁, C₂` on `Fin 2 → Bool`
  with identical observational law $\mathbb{P} = \delta_{(\mathrm{false},\mathrm{false})}$,
  $U = \{0\}$, $V = \{1\}$, $A = \{\omega \mid \omega_1 = \mathrm{true}\} \in \mathscr{H}_{\{1\}}$,
  and $\mathbb{Q} = \delta_{(\mathrm{true},\mathrm{false})}|_{\mathscr{H}_{\{0\}}}$ satisfying both
  local-source and Lemma D.3(i) hypotheses, while
  `C₁.interveneObs {0} Q A = 1 ≠ 0 = C₂.interveneObs {0} Q A`.
- **Repaired statements in Lean** (`Papers/arxiv_2305_17139/Sources.lean`):
  - Local-source base case under `Q ≪ C.obs.trim cylinderEvents_le_pi`:
    `interveneObs_apply_of_isLocalSource` and `interveneObs_eq_of_isLocalSource`.
  - Unconditional zero-effect base case: `interveneObs_apply_of_hasNoCausalEffect`.
  - Valid adjustment (Lemma D.3), Remark D.4, and Corollary D.5(a)–(c) (with overlap
    `Q ≪ C₁.obs.trim cylinderEvents_le_pi` in branch (a) and unconditional branches (b)–(c)):
    `interveneObs_real_eq_integral_of_validAdjustment`, `interveneObs_eq_of_validAdjustment`,
    `condExp_interveneObs_sup_of_le_cylinderEvents`, `interveneObs_eq_of_le_cylinderEvents`, and
    `interveneObs_eq_of_validAdjustment_coord`.

---

## Source & Attribution

- **Title**: *A Measure-Theoretic Axiomatisation of Causality*
- **Authors / Creators**: Junhyung Park, Simon Buchholz, Bernhard Schölkopf, Krikamol Muandet
- **Copyright Notice**: Copyright © 2023 Junhyung Park, Simon Buchholz, Bernhard Schölkopf,
  Krikamol Muandet (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2305.17139> (`arXiv:2305.17139v3`); Advances in Neural
  Information Processing Systems 36 (NeurIPS 2023); `arXiv cs.AI (2023)`.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical summary: <https://creativecommons.org/licenses/by/4.0/>; full legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>.
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0
  (<https://creativecommons.org/licenses/by/4.0/legalcode>), the source work is provided "as-is"
  and "as-available" without representations or warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_17139/` and
  `Papers/arxiv_2305_17139/*.lean`, together with `README.md` (`## Formalization Notes`), are an
  AI-generated formalization adapted from the `arXiv:2305.17139v3` preprint, translating its
  mathematical definitions, examples, remarks, lemmas, theorems, corollaries, and proofs into
  machine-checked Lean 4 code.
- **Non-Endorsement Notice**: Nothing in this formalization constitutes or implies support,
  approval, or endorsement by the original authors or attribution parties.
