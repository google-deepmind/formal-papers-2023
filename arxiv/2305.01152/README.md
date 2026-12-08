# Measurement-based Close-in Path Loss Modeling with Diffraction for Rural Long-distance Communications

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jaedon Park, Hong-Bae Jeon, Jungho Cho, and Chan-Byoung Chae, *Measurement-based Close-in Path Loss Modeling with Diffraction for Rural Long-distance Communications*, `arXiv:2305.01152v1`.

## Source & Attribution

- **Title**: *Measurement-based Close-in Path Loss Modeling with Diffraction for Rural Long-distance Communications*
- **Author(s)**: Jaedon Park, Hong-Bae Jeon, Jungho Cho, Chan-Byoung Chae
- **Copyright**: Copyright © 2023 Jaedon Park, Hong-Bae Jeon, Jungho Cho, Chan-Byoung Chae (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01152 (`arXiv:2305.01152v1`); arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Mathematical Overview & Scope

All theorems in this formalization are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no custom axioms.

### Mathematical Content

1. **Shared Canonical Carriers & Definitions (`Defs.lean`)**:
   - Defines free-space path loss (`fspl`) via `RadioPropagation.fsplDB`, general close-in path loss without and with diffraction (`ciPathLossGeneral`, `ciPathLossGeneralDiff`), the `1` m GHz reference intercept (`ciBaselineConst = 32.4`, `ciBaseIntercept`) via `RadioPropagation.amplitudeToDecibel`, the `1` m close-in path loss models without and with diffraction (`ciPathLoss`, `ciPathLossDiff`, `excessPathLossDiff`) via `RadioPropagation.toDecibel`, and their Gaussian shadow-fading distributions (`ciPathLossGeneralLaw`, `ciPathLossLaw`, `ciPathLossDiffLaw`) via `ProbabilityTheory.gaussianReal`.
   - Defines the logarithmic distance design vector (`ciDesignDist`), linear predictor (`ciEstimatedVec`), sum and mean squared error objectives (`ciSSE`, `ciMSE`), $2 \times 2$ Gram matrix (`ciGramMatrix`) via `ProbabilityTheory.gramMatrix` and `ProbabilityTheory.designMatrixTwo`, normal-equation right-hand side (`ciNormalRhs`), two-parameter and fixed-$\alpha$ least-squares estimators (`ciLeastSquaresVec`, `ciPleEstimate`, `ciAlphaEstimate`, `ciFixedAlphaPleEstimate`), and channel-sounding link-budget primitives (`rxAfterLnaDbm`, `maxMeasurablePathLossDb`).

2. **Close-In (CI) Path Loss Models with Diffraction (Section II, `PathLossModel.lean`)**:
   - Bridges `fspl`, `ciPathLossGeneral`, `ciPathLoss`, and `ciPathLossDiff` directly to `RadioPropagation.fsplDB`, `RadioPropagation.amplitudeToDecibel`, and `RadioPropagation.toDecibel`.
   - Proves reference-distance reductions at $d = d_0$ and $d = 1\text{ m}$, exact free-space reduction for `nCI = 2` (`ciPathLossGeneral_freeSpace_eq`), GHz carrier decompositions (`ciPathLossGeneral_ghz_eq`, `ciPathLossGeneralDiff_ghz_eq`), and rigorous interval bounds showing that $32.44 < 20 \log_{10}(4\pi \cdot 10^9 / c) < 32.45$ (within $0.04$ to $0.05\text{ dB}$ of `32.4` dB, strictly closer to `32.4` than `32.5`) for all $299{,}792{,}458 \le c \le 300{,}000{,}000\text{ m/s}$ (`fspl_one_ghz_bounds`, `fspl_one_ghz_tight_bounds`, `ciPathLossGeneral_ghz_approx_ciPathLoss`).
   - Proves diffraction parameter reductions ($\alpha = 0$, $\phi = 0$, $\alpha = 1$), excess path loss cancellation and cross-frequency invariance beyond $1\text{ m}$ (`ciPathLoss_excess_indep_freq`, `ciPathLossDiff_sub_at_one_meter`, `ciPathLossDiff_freq_diff`, `ciPathLossDiff_excess_indep_freq`), strict monotonicity in $d$ and $\phi$, and Gaussian pushforward laws, expectations, and variances for all three CI models.

3. **Ordinary Least-Squares Estimation with Fixed Reference Intercept (Section III & Appendix A, `LeastSquaresRegression.lean`)**:
   - Over arbitrary finite sample index types `[Fintype ι]` (including `Fin N`), bridges `ciSSE`, `ciMSE`, and `ciLeastSquaresVec` to `ProbabilityTheory.olsObjective`, `Statistics.sampleMSE`, `ProbabilityTheory.multipleOlsEstimate`, `ProbabilityTheory.olsTwoEstimate₁`, and `ProbabilityTheory.olsTwoEstimate₂`.
   - Proves partial derivative formulas for both `ciSSE` and `ciMSE` with respect to $B = n_{\mathrm{CI}}$ and $C = \alpha$, equivalence of stationary points with the $2 \times 2$ normal equations and global `IsMinOn` optimality (`ciMSE_partialDeriv_eq_zero_iff_isMinOn`), matrix-inverse and Cramer's rule closed-form estimators (`ciGramMatrix_inv_eq_smul_adjugate`, `ciPleEstimate_eq_cramer`, `ciAlphaEstimate_eq_cramer`), Pythagorean quadratic excess decomposition (`ciSSE_eq_min_add_quadratic`), strict SSE and MSE improvement over zero-diffraction regression when $\widehat{\alpha} \ne 0$ (`ciSSE_lt_zero_diffraction_of_alpha_ne_zero`, `ciMSE_lt_zero_diffraction_of_alpha_ne_zero`), PLE shift identities (`ciPleEstimate_eq_sub_alpha_mul`), exact noiseless recovery, fixed-$\alpha$ single-parameter PLE optimality (`ciFixedAlphaPleEstimate_optimality`), physical log-distance design specializations (`ciDesignDist`, `isMinOn_ciMSE_ciPathLoss_iff`), `Fin N` specializations, and a concrete `Fin 3` witness.

4. **Rural Measurement Campaign and Empirical Analysis (Sections IV–V, Tables I–II, Figs. 1–5, `EmpiricalAnalysis.lean`)**:
   - Verifies the channel sounding hardware link budget ($36\text{ dBm} + 40\text{ dB} - (-100\text{ dBm}) = 176\text{ dB}$ via `maxMeasurablePathLossDb` and `rxAfterLnaDbm`), $10\text{ dB}$ ($10\times$) reception margin above the $-110\text{ dBm}$ noise floor, $70\text{ dB}$ ($10^7\times$) received power span via `RadioPropagation.dBmToWatts` (with link-budget compliance across $[-130, -60]\text{ dBm}$), and link-budget compliance at $d = 12{,}500\text{ m}$ ($12.5\text{ km}$) for both LOS and NLOS models at $1.4\text{ GHz}$ and $2.25\text{ GHz}$.
   - Verifies rural campaign position counts ($3{,}858 = 1{,}262\text{ LOS} + 2{,}596\text{ NLOS}$ at $1400\text{ MHz}$, $4{,}957 = 1{,}427\text{ LOS} + 3{,}530\text{ NLOS}$ at $2250\text{ MHz}$, and $8{,}815$ total positions), all $12$ fitted Table II / Equations (7)–(16) rural path-loss models (plus the $28\text{ GHz}$ and $73\text{ GHz}$ reference models from Table II), LOS vs. NLOS PLE/STD/variance orderings (`los_vs_nlos_1400_2250`), shadow-fading STD and Gaussian law variance reductions (`ProbabilityTheory.variance id (ciPathLossDiffLaw ...)`), sample standard deviation vs. residual RMSE bounds (`ProbabilityTheory.sampleStdDev_fixedInterceptOlsResidual_le_sqrt_mse`), PLE convergence toward $2.00$, cross-frequency PLE invariance ($2.16$ for LOS across $1400\text{ MHz}$, $2250\text{ MHz}$, and $73\text{ GHz}$; $\le 0.07$ NLOS-with-diffraction variation; $\le 0.19$ no-diffraction NLOS variation), and an intended-domain `Fin 4` rural campaign regression witness.

### Explicit Hypotheses & Scope Disclosures

- **Domain & Non-Degeneracy Hypotheses**:
  - Physical propagation identities assume positive distances (`d > 0`, `d₀ > 0`), positive carrier frequencies (`f > 0`, `fc > 0`), and positive speed of light (`c > 0`, restricted to `299792458 ≤ c ≤ 300000000` m/s in `fspl_one_ghz_bounds` and `fspl_one_ghz_tight_bounds`).
  - Least-squares regression theorems assume positive sample cardinality (`N > 0` or `[Nonempty ι]`) for MSE/SSE equivalence, positive predictor energy (`0 < ∑ i, x₁ i ^ 2`) for single-parameter fixed-$\alpha$ PLE optimality, and positive two-predictor Gram determinant (`0 < ProbabilityTheory.gramDetTwo x₁ x₂`) for invertibility, uniqueness, strict zero-diffraction error reduction (when $\widehat{\alpha} \ne 0$), and global optimality of the $2 \times 2$ normal equations.
- **Reference Constant Convention**: The model uses the standard $1$-decimal-place `32.4` dB free-space reference loss constant at $1\text{ GHz}$ and $1\text{ m}$ (`ciBaselineConst = 32.4`), together with the proved rigorous enclosures `32.44 < fspl (10 ^ 9) 1 c < 32.45` and `0.04 < ciPathLossGeneral (10 ^ 9 * fc) 1 d c nCI χ - ciPathLoss fc d nCI χ < 0.05`.
- **Empirical Data Scope**: Sections IV–V are formalized over the paper's reported measurement system parameters, position counts, and fitted path-loss and shadow-fading tables (Tables I–II and Equations (7)–(16) of `arXiv:2305.01152v1`), as raw field GPS coordinates and received power traces are not included in the preprint.

## Section-to-Module Mapping

| Source Section / Artifact | Lean / Documentation File | Formalized Content |
| :--- | :--- | :--- |
| Umbrella Export | [`Papers/arxiv_2305_01152/`](Papers/arxiv_2305_01152/) | Root umbrella re-exporting all modules of the `arXiv:2305.01152v1` formalization. |
| Shared Definitions | [`Papers/arxiv-2305.01152/Defs.lean`](Papers/arxiv_2305_01152/Defs.lean) | Shared CI path loss, Gaussian shadow-fading, OLS regression, and link-budget definitions recalled from `PaperLib.InformationTheory.RadioPropagation.CloseInLoss` and `PaperLib.Statistics.LinearModel.FixedInterceptOLS`. |
| Section II | [`Papers/arxiv-2305.01152/PathLossModel.lean`](Papers/arxiv_2305_01152/PathLossModel.lean) | `RadioPropagation` recalls for reference-distance and free-space reductions, `1` m GHz decompositions, `1` GHz/`1` m FSPL bounds (`32.44`–`32.45` dB), cross-frequency invariance beyond $1\text{ m}$, strict monotonicity, and Gaussian shadow-fading laws. |
| Section III & Appendix A | [`Papers/arxiv-2305.01152/LeastSquaresRegression.lean`](Papers/arxiv_2305_01152/LeastSquaresRegression.lean) | `FixedInterceptOLS` recalls for `ciSSE`/`ciMSE` partial derivatives, $2 \times 2$ normal equations, matrix-inverse and Cramer's rule estimators, global optimality, Pythagorean decomposition, strict zero-diffraction error reduction, residual STD vs. RMSE bounds, PLE shift identities, exact recovery, physical `ciDesignDist` specializations, `Fin N` specializations, and `Fin 3` witness. |
| Sections IV–V, Tables I–II, Figs. 1–5 | [`Papers/arxiv-2305.01152/EmpiricalAnalysis.lean`](Papers/arxiv_2305_01152/EmpiricalAnalysis.lean) | Channel sounding link budget, system parameters (Table I), and $12.5\text{ km}$ LOS/NLOS range compliance, rural campaign position counts, all Table II / Equations (7)–(16) CI path loss formulas and $28/73\text{ GHz}$ reference parameters, LOS vs. NLOS comparisons, shadow-fading STD and Gaussian variance reductions, PLE convergence to $2.00$, cross-frequency PLE stability, and `Fin 4` rural regression witness. |
