# Coverage Analysis of Hybrid RF/THz Networks With Best Relay Selection (`arXiv:2303.10021v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> Zhengying Lou, Baha Eddine Youcef Belmekki, and Mohamed-Slim Alouini,
> *"Coverage Analysis of Hybrid RF/THz Networks With Best Relay Selection"*,
> `arXiv:2303.10021` (`v1`, 2023-03-17), <https://arxiv.org/abs/2303.10021>.

## Scope

- All declarations reside inside `namespace Papers.arxiv_2303_10021` under [`Papers/arxiv_2303_10021/`](Papers/arxiv_2303_10021/).
- Every theorem is proved completely with zero `sorry` placeholders under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero custom axioms.
- Stochastic-geometry models are formalized directly on canonical Poisson point processes (`TauCeti.Probability.PointProcess.Poisson`, `PaperLib.Probability.StochasticGeometry.CampbellMecke`), exponential and gamma distributions (`TauCeti.Probability.Distributions`), and special functions (`PaperLib.Analysis.SpecialFunctions.LambertW`, `PaperLib.Analysis.SpecialFunctions.UpperIncompleteGamma`).

## Paper-to-Lean Correspondence

| Paper Reference | Mathematical Content | Lean Module & Declarations |
|:--- |:--- |:--- |
| Section II-A | Independent homogeneous PPPs $\Phi_{\mathrm{RF}}, \Phi_{\mathrm{THz}}$ on $\mathbb{R}^2$ and finite disc $\mathcal{C}(x_D, R_C)$, source/destination geometry | [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean) (`HybridRelayNetwork`, `destinationLoc`, `sourceLoc`, `polarPoint`), [`ChannelModel.lean`](Papers/arxiv_2303_10021/ChannelModel.lean) (`dist_sq_polarPoint_sourceLoc`) |
| Section II-B, Eq. (1) | RF path-loss + unit-mean exponential small-scale fading $\mathrm{SNR}_{\mathrm{RF}, X}$ and tail probability | [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean) (`RFParams.snr`, `rfFadingMeasure`), [`ChannelModel.lean`](Papers/arxiv_2303_10021/ChannelModel.lean) (`rfFadingMeasure_real_Ioi`, `rfFadingMeasure_mean`) |
| Section II-B, Eq. (2) | THz path-loss + molecular absorption + $\alpha$-$\mu$ fading $\mathrm{SNR}_{\mathrm{THz}, X}$ and regularized upper incomplete gamma tail | [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean) (`THzParams.snr`, `thzFadingMeasure`), [`ChannelModel.lean`](Papers/arxiv_2303_10021/ChannelModel.lean) (`thzFadingMeasure_real_Ioi`, `thzFadingMeasure_mean`) |
| Section II-C, Eqs. (3)–(4) | Dependent thinning $\widetilde{\Phi}_Q$ at first hop, dual-hop achievable rate $y_{Q,X} = \frac{B_Q}{2}\log_2(1 + \mathrm{SNR}_{Q,X})$, threshold $\tau_Q = 2^{2y_{\mathrm{th}}/B_Q} - 1$ | [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean) (`rateOfSnr`, `rateThreshold`, `rfReliableMarked`, `thzReliableMarked`, `reliableLocations`), [`DistanceDistributions.lean`](Papers/arxiv_2303_10021/DistanceDistributions.lean) (`isPoissonRandomMeasure_reliableLocations_rf`, `_thz`) |
| Section II-D | Hybrid relay selection (HRS) maximizing achievable rate over $\widetilde{\Phi}_{\mathrm{RF}} \cup \widetilde{\Phi}_{\mathrm{THz}}$ and coverage event $y^* > y_{\mathrm{th}}$ | [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean) (`hrsRFCoveredOn`, `hrsTHzCoveredOn`, `hrsCoverageEventOn`, `hrsCoverageEvent`), [`SelectionEvents.lean`](Papers/arxiv_2303_10021/SelectionEvents.lean) (`disjoint_hrsRFCoveredOn_hrsTHzCoveredOn`) |
| Section III, Lemma 1 (Eqs. (5)–(10)) | Nearest reliable RF relay distance CCDF $\bar{F}_{\rho_{\mathrm{RF}}}(r)$ and PDF $f_{\rho_{\mathrm{RF}}}(r)$ | [`DistanceDistributions.lean`](Papers/arxiv_2303_10021/DistanceDistributions.lean) (`rfNearestDist_ccdf_wholePlane`, `rfNearestDist_ccdf_disc`, `neg_deriv_rfDistCCDF`, `intervalIntegral_rfDistPDF_zero`, `integrableOn_rfDistPDF_Ioi`) |
| Section III, Lemma 2 (Eqs. (11)–(14)) | Nearest reliable THz relay distance CCDF $\bar{F}_{\rho_{\mathrm{THz}}}(r)$ and PDF $f_{\rho_{\mathrm{THz}}}(r)$ | [`DistanceDistributions.lean`](Papers/arxiv_2303_10021/DistanceDistributions.lean) (`thzNearestDist_ccdf_wholePlane`, `thzNearestDist_ccdf_disc`, `neg_deriv_thzDistCCDF`, `intervalIntegral_thzDistPDF_zero`, `integrableOn_thzDistPDF_Ioi`) |
| Section III, Lemma 3 (Eqs. (15)–(16)) | Crossover radius $R_{\mathrm{R2T}}(r)$ via Lambert $W$ and RF association probability $\mathcal{A}_{\mathrm{RF}}(r)$ | [`Association.lean`](Papers/arxiv_2303_10021/Association.lean) (`rateOfSnr_thz_rR2T`, `rR2T_strictMonoOn`, `rfAssocProb_eq_voidProb_wholePlane`, `rfAssocProbDisc_eq_voidProb_disc`) |
| Section III, Lemma 4 (Eqs. (19)–(20)) | Crossover radius $R_{\mathrm{T2R}}(r)$ and THz association probability $\mathcal{A}_{\mathrm{THz}}(r)$ | [`Association.lean`](Papers/arxiv_2303_10021/Association.lean) (`rateOfSnr_rf_rT2R`, `rT2R_rR2T`, `thzAssocProb_eq_voidProb_wholePlane`, `thzAssocProbDisc_eq_voidProb_disc`) |
| Section III, Theorem 1 (Eqs. (21)–(22)) | Exact HRS coverage probability $P_{\mathrm{cov}}$ via bivariate Slivnyak–Mecke integration (whole-plane and finite-disc) | [`SelectionEvents.lean`](Papers/arxiv_2303_10021/SelectionEvents.lean) (`lintegral_mecke_pair_indicator`), [`SelectionMecke.lean`](Papers/arxiv_2303_10021/SelectionMecke.lean) (`hrsRFCoveredOn_ennreal_eq`, `hrsTHzCoveredOn_ennreal_eq`), [`Coverage.lean`](Papers/arxiv_2303_10021/Coverage.lean) (`hrsCoverageEvent_real_eq_wholePlane`, `hrsCoverageEvent_real_eq_disc`) |
| Section III & IV limiting properties | Probability bounds $0 \le P_{\mathrm{cov}} \le 1$, large-radius asymptotics $R_C \to \infty$, and degenerate density limits ($\lambda_{\mathrm{THz}} = 0$, $\lambda_{\mathrm{RF}} = 0$, both $0$) | [`CoverageProperties.lean`](Papers/arxiv_2303_10021/CoverageProperties.lean) (`hrsCoverageWholePlane_nonneg`, `_le_one`, `hrsCoverageDisc_nonneg`, `_le_one`, `tendsto_hrsCoverageTruncated_atTop`, `tendsto_hrsCoverageDisc_atTop`, `hrsCoverageWholePlane_of_thz_density_zero`, `_of_rf_density_zero`, `_of_both_density_zero`) |

## Formalization Notes

The notes below record minor typographical and boundary-convention discrepancies observed while formalizing the compiled LaTeX source (`main.tex`, `arXiv:2303.10021v1`) of Zhengying Lou, Baha Eddine Youcef Belmekki, and Mohamed-Slim Alouini, *"Coverage Analysis of Hybrid RF/THz Networks With Best Relay Selection"*.

### 1. Lemma 1, Eq. (6): Radial Variable in the Outer Angular Integral (`main.tex` lines 281–291)

- **Source statement**: In Eq. (6) (inside Lemma 1), the probability density function $f_{R_D,\mathrm{RF}}(r)$ of the distance between $D$ and its nearest reliable RF relay is written with the dummy integration variable $\rho$ instead of the differentiation radius $r$ inside the outer $\theta$-integral:
  $$f_{R_D,\mathrm{RF}}(r) = r \lambda_{\mathrm{RF}} \int_0^{2\pi} \exp\!\left(-\tau_{\mathrm{RF}} \varepsilon_{\mathrm{RF}}^{-1} G_{\mathrm{RF}}^{-1} \gamma_{\mathrm{RF}}^{-1} \left(\rho^2 + R_{SD}^2 - 2\rho R_{SD}\cos\theta\right)^{\frac{\beta_{\mathrm{RF}}}{2}} \sigma_{\mathrm{RF}}^2\right)\mathrm{d}\theta \times \exp\!\left(-\int_0^r \int_0^{2\pi} \lambda_{\mathrm{RF}} \exp\!\left(-\tau_{\mathrm{RF}} \varepsilon_{\mathrm{RF}}^{-1} G_{\mathrm{RF}}^{-1} \gamma_{\mathrm{RF}}^{-1} \left(\rho^2 + R_{SD}^2 - 2\rho R_{SD}\cos\theta\right)^{\frac{\beta_{\mathrm{RF}}}{2}} \sigma_{\mathrm{RF}}^2\right) \rho\,\mathrm{d}\theta\,\mathrm{d}\rho\right).$$
- **Formalization**: Differentiating $-\frac{d}{dr}\overline{F}_{R_D,\mathrm{RF}}(r)$ of Eq. (5) (`main.tex` lines 272–278) yields $r$ in the outer $\theta$-integral (`rfDistPDF` in [`Defs.lean`](Papers/arxiv_2303_10021/Defs.lean)), which satisfies `neg_deriv_rfDistCCDF` and `intervalIntegral_rfDistPDF_zero` in [`DistanceDistributions.lean`](Papers/arxiv_2303_10021/DistanceDistributions.lean).
- **Counterexample witness**: `literal_eq6_pdf_ne_rfDistPDF` in [`DistanceDistributions.lean`](Papers/arxiv_2303_10021/DistanceDistributions.lean) exhibits an explicit valid parameter configuration (`net.Positive`, $R_{SD} = 1$) where evaluating the outer $\theta$-integral at $\rho = 0$ instead of $r = 3$ produces a value strictly greater than $-\frac{d}{dr}\overline{F}_{R_D,\mathrm{RF}}(3) = \mathrm{rfDistPDF}\;\mathrm{net}\;3$.

### 2. Theorem 1, Eq. (21): Finite-Disc Truncation vs. Whole-Plane Conditioning (`main.tex` lines 568–578)

- **Source statement**: Section II-A (`main.tex` line 146) introduces the relay point processes inside a circular disc $\mathcal{C}(x_D, R_C)$ of radius $R_C$, whereas Lemmas 1–4 (`Eqs. (5)–(20)`) evaluate the nearest-relay distance distributions and association probabilities on the unbounded plane $\mathbb{R}^2$, and Eq. (21) truncates the outer radial integral to $\int_0^{R_C}$ without conditioning on the non-void probability of $\mathcal{C}(x_D, R_C)$:
  $$P^C = \int_0^{R_C} f_{R_D,\mathrm{RF}}(\rho) \exp\!\left(-\frac{\tau_{\mathrm{RF}} \rho^{\beta_{\mathrm{RF}}} \sigma_{\mathrm{RF}}^2}{\varepsilon_{\mathrm{RF}} G_{\mathrm{RF}} \gamma_{\mathrm{RF}}}\right) P_{\mathrm{RF}}^A(\rho)\,\mathrm{d}\rho + \int_0^{R_C} f_{R_D,\mathrm{THz}}(\rho) P_{\mathrm{THz}}^A(\rho) \frac{1}{\Gamma(\mu)} \Gamma\!\left(\mu, \mu\left(\frac{\tau_{\mathrm{THz}} \rho^2 \sigma_{\mathrm{THz}}^2}{\varepsilon_{\mathrm{THz}} G_{\mathrm{THz}} \gamma_{\mathrm{THz}} \exp(-\beta_{\mathrm{THz}}\rho)}\right)^{\frac{\alpha}{2}}\right)\mathrm{d}\rho.$$
- **Formalization**: Both deployment models are formalized on canonical Poisson point processes:
  - `hrsCoverageEvent_real_eq_wholePlane` ([`Coverage.lean`](Papers/arxiv_2303_10021/Coverage.lean)) proves that for whole-plane PPPs on $\mathbb{R}^2$, the exact HRS coverage probability equals `hrsCoverageWholePlane` (the $\int_0^\infty$ form of Eq. (21)).
  - `hrsCoverageEvent_real_eq_disc` ([`Coverage.lean`](Papers/arxiv_2303_10021/Coverage.lean)) proves that for PPPs restricted to $\mathcal{C}(x_D, R_C)$, the exact HRS coverage probability equals `hrsCoverageDisc`, which accounts for the finite-disc void probabilities (`rfAssocProbDisc`, `thzAssocProbDisc`).
  - `tendsto_hrsCoverageTruncated_atTop` and `tendsto_hrsCoverageDisc_atTop` ([`CoverageProperties.lean`](Papers/arxiv_2303_10021/CoverageProperties.lean)) prove that both `hrsCoverageTruncated` and `hrsCoverageDisc` converge to `hrsCoverageWholePlane` as $R_C \to \infty$.

## Source & Attribution

- **Title**: *Coverage Analysis of Hybrid RF/THz Networks With Best Relay Selection*
- **Authors**: Zhengying Lou, Baha Eddine Youcef Belmekki, and Mohamed-Slim Alouini
- **Identifier & Version**: `arXiv:2303.10021v1` (<https://arxiv.org/abs/2303.10021>)
- **Original Copyright**: Copyright © 2023 the authors.
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Warranty Disclaimer & Modifications**: Per CC BY 4.0 Section 5, the original work is provided as-is without warranties of any kind. This formalization is an adapted work translating the mathematical definitions, lemmas, and theorems into Lean 4; no endorsement by the original authors is implied.
- **Errata Notes**: See `## Formalization Notes` for minor typographical and boundary-convention notes discovered during formalization.
