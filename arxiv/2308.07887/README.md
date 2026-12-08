# Formalization of `arXiv:2308.07887v1`: *On Regularized Radon-Nikodym Differentiation*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Duc Hoan Nguyen, Werner Zellinger, and Sergei V. Pereverzyev, *On regularized Radon-Nikodym differentiation* (`arXiv:2308.07887v1`, August 2023). All definitions, lemmas, propositions, theorems, specialization calculations, and analytical Section 6 identities in the compiled source—incorporating the verified statement repairs documented in [Formalization Notes](#formalization-notes)—are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On regularized Radon-Nikodym differentiation*
- **Author(s)**: Duc Hoan Nguyen, Werner Zellinger, Sergei V. Pereverzyev
- **Copyright**: Copyright © 2023 Duc Hoan Nguyen, Werner Zellinger, Sergei V. Pereverzyev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07887 (`arXiv:2308.07887v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source version**: `arXiv:2308.07887v1`.
- **Scope**: Formalizes all mathematical definitions, lemmas, propositions, theorems, specialization calculations, and analytical Section 6 identities from Sections 2–6 of the compiled preprint, with concrete counterexamples and repaired statements for three verified source discrepancies recorded in [Formalization Notes](#formalization-notes) and [`Errata.lean`](Papers/arxiv_2308_07887/Errata.lean): (1) `b_0^2 / n` variance term in `Lemma 1`; (2) explicit qualification `s = 1` (`HasQualification c 1 γ_1 g`, constant `max 1 (max γ_0 γ_1)`) and `CoversIndexFun c 1 φ` in `Proposition 7(1)`/`9(1)`/`Theorem 11` (and explicit qualification `s = 3/2` in `Proposition 13(1)`, matching the paper's proof); and (3) `ϑ(0) = 0`, operator Lipschitzness (`IsOperatorLipschitzOn`) in `ClassFIndexFun`, `CoversIndexFun c 1 ψ`, and `ψ(κ_0^2)` (under `‖T_p‖ ≤ κ_0^2`) in `Proposition 7(2)`/`9(2)`/`13(2)`. `Theorem 15` (`pointwise_error_rate_of_ge_lamStar`, `pointwise_error_optimal_rate`) is proved with the paper's stated `(log(2 / δ))^2` and `(log(1 / δ))^2` pointwise rates over the full range `λ_* ≤ λ ≤ ‖T_p‖` (`0 < δ ≤ 1`, resp. `0 < δ ≤ 1/2`), using dimension-free symmetric Operator Bernstein concentration on `(λ I + T_p)^{-1/2}(T_p - T_x)(λ I + T_p)^{-1/2}` in the effective-dimension regime and `Lemma 2` in the complementary tail regime. Empirical simulation box plots and scatter trajectories (Section 6, `Figures 2–3`) are empirical plots outside mathematical-theorem scope; the analytical Gaussian density ratio, shifted Gaussian kernel positive definiteness, iterative Gram-matrix system `(6.2)`, and an intended-domain joint non-vacuity witness are formalized in `Illustrations.lean`.
- **Conventions**: Throughout Sections 3–5, generic paper constants $c$ independent of $(n, m, \lambda, \delta)$ are formalized as explicit existential constants `∃ C > 0, ...` outside the quantifiers over $(n, m, \lambda, \delta)$, and probabilistic concentration bounds hold over the full intended confidence range `0 < δ ≤ 1` (`0 < δ ≤ 2` for `Lemmas 1–2`, `0 < δ ≤ 1/2` for optimal-rate `log(1/δ)` bounds).

## Module Map

| Module | Source Section | Contents |
| :--- | :--- | :--- |
| [`Papers/arxiv_2308_07887/`](Papers/arxiv_2308_07887/) | Umbrella | Re-exports all modules in `Papers.arxiv_2308_07887`. |
| [`Defs.lean`](Papers/arxiv_2308_07887/Defs.lean) | Sec. 2–4 | `popCovOp`, `empCovOp`, `empRHS`, `lavrentievEstimator`, `genRegEstimator`, `approxBar`, `christoffelFun`, `supChristoffelFun`, `bnAux`, `upsilonAux`, `xiRatioOpNorm`, `IsRegularizationFilter`, `HasQualification`, `CoversIndexFun`, `ClassFIndexFun`, `KernelSourceCondition`. |
| [`SpectralFilters.lean`](Papers/arxiv_2308_07887/SpectralFilters.lean) | Sec. 2, 3, 5, 6 | Real Hilbert-space Löwner–Heinz (`rpow_le_rpow_real`) and Cordes (`norm_rpow_comp_rpow_le_real`) inequalities, operator monotone/concave properties, `Lemma 3` (`sup_regResidual_mul_le`), `Lemma 5` (`supChristoffelFun_le_of_kernelSourceCondition`), filter resolvent inequalities, and `iteratedLavrentievFilter`. |
| [`Concentration.lean`](Papers/arxiv_2308_07887/Concentration.lean) | Sec. 2, 4 | Population equation `(2.1)` (`popCovOp_beta_eq_popCovOp_one`), `Lemma 2` (`huang_two_sample_concentration`), repaired `Lemma 1` (`resolvent_empirical_residual_concentration`), empirical covariance concentration `(4.5)`–`(4.6)` for `0 < δ ≤ 1`, and resolvent perturbation bounds `(4.7)`–`(4.8)`. |
| [`Errata.lean`](Papers/arxiv_2308_07887/Errata.lean) | Sec. 2–4 | Concrete RKHS and operator counterexamples for `Lemma 1` (`lemma2_1_linear_b0_counterexample`), `Proposition 7(1)` / bounded operator monotonicity (`prop4_1_missing_qualification_counterexample`, `bounded_opMonotone_not_coversIndexFun`), and `ClassFIndexFun` / `ψ(κ_0)` (`scalar_lipschitz_not_operator_lipschitz`, `prop4_1_psi_kappa0_counterexample`). |
| [`RkhsError.lean`](Papers/arxiv_2308_07887/RkhsError.lean) | Sec. 4.1–4.3 | RKHS error decomposition `(4.2)`, approximation error bounds (`Proposition 7`), noise propagation bounds (`Proposition 8`), and combined RKHS error bounds (`Proposition 9`). |
| [`RkhsRates.lean`](Papers/arxiv_2308_07887/RkhsRates.lean) | Sec. 4.3–4.4 | Effective-dimension parameter calibration (`Lemma 10`), RKHS convergence rates (`Theorem 11`), power-law specialization (`Remark 12`), and large-sample calibration comparison (`Figure 1`). |
| [`PointwiseBounds.lean`](Papers/arxiv_2308_07887/PointwiseBounds.lean) | Sec. 5.1–5.2 | Pointwise reproducing decomposition `(5.1)`–`(5.2)`, pointwise approximation bounds (`Proposition 13`), and pointwise noise propagation bounds (`Proposition 14`). |
| [`SymmCovConcentration.lean`](Papers/arxiv_2308_07887/SymmCovConcentration.lean) | Sec. 5.3 | Dimension-free symmetric normalized covariance concentration via finite-dimensional Hilbert-basis compression and intrinsic-dimension Matrix Bernstein (`normalized_empCovOp_quad_concentration`, `xiRatioOpNorm_linear_of_ge_lamStar`). |
| [`PointwiseRates.lean`](Papers/arxiv_2308_07887/PointwiseRates.lean) | Sec. 5.3 | High-probability pointwise convergence rates `(log(2/δ))^2` / `(log(1/δ))^2` (`Theorem 15`) and power-law pointwise specialization (`Remark 16`). |
| [`Illustrations.lean`](Papers/arxiv_2308_07887/Illustrations.lean) | Sec. 6 | Gaussian Radon-Nikodym density ratio (`gaussianReal_eq_withDensity_gaussianDensityRatio`), shifted Gaussian kernel (`posSemidef_shiftedGaussianKernel`), iterative Gram-matrix recurrence `(6.2)` (`iteratedLavrentievStep_gram_system`), and intended-domain joint non-vacuity witness (`exists_joint_regularized_rn_domain_witness`, covering both operator-monotone and `ClassFIndexFun` regimes). |

## Main Source Correspondence

| Source Item | Lean Declaration(s) |
| :--- | :--- |
| Equation `(2.1)` (`sec_2_assum.tex:36`) | `popCovOp_beta_eq_popCovOp_one` |
| Lemma 1 (`sec_2_assum.tex:77-82`) | `resolvent_empirical_residual_concentration` (repaired), `lemma2_1_linear_b0_counterexample` (counterexample) |
| Lemma 2 (`sec_2_assum.tex:85-88`) | `huang_two_sample_concentration` |
| Section 3.2 Class $\mathcal{F}(0, c)$ (`sec_3_gen_reg.tex:48-56`) | `ClassFIndexFun`, `IsOperatorLipschitzOn`, `scalar_lipschitz_not_operator_lipschitz`, `bounded_opMonotone_not_coversIndexFun` (counterexamples) |
| Lemma 3 (`sec_3_gen_reg.tex:62-68`) | `sup_regResidual_mul_le` |
| Assumption 4 & Lemma 5 (`sec_3_gen_reg.tex:72-82`) | `KernelSourceCondition`, `supChristoffelFun_le_of_kernelSourceCondition` |
| Proposition 7 (`sec_4_error_es.tex:30-39`) | `approxBar_error_of_opMonotone`, `approxBar_error_of_classF` (repaired), `prop4_1_missing_qualification_counterexample`, `prop4_1_psi_kappa0_counterexample` (counterexamples) |
| Proposition 8 (`sec_4_error_es.tex:44-47`) | `propagation_error_bound_deterministic`, `propagation_error_concentration` |
| Proposition 9 (`sec_4_error_es.tex:69-79`) | `rkhs_error_combined_of_opMonotone`, `rkhs_error_combined_of_classF` (repaired) |
| Lemma 10 (`sec_4_error_es.tex:96-110`) | `exists_effectiveDim_div_eq_nat`, `bnAux_le_of_ge_lamStar`, `upsilonAux_le_of_ge_lamStar`, `bnAux_mul_add_sqrt_le_of_ge_lamStar` |
| Theorem 11 (`sec_4_error_es.tex:113-120`) | `rkhs_error_rate_of_ge_lamStar`, `rkhs_error_optimal_rate` |
| Remark 12 & Figure 1 (`sec_4_error_es.tex:124-152`) | `power_law_rkhs_rate_exponent`, `optimal_lam_ge_lamStar_of_large_sample` |
| Proposition 13 (`sec_5_pointwise.tex:20-28`) | `pw_approxBar_error_of_opMonotone`, `pw_approxBar_error_of_classF` (repaired) |
| Proposition 14 (`sec_5_pointwise.tex:115-118`) | `pw_propagation_error_bound` |
| Theorem 15 (`sec_5_pointwise.tex:138-145`) | `pointwise_error_rate_of_ge_lamStar`, `pointwise_error_optimal_rate` |
| Remark 16 (`sec_5_pointwise.tex:147-155`) | `power_law_pointwise_rate_exponent` |
| Section 6 Identities (`sec_6_experiment.tex:5-33`) | `gaussianReal_eq_withDensity_gaussianDensityRatio`, `posSemidef_shiftedGaussianKernel`, `iteratedLavrentievStep_gram_system`, `exists_joint_regularized_rn_domain_witness` |

## Formalization Notes

This section records three verified mathematical statement discrepancies identified in the compiled LaTeX source of Duc Hoan Nguyen, Werner Zellinger, and Sergei V. Pereverzyev, *On regularized Radon-Nikodym differentiation* (`arXiv:2308.07887v1`).

### 1. Variance-Exponent Typo in Lemma 1 (`sec_2_assum.tex:80`)

- **Compiled location**: `sec_2_assum.tex`, Lemma 1 (line 80) vs. proof of Lemma 1 (line 97) and Proposition 8 (`sec_4_error_es.tex`, line 61).
- **Discrepancy**: The displayed inequality in Lemma 1 writes
  $$\|(\lambda I + J_p^* J_p)^{-1/2} (S_{X_p}^* S_{X_p} \beta - S_{X_q}^* S_{X_q} \mathbf{1})\|_{\mathcal{H}_K} \le \left(1 + \sqrt{2 \log \frac{2}{\delta}}\right) \sqrt{\mathcal{N}_\infty(\lambda)} \sqrt{\frac{b_0}{n} + \frac{1}{m}},$$
  with linear $b_0 / n$ inside the square root. However, Lemma 2 (line 87, citing Huang et al., 2006, Lemma 4) has $b_0^2 / n + 1 / m$, and the proof of Lemma 1 (line 97) as well as Proposition 8 (`sec_4_error_es.tex:61`) directly write $\sqrt{b_0^2 / n + 1 / m}$. When $b_0 > 1$, $b_0 / n < b_0^2 / n$, so the un-squared expression in line 80 does not hold in general.
- **Counterexample (`Papers.arxiv_2308_07887.lemma2_1_linear_b0_counterexample`)**: In `Papers/arxiv_2308_07887/Errata.lean`, we construct a two-point RKHS $\mathcal{H}_K = \mathbb{R}^2$ on $\mathbf{X} = \{0, 1\}$ with Kronecker delta kernel $K(i, j) = \delta_{ij}$, source law $p = \frac{1}{200}\delta_0 + \frac{199}{200}\delta_1$, target law $q = \delta_0$, Radon-Nikodym derivative $\beta(0) = 200$, $\beta(1) = 0$ ($b_0 = 200$), $\kappa_0 = 1$, sample sizes $n = m = 1$, $\lambda = 1$, and confidence parameter $\delta = \frac{1}{400}$. On the sample event $\{x_0 = 0,\, x'_0 = 0\}$—which has probability $\frac{1}{200} > \delta = \frac{1}{400}$, so the bound fails with probability exceeding $\delta$—the weighted residual norm satisfies
  $$\|(\lambda I + J_p^* J_p)^{-1/2} (S_{X_p}^* S_{X_p} \beta - S_{X_q}^* S_{X_q} \mathbf{1})\|_{\mathcal{H}_K} = 199 \sqrt{\frac{200}{201}} > 132,$$
  whereas $\mathcal{N}_\infty(1) \le 1$ and
  $$\left(1 + \sqrt{2 \log \frac{2}{\delta}}\right) \sqrt{\mathcal{N}_\infty(1)} \sqrt{\frac{b_0}{1} + \frac{1}{1}} < 5 \sqrt{201} < 75 < 132.$$
- **Formalized repair (`Papers.arxiv_2308_07887.resolvent_empirical_residual_concentration`)**: In `Papers/arxiv_2308_07887/Concentration.lean`, Lemma 1 is formalized with the squared variance term $\sqrt{b_0^2 / n + 1 / m}$ matching line 97 and Proposition 8 (`sec_4_error_es.tex:61`).

### 2. Omitted Qualification $s \ge 1$ in Proposition 7(1) (`sec_4_error_es.tex:34-35`) & Bounded Operator Monotonicity (`sec_3_gen_reg.tex:48-50`)

- **Compiled location**: `sec_4_error_es.tex`, Proposition 7(1) (lines 30–35), Proposition 9(1) (lines 69–74), Theorem 11 (lines 113–119), `sec_5_pointwise.tex`, Proposition 13(1) (lines 20–28, 38), and `sec_3_gen_reg.tex` (lines 48–50).
- **Discrepancy**:
  1. Proposition 7(1) states $\|\beta - \bar{\beta}^\lambda\|_{\mathcal{H}_K} \le c (\gamma_0 + \gamma_{-1}) \Xi \varphi(\lambda)$ assuming only that $\varphi$ is operator monotone and $g_\lambda$ is a regularization filter (Eq. (3.1)), without assuming qualification $s \ge 1$ (Eq. (3.2)). In fact, a convergent filter with qualification $1/2 < 1$ satisfies Eq. (3.1) (`IsRegularizationFilter`) with $\gamma_0 = \gamma_{-1/2} = \gamma_{-1} = 1$ while violating the claimed bound as $\lambda \to 0^+$, because bounding $\|r_\lambda(T_x) \varphi(T_x)\|$ via Lemma 3 requires qualification $s \ge 1$ covering $\varphi$, yielding constant $\max \{1, \gamma_0, \gamma_1\}$ (with $\gamma_1$ in place of $\gamma_{-1}$).
  2. Section 3.2 treats operator-monotone index functions on $[0, c]$ as automatically covered by qualification $s = 1$ ($t \mapsto t / \varphi(t)$ non-decreasing on $(0, c]$). While every function operator-monotone on all $[0, \infty)$ is concave and satisfies this (`IsOperatorMonotoneOn.coversIndexFun_one`), bounded operator monotonicity on a compact interval $[0, c]$ alone does not imply non-decreasingness of $t / \varphi(t)$.
- **Counterexamples (`Papers.arxiv_2308_07887.prop4_1_missing_qualification_counterexample`, `bounded_opMonotone_not_coversIndexFun`)**:
  - In `Papers/arxiv_2308_07887/Errata.lean`, `prop4_1_missing_qualification_counterexample` takes `twoPointRKHS` with $p = \frac{1}{2}\delta_0 + \frac{1}{2}\delta_1$, $q = \delta_0$, $\varphi(t) = t$, $x = (0, 1)$ ($\Xi = 1$), and $g_\lambda(t) = (\sqrt{\lambda} + t)^{-1}$ for $0 < \lambda \le 1$. Here `g` satisfies `IsRegularizationFilter 1 1 1 1 g` (qualification $1/2 < 1$), yet $\|\beta - \bar{\beta}^\lambda\| = \frac{2\sqrt{\lambda}}{\sqrt{\lambda} + 1/2}$ exceeds $C (\gamma_0 + \gamma_{-1}) \Xi \varphi(\lambda) \|\nu_q\| = 8 C \lambda$ for arbitrarily small $\lambda > 0$.
  - `bounded_opMonotone_not_coversIndexFun` proves $\varphi(t) = (2 - t)^{-1} - \frac{1}{2}$ satisfies `IsOperatorMonotoneOn 1 φ`, $\varphi(0) = 0$, and $\varphi(t) > 0$ on $(0, 1]$, yet fails `CoversIndexFun 1 1 φ` ($t / \varphi(t)$ decreases from $3$ at $t = 1/2$ to $2$ at $t = 1$).
- **Formalized repair**: `approxBar_error_of_opMonotone`, `rkhs_error_combined_of_opMonotone`, and `rkhs_error_rate_of_ge_lamStar` explicitly include `HasQualification c 1 γ₁ g` (with constant `max 1 (max γ₀ γ₁)`) and `CoversIndexFun c 1 φ`. Analogously, for Proposition 13(1) (`pw_approxBar_error_of_opMonotone`), the formalization explicitly requires qualification `s = 3/2` (`HasQualification c (3 / 2) γ₃₂ g`), matching the paper's proof (`sec_5_pointwise.tex:38`), alongside `CoversIndexFun c 1 φ`.

### 3. Class $\mathcal{F}(0, c)$ Regularity (`sec_3_gen_reg.tex:52`, `sec_5_pointwise.tex:105`) and $\psi(\kappa_0)$ vs $\psi(\kappa_0^2)$ (`sec_4_error_es.tex:37`)

- **Compiled location**: `sec_3_gen_reg.tex` (line 52), `sec_4_error_es.tex` (Proposition 7(2), line 37), and `sec_5_pointwise.tex` (Proposition 13(2), lines 22 and 105).
- **Discrepancies**:
  1. **Typo $\vartheta(t) = 0$ and scalar vs operator Lipschitzness**: `sec_3_gen_reg.tex:52` writes `$\vartheta(t) = 0$` (intended $\vartheta(0) = 0$) and assumes only that $\vartheta$ is scalar $1$-Lipschitz ($|\vartheta(t) - \vartheta(t')| \le |t - t'|$). However, the proofs of Proposition 7(2) and Proposition 13(2) (`sec_5_pointwise.tex:105`) apply operator Lipschitzness $\|\vartheta(T_p) - \vartheta(T_x)\| \le \|T_p - T_x\|$, which is strictly stronger than scalar $1$-Lipschitzness even for monotone functions vanishing at $0$.
  2. **$\psi(\kappa_0)$ vs $\psi(\kappa_0^2)$**: Under the standing kernel bound $\|K(\cdot, x)\|_{\mathcal{H}_K} \le \kappa_0$, the population covariance operator satisfies $\|T_p\| \le \kappa_0^2$ (`opNorm_popCovOp_le_sq`), not $\|T_p\| \le \kappa_0$. Consequently, the $\psi(\|T_p\|)$ term produced by splitting $\psi(T_p)$ evaluates to $\psi(\kappa_0^2)$ rather than $\psi(\kappa_0)$ whenever $\kappa_0 > 1$.
- **Counterexamples (`Papers.arxiv_2308_07887.scalar_lipschitz_not_operator_lipschitz`, `prop4_1_psi_kappa0_counterexample`)**:
  - `scalar_lipschitz_not_operator_lipschitz` proves $\vartheta(t) = \max(0, t - \frac{1}{2})$ is monotone non-decreasing on $[0, 1]$, satisfies $\vartheta(0) = 0$, and is scalar $1$-Lipschitz, yet violates `IsOperatorLipschitzOn 1 1 ϑ` already on `EuclideanSpace ℝ (Fin 2)`.
  - `prop4_1_psi_kappa0_counterexample` constructs a canonical `RKHS.OfKernel` space on `Fin 2` with kernel $K(i, j) = 9 \delta_{ij}$ ($\kappa_0 = 3$, $\|T_p\| = \kappa_0^2 = 9$), $p = q = \delta_0$, $\varphi(t) = t^2$ with $\vartheta = \psi = \mathrm{id}$, and $g$ = $3$-iterated Lavrentiev filter, showing that $\|\beta - \bar{\beta}^\lambda\| = \frac{1}{3}$ strictly exceeds $C \Xi \varphi(\lambda) \|\nu_q\| + \psi(\kappa_0) \gamma_0 \|T_p - T_x\| \|\nu_q\| \le C \lambda (\lambda + 9)/243 + 1/9$ for sufficiently small $\lambda > 0$.
- **Formalized repair**: `ClassFIndexFun` (`Papers/arxiv_2308_07887/Defs.lean`) requires $\vartheta(0) = 0$ and `IsOperatorLipschitzOn c L_ϑ ϑ`; Proposition 7(2), Proposition 9(2), and Proposition 13(2) use $\|T_p\| \le \kappa_0^2 \le c$ and $\psi(\kappa_0^2)$ (and retain explicit `CoversIndexFun c 1 ψ` alongside `IsOperatorMonotoneOn c ψ` per Note 2 above, since bounded $[0, c]$ operator monotonicity does not imply qualification-$1$ covering).
