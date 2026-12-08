# Bright and Dark Breathers of the Benjamin–Ono Equation on the Traveling Periodic Background

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jinbing Chen and Dmitry E. Pelinovsky, *Bright and dark breathers of the Benjamin–Ono equation on the traveling periodic background* (`arXiv:2312.10268v1`, `BObreathersRev.tex`).

All compiled definitions, intermediate constructions, Theorem 1, Lax spectral and eigenfunction characterizations (P1)–(P3), Figure 1–3 concrete witnesses, and adjusted formulations of four minor source statement discrepancies are formalized inside `namespace Papers.arxiv_2312_10268` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms.

## Formalization Notes

Four minor local statement discrepancies in `BObreathersRev.tex` (`arXiv:2312.10268v1`) are noted below, together with verified counterexamples and adjusted formulations in Lean 4:

1. **1D complex-$z$ breather zero locus** (`BObreathersRev.tex:306`, `SingleBreatherZeros.lean`): omitting the $c \cdot \mathrm{Im}(z)$ shift in $1 + i c \eta$ fails at genuine bright-breather zeros (`singleBreatherFC_zero_locus_line306_counterexample`); repaired in `singleBreatherFC_zero_locus_repaired`.
2. **2-soliton double-limit remainder** (`BObreathersRev.tex:316, 318`, `TwoSolitonDoubleLimit.lean`): the stated $\mathcal{O}(\phi^2 \psi^2)$ remainder does not hold along $\phi = \psi \to 0^+$ with cubic slopes $\pm 9$ (`twoPeriodicFC_not_isBigO_sq_mul_sq`, `twoPeriodicF'C_not_isBigO_sq_mul_sq`); the sharp remainder is $\mathcal{O}(\phi\psi(\phi+\psi))$ (`twoPeriodicFC_double_limit_isBigO`, `twoPeriodicF'C_double_limit_isBigO`).
3. **Wavenumber scaling and index shift of periodic Lax eigenvalues** (`BObreathersRev.tex:344, 369–370`, `LaxSpectrum.lean`): the unscaled/shifted sequences $\lambda_n = n - 1$ (line 344) and $\lambda_n = n$, $\mu_n = n + 1$ (lines 369–370) miss the factor $k = 2\pi/L$ and omit $\lambda_1 = 0$, $\mu_1 = k$ (`laxZeroMinusWavePlus_not_periodic_unscaled_wavenumber`, `laxZeroMinusWavePlus_zero_periodic_and_one_zero_mean_at_k_one`); repaired to $\lambda_n = (n-1)k$, $\mu_n = n k$ (`laxEigenvalueSeq`, `laxGapRightSeq`).
4. **Two-mode superposition coefficients** (`BObreathersRev.tex:403`, `LaxEigenfunctions.lean`): taking $(A_1, A_2) = (-1, -1)$ at $\theta = |\lambda + c_0/2|$ fails to match Eq. (20) (`laxTwoModePlus_neg_one_neg_one_ne_laxBranchPlus`); the reduction uses $(0, 1)$ for $\lambda + c_0/2 \ge 0$ and $(-1, 0)$ for $\lambda + c_0/2 \le 0$ (`laxTwoMode_eq_laxBranch_at_theta`).

Two additional notational/side-condition clarifications are handled quietly in the Section 3 modules: Section 3 writes $c$ for the background speed $c_0 = k \coth \phi$ (`LaxSpectrum.lean`), and the converse algebraic deduction from the second-order Lax ODE in `laxTwoMode_ode_iff` excludes the degenerate mode-coincidence point $2\theta = k$ (`LaxEigenfunctions.lean`).

### 1. 1D Complex-$z$ Single-Breather Zero Locus (`BObreathersRev.tex:298–308`)

- **Compiled source statement** (`BObreathersRev.tex:306`, `arXiv:2312.10268v1`): To show that zeros of the leading-$\mathcal{O}(\psi)$ breather function
  $$f = \beta (1 - e^{i k \xi + \phi}) - (1 + i c \eta)(1 + e^{i k \xi + \phi})$$
  lie in the upper half-plane of $z = x + i y$, line 306 writes
  $$\mathrm{Im}(\xi) = k^{-1}(\phi + q), \qquad q := \frac{1}{2} \log \frac{(\beta + 1)^2 + c^2 \eta^2}{(\beta - 1)^2 + c^2 \eta^2},$$
  treating $\eta$ as real while solving for complex $\xi$.
- **Note**: In the single complex spatial variable $z = x + i y$ where $\xi(z, t) = z - c_0 t - \xi_0$ and $\eta(z, t) = z - c t - \eta_0$ share the same imaginary part $y = \mathrm{Im}(z)$, one has $\eta = \eta_r + i y$ ($\eta_r = x - c t - \eta_0$) and $1 + i c \eta = (1 - c y) + i c \eta_r$. Omitting the $c y$ shift in $q$ fails at genuine complex zeros of `singleBreatherFC`.
- **Lean verification** (`Papers/arxiv_2312_10268/SingleBreatherZeros.lean`):
  - **Counterexample**: `Papers.arxiv_2312_10268.singleBreatherFC_zero_locus_line306_counterexample` proves that for the admissible bright-breather parameters $k = 1$, $\phi = 1$, $c = c_0(1, 1) + 2$, $\xi_0 = \eta_0 = t = 0$, there exists $y_0 > 0$ with `singleBreatherFC 1 1 0 c 0 (I * y₀) 0 = 0`, yet $\mathrm{Im}(\xi(i y_0, 0)) = y_0$ disagrees with the literal line 306 formula omitting $c y_0$.
  - **Exact frozen-$\eta$ identity**: `Papers.arxiv_2312_10268.singleBreather_frozen_eta_zero_locus_iff` verifies the literal formula when $\eta \in \mathbb{R}$ is held real independently of $\xi \in \mathbb{C}$.
  - **Amended 1D complex-$z$ locus and uniform bound**: `Papers.arxiv_2312_10268.singleBreatherFC_zero_locus_repaired` establishes the exact locus with $q(y, \eta_r) = \frac{1}{2}\log\frac{(\beta + 1 - c y)^2 + c^2 \eta_r^2}{(\beta - 1 + c y)^2 + c^2 \eta_r^2}$, and `Papers.arxiv_2312_10268.singleBreatherFC_im_ge_of_eq_zero` proves the uniform lower bound $\min(1/c, \phi/k) \le \mathrm{Im}(z)$ for every complex zero $z$ of `singleBreatherFC` (preserving the paper's upper-half-plane conclusion).

### 2. Double-Limit Remainder in the 2-Soliton Degeneration (`BObreathersRev.tex:316, 318`)

- **Compiled source statement** (`BObreathersRev.tex:316, 318`, `arXiv:2312.10268v1`): Under the joint degeneration $k = c_0 \tanh \phi \to 0^+$, $\kappa = c \tanh \psi \to 0^+$, $\xi \mapsto \xi + \pi k^{-1}$, $\eta \mapsto \eta + \pi \kappa^{-1}$, lines 316 and 318 state
  $$f(x, t) = \left[(1 + i c_0 \xi)(1 + i c \eta) + \frac{4 c c_0}{(c - c_0)^2}\right]\phi \psi + \mathcal{O}(\phi^2 \psi^2),$$
  $$f'(x, t) = \left[(1 - i c_0 \xi)(1 - i c \eta) + \frac{4 c c_0}{(c - c_0)^2}\right]\phi \psi + \mathcal{O}(\phi^2 \psi^2).$$
- **Note**: In $(1 - e^u)(1 - e^v) + (1 - \alpha)(e^u + e^v)$ with $u = i k \xi + \phi$ and $v = i \kappa \eta + \psi$, the quadratic terms in $1 - e^u$ and $1 - e^v$ combine with the linear terms to produce nonvanishing cubic cross-terms of order $\phi^2 \psi$ and $\phi \psi^2$. Along $\phi = \psi \to 0^+$ at $c_0 = 1$, $c = 2$, $\xi_0 = \eta_0 = z = t = 0$, the remainder divided by $\phi^3$ converges to $+9$ for $f$ and $-9$ for $f'$, falsifying $\mathcal{O}(\phi^2 \psi^2)$ as $(\phi, \psi) \to (0^+, 0^+)$. The leading $\mathcal{O}(\phi \psi)$ 2-soliton limit is unaffected.
- **Lean verification** (`Papers/arxiv_2312_10268/TwoSolitonDoubleLimit.lean`):
  - **Cubic remainder slopes**: `Papers.arxiv_2312_10268.tendsto_twoPeriodicFC_sub_twoSoliton_div_cube` (limit `9`) and `Papers.arxiv_2312_10268.tendsto_twoPeriodicF'C_sub_twoSoliton_div_cube` (limit `-9`).
  - **Counterexamples**: `Papers.arxiv_2312_10268.twoPeriodicFC_not_isBigO_sq_mul_sq` and `Papers.arxiv_2312_10268.twoPeriodicF'C_not_isBigO_sq_mul_sq` disprove the $\mathcal{O}(\phi^2 \psi^2)$ remainder claim.
  - **Formalization**: `Papers.arxiv_2312_10268.twoPeriodicFC_double_limit_isBigO` and `Papers.arxiv_2312_10268.twoPeriodicF'C_double_limit_isBigO` prove the sharp $\mathcal{O}(\phi \psi (\phi + \psi))$ bound for all $c_0, c > 0$ with $c \neq c_0$.

### 3. Wavenumber Scaling and Index Shift in Nonnegative Periodic Lax Eigenvalues (`BObreathersRev.tex:344, 369–370`)

- **Compiled source statement** (`BObreathersRev.tex:344, 369–370`, `arXiv:2312.10268v1`): Line 344 states $\lambda_n = n - 1$ for $n \in \mathbb{N}$ (from Gérard–Kappeler's $k = 1$, $L = 2\pi$ convention), and lines 369–370 state that the $\varphi^- \equiv 0$ solution Eq. (18) is $L$-periodic iff $\lambda \in \{\lambda_n\}_{n=1}^\infty$ with $\lambda_n := n$ and has zero mean iff $\lambda \in \{\mu_n\}_{n=1}^\infty$ with $\mu_n := n + 1$ ($n \in \mathbb{N} = \{1, 2, \dots\}$).
- **Note**: For general spatial period $L = 2\pi / k$ ($k > 0$), $(2\pi / k)$-periodicity of $e^{i \lambda x}$ requires $\lambda = m k$ ($m \in \mathbb{Z}_{\ge 0}$), so both expressions omit the factor $k$. Even in the $k = 1$ normalization, $\lambda_n := n$ and $\mu_n := n + 1$ ($n \ge 1$) omit the lowest nonnegative periodic eigenvalue $\lambda_1 = 0$ (whose $\varphi^+$ has nonzero mean $2\pi / k$) and the lowest zero-mean eigenvalue $\mu_1 = k$ ($\mu_1 = 1$ at $k = 1$). The exact $k$-scaled sequences for $n \ge 1$ are $\lambda_n = (n - 1) k$ and $\mu_n = n k$.
- **Lean verification** (`Papers/arxiv_2312_10268/LaxSpectrum.lean`):
  - **Counterexamples**: `Papers.arxiv_2312_10268.laxZeroMinusWavePlus_not_periodic_unscaled_wavenumber` ($k = 2$, $\phi = 1$, $\xi_0 = 0$, $\lambda = 1$, $t = 0$: fails $2\pi / k$-periodicity) and `Papers.arxiv_2312_10268.laxZeroMinusWavePlus_zero_periodic_and_one_zero_mean_at_k_one` ($k = 1$, $\phi = 1$, $\xi_0 = 0$, $t = 0$: $\lambda = 0$ is $2\pi$-periodic and $\lambda = 1$ is $2\pi$-periodic with zero mean, yet both are absent from $\{n \mid n \ge 1\}$ and $\{n + 1 \mid n \ge 1\}$ respectively).
  - **Amended definitions and characterizations**: `Papers.arxiv_2312_10268.laxEigenvalueSeq` ($\lambda_n = (n - 1) k$ for $n \ge 1$), `Papers.arxiv_2312_10268.laxGapRightSeq` ($\mu_n = n k$ for $n \ge 1$), `Papers.arxiv_2312_10268.laxZeroMinusWavePlus_periodic_iff`, and `Papers.arxiv_2312_10268.laxZeroMinusWavePlus_periodic_integral_eq_zero_iff`.

### 4. Two-Mode Superposition Coefficient Choice (`BObreathersRev.tex:403`)

- **Compiled source statement** (`BObreathersRev.tex:403`, `arXiv:2312.10268v1`): After setting $\theta = |\lambda + \frac{1}{2} c|$ ($\Omega = 0$, with $c = c_0$ in Section 3), line 403 states that the linear superposition of the two modes (`BObreathersRev.tex:387–399`, following Eq. (19)) yields the single solution Eqs. (20)–(21) `(after taking A_{1,2} = -1)`.
- **Note**: Substituting $(A_1, A_2) = (-1, -1)$ (or $(0, -1)$) at $\theta = |\lambda + c_0 / 2|$ does not yield `laxBranchPlus` (Eq. (20)); instead, for $\lambda + c_0 / 2 \ge 0$ one takes $(A_1, A_2) = (B_1, B_2) = (0, 1)$, while for $\lambda + c_0 / 2 \le 0$ one takes $(A_1, A_2) = (B_1, B_2) = (-1, 0)$ (both satisfying $2\lambda B_1 = -(2\theta + c_0) A_1$ and $2\lambda B_2 = (2\theta - c_0) A_2$).
- **Lean verification** (`Papers/arxiv_2312_10268/LaxEigenfunctions.lean`):
  - **Counterexample**: `Papers.arxiv_2312_10268.laxTwoModePlus_neg_one_neg_one_ne_laxBranchPlus` proves that at $k = 1$, $\phi = 1$, $\lambda = 0$, $\theta = |\lambda + c_0/2|$, $\xi = 0$, both $(A_1, A_2) = (-1, -1)$ and $(A_1, A_2) = (0, -1)$ differ from `laxBranchPlus 1 1 0 0`.
  - **Exact reduction**: `Papers.arxiv_2312_10268.laxTwoMode_eq_laxBranch_at_theta` proves the piecewise reduction to `(laxBranchPlus, laxBranchMinus)` together with the first-order coupling relations across both sign cases of $\lambda + c_0 / 2$.

## Source & Attribution

- **Title**: *Bright and dark breathers of the Benjamin-Ono equation on the traveling periodic background*
- **Author(s)**: Jinbing Chen, Dmitry E. Pelinovsky
- **Copyright**: Copyright © 2023 Jinbing Chen, Dmitry E. Pelinovsky (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10268 (`arXiv:2312.10268v1`); arXiv nlin.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) above are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview of Formalized Results

1. **Benjamin–Ono Equation and Hirota Bilinear Bridge** (`HilbertTransform.lean`, `HirotaBridge.lean`):
   - Pointwise symmetric Cauchy principal-value Hilbert transform `hilbertPV` with explicit integrability-guarded convergence predicate `HasHilbertPV` (Eq. (1)), Hardy projection `projPlus` (Eq. (17)), punctured-interval equivalence, and complex-analytic half-plane boundary formulas (`hasHilbertPV_of_upperHalfPlane`, `hasHilbertPV_of_lowerHalfPlane`).
   - Classical real and complex Benjamin–Ono PDE solutions (`IsBOSolution`, `IsComplexBOSolution`), the Hirota transformation `hirotaWaveC` / `hirotaWave` (Eq. (10)), the Hirota bilinear equation `IsHirotaBilinear` (Eq. (11)), general conjugation reality (`hirotaWaveC_eq_of_conj_factor`), and the full analytic bridge `isBOSolution_of_hirotaBilinear`.
2. **Periodic, Solitary, and 2-Periodic Waves** (`PeriodicAndSolitary.lean`, `TwoPeriodic.lean`):
   - Traveling periodic wave `periodicWave` (Eqs. (2), (12)), rational solitary wave `solitaryWave` (Eq. (3)), and the solitary-wave degeneration limit `periodicWave_tendsto_solitaryWave` as $\phi \to 0^+$ with $k = c_0 \tanh \phi$ and $\xi \mapsto \xi + \pi/k$.
   - 2-periodic Hirota pair `(twoPeriodicFC, twoPeriodicF'C)` and profile `twoPeriodicWave` (Eqs. (13)–(14)) in full sign generality ($k\phi > 0$, $\kappa\psi > 0$, $(c - c_0)^2 > (|k| + |\kappa|)^2$), with half-plane zero-freeness, global boundedness, and `twoPeriodicWave_isBOSolution`.
3. **Single Bright and Dark Breathers** (`SingleBreather.lean`, `SingleBreatherPDE.lean`, `SingleBreatherZeros.lean`, `SingleBreatherLimits.lean`, `TwoSolitonDegeneration.lean`, `TwoSolitonDoubleLimit.lean`):
   - Disjoint bright `(BB)` ($c > c_0 + k$) and dark `(DB)` ($0 < c < c_0 - k$) breather families (`IsBrightBreatherSpeed`, `IsDarkBreatherSpeed`, Eqs. (4)–(6)), half-plane zero-freeness, boundedness, and `singleBreather_isBOSolution`.
   - Concrete Figure 1 witnesses (`fig1_brightBreather`, `fig1_darkBreather`), uniform zero-separation bound `min (1/c) (φ/k) ≤ z.im` (`singleBreatherFC_im_ge_of_eq_zero`), and the repaired 1D complex-$z$ zero-locus formula (`singleBreatherFC_zero_locus_repaired`).
   - Third-order $\alpha$ expansion and 2-periodic-to-breather limit (`tendsto_twoPeriodicWave_singleBreather`, Eq. (15)), zero phase shift (`singleBreather_tendsto_periodicWave`), width localization (`singleBreather_localization_atTop`), 2-soliton wave (`twoSolitonWave_isBOSolution`), breather-to-2-soliton limit (`tendsto_singleBreather_twoSolitonWave`), and sharp $\mathcal{O}(\phi\psi(\phi+\psi))$ double-limit expansion (`twoPeriodicFC_double_limit_isBigO`, `twoPeriodicF'C_double_limit_isBigO`).
4. **Lax Spectrum and Explicit Eigenfunctions** (`LaxSpectrum.lean`, `LaxEigenfunctions.lean`, `LaxPeriodicSequence.lean`):
   - Benjamin–Ono Lax pair `IsLaxPairSolution` (Eq. (16)), Lax compatibility `isBOSolution_of_laxPairSolution_zero_minus` (with non-vacuity `periodicWave_isBOSolution_via_laxCompatibility`), real-line and periodic Hardy Lax operators `laxOp`, `laxOpPeriodic` (Eq. (17)), and spectral-gap equivalence `breather_spectral_gap_iff` (Eqs. (8)–(9)).
   - Explicit $\varphi^- \equiv 0$ solutions (`laxZeroMinusWavePlus`, Eq. (18)), two-mode traveling-wave ODE solutions (`laxTwoModePlus`/`Minus`, Eq. (19) and `BObreathersRev.tex:387–399`), boundedness-selected branches (`laxBranchPlus`/`Minus`, Eqs. (20)–(21)), property (P3) (`laxBranch_property_P3`), band-edge reductions (Eqs. (22)–(23)), complete periodic Hardy eigenfunction sequence (`laxEigenfunctionSeq_isPeriodicLaxEigenfunction`, `laxEigenfunctionSeq_isLaxEigenfunction`), and properties (P1)–(P2).
5. **General Multi-Breather Theorem 1 and Examples** (`MatsunoMultiPeriodic.lean`, `MultiBreatherAlgebra.lean`, `MatsunoDegeneration.lean`, `MultiBreatherSylvester.lean`, `MultiBreatherLyapunov.lean`, `MultiBreatherLogDeriv.lean`, `MultiBreatherTheorem.lean`, `MultiBreatherExamples.lean`):
   - Matsuno multi-periodic matrices and Cauchy minor conjugation identity (Eqs. (24)–(28)), degeneration limit `tendsto_det_matsunoPeriodicMatF` / `F'`, row-scaling factorization, Sylvester identities I–III, Lyapunov coercivity on $\mathrm{Im}\, z \ge 0$, uniform $O((1 + \mathrm{Im}\, z)^{-1})$ resolvent and logarithmic-derivative decay, and Theorem 1 (`theorem1_multiBreather`, Eqs. (7), (11), (29)).
   - $N = 0, 1, 2$ determinant specializations (`multiBreather_zero_eq_periodicWave`, `multiBreather_one_eq_singleBreather`, `multiBreatherFC_two_eq`, `multiBreatherF'_two_eq_conj`), Figure 2 two-breather witnesses (`fig2_BBB`, `fig2_BDB`, `fig2_DDB`), multi-periodic Lax spectral degeneration (`multiBreather_spectral_degeneration`), and Figure 3 witnesses (`fig3_threePeriodic_bands`, `fig3_twoBreather_spectrum`).

## Module Map

- `Papers/arxiv_2312_10268/`: Top-level root module importing all 21 concrete modules.
- `Papers/arxiv_2312_10268/HilbertTransform.lean`: Principal-value Hilbert transform, Hardy projection, and Cauchy half-plane PV formulas.
- `Papers/arxiv_2312_10268/HirotaBridge.lean`: Benjamin–Ono PDE, Hirota ansatz, bilinear identity, and analytic bridge theorem.
- `Papers/arxiv_2312_10268/PeriodicAndSolitary.lean`: Traveling periodic wave, rational solitary wave, and solitary degeneration limit.
- `Papers/arxiv_2312_10268/TwoPeriodic.lean`: 2-periodic Hirota pair, half-plane zero-freeness, boundedness, and BO solution proof.
- `Papers/arxiv_2312_10268/SingleBreather.lean`: Single breather formula, `(BB)`/`(DB)` speed regions, and half-plane zero-freeness.
- `Papers/arxiv_2312_10268/SingleBreatherPDE.lean`: Single breather Hirota bilinear identity and classical BO solution theorem.
- `Papers/arxiv_2312_10268/SingleBreatherZeros.lean`: Figure 1 witnesses, UHP zero lower bound, and 1D complex-$z$ zero-locus repair.
- `Papers/arxiv_2312_10268/SingleBreatherLimits.lean`: Coupling asymptotics and 2-periodic-to-breather degeneration limit.
- `Papers/arxiv_2312_10268/TwoSolitonDegeneration.lean`: Breather background decay, width localization, 2-soliton wave, and breather-to-2-soliton limit.
- `Papers/arxiv_2312_10268/TwoSolitonDoubleLimit.lean`: Double-limit remainder disproof and sharp $\mathcal{O}(\phi\psi(\phi+\psi))$ expansion.
- `Papers/arxiv_2312_10268/LaxSpectrum.lean`: Lax pair compatibility, Hardy Lax operators, spectral bands, and $\varphi^- \equiv 0$ eigenfunctions.
- `Papers/arxiv_2312_10268/LaxEigenfunctions.lean`: Two-mode traveling-wave ODE solutions, boundedness branches, and property (P3).
- `Papers/arxiv_2312_10268/LaxPeriodicSequence.lean`: Band-edge reductions and complete periodic Hardy eigenfunction sequence $\{\psi_n\}_{n=0}^\infty$.
- `Papers/arxiv_2312_10268/MatsunoMultiPeriodic.lean`: Matsuno multi-periodic matrices and Cauchy principal-minor conjugation formula.
- `Papers/arxiv_2312_10268/MultiBreatherAlgebra.lean`: Unscaled multi-breather matrices, row-scaling factorization, Schur complement, and Eq. (29).
- `Papers/arxiv_2312_10268/MatsunoDegeneration.lean`: Interaction-factor expansions and multi-periodic-to-multi-breather matrix convergence.
- `Papers/arxiv_2312_10268/MultiBreatherSylvester.lean`: Sylvester diagonal commutator Identities I–III.
- `Papers/arxiv_2312_10268/MultiBreatherLyapunov.lean`: Hermitian Lyapunov coercivity, zero-freeness, and $O((1 + \mathrm{Im}\, z)^{-1})$ inverse bounds.
- `Papers/arxiv_2312_10268/MultiBreatherLogDeriv.lean`: Matrix calculus, holomorphic logarithmic-derivative decay, and global wave boundedness.
- `Papers/arxiv_2312_10268/MultiBreatherTheorem.lean`: Theorem 1 multi-breather bilinear identity, BO solution proof, and $N = 0$ specialization.
- `Papers/arxiv_2312_10268/MultiBreatherExamples.lean`: $N = 1, 2$ expansions, Figure 2 witnesses, multi-periodic Lax spectrum, and Figure 3 witnesses.
- [Formalization Notes](#formalization-notes): Detailed statement discrepancies, counterexamples, and repaired declarations.
