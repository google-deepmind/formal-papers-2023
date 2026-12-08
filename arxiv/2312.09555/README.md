# Stress correlations in near-crystalline packings (`arXiv:2312.09555v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roshan Maharana and Kabir Ramola, *"Stress correlations in near-crystalline
packings"*, `arXiv:2312.09555v1` (`stress_correlation.tex`).

## Source & Attribution

- **Title**: *Stress correlations in near-crystalline packings*
- **Author(s)**: Roshan Maharana, Kabir Ramola
- **Copyright**: Copyright © 2023 Roshan Maharana, Kabir Ramola (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09555 (`arXiv:2312.09555v1`); arXiv cond-mat.soft (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2312_09555` and are re-exported by
[`Papers/arxiv_2312_09555/`](Papers/arxiv_2312_09555/):

- [`Defs.lean`](Papers/arxiv_2312_09555/Defs.lean): One-sided repulsive harmonic potential and force vector, $C^2$-smoothed
  cutoff Lennard-Jones potential and bidisperse interaction lengths, 2D triangular and 3D FCC
  lattice geometries and packing fractions, discrete Fourier transform on `Fin d → ZMod L`,
  linearized stiffness matrices, momentum-space displacement/stress Green's functions, and
  virial/local stress tensors (Sections 2–7).
- [`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean): Radial potential derivatives, unique $C^2$ cutoff
  coefficients, sublattice parity (`2 L²`, `4 L³`), 18-neighbor 2D Lennard-Jones cutoff shell
  count, macroscopic pressure, bulk modulus, affine shear modulus, Young's modulus, Poisson's
  ratio, and 2D Lennard-Jones lattice sums and Cauchy relation (Sections 2–4).
- [`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean): Exact Fréchet linearization of the
  harmonic bond force, finite periodic Bravais lattice DFT orthogonality/inversion/convolution,
  Fourier diagonalization of linearized force balance, Lennard-Jones bilinear reduction,
  size-to-force Green's function bridge identities, and exact 2D triangular and 3D FCC dynamical
  matrices and inverses (Sections 5, 6.1–6.2, 7.1, Appendix A.1).
- [`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean): Counterexample witnesses
  (proved under standard Lean axioms) for the sign, factor-of-2, direct-term, and VCTG
  square-root branch discrepancies in Eqs. (138)/(210), (267), (381)/(824), (637)/(646), (853),
  and Appendix A.1.
- [`DisorderStatistics.lean`](Papers/arxiv_2312_09555/DisorderStatistics.lean): Product probability measures for
  $U(-1/2, 1/2)$ and $\{0, 1\}$ Bernoulli disorder, momentum-space delta-correlated disorder
  covariances, stress and pressure covariances, characteristic function of the joint Gaussian
  stress distribution, Moore–Penrose pseudoinverse formulation for the rank-1 singular stress
  distribution, and the equal-area Hammer projection (Sections 6.1–6.2, Section 8, Appendix C).
- [`TwoDimAsymptotics.lean`](Papers/arxiv_2312_09555/TwoDimAsymptotics.lean): Small-`k` limits of 2D triangular stress
  and point-force Green's functions, quartic $O(|\vec{k}|^4)$ sixfold pressure expansion at
  $R_0 = 2a_0$, marginally jammed VCTG collapse, $3 \times 3$ Voigt continuum matrix, and
  Appendix B angular stress correlations (Sections 6.3–6.4, Appendices A.2, B).
- [`ThreeDimSetup.lean`](Papers/arxiv_2312_09555/ThreeDimSetup.lean): Exact closed-form 3D FCC stress Green's functions,
  continuum $3 \times 3$ dynamical matrix, sharp positivity threshold $7a_0/4 < R_0$, and
  small-`k` ray Taylor asymptotic infrastructure (Sections 6.5, 7, Appendix A).
- [`ThreeDimAsymptotics.lean`](Papers/arxiv_2312_09555/ThreeDimAsymptotics.lean): Small-`k` 3D FCC limits, exact
  $R_0 = 2a_0$ ($a_0 = 1/2$) spherical coordinate formulas, 3D Fourier stress correlations, and
  universal degree-$-1$ homogeneity of 3D point-force stress Green's functions (Sections 6.5, 7,
  Appendix A).
- [`ContinuumRealSpace.lean`](Papers/arxiv_2312_09555/ContinuumRealSpace.lean): 1D Gaussian Fourier moments,
  $d$-dimensional Gaussian-regularized inverse Fourier transforms, homogeneous $1/r^d$ (particle
  size disorder) and $1/r^{d-1}$ (point force) radial decay laws, and exact 2D real-space
  size-disorder stress Green's functions via Schwinger parameterization (Abstract, Sections
  6.3–6.5, 7).
- [`ContinuumPointForce.lean`](Papers/arxiv_2312_09555/ContinuumPointForce.lean): Continuum Voigt differential operator,
  exact continuum force balance for the marginally jammed amorphous Airy stress tensor, and
  exact 2D real-space point-force stress Green's functions (Sections 6.4, 7).

## Formalization Notes

Several minor typographical sign, exponent, index, or normalization discrepancies and cross-section
conventions in `stress_correlation.tex` (`arXiv:2312.09555v1`) are
witnessed by counterexample theorems and paired with repaired formulas proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Reconciled conventions across sections (`stress_correlation.tex:138, 210, 221, 254, 267, 329, 339, 381, 455, 484, 513, 824, 853, 909, 1022, 1026, 1037-1039, 1046`)**:
   - **Harmonic stiffness normalization (Eq. 138 vs Eq. 210)**: Differentiating Eq. (138) gives
     $K/(2a_{ij})(1 - r_{ij}/a_{ij})$; matching Eq. (210)'s force prefactor $K/a_0$ uses the
     rescaled stiffness $2K$ (`harmonicForceVec_radial_eq_eq210` in
     [`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean), `harmonicForceVec_twoMul_eq` in
     [`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean), witnessed by
     `errata_harmonic_force_eq138_vs_eq210` in
     [`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean)).
   - **Number-density scaling (`stress_correlation.tex:221`)**: Since $V \propto R_0^d$ and
     $R_0 = 2a_0(\phi_0/\phi)^{1/d}$, the overcompressed number density is
     $\rho_N = N/V = \rho_N^0(\phi/\phi_0)$ rather than $\rho_N^0(\phi/\phi_0)^{1/d}$
     (consistent with the pressure expression in Eq. (217), formalized in `harmonic_pressure_eq`
     and `harmonic_strained_pressure_eq` in [`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean)).
   - **Affine shear modulus sign (Eq. 267)**: Under the affine shear $(x,y) \mapsto (x + \gamma y, y)$
     (Eq. 247), the restoring shear stress satisfies $d\langle \Sigma_{xy}\rangle/d\gamma|_0 = -G < 0$
     (whereas Eq. 267 writes $G = \lim_{\gamma \to 0} \langle\Sigma_{xy}\rangle/\gamma$); repaired in
     `hasDerivAt_triangular_affine_shear_stress` ([`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean)) and
     witnessed by `errata_shearModulus_eq267_sign`
     ([`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean)).
   - **Virial sum over unordered vs ordered pairs (Eq. 254 vs Eq. 455)**: Summing over ordered
     neighbors $i,j$ divides by $2V$ (`virialStress_linearization` in
     [`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean)).
   - **Fourier force-balance signs and size-to-force bridge (Eqs. 329, 339, 381, 484, 824, 853)**:
     In Fourier space, $A(\vec{k})\delta\tilde{r}(\vec{k}) = +D(\vec{k})\delta\tilde{a}(\vec{k})$
     and $A(\vec{k})\delta\tilde{r}(\vec{k}) = +\tilde{f}_a(\vec{k})$ (`forceBalance_sizeDisorder_dft_eq`
     and `forceBalance_pointForce_dft_eq`), and $S_{\alpha\beta}(\vec{k})$ includes the direct
     bond-length contribution $\sum_j (1 + F_j(\vec{k})) C_j^{\beta a} \Delta_j^\alpha$ in addition
     to the point-force contraction (`stressGreenSize_eq_sum_stressGreenForce` in
     [`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean)); witnessed by
     `errata_dispGreen_eq381_824_sign` and `errata_stressGreenSize_eq853_missing_direct` in
     [`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean).
   - **Bernoulli disorder centering and Fourier stress normalization (Eqs. 513, 909)**:
     For the Lennard-Jones bidisperse model (Eq. 513), the Fourier covariance
     $\langle\delta\tilde{a}(\vec{k})\delta\tilde{a}(\vec{k}')\rangle = \frac{N\eta^2(\lambda_{SL}-\lambda_{SS})^2}{4}\delta_{\vec{k},-\vec{k}'}$
     holds across all modes (including $\vec{k}=\vec{0}$) when expressed in terms of the centered
     site variables $t_i - 1/2$ (`bernoulli_disorder_dft_covariance` in
     [`DisorderStatistics.lean`](Papers/arxiv_2312_09555/DisorderStatistics.lean)). Likewise, Section 8's joint Fourier
     stress characteristic function (Eq. 909) uses this centered product-measure normalization
     (`stressFourierLaw_charFun` in [`DisorderStatistics.lean`](Papers/arxiv_2312_09555/DisorderStatistics.lean)).
   - **Appendix A.1 prefactor and `-i` vs `+i` signs (`stress_correlation.tex:1022, 1026, 1037-1039, 1046`)**:
     Under the $2K$ force-constant convention and $e^{-i\vec{k}\cdot\vec{\Delta}_j}$ Fourier phase,
     3D FCC $\tilde{\mathcal{G}}$ carries prefactor $R_0 a_0^2/(2K)$ (rather than $R_0 a_0^2/K$),
     2D triangular $D(\vec{k})$ carries $-i$ (rather than $+i$), and 3D FCC $D(\vec{k})$ carries
     $-2iK/(\sqrt{2}a_0^3)$ (rather than $+iK/(\sqrt{2}a_0^3)$); proved in
     `dispGreenForce_fcc_eq`, `sizeSourceVec_triangular_eq`, and `sizeSourceVec_fcc_eq`
     ([`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean)) and witnessed by
     `errata_appA1_prefactor_and_i_sign`
     ([`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean)).

2. **General-dimension bulk modulus denominator factor (`stress_correlation.tex:241`)**:
   - Eq. (241) defines $\langle B \rangle = \lim_{\epsilon \to 0} |(\langle P' \rangle - \langle P \rangle)/(2\epsilon)|$
     and equates it to $\frac{z_0 k \rho_N^0}{2d}\left(\frac{\phi_0}{\phi}\right)^{-1+1/d}\left((d-2)\left(\frac{\phi_0}{\phi}\right)^{1/d}-(d-1)\right)$.
   - Because $V' = V(1+\epsilon)^d = V(1 + d\epsilon + O(\epsilon^2))$, the volumetric strain is
     $\delta V / V \sim d\epsilon$, so dividing by $2\epsilon$ yields $(d/2)|B|$ rather than $B$ for
     $d \neq 2$; moreover, in the overcompressed regime $0 < \phi_0 < \phi$ for $d = 3$, the
     unsigned right-hand side is strictly negative.
   - Witnessed by `errata_bulkModulus_dim3_counterexample` and `errata_bulkModulus_dim3_nonvacuous`
     in [`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean), paired with the repaired volumetric strain limit
     `harmonic_bulkModulus_tendsto`.

3. **Two-dimensional Lennard-Jones bulk and shear moduli (`stress_correlation.tex:281-282`)**:
   - Eqs. (281)–(282) print $B = \frac{24\sqrt{3}k}{R_0^8}(a - 4b/R_0^6)$ and
     $G = \frac{4\sqrt{3}k}{R_0^8}(a - 5b/R_0^6)$.
   - Differentiating the 2D Lennard-Jones energy density on the triangular lattice gives
     $P = \frac{4\sqrt{3}K}{R_0^8}(2b/R_0^6 - a)$,
     $B_{\mathrm{virial}} = \frac{4\sqrt{3}K}{R_0^8}(14b/R_0^6 - 4a)$,
     $B_{\mathrm{energy}} = \frac{2\sqrt{3}K}{R_0^8}(26b/R_0^6 - 7a)$, and
     $G = \frac{4\sqrt{3}K}{R_0^8}(5b/R_0^6 - a)$. At zero-pressure equilibrium $2b = a R_0^6$,
     Eqs. (281)–(282) evaluate to negative values, whereas the repaired moduli satisfy
     $B_{\mathrm{virial}} = B_{\mathrm{energy}} = 2G > 0$ and Poisson's ratio $\nu = 1/3$ (the 2D
     Cauchy relation).
   - Witnessed by `errata_lj_moduli_eq281_282_negative_at_zero_pressure` and
     `errata_lj_zero_pressure_exists` in [`ElasticModuli.lean`](Papers/arxiv_2312_09555/ElasticModuli.lean), paired with
     `ljBulkModulusVirial`, `ljBulkModulusEnergy`, `ljShearModulusRepaired`, `lj_bulk_modulus_virial`,
     `lj_bulk_modulus_energy`, `lj_shear_modulus_repaired`, and `lj_zero_pressure_cauchy_relation`.

4. **Single-site local stress variance index (`stress_correlation.tex:553`)**:
   - Eq. (553) prints $\langle \delta\sigma_{\mu\nu}^2(\vec{r}) \rangle = \frac{\eta^2}{48 N}\sum_{\vec{k}} S_{\alpha\beta}(\vec{k}) S_{\mu\nu}(-\vec{k})$
     with mismatched indices $\alpha\beta$ on the first factor instead of $\mu\nu$.
   - Witnessed by `errata_local_stress_variance_index_mismatch` and paired with the repaired
     identity `local_stress_variance` in [`DisorderStatistics.lean`](Papers/arxiv_2312_09555/DisorderStatistics.lean).

5. **Order of the $f_2$ correction in the 2D local pressure expansion (`stress_correlation.tex:569`)**:
   - Eq. (569) prints $\delta\tilde{P} = \frac{\mathcal{C}(R_0,K)}{2}\delta\tilde{a}(\vec{k})[1 + f_1|\vec{k}|^2 + f_2|\vec{k}|^2 + \cdots]$
     with $f_2 = f_1^2$; dimensional consistency and the Taylor expansion of $S_{xx} + S_{yy}$
     require $f_2 |\vec{k}|^4$ (as reflected in Eq. (659)).
   - Witnessed by `errata_pressureGreenSize_eq569_power` and paired with
     `pressureGreenSize_triangular_O4_at_2a0` in [`TwoDimAsymptotics.lean`](Papers/arxiv_2312_09555/TwoDimAsymptotics.lean).

6. **Real-space size-disorder Green's function signs and Fourier normalization (`stress_correlation.tex:601-602`)**:
   - Eqs. (601)–(602) omit the $1/\pi$ normalization factor from $(2\pi)^{-2}\int d^2k\,e^{\pm i\vec{k}\cdot\vec{r}} S_{\alpha\beta}(\vec{k})$
     and carry an opposite overall sign on the anisotropic $1/r^2$ terms relative to Eqs. (566)–(568).
   - Witnessed by `errata_2d_realspace_size_eq601_602` and paired with `regInvFourier_2d_Sxx_asympt`,
     `regInvFourier_2d_Syy_asympt`, and `regInvFourier_2d_Sxy_asympt` in
     [`ContinuumRealSpace.lean`](Papers/arxiv_2312_09555/ContinuumRealSpace.lean).

7. **VCTG square-root branch sign in Quadrants II and IV (`stress_correlation.tex:637, 646`)**:
   - Eqs. (637) and (646) express $\lim_{R_0\to 2a_0} S_{\alpha\beta}$ and $C_{\alpha\beta\mu\nu}$
     via $\prod \sqrt{k^2 - k_i^2}$; under the nonnegative real square root,
     $\sqrt{k^2 - k_x^2}\sqrt{k^2 - k_y^2} = |k_x k_y|$, which carries the opposite sign to
     $k_x k_y$ in Quadrants II and IV ($\cos\theta\sin\theta < 0$).
   - Witnessed at $\theta = 3\pi/4$ by `errata_stressGreenSize_vctg_sqrt_eq637` in
     [`LinearResponseWitnesses.lean`](Papers/arxiv_2312_09555/LinearResponseWitnesses.lean) and paired with the globally
     valid signed form `stressGreenSize_vctg_sqrt_eq` (and unrestricted
     `stressGreenSize_limit_at_two_a0`) in [`TwoDimAsymptotics.lean`](Papers/arxiv_2312_09555/TwoDimAsymptotics.lean).

8. **Overall sign in the continuum Voigt differential operator (`stress_correlation.tex:742`)**:
   - Because $\partial_x^2 e^{i\vec{k}\cdot\vec{r}} = -k_x^2 e^{i\vec{k}\cdot\vec{r}}$ and
     $\partial_y^2 e^{i\vec{k}\cdot\vec{r}} = -k_y^2 e^{i\vec{k}\cdot\vec{r}}$, transforming
     Eq. (724) into real space carries an overall minus sign relative to Eq. (742).
   - Witnessed by `errata_voigtContinuumStress_planeWave_sign` in
     [`ContinuumPointForce.lean`](Papers/arxiv_2312_09555/ContinuumPointForce.lean).

9. **Real-space point-force Green's function $\mathcal{S}^x_{yy}(\vec{r})$ sign and $1/\pi$ factor (`stress_correlation.tex:867-872`)**:
   - Eqs. (867)–(872) omit the $1/\pi$ Fourier normalization factor, and Eq. (869) prints
     $+a_0\cos(3\theta)$ rather than $-a_0\cos(3\theta)$ so that $\mathcal{S}^x_{xx} + \mathcal{S}^x_{yy}$
     cancels the $3\theta$ harmonic. (Note that the positive-phase transform Eq. (746) yields
     `+triangularForceGreenReal` via `regInvFourier_odd_neg_phase`, whereas the negative-phase
     transform Eq. (361) used in `regInvFourier_2d_pointForce_real_asympt` yields
     `-triangularForceGreenReal`, matching Fig. 8.)
   - Witnessed by `errata_2d_realspace_pointForce_eq869_sign` and paired with
     `regInvFourier_2d_pointForce_real_asympt` and `triangularForceGreenReal_trace_x` in
     [`ContinuumPointForce.lean`](Papers/arxiv_2312_09555/ContinuumPointForce.lean).

10. **Singularity and column-3 typographical entries in the stress covariance matrix (`stress_correlation.tex:925, 936-940`)**:
    - Eqs. (936)–(940) swap entries in column 3 relative to $\hat{\mathcal{S}}_{mn} = S_m S_n$ (Eq. 917),
      and both matrices have rank $\le 1$ ($\det \hat{\mathcal{S}} = 0$), so $\hat{\mathcal{S}}^{-1}$
      in Eq. (925) does not exist; the induced Gaussian distribution is supported on the 1D subspace
      spanned by $(S_{xx}, S_{yy}, S_{xy})$ and governed by its Moore–Penrose pseudoinverse
      $\hat{\mathcal{S}}^+ = \|S\|^{-4}\hat{\mathcal{S}}$.
    - Witnessed by `errata_stress_cov_matrix_singular` and `errata_stress_cov_matrix_col3_mismatch`,
      paired with `stressCovPinv_moore_penrose` and `sharp_stress_distribution_pushforward` in
      [`DisorderStatistics.lean`](Papers/arxiv_2312_09555/DisorderStatistics.lean).

11. **Appendix A 3D FCC dynamical determinant, adjugate, Green's function numerators, and `1/r` scaling (`stress_correlation.tex:863, 1024-1026, 1082-1100, 1134-1141, 1183-1186`)**:
    - Expanding $\det A(\vec{k})$ and $\operatorname{adj} A(\vec{k})$ from the 12 FCC nearest neighbors
      gives $-2q_xq_yq_z$ and $p_\gamma q_\gamma + q_\alpha q_\beta$ in Eqs. (1024)/(1026),
      $c_0^2(c_0+a_0)k^6 - 3a_0^2 c_0 k^2\sum_{\alpha<\beta}k_\alpha^2 k_\beta^2 + 5a_0^3 k_x^2k_y^2k_z^2$
      for $d(\vec{k})$ (positive definite for $R_0 > 7a_0/4$), degree-5 homogeneous numerators
      $n^\alpha_{\mu\nu}(\vec{k})$ (resolving the `stress_correlation.tex:863` $\mathcal{S}^\alpha_{\alpha\alpha} \sim 1/r$
      artifact caused by Eq. 1085's missing $2k_\alpha$ factor and giving uniform degree-$-1$ Fourier
      homogeneity and $1/r^2$ real-space decay in 3D via `fccForceLimit_homog_neg_one` and
      `regInvFourier_tendsto_pointForce_decay`), and corrected signs/squares in $m_{\alpha\alpha}$,
      $m_{\alpha\beta}$, and Eqs. (1183)–(1186) matching Eqs. (1162)–(1163).
    - Witnessed by `errata_fcc_adjugate_det_sign` in
      [`LatticeLinearResponse.lean`](Papers/arxiv_2312_09555/LatticeLinearResponse.lean); `errata_fcc_det_below_seven_fourths`
      and `errata_fcc_denom_eq1082_1134` in [`ThreeDimSetup.lean`](Papers/arxiv_2312_09555/ThreeDimSetup.lean); and
      `errata_fcc_sizeNumDiag_eq1136`, `errata_fcc_sizeNumOff_eq1141_sign`,
      `errata_fcc_spherical_eq1183_to_1186`, and `errata_fcc_forceNum_eq1085_to_1100` in
      [`ThreeDimAsymptotics.lean`](Papers/arxiv_2312_09555/ThreeDimAsymptotics.lean).

12. **Appendix B 2D angular correlation $C_{yyxx}$ and shift $d_{yyxy}$ (`stress_correlation.tex:1208, 1222`)**:
    - Expanding $S_{yy}(\theta)S_{xx}(\theta)$ from Eqs. (583)–(584) gives
      $[(\frac{R_0}{a_0}-1)^2 + (2-\frac{R_0}{a_0})^2]\sin^2\theta\cos^2\theta + (\frac{R_0}{a_0}-1)(2-\frac{R_0}{a_0})(\sin^4\theta+\cos^4\theta)$,
      and expanding $C_{yyxy}(\theta) - C^t_{yyxy}(\theta)$ gives $d_{yyxy}(\theta) = -4K_{2D}t_0\sin\theta\cos\theta$.
    - Witnessed by `errata_appB_Cyyxx_mismatch`, `errata_appB_dyyxy_sign`, and
      `stressCorr2D_eq_vctg_add_shift` in [`TwoDimAsymptotics.lean`](Papers/arxiv_2312_09555/TwoDimAsymptotics.lean).
