# Formalization of `arXiv:2309.13554`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the partial differential equation identities, critical-mass dichotomy, self-similar and radial reductions, Lagrangian Newtonian and parabolic Duhamel formulas, operator-split Stochastic Interacting Particle-Field (SIPF) algorithms, unconditional numerical stability bounds, blowup Fourier asymptotics, and formalization notes counterexamples from *A Novel Stochastic Interacting Particle-Field Algorithm for 3D Parabolic-Parabolic Keller-Segel Chemotaxis System* (`arXiv:2309.13554`).

## Scope

- **Namespace**: Every declaration in `Papers/arxiv-2309.13554/` resides inside `namespace Papers.arxiv_2309_13554` and is exported through `Papers/arxiv_2309_13554/`.
- **Surveyed External Literature & Numerical Experiments Scope**: External PDE well-posedness and propagation-of-chaos theorems surveyed as background motivation in Sections 1–2 (such as 2D subcritical global smooth existence for $M_0 < 8\pi$, Herrero–Medina–Velázquez / Souplet–Winkler 3D blowup existence, and Mischler–Mouhot / Stevens $P \to \infty$ mean-field convergence, as well as SIPF convergence left to future work in Remark 3.2) are background citations rather than proved existence theorems; instead, the formalization proves the analytical variance evolution, strict subcritical variance growth, explicit supercritical finite-time lifespan obstruction, Type-I blowup bounds, and Lagrangian/Duhamel identities stated in Sections 1–2. Likewise, Sections 4.1–4.5 include empirical GPU timings, convergence tables, and scatter/slice plots (`figures/*`), while every mathematical identity, ODE ground truth, radial PDE reduction, Fourier scaling law (Eqs. (35)–(37)), and geometric configuration (off-grid shifted center and regular-tetrahedron multi-cluster geometry) in Section 4 is formalized and proved.

## Formalization Notes

Source inspected: `TDKS-JSC-Final.tex` (`arXiv:2309.13554`, staged journal-accepted source `TDKS-JSC-Final.tex`, publication/update date `2025-01-29`, *Journal of Scientific Computing*, 2025, DOI: `10.1007/s10915-025-02816-1`).

Every item below corresponds to a typographic discrepancy in the compiled TeX source and is accompanied by a machine-checked counterexample theorem in `namespace Papers.arxiv_2309_13554` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Omitted Relaxation Timescale $\varepsilon$ in the Parabolic Duhamel Formula Eq. (13) (`TDKS-JSC-Final.tex`, line 205)

- **Compiled source statement**: For the fully parabolic concentration equation $\varepsilon \partial_t c = \Delta c - k^2 c + \rho$ (Eq. (1), Eq. (3)) with $\varepsilon \neq 0$, line 205 writes
  $$c(\cdot, t) = e^{-k^2 t} e^{t \Delta} c(\cdot, 0) + \int_0^t e^{k^2(s - t)} e^{(t - s)\Delta} \rho(\cdot, s)\, ds,$$
  which sets $\varepsilon = 1$ rather than scaling time and source by $\varepsilon > 0$.
- **Mathematical resolution**: Dividing $\varepsilon \partial_t c = (\Delta - k^2) c + \rho$ by $\varepsilon > 0$ gives $\partial_t c = \varepsilon^{-1}(\Delta - k^2) c + \varepsilon^{-1} \rho$, whose Duhamel representation is
  $$c(\cdot, t) = e^{-(k^2 / \varepsilon) t} e^{(t / \varepsilon) \Delta} c(\cdot, 0) + \frac{1}{\varepsilon} \int_0^t e^{(k^2 / \varepsilon)(s - t)} e^{((t - s) / \varepsilon) \Delta} \rho(\cdot, s)\, ds.$$
- **Formalization & counterexample**:
  - Amended definition and PDE theorem: `Papers.arxiv_2309_13554.parabolicConcentrationDuhamel` and `Papers.arxiv_2309_13554.hasDerivAt_parabolicConcentrationDuhamel` (`Papers/arxiv-2309.13554/SelfSimilarRadial.lean`).
  - Counterexample: `Papers.arxiv_2309_13554.parabolic_duhamel_eps_erratum` proves that for $\varepsilon = 2, k = 1, \rho \equiv 0, c_0 \equiv 1$, the unscaled formula ($\varepsilon = 1$) gives $e^{-t}$, which fails $2 \partial_t c = \Delta c - c$, whereas `parabolicConcentrationDuhamel 2 1` gives $e^{-t/2}$ and satisfies $2 \partial_t c = \Delta c - c$.

---

### 2. Omitted Off-Diagonal Gaussian Factor in the Path-Dependent Particle SDE Eq. (16) (`TDKS-JSC-Final.tex`, line 220)

- **Compiled source statement**: Substituting the heat-kernel gradient $\nabla_x \frac{e^{-|x - y|^2 / (4 \tau)}}{(4\pi \tau)^{d/2}} = -\frac{x - y}{2 \tau} \frac{e^{-|x - y|^2 / (4 \tau)}}{(4\pi \tau)^{d/2}}$ into Eq. (15), line 220 writes the pairwise memory drift integrand as
  $$\frac{1}{(4\pi (t - s))^{d/2}} \frac{X_t^p - X_s^q}{2(t - s)},$$
  omitting the Gaussian exponential factor $\exp(-|X_t^p - X_s^q|^2 / (4(t - s)))$ (as well as the $\varepsilon$ scaling from Item 1).
- **Mathematical resolution**: Without the exponential factor $\exp(-r^2 / (4(t - s)))$, the scalar prefactor $(4\pi(t - s))^{-d/2} (t - s)^{-1} \propto (t - s)^{-(d/2 + 1)}$ has a non-integrable singularity as $s \to t^-$ for every $d \ge 1$ and $t > 0$. Restoring the exact heat-kernel spatial gradient $\nabla_x K_\tau(x - y) = -(2\tau)^{-1} K_\tau(x - y)(x - y)$ (`gradient_heatKernel_sub`) supplies the $\exp(-\|x - y\|^2 / (4\tau))$ factor, making the memory kernel smooth and integrable on $[0, t]$ for any nonzero separation $r = \|X_t^p - X_s^q\| \neq 0$.
- **Formalization & counterexample**:
  - Counterexample to the unattenuated kernel: `Papers.arxiv_2309_13554.ips_sde_full_missing_gaussian_not_integrable` (`Papers/arxiv-2309.13554/SelfSimilarRadial.lean`).
  - Repaired heat-kernel spatial gradient and integrability: `Papers.arxiv_2309_13554.gradient_heatKernel_sub` and `Papers.arxiv_2309_13554.ips_sde_full_gaussian_integrable` (`Papers/arxiv-2309.13554/SelfSimilarRadial.lean`).

---

### 3. Nonnegative-Integer Index Set $\mathbb{N}^3$ Instead of $\mathbb{Z}^3$ in Eq. (19) (`TDKS-JSC-Final.tex`, line 243)

- **Compiled source statement**: Eq. (19) defines the 3D Fourier mode index set as
  $$\mathcal{H} := \{(j, m, l) \in \mathbb{N}^3 : |j|, |m|, |l| \le H / 2\}.$$
- **Mathematical resolution**: Writing $|j|, |m|, |l| \le H / 2$ together with the Section 4.1 frequency box $[-\frac{\pi}{L}(\frac{H}{2} - 1), \frac{\pi}{L}\frac{H}{2}]^3$ (line 485) and real-valued concentration fields $c(x, t)$ requires signed integer wavevectors $(j, m, l) \in \mathbb{Z}^3$. Restricting to $\mathbb{N}^3$ omits all negative frequencies and cannot represent even real cosine modes such as $\cos(2\pi x_1 / L) = \frac{1}{2}(e^{i 2\pi x_1 / L} + e^{-i 2\pi x_1 / L})$.
- **Formalization & counterexample**:
  - Amended definition: `Papers.arxiv_2309_13554.sipfFreqSet` (`\{-\lfloor H/2 \rfloor, \dots, \lfloor H/2 \rfloor\}^3 \subseteq \mathbb{Z}^3`) with cardinality `(2 * (H / 2) + 1) ^ 3` (`Papers.arxiv_2309_13554.card_sipfFreqSet` in `Papers/arxiv-2309.13554/SIPFAlgorithm.lean`).
  - Counterexample: `Papers.arxiv_2309_13554.sipfFreqSet_nat_misses_cosine` (`Papers/arxiv-2309.13554/SIPFAlgorithm.lean`) proves via Fourier uniqueness on `AddCircle L` that for every $L > 0$, no finite trigonometric sum indexed over $\mathbb{N}$ equals $\cos(2\pi x / L)$.

---

### 4. Sign Discrepancy in Algorithm 1 Concentration Update (`TDKS-JSC-Final.tex`, lines 296 & 315–317, Algorithm 1)

- **Compiled source statement**: Eq. (22) (line 271) derives $c_n = -\mathcal{K}_{\varepsilon, \delta t} \ast (\frac{\varepsilon}{\delta t} c_{n-1} + \rho_n)$ where $\mathcal{F}\mathcal{K}_{\varepsilon, \delta t}(\omega) = -(|\omega|^2 + \beta^2)^{-1} < 0$ (Eq. (24)), and Eq. (30) (lines 408–410) states the positive two-multiplier spectral update
  $$\hat{c}_n(\omega) = \frac{1}{1 + (|\omega|^2 + k^2)\frac{\delta t}{\varepsilon}} \hat{c}_{n-1}(\omega) + \frac{1}{|\omega|^2 + k^2 + \frac{\varepsilon}{\delta t}} \hat{\rho}_n(\omega).$$
  However, Algorithm 1 (lines 315–317, following the unnumbered display on line 296) defines $F_{j,m,l}$ with a positive denominator $(4\pi^2(j^2+m^2+l^2)/L^2 + \beta^2)^{-1}$ (and centered-domain phase $(-1)^{j+m+l}$) and then sets $\alpha_n \gets \alpha_n - F$ instead of adding the positive source contribution.
- **Mathematical resolution**: Because $-\mathcal{F}\mathcal{K}_{\varepsilon, \delta t}(\omega) = +(|\omega|^2 + \beta^2)^{-1}$, the source contribution has a `+` sign as written in Eq. (30) (lines 408–410). Subtracting $F$ at the zero mode $(j, m, l) = (0, 0, 0)$ when $c_{n-1} \equiv 0$ and $M > 0$ yields a strictly negative mean concentration $\alpha_{n;0,0,0} = -M / \beta^2 < 0$, contradicting positivity and the total-concentration ODE Eq. (40).
- **Formalization & counterexample**:
  - Exact Yukawa convolution derivation of the lines 408–410 update: `Papers.arxiv_2309_13554.integral_cexp_neg_inner_mul_sipfConcentrationStepExact` and `Papers.arxiv_2309_13554.sipfConcentrationStepFourier` (`Papers/arxiv-2309.13554/SIPFAlgorithm.lean`).
  - Counterexample: `Papers.arxiv_2309_13554.alg1_sign_discrepancy` (`Papers/arxiv-2309.13554/SIPFAlgorithm.lean`).

---

### 5. Inverted Mesh Ratio $H/L$ Instead of $L/H$ in Algorithm 2 Spatial Shift (`TDKS-JSC-Final.tex`, line 371, Algorithm 2)

- **Compiled source statement**: Eq. (28) (line 350) defines the singularity-avoiding sub-cell spatial shift using the grid mesh size $h = L / H$:
  $$\bar{X}_n^p = \frac{L}{2 H} + \left\lfloor \frac{X_n^p}{L / H} \right\rfloor \frac{L}{H} - X_n^p.$$
  Inside Algorithm 2 (line 371), the pseudocode instead writes
  $$\bar{X}_n^p \gets \frac{H}{2 L} + \left\lceil \frac{X_n^p}{H / L} \right\rceil \frac{H}{L} - X^p,$$
  inverting $L / H$ to $H / L$.
- **Mathematical resolution**: With Eq. (28), every coordinate of $X_n^p + \bar{X}_n^p - x_{j,m,l}$ is a half-integer multiple $(m + \frac{1}{2})\frac{L}{H}$, guaranteeing $\|X_n^p + \bar{X}_n^p - x_{j,m,l}\| \ge \frac{\sqrt{3} L}{2 H} > 0$. Under the inverted ratio $H / L$ on line 371, taking $L = 4, H = 8, X_n^p = 0$ gives $X_n^p + \bar{X}_n^p = (1, 1, 1) = x_{2,2,2}$, landing directly on an active collocation grid point $(2, 2, 2) \in \{-4, \dots, 3\}^3$ where $\mathcal{K}_{\varepsilon, \delta t}$ is non-differentiable.
- **Formalization & counterexample**:
  - Singularity-avoidance lower bound and differentiability for Eq. (28): `Papers.arxiv_2309_13554.norm_shifted_sub_gridPoint_ge` and `Papers.arxiv_2309_13554.differentiableAt_sipfGreen3D_shifted` (`Papers/arxiv-2309.13554/SIPFAlgorithm.lean`).
  - Counterexample to line 371: `Papers.arxiv_2309_13554.alg2_spatialShift_typo_hits_grid` (`Papers/arxiv-2309.13554/SIPFAlgorithm.lean`).

## Source & Attribution

- **Title**: *A Novel Stochastic Interacting Particle-Field Algorithm for 3D Parabolic-Parabolic Keller-Segel Chemotaxis System*
- **Author(s)**: Zhongjian Wang, Jack Xin, Zhiwen Zhang
- **Copyright**: Copyright © 2025 Zhongjian Wang, Jack Xin, Zhiwen Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13554 (`arXiv:2309.13554v2`, staged journal-accepted source `TDKS-JSC-Final.tex`, publication/update date `2025-01-29`); DOI: https://doi.org/10.1007/s10915-025-02816-1; *Journal of Scientific Computing* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`TDKS-JSC-Final.tex`). Minor typographic discrepancies in five display/pseudocode formulas are documented with machine-checked counterexamples in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure & Source Correspondence

| Module | Compiled Source (`TDKS-JSC-Final.tex`) | Mathematical Content |
|:--- |:--- |:--- |
| `Papers/arxiv-2309.13554/KellerSegelPDE.lean` | Sec. 1 (Eq. (1)) & Sec. 2 (Eqs. (2)–(3)) | Chemotactic flux `ksFlux`, classical solution predicate `IsClassicalKellerSegelOn` ($\varepsilon > 0$ and $\varepsilon = 0$), whole-space divergence-gradient and expanded chemotaxis flux identities, whole-space conservation of total active particle mass (`hasDerivAt_integral_density_eq_zero`, `integral_density_eq_const`), and smooth classical solution witnesses (`isClassicalKellerSegelOn_const_balance`, `isClassicalKellerSegelOn_example1_heat_decay`, `isClassicalKellerSegelOn_coupled_heat_positive`, `isClassicalKellerSegelOn_liouville2D`, `integral_liouville2D_density`, `liouville2D_mass_conservation_witness`). |
| `Papers/arxiv-2309.13554/PlanarDichotomy.lean` | Sec. 2.1 (Eqs. (5)–(6)) & Sec. 4.3 | Planar Newtonian potential `planarPotential2D` solving $\Delta c = -\rho$ under compact support and whole-space rapid decay (`laplacian_planarPotential2D`, `laplacian_planarPotential2D_of_decay`), exact variance / second-moment evolution $\frac{d}{dt} \int_{\mathbb{R}^2} \|x\|^2 \rho = \frac{M}{2\pi}(8\pi - M)$ (`hasDerivAt_secondMoment_planarKS`), end-to-end subcritical expansion for $0 < M_0 < 8\pi$ (`secondMoment_strictMono_of_mass_lt_eight_pi`), finite-time lifespan obstruction for $M_0 > 8\pi$ (`no_global_planarKS_of_mass_gt_eight_pi`), and whole-space Gaussian (`gaussian2D_planarPotential_secondMoment_witness`) and compact bump witnesses. |
| `Papers/arxiv-2309.13554/SelfSimilarRadial.lean` | Sec. 2.1 (L162–174), Sec. 2.2 (Eqs. (12)–(16)), Sec. 4.2 (Eqs. (38)–(40)), Sec. 4.3 (Eqs. (42)–(43)) | Backward self-similar profile `selfSimilarDensity`, mass scaling, pointwise $\|x\|^{-2}$ limit, guarded supremum identity, Type-I blowup upper bound, and radially decreasing positive profile witness (`selfSimilarDensity_radial_profile_witness`); 3D radial Keller-Segel equivalence (`isClassicalKellerSegelOn_radial_iff`); Newtonian constant $C_d$, potential and gradient convolution identities in $d = 2$ and $d \ge 3$; empirical particle drift conservation (`sum_ellipticParticleDrift_eq_zero`); parabolic Duhamel formula `parabolicConcentrationDuhamel` solving $\varepsilon \partial_t c = \Delta c - k^2 c + \rho$, spatial heat-kernel gradient `gradient_heatKernel_sub`, end-to-end total chemical concentration ODE and closed-form ground truth (`totalConcentration_eq_groundTruth`), and Section 2.2 formalization notes counterexamples. |
| `Papers/arxiv-2309.13554/SIPFAlgorithm.lean` | Sec. 3 (Eqs. (18)–(26), Algs. 1–3) & Sec. 4.4 (L685–718) | Implicit-Euler screened Poisson equation Eqs. (20)–(22) (`IsImplicitEulerConcStep`, bounded-$C^2$ inversion `eq_sipfConcentrationStepExact_of_isImplicitEulerConcStep`, positive-mass witness `sipfConcentrationStepExact_positive_mass_witness`), 3D Yukawa Green's function `sipfGreen3D`, Fourier transform `integral_cexp_neg_inner_mul_sipfGreen3D`, exact semi-discrete spectral update `integral_cexp_neg_inner_mul_sipfConcentrationStepExact`, integer frequency box `sipfFreqSet`, vanishing-$\varepsilon$ elliptic limits, collocation grid `sipfGridPoint`, sub-cell shift `sipfSpatialShift` with uniform $\frac{\sqrt{3} L}{2 H}$ pole-avoidance bound (`norm_shifted_sub_gridPoint_ge`), Euler-Maruyama / Alg. 2 / Alg. 3 updates with $L^{-3}$-normalized field reconstruction `sipfReconstructField`, off-grid shifted center and regular-tetrahedron cluster disjointness (`dist_tetrahedronCenter_eq_sqrt_three`, `disjoint_tetrahedron_balls`), and Section 3 formalization notes counterexamples. |
| `Papers/arxiv-2309.13554/SIPFStability.lean` | Sec. 3, *Numerical Stability* (lines 406–427, Eq. (32)) & Sec. 4.2 (Eq. (41), lines 532–537) | Empirical Fourier mass bound $\|\hat{\rho}_n(\omega)\| \le |M|$ (`norm_sipfEmpiricalFourier_le`), geometric contraction $\|\hat{c}_n(\omega)\| \le M_c + A_c^n (\|\hat{c}_0(\omega)\| - M_c)$ (`norm_sipfConcentrationStepSeq_le`), uniform particle-empirical stability (`norm_sipfConcentrationStepSeq_empirical_le`), uniform shifted-quadrature gradient and drift bounds (`norm_gradient_sipfGreen3D_shifted_le`, `norm_sipfShiftedFieldDrift_le`), almost-sure pairwise non-collision under independent Gaussian increments (`ae_pairwise_ne_sipfAlg2ParticleStep`), computational-box Fourier zero-mode extraction (`integral_sipfFourierSeries_box`, `integral_sipfReconstructField_box`), trajectory-independent zero-mode recursion (`sipfConcentrationStepSeq_zero_empirical`), coupled multi-step trajectory `sipfAlg3Trajectory`, and explicit first-order $O(\delta t)$ error bounds on `totalConcentrationRelL2Error` (`totalConcentrationRelL2Error_sipfTotalConcApprox_le_of_pos`, `totalConcentrationRelL2Error_alg3Trajectory_le_of_pos`). |
| `Papers/arxiv-2309.13554/BlowupAsymptotics.lean` | Sec. 4.1 (Eqs. (35)–(37), L476–493) | Exact 3D ball integrals $2\pi \ln(1 + R^2 / k^2)$ and $4\pi(R - k \arctan(R / k))$ for the $\|x\|^{-2}$ and $\delta(x)$ concentration integrands, Euclidean ball inclusions for the truncated frequency box $[-\frac{\pi}{L}(\frac{H}{2} - 1), \frac{\pi}{L}\frac{H}{2}]^3$, explicit two-sided $\Theta(\ln H)$ and $\Theta(H)$ bounds (`integral_sipfFreqBox_invNormSq_log_bounds`, `integral_sipfFreqBox_delta_bounds`), and asymptotic ratio divergence (`delta_dominates_invNormSq_asymptotic`). |

Shared reusable Fourier-multiplier, bounded-$C^2$ whole-space resolvent inversion, and 3D gradient properties of the Yukawa resolvent kernel live in `PaperLib/Analysis/PDE/CoulombEigenfunction/YukawaFourier.lean`.
