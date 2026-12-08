# Formalization of *Application of MUSIC-type imaging for anomaly detection without background information*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Won-Kwang Park, *Application of MUSIC-type imaging for anomaly detection
without background information* (`arXiv:2307.05331v1`, DOI: `10.1016/j.camwa.2024.08.015`).

All definitions and theorems in `Papers.arxiv_2307_05331` are proved unconditionally under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`s and no
additional axioms. Formalization notes and verified statement discrepancies—including the
distinction between the rank-1 SVD noise projector and the Gram-normalized noise operator in
Theorem —are documented in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Application of MUSIC-type imaging for anomaly detection without background information*
- **Author(s)**: Won-Kwang Park
- **Copyright**: Copyright © 2023 Won-Kwang Park (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.05331 (`arXiv:2307.05331v1`); DOI: https://doi.org/10.1016/j.camwa.2024.08.015; arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2307_05331/`](Papers/arxiv_2307_05331/): Top-level export umbrella (`Papers.arxiv_2307_05331`).
- [`Defs.lean`](Papers/arxiv_2307_05331/Defs.lean): Canonical 2D Euclidean space (`PlaneVec`), circular antenna geometry, complex wavenumber (`principalWavenumber`), piecewise permittivity/conductivity, contrast functions, 2D Helmholtz Green's function (`incidentGreen`), exact integral and Born-approximated $S$-parameters, scattering matrix, test vectors, SVD/Gram noise operators, Bessel-series remainder, and imaging function definitions.
- [`Scattering.lean`](Papers/arxiv_2307_05331/Scattering.lean): Support reduction of the scattering integral (`scatteringParameterIntegral_piecewise`), exact and quantitative Born mean-value bounds (`scatteringParameterIntegral_eq_born`, `norm_scatteringParameterIntegral_sub_born_le`), `O(R^{-3/2})` Green's-function asymptotics and `O(R⁻¹)` unit-test-vector convergence, `O(R⁻²)` scattering-matrix approximation, rank-1 perturbation factorization `M Mᴴ = I + (N - 2) v vᴴ`, and full SVD characterization of the phase scattering matrix (`singularValues_phaseScatteringMatrix_zero`, `singularValues_phaseScatteringMatrix_of_pos`, `svdNoiseProjector_leftSingularVector_phaseScatteringMatrix`).
- [`Structure.lean`](Papers/arxiv_2307_05331/Structure.lean): Polar decomposition (`exists_polar_planeVec`), cosine Jacobi–Anger series (`hasSum_jacobiAnger_cos`, `cexp_I_mul_cos_eq_besselJ_zero_add_tsum`), Bessel-series evaluation (`sum_cexp_sub_eq_besselSeries`), exact SVD and Gram Bessel-series imaging identities (`imagingFunctionSVD_eq_besselImagingExprSVD`, `imagingFunctionGram_eq_besselImagingExprGram`), full `O(R⁻¹)` far-field Born/Hankel convergence (`exists_norm_bornGram_unitTestVector_sub_le`, `exists_imagingFunction_bornGram_unitTestVector_sub_le`), shifted-peak blow-up (`tendsto_imagingFunctionGram_circular_atTop`), and standard-Lean-axiom errata witnesses (`svd_vs_gram_counterexample_N3`, `abs_one_sub_inv_sq_sq_ne_gramFactor`, `asympTestVector_mem_range_phaseScatteringMatrix`).
- [`Examples.lean`](Papers/arxiv_2307_05331/Examples.lean): Section 4 simulation setup (`simROI`, `simAnomaly1`, `simAnomaly2`, antenna exteriority, anomaly inclusion/disjointness, low-loss and wavelength checks) and analytical parameter-perturbation theorems for Examples , , and .
- [Formalization Notes](#formalization-notes): Verified mathematical discrepancies and formal counterexamples.

## Formalization Scope & Notes

- **Canonical carriers**: Built directly over `Mathlib`'s `EuclideanSpace ℝ (Fin 2)`, `EuclideanSpace ℂ (Fin N)`, `Matrix (Fin N) (Fin N) ℂ`, `Complex.besselJ`, and Lebesgue Bochner integration (`∫ r' in Ω, ...`), `TauCeti`'s singular-value library (`LinearMap.singularValues`, `LinearMap.leftSingularVector`), and `PaperLib`'s Hankel/Jacobi–Anger modules (`Complex.hankelH2`, `Complex.hasSum_jacobiAnger`, `Complex.exists_norm_quarter_I_mul_hankelH2_zero_norm_sub_le`).
- **Low-loss real-wavenumber setting in Section 3**: Theorem  (`MUSIC.tex:255–373`) assumes the low-loss regime (`ω ε_b ≫ σ_b`) in which wavenumbers $k_{\mathrm{bw}}, k_{\mathrm{aw}}$ are treated as real so that $\overline{e^{i k_{\mathrm{bw}} \boldsymbol{\theta}_m \cdot \mathbf{r}_\star}} = e^{-i k_{\mathrm{bw}} \boldsymbol{\theta}_m \cdot \mathbf{r}_\star}$ and $k_{\mathrm{aw}}\mathbf{r} - k_{\mathrm{bw}}\mathbf{r}_\star$ admits a real polar decomposition (`exists_polar_planeVec`). Section 4 (`Examples.lean`) additionally treats the full complex `principalWavenumber` when conductivity varies, proving non-real wavenumber ratios and uniform target separation (`exists_pos_norm_wavenumber_smul_sub_ge`).
- **Typographical notation in source TeX**: In `MUSIC.tex:237`, the definition of $\mathbf{f}(k_{\mathrm{bw}}, \mathbf{r})$ prints $\mathbf{r}_\star$ inside $u(k_{\mathrm{bw}}, \mathbf{a}_j, \mathbf{r}_\star)$ instead of $\mathbf{r}$ (`rawTestVector` uses `r`, matching lines 240 and 273); in `MUSIC.tex:269`, the second asymptotic formula in `\eqref{AsymptoticHankel}` prints $k_{\mathrm{bw}}$ in the final phase instead of $k_{\mathrm{aw}}$; and in `MUSIC.tex:278, 286`, the $(2,1)$ matrix entry prints $\boldsymbol{\theta}_2 + \boldsymbol{\theta}_2$ instead of $\boldsymbol{\theta}_2 + \boldsymbol{\theta}_1$.
- **Empirical contour plots**: Figures 2–7 (–) display numerical contour maps of $\mathfrak{F}(k_{\mathrm{aw}}, \mathbf{r})$ from synthetic simulations; all analytical claims accompanying Examples 4.1–4.3 are formalized in `Examples.lean`.

## Source Correspondence

| Source item (`MUSIC.tex`, `arXiv:2307.05331v1`) | Lean 4 declaration(s) |
| :--- | :--- |
| Sec. 2 (, L187–191) | `wavenumberSq`, `principalWavenumber`, `sim_lowLoss_condition`, `sim_wavelength_condition` |
| Sec. 2 (, L216–218) | `scatteringParameterIntegral`, `scatteringParameterIntegral_piecewise` |
| Sec. 2 (, L222–224) | `scatteringParameterBorn`, `scatteringParameterIntegral_eq_born`, `norm_scatteringParameterIntegral_sub_born_le` |
| Sec. 2 (L227–248, , ) | `scatteringMatrix`, `rawTestVector`, `unitTestVector`, `svdNoiseProjector`, `imagingFunction`, `asympTestVector_mem_range_phaseScatteringMatrix` |
| Sec. 3 (, , L264–270) | `incidentGreen`, `incidentGreenAsymp`, `exists_norm_incidentGreen_sub_asymp_le` |
| Sec. 3 (, L271–289) | `asympTestVector`, `exists_norm_unitTestVector_sub_asymp_le`, `scatteringParameterBorn_asymp_coeff`, `exists_entry_norm_scatteringMatrix_sub_phase_le` |
| Sec. 3 (L290–314, $\mathbb{M}\mathbb{M}^*$ and SVD) | `phaseScatteringMatrix_mul_conjTranspose`, `applyMatrix_phaseGram`, `gramNoiseOperator_phaseScatteringMatrix_eq`, `singularValues_phaseScatteringMatrix_zero`, `singularValues_phaseScatteringMatrix_of_pos`, `svdNoiseProjector_leftSingularVector_phaseScatteringMatrix` |
| Sec. 3 (, L316–319) | `hasSum_jacobiAnger_cos`, `summable_jacobiAnger_cos_nonzero`, `cexp_I_mul_cos_eq_besselJ_zero_add_tsum` |
| Sec. 3 (, L321–329) | `besselSeriesRemainder`, `sum_cexp_sub_eq_besselSeries`, `inner_unitPhaseVector_asympTestVector` |
| Sec. 3 (Theorem , , L255–261, L331–373) | `imagingFunctionGram_eq_besselImagingExprGram`, `imagingFunctionSVD_eq_besselImagingExprSVD`, `imagingFunction_leftSingularVector_eq_besselImagingExprSVD`, `exists_norm_bornGram_unitTestVector_sub_le`, `exists_imagingFunction_bornGram_unitTestVector_sub_le`, `gramNoiseOperator_ne_svdNoiseProjector`, `svd_vs_gram_counterexample_N3`, `abs_one_sub_inv_sq_sq_ne_gramFactor` |
| Sec. 3 (Peak shift, L375) | `shiftedPeakLocation`, `svdNoiseProjector_asympTestVector_at_shiftedPeak`, `gramNoiseOperator_asympTestVector_at_shiftedPeak`, `tendsto_imagingFunctionGram_circular_atTop`, `shiftedPeakLocation_eq_zero_iff` |
| Sec. 4 (, L378–411) | `simAntennaCount`–`simAnomaly2`, `circularAntennaPos_notMem_simROI`, `simAnomaly1_subset_simROI`, `simAnomaly2_subset_simROI`, `disjoint_simAnomaly1_simAnomaly2`, `circularAngles_unitDir_injective` |
| Sec. 4 (Example , L413–445) | `principalWavenumber_div_mu`, `norm_shiftedPeak_mu_lt`, `norm_shiftedPeak_mu_gt`, `shiftedPeak_mu_eq`, `sim_example_mu_witnesses` |
| Sec. 4 (Example , L447–479) | `principalWavenumber_div_eps`, `norm_principalWavenumber_div_eps_lt_one_iff`, `one_lt_norm_principalWavenumber_div_eps_iff`, `principalWavenumber_div_eps_zero`, `norm_principalWavenumber_div_eps_sub_sqrt_le`, `tendsto_principalWavenumber_div_eps`, `sim_example_eps_witnesses` |
| Sec. 4 (Example , L481–513) | `principalWavenumber_div_sigma`, `norm_principalWavenumber_div_sigma_sub_one_le`, `tendsto_principalWavenumber_div_sigma`, `tendsto_shiftedPeak_re_sigma`, `principalWavenumber_div_sigma_im_ne_zero`, `exists_pos_norm_wavenumber_smul_sub_ge`, `tendsto_norm_principalWavenumber_div_sigma_atTop`, `sim_example_sigma_witnesses` |

## Formalization Notes

This document records mathematical statement discrepancies identified while formalizing
Won-Kwang Park, *Application of MUSIC-type imaging for anomaly detection without background
information* (`arXiv:2307.05331v1`, `MUSIC.tex`). Every
discrepancy below is backed by a verified, standard-Lean-axioms counterexample or disproof
theorem in `Papers.arxiv_2307_05331` (`Papers/arxiv_2307_05331/Structure.lean`).

### 1. Rank-1 SVD projector vs. Gram-normalized noise operator (`MUSIC.tex:234, 257–259, 307`)

- **Compiled statement (`arXiv:2307.05331v1`)**: Section 2 (`MUSIC.tex:234`) defines the MUSIC
  noise-subspace projector as the exact rank-1 orthogonal complement
  $\mathbb{P}_{\mathrm{noise}} = \mathbb{I} - \mathbf{U}_1 \mathbf{U}_1^*$, where
  $\mathbf{U}_1$ is the first left-singular vector of the zero-diagonal scattering matrix
  $\mathbb{K}$. In the proof of Theorem 3.1 (, `MUSIC.tex:307`), the paper
  writes $\mathbf{U}_1 \mathbf{U}_1^* = |\tau_1|^{-2} \mathbb{K} \mathbb{K}^*$ and deduces
  the prefactor $\frac{N^2 - 2N + 1}{N^2 - 2N}$ in `\eqref{StructureImagingFunction}`
  (`MUSIC.tex:257–259`).
- **Discrepancy**: Because the zero-diagonal far-field phase matrix $\mathbb{M}$ has singular
  values $N - 1$ (multiplicity $1$) and $1$ (multiplicity $N - 1$) for $N \ge 3$
  (`singularValues_phaseScatteringMatrix_zero` and `singularValues_phaseScatteringMatrix_of_pos`),
  $\mathbb{M}$ is not rank $1$:
  $$|\tau_1|^{-2} \mathbb{M}\mathbb{M}^* = \frac{1}{(N-1)^2}\mathbb{I} + \frac{N(N-2)}{(N-1)^2}\mathbf{U}_1\mathbf{U}_1^* \neq \mathbf{U}_1\mathbf{U}_1^*,$$
  and therefore
  $$\mathbb{I} - \frac{1}{(N-1)^2}\mathbb{M}\mathbb{M}^* = \frac{N^2 - 2N}{N^2 - 2N + 1}(\mathbb{I} - \mathbf{U}_1\mathbf{U}_1^*).$$
  Consequently, the closed-form formula with the prefactor $\frac{N^2 - 2N + 1}{N^2 - 2N}$
  (`besselImagingExprGram`) holds for the Gram-normalized noise operator
  $\mathbb{I} - (N-1)^{-2}\mathbb{M}\mathbb{M}^*$ (`imagingFunctionGram`), whereas the exact
  rank-1 SVD projector $\mathbb{I} - \mathbf{U}_1\mathbf{U}_1^*$ (`imagingFunctionSVD`) yields
  $(1 - |J_0 + \mathcal{E}|^2)^{-1/2}$ (`besselImagingExprSVD`) without that prefactor. As
  $N \to \infty$, $\frac{N^2 - 2N + 1}{N^2 - 2N} \to 1$, and all shifted-peak and sensitivity
  conclusions remain unchanged.
- **Formal witnesses (`Papers.arxiv_2307_05331`)**:
  - `gramNoiseOperator_ne_svdNoiseProjector`: for all $N \ge 3$, $k_b \in \mathbb{R}$,
    $\boldsymbol{\theta}$, and $\mathbf{r}_\star$, there exists $\mathbf{w}$ such that
    `gramNoiseOperator M w ≠ svdNoiseProjector u₁ w`.
  - `imagingFunctionSVD_ne_besselImagingExprGram`: for all $N \ge 3$ and every off-peak point
    with $|J_0(\rho) + \mathcal{E}| < 1$, `imagingFunctionSVD ≠ besselImagingExprGram`.
  - `svd_vs_gram_counterexample_N3`: non-vacuous $N = 3$ circular-array witness
    ($k_b = k_a = 1$, $\mathbf{r}_\star = (1, 0) \neq 0$, $\mathbf{r} = (\pi + 1, 0)$) where
    `imagingFunctionSVD = 3/2` while `besselImagingExprGram = 2`.
- **Formalization repair**: `Structure.lean` proves both exact identities—
  `imagingFunctionSVD_eq_besselImagingExprSVD` (linked to `leftSingularVector 0` by
  `imagingFunction_leftSingularVector_eq_besselImagingExprSVD`) and
  `imagingFunctionGram_eq_besselImagingExprGram`—together with their `O(R⁻¹)` far-field
  convergence theorems from the Hankel test vector and Born scattering matrix.

### 2. Intermediate factor `|1 - C|^2` vs. `|1 - C|` (`MUSIC.tex:369–370`)

- **Compiled statement (`arXiv:2307.05331v1`)**: In the final display of the proof of
  Theorem 3.1 (`MUSIC.tex:369–370`), after deriving $C(N - 1)^2 = 1$, the paper writes
  $$|\mathbb{P}_{\mathrm{noise}}(\mathbf{W})| \approx |1 - C|^2 (1 - |J_0 + \mathcal{E}|^2)^{1/2} = \frac{N^2 - 2N}{N^2 - 2N + 1}(1 - |J_0 + \mathcal{E}|^2)^{1/2}.$$
- **Discrepancy**: Taking the positive square root of
  $(1 - C)^2 (1 - |J_0 + \mathcal{E}|^2)$ from `MUSIC.tex:362–363` gives
  $|1 - C| (1 - |J_0 + \mathcal{E}|^2)^{1/2}$. With $C = (N - 1)^{-2}$ and $N \ge 3$,
  $|1 - C| = \frac{N^2 - 2N}{N^2 - 2N + 1} \in (0, 1)$, so $|1 - C|^2 \neq |1 - C|$.
- **Formal witness (`Papers.arxiv_2307_05331`)**: `abs_one_sub_inv_sq_sq_ne_gramFactor`
  proves for every $N \ge 3$ that $|1 - (N - 1)^{-2}| = \frac{N^2 - 2N}{N^2 - 2N + 1}$ while
  $|1 - (N - 1)^{-2}|^2 \neq \frac{N^2 - 2N}{N^2 - 2N + 1}$.

### 3. Range characterization of the zero-diagonal matrix (`MUSIC.tex:227–232, 240`)

- **Compiled statement (`arXiv:2307.05331v1`)**: Section 2 (`MUSIC.tex:227–232`) sets the
  diagonal entries of the scattering matrix $\mathbb{K}$ to zero, and `MUSIC.tex:240` states
  that $\mathbf{W}(k_{\mathrm{bw}}, \mathbf{r}) \in \mathrm{Range}(\mathbb{K})$ if and only if
  $\mathbf{r} = \mathbf{r}_\star \in D$.
- **Discrepancy**: For $N \ge 3$, the zero-diagonal far-field matrix $\mathbb{M}$ has $N$
  strictly positive singular values ($N - 1$ and $1$ with multiplicity $N - 1$), so
  $\mathrm{Range}(\mathbb{M}) = \mathbb{C}^N$; every asymptotic test vector lies in
  $\mathrm{Range}(\mathbb{M})$ regardless of $\mathbf{r}$. The exact characterization applies
  instead to the rank-1 signal subspace $\mathrm{span}\{\mathbf{U}_1\}$ (where
  $\mathbb{I} - \mathbf{U}_1 \mathbf{U}_1^*$ annihilates $\mathbf{W}$).
- **Formal witness (`Papers.arxiv_2307_05331`)**:
  `asympTestVector_mem_range_phaseScatteringMatrix` proves that for all $N \ge 3$, $k_b, k_a \in \mathbb{R}$,
  $\boldsymbol{\theta}$, $\mathbf{r}_\star$, and every $\mathbf{r}$,
  `asympTestVector (k_a : ℂ) θ r ∈ LinearMap.range (phaseScatteringMatrix (k_b : ℂ) θ r_star).toEuclideanLin`.
