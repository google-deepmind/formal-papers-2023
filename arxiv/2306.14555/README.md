# Application and Analysis of MUSIC Algorithm for Anomaly Detection in Microwave Imaging Without a Switching Device

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

* **Author**: Won-Kwang Park
* **Source**: `arXiv:2306.14555v1` (`MUSIC_Switching.tex`; journal version *Mech. Syst. Signal Proc.* 243, 113705, 2026)
* **Axioms**: standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) — no custom axioms or external oracle pillars.

## Source & Attribution

- **Title**: *Application and analysis of MUSIC algorithm for anomaly detection in microwave imaging without a switching device*
- **Author(s)**: Won-Kwang Park
- **Copyright**: Copyright © 2023 Won-Kwang Park (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14555 (`arXiv:2306.14555`); DOI: https://doi.org/10.1016/j.ymssp.2025.113705; Mech. Syst. Signal Proc., 243, 113705, 2026
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Mathematical Content

This formalization covers 100% of the mathematical definitions, equations, theorems, remarks, unique-identification corollaries, and concrete array/medium setups from Sections 1–6 of `MUSIC_Switching.tex` (`0` `sorry`):

* **Section 2**: Integral S-parameter equation `\eqref{Sparameter}`–`\eqref{Sparameter1}`, Born outer-product rank-one reduction (`\eqref{ScatteringParameter}`, `\eqref{StructureMatrix}`, both exact constant-field evaluation and an explicit quantitative integral remainder bound), singular value decomposition `\eqref{SVD}`, orthogonal noise-subspace projectors `F_noise` and `G_noise`, unit-norm test vectors `\eqref{TestVector}`, and MUSIC localization under projective injectivity of the steering vectors.
* **Section 3**: Jacobi–Anger cosine expansions, exact complex-wavenumber and lossless plane-wave far-field projection identities (`\eqref{ProjectionF}`, `\eqref{ProjectionG}`, `\eqref{StructureImagingFunction}`), quantitative $O(R^{-1})$ convergence of the 2D outgoing Hankel Green's function MUSIC indicators to the asymptotic Bessel structure as circular array radius $R \to \infty$ (Theorem `StructureImaging`), structural decomposition and one-sided dominance bounds (`Remark1`, `Remark2`), high-frequency termwise decay, antipodal-pair odd-harmonic cancellation, uniform circular array root-of-unity orthogonality (`Remark3`), uniform continuum convergence as $N \to \infty$, strict unit-disk interior bound $|J_0(x)| < 1$ ($x \neq 0$), small-ball and large-$N$ uniqueness on bounded regions, and unconditional global $\mathbb{R}^2$ unique peak identification for the optimal uniform $8$-gon circular array (`Corollary`).
* **Sections 4–5**: Concrete synthetic (`1 GHz`, `20 ε_0`, `0.2 S/m`, lossless counterpart, single and two-anomaly setups) and ETRI experimental (`925 MHz`, `78 ε_0`, `0.2 S/m`) media/anomaly definitions, small-anomaly checks, the $S = 16$ circular ring and Examples 4.1–4.6 antenna sub-arrays with disjointness and $8$-gon equivalences, a joint intended-domain non-vacuity witness on `(syntheticLosslessBackground, syntheticAnomaly, syntheticOptimalArray)`, Jaccard similarity index bounds, multi-anomaly Born scattering matrix rank bound $\le L$, contrast/Born-factor monotonicity (`ex4`), and single-transmitter ($M = 1$) right noise-projector collapse (`ex6`). (Numerical CST STUDIO SUITE and ETRI hardware $S$-parameter measurements and plotted imaging/Jaccard maps in Sections 4–5 are empirical experimental observations rather than mathematical claims, and uncompiled `%`-commented TeX lines `503–514` and `945–947` are outside the compiled source.)

## Module Structure

| Module | Source correspondence | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_14555/Defs.lean` | Section 2, Section 3 (`\eqref{Sparameter}`–`\eqref{ProjectionG}`) | Canonical carriers (`BackgroundMedium`, `CircularAnomaly`, `BistaticArray`, `AnomalyCluster`), Hankel Green's function `incidentField`, Born matrix, unit test vectors, noise projectors, MUSIC indicators, and Bessel series definitions |
| `Papers/arxiv_2306_14555/BornScattering.lean` | Section 2 (`\eqref{Sparameter1}`–`\eqref{StructureMatrix}`) | Contrast non-vanishing, disk measure $\pi\alpha^2$, Born integral reduction and remainder bound, rank-one outer-product factorization |
| `Papers/arxiv_2306_14555/MusicProjection.lean` | Section 2 (`\eqref{SVD}`–`line 333`) | Rank-one Gram operators, SVD (`LinearMap.singularValues`), noise-projector formulas, Pythagorean identities, and localization under projective injectivity |
| `Papers/arxiv_2306_14555/BesselStructure.lean` | Section 3 (`\label{StructureImaging}`, `Remark1`, `Remark2`) | Jacobi–Anger cosine series, exact plane-wave far-field formulas (complex and lossless), quantitative $O(R^{-1})$ Hankel convergence, and Remarks 1–2 |
| `Papers/arxiv_2306_14555/AntennaOptimization.lean` | Section 3 (`Remark3`, `Corollary [Unique Identification]`) | Termwise high-frequency decay, antipodal odd-harmonic cancellation, uniform circular array orthogonality, $N \to \infty$ continuum limit, $|J_0(x)| < 1$, small-ball/large-$N$ uniqueness, and global $\mathbb{R}^2$ uniqueness for $8$-gon arrays |
| `Papers/arxiv_2306_14555/Examples.lean` | Sections 4–5 (`\label{ex1}`–`\label{ex6}`) | Synthetic and ETRI setups, $16$-antenna ring configurations, joint intended-domain non-vacuity witness, Jaccard index, multi-anomaly rank bound, contrast monotonicity, and $M = 1$ projector collapse |
| `Papers/arxiv_2306_14555/Errata.lean` | Sections 2–3 | Compiling counterexamples on genuine carriers for four compiled-TeX discrepancies |
| `Papers/arxiv_2306_14555/` | Sections 1–6 | Umbrella re-export module |

## Formalization Notes

All citations refer to the compiled LaTeX body of `MUSIC_Switching.tex` (`arXiv:2306.14555`). Uncompiled `%`-commented blocks (`lines 503–514` and `lines 945–947`) are ignored. Each discrepancy below has a compiling Lean counterexample on genuine canonical carriers in `Papers/arxiv_2306_14555/Errata.lean` together with a sharp repaired statement.

### 1. Test-vector normalization factors (`\eqref{TestVector}`, lines 314 & 322)

* **Compiled source statement**: Equation `\eqref{TestVector}` prints the receiver test vector as
  `f(r) = (∑_{m=1}^M |E(b_m, r)|^2)^{-1/2} [E(a_1, r), ..., E(a_N, r)]^T` (using the transmitter norm in the prefactor of an $N$-vector) and the transmitter test vector as
  `g(r) = (∑_{n=1}^N |conj E(b_m, r)|^2)^{-1/2} [conj E(b_1, r), ..., conj E(b_M, r)]^T` (summing over $n = 1..N$ with a free transmitter index $m$).
* **Discrepancy**: Whenever $N \neq M$ (or the array norms differ), neither printed vector has Euclidean norm $1$, which breaks the unit-norm property used in the noise-projection identity `‖F_noise(f(r))‖^2 = 1 - ‖⟨U_1, f(r)⟩‖^2`.
* **Counterexample (`Errata.lean`)**: `Papers.arxiv_2306_14555.norm_printedRxTestVec_ne_one` and `Papers.arxiv_2306_14555.norm_printedTxTestVec_ne_one` exhibit a genuine physical lossless background and a disjoint circular array (`N = 2`, `M = 3`, radius `1`) at `r = 0` with `‖printedRxTestVec‖^2 = 2/3 ≠ 1` and `‖printedTxTestVec‖^2 = 3/2 ≠ 1`.
* **Sharp repair (`Defs.lean`, `MusicProjection.lean`)**: `Papers.arxiv_2306_14555.rxTestVec` and `Papers.arxiv_2306_14555.txTestVec` normalize by `‖rxFieldVec‖` and `‖txFieldVec‖`, respectively (`Papers.arxiv_2306_14555.norm_rxTestVec`, `Papers.arxiv_2306_14555.norm_txTestVec`).

### 2. Swapped outer summation indices in Theorem `StructureImaging` (lines 347–348)

* **Compiled source statement**: Theorem `\label{StructureImaging}` prints
  `ℰ_RX(r, a_n) = ∑_{m=1}^M ∑_{p ≠ 0} i^p J_p(k |r - r_★|) e^{i p (θ_n - φ)}` and
  `ℰ_TX(r, b_m) = ∑_{n=1}^N ∑_{q ≠ 0} i^q J_q(k |r - r_★|) e^{i q (ϑ_m - φ)}`.
* **Discrepancy**: The outer summation indices and bounds `(M, θ_n)` and `(N, ϑ_m)` are swapped compared to the proof (`lines 437–461`) and `Remark3` (`line 492`). When `M ≠ N`, the literal `∑_{m=1}^M` formula leaves `n` free and can push `‖J_0(k ρ) + printedE_RX / N‖` strictly above `1`, contradicting `\eqref{ProjectionF}`.
* **Counterexample (`Errata.lean`)**: `Papers.arxiv_2306_14555.norm_besselJ_add_printedBesselErrorRx_div_gt_one` exhibits a genuine physical lossless medium (`k = π`), `N = 2`, `M = 3`, and `r - r_★ = (1, 0)` where `1 < ‖J_0(k ρ) + printedBesselErrorRx / 2‖` for every `n₀ : Fin 2`.
* **Sharp repair (`Defs.lean`, `BesselStructure.lean`)**: `Papers.arxiv_2306_14555.besselErrorRx` sums over `n : Fin N` (`θ n`) and `Papers.arxiv_2306_14555.besselErrorTx` sums over `m : Fin M` (`ϑ m`), yielding the exact lossless identity `Papers.arxiv_2306_14555.norm_noiseProjLeft_farField_sq_eq_bessel` and `O(R⁻¹)` convergence `Papers.arxiv_2306_14555.norm_noiseProjLeft_born_sub_bessel_le`.

### 3. Lossless-medium requirement in `\eqref{ProjectionF}`–`\eqref{ProjectionG}` (proof lines 373–475)

* **Compiled source statement**: Under the standing assumptions of Section 2 (`0 ≤ σ_b`, and in fact `σ_b = 0.2 S/m > 0` in Sections 4–5), the proof of Theorem `StructureImaging` (`lines 373–475`) sets `U_1 U_1^* = |⋯|^2 M [e^{i k (θ_j - θ_{j'}) · r_★}]` and simplifies `|e^{i k θ_n · r}| = 1`, concluding `|F_noise(f(r))|^2 = 1 - |J_0(k ρ) + E_RX / N|^2` (`\eqref{ProjectionF}`).
* **Discrepancy**: When `0 < σ_b`, the wavenumber `k = ω √(μ_b (ε_b + i σ_b / ω))` has `Im(k) > 0` (`BackgroundMedium.wavenumber_im_pos_iff`). Consequently `K K†` and `‖f(r)‖` involve `conj(k)` rather than `k`, `‖e^{i k ⟨θ_n, r⟩}‖ ≠ 1`, and `‖J_0(k ρ) + E_RX / N‖` can exceed `1`, making `1 - ‖J_0(k ρ) + E_RX / N‖^2 < 0` while `‖F_noise(f(r))‖^2 ≥ 0`.
* **Counterexample (`Errata.lean`)**: `Papers.arxiv_2306_14555.lossy_farField_bessel_identity_false` exhibits a genuine physical lossy medium `⟨(2π)⁻¹, 3, 4, 1⟩` (`k = 2 + i`, `Im(k) = 1 > 0`) and a disjoint `N = M = 2` circular array of radius `100` where `1 - ‖J_0(k ρ) + E_RX / 2‖^2 < 0`, refuting `\eqref{ProjectionF}`.
* **Sharp repair (`BesselStructure.lean`)**: `Papers.arxiv_2306_14555.norm_noiseProjLeft_farField_sq_eq_inner` and `Papers.arxiv_2306_14555.norm_noiseProjRight_farField_sq_eq_inner` hold for arbitrary complex `k : ℂ` without losslessness; `Papers.arxiv_2306_14555.norm_noiseProjLeft_farField_sq_eq_bessel` and `Papers.arxiv_2306_14555.norm_noiseProjLeft_born_sub_bessel_le` make the lossless condition `bg.IsLossless` (`σ_b = 0`) explicit.

### 4. High-frequency series limit and `N = 4` grating lobes (`Remark3` & `Corollary`, lines 490–501)

* **Compiled source statement**: `Remark3` (`lines 490–492`) deduces from `lim_{ω → +∞} J_p(k |r - r_★|) = 0` that "by applying extreme frequency `ω → +∞`, we can eliminate `E_RX(r, a_n)` and `E_TX(r, b_m)`"; `lines 492–493` further suggest even uniform circular arrays symmetric about the origin, and `Corollary [Unique Identification]` (`lines 498–501`) asserts unique identification whenever an antenna arrangement satisfies the condition in `Remark3`.
* **Discrepancy**: While each fixed mode `p` and any finite truncation `|p| ≤ P` vanish as `ω → +∞`, the infinite sum `E_RX` does not converge to `0` for fixed finite arrays along directions where `⟨θ_n, r - r_★⟩ = 0` (the series is not uniformly summable in `ω`). Moreover, uniform even origin-symmetric circularity with `N = 4` satisfies `Remark3` yet permits off-center far-field grating peaks at `r_★ + (2π / k, 0)`, violating global `Corollary [Unique Identification]`.
* **Counterexamples (`Errata.lean`)**: `Papers.arxiv_2306_14555.tendsto_besselErrorRx_antipodal_two_highFreq` proves `besselErrorRx (k(ω)) θ 1 (π / 2) → 2 ≠ 0` as `ω → +∞` on lossless physical media for `N = 2` antipodal antennas; `Papers.arxiv_2306_14555.farField_spurious_peak_of_four_gon` constructs an off-center zero of `noiseProjLeft` for `N = 4`.
* **Sharp repair (`AntennaOptimization.lean`)**: `Papers.arxiv_2306_14555.tendsto_besselErrorRx_trunc_highFreq` proves high-frequency decay for every finite truncation `|p| ≤ P`; `Papers.arxiv_2306_14555.tendsto_besselErrorRx_div_uniformCircle_uniform` proves `E_RX / N → 0` as `N → ∞`; `Papers.arxiv_2306_14555.farField_unique_peak_of_large_uniformCircle` proves bounded-ROI uniqueness for large `(N, M)`; and `Papers.arxiv_2306_14555.farField_unique_peak_of_eight_gon` / `Papers.arxiv_2306_14555.exists_large_radius_born_musicIndicator_of_eight_gon` prove unconditional global `ℝ²` unique peak identification for `N = 8` (`A_★`, `B_★`).

### Minor typographical notes

* `line 360`: `f(r)` prints `1 / √M` and `e^{i k θ_M · r}` instead of `1 / √N` and `e^{i k θ_N · r}` (line 382 uses `1 / √N` and `N`).
* `line 458`: `1 - 2 C N - C^2 N^2` has a sign typo for `1 - 2 C N + C^2 N^2` (followed immediately by the correct factorization `(1 - C N)^2 = 0`).
* `line 473`: writes `|G_noise(f(r))|^2` instead of `|G_noise(g(r))|^2`.
* `line 524–528`: `\mathcal{J}` is introduced for finite sets, while `N_1, N_2` are written as normalized real-valued functions on `Ω` (modeled in `Examples.lean` via thresholded discrete level sets `thresholdLevelSet`).
* `line 797`: prints `A_j ∪ A_5` instead of `A_j ∪ B_5`.
