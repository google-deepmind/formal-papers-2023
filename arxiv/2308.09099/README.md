# Thouless--Anderson--Palmer Equations for the Multi-Species Sherrington--Kirkpatrick Model

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Qiang Wu, *"Thouless-Anderson-Palmer equations for the Multi-species
Sherrington-Kirkpatrick model"* (`arXiv:2308.09099v1`).

## Formalization Notes

This document records mathematical statement discrepancies, regularity hypotheses, and minor
typographical notes observed while formalizing Qiang Wu, *"Thouless-Anderson-Palmer equations for
the Multi-species Sherrington-Kirkpatrick model"* (`arXiv:2308.09099v1`, `main.tex`) in Lean 4
under standard Lean axioms.

### 1. Omitted Nonnegativity Hypothesis $0 \le \gamma$ in Theorem 1.1 (`main.tex:97-106`)

- **Source location**: `main.tex:97-106` (Theorem 1.1, citing Dey--Wu [DW21a, Theorem 1.7]).
- **Literal source statement**: For $\beta < \beta_0 := \beta_c / \sqrt{4\alpha}$ and
  $2\gamma < \beta_c^2 - 4\alpha \beta^2$,
  $$\nu\!\bigl(\exp(\gamma N \mathcal{P}(\mathbf{R}_{12} - \mathbf{q}))\bigr) \le
    \det\!\bigl(I - (2\gamma + 4\alpha \beta^2)\mathcal{V}\bigr)^{-1/2},$$
  where $\mathcal{P}(\mathbf{x}) = \mathbf{x}^\top \Lambda^{1/2} \mathcal{V} \Lambda^{1/2}
  \mathbf{x}$ and $\mathcal{V} = |\Lambda^{1/2} \Delta^2 \Lambda^{1/2}|$.
- **Note**: The condition $0 \le \gamma$ (present in Dey--Wu [DW21a, Theorem 1.7]) is omitted in
  `main.tex:98`. Because $\mathcal{P}(\mathbf{R}_{12} - \mathbf{q}) \ge 0$ and $\exp(\cdot) > 0$,
  for $\gamma \to -\infty$ the determinant bound $\det(I - (2\gamma + 4\alpha \beta^2)
  \mathcal{V})^{-1/2}$ tends to $0$, whereas whenever two spin configurations with zero species
  overlap exist (e.g. $N = 4$, $m = 2$, $h = 0$ where $\mathbf{q} = \mathbf{0}$), the quenched Gibbs
  expectation is bounded below by the probability of $\{\mathbf{R}_{12} = \mathbf{0}\}$ where
  $\exp(\gamma N \mathcal{P}(\mathbf{0})) = 1$.
- **Formalized counterexamples (standard Lean axioms)**:
  - `Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_counterexample`
    (`Papers/arxiv_2308_09099/OverlapConcentration.lean`): provides a counterexample to the literal
    inequality at $\beta = 0$, $h = 0$, $\gamma = -20$ for $N = 4$, $m = 2$, $\Delta^2 = I_2$,
    $\lambda = (1/2, 1/2)$.
  - `Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_positive_beta`
    (`Papers/arxiv_2308_09099/TapEquations.lean`): provides a counterexample to the literal
    inequality at strictly positive inverse temperature $0 < \beta = 1 / 200 < \beta_0$ under a
    genuine product-Gaussian disorder law (`IsMskDisorder`) at $h = 0$, $\gamma = -500$.
- **Formalization**: Restoring $0 \le \gamma$ yields the sharp exponential overlap concentration
  inequality proved under standard Lean axioms in
  `Papers.arxiv_2308_09099.thm1_overlap_concentration` and
  `Papers.arxiv_2308_09099.thm1_overlap_concentration_of_eq`
  (`Papers/arxiv_2308_09099/Theorem17Moments.lean`). All downstream applications in Section 2 of
  `main.tex` evaluate Theorem 1.1 only at positive parameters $\gamma > 0$, so Theorem 1.2,
  Theorem 2.1, Corollary 2.2, and Corollary 2.3 are unaffected.

### 2. Species-Proportion Convention $\lambda_{s, N}$ vs. $\lambda_s$ (`main.tex:50-53, 111-117, 470-495`)

- **Source location**: `main.tex:50-53`, `main.tex:111-117` (Theorem 1.2), and
  `main.tex:470-495`.
- **Formalization note**: In `main.tex:50-53`, the empirical species ratios
  $\lambda_{s, N} = |I_s| / N$ satisfy $\lim_{N \to \infty} \lambda_{s, N} = \lambda_s \in (0, 1)$
  and the text writes $\lambda_s$ in place of $\lambda_{s, N}$ for convenience. Deleting a single
  spin in the Section 2.2 cavity step (`main.tex:403-426`) shifts the $(N - 1)$-spin empirical
  species weights by $|\lambda_{t, N-1}^{(-i)} - \lambda_{t, N}| \le 1 / N$.
- **Lean formalization**:
  - `Papers.arxiv_2308_09099.thm_main_tap_equations` and
    `Papers.arxiv_2308_09099.thm_main_tap_equations_symm` prove Theorem 1.2 under exact species
    proportions $\lambda_{t, N} = \lambda_t$, handling the $O(1 / N)$ cavity species-weight shift
    explicitly via `lamN_cavity_sub_le`, `sum_abs_mskFixedPoint_cavity_sub_le`, and
    `abs_onsager_coeff_cavity_sub_le`.
  - `Papers.arxiv_2308_09099.thm_main_tap_equations_of_approx` proves the more general $O(1 / N)$
    approximation version $|\lambda_{t, N} - \lambda_t| \le C_{\mathrm{lam}} / N$ with an $N$- and
    $h$-independent constant $C$.

### 3. Regularity and Domain Hypotheses in Lemma 2.4 (`main.tex:292-298`)

- **Source location**: `main.tex:292-298` (Lemma 2.4, citing Talagrand [Tal11b, Lemma 1.3.1]).
- **Formalization note**: The source states Talagrand's Gaussian smart-path differentiation formula
  for $F \in C^\infty(\mathbb{R}^{|I|})$ and $r \in [0, 1]$ without explicitly listing a growth
  bound for integrability and Gaussian integration by parts. In
  `Papers.arxiv_2308_09099.lem_derivative_smart_path`, the formalization relaxes $C^\infty$ to
  $C^2$, restricts differentiation to the open interval $r \in (0, 1)$ (where $\sqrt{r}$ and
  $\sqrt{1 - r}$ are smooth), and explicitly assumes the standard polynomial-growth hypothesis
  (`hF_poly`) on $F$, its first derivative, and its second derivative. In the proof of Theorem 2.1,
  smooth compactly supported truncation (`SmoothTruncation.lean`) reduces general test functions
  satisfying eq. (7) to compactly supported (hence polynomially bounded) functions.

### 4. Minor Typographical Notes in Displays

- **Summation index typos**:
  - `main.tex:187` (Theorem 2.1, eq. (8)), `main.tex:202` (Corollary 2.2),
    `main.tex:226`, `main.tex:341`, `main.tex:347`, `main.tex:364`, and `main.tex:380-381`: writes
    $\bar{\sigma}_i$ (or $\sigma_i$) inside sums indexed by $j \le N$ or $j \in I_t$ where
    $\bar{\sigma}_j$ (or $\sigma_j$) is intended (`main.tex:209, 224, 313`).
  - `main.tex:481`: writes $\sum_{i \in I_t, j \ne i}$ where $\sum_{j \in I_t, j \ne i}$ is
    intended (`main.tex:114, 477, 489`).
- **Omitted outer exponent $^{2k}$ on intermediate centered moments**:
  - `main.tex:202-203` (second display of Corollary 2.2), `main.tex:226-227`, `main.tex:265`
    (eq. (14)), and `main.tex:269`: omit the outer exponent $^{2k}$ on centered random variables
    whose $(2k)$-th moments are bounded by $C / N^k$ (consistent with the $(2k)$-th moment bounds
    used on `main.tex:233, 271, 285`). Formalized with the intended $(2k)$-th moment exponent in
    `Papers.arxiv_2308_09099.cor1_weighted_exp_concentration` and
    `Papers.arxiv_2308_09099.cor2_tanh_concentration`.
- **Intermediate Onsager prefactor in proof of Corollary 2.3 (`main.tex:282`)**:
  - `main.tex:282` writes $\beta^2 (\Delta^2 \Lambda (\mathbf{1} - \mathbf{q}))_s$ in the
    intermediate display where $\beta (\Delta^2 \Lambda (\mathbf{1} - \mathbf{q}))_s$ is intended,
    matching Corollary 2.2 (`main.tex:203, 231`) and the statement of Corollary 2.3
    (`main.tex:246, 277`).
- **Illustrative Jacobian matrix in proof of Lemma 2.5 (`main.tex:440-444`)**:
  - `main.tex:440-444` writes $+\partial f_t / \partial q_r$ off the diagonal (for $-\partial f_t /
    \partial q_r$ from rearranging $q'_t = \partial_\beta f_t + \sum_r (\partial_{q_r} f_t) q'_r$ on
    `main.tex:435`) and $1 - \partial f_1 / \partial q_m$ in the $(m, m)$ entry (for
    $1 - \partial f_m / \partial q_m$). In Lean, Lemma 2.5 is proved directly via Banach contraction
    in the $\Lambda$-weighted Euclidean norm (`norm_fixedPoint_sub_cavity_le`,
    `sum_abs_mskFixedPoint_cavity_sub_le`).
- **Intermediate displays in Section 2.2 (`main.tex:477, 490`)**:
  - `main.tex:477` omits the factor $\langle \sigma_i \rangle$ on $\beta_-^2 (\Delta^2 \Lambda
    (\mathbf{1} - \mathbf{q}_{s-}))_s$ (which equals $\langle \mathrm{Av}\, \varepsilon_s
    \tilde{\mathcal{E}}_s \rangle_{s-} / \langle \mathrm{Av}\, \tilde{\mathcal{E}}_s \rangle_{s-} =
    \langle \sigma_i \rangle$ by `main.tex:246, 410`, and is restored on `main.tex:481`).
  - `main.tex:490` omits $+ h$ inside the second $\tanh(\cdots)$, whereas `main.tex:473` (eq. (19))
    includes $+ h$.

## Source & Attribution

- **Title**: *Thouless-Anderson-Palmer equations for the Multi-species Sherrington-Kirkpatrick model*
- **Author(s)**: Qiang Wu
- **Copyright**: Copyright © 2023 Qiang Wu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09099 (`arXiv:2308.09099v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview and Scope

Every definition, lemma, corollary, example, and theorem in `arXiv:2308.09099v1` is formalized and
proved under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`, with zero custom
axioms and zero megatheorems):

1. **Multi-species Sherrington--Kirkpatrick (MSK) model and high-temperature fixed point**
   (`main.tex:35-93`, `403-416`): Finite-volume configuration space `Fin N → Bool`, MSK Hamiltonian
   $H_N(\boldsymbol{\sigma})$, partition function $Z_N(\beta, h)$, free energy $F_N(\beta, h)$,
   Gibbs expectation $\langle \cdot \rangle$, species-wise overlaps $R_{12}^{(s)}$, critical
   temperatures $\beta_c = \rho(\Delta^2 \Lambda)^{-1/2}$ and $\beta_0 = \beta_c / \sqrt{4\alpha}$
   (covering both positive semidefinite $\alpha = 1$ and indefinite $\alpha = 2$ variance profiles
   $\Delta^2$), existence and uniqueness of the overlap fixed-point vector $\mathbf{q} \in [0, 1]^m$
   for $0 \le \beta < \beta_0$, and the single-spin cavity identity.
2. **High-temperature exponential overlap concentration** (`main.tex:97-106`, Theorem 1.1): Complete
   Gaussian interpolation and spectral determinant proof of Dey--Wu's exponential overlap
   concentration inequality $\nu(\exp(\gamma N \mathcal{P}(\mathbf{R}_{12} - \mathbf{q}))) \le
   \det(I - (2\gamma + 4\alpha \beta^2)\mathcal{V})^{-1/2}$ for $0 \le \beta < \beta_0$ and
   $0 \le \gamma$ with $2\gamma < \beta_c^2 - 4\alpha \beta^2$, together with uniform $(2p)$-th
   centered overlap moment bounds $O(N^{-p})$. As documented in
   [Formalization Notes](#formalization-notes), the literal statement in `main.tex:97-106` omits
   $0 \le \gamma$; we formalize both positive-temperature Gaussian-disorder counterexamples for
   $\gamma < 0$ (`Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_positive_beta`,
   `Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_counterexample`) and the sharp repaired
   theorem for $0 \le \gamma$ (`Papers.arxiv_2308_09099.thm1_overlap_concentration`,
   `Papers.arxiv_2308_09099.thm1_overlap_concentration_of_eq`).
3. **Gaussian smart-path interpolation and key centered cavity concentration**
   (`main.tex:180-190, 292-399`, Lemma 2.4 and Theorem 2.1): Multivariate Gaussian integration by
   parts, Talagrand's smart-path covariance interpolation derivative formula, iterated $p$-th
   derivative expansion, replica-symmetry vanishing of derivatives of order $p < 2k$ at $r = 0$,
   smooth compactly supported cutoff approximation removing polynomial-growth restrictions on
   $U \in C^\infty(\mathbb{R})$, and uniform $C / N^k$ bounds with constants independent of both
   system size $N$ and external field $h$.
4. **Exponential, spin-averaged ratio, and Onsager reaction corollaries** (`main.tex:195-286`,
   Corollaries 2.2 and 2.3): $(2k)$-th moment concentration for exponential cavity observables,
   spin-averaged cavity magnetizations, and the species-weighted Onsager reaction identity, proved
   uniformly across empirical species weights and cavity-shifted inverse temperatures
   $\beta_- = \beta \sqrt{(N - 1) / N}$.
5. **Fixed-point cavity perturbation and main TAP equations** (`main.tex:111-173, 401-496`,
   Lemma 2.5, Theorem 1.2, and Examples 1.3--1.4): $O(1 / N)$ Lipschitz stability of the fixed-point
   vector $\mathbf{q}$ and Onsager coefficient under both temperature shift $\beta \mapsto \beta_-$
   and empirical species-weight shift $\lambda_N \mapsto \lambda_{N-1}^{(-i)}$, the $(2k)$-th moment
   TAP equations for general (convex and non-convex) MSK models, specializations to decoupled
   single-species copies and the indefinite bipartite SK model, and canonical product-Gaussian
   disorder non-vacuity witnesses.

## Theorem-to-Lean Correspondence

| Paper Item | Source Location (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |:--- |
| MSK Hamiltonian, partition function, free energy, Gibbs measure (eq. (1)) | `main.tex:38-66` | `Papers.arxiv_2308_09099.mskCoupling`, `Papers.arxiv_2308_09099.neg_isingHamiltonian_mskCoupling`, `Papers.arxiv_2308_09099.mskPartition`, `Papers.arxiv_2308_09099.mskFreeEnergy`, `Papers.arxiv_2308_09099.mskGibbsMeasure`, `Papers.arxiv_2308_09099.mskExpect`, `Papers.arxiv_2308_09099.IsMskDisorder` |
| Species partition, empirical ratios $\lambda_{s, N}$, species overlaps $R_{12}^{(s)}$ | `main.tex:43-58` | `Papers.arxiv_2308_09099.IsSpeciesWeights`, `Papers.arxiv_2308_09099.speciesSet`, `Papers.arxiv_2308_09099.lamN`, `Papers.arxiv_2308_09099.speciesOverlap` |
| Overlap fixed-point system (eq. (4)) and critical temperatures $\beta_c, \beta_0$ (eq. (5)) | `main.tex:84-93` | `Papers.arxiv_2308_09099.fpStep`, `Papers.arxiv_2308_09099.mskFixedPoint`, `Papers.arxiv_2308_09099.mskFixedPoint_spec`, `Papers.arxiv_2308_09099.eq_mskFixedPoint_of_fpStep`, `Papers.arxiv_2308_09099.mskSpectralRadius`, `Papers.arxiv_2308_09099.βc`, `Papers.arxiv_2308_09099.indefiniteIndicator`, `Papers.arxiv_2308_09099.β₀` |
| Theorem 1.1 (exponential overlap concentration; repaired with $0 \le \gamma$, plus $\gamma < 0$ counterexamples) | `main.tex:97-106` | `Papers.arxiv_2308_09099.thm1_overlap_concentration`, `Papers.arxiv_2308_09099.thm1_overlap_concentration_of_eq`, `Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_counterexample`, `Papers.arxiv_2308_09099.erratum_thm1_negative_gamma_positive_beta` |
| Theorem 1.2 (MSK TAP equations) | `main.tex:111-117`, `470-496` | `Papers.arxiv_2308_09099.tapEffectiveField`, `Papers.arxiv_2308_09099.thm_main_tap_equations`, `Papers.arxiv_2308_09099.thm_main_tap_equations_symm`, `Papers.arxiv_2308_09099.thm_main_tap_equations_of_approx`, `Papers.arxiv_2308_09099.exists_nonvacuous_thm_main` |
| Onsager reaction-term expansion | `main.tex:120-122` | `Papers.arxiv_2308_09099.onsagerCorrection_eq_sum` |
| Example 1.3 (multiple copies of single-species SK model) | `main.tex:125-147` | `Papers.arxiv_2308_09099.decoupledDelta2`, `Papers.arxiv_2308_09099.decoupled_onsagerCorrection_zero`, `Papers.arxiv_2308_09099.example_decoupled_tap_equations` |
| Example 1.4 (bipartite SK model) | `main.tex:151-173` | `Papers.arxiv_2308_09099.bipartiteDelta2`, `Papers.arxiv_2308_09099.not_bipartiteDelta2_posSemidef`, `Papers.arxiv_2308_09099.bipartite_onsagerCorrection_zero`, `Papers.arxiv_2308_09099.example_bipartite_tap_equations` |
| Theorem 2.1 (eqs. (7)--(8), centered cavity concentration) | `main.tex:180-190`, `305-399` | `Papers.arxiv_2308_09099.HasGaussianDerivMoments`, `Papers.arxiv_2308_09099.IsMskProbe`, `Papers.arxiv_2308_09099.thm_key_gaussian_concentration`, `Papers.arxiv_2308_09099.thm_key_uniform` |
| Corollary 2.2 (exponential and weighted exponential cavity bounds) | `main.tex:195-234` | `Papers.arxiv_2308_09099.cor1_exp_concentration`, `Papers.arxiv_2308_09099.cor1_weighted_exp_concentration`, `Papers.arxiv_2308_09099.cor1_exp_uniform`, `Papers.arxiv_2308_09099.cor1_weighted_exp_uniform` |
| Corollary 2.3 (eqs. (12)--(13), spin-averaged ratio and Onsager reaction concentration) | `main.tex:238-286` | `Papers.arxiv_2308_09099.cavityTiltExp`, `Papers.arxiv_2308_09099.cor2_tanh_concentration`, `Papers.arxiv_2308_09099.cor2_onsager_concentration`, `Papers.arxiv_2308_09099.cor2_tanh_uniform_cavity`, `Papers.arxiv_2308_09099.cor2_onsager_uniform_cavity` |
| Lemma 2.4 (Gaussian smart-path covariance interpolation) | `main.tex:292-298` | `Papers.arxiv_2308_09099.lem_derivative_smart_path`, `ProbabilityTheory.hasDerivAt_gaussianSmartPath`, `ProbabilityTheory.iteratedDeriv_gaussianSmartPath_product`, `ProbabilityTheory.iteratedDeriv_zero_gaussianSmartPath_weighted_eq_zero`, `ProbabilityTheory.abs_gaussianSmartPath_weighted_le_of_iteratedDeriv` |
| Single-spin cavity identity and surviving-spin cavity expectation | `main.tex:403-416` | `Papers.arxiv_2308_09099.βMinus`, `Papers.arxiv_2308_09099.cavityCouplingG`, `Papers.arxiv_2308_09099.cavityFieldWeight`, `Papers.arxiv_2308_09099.cavity_identity`, `Papers.arxiv_2308_09099.cavity_surviving_spin_identity`, `Papers.arxiv_2308_09099.cavity_isMskDisorder_and_probe` |
| Lemma 2.5 ($O(1 / N)$ cavity fixed-point perturbation) | `main.tex:421-468` | `Papers.arxiv_2308_09099.norm_fixedPoint_sub_cavity_le_explicit`, `Papers.arxiv_2308_09099.norm_fixedPoint_sub_cavity_le`, `Papers.arxiv_2308_09099.sum_abs_mskFixedPoint_cavity_sub_le`, `Papers.arxiv_2308_09099.abs_onsager_coeff_cavity_sub_le` |

## Module Structure

- `PaperLib/Probability/StatisticalMechanics/GaussianSmartPath.lean`: Reusable univariate and
  multivariate centered Gaussian integration by parts, Talagrand's Gaussian smart-path covariance
  interpolation (Lemma 2.4), iterated $p$-th derivative expansion for separable coordinate products,
  vanishing criteria at $r = 0$, and Taylor remainder bounds.
- `Papers/arxiv_2308_09099/Model.lean`: MSK parameters, Hamiltonian, partition function, Gibbs
  measure, species overlaps, high-temperature contraction and `mskFixedPoint`, single-spin cavity
  identity, and decoupled / bipartite variance profiles.
- `Papers/arxiv_2308_09099/Perturbation.lean`: Derivatives and uniform bounds for
  $g(x) = \tanh^2(x)$, Gaussian integration-by-parts Lipschitz estimates, $\Lambda$-weighted
  Euclidean contraction, and Lemma 2.5.
- `Papers/arxiv_2308_09099/OverlapConcentration.lean`, `OverlapMoments.lean`,
  `Theorem17Moments.lean`, `OverlapMomentBounds.lean`: Spectral absolute-value matrix
  $\mathcal{V} = |\Lambda^{1/2} \Delta^2 \Lambda^{1/2}|$, $\gamma < 0$ counterexample at $\beta = 0$,
  amended Theorem 1.1 for $0 \le \gamma$, and uniform $(2p)$-th centered overlap moment bounds
  $O(N^{-p})$.
- `Papers/arxiv_2308_09099/SmoothTruncation.lean`, `ReplicaCovariance.lean`,
  `KeyConcentration.lean`: Smooth compactly supported cutoff approximation, replica covariance
  matrix $T(\ell, \ell')$ moment bounds and vanishing of odd-multiplicity Gibbs averages, and
  Theorem 2.1.
- `Papers/arxiv_2308_09099/ExponentialCavity.lean`, `CavityShiftBounds.lean`,
  `CavityCorollaries.lean`: Corollaries 2.2 and 2.3, including uniform cavity-temperature shift
  estimates for $\beta' \in [0, \beta]$ with $\beta - \beta' \le \beta / N$.
- `Papers/arxiv_2308_09099/CavityPerturbation.lean`, `TapEquations.lean`: Cavity disorder/probe
  independence under single-site deletion, joint $(\lambda_N, \beta_-)$ fixed-point perturbation,
  Theorem 1.2, Examples 1.3 and 1.4, product-Gaussian disorder existence, indefinite-model
  non-vacuity witness, and positive-temperature $\gamma < 0$ counterexample.
- `Papers/arxiv_2308_09099/`: Top-level umbrella module re-exporting all submodules.
