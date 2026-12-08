# Formalization of `arXiv:2306.14825v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of G. M. Schütz, *Mesoscale mode coupling theory for the weakly asymmetric simple exclusion process* ([`arXiv:2306.14825v1`](https://arxiv.org/abs/2306.14825)).

## Source & Attribution

- **Title**: *Mesoscale mode coupling theory for the weakly asymmetric simple exclusion process*
- **Author(s)**: G. M. Schütz
- **Copyright**: Copyright © 2023 G. M. Schütz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14825 (`arXiv:2306.14825v1`); arXiv cond-mat.stat-mech (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All Lean 4 definitions, theorems, counterexamples, and repairs in `Papers/arxiv_2306_14825/` compile cleanly with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no project megatheorems or conjecture axioms. All declarations in `Papers/arxiv_2306_14825/` live inside `namespace Papers.arxiv_2306_14825` and reuse canonical shared foundations from `PaperLib`:
- `PaperLib.Analysis.LaplaceTransform.VolterraConvolution` (for `LaplaceTransform.realLaplaceTransform`, `posConvolution`, and the Volterra–Laplace transform identity);
- `PaperLib.Probability.InteractingParticleSystem.SpinConfiguration` (for `bernoulliHomMeasure`, independence/evaluation APIs, and `occInd` / `vacInd`).

The formalization covers all mathematical definitions, algebraic identities, integral-equation reductions, propositions, theorems, remarks, corollaries, scaling properties, phase-diagram relations (including `WASEPMCT.eps.png`), and discrete-Laplacian error estimates in Sections 2–5 of `PSPDEX_Schuetz_arxiv.tex` (`arXiv:2306.14825v1`). Section 1 (literature review) and the two uncontrolled heuristic physics steps in Section 3 (`MCT Approximation 1` Gaussian decoupling and `MCT Approximation 2` closure replacing $C_0$ by $C$) provide physical motivation for the postulated discrete mode coupling equation; the discrete ASEP/SBE generator identities, the discrete mode coupling equation and its Fourier–Laplace equivalence, and the entire mesoscopic and macroscopic asymptotic analysis of Sections 4–5 are formalized in full.

During formalization, eight statement discrepancies were identified between printed equations or figures and the underlying mathematical derivations (documented in [Formalization Notes](#formalization-notes)). Each discrepancy is accompanied by a verified counterexample/disproof theorem and its sharp mathematical repair under standard Lean axioms, and all downstream results (`Coro:1`, `Coro:2`, Section 4.3, and Section 5) hold and are formalized completely.

## Module Map

- [`Papers/arxiv_2306_14825/`](Papers/arxiv_2306_14825/) — Umbrella module re-exporting all 14 paper modules.
- [`MicroscopicASEP.lean`](Papers/arxiv_2306_14825/MicroscopicASEP.lean) — Sections 2–3: thermodynamic compressibility `compressibility`, current `stationaryCurrent`, collective velocity `collectiveVelocity`, coupling `couplingStrength`, Bernoulli product measure initial covariance (`integral_centeredOcc_mul_zero_bernoulliHomMeasure`) and DSF identities (`dsfSum`, `dsfSum_neg_of_vel_zero`, `dsfSum_init_eq`, `dsfSum_zero_eq`), discrete gradients and Laplacian (`discGradSym`, `discGradFwd`, `discGradBwd`, `discLap`, `lapEigenval`, `tendsto_lapEigenval_div_sq`), ASEP/SBE generator identities and repairs (`discSBEFlux`, `not_discSBEFlux_eq_bwd`, `discSBEFlux_eq_fwd`, `discGradBwd_discSBEFlux`, `asepCenteredGen`, `asepCenteredGen_eq`, `not_asepCenteredGenNL_eq_bwd`, `discGradBwd_mul_succ_eq`), and the discrete Volterra–Laplace MCT equivalence (`SatisfiesDMCT`, `SatisfiesDMCTLFT`, `satisfiesDMCTLFT_of_satisfiesDMCT`).
- [`ScalingVariables.lean`](Papers/arxiv_2306_14825/ScalingVariables.lean) — Section 4 (`\label{Def:mesomacroscale}`, Section 4.1): mesoscopic and macroscopic DSF limits (`mesoscopicDSF`, `mesoscopicDSFLap`, `macroscopicDSF`, `macroscopicDSFLap`), scaling exponents (`chiRing`, `thetaRing`, `phiRing`), space-time change of variables (`zetaVar`, `not_invZetaPrinted_rightInverse`, `invZetaT`, `zetaVar_invZeta`, `invZeta_zetaVar`), Fourier–Laplace scaling map (`scalVarTildeU`, `invFLTP`, `invFLTOmega`, `scalVarTildeU_invFLT`, `invFLT_scalVarTildeU`, `abs_p_rpow_div_omega`), and exact fixed-$\varepsilon$ MCT reformulation (`sTildeEps`, `mTildeEps`, `memBoundB`, `effCoupling`, `laplace_DSF_eq_sTildeEps`, `memoryLFT_eq_mTildeEps`, `satisfiesDMCTLFT_iff_scaled`).
- [`MesoscaleLimits.lean`](Papers/arxiv_2306_14825/MesoscaleLimits.lean) — Section 4.2: limiting auxiliary kernels (`sTildeStar`, `sCheckStar`, `sTildeDiamond`, `mTildeZero`, `mTildeStar`, `mCheckStar`), literal printed vs. repaired 9-branch memory limits (`mTildeDiamondPrinted`, `mTildeDiamond`), exact fixed-$\varepsilon$ substitution (`rpow_mul_sTildeEps_eq`), and **Proposition 1** (`prop_1`, `prop_1_const`).
- [`MesoscaleMemoryLimits.lean`](Papers/arxiv_2306_14825/MesoscaleMemoryLimits.lean) — Section 4.2: double change-of-variables identity (`rpow_mul_mTildeEps_eq`) and repaired 9-branch **Proposition 2** (`prop_2_repaired`, `prop_2_repaired_const`).
- [`GaussianWitness.lean`](Papers/arxiv_2306_14825/GaussianWitness.lean) — Joint non-vacuity of Propositions 1–2 via `gaussianDSF` (`prop_1_gaussian`, `prop_2_repaired_gaussian`), exact/upper bounds on `mTildeZero`, counterexample refuting the printed subcritical branch selection in Proposition 2 (`not_prop_2_printed`), and exact EW Gaussian kernel evaluations (`ewGaussianDSF`, `sTildeStar_ewGaussian_zero_left`, `sCheckStar_ewGaussian_zero_left`, `mTildeStar_ewGaussian_zero_left`, `mCheckStar_ewGaussian_zero_left`).
- [`GeneralizedSolution.lean`](Papers/arxiv_2306_14825/GeneralizedSolution.lean) — Section 4.2 Definition 4.2: generalized mesoscopic limit `mesoscopicSDiamondLap`, power-ratio specializations (`abs_p_sq_div_omega`, `abs_p_three_halves_div_omega`), printed and rescaled brackets (`dMCTLFT4Bracket`, `dMCTLFT4BracketRescaled`, `dMCTLFT4Bracket_eq_rescaled_of_ge`), `IsGenMesosolFLT`, `IsGenMesosolFLTRescaled`, and finite-$\varepsilon$ bridge (`rpow_mul_sTildeEps_eq_inv_of_satisfiesDMCTLFT`).
- [`MCTIntegralEquations.lean`](Papers/arxiv_2306_14825/MCTIntegralEquations.lean) — Limiting MCT integral equations (`SatisfiesMCTInt`, `SatisfiesCheckMCTInt`, `SatisfiesMCTIntKPZ`, `SatisfiesMCTIntEW`) and quantitative high-frequency memory decay (`abs_mTildeStar_le_left`, `abs_mTildeStar_le_right`, `tendsto_inv_mul_mTildeStar_atTop_left`, `tendsto_inv_mul_mTildeStar_atTop_right`).
- [`SupercriticalMCT.lean`](Papers/arxiv_2306_14825/SupercriticalMCT.lean) — Strict positivity (`sTildeStar_pos_of_nonneg`, `mTildeStar_pos_of_pos`, `mCheckStar_pos_of_pos`) and derivation of the supercritical integral equation (`satisfiesCheckMCTInt_of_satisfiesMCTInt`).
- [`MainTheorem.lean`](Papers/arxiv_2306_14825/MainTheorem.lean) — Section 4.2 **Theorem 1**: forward implication (`theo_1_forward`, `theo_1_forward_rescaled`), explicit 9-branch DSF limit (`sDiamondTheo1RHS`, `sDiamondLap_theo_1`), and counterexamples refuting the literal global `if and only if` (`not_theo_1_only_if_of_sol`, `not_theo_1_only_if_ew_mctew`).
- [`Corollaries.lean`](Papers/arxiv_2306_14825/Corollaries.lean) — Section 4.2 **Corollaries 1 and 2**: `coro1RHS`, `coro_1`, time-integral scaling identities (`mul_sCheckStar_zero_right`, `mul_sCheckStar_zero_left`, `inv_mul_sCheckStar_scalVarTildeU`, `inv_mul_sCheckStar_scalVarTildeU_eq_integral`), `coro2RHS`, and `coro_2`.
- [`Theorem1Remarks.lean`](Papers/arxiv_2306_14825/Theorem1Remarks.lean) — Section 4.2 Remarks 1 and 2 (`mctInt_pos_of_genMesosol_sbe`, `mctInt_of_genMesosol_sbe`, `remark_2_extract_params`) plus boundary continuity (`tendsto_sTildeStar_zero_left`, `tendsto_sTildeStar_zero_right`, `tendsto_mTildeStar_zero_right`) and positivity of `mTildeZero`.
- [`Theorem1RepairsKPZ.lean`](Papers/arxiv_2306_14825/Theorem1RepairsKPZ.lean) — Sharp Theorem 1 uniqueness in the KPZ regime $\kappa < 1/2$, $\chi = 3/2 + \kappa$ (`theo_1_sharp_unique_kpz`).
- [`Theorem1Repairs.lean`](Papers/arxiv_2306_14825/Theorem1Repairs.lean) — Sharp Theorem 1 uniqueness in the EW ($\kappa > 1/2$, `theo_1_sharp_unique_ew`) and SBE ($\kappa = 1/2$, `theo_1_sharp_unique_sbe`) regimes.
- [`ScalingProperties.lean`](Papers/arxiv_2306_14825/ScalingProperties.lean) — Section 4.3 (`critChi`, `mesoDSFStar`, `mesoscopicDSF_eq_mesoDSFStar`, `scalVarU_scale_invariant`, `not_scalVarU_pos_exp_scale_invariant`, `mesoDSFStar_scale_invariant_kpz`, `mesoDSFStar_scale_invariant_ew`, `not_mesoDSFStar_scale_invariant_sbe`, `satisfiesMCTIntEW_ewGaussianDSF`, `ewGaussianDSF_mesoDSFStar_eq`, `mesoDSFStarMacroPreLimit`, `macroDSFStar`, `macroscopicDSF_mesoDSFStar_eq`, `macroDSFStar_three_halves`, `macroDSFStar_two`, `macroDSFStar_scale_invariant`, `WASEPPhase`, `wasepPhaseOf`, `figWASEPMCTKPZRay`, `not_fig_wasepmct_origin_eq_critChi`, `fig_wasepmct_kpz_ray_lt_critChi`) and Section 5 (`abs_lapEigenval_div_sq_sub_one_le`).

## Formalization Notes

Eight statement discrepancies in `PSPDEX_Schuetz_arxiv.tex` (including `WASEPMCT.eps.png`) are documented with counterexamples and sharp repairs in [Formalization Notes](#formalization-notes).

All references below are to `PSPDEX_Schuetz_arxiv.tex` (and `WASEPMCT.eps.png`) in `arXiv:2306.14825v1` (G. M. Schütz, *Mesoscale mode coupling theory for the weakly asymmetric simple exclusion process*). Every discrepancy listed here has both a counterexample/disproof theorem and a verified repair formalized **under standard Lean axioms** inside `namespace Papers.arxiv_2306_14825`, and all downstream results in the paper hold and are formalized in full.

### 1. Backward vs. forward difference in the discretized SBE flux (`\label{dSBEnl}`, lines 711–716)

- **Printed statement**: Equation `\label{dSBEnl}` defines
  $F(k) = \frac{1}{3}(\phi^2(k) + \phi(k)\phi(k+1) + \phi^2(k+1))$ and writes this equal to
  $\phi(k)\phi(k+1) + \frac{1}{3}(\nabla^- \phi(k))^2$, using the backward discrete difference
  $\nabla^- \phi(k) = \phi(k) - \phi(k-1)$.
- **Formalization note**: Since
  $\frac{1}{3}(\phi(k)^2 + \phi(k)\phi(k+1) + \phi(k+1)^2) - \phi(k)\phi(k+1) = \frac{1}{3}(\phi(k+1) - \phi(k))^2$,
  the quadratic correction involves the forward discrete gradient $\nabla^+ \phi(k) = \phi(k+1) - \phi(k)$ rather than $\nabla^- \phi(k)$.
- **Lean theorems** ([`MicroscopicASEP.lean`](Papers/arxiv_2306_14825/MicroscopicASEP.lean)):
  - Counterexample: `Papers.arxiv_2306_14825.not_discSBEFlux_eq_bwd`
  - Repaired identity: `Papers.arxiv_2306_14825.discSBEFlux_eq_fwd`

### 2. Factor-of-2 discrepancies in the nonlinear generator identities (`\label{genASEPnl}`, lines 670–674; `\label{gendSBEnl}`, lines 702–706)

- **Printed statements**:
  1. Equation `\label{genASEPnl}` writes $\mathcal{L}_1^{\mathrm{ASEP}} \bar{\eta}(k) = \check{G}\bar{\eta}(k)\nabla\bar{\eta}(k) = \check{G}\nabla^-(\bar{\eta}(k)\bar{\eta}(k+1))$ with $\nabla f(k) = (f(k+1) - f(k-1))/2$ and $\check{G} = -2B$.
  2. Equation `\label{gendSBEnl}` writes $\mathcal{L}_1 \phi(k) = \check{G} \frac{\phi(k-1)+\phi(k)+\phi(k+1)}{3} \nabla \phi(k) = \check{G} \nabla^- F(k)$.
- **Formalization note**: Algebraically, $\nabla^-(f(k)f(k+1)) = f(k)(f(k+1) - f(k-1)) = 2 f(k)\nabla f(k)$, and with $F(k) = \frac{1}{3}(\phi(k)^2 + \phi(k)\phi(k+1) + \phi(k+1)^2)$ one has $\nabla^- F(k) = 2 \cdot \frac{\phi(k-1)+\phi(k)+\phi(k+1)}{3}\nabla\phi(k)$. Moreover, in the nearest-neighbor ASEP with hopping rates $(1 \pm B)/2$, the exact quadratic term acting on centered occupation numbers $\bar{\eta}(k)$ has coefficient $B = -\check{G}/2$ in front of $\nabla^-(\bar{\eta}(k)\bar{\eta}(k+1))$, which equals $-\check{G}\bar{\eta}(k)\nabla\bar{\eta}(k)$ (diffusive/drift terms unchanged).
- **Lean theorems** ([`MicroscopicASEP.lean`](Papers/arxiv_2306_14825/MicroscopicASEP.lean)):
  - Counterexample to `\label{genASEPnl}`: `Papers.arxiv_2306_14825.not_asepCenteredGenNL_eq_bwd`
  - Exact algebraic identities and ASEP generator decomposition: `Papers.arxiv_2306_14825.discGradBwd_mul_succ_eq`, `Papers.arxiv_2306_14825.discGradBwd_discSBEFlux`, `Papers.arxiv_2306_14825.asepCenteredGen_eq`

### 3. Omitted exponents $z_1, z_2$ in the inverse space-time transformation (`\label{zetainv}`, lines 998–1004)

- **Printed statement**: Equation `\label{zetainv}` prints the inverse time variable for $\zeta_i(p,t) = \varepsilon^{(\chi_i - \chi)/z_i} |p| (l_i t)^{1/z_i}$ as
  $t(\zeta_1, \zeta_2) = \varepsilon^{\chi} \left(\frac{\zeta_1}{\varepsilon^{\chi_1} l_1}\right)^{\frac{z_2}{z_2-z_1}} \left(\frac{\varepsilon^{\chi_2} l_2}{\zeta_2}\right)^{\frac{z_1}{z_2-z_1}}$.
- **Formalization note**: Because $\zeta_i^{z_i} = \varepsilon^{\chi_i - \chi} |p|^{z_i} l_i t$, inverting the transformation requires $\zeta_1^{z_1}$ and $\zeta_2^{z_2}$ inside the two fractions:
  $t(\zeta_1, \zeta_2) = \varepsilon^{\chi} \left(\frac{\zeta_1^{z_1}}{\varepsilon^{\chi_1} l_1}\right)^{\frac{z_2}{z_2-z_1}} \left(\frac{\varepsilon^{\chi_2} l_2}{\zeta_2^{z_2}}\right)^{\frac{z_1}{z_2-z_1}}$.
  The printed formula fails right-inversion whenever $z_1 \neq 1$ or $z_2 \neq 1$ (notice that the analogous Fourier–Laplace inverse `\label{scalvarFLTinv}` has the correct exponents because $\tilde{u}_i = l_i |p|^{z_i}/\omega$ is already linear in $1/\omega$).
- **Lean declarations** ([`ScalingVariables.lean`](Papers/arxiv_2306_14825/ScalingVariables.lean)):
  - Printed formula & counterexample: `Papers.arxiv_2306_14825.invZetaPrintedT`, `Papers.arxiv_2306_14825.not_invZetaPrinted_rightInverse`
  - Repaired inverse & mutual-inverse theorems: `Papers.arxiv_2306_14825.invZetaT`, `Papers.arxiv_2306_14825.zetaVar_invZeta`, `Papers.arxiv_2306_14825.invZeta_zetaVar`

### 4. Sign of the time-scaling exponent in the scaling remark (`\label{scalvarFT}`, lines 1040–1041)

- **Printed statement**: Following `\label{scalvarFT}` ($u_i(p,t) := (l_i |p|^{z_i} t)^{1/z_i}$), the text writes that $u_i$ is invariant under "$p \to \lambda p$, $t \to \lambda^{z_i} t$".
- **Formalization note**: With positive exponent $\lambda^{z_i}$, $u_i(\lambda p, \lambda^{z_i} t) = \lambda^2 u_i(p,t)$ for $\lambda > 0$; invariance $u_i(\lambda p, \lambda^{-z_i} t) = u_i(p,t)$ requires the negative time-scaling exponent $t \to \lambda^{-z_i} t$ (which matches Section 4.3).
- **Lean theorems** ([`ScalingProperties.lean`](Papers/arxiv_2306_14825/ScalingProperties.lean)):
  - Counterexample: `Papers.arxiv_2306_14825.not_scalVarU_pos_exp_scale_invariant`
  - Repaired invariance: `Papers.arxiv_2306_14825.scalVarU_scale_invariant`

### 5. Subcritical ($\chi < \mathring{\chi}$) branch condition in Proposition 2 (`\label{Prop:2}` / `\label{mbull}`, lines 1284–1292)

- **Printed statement**: In Proposition 2, for $\chi < \mathring{\chi}$, the 9-branch formula selects among $\tilde{m}_0(\tilde{u}_1, 0)$, $\tilde{m}_0(\tilde{u}_1, \tilde{u}_2)$, and $\tilde{m}_0(0, \tilde{u}_2)$ according to $\chi_1 < \chi_2$, $\chi_1 = \chi_2$, or $\chi_1 > \chi_2$.
- **Formalization note**: In the rescaled memory integral (`\label{tmpmeps2}` with $\mathring{\theta} = \chi$ and $\mathring{\varphi} = \min((\chi_1 - \chi)/z_1, (\chi_2 - \chi)/z_2)$), the $\varepsilon$-powers inside the two arguments of $s$ are $\varepsilon^{(\chi_1 - \chi)/z_1 - \mathring{\varphi}}$ and $\varepsilon^{(\chi_2 - \chi)/z_2 - \mathring{\varphi}}$. Consequently, when $\chi < \mathring{\chi}$, the surviving coordinate is selected by comparing $(\chi_1 - \chi)/z_1$ vs. $(\chi_2 - \chi)/z_2$ rather than $\chi_1$ vs. $\chi_2$. The two tests agree whenever $\chi \ge \mathring{\chi}$ or $z_1 = z_2$, but can differ when $z_1 \neq z_2$ and $\chi < \mathring{\chi}$ (for example, $z_1 = 3/2, z_2 = 2, \chi_1 = 7/4, \chi_2 = 2, \chi = 1/2$, where $\chi_1 < \chi_2$ yet $(\chi_1 - \chi)/z_1 = 5/6 > 3/4 = (\chi_2 - \chi)/z_2$). All downstream arguments in the paper only use boundedness of the subcritical memory term or work at $\chi \ge \mathring{\chi}$, so Theorem 1 and its corollaries are unaffected.
- **Lean declarations**:
  - [`MesoscaleLimits.lean`](Papers/arxiv_2306_14825/MesoscaleLimits.lean): `Papers.arxiv_2306_14825.mTildeDiamondPrinted`, `Papers.arxiv_2306_14825.mTildeDiamond`, `Papers.arxiv_2306_14825.mTildeDiamond_eq_printed_of_ge`, `Papers.arxiv_2306_14825.mTildeDiamond_eq_printed_of_z_eq`
  - [`MesoscaleMemoryLimits.lean`](Papers/arxiv_2306_14825/MesoscaleMemoryLimits.lean): `Papers.arxiv_2306_14825.prop_2_repaired`, `Papers.arxiv_2306_14825.prop_2_repaired_const`
  - [`GaussianWitness.lean`](Papers/arxiv_2306_14825/GaussianWitness.lean): `Papers.arxiv_2306_14825.not_prop_2_printed` (Gaussian witness refuting the literal subcritical branch under all Proposition 2 hypotheses), `Papers.arxiv_2306_14825.prop_2_repaired_gaussian`

### 6. Omitted $-\mathring{\varphi}$ in `\label{dMCTLFT4}` (line 1403) and minor notation slips in Section 4.3

- **Printed statements**:
  1. Definition 4.2 (`\label{Def:mesosolFLT}`, line 1403) writes $\varepsilon^{3 + 2\kappa - 2\mathring{\theta}}$ in front of $\tilde{m}^\diamond$, omitting $-\mathring{\varphi}$ coming from `\label{tmpmeps}` / Proposition 2 inside `\label{dMCTLFT3}` (line 1126).
  2. Equation `\label{MCTintEW}` (line 1851) specifies "$x \in \mathbb{R}_0^+$" alongside $\tilde{s}^\ast(0, y) = (1 + y)^{-1}$ instead of $y \in \mathbb{R}_0^+$.
  3. Equation `\label{MCTmacrosol}` (lines 1894–1899) leaves the pre-limit factors $\varepsilon^{1 - a/z_i}$ inside the right-hand side of $S^\bullet(p,t)$ prior to evaluating the $\varepsilon \to 0^+$ limit.
- **Formalization note**: For $\chi \ge \mathring{\chi}$ one has $\mathring{\varphi} = 0$, so `\label{dMCTLFT4}` and its exact rescaled bracket coincide identically; for $\chi < \mathring{\chi}$ at Theorem 1's parameters $(\chi_1, \chi_2, z_1, z_2) = (3/2+\kappa, 2, 3/2, 2)$, the rescaled exponent $3 + 2\kappa - 2\mathring{\theta} - \mathring{\varphi}$ remains strictly positive, so both formulations yield the exact same limit $\tilde{s}^\diamond = 1$ in Theorem 1. We formalize both the literal printed bracket (`IsGenMesosolFLT`) and the exact rescaled bracket (`IsGenMesosolFLTRescaled`), verify `\label{MCTintEW}` for $y \ge 0$, and distinguish the pre-limit expression (`mesoDSFStarMacroPreLimit`) from its $\varepsilon \to 0^+$ limit (`macroDSFStar`).
- **Lean declarations**:
  - [`ScalingVariables.lean`](Papers/arxiv_2306_14825/ScalingVariables.lean) & [`GeneralizedSolution.lean`](Papers/arxiv_2306_14825/GeneralizedSolution.lean): `Papers.arxiv_2306_14825.phiRing_eq_zero_of_ge`, `Papers.arxiv_2306_14825.dMCTLFT4Bracket`, `Papers.arxiv_2306_14825.dMCTLFT4BracketRescaled`, `Papers.arxiv_2306_14825.dMCTLFT4Bracket_eq_rescaled_of_ge`, `Papers.arxiv_2306_14825.three_add_two_mul_kappa_sub_two_theta_sub_phi_pos`, `Papers.arxiv_2306_14825.rpow_mul_sTildeEps_eq_inv_of_satisfiesDMCTLFT`, `Papers.arxiv_2306_14825.IsGenMesosolFLT`, `Papers.arxiv_2306_14825.IsGenMesosolFLTRescaled`, `Papers.arxiv_2306_14825.isGenMesosolFLT_iff_rescaled_of_ge`
  - [`MainTheorem.lean`](Papers/arxiv_2306_14825/MainTheorem.lean): `Papers.arxiv_2306_14825.theo_1_forward`, `Papers.arxiv_2306_14825.theo_1_forward_rescaled`
  - [`MCTIntegralEquations.lean`](Papers/arxiv_2306_14825/MCTIntegralEquations.lean) & [`ScalingProperties.lean`](Papers/arxiv_2306_14825/ScalingProperties.lean): `Papers.arxiv_2306_14825.SatisfiesMCTIntEW`, `Papers.arxiv_2306_14825.satisfiesMCTIntEW_ewGaussianDSF`, `Papers.arxiv_2306_14825.mesoDSFStarMacroPreLimit`, `Papers.arxiv_2306_14825.mesoDSFStar_macro_arg_eq`, `Papers.arxiv_2306_14825.macroDSFStar`, `Papers.arxiv_2306_14825.macroscopicDSF_mesoDSFStar_eq`

### 7. Global "if and only if" vs. regime-by-regime uniqueness in Theorem 1 (`\label{Theo:1}`, lines 1494–1500)

- **Printed statement**: Theorem 1 states globally that `\label{DSFtheo}` gives a generalized mesoscopic solution *if and only if* $\tilde{u}_1, \tilde{u}_2$ take the values in `\label{u1u2theo1}` and $\chi_1 = 3/2 + \kappa$, $\chi_2 = 2$.
- **Formalization note**: As the paper's own proof observes (lines 1605–1606, 1619–1620, and 1647), the global `only if` direction does not uniquely fix all six parameters simultaneously:
  - for $\chi = \mathring{\chi}$ and $0 \le \kappa < 1/2$ (KPZ), $(z_2, l_2, \chi_2)$ are undetermined;
  - for $\chi = \mathring{\chi}$ and $\kappa > 1/2$ (EW), $(z_1, l_1, \chi_1)$ are undetermined;
  - for $\chi < \mathring{\chi}$, all six parameters $(z_1, z_2, l_1, l_2, \chi_1, \chi_2)$ are undetermined.
  Consequently, the literal global converse fails (`not_theo_1_only_if_of_sol`, and unconditionally via `ewGaussianDSF` in `not_theo_1_only_if_ew_mctew`), while the **sharp regime-by-regime uniqueness statements** proved in cases (Aa), (Ab), and (Ac) of the proof hold rigorously.
- **Lean declarations**:
  - [`MainTheorem.lean`](Papers/arxiv_2306_14825/MainTheorem.lean): `Papers.arxiv_2306_14825.theo_1_forward`, `Papers.arxiv_2306_14825.sDiamondLap_theo_1`, `Papers.arxiv_2306_14825.not_theo_1_only_if_of_sol`, `Papers.arxiv_2306_14825.not_theo_1_only_if_ew_mctew`
  - [`Theorem1RepairsKPZ.lean`](Papers/arxiv_2306_14825/Theorem1RepairsKPZ.lean): `Papers.arxiv_2306_14825.theo_1_sharp_unique_kpz` (forces $\chi_1 = 3/2+\kappa < \chi_2$, $z_1 = 3/2$, $l_1 = \sqrt{2}|g|$ for $\kappa < 1/2$)
  - [`Theorem1Repairs.lean`](Papers/arxiv_2306_14825/Theorem1Repairs.lean): `Papers.arxiv_2306_14825.theo_1_sharp_unique_ew` (forces $\chi_2 = 2 < \chi_1$, $z_2 = 2$, $l_2 = D$ for $\kappa > 1/2$), `Papers.arxiv_2306_14825.theo_1_sharp_unique_sbe` (forces all six parameters at $\kappa = 1/2$)

### 8. Plotted KPZ boundary ray in `WASEPMCT.eps.png` (`\label{Fig:WASEPMCT}`, lines 1941–1958)

- **Printed figure**: In the schematic phase diagram `WASEPMCT.eps.png`, the KPZ boundary line is drawn as a straight segment connecting $(0, 0)$ to $(1/2, 2)$ (i.e., $\chi = 4\kappa$), meeting the horizontal EW line $\chi = 2$ at the SBE crossover point $(1/2, 2)$.
- **Formalization note**: Equation `\label{critchi}` (line 1801) defines $\chi^\ast(\kappa) = \min(3/2 + \kappa, 2)$, so at $\kappa = 0$ one has $\chi^\ast(0) = 3/2$ rather than $0$, and $4\kappa < \chi^\ast(\kappa)$ on the entire moderate-bias interval $0 \le \kappa < 1/2$.
- **Lean declarations** ([`ScalingProperties.lean`](Papers/arxiv_2306_14825/ScalingProperties.lean)):
  - `Papers.arxiv_2306_14825.WASEPPhase`, `Papers.arxiv_2306_14825.wasepPhaseOf`, `Papers.arxiv_2306_14825.figWASEPMCTKPZRay`
  - `Papers.arxiv_2306_14825.not_fig_wasepmct_origin_eq_critChi`, `Papers.arxiv_2306_14825.fig_wasepmct_kpz_ray_lt_critChi`
