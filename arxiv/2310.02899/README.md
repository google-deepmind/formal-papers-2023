# Formalization of `arXiv:2310.02899v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Kalle Koskinen, *"Infinite volume Gibbs states of the generalized mean-field orthoplicial model"* (`arXiv:2310.02899v2`, 2023).

## Source & Attribution

- **Title**: *Infinite volume Gibbs states of the generalized mean-field orthoplicial model*
- **Author(s)**: Kalle Koskinen
- **Copyright**: Copyright © 2023 Kalle Koskinen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02899 (`arXiv:2310.02899v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

Package modules: [`Papers/arxiv_2310_02899/`](Papers/arxiv_2310_02899/), exporting all 20 modules under `namespace Papers.arxiv_2310_02899`:

- `Papers.arxiv_2310_02899.Defs`: macrostate domain `domainA` ($\mathcal{A}$), boundary/closure sets, magnetization and particle number, zero-padding/coordinate projections, local weak convergence `LocallyWeaklyConverges`, `limitingStates`, flag-simplex measures, `microMeasureRaw`, `microPartitionFn`, `microProb`.
- `Papers.arxiv_2310_02899.SimplexBasic`: flag-simplex change of variables, Lebesgue volume, coarea & $\delta$-approximation characterization of `simplexMeasure`, explicit formula and scaling for `microPartitionFn`, boundary magnetization counterexample.
- `Papers.arxiv_2310_02899.KLAndWeakEquiv`: equivalence of local weak convergence on $(\mathbb{N} \to \mathbb{R})$ and `ProbabilityMeasure` convergence, generalized dominated convergence (`thm:general convergence`), Pinsker bound (with exact constant and counterexample to the literal bound), marginal KL supermodularity and exchangeable block bound.
- `Papers.arxiv_2310_02899.MultiDimGartnerEllis`: finite-dimensional Gärtner–Ellis LDP (`hasLDP_gartnerEllis`, `hasLDP_gartnerEllis_of_isRockafellarEssentiallySmooth`).
- `Papers.arxiv_2310_02899.LDPConcentration`: tightness and weak-limit support on `{I = 0}` (`thm:limiting points large deviations`), unique-zero Dirac convergence, and multi-point weight-split bound (`thm:weight split`).
- `Papers.arxiv_2310_02899.MicrocanonicalKernel`: measurability of `microProb`, finite-volume Gibbs mixture `gibbsMixtureProb` and `gibbsMeasure`, half-constrained partition function bounds.
- `Papers.arxiv_2310_02899.MicrocanonicalCut`: `c`-cut decomposition (`microCutACRaw`, `microCutSingRaw`) and repaired upper bound, together with counterexamples to the literal bounds at `main.tex:298` and `main.tex:1174`.
- `Papers.arxiv_2310_02899.LorentzianEntropy`: finite-volume microcanonical entropy `microEntropy`, limiting entropy `limitEntropy`, Lorentzian bivariate polynomial proof of concavity (`thm:microcanonical entropy regularity`), and uniform upper/lower bounds.
- `Papers.arxiv_2310_02899.FreeEnergyBasic`: grand-canonical product states (`grandCanonicalSingle`, `grandCanonicalFin`, `grandCanonicalInf`), Laplace transform of `microPartitionFn`, and grand-canonical free energy convergence.
- `Papers.arxiv_2310_02899.FreeEnergyLegendre`: strict convexity, essential smoothness, Legendre property of `grandCanonicalFreeEnergy`, optimal multipliers `betaOpt`/`muOpt`, and exact Fenchel conjugate (`thm:free energy properties`).
- `Papers.arxiv_2310_02899.EntropyConvergenceGeneral`: locally uniform convergence on compact subsets for sequences of log-concave functions (`thm:entropy convergence`).
- `Papers.arxiv_2310_02899.EntropyConvergence`: locally uniform convergence of `microEntropy` to `limitEntropy` on `domainA` (`thm:limiting microcanonical entropy`).
- `Papers.arxiv_2310_02899.FundamentalInequality`: `c`-cut relative entropy bound, `fundamental_inequality_repaired`, and locally uniform convergence of microcanonical expectations (`thm:locally uniform convergence expectations`).
- `Papers.arxiv_2310_02899.HalfConstrainedAndFullLDP`: log-concavity of the half-constrained bulk integral, half-constrained free energy & LDP (`thm:half-constrained ensemble free energy`), and full free energy & LDP (`thm:full free energy`).
- `Papers.arxiv_2310_02899.CurieWeissExamples`: Curie–Weiss external-field (`cwExternalField`) and zero-field (`cwZeroField`) maximizer classifications, together with counterexamples to the literal derivative expressions at `main.tex:476, 482`.
- `Papers.arxiv_2310_02899.BesselPartition`: angular integral and modified Bessel generating function representations of `microPartitionFn` (`thm:microcanonical partition function integral`), plus counterexample to the literal prefactor at `main.tex:529`.
- `Papers.arxiv_2310_02899.TiltingTaylor`: tilting function `tiltingFn`, overloaded tilting function `overloadedTilting`, finite-type global maximizers `IsMaxOfType`, Taylor expansion and rescaled convergence (`thm:tilting function taylor polynomial`).
- `Papers.arxiv_2310_02899.LaplaceAsymptotics`: exact Laplace asymptotics of local partition weights (`thm:exact asymptotics`) and counterexample to the literal `n^2` and `2` factors at `main.tex:594`.
- `Papers.arxiv_2310_02899.MixtureWeakFull`: full mixture convergence (`thm:mixture weak full`), repaired limiting Gibbs weights `limitingGibbsWeight` with exponent `1 / (2 * k_∞)`, and separation from the literal exponent-`1` weights at `main.tex:650`.
- `Papers.arxiv_2310_02899.MainClassification`: grand-canonical Markov kernel `grandCanonicalInfKernel` and all main classification theorems (`thm:partial limiting point`, `thm:single point`, `ex:CW non-vanishing`, `thm:double point`, `ex:CW vanishing`, `thm:limiting state full`) plus the unconditional non-vacuity witness `nonvacuity_limiting_state_full`.

## Source Correspondence

| Paper Reference (`main.tex`, `arXiv:2310.02899v2`) | Lean 4 Declaration(s) | Module |
| :--- | :--- | :--- |
| Sec. 2 Def (`104–116`): local weak convergence & limiting states | `LocallyWeaklyConverges`, `limitingStates` | `Defs` |
| Lemma `thm:general convergence` (`270–275`) | `tendsto_integral_of_tendsto_probabilityMeasure_of_tendstoUniformlyOn` | `KLAndWeakEquiv` |
| Lemma `thm:fundamental inequality` (`296–300`) | `literal_fundamental_inequality_298_false`, `fundamental_inequality_repaired` | `MicrocanonicalCut`, `FundamentalInequality` |
| Theorem `thm:entropy convergence` (`310–331`) | `tendsto_entropy_of_logConcave_eventually`, `tendstoUniformlyOn_entropy_of_logConcave`, `tendsto_sup_abs_entropy_of_logConcave` | `EntropyConvergenceGeneral` |
| Lemma `thm:microcanonical entropy regularity` (`337–338`) | `concaveOn_log_microPartitionFn`, `concaveOn_microEntropy` | `LorentzianEntropy` |
| Lemma `thm:free energy properties` (`372–384`) | `tendsto_log_laplaceMicroPartitionFn`, `inGamma0_grandCanonicalFreeEnergy`, `isLegendre_grandCanonicalFreeEnergy`, `fenchelConjugate_grandCanonicalFreeEnergy_eq`, `sInf_freeEnergy_add_linear_eq` | `FreeEnergyBasic`, `FreeEnergyLegendre` |
| Lemma `thm:limiting microcanonical entropy` (`390–399`) | `tendstoUniformlyOn_microEntropy`, `tendsto_microEntropy_limitEntropy`, `tendsto_sup_abs_microEntropy_sub_limitEntropy` | `EntropyConvergence` |
| Corollary `thm:locally uniform convergence expectations` (`402–406`) | `tendsto_locallyUniform_microProb_expectation`, `tendsto_sup_abs_microProb_sub_grandCanonicalInf`, `tendstoUniformlyOn_microProb_local_integral` | `FundamentalInequality` |
| Lemma `thm:half-constrained ensemble free energy` (`412–424`) | `tendsto_halfConstrainedFreeEnergy`, `hasLDP_gibbsMixtureProb_linear` | `HalfConstrainedAndFullLDP` |
| Corollary `thm:full free energy` (`430–439`) | `tendsto_gibbsFreeEnergy`, `hasLDP_gibbsMixtureProb` | `HalfConstrainedAndFullLDP` |
| Lemma `thm:partial limiting point` (`449–453, 1375–1377`) | `limitingStates_gibbsMeasure_subset` | `MainClassification` |
| Theorem `thm:single point` (`459–467`) | `locallyWeaklyConverges_gibbsMeasure_of_unique_max` | `MainClassification` |
| Example `ex:CW non-vanishing` (`470–483`) | `existsUnique_globalMaxima_cwExternalField`, `cwExternalField_literal_476_counterexample`, `cwExternalField_literal_482_counterexample`, `locallyWeaklyConverges_cwExternalField` | `CurieWeissExamples`, `MainClassification` |
| Theorem `thm:double point` (`494–502`) | `locallyWeaklyConverges_gibbsMeasure_of_even_double_max` | `MainClassification` |
| Example `ex:CW vanishing` (`505–518`) | `globalMaxima_cwZeroField_of_le`, `globalMaxima_cwZeroField_of_gt`, `locallyWeaklyConverges_cwZeroField_of_le`, `locallyWeaklyConverges_cwZeroField_of_gt` | `CurieWeissExamples`, `MainClassification` |
| Lemma `thm:microcanonical partition function integral` (`524–535`) | `microPartitionFn_eq_bessel_integral`, `microPartitionFn_eq_bessel_integral_exp`, `microPartitionFn_integral_literal_counterexample` | `BesselPartition` |
| Lemma `thm:tilting function taylor polynomial` (`560–576`) | `overloadedTilting_taylor_expansion`, `overloadedTilting_taylor_bound`, `tendsto_rescaled_overloadedTilting` | `TiltingTaylor` |
| Def (`582–586`): maximum of type `k(m^*)` | `IsMaxOfType`, `maxType`, `maximalType`, `maximaOfMaximalType` | `TiltingTaylor` |
| Lemma `thm:exact asymptotics` (`589–596`) | `tendsto_localWeightN`, `exact_asymptotics_literal_594_counterexample` | `LaplaceAsymptotics` |
| Theorem `thm:mixture weak full ` (`619–626`) | `tendsto_gibbsMixtureProb_full`, `tendsto_gibbsMixtureProbMeasure_full` | `MixtureWeakFull` |
| Theorem `thm:limiting state full` (`645–652`) | `locallyWeaklyConverges_gibbsMeasure_full`, `nonvacuity_limiting_state_full`, `limitingGibbsState_ne_literal650` | `MixtureWeakFull`, `MainClassification` |
| Def `def:uniform simplex integral` (`690–695`) | `simplexMeasure`, `integral_nonnegOrthant_coarea`, `tendsto_approxDelta_simplexMeasure` | `Defs`, `SimplexBasic` |
| Defs (`754–781`, `def:microcanonical probability measure rigorous`) | `microMeasureRaw`, `microPartitionFn`, `microProb`, `literal_boundary_measure_wrong_magnetization` | `Defs`, `SimplexBasic` |
| Theorem `thm:relative entropy properties` (`827–853`) | `klDiv_nonneg_of_prob`, `literal_pinsker_844_false`, `integral_sub_le_sqrt_two_mul_klDiv`, `klDiv_marginal_supermodular`, `klDiv_marginal_le_of_first_coords` | `KLAndWeakEquiv` |
| Defs & Thms (`915–1053`): Gärtner–Ellis | `legendreRate`, `isGoodRateFunction_legendreRate`, `hasLDP_gartnerEllis`, `hasLDP_gartnerEllis_of_isRockafellarEssentiallySmooth` | `MultiDimGartnerEllis` |
| Thm `thm:limiting points large deviations` & Cor `thm:weight split` (`1056–1145`) | `support_subset_zeroSet_of_mem_weakLimitPoints`, `tendsto_dirac_of_hasLDP_of_unique_zero`, `tendsto_integral_sub_weight_split` | `LDPConcentration` |

## Formalization Notes

All issues encountered in `main.tex` (`arXiv:2310.02899v2`) are minor repairable discrepancies (Case 1). Each literal discrepancy is witnessed by a verified counterexample in Lean 4 alongside its sharp repaired statement and all downstream consequences:

1. **Fundamental inequality and `n/(n-2)` entropy bound (`main.tex:298`, `main.tex:1174`)**:
   - The intermediate entropy bound at `main.tex:1174` writes `β m + μ ρ + f(β, μ) ≥ n/(n-2) S_n(m, ρ)`, and `thm:fundamental inequality` (`main.tex:296–300`) uses this difference without the `c`-cut singular remainder `ε`. For `n = 4`, `m = 99/100`, `ρ = 1` with `β = betaOpt m ρ`, `μ = muOpt m ρ`, and `I = {0}`, both literal inequalities fail (`literal_entropy_upper_bound_1174_false`, `literal_fundamental_inequality_298_false` in `MicrocanonicalCut.lean`).
   - Repair: decomposing the remaining `c = n - r` coordinates (`c ≥ 2`) into mixed-tail (`microCutACProb`, `microCutACRaw`) and monochromatic-tail (`microCutSingWeight`) parts yields `klDiv_microCutACProb_le`, `microCutSingWeight_le`, and `fundamental_inequality_repaired` in `FundamentalInequality.lean`, which implies `thm:locally uniform convergence expectations` (`tendsto_locallyUniform_microProb_expectation`) unconditionally.

2. **Pinsker inequality constant (`main.tex:844`)**:
   - `thm:relative entropy properties` item 2 (`main.tex:844`) writes `|∫ f dμ - ∫ f dν| ≤ √(D(μ‖ν)/2)` for `‖f‖_∞ ≤ 1`, omitting the factor of `2` inside the square root (since `‖f - g‖_TV` corresponds to `|f| ≤ 1/2` rather than `|f| ≤ 1`). `literal_pinsker_844_false` exhibits a counterexample on `Bool`, while `integral_sub_le_sqrt_two_mul_klDiv` (`KLAndWeakEquiv.lean`) proves the sharp bound `√(2 * D(μ‖ν))`.

3. **Boundary microcanonical measure sign (`main.tex:757`)**:
   - For `(M, N) = (-N, N)`, `main.tex:757` writes `S_{n}(N)` instead of the sign-flipped pushforward `(-·)_* S_n(N)` (whose magnetization is `-N` rather than `+N`). `literal_boundary_measure_wrong_magnetization` (`SimplexBasic.lean`) records this distinction; `microMeasureRaw` (`Defs.lean`) uses the pushforward `(simplexMeasure (Fin n) N).map (fun x i ↦ -x i)` at `M = -N`.

4. **Microcanonical partition integral prefactors and Laplace asymptotics (`main.tex:529`, `549`, `594`, `603`, `1448`)**:
   - `thm:microcanonical partition function integral` (`main.tex:529`, and `eq:laplace type integral` at `main.tex:549`) includes an extra `n^2` in the denominator (giving `1/4` instead of `1` at `n = 2`, `m = 0`, `ρ = 1`; witnessed by `microPartitionFn_integral_literal_counterexample` in `BesselPartition.lean`). Removing the spurious `n^2` gives the exact identity `microPartitionFn_eq_bessel_integral` / `microPartitionFn_eq_bessel_integral_exp`.
   - `thm:exact asymptotics` (`main.tex:594`, `603`) includes an extra `n^2` in the normalizing factor (reflecting `main.tex:529`) and an extra factor of `2` in the limit because folding `[0, π]²` (`[0, π/2]² ∪ [π/2, π]²`, two quadrants) into `[-π/2, π/2]²` (four quadrants) at `main.tex:1448` drops a factor of `1/2`. `exact_asymptotics_literal_594_counterexample` (`LaplaceAsymptotics.lean`) refutes both the literal `n^2` scaling and the missing `1/2` factor, while `tendsto_localWeightN` establishes the exact limit `limitingWeightIntegral`.

5. **Full limiting Gibbs state weight exponent (`main.tex:650`)**:
   - `thm:limiting state full` (`main.tex:650`) writes `|(\psi^g)^{(2 k_∞)}(m^*)|^{-1}` in the mixture weights rather than `|(\psi^g)^{(2 k_∞)}(m^*)|^{-1/(2 k_∞)}`, which also violates invariance under shifting `2 k_∞ = 2` scaling in `thm:exact asymptotics`. `limitingGibbsState_ne_literal650` (`MixtureWeakFull.lean`) separates the true limiting state `limitingGibbsState` from the literal exponent-`1` expression `literalLimitingGibbsState650` on the asymmetric quintic potential `counterexample650Potential`, and `locallyWeaklyConverges_gibbsMeasure_full` (`MainClassification.lean`) proves the theorem with the exact exponent `1 / (2 * k_∞)`.

6. **Curie–Weiss non-vanishing external field third derivative and sign (`main.tex:476`, `482`)**:
   - At `main.tex:476`, the denominator exponent of `(1 - m^2)` in `(\psi^g)'''(m)` is written as `5/3` instead of `5/2`; at `main.tex:482`, the sign conclusion from `(\psi^g)'''(m) < 0` is printed as `\partial[\psi^g](m) < 0` on `(0, 1]` instead of `\partial^3[\psi^g](m) < 0` on `(0, 1)` (before deducing that `\partial[\psi^g]` is strictly concave). Both are witnessed by `cwExternalField_literal_476_counterexample` and `cwExternalField_literal_482_counterexample` (`CurieWeissExamples.lean`), while `iteratedDeriv_three_tiltingFn_cwExternalField_neg` and `existsUnique_globalMaxima_cwExternalField` prove the unique maximizer and `locallyWeaklyConverges_cwExternalField` proves the full convergence claim.

7. **Minor algebraic and definition typos (`main.tex:566`, `616`, `624`, `630`, `917`, `964`, `971`)**:
   - `main.tex:566` omits `\alpha_1 \in \{2, 3\}` in `\sum_{|\alpha| = 3, \alpha_1 \notin \{2, 3\}}`, dropping non-vanishing mixed third-order remainder terms such as `(2, 1, 0)` and `(2, 0, 1)` (`tilting_taylor_literal_566_false` in `TiltingTaylor.lean`; `overloadedTilting_taylor_expansion` expands `tiltingFn g` in `u` and the angular excess in `(θ₁, θ₂)` separately to avoid cross terms).
   - `main.tex:616` and `main.tex:624` omit the superscript `*` on `M_\infty^*(\psi^g)` (`maximaOfMaximalType`), printing `\mathcal{M}_\infty(\psi^g)` and `M_\infty(\psi^g)`.
   - `main.tex:630` prints `- \partial_3^2[\psi^g](m^*, 0, 0) = - ...` with an extraneous minus sign on the LHS (`tiltingPartial33_literal_630_false` in `TiltingTaylor.lean`; `tiltingPartial33_neg` proves `\partial_3^2[\psi^g](m^*, 0, 0) < 0`).
   - `main.tex:917` states `I(x) < \infty` for all `x \in X` in the definition of a rate function rather than allowing `[0, \infty]`-valued good rate functions (`legendreRate_literal_917_counterexample` in `MultiDimGartnerEllis.lean`; we use `TauCeti.Probability.IsGoodRateFunction`).
   - `main.tex:964` prints codomain `(0, \infty]` instead of `(-\infty, \infty]` in Gärtner–Ellis (and omits properness, convexity, and `0 \in \operatorname{int}(\mathcal{D}(\Lambda))` from the theorem statement; `cgf_zero_eq_zero_not_pos` proves `\Lambda(0) = 0 \notin (0, \infty]`).
   - `main.tex:971` defines a Legendre-type function as `"strictly concave"` instead of strictly convex on `\operatorname{int}(\mathcal{D}(\Lambda))` (`legendre_type_literal_971_counterexample` in `MultiDimGartnerEllis.lean`).

## Verification

- Built target `'Papers.arxiv_2310_02899'` with `lake build --no-ansi -q` (zero `sorry`s, standard Lean axioms only).
- Verified `thm:single point` is generalized to `ContinuousOn g (Icc (-1) 1)` (covering `C^1([-1, 1])` as a special case) and verified all joint hypotheses of `thm:limiting state full` via `nonvacuity_limiting_state_full`.
