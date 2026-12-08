# On Rate of Convergence for Universality Limits (`arXiv:2306.13722v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Roman Bessonov, *"On rate of convergence for universality limits"*,
`arXiv:2306.13722v1` (`RatesArxiv.tex`).

## Formalization Notes

The notes below record minor statement and proof discrepancies encountered while formalizing
`RatesArxiv.tex` (`arXiv:2306.13722v1`), together with the corresponding Lean counterexamples and
repairs in `namespace Papers.arxiv_2306_13722`. Both main theorems of the paper — **Theorem 1**
(Section 1, lines 100–106) and **Theorem 2** (Section 1, lines 108–119) — hold as stated.

### 1. Endpoint Chord Band in Lemma 4 and Disk Inclusion at Line 448

- **Compiled location**: `RatesArxiv.tex` (`arXiv:2306.13722v1`), Section 2, proof of Lemma 4
  (lines 309–316) and proof of Lemma 7 (line 448).
- **Observation**: Lemma 4 and Lemma 6 select arc endpoints
  $\xi_\pm \in \mathbb{T}$ satisfying $1 - r \le |\xi_\pm - \zeta| \le 2(1 - r)$, and line 448
  states that under these bounds the closed disk $B(\zeta, 1 - r) = \{z \in \mathbb{C} : |z - \zeta| \le 1 - r\}$
  is contained in the open sector-annulus domain $\Omega(\xi_\pm, r)$. When $|\xi_\pm - \zeta| = 1 - r$
  (for example at $\zeta = 1$, $r = 3/4$, $\xi_\pm = e^{\pm i\theta}$ with $|\xi_\pm - 1| = 1/4$),
  $\xi_+$ lies in $B(\zeta, 1 - r) \setminus \Omega(\xi_\pm, r)$, and points of the open disk
  $\{z : |z - \zeta| < 1 - r\}$ lie outside $\overline{\Omega(\xi_\pm, r)}$. In addition, at
  lines 313–316 of the proof of Lemma 4, permitting $|\xi_\pm - \zeta| = 2(1 - r)$
  places $\xi_\pm$ on the boundary of $G = \mathbb{T} \cap B(\zeta, 2(1 - r))$, where the exterior
  Poisson ratio $\sup_{\rho \in [r, 1)} P_{\rho\xi_\pm}(u) / P_\lambda(u)$ is unbounded on
  $\mathbb{T} \setminus G$.
- **Counterexample and formalization**: `erratum_line448_closedBall_not_subset_omega` in
  `Papers/arxiv_2306_13722/ContourGeometry.lean` exhibits both $B(1, 1 - r) \not\subseteq \Omega$
  and $\{z : |z - 1| < 1 - r\} \not\subseteq \overline{\Omega}$ at $r = 3/4$. Selecting $\xi_\pm$
  inside the strict sub-band $[1 - r, \frac{3}{2}(1 - r)] \subset [1 - r, 2(1 - r)]$ preserves
  positive arc measure while keeping $\xi_\pm$ uniformly separated from $\mathbb{T} \setminus G$
  (`exists_arc_endpoints_norm_le_of_integral_poissonKernel_le`, `hardyOne_contourGamma_bound`) and
  guarantees the inner-disk inclusion $B(\zeta, \frac{23}{25}(1 - r)) \subseteq \Omega(\xi_\pm, r)$
  (`closedBall_subset_contourOmega`), which contains $B(\zeta, 1 - |\lambda|) = B(\zeta, (1 - r)/2)$.

### 2. Lower Bound on $1 - r$ in Lemma 7 (Line 461)

- **Compiled location**: `RatesArxiv.tex` (`arXiv:2306.13722v1`), Section 2, Lemma 7
  (lines 441–475, specifically line 461).
- **Observation**: Lemma 7 assumes the hypotheses of Lemma 6 (namely
  $1/2 \le 1 - A/n \le r < 1$ with $1 - r = 2(1 - |\lambda|)$, and $\eta \le \eta_0(A)$) and
  concludes
  $|\overline{\tilde b_n(z_1)}\,\tilde b_n(z_2) - \overline{z_1}^n z_2^n| \lesssim e^{4A}\sqrt{\eta}\,|1 - \bar z_1 z_2|\,n$
  for $z_1, z_2 \in B(\zeta, 1 - |\lambda|)$. Line 461 writes
  $|1 - \bar z_1 z| \gtrsim 1 - |\lambda| \ge \frac{1 - r}{2} \gtrsim n^{-1}$, whereas the hypothesis
  $1 - A/n \le r$ bounds $1 - r$ from above ($1 - r \le A/n$) rather than from below. Fixing $n = 2$
  and $A = 1$ on the Szegő probability measure $\mu = \frac{1 - |1/4|^2}{|1 - \xi/4|^2}\,\mathrm{d}m$
  and letting $\lambda \in (3/4, 1)$ approach $1$ makes $(1 - r)^{-1}$ arbitrarily large while all
  hypotheses of Lemma 6 and Lemma 7 hold with $\eta \to 0$.
- **Counterexample and formalization**: `erratum_l9_requires_lower_bound_one_sub_r` in
  `Papers/arxiv_2306_13722/ContourMaximal.lean` refutes the linear-in-$n$ bound without a lower
  bound on $1 - r$. `blaschke_gram_diff_le_div_one_sub` proves the unconditional bound with
  $(1 - r)^{-1}$ in place of $n$, `blaschke_gram_diff_le` deduces the linear-in-$n$ bound under
  $c_0 / n \le 1 - r$, and combining the core scale $\delta \ge \frac{4}{5n}$
  (`universality_rate_core_scale` in `Papers/arxiv_2306_13722/DesingularizedKernel.lean`) with
  polynomial maximum-modulus interpolation and Harnack–Jensen entropy monotonicity on
  $0 < \delta < \frac{4}{5n}$ proves **Theorem 1 verbatim as stated**
  (`universality_rate_szego` and `universality_rate_szego_div` in
  `Papers/arxiv_2306_13722/UniversalityRate.lean`).

### 3. Global $\log w \in L^1(\mathbb{T} \setminus I)$ Dependence in Theorem 2 (Line 118)

- **Compiled location**: `RatesArxiv.tex` (`arXiv:2306.13722v1`), Section 1, Theorem 2 (lines
  118–119) and Section 3 (line 545).
- **Observation**: Line 118 remarks that the implied constants in Theorem 2 depend on $s$, the
  diameter of $I$, $w(\zeta)$, and the local Hölder constants on $I$. As shown in line 545 of the
  proof, the exterior Poisson contribution on $\mathbb{T} \setminus I$ is proportional to
  $(1 - \rho)\int_{\mathbb{T} \setminus I} (|e^u - 1| + |u|)\,\mathrm{d}m$. Keeping $\zeta = 1$,
  $I = \overline{B}_{\mathbb{T}}(1, 1/2)$, $w(\zeta) = 1/2$, $s = 2$, and the restriction $w|_I$
  fixed while varying $w$ on $\mathbb{T} \setminus I$ makes $\int_{\mathbb{T} \setminus I} |\log w|\,\mathrm{d}m$
  arbitrarily large and forces $\mathcal{K}_\mu(\rho\zeta) / (1 - \rho)$ above any prescribed
  constant $C$ near $\rho = 1$.
- **Counterexample and formalization**: `erratum_t2_constants_depend_on_log_L1` in
  `Papers/arxiv_2306_13722/EntropyRates.lean` proves this global dependence for every $C \in \mathbb{R}$.
  For each fixed absolutely continuous Szegő probability measure $\mu = w\,\mathrm{d}m$, $\log w$
  is globally $m$-integrable by definition of the Szegő class, so the two-sided asymptotic relation
  $\mathcal{K}_\mu(\rho\zeta) \sim \dots$ of Theorem 2 holds without extra hypotheses
  (`szegoEntropy_radial_asymp_of_holder`, `szegoEntropy_radial_asymp_of_ac_holder`).

### 4. Intermediate Formulas in the Section 4 Poisson-Kernel Example (Example 1)

- **Compiled location**: `RatesArxiv.tex` (`arXiv:2306.13722v1`), Section 4, Example 1,
  lines 652, 666–668, and 721.
- **Observations**:
  1. Line 652 writes $\sum_{k=0}^{n-1} |\phi_k(z)|^2 = \sum_{k=0}^{n-1} \frac{|z^k - \bar\lambda z^{k-1}|^2}{1 - |\lambda|^2} = \frac{|z - \bar\lambda|^2}{|z|^2(1 - |\lambda|^2)} \frac{1 - |z|^{2n}}{1 - |z|^2}$, applying the $k \ge 1$ formula at $k = 0$ where $\phi_0(z) = 1$.
  2. Lines 666–668 factor $(1 - |z|^2)$ out of $|z - \bar\lambda|^2 - |z|^2|\zeta - \bar\lambda|^2$
     and assert $|z - \bar\lambda|^2 - |z|^2|\zeta - \bar\lambda|^2 \gtrsim (1 - |z|^2)|\lambda|^2 \gtrsim 1/n$;
     for $\lambda = 1/2$, $\zeta = 1$, $z = 9/10$ the left-hand side is negative, and along
     $z_n = 1 - 1/n$ with $\lambda = (1 + i)/2$, $\zeta = 1$ it equals $\frac{1}{2} n^{-2}$.
  3. Line 721 writes $\sup_{|u|, |v| \le 1} |\delta_n(u, v)| \le 1/n$ in place of $\lesssim 1/n$,
     whereas at $\lambda = 1/2$, $\zeta = 1$, $n \cdot \mathrm{Re}\,\delta_n(1, 1) \to 2 > 1$.
- **Counterexample and formalization**: Witnessed in `Papers/arxiv_2306_13722/PoissonExampleClosedBall.lean`
  by `erratum_line652_kernel_formula`, `erratum_line666_norm_sq_sub_neg`,
  `erratum_line666_re_match_sq_decay`, and `erratum_line721_poissonExampleDelta_gt_inv`. Using the
  exact Christoffel–Darboux identity (`opucReproKernel_poissonKernelCircleMeasure` in
  `PoissonExample.lean`) and evaluating at $(u, v) = (1, -1)$ when $\mathrm{Im}(\lambda\zeta) \ne 0$
  and $(u, v) = (1, 1)$ when $\mathrm{Im}(\lambda\zeta) = 0$ establishes the full Example 1
  asymptotic rate $\sup_{|u|, |v| \le 1} |\delta_n(u, v)| \asymp 1/n$ (`poissonExample_sup_asymp`,
  `poissonExample_sup_asympℂ`) as well as the Section 1 Euclidean closed-ball formulation on
  $\overline{B}(\zeta, 1/n)$ (`poissonExample_closedBall_sup_asymp` in
  `PoissonExampleClosedBall.lean`).

## Source & Attribution

- **Title**: *On rate of convergence for universality limits*
- **Author(s)**: Roman Bessonov
- **Copyright**: Copyright © 2023 Roman Bessonov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13722 (`arXiv:2306.13722v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2306_13722/` and `Papers/arxiv_2306_13722/*.lean` live inside
`namespace Papers.arxiv_2306_13722` and are proved **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with no external megatheorem axioms and no open-conjecture
hypotheses:

- **Section 1 & Section 2 — Main Universality Rate (Theorem 1 and Lemmas 1–7)**:
  Quantitative rate of convergence
  $$\left|\frac{k_{\mu, n}(z_1, z_2)}{k_{\mu, n}(\zeta, \zeta)} - \frac{1 - \overline{z_2}^n z_1^n}{n(1 - \overline{z_2} z_1)}\right| \le c\,e^{4A}\sup_{\rho \in [1 - \delta, 1)} \sqrt{\mathcal{K}_\mu(\rho\zeta)}$$
  for Szegő-class probability measures $\mu$ on $\mathbb{T}$, $A \ge 1$, $n \ge 10A$, $\zeta \in \mathbb{T}$,
  and $z_1, z_2 \in \overline{B}(\zeta, A/n)$ with $\delta = \max(|z_1 - \zeta|, |z_2 - \zeta|)$
  (`universality_rate_szego` on the continuous normalized free kernel ratio and
  `universality_rate_szego_div` when $1 - \overline{z_2} z_1 \ne 0$), together with uniform
  $O(1/n)$ convergence of the free kernel ratio to the sinc-exponential kernel
  $S(u, v) = (e^{u + \bar v} - 1)/(u + \bar v)$ (`norm_freeReproKernelRatio_sub_universalSincKernel_le`),
  almost-everywhere nontangential and radial convergence of $\mathcal{K}_\mu(z)$ to $0$
  (`tendsto_szegoEntropy_nontangential_ae`, `tendsto_szegoEntropy_radial_ae`), deterministic
  Lebesgue-point radial Poisson limits (`tendsto_integral_mul_poissonKernel_radial_of_isLebesguePoint`,
  `tendsto_szegoEntropy_radial_of_isLebesguePoint`) and deterministic pointwise/almost-everywhere
  universality (`tendsto_universality_limit_of_tendsto_szegoEntropy`,
  `tendsto_universality_limit_of_isLebesguePoint`, `ae_tendsto_universality_limit`), the
  $O(n^{-1/2})$ corollary for Poisson-kernel measures
  (`poissonKernelCircleMeasure_universality_rate_sqrt_inv`), and a self-contained proof of
  Geronimus Schur-wall entropy monotonicity (Lemma 2).
- **Section 1 & Section 3 — Radial Entropy Asymptotics (Theorem 2)**:
  Two-sided radial asymptotics of $\mathcal{K}_\mu(\rho\zeta)$ as $\rho \to 1^-$ across all three
  Hölder exponents $s > 1/2$ ($1 - \rho$), $s = 1/2$ ($(1 - \rho)|\log(1 - \rho)|$), and
  $0 < s < 1/2$ ($(1 - \rho)^{2s}$) (`szegoEntropy_radial_asymp_of_holder`,
  `szegoEntropy_radial_asymp_of_ac_holder`), plus equivalence of $\int_{\mathbb{T}} \log w\,\mathrm{d}m > -\infty$
  and $\log w \in L^1(m)$ (`integrable_log_rnDeriv_iff_lintegral_negPart_lt_top`).
- **Section 1 & Section 4 — Poisson-Kernel Example (Example 1)**:
  Exact Christoffel–Darboux formulas and sharp $1/n$ remainder rate both on Euclidean closed balls
  $\overline{B}(\zeta, 1/n)$ (`poissonExample_closedBall_sup_asymp`) and in exponential coordinates
  $\sup_{|u|, |v| \le 1} |\delta_n(u, v)| \asymp 1/n$ (`poissonExample_sup_asymp`,
  `poissonExample_sup_asympℂ`).
- **Section 5 — Sharpness Discussion**:
  Section 5 studies the open question of whether the $\sqrt{\mathcal{K}_\mu}$ exponent in Theorem 1
  is sharp on the candidate family $w_s(e^{i\theta}) = c_s e^{|\theta|^s}$ ($\theta \in (-\pi, \pi]$).
  All mathematical properties of $w_s\,\mathrm{d}m$ used in Sections 1 and 5 — global continuity and
  positivity on $\mathbb{T}$, normalization, Szegő-class membership, local two-sided Hölder bounds at
  $\zeta = 1$, and the discrete radial entropy asymptotics $\mathcal{K}_{w_s}(1 - 1/n) \asymp n^{-2s}$
  for $0 < s < 1/2$ (as well as $s = 1/2$ and $s > 1/2$) — are proved in `SharpnessExample.lean`.
  The heuristic MATLAB Toeplitz-inversion script and empirical log-slope plot (`EPS.eps`) in
  Section 5 are numerical experiments illustrating an explicitly open mathematical problem
  (`RatesArxiv.tex`, lines 150 and 724) and are not theorem claims.

See `## Formalization Notes` for formalization notes and counterexample witnesses on
intermediate steps in Sections 2, 3, and 4.

## Module Structure

### Paper Modules (`Papers/arxiv_2306_13722/`)

- `Papers/arxiv_2306_13722/` — Top-level umbrella re-exporting all paper modules.
- `Papers/arxiv_2306_13722/PoissonExample.lean` — Normalized free kernel ratio (`freeReproKernelRatio`),
  Section 4 (Example 1) Poisson-kernel reproducing-kernel formulas, and sharp
  $1/n$ remainder asymptotics in exponential coordinates.
- `Papers/arxiv_2306_13722/PoissonExampleClosedBall.lean` — Section 1 Euclidean closed-ball Poisson
  $1/n$ rate (`poissonExample_closedBall_sup_asymp`) and Section 4 formalization notes counterexamples.
- `Papers/arxiv_2306_13722/SchurWallBase.lean` — Perturbed Christoffel–Darboux invariance
  (Lemma 1 in `UnitCircleKernel`), Schur-wall holomorphic functions, and Geronimus
  perturbed measures (Lemma 2).
- `Papers/arxiv_2306_13722/SchurWall.lean` — Geronimus Schur-wall Szegő entropy inequality
  (Lemma 2), harmonic-logarithmic $L^2$ Poisson identity (Lemma 3),
  and Blaschke $L^2$ Poisson estimate (Lemma 5).
- `Papers/arxiv_2306_13722/ContourGeometry.lean` — Annular-sector contours $\Gamma$, $\Gamma^*$, and
  domain $\Omega$, circle-arc maximal endpoint selection (Lemma 4), inner-disk
  inclusion, and line 448 counterexample.
- `Papers/arxiv_2306_13722/ContourMaximal.lean` — Uniform contour and $\overline{\Omega}$ estimates
  (Lemma 6), off-diagonal Blaschke Gram bounds (Lemma 7), and
  line 461 counterexample.
- `Papers/arxiv_2306_13722/UniversalityDiskBounds.lean` — Almost-everywhere and Lebesgue-point radial
  Poisson boundary limits (equations (2)–(4)), deterministic radial entropy vanishing,
  literal $L^1$ contour endpoint wrapper (`hardyOne_contourGamma_bound`), radial entropy
  Harnack–Jensen scaling, and uniform perturbed-polynomial bounds on closed boundary disks.
- `Papers/arxiv_2306_13722/DesingularizedKernel.lean` — Holomorphic desingularized kernel error
  (`desingKernelError`), perturbed Blaschke quotient identity, and core-scale universality bound
  ($4/(5n) \le \delta_0 \le A/n$).
- `Papers/arxiv_2306_13722/UniversalityRate.lean` — Main quantitative universality rate
  (Theorem 1), deterministic and almost-everywhere universal sinc-exponential limit
  (equation (1)), Poisson $O(n^{-1/2})$ corollary, and joint non-vacuity witness.
- `Papers/arxiv_2306_13722/EntropyRates.lean` — Three-regime radial asymptotics of Szegő relative
  entropy for locally Hölder weights (Theorem 2) and global $\log w \in L^1$
  constant-dependence counterexample.
- `Papers/arxiv_2306_13722/SharpnessExample.lean` — Szegő logarithmic-integral characterization,
  Radon–Nikodym formulation of Theorem 2, and Section 1 / Section 5 candidate sharpness measures
  $w_s(e^{i\theta}) = c_s e^{|\theta|^s}$.

### Reusable Upstream Foundations (`PaperLib/`)

- `PaperLib.Analysis.Complex.HardySpace.HardyOne` — Vector-valued interior-disk Hardy space
  $H^1(\mathbb{D}; E)$ and Poisson integral representation/majorization over `circleLebesgueMeasure`.
- `PaperLib.Analysis.Complex.HardySpace.ArcMaximal` — Global doubling and weak-type $(1, 1)$
  maximal bounds on closed circle arcs, plus layer-cake Poisson-by-maximal estimates over
  `circleLebesgueMeasure`.
- `PaperLib.Analysis.OrthogonalPolynomials.CircleMeasure` — Normalized Haar probability measure
  `circleLebesgueMeasure` on `Circle` and Poisson/Herglotz kernel identities.
- `PaperLib.Analysis.OrthogonalPolynomials.CircleFatou` — Fatou's nontangential and radial
  limit theorems on `Circle` for finite Borel measures and Lebesgue-point Poisson recovery.
- `PaperLib.Analysis.OrthogonalPolynomials.SzegoEntropy` — Szegő class `IsSzegoMeasure`, Szegő
  relative entropy `szegoEntropy`, Harnack–Jensen monotonicity, and almost-everywhere nontangential
  and radial convergence to zero.
- `PaperLib.Analysis.OrthogonalPolynomials.UnitCircleKernel` — Orthonormal OPUC, Christoffel–Darboux
  reproducing kernel, one-step perturbed Szegő polynomials, and Poisson-kernel OPUC formulas.
- `PaperLib.Analysis.OrthogonalPolynomials.CircleSecondKind` — Second-kind OPUC, Wronskian
  identities, and Herglotz integral remainder formulas.
