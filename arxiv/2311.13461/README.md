# Formalization of *An exact bandit model for the risk-volatility tradeoff* (`arXiv:2311.13461`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Max-Olivier Hongler and Renaud Rivier, *An exact bandit model for the risk-volatility tradeoff* (`arXiv:2311.13461`, `BAND_MR.tex`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers.

## Source & Attribution

- **Title**: *An exact bandit model for the risk-volatility tradeoff*
- **Author(s)**: Max-Olivier Hongler, Renaud Rivier
- **Copyright**: Copyright © 2023 Max-Olivier Hongler, Renaud Rivier (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13461 (`arXiv:2311.13461v1`); arXiv math.PR
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, example, transition-density and Fokker–Planck identity, phase-diagram regime characterization, and concluding-remark formula in `BAND_MR.tex` is formalized inside `namespace Papers.arxiv_2311_13461` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), including a full self-contained proof of Karatzas's Gittins-index theorem (Theorem 2.1) via stopped discounted Dynkin formulas, regularized $C^2$ smooth-fit barriers, and two-sided interval exit times. Four minor sign, scaling, and parameter-range discrepancies in the compiled source are documented with compiling counterexamples and repaired proofs in [Formalization Notes](#formalization-notes).

## Module Overview

- `Papers/arxiv_2311_13461/` — Top-level entry point re-exporting all modules of the formalization.
- `Papers/arxiv-2311.13461/Defs.lean` — Section 2 definitions (`BAND_MR.tex:315-487`): admissible reward structures, continuous-time multi-armed diffusive bandits with frozen disengaged arms, single-arm stochastic Gittins index (`diffusionGittinsIndex`), scalar additive-noise diffusion arms (`diffusionArmProcess`), Wronskian, discounted generator $\mathcal{L}_\alpha$, Karatzas drift conditions, homogeneous boundary ODEs, and closed-form resolvent/Doob/Brownian/DMPS formulas.
- `Papers/arxiv-2311.13461/ResolventODE.lean` — Section 2 deterministic ODE theory: maximum principle, Phragmén–Lindelöf decay, global existence and uniqueness of homogeneous boundary solutions, Lemma 2.3 (`resolventSolution_isBounded_and_solves`, `resolventSolution_unique_of_bounded`), Wronskian/integral equivalence (`gittinsWronskianFormula_resolventSolution_eq`), and Example 2.4 Brownian motion closed form (`gittinsAnalyticFormula_bm_eq`).
- `Papers/arxiv-2311.13461/SmoothFitBarrier.lean` — Reward dominance $h < \alpha M_\alpha$, strict monotonicity of the analytic Gittins index, resolvent-sign errata counterexamples (`errata_paperSignedResolventCandidate_bm_ne`, `errata_neg_resolventSolution_bm_wronskian_neg`), uniform resolvent derivative bounds, and $C^2$-regularized smooth-fit barriers for the verification argument.
- `Papers/arxiv-2311.13461/KaratzasDynkin.lean` — Pathwise SDE realization, strong adaptedness, Brownian Itô-process embedding, finite-horizon Gronwall $L^2$ supremum bounds, and finite-horizon stopped discounted Dynkin formulas for `diffusionArmProcess`.
- `Papers/arxiv-2311.13461/KaratzasTheorem.lean` — Complete proof of Theorem 2.1 (`karatzas_gittins_wronskian`, `karatzas_gittins_wronskian_of_phi`, `karatzas_gittins_wronskian_exists`), Corollary 2.2 (`karatzas_gittins_analytic`, `karatzas_gittins_analytic_exists`, `karatzas_cor_alternative_gittins`), and stochastic Example 2.4 (`bm_diffusionGittinsIndex_eq`).
- `Papers/arxiv-2311.13461/MeasureChangeODE.lean` — Section 3 Doob $h$-transform measure-change ODE theory: `IsPositiveDoobHarmonic`, Lemma 3.2 (`lemma_first_technical_doobs`), Lemma 3.3 (`wronskian_div_one_eq`, `wronskian_div_pair_eq`), analytic Theorem 3.1 (`gittinsAnalyticFormula_eq_doobGittinsFormula`), analytic Corollary 3.4 (`driftedBm_analytic_gittins`), and analytic Corollary 3.5 (`dmps_analytic_gittins`).
- `Papers/arxiv-2311.13461/OptimalAllocation.lean` — Section 4 two-armed risk-volatility tradeoff: analytic Theorem 4.1 (`optimal_allocation_thresholds`), Mean Value Theorem kernel bounds, explicit upper threshold `upperAllocationThreshold`, lower threshold existence, complete phase-diagram regimes `(a)`, `(b_1)`, `(b_2)`, `(c)` (`FIGURE1`), zero-spread Gaussian volatility monotonicity, and risk-volatility reversals.
- `Papers/arxiv-2311.13461/TransitionDensities.lean` — Section 1.2 & Section 4 concluding results: Brownian and DMPS transition probability densities, first and second moments, Doob Radon–Nikodym density ratio, forward Fokker–Planck PDEs, Girsanov–Itô stochastic marginal laws (`hasLaw_bmArmProcess`, `hasLaw_dmpsArmProcess`), exact Laplace transform formula for $\Delta(0)$ (`gittinsIndexDiff_at_zero_laplace`), local Karatzas condition (`dmps_satisfiesLocalKaratzasCondition`), and errata counterexamples.
- `Papers/arxiv-2311.13461/MainResults.lean` — Stochastic synthesis of Theorem 3.1 (`thm_gittins_doobs`, `thm_gittins_doobs_exists`), Corollary 3.4 (`cor_drifted_bm_gittins`), Corollary 3.5 (`cor_dmps_gittins`), Theorem 4.1 and phase-diagram regimes directly on `diffusionGittinsIndex` (`thm_optimal_allocation`, `thm_regime_a_stochastic`, `thm_regime_c_stochastic`, `thm_risk_volatility_reversal_b1_stochastic`, `thm_risk_volatility_reversal_b2_stochastic`), multi-armed bandit value bounds (`bandit_reward_bounds`), and canonical two-dimensional Wiener space joint non-vacuity witness (`joint_nonvacuity_bandit_witness`).

## Paper-to-Lean Result Index

| Source result (`BAND_MR.tex`) | Lean declaration(s) in `Papers.arxiv_2311_13461` |
| :--- | :--- |
| Section 1.2 (`TPD-BM`, `TPD-DMPS`, moments, Fokker–Planck) | `bmTransitionDensity`, `dmpsTransitionDensity`, `integral_sq_mul_dmpsTransitionDensity_eq`, `dmpsTransitionDensity_div_bmTransitionDensity_eq`, `hasDerivAt_dmpsTransitionDensity_fokkerPlanck`, `hasLaw_bmArmProcess`, `hasLaw_dmpsArmProcess` |
| Section 2 Definition (Multi-armed diffusive bandit, `GIDEF`) | `IsAdmissibleRewardStructure`, `IsMultiArmedBanditArms`, `IsAdmissibleAllocationPolicy`, `expectedCumulativeReward`, `optimalBanditValue`, `gittinsIndex`, `diffusionGittinsIndex`, `bandit_reward_bounds` |
| Theorem 2.1 (`KARA`, `GITTINS-FORMULA-WRONSKIAN`) | `karatzas_gittins_wronskian`, `karatzas_gittins_wronskian_of_phi`, `karatzas_gittins_wronskian_exists` |
| Corollary 2.2 (`COR:ALTERNATIVE-GTTINS`, `ALTERF`) | `karatzas_gittins_analytic`, `karatzas_gittins_analytic_exists`, `karatzas_cor_alternative_gittins` |
| Lemma 2.3 (`LEM:FIRST-TECHNICAL`, `EQ:PALPHA-INTEGRAL`) | `resolventSolution_isBounded_and_solves`, `resolventSolution_unique_of_bounded` |
| Example 2.4 (`PUREBrownian motion`) | `bm_satisfiesHomogeneousBoundaryODE`, `gittinsAnalyticFormula_bm_eq`, `bm_diffusionGittinsIndex_eq` |
| Theorem 3.1 (`THM:GITTINS-DOOBS`, `GITTINS-WRONSK-DOOBS`) | `gittinsAnalyticFormula_eq_doobGittinsFormula`, `thm_gittins_doobs`, `thm_gittins_doobs_exists` |
| Lemma 3.2 (`LEM:FIRST-TECHNICAL-DOOBS`) | `satisfiesHomogeneousBoundaryODE_mul_doob`, `lemma_first_technical_doobs` |
| Lemma 3.3 (`LEM:SECOND-TECHNICAL-DOOBS`) | `wronskian_div_one_eq`, `wronskian_div_pair_eq` |
| Corollary 3.4 (`CG4`, `GITTINS-BM-2`) | `driftedBm_analytic_gittins`, `cor_drifted_bm_gittins` |
| Corollary 3.5 (`CG5`, `GITTINS-DMPS`) | `dmps_analytic_gittins`, `cor_dmps_gittins` |
| Theorem 4.1 (`OPTALOC`, `DIAGRA`) & Figure 1 (`FIGURE1`) | `optimal_allocation_thresholds`, `thm_optimal_allocation`, `thm_regime_a_stochastic`, `thm_regime_c_stochastic`, `thm_risk_volatility_reversal_b1_stochastic`, `thm_risk_volatility_reversal_b2_stochastic` |
| Concluding remarks ($\Delta(0)$ Laplace formula, local Karatzas condition) | `gittinsIndexDiff_at_zero_laplace`, `dmps_satisfiesLocalKaratzasCondition` |
| Joint non-vacuity witness (2D Wiener space) | `twoArmBandit_isMultiArmedBanditArms`, `joint_nonvacuity_bandit_witness` |

## Formalization Notes

Paper: Max-Olivier Hongler and Renaud Rivier, *An exact bandit model for the risk-volatility tradeoff* (`arXiv:2311.13461`, `BAND_MR.tex`).

All counterexample and repair theorems listed below are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, with joint non-vacuity of the paper's standing hypotheses witnessed by `Papers.arxiv_2311_13461.joint_nonvacuity_bandit_witness`.

---

### 1. DMPS Transition Probability Density and Second Moment (`BAND_MR.tex:233, 245`)

- **Compiled source claim**: Equation (`TPD-DMPS`, `BAND_MR.tex:233`) prints the transition probability density of the dynamic mean-preserving spread (DMPS) diffusion (`SDE-DMPS`) started at $0$ as a symmetric mixture of Gaussians with means $\pm \sigma_2^2 \sqrt{2\Gamma}\,t$, and the moment display at `BAND_MR.tex:245` correspondingly states $\mathbb{E}[(X_t^{(2)})^2] = \sigma_2^2 (t + 2\sigma_2^2 \Gamma t^2)$.
- **Discrepancy**: For the SDE $\mathrm{d}X_t^{(2)} = \sigma_2 \sqrt{2\Gamma}\tanh\!\left(\frac{\sqrt{2\Gamma}}{\sigma_2} X_t^{(2)}\right)\mathrm{d}t + \sigma_2\,\mathrm{d}W_t^{(2)}$ obtained by the Doob $h$-transform with $F_\Gamma(x) = \cosh\!\left(\frac{\sqrt{2\Gamma}}{\sigma_2} x\right)$, multiplying the Brownian transition density by $e^{-\Gamma t} F_\Gamma(x) / F_\Gamma(0)$ produces Gaussian means $\pm \sigma_2 \sqrt{2\Gamma}\,t$ (with $\sigma_2$ rather than $\sigma_2^2$) and second moment $\sigma_2^2 (t + 2\Gamma t^2)$. Whenever $\sigma_2 \neq 1$, the printed formula differs from the Doob-transformed transition density, yields a different second moment, and does not satisfy the forward Fokker–Planck equation (`FOKP`) for (`SDE-DMPS`).
- **Counterexamples**:
  - `Papers.arxiv_2311_13461.errata_paperPrintedDmpsTransitionDensity_sq_moment` (`Papers/arxiv-2311.13461/TransitionDensities.lean`)
  - `Papers.arxiv_2311_13461.errata_paperPrintedDmpsTransitionDensity_ne` (`Papers/arxiv-2311.13461/TransitionDensities.lean`)
  - `Papers.arxiv_2311_13461.errata_paperPrintedDmpsTransitionDensity_not_fokkerPlanck` (`Papers/arxiv-2311.13461/TransitionDensities.lean`)
- **Repaired formalization**: `Papers.arxiv_2311_13461.dmpsTransitionDensity`, `Papers.arxiv_2311_13461.integral_sq_mul_dmpsTransitionDensity_eq`, `Papers.arxiv_2311_13461.dmpsTransitionDensity_div_bmTransitionDensity_eq`, `Papers.arxiv_2311_13461.hasDerivAt_dmpsTransitionDensity_fokkerPlanck`, and `Papers.arxiv_2311_13461.hasLaw_dmpsArmProcess` (`Papers/arxiv-2311.13461/TransitionDensities.lean`).

---

### 2. Sign in the Resolvent Equation and Variation-of-Parameters Formula (`BAND_MR.tex:455, 502, 514-516`)

- **Compiled source claim**: Theorem 2.1 (`KARA`, `BAND_MR.tex:455`) and Lemma 2.3 (`LEM:FIRST-TECHNICAL`, `BAND_MR.tex:502`) state the inhomogeneous ODE as $\mathcal{L}_\alpha[p_\alpha] = h$, and Eq. (`EQ:PALPHA-INTEGRAL`, `BAND_MR.tex:514-516`) writes
  $$p_\alpha(x) = -\varphi_\alpha(x)\Pi_1(x) + \eta_\alpha(x)\Pi_2(x),$$
  while Eq. (`GITTINS-FORMULA-WRONSKIAN`, `BAND_MR.tex:445-446`) writes $M_\alpha(x) = W[p_\alpha, \varphi_\alpha](x) / W[1, \varphi_\alpha](x)$.
- **Discrepancy**:
  1. Differentiating $q(x) = -\varphi_\alpha(x)\Pi_1(x) + \eta_\alpha(x)\Pi_2(x)$ does not cancel the boundary-derivative terms; on driftless Brownian motion ($\mu = 0$, $\sigma = 1$, $\alpha = 1$) with the admissible reward $h = \mathrm{tanhReward}\,1\,1\,2$, one obtains $\mathcal{L}_1[q](0) = -\frac{\sqrt{2}}{2} h'(0) \le 0 < \frac{3}{2} = h(0)$.
  2. Conversely, the unique bounded $C^2$ solution of $\mathcal{L}_\alpha[q] = +h$ is $q = -p_\alpha$, where $p_\alpha = \varphi_\alpha \Pi_1 + \eta_\alpha \Pi_2$ is the bounded resolvent solving $\mathcal{L}_\alpha[p_\alpha] = -h$ (cf. Karatzas 1984, Eq. (3.5)). Substituting $q = -p_\alpha$ into (`GITTINS-FORMULA-WRONSKIAN`) negates the Gittins index and yields a strictly negative value on a positive reward function, opposite in sign to (`ALTERF`) and the stochastic Gittins index (`GIDEF`).
- **Counterexamples**:
  - `Papers.arxiv_2311_13461.errata_paperSignedResolventCandidate_bm_ne` (`Papers/arxiv-2311.13461/SmoothFitBarrier.lean`)
  - `Papers.arxiv_2311_13461.errata_neg_resolventSolution_bm_wronskian_neg` (`Papers/arxiv-2311.13461/SmoothFitBarrier.lean`)
- **Repaired formalization**: `Papers.arxiv_2311_13461.resolventSolution` ($p_\alpha = \varphi_\alpha \Pi_1 + \eta_\alpha \Pi_2$ solving $\mathcal{L}_\alpha[p_\alpha] = -h$), `Papers.arxiv_2311_13461.resolventSolution_isBounded_and_solves`, `Papers.arxiv_2311_13461.resolventSolution_unique_of_bounded`, `Papers.arxiv_2311_13461.gittinsWronskianFormula_resolventSolution_eq` (`Papers/arxiv-2311.13461/ResolventODE.lean`), and `Papers.arxiv_2311_13461.karatzas_gittins_wronskian` / `Papers.arxiv_2311_13461.karatzas_gittins_analytic` (`Papers/arxiv-2311.13461/KaratzasTheorem.lean`).

---

### 3. Reciprocal Wave-Number Prefactors in the Laplace Formula for $\Delta(0)$ (`BAND_MR.tex:1088-1090`)

- **Compiled source claim**: In the concluding remarks (`BAND_MR.tex:1088-1090`), the difference of Gittins indices at $x = 0$ is printed in terms of the one-sided Laplace transform $\tilde{h}(s) = \int_0^\infty h(u) e^{-s u}\,\mathrm{d}u$ as
  $$\Delta(0) = \frac{2}{\sigma_2^2}\bigl(\tilde{h}(B+A) + \tilde{h}(B-A)\bigr) - \frac{2}{\sigma_1^2}\tilde{h}(B_0).$$
- **Discrepancy**: Evaluating Eqs. (`PUREBrownian motion`) and (`GITTINS-DMPS`) at $x = 0$ yields $\rho_\pm(0)(B \pm A) = \frac{1}{\sigma_2^2 B}$ and $\frac{B_0}{\alpha} = \frac{2}{\sigma_1^2 B_0}$, so the exact identity is
  $$\Delta(0) = \frac{1}{\sigma_2^2 B}\bigl(\tilde{h}(B+A) + \tilde{h}(B-A)\bigr) - \frac{2}{\sigma_1^2 B_0}\tilde{h}(B_0).$$
  The printed formula omits the reciprocal wave-number factors $1/(2B)$ and $1/B_0$ (with a factor of $2$ in place of $1/B$).
- **Counterexample**:
  - `Papers.arxiv_2311_13461.errata_laplaceDiffAtZero_ne` (`Papers/arxiv-2311.13461/TransitionDensities.lean`, instantiated at $\sigma_1 = 2$, $\sigma_2 = 1$, $\alpha = 2$, $\Gamma = 6$, $h = \mathrm{tanhReward}\,2\,0\,1$).
- **Repaired formalization**: `Papers.arxiv_2311_13461.gittinsIndexDiff_at_zero_laplace` (`Papers/arxiv-2311.13461/TransitionDensities.lean`).

---

### 4. Parameter Bound in the Concluding Discussion of the DMPS Karatzas Condition (`BAND_MR.tex:1116`)

- **Compiled source claim**: The final paragraph (`BAND_MR.tex:1116`) refers to the global DMPS Karatzas hypothesis as $\frac{\Gamma}{\alpha} < 2$, whereas Corollary 3.5 (`CG5`, `BAND_MR.tex:827`) and `BAND_MR.tex:1121` state the sharp bound $\Gamma < \alpha / 2$ (equivalently $2\Gamma < \alpha$, i.e. $\frac{\Gamma}{\alpha} < \frac{1}{2}$).
- **Discrepancy**: For the DMPS drift $m(x) = \sigma^2 A \tanh(Ax)$ with $A = \sqrt{2\Gamma}/\sigma$, one has $m'(x) = 2\Gamma \operatorname{sech}^2(Ax)$, so $\alpha - m'(0) = \alpha - 2\Gamma \le 0$ whenever $\Gamma \ge \alpha / 2$. Thus the global condition (`KARA-CONDITION`) fails throughout $\frac{1}{2} \le \frac{\Gamma}{\alpha} < 2$.
- **Counterexample**:
  - `Papers.arxiv_2311_13461.dmps_not_satisfiesKaratzasDriftCondition_of_half_le` (`Papers/arxiv-2311.13461/TransitionDensities.lean`).
- **Repaired formalization**: `Papers.arxiv_2311_13461.dmps_satisfiesStrictKaratzasCondition` (`Papers/arxiv-2311.13461/MeasureChangeODE.lean`, under $0 < \Gamma < \alpha / 2$), `Papers.arxiv_2311_13461.cor_dmps_gittins` (`Papers/arxiv-2311.13461/MainResults.lean`), and `Papers.arxiv_2311_13461.dmps_satisfiesLocalKaratzasCondition` (`Papers/arxiv-2311.13461/TransitionDensities.lean`, proving the local tail condition (`equ:KARACONDI_local`) for all $\alpha, \Gamma > 0$).
