# Unfolding for Joint Channel Estimation and Symbol Detection in MIMO Communication Systems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.08917v2` (Swati Bhattacharya, K. V. S. Hari, and Yonina C. Eldar).

## Formalization Notes

All citations below refer to the compiled LaTeX source `doubleColumn_finalJournal_ver1.tex` of `arXiv:2308.08917v2` (Swati Bhattacharya, K. V. S. Hari, and Yonina C. Eldar, *Unfolding for Joint Channel Estimation and Symbol Detection in MIMO Communication Systems*).

### 1. Box Projection Radius ($\sqrt{\beta}$ vs. $\sqrt{\beta} - 1$) for the QAM Convex Hull $\mathcal{C}$

- **Source location**: Section I notation paragraph (line 149), Algorithm 1 Step 1 (line 244), Eq. (15) (line 315), Algorithm 2 Step 2 (line 357), and Section V-A (line 457).
- **Note**: For a rectangular $\beta$-QAM constellation $\mathbb{S}_\beta$ ($\beta = m^2$) with real and imaginary parts in $\{-\sqrt{\beta} + 1, -\sqrt{\beta} + 3, \dots, \sqrt{\beta} - 1\}$, Eq. (3) (`\label{eq: constraint_set_C}`, lines 190–195) defines the convex hull $\mathcal{C}$ of $\mathbb{S}_\beta$ as the entrywise $\ell_\infty$ box of radius $\sqrt{\beta} - 1$. However, line 149 defines $\mathcal{P}_{\infty, \sqrt{\beta}}(\mathbf{X})$ as the element-wise projection onto the $\ell_\infty$ ball of radius $\sqrt{\beta}$, and Algorithm 1 Step 1, Eq. (15), Algorithm 2 Step 2, and line 457 invoke $\mathcal{P}_{\infty, \sqrt{\beta}}$ as the projection onto $\mathcal{C}$. For $4$-QAM ($\beta = 4$), $\sqrt{\beta} - 1 = 1 < 2 = \sqrt{\beta}$, so $\mathcal{P}_{\infty, \sqrt{\beta}}$ maps points with coordinates in $(1, 2]$ outside $\mathcal{C}$.
- **Formalization & counterexample**:
  - `Papers.arxiv_2308_08917.jedAmStep1Paper_erratum_witness` (`Papers/arxiv_2308_08917/DetectionAndJEDAM.lean`) constructs a $1 \times 1$ $4$-QAM instance ($H = [1]$, $Y_d = [2]$) where $\mathcal{P}_{\infty, \sqrt{4}}(H^\dagger Y_d) = [2] \notin \mathcal{C}$, whereas the repaired convex-hull projection `Papers.arxiv_2308_08917.qamProj` of radius $\sqrt{\beta} - 1 = m - 1$ outputs $[1] \in \mathcal{C}$.
  - `Papers.arxiv_2308_08917.isMinOn_frobenius_qamProj_iff` (`Papers/arxiv_2308_08917/SystemModel.lean`) and `Papers.arxiv_2308_08917.isMinOn_jedAdmmStep2_iff` (`Papers/arxiv_2308_08917/JEDADMM.lean`) prove that `qamProj` is the unique global Frobenius projection onto $\mathcal{C}$.

### 2. Unprojected Complex Trace in the Unscaled JED Augmented Lagrangian Eq. (10)

- **Source location**: Section IV-A, Eq. (10) (`\label{eq: lagrangian_notscaledADMM}`, lines 281–286).
- **Note**: Eq. (10) writes the Lagrangian multiplier inner product over $\mathbb{C}^{K \times T_d}$ as $\mathrm{tr}(\mathbf{\Lambda}'^*(\mathbf{X}_d - \mathbf{Z}_d))$ without taking the real part $\mathrm{Re}(\cdot)$. For general complex matrices, $\mathrm{tr}(\mathbf{\Lambda}'^*(\mathbf{X}_d - \mathbf{Z}_d))$ has a nonzero imaginary part, whereas completing the square with $\mathbf{\Lambda} = \mathbf{\Lambda}' / \rho$ yields the real-valued scaled augmented Lagrangian Eq. (11) (`\label{eq: lagrangian_ADMM}`, lines 289–294) only when $\mathrm{Re}\,\mathrm{tr}(\mathbf{\Lambda}'^*(\mathbf{X}_d - \mathbf{Z}_d))$ is taken.
- **Formalization & counterexample**:
  - `Papers.arxiv_2308_08917.jedUnscaledLagrangianRaw_erratum_witness` (`Papers/arxiv_2308_08917/JEDADMM.lean`) exhibits a $1 \times 1$ instance ($\mathbf{\Lambda}' = [1]$, $\mathbf{X}_d = [i]$, $\mathbf{Z}_d = [0]$) on which `Papers.arxiv_2308_08917.jedUnscaledLagrangianRaw` has imaginary part $1 \ne 0$.
  - `Papers.arxiv_2308_08917.jedUnscaledLagrangian_eq_scaled` (`Papers/arxiv_2308_08917/JEDADMM.lean`) proves that taking $\mathrm{Re}\,\mathrm{tr}(\mathbf{\Lambda}'^*(\mathbf{X}_d - \mathbf{Z}_d))$ in `Papers.arxiv_2308_08917.jedUnscaledLagrangian` yields exact identity with Eq. (11).

### 3. Unboundedness of Direct Dual Minimization in Eq. (16)

- **Source location**: Section IV-A, Eq. (16) (lines 317–320).
- **Note**: Eq. (16) specifies that $\tilde{\mathbf{\Lambda}}^{(l)}$ solves $\arg\min_{\mathbf{\Lambda} \in \mathbb{C}^{K \times T_d}} \mathcal{L}_\rho(\tilde{\mathbf{X}}_d^{(l)}, \tilde{\mathbf{Z}}_d^{(l)}, \mathbf{\Lambda}, \tilde{\mathbf{H}}^{(l-1)})$. Expanding Eq. (11) shows that $\mathcal{L}_\rho$ depends affinely on $\mathbf{\Lambda}$ through $\rho\,\mathrm{Re}\,\mathrm{tr}(\mathbf{\Lambda}^*(\mathbf{X}_d - \mathbf{Z}_d))$, so minimizing $\mathcal{L}_\rho$ over $\mathbf{\Lambda}$ is unbounded below whenever $\mathbf{X}_d \ne \mathbf{Z}_d$. The update Eq. (17) (line 323) is instead the standard scaled ADMM dual ascent step (equivalently the unique global maximizer of the proximal dual objective $\tilde{\mathcal{L}}_\rho(\mathbf{X}_d, \mathbf{Z}_d, \rho\mathbf{\Lambda}, \mathbf{H}) - \frac{\rho}{2}\|\mathbf{\Lambda} - \tilde{\mathbf{\Lambda}}^{(l-1)}\|_F^2$).
- **Formalization & counterexample**:
  - `Papers.arxiv_2308_08917.jedScaledLagrangian_dual_unbounded` (`Papers/arxiv_2308_08917/JEDADMM.lean`) proves that for every $\rho > 0$ and every $\mathbf{X}_d \ne \mathbf{Z}_d$, the map $\mathbf{\Lambda} \mapsto \mathcal{L}_\rho(\mathbf{X}_d, \mathbf{Z}_d, \mathbf{\Lambda}, \mathbf{H})$ admits no global lower bound on $\mathbb{C}^{K \times T_d}$.
  - `Papers.arxiv_2308_08917.isMax_jedAdmmStep3_proxDual` (`Papers/arxiv_2308_08917/JEDADMM.lean`) proves that Eq. (17) is the unique global maximizer of the proximal dual ascent objective.

### 4. FLOPS Count Arithmetic Discrepancies in Section IV-B and Table III

- **Source location**: Section IV-B (lines 376 and 397), Table III (`\label{tab:detailed_FLOPScount_withmmsezf}`, lines 377–396), and Section VI-B Experiment 2 (line 600).
- **Note**:
  1. In Table III, the per-iteration channel-update cells (Step 4 for JED-ADMM and Step 2 for JED-AM) list $NK(T_t + T_d) + K^2(T_t + T_d) + K^2 N$, omitting the $+ K^3$ cost of inverting the $K \times K$ matrix.
  2. For $(N, K, T_d, T_t) = (16, 16, 512, 16)$ and $L = 1$, the printed total formulas in Table III evaluate to $561152$ for JED-ADMM and $430080$ for JED-AM (and $5611520$ vs. $21504000$ for $L = 10$ vs. $L = 50$), whereas lines 376 and 600 state $557056$ and $425984$ (differing by $K^3 = 16^3 = 4096$).
  3. For $(N, K, T_d, T_t) = (64, 80, 512, 80)$ and $L = 1$, the printed total formula for JED-ADMM evaluates to $15892480$, differing from both the sum of the printed per-step entries ($14131200$) and the value $14315520$ stated in line 397.
- **Formalization & counterexample**:
  - `Papers.arxiv_2308_08917.jedTableII_errata_witness` and `Papers.arxiv_2308_08917.jedFlops_example_16` (`Papers/arxiv_2308_08917/JEDADMM.lean`) formally verify these exact integer evaluations and discrepancies.

### 5. Factor-of-$2$ Scaling and Notation in the Real-Valued Reformulation (Section V-A)

- **Source location**: Section V-A, Eq. (21) (`\label{eq: real_lagrangian_ADMM}`, lines 433–438), line 457, and Algorithm 3 Step 4 (line 500).
- **Note**:
  1. Under the realification map $\overline{\mathbf{H}} = \begin{bmatrix} \mathrm{Re}(\mathbf{H}) & -\mathrm{Im}(\mathbf{H}) \\ \mathrm{Im}(\mathbf{H}) & \mathrm{Re}(\mathbf{H}) \end{bmatrix}$ (lines 415–418), $\|\overline{\mathbf{H}}\|_F^2 = 2\|\mathbf{H}\|_F^2$, whereas $\|\overline{\mathbf{X}}\|_F^2 = \|\mathbf{X}\|_F^2$. Retaining the unadjusted coefficient $\frac{\sigma_v^2}{\sigma_h^2}$ on $\|\overline{\mathbf{H}}\|_F^2$ in Eq. (21) doubles the channel penalty relative to Eq. (11); halving the coefficient to $\frac{\sigma_v^2}{2\sigma_h^2}$ restores exact equality.
  2. Line 457 states that setting $\rho_l = \frac{\sigma_v^2}{\sigma_h^2}$, $\gamma_l = \frac{\sigma_v^2}{\sigma_h^2}$, $\alpha_l = 1$, and replacing $\tanh$ with $\mathcal{P}_{\infty, \sqrt{\beta}}$ recovers Algorithm 2. Because Algorithm 2 Step 1 uses $\frac{\rho}{2}\mathbf{I}$ while Algorithm 3 Step 1 uses $\rho_l \mathbf{I}$, matching Algorithm 2 with penalty $\rho$ requires $\rho_l = \rho / 2$ (alongside the convex-hull radius $\sqrt{\beta} - 1$). Moreover, optimizing $\overline{\mathbf{H}}$ freely over $\mathbb{R}^{2N \times 2K}$ in Algorithm 3 initialization and Step 4 allows $4NK$ real degrees of freedom rather than the $2NK$-dimensional complex-realified subspace.
  3. In Algorithm 3 Step 4 (line 500), two of the three occurrences of $\tilde{\overline{\mathbf{X}}}_d^{(l)}$ omit the tilde ($\overline{\mathbf{X}}_d^{(l)}$), whereas line 455 and Fig. 3 feed the current-layer output $\tilde{\overline{\mathbf{X}}}_d^{(l)}$ of Step 1 into Step 4.
- **Formalization & counterexample**:
  - `Papers.arxiv_2308_08917.realJedScaledLagrangian_erratum_witness` and `Papers.arxiv_2308_08917.realJedScaledLagrangianRepaired_eq` (`Papers/arxiv_2308_08917/UnfoldedADMM.lean`) witness the doubling of the channel penalty and verify the repaired coefficient $\frac{\sigma_v^2}{2\sigma_h^2}$.
  - `Papers.arxiv_2308_08917.jedUAdmm_penalty_factor_two_erratum_witness`, `Papers.arxiv_2308_08917.jedUAdmmInit_not_realify_witness`, and `Papers.arxiv_2308_08917.jedUAdmm_boxClamp_iterate_eq_jedAdmm` (`Papers/arxiv_2308_08917/UnfoldedADMM.lean`) witness the $\rho_l = \rho$ discrepancy and subspace escape while proving exact multi-iteration equivalence under $\rho_l = \rho / 2$, $\alpha_l = 1$, box clamping of radius $\sqrt{\beta} - 1$, and complex-projected channel updates.

### 6. Dimension Index ($K$ vs. $N$) in the Receiver Correlation Matrix $\mathbf{R}_r$ (Eq. (22))

- **Source location**: Section VI-A, Eq. (22) (`\label{eq: corrAntMat}`, lines 527–534).
- **Note**: For $\mathbf{H} \in \mathbb{C}^{N \times K}$ with $N$ BS receive antennas and $K$ single-antenna users, the Kronecker correlation model $\mathbf{H} = \mathbf{R}_r^{1/2} \mathbf{H}_w \mathbf{R}_t^{1/2}$ with $\mathbf{R}_t = \mathbf{I}_K$ requires $\mathbf{R}_r \in \mathbb{C}^{N \times N}$ (corner exponents $\rho_c^{N-1}$). Eq. (22) prints corner exponents $\rho_c^{K-1}$, which agrees with $N \times N$ when $N = K$ and is dimensionally incompatible with $\mathbf{H} \in \mathbb{C}^{N \times K}$ whenever $N \ne K$ (e.g., $32 \times 16$ in Section VI-B Experiment 5, lines 693–712).
- **Formalization**: `Papers.arxiv_2308_08917.rxCorrelationMatrix` (`Papers/arxiv_2308_08917/ChannelAndMetrics.lean`) defines $\mathbf{R}_r$ as the dimensionally consistent $N \times N$ Kac–Murdock–Szegő matrix `Matrix.kacMurdockSzego N (ρ_c : ℂ)`, coinciding verbatim with Eq. (22) when $N = K$ and satisfying $\mathrm{tr}(\mathbf{R}_r) = N$ (`trace_rxCorrelationMatrix`) and $\mathbb{E}[\|\mathbf{H}\mathbf{X}_d\|_F^2] = N \sigma_h^2 \|\mathbf{X}_d\|_F^2$ (`integral_correlatedChannel_mul_norm_sq`).

## Source & Attribution

- **Title**: *Unfolding for Joint Channel Estimation and Symbol Detection in MIMO Communication Systems*
- **Author(s)**: Swati Bhattacharya, K. V. S. Hari, Yonina C. Eldar
- **Copyright**: Copyright © 2023 Swati Bhattacharya, K. V. S. Hari, Yonina C. Eldar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08917 (`arXiv:2308.08917v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**: Covers all mathematical definitions, optimization formulations, algorithm iterations, subproblem global optimality theorems, complex-to-real unfolding equivalences, parameter-count bijections, FLOPS complexity formulas, orthogonal pilot identities, Kronecker correlated Rayleigh channel second moments, the receive SNR formula $\mathrm{SNR} = E_s / \sigma_v^2$, and $4$-QAM Bit Error Rate (BER) properties across Sections I–VI-A and Section VI-B Experiment 2 of `arXiv:2308.08917v2`.
- **Empirical simulation plots**: The Monte Carlo simulation BER curves plotted in Section VI-B (Experiments 1 and 3–9, generated via PyTorch/Adam over finite random trials) are empirical numerical plots rather than mathematical theorems and are not formalized as theorem statements.
- **Discrepancies**: Minor formula, projection-radius, dual-minimization, FLOPS-arithmetic, and dimension-indexing discrepancies in the preprint are documented with compiling counterexample witnesses and adjusted formulations in `## Formalization Notes`.

## Module Map

| File | Namespace / Declarations | Paper Correspondence |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_08917/`](Papers/arxiv_2308_08917/) | Root export module for `Papers.arxiv_2308_08917` | Umbrella export |
| [`Defs.lean`](Papers/arxiv_2308_08917/Defs.lean) | `pamLevel`, `qamAxis`, `qamConstellation`, `qamMatrixSet`, `qamAvgEnergy`, `qamConvexHull`, `qamProj`, `pamHardSlice`, `qamHardSlice`, `UplinkObservation`, `UplinkRealization`, `adminObjective`, `adminAugLagrangian`, `jedObjective`, `jedUnscaledLagrangian`, `jedScaledLagrangian`, `JedAmState`, `JedAdmmState`, `UnfoldedLayerWeights`, `UnfoldedNetworkWeights`, `RealJedState` | Sections I–V definitions, Tables I–II, Eqs. (1)–(3), (6)–(8), (10)–(11) |
| [`SystemModel.lean`](Papers/arxiv_2308_08917/SystemModel.lean) | `UplinkRealization.fullRx_eq`, `card_qamConstellation`, `qamConstellation_four`, `qamAvgEnergy_eq`, `qamAvgEnergy_four`, `convexHull_qamConstellation_eq`, `isMinOn_frobenius_qamProj_iff`, `qamHardSlice_mem`, `isMinOn_frobenius_qamHardSlice`, `admin_eq_split`, `admin_admmAugLagrangian_eq` | Section II (Eq. (1)) & Section III-A (Eqs. (2)–(6)) |
| [`DetectionAndJEDAM.lean`](Papers/arxiv_2308_08917/DetectionAndJEDAM.lean) | `jed_discrete_relaxation_le`, `jed_relaxation_tight_of_mem`, `jedAmInit`, `jedAmStep1`, `jedAmStep2`, `jedAmIterate`, `jedAmDetect`, `isLeast_jedAmInit`, `pinv_mul_isLeastSquaresSol_col`, `isLeast_frobenius_pinv_mul`, `isLeast_jedAmStep2`, `jedAmStep1Paper_erratum_witness` | Section III-B, Eqs. (7)–(8), Algorithm 1 (`JED-AM`) |
| [`JEDADMM.lean`](Papers/arxiv_2308_08917/JEDADMM.lean) | `jed_eq_split`, `jedUnscaledLagrangian_eq_scaled`, `jedScaledLagrangian_admm_bridge`, `jedAdmmInit`, `jedAdmmStep1`–`jedAdmmStep4`, `jedAdmmIterate`, `jedAdmmDetect`, `isLeast_jedAdmmStep1`, `isMinOn_jedAdmmStep2_iff`, `jedScaledLagrangian_dual_unbounded`, `isMax_jedAdmmStep3_proxDual`, `isLeast_jedAdmmStep4`, `jedInitFlops`, `jedAdmmIterFlopsPaperTotal`, `jedAmIterFlopsPaperTotal`, `jedTableII_errata_witness` | Section IV-A & IV-B, Eqs. (9)–(19), Algorithm 2 (`JED-ADMM`), Table III |
| [`UnfoldedADMM.lean`](Papers/arxiv_2308_08917/UnfoldedADMM.lean) | `UplinkRealization.fullRx_realStack_eq`, `realJedScaledLagrangian`, `realJedScaledLagrangianRepaired`, `jedUAdmmInit`, `jedUAdmmStep1`–`jedUAdmmStep4`, `jedUAdmmLayer`, `jedUAdmmForward`, `jedUAdmmDetect`, `unstackComplex`, `jedUAdmm_boxClamp_iterate_eq_jedAdmm`, `jedUAdmmLoss`, `SharedUnfoldedWeights`, `sharedUnfoldedWeightsEquiv`, `unfoldedNetworkWeightsEquiv`, `jedUAdmm_param_counts_ten` | Section V-A, Eqs. (20)–(21), Algorithm 3 (`JED-U-ADMM`), Fig. 3, Section VI-B Exp. 2 |
| [`ChannelAndMetrics.lean`](Papers/arxiv_2308_08917/ChannelAndMetrics.lean) | `dftPilotMatrix`, `oneHotPilotMatrix`, `orthogonal_pilot_mmse_init`, `rxCorrelationMatrix`, `rxCorrelationSqrt`, `kroneckerChannel`, `iidComplexGaussianMatrixMeasure`, `correlatedChannelMeasure`, `uniformQamMatrixMeasure`, `mimoDataSnr`, `snr_eq_qamAvgEnergy_div_noiseVar`, `snr_four_qam_iid_eq`, `qpskBits`, `qpskBer`, `bijOn_qpskBits_qamConstellation_four`, `qpskBer_qamHardSlice_eq_zero_iff` | Section II & Section VI-A, Eqs. (22)–(23) |

### Reusable `PaperLib` Modules

- `PaperLib/LinearAlgebra/Matrix/KacMurdockSzego.lean` (`Matrix.kacMurdockSzego`, `Matrix.kmsLowerBidiag_mul_kacMurdockSzego_mul_transpose`, `Matrix.posDef_kacMurdockSzego`, `Matrix.posSemidef_kacMurdockSzego_of_abs_le_one`): algebraic LDL congruence and positive definiteness of finite Kac–Murdock–Szegő matrices.
- `PaperLib/NumericalAnalysis/LinearAlgebra/MatrixLeastSquares.lean` (`Matrix.realStack`, `Matrix.frobeniusRidgeObj`, `Matrix.frobeniusRidgeSol`, `Matrix.isLeast_frobeniusRidgeObj`, `Matrix.frobeniusTwoBlockRightRidgeObj`, `Matrix.frobeniusTwoBlockRightRidgeSol`, `Matrix.isLeast_frobeniusTwoBlockRightRidgeObj`, `Matrix.complexBoxClamp`, `Matrix.isMinOn_frobenius_complexBoxClamp_iff`): matrix-valued Frobenius Tikhonov regularization, complex-to-real vertical matrix stacking, and entrywise complex box projections.
