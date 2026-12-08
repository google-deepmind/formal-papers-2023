# Hybrid Parametric Classes of Isotropic Covariance Functions for Spatial Random Fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the preprint:

> Alfredo Alegría, Fabián Ramírez, Emilio Porcu, *Hybrid Parametric Classes of Isotropic Covariance Functions for Spatial Random Fields*, `arXiv:2301.05602` (2023).

All mathematical definitions, scale-mixture representations, positive-definiteness characterizations, mean-square differentiability theorems, asymptotic decay and lower-bound results, hole-effect negativity witnesses, multivariate/spherical extensions, and four repaired statement discrepancies from Sections 2, 3, and 5 of `ARP2022-updated.tex` (`arXiv:2301.05602`) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external axiomatized theorems, and zero open-conjecture hypotheses. Section 4 of the paper (`Simulated Data` and `A Real Data Illustration`) consists of empirical Monte Carlo experiments, cross-validation tables, and a geostatistical mining case study without formal mathematical theorems.

## Source & Attribution

- **Title**: *Hybrid Parametric Classes of Isotropic Covariance Functions for Spatial Random Fields*
- **Author(s)**: Alfredo Alegría, Fabián Ramírez, Emilio Porcu
- **Copyright**: Copyright © 2023 Alfredo Alegría, Fabián Ramírez, Emilio Porcu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05602 (`arXiv:2301.05602v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

The paper constructs *hybrid* isotropic covariance functions on $\mathbb{R}^d$ by splitting the Gaussian scale-mixture integral at cutoff parameters $\xi_1, \xi_2 > 0$:

$$\widetilde{\varphi}(h; \bm{\lambda}, \bm{\omega}, \bm{\xi}) = \omega_1 \int_0^{\xi_1} \phi_1(h; u) g_1(u; \bm{\lambda}_1)\,\mathrm{d}u + \omega_2 \int_{\xi_2}^\infty \phi_2(h; u) g_2(u; \bm{\lambda}_2)\,\mathrm{d}u,$$

decoupling local sample-path / mean-square regularity (controlled by the $u \to \infty$ tail $g_2$) from global long-range decay or negative dependence (controlled by the $u \to 0^+$ segment $g_1$ and $\phi_1$).

1. **Background, Schoenberg's theorem & classical models (`Basic.lean`)**:
   Bridges `TauCeti.IsPositiveDefiniteSub` with `ProbabilityTheory.IsCovarianceKernel` and finite quadratic forms (`isPositiveDefiniteSub_radial_iff_isCovarianceKernel`), states Schoenberg's all-dimension Gaussian scale-mixture equivalence (`schoenberg_isotropic_measure_iff`), formalizes the Matérn (`maternProfile`, `gMatern`, $\nu = 1/2$ exponential limit, inverse-Gamma mixture, and $\nu \to \infty$ Gaussian limit `tendsto_maternProfile_gaussian`), Cauchy (`cauchyProfile`, `gCauchy`, Gamma mixture, polynomial $h^{-\nu}$ decay), and Generalized Cauchy (`genCauchyProfile`, all-dimension Bernstein validity for $\delta \in (0, 2]$, and the sharp mean-square differentiability dichotomy $\delta = 2$ vs. $\delta < 2$) families, and proves covariance validity of general kernel mixtures (`kernelMixture`, `isCovarianceKernel_kernelMixture`).
2. **General hybrid construction & bridge/superposition limits (`GeneralHybrid.lean`)**:
   Formalizes the piecewise density `hybridMixingDensity`, Gaussian hybrid mixture `hybridGaussianProfile` / `hybridGaussianKernel`, continuity, Schoenberg Laplace measure uniqueness (`existsUnique_representsLaplace_hybridGaussian`), the local-vs.-global regularity equivalence (`isMeanSquareDifferentiable_hybridGaussian_iff`), and exponential tail dominance of the tail component (`tendsto_pow_mul_hybridGaussianProfile_sub_head`); formalizes `hybridGeneralKernel`, dominated-convergence continuity, dimension sufficiency $d \le \min(d_1', d_2')$ (`isPositiveDefiniteSub_hybridGeneralKernel_euclidean`), and Remark `\label{remark1}` limits (`\xi \to 0^+`, `\xi \to \infty`, superposition decomposition and $(\xi_1, \xi_2) \to (\infty, 0^+)$); and refutes the necessity direction of the line-292 equivalence via an explicit $\mathbb{R}^2$ hybrid kernel built from components valid only up to dimensions $d_1' = 1$ and $d_2' = 4$ (`not_hybridGeneralKernel_pd_iff_min_dim`).
3. **Hybrid Cauchy–Matérn ($\mathcal{CM}$) class (`CauchyMatern.lean`)**:
   Formalizes `hybridCauchyPieceProfile`, `hybridMaternTailProfile`, `hybridCauchyMaternProfile`, and the five-parameter parsimonious family `parsimoniousCMProfile` (line 400); proves Proposition `\label{botellazo}` via the truncated Gamma and inverse-Gamma integrals on top of `Real.generalizedIncompleteGamma`; proves Proposition `\label{botellazo2}` establishing both $\kappa$-times mean-square differentiability iff $\kappa < \nu_2$ (`isMeanSquareDifferentiable_hybridCauchyMatern_iff`) and $h^{-\nu_1}$ polynomial decay (`tendsto_hybridCauchyMaternProfile_div_rpow`); and instantiates the theory on a canonical Gaussian process `parsimoniousCMWitnessLaw` over `EuclideanSpace ℝ (Fin 2)` (`exists_parsimoniousCM_gaussianProcess_witness`).
4. **Difference-of-Gaussians lemma (`HoleEffectPosa.lean`)**:
   Formalizes Posa's kernel `posaKernel` and the hole-effect Gaussian block `holeGaussianKernel`, computes the exact $d$-dimensional Fourier transform (`fourier_posaKernel`), proves the repaired closed sharp criterion $1 \le a / b \le (A / B)^{2/d}$ (`isPositiveDefiniteSub_posaKernel_iff`, `isPositiveDefiniteSub_holeGaussianKernel_iff`), disproves both strict boundary inequalities (`not_lema_posa_left_boundary`, `not_lema_posa_right_boundary`, `not_lema_posa_iff`), and establishes hole-effect negativity (`exists_holeGaussianProfile_neg`) together with the exact global minimum (`holeGaussianProfile_ge_minimum`, `holeGaussianProfile_eq_minimum`).
5. **Hybrid Hole-Effect–Matérn ($\mathcal{HM}$) class (`HoleEffectMatern.lean`)**:
   Formalizes `hybridHolePieceProfile`, `hybridHoleMaternProfile`, and `parsimoniousHMProfile`; proves all-dimension sufficiency on $1 \le \eta \le \tau^{2/d}$ (`isPositiveDefiniteSub_hybridHoleMaternKernel`), exact `iff` on the first piece alone (`isPositiveDefiniteSub_hybridHolePieceKernel_iff`), and three counterexamples refuting the literal `iff` in Proposition `\label{new_thm}` (`not_new_thm_left_boundary`, `not_new_thm_right_boundary`, `not_new_thm_strict_exterior`, `not_new_thm_iff`); proves Proposition `\label{botellazo3}` mean-square differentiability iff $\kappa < \nu_2$ (`isMeanSquareDifferentiable_hybridHoleMatern_iff`); repairs the inverse-Gamma cutoff scale in Equation `\label{lower_bound}` (`hybridHoleMaternProfile_ge`) while refuting the literal $\alpha_1 / \xi_1$ formula (`not_literal_lower_bound`, `not_forall_literal_lower_bound`); proves the asymptotic limits as $\xi_1 \to \infty$, $\xi_1 \to 0^+$, and $\eta \to 1^+$; and proves general hole-effect negativity (`exists_hybridHoleMaternProfile_neg`) and a canonical Gaussian process witness (`exists_gaussianProcessLaw_parsimoniousHM_holeEffect`).
6. **Multivariate and spherical hybrid models (`Perspectives.lean`)**:
   Formalizes matrix-valued hybrid kernels via Schur/Hadamard product and Bochner integration (`hybridMatrixKernel`, `isCovarianceKernel_hybridMatrixKernel`), realized as multivariate Gaussian processes (`hybridMatrixGaussianLaw`) with a $p = 2$ coupled witness (`exists_bivariateHybridGaussianProcess`), and spherical hybrid Schoenberg series (`hybridSphericalCoeff`, `hybridSphericalKernel`) on `Metric.sphere (0 : E) 1` with geodesic distance (`geodesicDist`), covariance validity (`isCovarianceKernel_hybridSphericalKernel`), and a concrete $\mathbb{S}^2$ Gaussian field witness (`exists_sphereTwoHybridGaussianProcess`).

See [Formalization Notes](#formalization-notes) for detailed statements, mathematical explanations, Lean counterexamples, and repaired theorems for the four Section 3 statement discrepancies.

## Section-to-Module Mapping

| Paper Section (`ARP2022-updated.tex`) | Mathematical Content | Lean Module |
| :--- | :--- | :--- |
| Section 2 (`\label{background}`, L176–248) & Eqs. `(\ref{gamma})`, `(\ref{inverse_gamma})` | Isotropy, Schoenberg's theorem, Matérn, Cauchy, Generalized Cauchy, kernel mixtures | [`Basic.lean`](Papers/arxiv_2301_05602/Basic.lean) |
| Section 3.1 (`\label{sec3}`, L271–306) | Hybrid Gaussian mixtures, general hybrid kernels, line-292 `iff` disproof, Remark `\label{remark1}` | [`GeneralHybrid.lean`](Papers/arxiv_2301_05602/GeneralHybrid.lean) |
| Section 3.2 (`\label{closed-models}`, L314–405) | Hybrid Cauchy–Matérn ($\mathcal{CM}$), Propositions `\label{botellazo}` & `\label{botellazo2}`, parsimonious CM | [`CauchyMatern.lean`](Papers/arxiv_2301_05602/CauchyMatern.lean) |
| Section 3.3 (L442–469, L489–490) | Lemma `\label{lema_posa}`, Eq. `(\ref{neg_gaussian})`, Fourier transform, boundary disproofs, global minimum | [`HoleEffectPosa.lean`](Papers/arxiv_2301_05602/HoleEffectPosa.lean) |
| Section 3.3 (L418–512) | Hybrid Hole-Effect–Matérn ($\mathcal{HM}$), Props. `\label{new_thm}` & `\label{botellazo3}`, Eq. `(\ref{lower_bound})` repairs & disproofs | [`HoleEffectMatern.lean`](Papers/arxiv_2301_05602/HoleEffectMatern.lean) |
| Section 4 (L523–655) | Empirical simulation studies & Colombian nickel dataset tables/plots (no formal theorems) | — |
| Section 5 (`\label{sec5}`, L666–688) | Multivariate hybrid matrix kernels & spherical Schoenberg hybrid models (`\widetilde{\beta}_\ell`) | [`Perspectives.lean`](Papers/arxiv_2301_05602/Perspectives.lean) |
| Umbrella re-export | Re-exports all six modules under `namespace Papers.arxiv_2301_05602` | [`Papers/arxiv_2301_05602/`](Papers/arxiv_2301_05602/) |

## Verification

From the repository root, run:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2301_05602'
lake exe axioms --module 'Papers.arxiv_2301_05602'
```

## Formalization Notes

This document records four statement discrepancies observed while formalizing Alfredo Alegría, Fabián Ramírez, and Emilio Porcu, *Hybrid Parametric Classes of Isotropic Covariance Functions for Spatial Random Fields*, `arXiv:2301.05602` (`ARP2022-updated.tex`). Each item below is accompanied by a compiling counterexample satisfying every standing and local hypothesis of the compiled LaTeX source, together with the corresponding sharp or corrected result proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Section 3.1 (`ARP2022-updated.tex`, line 292): Sufficiency vs. Necessity of $d \le \min(d_1', d_2')$ in General Hybrid Mixtures

### Compiled source statement (`arXiv:2301.05602`)

Following Equation `(\ref{expresion10_gen})`, line 292 states:

> If $\phi_i$ is a valid covariance function in $\mathbb{R}^d$ for $d \le d_i'$, for some $d_i' \in \mathbb{N}$, $i = 1, 2$, then (\ref{expresion10_gen}) is a valid model in $\mathbb{R}^d$ if and only if $d \le \min(d_1', d_2')$.

### Discrepancy

Because the cone of positive-definite functions on $\mathbb{R}^d$ is closed under nonnegative scaling and integration (`isPositiveDefiniteSub_hybridGeneralKernel_euclidean`), $d \le \min(d_1', d_2')$ is always **sufficient** for (\ref{expresion10_gen}) to be positive definite in $\mathbb{R}^d$. However, **necessity** fails: a non-positive-definite first segment $\omega_1 \int_0^{\xi_1} \phi_1(h; u) g_1(u)\,\mathrm{d}u$ in dimension $d > d_1'$ can have its negative Fourier spectral density cancelled everywhere by a strictly positive second segment $\omega_2 \int_{\xi_2}^\infty \phi_2(h; u) g_2(u)\,\mathrm{d}u$ when $d \le d_2'$ and $\omega_2$ is sufficiently large.

### Counterexample and repaired theorem (`Papers/arxiv_2301_05602/GeneralHybrid.lean`)

- **Counterexample construction** (`d = 2 > min 1 4`):
  - Segment kernels: $\phi_1(h; u) = 2\exp(-3u\|h\|^2) - \exp(-u\|h\|^2)$ (`counterexamplePhi1`, positive definite on $\mathbb{R}^d$ iff $d \le 1$ by `isPositiveDefiniteSub_counterexamplePhi1_iff`) and $\phi_2(h; u) = \frac{4}{3}\exp(-2u\|h\|^2) - \frac{1}{3}\exp(-u\|h\|^2)$ (`counterexamplePhi2`, positive definite on $\mathbb{R}^d$ iff $d \le 4$ by `isPositiveDefiniteSub_counterexamplePhi2_iff`), both continuous, isotropic, and normalized to $1$ at $h = 0$.
  - Continuous bounded probability densities: $g_1(u) = 2u$ on $[0, 1)$ (`counterexampleG1`, $\xi_1 = 1$) and $g_2(u) = \exp(-(u - 4))$ on $[4, \infty)$ (`counterexampleG2`, $\xi_2 = 4$), with weights $\omega_1 = 1$ and $\omega_2 = 300$.
  - `Papers.arxiv_2301_05602.isPositiveDefiniteSub_counterexampleHybrid_fin_two` proves by explicit Euclidean Fourier synthesis that the resulting hybrid kernel is positive definite on `EuclideanSpace ℝ (Fin 2)` (and hence induces a valid covariance kernel via `isCovarianceKernel_counterexampleHybrid_fin_two`), even though $2 > \min(1, 4) = 1$.
  - `Papers.arxiv_2301_05602.not_hybridGeneralKernel_pd_iff_min_dim` refutes the universally quantified equivalence under all continuity, boundedness, normalization, probability-density, and sharp dimension-bound assumptions.
- **Repaired theorem**:
  - `Papers.arxiv_2301_05602.isPositiveDefiniteSub_hybridGeneralKernel_euclidean` establishes the valid sufficiency direction $d \le \min(d_1', d_2') \implies \text{positive definiteness on }\mathbb{R}^d$.

---

### 2. Section 3.3, Lemma `\label{lema_posa}` & Eq. `(\ref{condition_posa})` (`ARP2022-updated.tex`, lines 445–449): Strict vs. Closed Endpoint Bounds

### Compiled source statement (`arXiv:2301.05602`)

Lemma `\label{lema_posa}` states that $h \mapsto A\exp(-a h^2) - B\exp(-b h^2)$ is positive definite in $\mathbb{R}^d$ if and only if
$$1 < \frac{a}{b} < \left(\frac{A}{B}\right)^{2/d}.$$

### Discrepancy

Evaluating the $d$-dimensional Euclidean Fourier transform gives the continuous radial spectral density
$$A\left(\frac{\pi}{a}\right)^{d/2}\exp\!\left(-\frac{\pi^2\|\zeta\|^2}{a}\right) - B\left(\frac{\pi}{b}\right)^{d/2}\exp\!\left(-\frac{\pi^2\|\zeta\|^2}{b}\right),$$
which is everywhere nonnegative (hence by Bochner's theorem the kernel is positive definite on $\mathbb{R}^d$, for $d \ge 1$ and $A, B, a, b > 0$) if and only if the **closed** inequalities $1 \le \frac{a}{b} \le \left(\frac{A}{B}\right)^{2/d}$ hold. At $a = b$ with $A \ge B$, the kernel collapses to $(A - B)\exp(-b\|h\|^2)$, and at $a/b = (A/B)^{2/d}$ the spectral density vanishes at frequency $0$ while remaining positive elsewhere.

### Counterexamples and sharp characterization (`Papers/arxiv_2301_05602/HoleEffectPosa.lean`)

- **Boundary counterexamples** (dimension $d = 1$, $A = 2$, $B = 1$, $b = 1$):
  - `Papers.arxiv_2301_05602.not_lema_posa_left_boundary` proves positive definiteness at the left endpoint $a = 1$ ($a/b = 1$), where strict $1 < a/b$ fails.
  - `Papers.arxiv_2301_05602.not_lema_posa_right_boundary` proves positive definiteness at the right endpoint $a = 4$ ($a/b = 4 = (2/1)^{2/1}$), where strict $a/b < (A/B)^{2/d}$ fails.
  - `Papers.arxiv_2301_05602.not_lema_posa_iff` negates the universally quantified strict `iff`.
- **Sharp repaired equivalence**:
  - `Papers.arxiv_2301_05602.isPositiveDefiniteSub_posaKernel_iff` and `Papers.arxiv_2301_05602.isPositiveDefiniteSub_holeGaussianKernel_iff` establish exact `iff` characterizations with closed bounds $1 \le a/b \le (A/B)^{2/d}$ (respectively $1 \le \eta \le \tau^{2/d}$) for all $d \ge 1$ and positive parameters.

---

### 3. Section 3.3, Proposition `\label{new_thm}` (`ARP2022-updated.tex`, line 433): Boundary Cases and Spectral Compensation in the Hybrid Hole-Effect–Matérn Class

### Compiled source statement (`arXiv:2301.05602`)

Proposition `\label{new_thm}` states that for positive vectors $\bm{\lambda}, \bm{\omega}, \bm{\xi}$ and $\bm{\vartheta} = [\tau, \eta]^\top$, $\widetilde{\varphi}_{\mathcal{HM}}$ in Equation `(\ref{closed_hm})` is positive definite in $\mathbb{R}^d$ if and only if $1 < \eta < \tau^{2/d}$.

### Discrepancy

1. **Boundary endpoints**: As inherited from Lemma `\label{lema_posa}`, positive definiteness holds on the closed interval $1 \le \eta \le \tau^{2/d}$ (`isPositiveDefiniteSub_hybridHoleMaternKernel`), so necessity of the strict inequalities fails at both $\eta = 1$ and $\eta = \tau^{2/d}$.
2. **Tail compensation outside $\eta \le \tau^{2/d}$**: When $\omega_2 > 0$, adding the positive-definite Matérn tail $\omega_2 \widetilde{\varphi}_{\mathcal{M}}^{(2)}$ can compensate negative spectral mass of the first piece even for $\eta > \tau^{2/d}$. Thus $\eta \le \tau^{2/d}$ is necessary and sufficient for the first piece $\widetilde{\varphi}_{\mathcal{H}}^{(1)}$ alone (and when $\omega_2 = 0$), not for the full sum $\widetilde{\varphi}_{\mathcal{HM}}$ with arbitrary $\omega_2 > 0$.

### Counterexamples and repaired theorems (`Papers/arxiv_2301_05602/HoleEffectMatern.lean`)

- **Three counterexamples** ($d = 1$, $\alpha_1 = \nu_1 = \alpha_2 = \nu_2 = \xi_1 = \xi_2 = \omega_1 = 1$, $\tau = 2$):
  - `Papers.arxiv_2301_05602.not_new_thm_left_boundary` ($\eta = 1$, $\omega_2 = 1$).
  - `Papers.arxiv_2301_05602.not_new_thm_right_boundary` ($\eta = 4 = \tau^2$, $\omega_2 = 1$).
  - `Papers.arxiv_2301_05602.not_new_thm_strict_exterior` ($\eta = 5 > \tau^2 = 4$, $\omega_2 = 20000$), proving positive definiteness on `EuclideanSpace ℝ (Fin 1)` via explicit Fourier synthesis despite $1 < \eta$ and $\tau^{2/1} < \eta$.
  - `Papers.arxiv_2301_05602.not_new_thm_iff` refutes the universally quantified `iff` across strictly positive parameters.
- **Repaired theorems**:
  - `Papers.arxiv_2301_05602.isPositiveDefiniteSub_hybridHoleMaternKernel` and `Papers.arxiv_2301_05602.isCovarianceKernel_parsimoniousHMKernel` prove sufficiency on $1 \le \eta \le \tau^{2/d}$ for all $d \ge 1$.
  - `Papers.arxiv_2301_05602.isPositiveDefiniteSub_hybridHolePieceKernel_iff` and `Papers.arxiv_2301_05602.isPositiveDefiniteSub_hybridHoleMaternKernel_of_omega_two_eq_zero_iff` prove the exact closed `iff` characterization for the first piece alone and for $\omega_2 = 0$.

---

### 4. Section 3.3, Proposition `\label{botellazo3}` & Eq. `(\ref{lower_bound})` (`ARP2022-updated.tex`, lines 479 and 492): Scale Parameter in the Inverse-Gamma CDF Lower Bound

### Compiled source statement (`arXiv:2301.05602`)

Equation `(\ref{lower_bound})` states:
$$\widetilde{\varphi}_{\mathcal{HM}}(h; \bm{\lambda}, \bm{\omega}, \bm{\xi}, \bm{\vartheta}) \ge \omega_1 (\tau \eta)^{-1/(\eta - 1)} \left(\frac{1 - \eta}{\eta}\right) \left(1 - \frac{\gamma(\nu_1; \alpha_1/\xi_1)}{\Gamma(\nu_1)}\right), \qquad h \ge 0,$$
derived in line 492 by substituting $\int_0^{\xi_1} g_1(u; \bm{\lambda}_1)\,\mathrm{d}u = 1 - \gamma(\nu_1; \alpha_1/\xi_1)/\Gamma(\nu_1)$.

### Discrepancy

In Equation `(\ref{inverse_gamma})` (line 349), $g_{\mathcal{M}}(u; \alpha_1, \nu_1)$ has inverse-Gamma rate parameter $\beta_1 = \frac{1}{4\alpha_1^2}$ (not $\alpha_1$). Consequently, substituting $t = \beta_1 / u$ into $\int_0^{\xi_1} g_{\mathcal{M}}(u; \alpha_1, \nu_1)\,\mathrm{d}u$ yields
$$\int_0^{\xi_1} g_{\mathcal{M}}(u; \alpha_1, \nu_1)\,\mathrm{d}u = \frac{\Gamma(\nu_1; \frac{1}{4\xi_1\alpha_1^2}; 0)}{\Gamma(\nu_1)} = 1 - \frac{\gamma\!\left(\nu_1; \frac{1}{4\xi_1\alpha_1^2}\right)}{\Gamma(\nu_1)},$$
consistent with Equation `(\ref{identity2})` and Equation `(\ref{h_p1})` (lines 362 and 431). Using $\alpha_1/\xi_1$ instead of $1/(4\xi_1\alpha_1^2)$ reverses the dependence on $\alpha_1$: when $\alpha_1$ is large and $\xi_1 = 1$, $1 - \gamma(\nu_1; \alpha_1)/\Gamma(\nu_1)$ is exponentially tiny so the right-hand side is close to $0$, whereas $1 - \gamma(\nu_1; 1/(4\alpha_1^2))/\Gamma(\nu_1)$ is close to $1$ and $\widetilde{\varphi}_{\mathcal{HM}}(h)$ takes substantially more negative values.

*(Note: in Proposition `\label{botellazo3}`, the paper omits the standing hole-effect range $\eta > 1$, under which the factor $(1 - \eta)/\eta$ is negative and the minimum of $\phi_1$ exists at $h^* = \sqrt{\log(\tau\eta)/(u(\eta - 1))}$; the counterexample below satisfies $1 < \eta < \tau^2$.)*

### Counterexample and repaired lower bound (`Papers/arxiv_2301_05602/HoleEffectMatern.lean`)

- **Counterexample**:
  - `Papers.arxiv_2301_05602.not_literal_lower_bound` proves that at $\alpha_1 = 100$, $\nu_1 = \alpha_2 = \nu_2 = \omega_1 = \omega_2 = \xi_1 = \xi_2 = 1$, $\tau = 2$, $\eta = 2$ (satisfying $1 < \eta < \tau^2 = 4$), and distance $h = 800$, one has $\widetilde{\varphi}_{\mathcal{HM}}(800) < -1/30000 < -(1/8)\exp(-100)$, directly violating Equation `(\ref{lower_bound})`.
  - `Papers.arxiv_2301_05602.not_forall_literal_lower_bound` refutes the universally quantified literal inequality under strict positivity of all parameters and $1 < \eta < \tau^2$.
- **Repaired lower bound & asymptotics**:
  - `Papers.arxiv_2301_05602.hybridHoleMaternProfile_ge` and `Papers.arxiv_2301_05602.parsimoniousHMProfile_ge` prove the exact global lower bound with regularized gamma argument $1 / (4\xi_1\alpha_1^2)$, and `tendsto_hybridHoleMatern_lowerBound_xi_atTop`, `tendsto_hybridHoleMatern_lowerBound_xi_nhdsGT_zero`, and `tendsto_hybridHoleMatern_lowerBound_eta_nhdsGT_one` verify the three asymptotic remarks at line 498.
