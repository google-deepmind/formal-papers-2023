# Bounds for Smooth Theta Sums with Rational Parameters (`arXiv:2306.11119`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of every compiled definition, lemma, proposition, theorem, and
corollary of Francesco Cellarosi and Tariq Osman, *Bounds for Smooth Theta Sums with Rational
Parameters* (`arXiv:2306.11119`), proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero extra axioms or megatheorems.

## Source & Attribution

- **Title**: *Bounds for smooth theta sums with rational parameters*
- **Author(s)**: Francesco Cellarosi, Tariq Osman
- **Copyright**: Copyright © 2023 Francesco Cellarosi, Tariq Osman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11119v2 (`arXiv:2306.11119v2`); DOI: https://doi.org/10.1016/j.jnt.2024.10.002; Journal of Number Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Overview

All results live inside `namespace Papers.arxiv_2306_11119` and are stated directly on canonical
shared types: `EuclideanSpace ℝ (Fin k)`, `SchwartzMap`, `UpperHalfPlane` (`ℍ`), `SL(2, ℝ)`,
`SL(2, ℤ)`, `ModularGroup.GammaTheta`, `AddCircle (1 : ℝ)`, `jacobiTheta₂`, `riemannZeta`, and
`ArithmeticFunction.jordanTotient`.

Every cited external analytic and group-theoretic ingredient used in the paper — including
multi-dimensional Poisson summation and $\Delta$-invariance of $|\Theta_f|$ (Marklof's "Jacobi
1–3"), regularity of Schwartz cut-offs, the rational $\Gamma_\theta$-orbit parity classification and
symmetries, the 1D Riemann zeta lattice tail bound and constant optimization, the Jordan-totient
enumeration of admissible rational pairs, and the $C^2$ window bound
$\kappa_\eta(\chi^{(N)}) \ll N^{\eta - 1}$ — is proved from first principles under standard Lean
axioms.

See [Formalization Notes](#formalization-notes) for concise notes on statement discrepancies and regularity
precisions observed in the compiled LaTeX source (the cusp-splitting inequality in
`background_material-01.tex`, the boundary-approach regime in Theorem 1.3, and pointwise continuity
in `IsRegularCutoff`), each backed by compiling Lean witnesses.

## Module Architecture

| Module | Summary |
| :--- | :--- |
| `Papers/arxiv-2306.11119/Basic.lean` | Additive character `eChar`, integer lattice `intVec`, closest-integer distance `distToInt`, Heisenberg group `HeisenbergRk`, Schrödinger representation `schrodingerOp`, affine group `AffineSL2`, Iwasawa decomposition `iwasawa_decomp`, geodesic/horocycle flows, `DeltaGroup`/`GammaGroup`, `phiTransform`, `kappaNorm`, `IsRegularCutoff`, `thetaSum`, `thetaMod`, and full/single-coordinate horocycle-lift identities (`thetaMod_horocycle_eq_thetaSum`, `thetaMod_shift_eq_thetaSum`, `thetaMod_shift_coord_eq_thetaSum`). |
| `Papers/arxiv-2306.11119/HeisenbergRegular.lean` | Integrability and continuity of regular cut-offs, monotonicity of `kappaNorm`, Heisenberg shift bound `kappaNorm_schrodingerOp_le` (Lemma 3.1, `kappa_shift`), projective composition cocycle `phiTransform_comp`, and regularity of Schwartz functions (`schwartzMap_isRegularCutoff`, `schwartzMap_real_isRegularCutoff`). |
| `Papers/arxiv-2306.11119/AffineDomainOrbits.lean` | Generation of `ModularGroup.GammaTheta`, fundamental domain `fundDomainGammaClosed` and uniqueness `fundDomainGamma_unique` (Proposition 3.3, `fund-dom-gamma`), two-cusp split `fundDomainInfty`/`fundDomainOne` and literal-split witnesses, orbit infimum `mFun`, rational orbit classification and symmetries (`Uset_Vset_empty_iff`, `mFunOne_symm`, `mFunOne_ge_inv_two_m`, `mFunOne_pos_iff_Uset_Vset_empty`), and Jordan-totient enumeration (`card_goodRationalPairs_eq_jordanTotient`, `jordanTotient_two_bounds`). |
| `Papers/arxiv-2306.11119/GaussianAndWindow.lean` | 1D Gaussian `gaussian1D`, rotational invariance `norm_phiTransform_gaussian1D`, exact `kappaNorm` formulas in both regimes $\eta \le 2\pi$ and $\eta \ge 2\pi$, identification with Mathlib's `jacobiTheta₂`, 1D Riemann zeta bound `oneDim_theta_series_le_zeta`, and attainment/positivity of `jacobiThetaMinConst`. |
| `Papers/arxiv-2306.11119/SmoothWindow.lean` | Unweighted 1D quadratic Weyl sum `sharpThetaSum`, explicit $C^2$ quintic Hermite window `smoothWindow`, realization identity `thetaSum_smoothWindow_eq_sharpThetaSum`, and uniform regularity bound `exists_kappaNorm_smoothWindow_bound` ($\kappa_\eta(\chi^{(N)}) \le 156\,N^{\eta - 1}$ for $\eta \in (1, 2]$). |
| `Papers/arxiv-2306.11119/ThetaInvariance.lean` | Multi-dimensional lattice summability, multi-dimensional Poisson summation (`poisson_summation_euclidean`), invariance of `thetaMod` under `DeltaGroup` and `GammaGroup` (Theorem 3.2, `theorem-Jacobi-1-2-3`), and continuity-necessity witness `pointSpike_not_thetaMod_invariant`. |
| `Papers/arxiv-2306.11119/UniformBounds.lean` | Lattice series constant `latticeSeriesConst`, closest-integer cardinality and tail bounds (Remark 4.2, `remark-size-constant`), Lemma 4.1 (`L2.1Bdd`, `thetaMod_le_of_im_ge_half`), Corollaries 4.3/4.4 (`corFinfty`/`corFone`), literal-split counterexample `corFinfty_literal_counterexample`, orbit constant `orbitConst`, Theorem 4.5 (`bounded-sums-chapter-5`, `thetaSum_bound_of_mFun_pos`, `thetaSum_bound_inf_eta`, `thetaSum_bound_of_mFun_pos_large_N`), and 1D zeta specialization `thetaMod_le_zeta_of_mFunOne_ge`. |
| `Papers/arxiv-2306.11119/MainBounds.lean` | Main Theorem for regular cut-offs (`main_theorem_regular_coord`, `main_theorem_regular_coord_explicit`, `main_theorem_regular_coord_large_N`, `main_theorem_regular`, `main_theorem_regular_explicit`, `main_theorem_regular_large_N`), explicit 1D constant (`oneDim_regular_explicit_bound`), Main Theorem for Schwartz cut-offs (`main_theorem_schwartz_real`, `main_theorem_schwartz_real_inf_const`, `main_theorem_schwartz`), 1D Schwartz corollary (`main_corollary_one_dim`, `main_corollary_one_dim_inf_const`, `main_corollary_one_dim_real`), classical Jacobi theta bound (`jacobiTheta₂_bound_explicit`, `jacobiTheta₂_bound`, `jacobiTheta₂_unbounded_as_im_tendsto_top`), sharp Weyl sum estimate (`sharpThetaSum_bound`), and concrete non-vacuity theorems (`nonvacuity_one_dim_m3`, `nonvacuity_two_dim_schwartz`). |
| `Papers/arxiv_2306_11119/` | Root export module re-exporting all eight modules. |

## Source-to-Lean Correspondence

| Compiled TeX Result | Lean Declaration(s) (`Papers.arxiv_2306_11119`) |
| :--- | :--- |
| Theorem 1.1 (`thm:main-thm-intro`, `introduction.tex`) | `main_theorem_schwartz_real`, `main_theorem_schwartz_real_inf_const`, `main_theorem_schwartz` |
| Corollary 1.2 (`cor:main-cor-intro`, `introduction.tex`) | `main_corollary_one_dim`, `main_corollary_one_dim_inf_const`, `main_corollary_one_dim_real` |
| Theorem 1.3 (`thm:jacobi-theta-bound-intro`, `introduction.tex` & `theta-function-bounds.tex`) | `jacobiTheta₂_bound_explicit`, `jacobiTheta₂_bound` |
| Lemma 3.1 (`kappa_shift`, `background_material-01.tex`) | `isRegularCutoff_schrodingerOp`, `kappaNorm_schrodingerOp_le`, `kappaNorm_schrodingerOp_le_of_lt` |
| Theorem 3.2 (`theorem-Jacobi-1-2-3`, `background_material-01.tex`) | `thetaMod_invariant_DeltaGroup`, `thetaMod_invariant_GammaGroup` |
| Proposition 3.3 (`fund-dom-gamma`, `background_material-01.tex`) | `exists_gamma_smul_mem_fundDomainGammaClosed`, `fundDomainGamma_unique`, `fundDomainGamma_interior_unique` |
| Lemma 4.1 (`L2.1Bdd`, `uniform-bounds-v1.tex`) | `thetaMod_le_of_im_ge_half` |
| Remark 4.2 (`remark-size-constant`, `uniform-bounds-v1.tex`) | `closestIntSet_ncard_bounds`, `latticeSeries_sub_closest_le` |
| Corollary 4.3 (`corFinfty`, `uniform-bounds-v1.tex`) | `thetaMod_le_of_mem_fundDomainInfty` (and literal-split counterexample `corFinfty_literal_counterexample`) |
| Corollary 4.4 (`corFone`, `uniform-bounds-v1.tex`) | `thetaMod_le_of_mem_fundDomainOne` |
| Theorem 4.5 (`bounded-sums-chapter-5`, `key-ingredients.tex`) | `thetaSum_bound_of_mFun_pos`, `thetaSum_bound_inf_eta`, `exists_thetaSum_bound_of_mFun_pos` |
| Remark 4.6 (`remark:remove-explicit-dependence-upon-vecbeta`, `key-ingredients.tex`) | `thetaSum_bound_of_mFun_pos_large_N` |
| Proposition 4.7 (`set-K-classification`, `study-of-the-orbits.tex`) | `Uset_Vset_empty_iff`, `Uset_Vset_empty_iff_of_fract` |
| Proposition 4.8 (`orbit-symmetries`, `study-of-the-orbits.tex`) | `mFunOne_symm` |
| Theorem 4.9 (`thm:main-theorem`, `study-of-the-orbits.tex`) | `main_theorem_regular_coord`, `main_theorem_regular_coord_explicit`, `main_theorem_regular`, `main_theorem_regular_explicit` |
| Remarks 4.10–4.11 (`remark:k=1`, `remark:additional-assumption2`, `study-of-the-orbits.tex`) | `oneDim_regular_explicit_bound`, `oneDim_regular_explicit_bound_large_N`, `main_theorem_regular_coord_large_N`, `main_theorem_regular_large_N` |
| Remark 5.1 (`abundance-of-pairs-with-same-bound`, `theta-function-bounds.tex`) | `card_goodRationalPairs_eq_jordanTotient`, `jordanTotient_two_bounds` |
| Corollary 5.2 (`cor:S_N-bound`, `theta-function-bounds.tex`) | `sharpThetaSum_bound` |

## Formalization Notes

This note records concrete statement discrepancies and typographical slips observed in the compiled
LaTeX source of Francesco Cellarosi and Tariq Osman, *Bounds for Smooth Theta Sums with Rational
Parameters* (`arXiv:2306.11119`), together with their Lean 4 resolutions and compiling witnesses.

### 1. Two-Cusp Split of $\mathcal{F}_\Gamma$ and Corollary 4.3 (`corFinfty`)

- **Source locations**: `background_material-01.tex` lines 475–476
  (the cusp-splitting definitions `F-infty-def`–`F-one-def`) and `uniform-bounds-v1.tex`
  lines 52–67 (Corollary 4.3, `corFinfty`).
- **Discrepancy**: The fundamental domain $\mathcal{F}_{\Gamma_\theta}$ is defined as
  $\{z \in \mathfrak{H} : |z| > 1,\, |z - 2| > 1,\, 0 \le \mathrm{Re} z < 2\}$, which has
  cusps at $i\infty$ and at $1$. The cusp-splitting equations (`F-infty-def`–`F-one-def`) write the split
  into $\mathcal{F}_\Gamma^{(\infty)}$ and $\mathcal{F}_\Gamma^{(1)}$ using the circle $|z| = 1$
  (`|z| ≥ 1` vs. `|z| < 1`). Because every $z \in \mathcal{F}_{\Gamma_\theta}$ already satisfies
  $|z| > 1$:
  1. The literal cusp-$1$ region $\mathcal{F}_\Gamma^{(1)}$ is empty (`fundDomainOneLiteral_eq_empty`
     in `Papers/arxiv-2306.11119/AffineDomainOrbits.lean`).
  2. Points $z = 1 + i\varepsilon$ ($\varepsilon > 0$) approaching the cusp at $1$ remain inside the
     literal region $\mathcal{F}_\Gamma^{(\infty)}$ (`one_add_eps_I_mem_fundDomainInftyLiteral`),
     violating the height lower bound $\mathrm{Im} z \ge \tfrac{1}{2}$ used in the proof of
     Corollary 4.3 (`corFinfty`).
  3. Consequently, the literal statement of Corollary 4.3 (`corFinfty`) fails for the 1D Gaussian
     $f(w) = e^{-\pi w^2} \in \mathcal{S}_\eta(\mathbb{R})$ ($\eta > 1$) at $\xi = (0, \tfrac{1}{2})$
     and $z = 1 + i\varepsilon$ as $\varepsilon \to 0^+$, since $|\Theta_f(1 + i\varepsilon, 0; (0, \tfrac{1}{2}))| = \varepsilon^{1/4}\sum_{n \in \mathbb{Z}} e^{-\pi\varepsilon(n - 1/2)^2} \to \infty$
     while $C(1, \tfrac{1}{2}, \eta)\,\kappa_\eta(f)$ is finite (`corFinfty_literal_counterexample`
     in `Papers/arxiv-2306.11119/UniformBounds.lean`).
- **Resolution**: Splitting $\mathcal{F}_\Gamma$ along the circle $|z - 1| = 1$ (`|z - 1| ≥ 1` for
  `fundDomainInfty` and `|z - 1| < 1` for `fundDomainOne`) isolates the cusp at $1$, yields both
  intended height bounds $\mathrm{Im} z \ge \tfrac{1}{2}$ on `fundDomainInfty`
  (`im_ge_half_of_mem_fundDomainInfty`) and $\mathrm{Im}(\rho \cdot z) \ge \tfrac{1}{2}$ on
  `fundDomainOne` (`im_rhoCuspOne_ge_half_of_mem_fundDomainOne`), and makes both Corollaries
  4.3 (`corFinfty`) and 4.4 (`corFone`) hold with their stated constants
  (`thetaMod_le_of_mem_fundDomainInfty`, `thetaMod_le_of_mem_fundDomainOne`).

### 2. Boundary-Approach Domain in Theorem 1.3 (`thm:jacobi-theta-bound-intro`)

- **Source location**: `introduction.tex` lines 37–48 (Theorem 1.3,
  `thm:jacobi-theta-bound-intro`) and `theta-function-bounds.tex`
  lines 36–88.
- **Discrepancy**: The preceding sentence in `introduction.tex` (line 37) specifies "When $w$
  approaches the boundary in $\mathfrak{H}$" and the proof in `theta-function-bounds.tex` (lines
  79–84) sets $N = \varepsilon^{-1/2}$ and applies Remark 4.11 (`remark:additional-assumption2`,
  $N \ge |\beta|$) using $(\alpha, \beta) \in \mathbb{R}^2/\mathbb{Z}^2$ (a representative with
  $|\beta| \le 1$), which requires $0 < \varepsilon \le 1$ (or more generally
  $\varepsilon \beta^2 \le 1$). Without an upper bound on $\varepsilon$, the displayed inequality
  $|\vartheta_3(\alpha + \beta x, x + i\varepsilon)| \le C \varepsilon^{-1/4}$ fails for large
  $\varepsilon$, since $\vartheta_3(\alpha + \beta x, x + i\varepsilon) \to 1$ as
  $\varepsilon \to \infty$ while $C \varepsilon^{-1/4} \to 0$
  (`jacobiTheta₂_unbounded_as_im_tendsto_top` in `Papers/arxiv-2306.11119/MainBounds.lean`).
- **Resolution**: `jacobiTheta₂_bound_explicit` proves the exact bound with constant
  `jacobiThetaMinConst m` for all $0 < \varepsilon$ with $\varepsilon \beta^2 \le 1$, and
  `jacobiTheta₂_bound` specializes this to all torus representatives $|\beta| \le 1$ and all
  $0 < \varepsilon \le 1$ with a constant depending only on $m$.

### 3. Pointwise Continuity Requirement in $\mathcal{S}_\eta(\mathbb{R}^k)$ (`IsRegularCutoff`)

- **Source location**: `background_material-01.tex` lines 236–238
  (the definition of `S_η(ℝ^k)`, `def-S_eta`) and lines 383–398 (Theorem 3.2, `theorem-Jacobi-1-2-3`).
- **Discrepancy / Formalization precision**: In the source, $\mathcal{S}_\eta(\mathbb{R}^k)$ is
  written as $\{f : \mathbb{R}^k \to \mathbb{R} : \kappa_\eta(f) < \infty\}$, implicitly working
  with continuous representatives of $L^2(\mathbb{R}^k)$ functions so that pointwise Poisson
  summation applies to the lattice series defining $\Theta_f$. For arbitrary pointwise functions
  $f : \mathbb{R}^k \to \mathbb{C}$, the finiteness condition $\kappa_\eta(f) < \infty$ alone does
  not imply $\Delta$-invariance of $|\Theta_f|$: the single-point indicator
  $f = \mathbf{1}_{\{0\}}$ on $\mathbb{R}$ satisfies $\kappa_\eta(f) = 1 < \infty$ for every
  $\eta \in \mathbb{R}$ (since $f_\phi \equiv 0$ whenever $\sin\phi \neq 0$ by Lebesgue
  integration), yet
  $|\Theta_f(i, 0; (0, 0))| = 1 \neq 0 = |\Theta_f(\rho_1 \cdot (i, 0; (0, 0)))|$
  (`pointSpike_not_thetaMod_invariant` in `Papers/arxiv-2306.11119/ThetaInvariance.lean`).
- **Resolution**: `IsRegularCutoff η f` in `Papers/arxiv-2306.11119/Basic.lean` explicitly records
  `Continuous f ∧ BddAbove (Set.range (kappaWeight η f))`. Every cut-off used in the paper —
  Schwartz functions (`schwartzMap_isRegularCutoff`, `schwartzMap_real_isRegularCutoff`), the 1D
  Gaussian (`isRegularCutoff_gaussian1D`), the compactly supported $C^2$ window
  (`isRegularCutoff_smoothWindow`), and all Schrödinger translates thereof
  (`isRegularCutoff_schrodingerOp`) — is continuous and satisfies this standing regularity
  condition automatically.

### 4. Minor Typographical Slips in Compiled Proofs and Definitions

The following localized typographical slips in the compiled TeX do not alter any theorem
conclusions and are handled directly in the Lean formalization:

- **Factor order for $\rho$ in Corollary 4.4 (`corFone`)** (`uniform-bounds-v1.tex` line 81):
  The element $\rho = (\begin{smallmatrix} 0 & 1 \\ -1 & 1 \end{smallmatrix}; (\mathbf{0}, \mathbf{s}))$
  equals $\rho_1^{-1}\rho_2^{-1}$ (`rhoCuspOne_def`, `rhoCuspOne_vec_snd` in
  `AffineDomainOrbits.lean`) rather than $\rho_2^{-1}\rho_1^{-1}$.
- **Generator expression for $\gamma_2$** (`background_material-01.tex` line 422):
  The formula $\gamma_2 = \rho_1^2 \rho_{\mathbf{u}, \mathbf{0}} = (\begin{smallmatrix} 1 & 2 \\ 0 & 1 \end{smallmatrix}; \mathbf{0})$
  is a slip for $\rho_2^2 \rho_{\mathbf{u}, \mathbf{0}}$ (`gamma2_eq_rho2_sq_mul_rhoInt` in
  `Basic.lean`).
- **Heisenberg shift angle and dimension threshold in Lemma 3.1 (`kappa_shift`)**
  (`background_material-01.tex` lines 289 and 310–320):
  1. For $k_\phi = \begin{pmatrix} \cos\phi & -\sin\phi \\ \sin\phi & \cos\phi \end{pmatrix}$ and
     $[W(\mathbf{a}, \mathbf{b}, c)f](\mathbf{w}) = e(c - \tfrac{1}{2}\mathbf{a}\cdot\mathbf{b} + \mathbf{a}\cdot\mathbf{w}) f(\mathbf{w} - \mathbf{b})$,
     the spatial shift in $|[W(h)f]_\phi(\mathbf{w})|$ is $\mathbf{a}\sin\phi + \mathbf{b}\cos\phi$
     (reducing to $|f(\mathbf{w} - \mathbf{b})|$ at $\phi = 0$), rather than
     $\mathbf{a}\cos\phi + \mathbf{b}\sin\phi$ (`norm_phiTransform_schrodingerOp` in
     `HeisenbergRegular.lean`). Because $\|\mathbf{a}\sin\phi + \mathbf{b}\cos\phi\|^2 \le \|\mathbf{a}\|^2 + \|\mathbf{b}\|^2$
     is symmetric in $\mathbf{a}$ and $\mathbf{b}$, the conclusion of Lemma 3.1 (`kappa_shift`) is
     unchanged.
  2. In dimension $k \ge 2$, integrability of $f \in \mathcal{S}_\eta(\mathbb{R}^k)$ requires
     $\eta > k$ (as stated on line 239) rather than $\eta > 1$ (line 289); `kappaNorm_schrodingerOp_le`
     holds for all $\eta \ge 0$ given `Integrable f`, and `kappaNorm_schrodingerOp_le_of_lt`
     specializes to $\eta > k$.
- **Positive-integer convention for $\mathbb{N}$**:
  Throughout the paper ($S_N^f$, $N^{-2}$, and the step "using the trivial lower bound $N \ge 1$" in
  `key-ingredients.tex` line 190), $\mathbb{N}$ denotes $\{1, 2, \dots\}$; the Lean statements
  explicitly record `0 < N` (`N : ℕ`).
- **Proof step for the $\beta_i$-only constant in Theorem 4.9 (`thm:main-theorem`)**
  (`study-of-the-orbits.tex` lines 46–55): The statement of Theorem 4.9 (`thm:main-theorem`) is
  true as stated (with implied constant depending only on the smallest $|\beta_i|$ among admissible
  coordinates, independent of the remaining coordinates of $\vec{\beta}$), although the brief proof
  in `study-of-the-orbits.tex` cites Theorem 4.5 (`bounded-sums-chapter-5`), whose full-vector
  Schrödinger shift gives a constant depending on $\|\vec{\beta}\|$. Shifting only along the
  admissible coordinate $i$ (`thetaMod_shift_coord_eq_thetaSum` in `Basic.lean`) directly proves the
  stronger single-coordinate statement (`main_theorem_regular_coord_explicit` and
  `main_theorem_regular_coord` in `MainBounds.lean`).
- **Minor typographical slips in Section 5** (`theta-function-bounds.tex` lines 77 and 131–132,
  `introduction.tex` line 35): Line 77 omits the factor $\pi$ in the denominator of
  $(\tfrac{\eta}{2\pi})^{\eta/2}$ (correct in the Gaussian $\kappa_\eta$ formula `formula-kappa-eta-gaussian` on line 63);
  lines 131–132 write $2q$ for $2m$ and $(1 + \beta)^\eta$ for $(1 + \beta^2)^{\eta/2}$; and
  `introduction.tex` line 35 omits $i$ in $\pi i n^2 w$ (present in `theta-function-bounds.tex`
  line 19). All Lean statements use the mathematically exact formulas.
