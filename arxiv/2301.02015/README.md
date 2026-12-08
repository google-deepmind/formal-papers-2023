# Scaling transition for singular linear random fields on $\mathbb{Z}^2$: spectral approach

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Donatas Surgailis, *"Scaling transition for singular linear random fields on $\mathbb{Z}^2$: spectral approach"* (`arXiv:2301.02015v1`, 2023-01-05).

## Formalization Notes

This note records mathematical adjustments made relative to the compiled preprint `arXiv:2301.02015v1` (Donatas Surgailis, *"Scaling transition for singular linear random fields on $\mathbb{Z}^2$: spectral approach"*, 2023-01-05) during formalization in Lean 4, together with compiling counterexamples and amended statements.

---

### Note 1: Boundary-case variance constants $\kappa_+^2$ and $\kappa_-^2$ in Theorem 1

- **Compiled location (`arXiv:2301.02015v1`)**: Section 3, proof of Theorem 1, Eq. (3.13), and the symmetric case $\gamma < \gamma_0$ immediately following Eq. (3.13).
- **Note**: For $\upsilon_1 = 1$, $\gamma > \gamma_0 = 1/\upsilon_2$, the proof of Theorem 1 evaluates the logarithmic integral
  $$\frac{L(1,0)}{\log \lambda}\int_{|u_1| \le (\lambda^\gamma/|u_2|)^{\upsilon_2}\pi} (|u_1|+1)^{-1}\,\mathrm{d}u_1 \to 2 L(1,0)\gamma\upsilon_2$$
  without accounting for the $u_1$-truncation induced by the factor $|D_{\lfloor\lambda x_1\rfloor}(u_1/\lambda^{\gamma\upsilon_2})|^2$: after the change of variables $u_1 \mapsto u_1 / \lambda^{\gamma\upsilon_2}$, the Dirichlet kernel decays as $|u_1|^{-2}$ beyond $|u_1| \asymp \lambda^{\gamma\upsilon_2 - 1}$, so the effective integration window in $u_1$ has logarithmic length $(\gamma \upsilon_2 - 1)\log\lambda$ rather than $\gamma\upsilon_2\log\lambda$. Consequently Eq. (3.13) states $\kappa_+^2 = 4\pi L(1,0)\gamma\upsilon_2$, whereas the true asymptotic constant is
  $$\kappa_+^2 = 4\pi L(1,0)(\gamma \upsilon_2 - 1) \qquad (\upsilon_1 = 1,\; \gamma > 1/\upsilon_2),$$
  and symmetrically for $\upsilon_2 = 1$, $0 < \gamma < \gamma_0 = \upsilon_1$, the symmetric argument following Eq. (3.13) inherits the factor $\upsilon_1$ instead of $\upsilon_1 - \gamma$:
  $$\kappa_-^2 = 4\pi L(0,1)(\upsilon_1 - \gamma) \qquad (\upsilon_2 = 1,\; 0 < \gamma < \upsilon_1).$$
- **Counterexamples**: `erratum1_kappa1_counterexample` ($\upsilon_1 = 1$, $\upsilon_2 = 2$, $L \equiv 1$, $f(\mathbf{u}) = (|u_1| + |u_2|^2)^{-1}$, $\gamma = 1$) and `erratum1_kappa2_symm_counterexample` ($\upsilon_1 = 2$, $\upsilon_2 = 1$, $L \equiv 1$, $f(\mathbf{u}) = (|u_1|^2 + |u_2|)^{-1}$, $\gamma = 1$) in `Papers/arxiv_2301_02015/Errata12.lean`. Both prove convergence of the variance at $(1,1)$ to $4\pi$ and refute `TendstoFDD` to the $\sqrt{8\pi}$-scaled sheet.
- **Amended formalization**: `lrdKappaPlusSq` (`LRDCovariance.lean`), `lrdKappaMinusSq`, `remLRD`, and `thmGaussLRD` in `Papers/arxiv_2301_02015/LongRangeDependence.lean`.

---

### Note 2: Logarithmic normalization locus and critical sum limit in Theorem 2

- **Compiled location (`arXiv:2301.02015v1`)**: Section 4, Theorem 2, Eq. (4.3), and the normalization rule in Theorem 2 (third bullet, Eq. (4.4)).
- **Adjustments**:
  1. **Logarithmic normalization locus (Theorem 2, third bullet)**: The preprint prescribes $d_{\lambda,\gamma} = \lambda^{H(\gamma)}(\log_+ \lambda)^{1/2}$ whenever $\gamma \ge \gamma_0, H_1^+ = 0$ (i.e., $\upsilon_1 \ge 1$) or $\gamma \le \gamma_0, H_2^- = 0$ (i.e., $\upsilon_2 \ge 1$). In fact, the $\log \lambda$ boundary integral diverges if and only if $\upsilon_1 = 1$ (for $\gamma \ge \gamma_0$) or $\upsilon_2 = 1$ (for $\gamma \le \gamma_0$); when $\upsilon_1 > 1$ (resp. $\upsilon_2 > 1$), the integral over $[-\pi,\pi]$ converges without logarithmic growth, so dividing by $(\log_+ \lambda)^{1/2}$ forces `scaledCov` to $0$ and precludes any non-trivial FDD limit.
  2. **Critical limit Eq. (4.3)**: The preprint defines the well-balanced limit $V_0$ when $H_1^+ \wedge H_2^- = 0$ (i.e., $\max(\upsilon_1, \upsilon_2) \ge 1$) unconditionally as the independent sum $\kappa_+ B_{H_1^+,1/2} + \kappa_- B_{1/2,H_2^-}$. However, when exactly one exponent equals $1$ (e.g. $\upsilon_1 = 1, \upsilon_2 \ne 1$, or $\upsilon_2 = 1, \upsilon_1 \ne 1$), only the boundary branch with exponent $1$ carries the $(\log \lambda)^{1/2}$ factor, so the complementary branch vanishes under $d_{\lambda,\gamma_0} = \lambda^{H(\gamma_0)} (\log_+ \lambda)^{1/2}$ and $V_0$ collapses to a single-sheet limit ($\kappa_+ B_{0,1/2}$ when $\upsilon_1 = 1, \upsilon_2 \ne 1$, or $\kappa_- \gamma_0^{1/2} B_{1/2,0}$ when $\upsilon_2 = 1, \upsilon_1 \ne 1$). (Additionally, for $0 < \gamma < \gamma_0$ with $\upsilon_2 = 1$, using the literal $d_{\lambda,\gamma} = \lambda^{H(\gamma)}(\log_+ \lambda)^{1/2}$ introduces a $\gamma^{1/2}$ factor into the limit variance relative to the effective length $(\lambda^\gamma)^{1/2}$, captured separately by `ndNorm` and `ndEffNorm`.)
- **Counterexamples**: `erratum2_nd_log_locus_counterexample` ($\upsilon_1 = \upsilon_2 = 2$, $L \equiv 1$, $f = \rho$, $\gamma = 2$) and `erratum2_nd_crit_collapse_counterexample` ($\upsilon_1 = 1$, $\upsilon_2 = 1/2$, $L \equiv 1$, $f = \rho$, $\gamma = \gamma_0 = 2$) in `Papers/arxiv_2301_02015/Errata12.lean`.
- **Amended formalization**: `ndNorm`, `ndEffNorm`, `tendstoFDD_of_FND_*`, and `thmGaussND` in `Papers/arxiv_2301_02015/NegativeDependence.lean`.

---

### Note 3: Missing exclusion, critical-parameter condition, and off-origin axis-decay hypothesis in Theorem 3

- **Compiled location (`arXiv:2301.02015v1`)**: Section 2 (Eq. (2.10)) and Section 5, Eqs. (5.1)–(5.2), Theorem 3, and Eqs. (5.6)–(5.7).
- **Adjustments**:
  1. **Critical-regime parameter condition (Theorem 3 statement vs. Eq. (5.7))**: The statement of Theorem 3 assumes $\upsilon_1 + \upsilon_2/\upsilon_1 \ne 1$ in place of the actual transition condition $\upsilon_1 + \mu \upsilon_1/\upsilon_2 \ne 1$ (equivalently $\mu \ne \upsilon_2/\upsilon_1 - \upsilon_2$, matching the proof and Eq. (5.7)). When $\upsilon_1 + \mu \upsilon_1/\upsilon_2 = 1$ even with $\upsilon_1 + \upsilon_2/\upsilon_1 \ne 1$, the variance under $d_{\lambda,\gamma} = \lambda^{H(\gamma)}$ diverges logarithmically ($\gtrsim \log \lambda \to \infty$).
  2. **Missing $\upsilon_2 \ne 1$ exclusion (Theorem 3)**: For $0 < \gamma < \gamma_0$, Theorem 3 states the pure power normalization $d_{\lambda,\gamma} = \lambda^{H(\gamma)}$ without excluding $\upsilon_2 = 1$. When $\upsilon_2 = 1$ and $0 < \gamma < \gamma_0$, the covariance scaled by $\lambda^{-2 H(\gamma)}$ diverges logarithmically ($\gtrsim \log \lambda \to \infty$), just as in Theorem 1.
  3. **Missing off-origin axis-decay bound on $f(\mathbf{u})$ (Eqs. (2.10), (5.1)–(5.2), and Theorem 3)**: Under Assumption $(\mathrm{F})_{\mathrm{LRND},2}$ alone, the behavior of $f$ away from $\mathbf{0}$ is only bounded, whereas away from the origin near the horizontal axis $\{u_2 = 0\}$ an arbitrary bounded bump contributes a non-decaying Dirichlet mass $\asymp \lambda^{2 + \gamma \mu}$ along $u_2 = O(\lambda^{-\gamma})$ unless $f(\mathbf{u}) \le M |u_2|^\mu$ holds uniformly on $\{\mathbf{u} \in \Pi^2 : |\mathbf{u}|_1 > \delta\}$ for each $\delta > 0$.
- **Counterexamples**: `erratum3_crit_typo_counterexample` ($\upsilon_1 = \upsilon_2 = \mu = 1/2$, $\gamma = 2$), `erratum3_v2_eq_one_counterexample` ($\upsilon_1 = 2$, $\upsilon_2 = 1$, $\mu = 1/2$, $\gamma = 1$), and `erratum3_axis_decay_counterexample` ($\upsilon_1 = 1/4$, $\upsilon_2 = 1/2$, $\mu = 1/2$, $\gamma = 10$, adding a smooth even bump near $(\pm 2, 0)$) in `Papers/arxiv_2301_02015/Errata34.lean`.
- **Amended formalization**: `thmGaussLRND` in `Papers/arxiv_2301_02015/LRNDScaling.lean`.

---

### Note 4: Missing off-origin axis-domination bound in Eqs. (5.8)–(5.9) and Theorem 4

- **Compiled location (`arXiv:2301.02015v1`)**: Section 5, Eqs. (5.8)–(5.9), Theorem 4 (Eqs. (5.12)–(5.13)), and the remark immediately following Theorem 4.
- **Note**: Theorem 4 assumes only the local small-frequency asymptotic Eq. (5.8), $f(\mathbf{u}) = L(\mathbf{u})|u_1|^{-\upsilon_1}|u_2|^{-\upsilon_2}(1 + o(1))$ as $|\mathbf{u}| \to 0$ (together with the tacit well-definedness conditions $\upsilon_1, \upsilon_2 \ne 0$ for the exponents $1/|\upsilon_i|$ in Eq. (5.9) and threshold $|\upsilon_1|/|\upsilon_2|$ in Eqs. (5.12)–(5.13)), and states after Theorem 4 without proof that $|\widehat{a}(\mathbf{u})| \le C \prod_{i=1}^2 |u_i|^{-\upsilon_i/2}$ follows globally. In fact, Eq. (5.8) imposes no bound on $f(\mathbf{u})$ away from $\mathbf{0}$ along the coordinate axes $u_2 = 0$ or $u_1 = 0$: when e.g. $\upsilon_1 = \upsilon_2 = -1/2$, adding an even continuous positive bump supported near $(\pm 2, 0)$ preserves Eqs. (5.8)–(5.9) near $(0, 0)$ while creating a non-vanishing Dirichlet kernel peak of order $\lambda^{2} \gg \lambda^{2 H(2)} = \lambda^{3/2}$ at $\gamma = 2$, violating $\lambda^{H(\gamma)}$ normalization and giving a counterexample to `TendstoFDD`. An explicit uniform off-origin axis-domination hypothesis (`AssumptionFHyp.bdd_axes`: $\forall \delta > 0,\ \exists M,\ f(\mathbf{u}) \le M |u_1|^{-\upsilon_1}|u_2|^{-\upsilon_2}$ on $\{\mathbf{u} \in \Pi^2 : u_1 \ne 0, u_2 \ne 0, |\mathbf{u}|_1 > \delta\}$) is therefore required.
- **Counterexample**: `erratum4_hyp_axis_decay_counterexample` in `Papers/arxiv_2301_02015/Errata34.lean`.
- **Amended formalization**: `AssumptionFHyp` (`Defs.lean`, including `bdd_axes` and tacit `v₁_ne_zero`, `v₂_ne_zero`) and `farimaLM` in `Papers/arxiv_2301_02015/HyperbolicScaling.lean`.

## Source & Attribution

- **Title**: *Scaling transition for singular linear random fields on $\mathbb{Z}^2$: spectral approach*
- **Author(s)**: Donatas Surgailis
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.02015 (`arXiv:2301.02015`, version `arXiv:2301.02015v1`); arXiv math.PR (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, intermediate estimate, proposition, theorem, remark, nonvacuity witness, and counterexample for `arXiv:2301.02015v1` is formalized `sorry`-free inside `namespace Papers.arxiv_2301_02015` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

- Theorems 1–4 incorporate exact adjusted formulations for four discrepancies identified in `arXiv:2301.02015v1` (see [Formalization Notes](#formalization-notes)), alongside compiling counterexamples to the unadjusted preprint statements in `Errata12.lean` and `Errata34.lean`.
- The four level-curve plots in Figure 1 are illustrative visualizations of representative spectral densities; the corresponding parameter regimes and algebraic formulas are formally captured in the modules below.

## Correspondence to `arXiv:2301.02015v1`

| Source Item | Preprint Location | Lean Declaration(s) | Module |
|---|---|---|---|
| Linear RF, partial sums, FDD convergence | §1–§2, Eqs. (1.1)–(1.3), (2.2) | `LinearRandomField2D`, `partialSum`, `scaledCov`, `TendstoFDD`, `EqFDD` | `Defs.lean` |
| Scaling transition (Def. 1) | §2, Definition 1, Eq. (2.1) | `IsNontrivialRF`, `ExhibitsScalingTransition` | `Defs.lean` |
| Proposition 1 (spectral covariance & Lindeberg CLT) | §2, Proposition 1, Eqs. (2.2)–(2.5) | `cov_X_eq_spectral`, `scaledCov_eq_expectation`, `tendstoFDD_partialSum_of_cov_lindeberg_eq` | `Covariance.lean`, `LindebergCLT.lean` |
| Self-similarity & multi-self-similarity (Def. 2) | §2, Definition 2, Eqs. (2.13)–(2.14) | `IsGammaSelfSimilar`, `IsMultiSelfSimilar`, `IsMultiSelfSimilar.isGammaSelfSimilar` | `Defs.lean` |
| Fractional Brownian Sheet (Def. 3) | §2, Definition 3, Eqs. (2.15)–(2.17) | `fbsKernel1D`, `fbsKernel2D`, `fractionalBrownianSheetLaw` | `Defs.lean` |
| Spectral assumptions & generalized invariance | §1–§2, §5, Eqs. (1.4), (2.8)–(2.11), (5.1)–(5.2), (5.8)–(5.9) | `anisoRadial`, `anisoOrder`, `IsGeneralizedInvariant`, `AssumptionFLRD`, `AssumptionFND`, `AssumptionFLRND2`, `AssumptionFHyp` | `Defs.lean` |
| Theorem 1 (Long-range dependence) | §3, Theorem 1, Eqs. (3.1)–(3.3), (3.13) | `thmGaussLRD` (plus `tendstoFDD_of_FLRD_{gt,eq,lt}`, `exhibitsScalingTransition_of_FLRD`) | `LongRangeDependence.lean` |
| Remark 1 (asymptotic variance $\kappa_\pm^2$ for $\upsilon_i \ne 1$) | §3, Remark 1, Eq. (3.14) | `remLRD` | `LongRangeDependence.lean` |
| Theorem 2 (Negative dependence) | §4, Theorem 2, Eqs. (4.1)–(4.4), (4.9), (4.14), (4.19), (4.21) | `thmGaussND` (plus `tendstoFDD_of_FND_*`, `exhibitsScalingTransition_of_FND`) | `NegativeDependence.lean` |
| Remark 2 (ND boundary & continuity properties) | §4, Remark 2 | `remND` | `NegativeDependence.lean` |
| Theorem 3 (LRND scaling) | §5, Theorem 3, Eqs. (5.3)–(5.7) | `thmGaussLRND` (plus `tendstoFDD_of_FLRND2_*`, `exhibitsScalingTransition_of_FLRND2`) | `LRNDScaling.lean` |
| Theorem 4 (Hyperbolic scaling) | §5, Theorem 4, Eqs. (5.8)–(5.13) | `farimaLM` (plus `tendstoFDD_of_FHyp_{ne,crit}`, `not_exhibitsScalingTransition_of_FHyp`) | `HyperbolicScaling.lean` |
| Remark 3 (general test-function edge effects) | §5, Remark 3, Eq. (5.14) | `scaledTestIntegral`, `scaledTestIntegral_rect_decomp`, `scaledTestIntegral_eq_partialSum_snapped` | `WitnessesAndRemarks.lean` |
| Remark 4 (incongruous scaling & dependence axis) | §5, Remark 4 | `remIncong` | `WitnessesAndRemarks.lean` |
| Concrete $L^2(\Pi^2)$ field realizations & nonvacuity | All parameter regimes | `canonicalGaussMeasure`, `canonicalLinearRandomField2D`, `nonvacuity_*` | `Realization.lean`, `WitnessesAndRemarks.lean` |
| Formalization notes counterexamples | Formalization Notes (Notes 1–4) | `erratum1_*`, `erratum2_*`, `erratum3_*`, `erratum4_*` | `Errata12.lean`, `Errata34.lean` |

## Module Map

- **Core definitions, realizations, and CLT bridge**:
  - `Defs.lean` — Quadrants, `LinearRandomField2D`, partial sums, FDD convergence/equality, scaling transition, self-similarity, FBS covariance kernels and laws, spectral assumptions.
  - `Covariance.lean` — Spectral covariance formula (`cov_X_eq_spectral`), rescaled covariance representation, coordinate-swap symmetries.
  - `Realization.lean` — Explicit probability-space construction (`canonicalGaussMeasure` via `Measure.infinitePi`, Fourier moving-average weights via `UnitAddTorus.mFourierBasis`, `canonicalLinearRandomField2D`).
  - `LindebergCLT.lean` — Proof of Proposition 1 (`tendstoFDD_partialSum_of_cov_lindeberg_eq`) reducing FDD convergence to covariance convergence + sup-weight decay.
- **Harmonic analysis & spectral convergence toolkit**:
  - `DirichletKernel.lean`, `RadialIntegrability.lean`, `LogAndDirichletLimits.lean`, `OscillatoryIntegrals.lean`, `SpectralBridge.lean`, `SpectralLimits.lean`, `SpectralBounds.lean`, `FDDUniqueness.lean` — Dirichlet kernel $L^2$ bounds, anisotropic radial integrability, oscillatory sinc integrals, critical-slope Gaussian spectral laws (`spectralGaussianLaw`), non-degeneracy and FDD distinctness of fractional Brownian sheets.
- **Long-range dependence (Theorem 1 & Remark 1)**:
  - `LRDExponents.lean`, `LRDCovariancePower.lean`, `LRDCovarianceLog.lean`, `LRDCovariance.lean`, `LongRangeDependence.lean`.
- **Negative dependence (Theorem 2 & Remark 2)**:
  - `NDBase.lean`, `NDDirichlet.lean`, `NDRemainders.lean`, `NDPartI.lean`, `NDPartIB.lean`, `NDPartII.lean`, `NegativeDependence.lean`.
- **Long-range negative dependence & hyperbolic scaling (Theorems 3 & 4)**:
  - `LRNDBase.lean`, `LRNDRescale.lean`, `LRNDCovarianceGt.lean`, `LRNDCovariance.lean`, `LRNDScaling.lean`, `HyperbolicScaling.lean`.
- **Nonvacuity, remarks, and formalization notes counterexamples**:
  - `WitnessesAndRemarks.lean`, `ErrataBase.lean`, `Errata12.lean`, `Errata34.lean`.
- **Umbrella**:
  - `Papers/arxiv_2301_02015/` — Re-exports all 34 submodules.
