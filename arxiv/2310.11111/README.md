# Nonlocal Degenerate Isaacs Operators: Hölder Regularity (`arXiv:2310.11111v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Nonlocal degenerate Isaacs operators: Hölder regularity* by Isabeau Birindelli, Giulio Galise, and Yannick Sire (`arXiv:2310.11111v1`, 2023; published in *Mathematical Research Letters*, 2025).

## Source & Attribution

- **Title**: *Nonlocal degenerate Isaacs operators: Hölder regularity*
- **Author(s)**: Isabeau Birindelli, Giulio Galise, Yannick Sire
- **Copyright**: Copyright © 2023 Isabeau Birindelli, Giulio Galise, Yannick Sire (preprint `arXiv:2310.11111v1`; journal version published 2025; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.11111v1 (`arXiv:2310.11111v1`, 2023); DOI: https://doi.org/10.4310/mrl.260112002107 (*Mathematical Research Letters*, 2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source article. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every theorem, lemma, proposition, and corollary compiled in `main.tex` is formalized in `namespace Papers.arxiv_2310_11111` with zero `sorry`s and verified exclusively under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).
- Canonical shared carriers are reused across `Mathlib`, `TauCeti`, and `PaperLib`: `EuclideanSpace ℝ (Fin N)`, `TauCeti.HolderSpace` (`TauCeti.Analysis.Holder.Normed` and `TauCeti.PDE.holderSpaceOfHolderOnWith`), `Metric.domainDist`, `Metric.inwardSignedDist`, `Metric.setDist`, `MeasureTheory.supNorm`, `MeasureTheory.eLpNorm`, `Real.fracLaplacianConst`, `TauCeti.PDE.IsC1Domain`, `PDE.IsC2Domain`, and `PDE.c1InnerNormal`.
- Informal remarks on general truncated-Laplacian extensions (`J_{k,m}`) and asymptotic limits of $\varepsilon(s)$ as $s \to 1^-$ are prose remarks in `main.tex` and are not formalized as standalone theorems. Two minor source discrepancies are documented with counterexamples and repairs in [Formalization Notes](#formalization-notes): (1) the omitted $(1, c)$ integral term in Eq. (3.24) (Section 3, `main.tex:595`), and (2) the tubular $C^1$ signed-distance assertion in the proof of Lemma 2.2 (`main.tex:297`, refuted for bounded $C^1$ domains by `PDE.c1PinchedDisk` and repaired via local $C^1$ charts).

## Module Map

### Paper Modules (`Papers/arxiv_2310_11111/`)

| Module | Mathematical Content |
| :--- | :--- |
| [`Papers/arxiv_2310_11111/`](Papers/arxiv_2310_11111/) | Umbrella export of all paper modules |
| [`Defs.lean`](Papers/arxiv_2310_11111/Defs.lean) | Operators `secondDiff`, `directionalFracOp`, `isaacsOp`, `patchTest`; viscosity & exterior Dirichlet solution definitions; $C^2$ bounds, ellipticity, dilation invariance, classical consistency; $\lim_{s \to 1^-} \mathcal{I}_\xi u(x) = \langle D^2 u(x)\xi, \xi\rangle$ |
| [`ThresholdIntegral.lean`](Papers/arxiv_2310_11111/ThresholdIntegral.lean) | Threshold function $h_c(s)$, derivative formula, closed forms at $s = 1, \tfrac{1}{2}$, monotonicity of $s h_c(s)$, and unique root `thresholdS0 ∈ (1/2, 1)` |
| [`InteriorSignIntegral.lean`](Papers/arxiv_2310_11111/InteriorSignIntegral.lean) | Sign function $g_c(\alpha)$, right-hand limit and derivative at $0^+$, exact identity & counterexample at $\alpha = 1$, and exponent `holderExpOf s ∈ (0, s)` |
| [`InteriorSignConvexity.lean`](Papers/arxiv_2310_11111/InteriorSignConvexity.lean) | Parametric differentiation ($g_c'$, $g_c''$), strict convexity of $g_c$ on $(0, 2s)$, and unique root $\alpha^*(c, s)$ |
| [`IshiiLions.lean`](Papers/arxiv_2310_11111/IshiiLions.lean) | Concave radial second-difference bound and unified nonlocal Ishii–Lions variable-doubling contradiction (`0 ≤ L`) |
| [`InteriorRegularity.lean`](Papers/arxiv_2310_11111/InteriorRegularity.lean) | Quantitative interior $C^{0,\alpha}$ estimate (`interiorHolderConst`, `TauCeti.HolderSpace`) and local Hölder regularity |
| [`BarrierIntegrals.lean`](Papers/arxiv_2310_11111/BarrierIntegrals.lean) | 1D barrier integral `barrierIntegral1D s α` and sign trichotomy across $\alpha < s$, $\alpha = s$, $s < \alpha < 2s$ |
| [`BoundaryBarriers.lean`](Papers/arxiv_2310_11111/BoundaryBarriers.lean) | $C^1$ boundary distance blow-up, collar subsolution inequality for `domainDist Ω ^ α`, and boundary power-distance bound |
| [`GlobalRegularity.lean`](Papers/arxiv_2310_11111/GlobalRegularity.lean) | Global Hölder regularity `HolderWith`, `HolderOnWith`, and `TauCeti.HolderSpace` up to $\overline{\Omega}$ for Dirichlet solutions on bounded $C^2$ domains |
| [`SupersolIntegral.lean`](Papers/arxiv_2310_11111/SupersolIntegral.lean) | Radial supersolution kernel integral $c(\varepsilon)$ and negativity for small $\varepsilon \in (0, 1)$ |
| [`Supersolution.lean`](Papers/arxiv_2310_11111/Supersolution.lean) | Nonconstant bounded entire viscosity supersolutions $u_\varepsilon(x) = (1 + \|x\|)^{-\varepsilon}$ for $N \ge 2$ and $s \in (0, 1)$ |
| [`Liouville.lean`](Papers/arxiv_2310_11111/Liouville.lean) | Liouville theorem for bounded entire viscosity solutions ($s \in (s_0, 1)$) and smooth compactly supported radial $C^3$ Dirichlet solution on unit balls |

### Supporting Library Modules (`PaperLib/Analysis/`)

| Module | Mathematical Content |
| :--- | :--- |
| [`BoundaryGreen/DistanceCollar.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/BoundaryGreen/DistanceCollar.lean) | `PDE.IsC2Domain`, domain regularity hierarchy bridges, unit-ball witness, `PDE.c1InnerNormal`, and $C^1$ boundary distance blow-up |
| [`DistanceRegularity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/EllipticPDE/DistanceRegularity.lean) | Tubular $C^2$ regularity of `Metric.inwardSignedDist` and interior collar $C^2$ regularity of `Metric.infDist · Ωᶜ` on bounded $C^2$ domains |
| [`PinchedDiskCounterexample.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/EllipticPDE/PinchedDiskCounterexample.lean) | Planar bounded $C^1$ pinched-disk domain showing tubular differentiability of signed distance fails when $C^2$ is weakened to $C^1$ |

## Statement Correspondence

| Compiled Source Item (`main.tex`) | Primary Lean Declaration(s) |
| :--- | :--- |
| Eq. (1.6) (Section 1, Notations) | `secondDiff` |
| Eq. (1.1) & limit as $s \to 1^-$ (Section 1) | `directionalFracOp`, `tendsto_directionalFracOp_one_left` |
| Eq. (1.2) (Section 1) | `isaacsOp` |
| Eq. (1.3) (Section 1) | `IsViscositySubsolution`, `IsViscositySupersolution`, `IsViscositySolution` |
| Eq. (1.5) (Section 1) | `IsDirichletViscositySolution` |
| Theorem 1.1 & Eq. (1.4) | `holderOnWith_of_compactlyContained`, `norm_holderSpace_le_interiorHolderConst`, `local_holderOnWith_of_isViscositySolution`, `exists_threshold_local_holder`, `exists_threshold_interior_holder_estimate` |
| Theorem 1.2 | `holderWith_of_isDirichletViscositySolution`, `holderOnWith_closure_of_isDirichletViscositySolution`, `exists_holderSpace_closure_of_isDirichletViscositySolution`, `exists_holder_closure_of_isDirichletViscositySolution` |
| Theorem 1.3 & Theorem 5.1 | `abs_sub_le_div_rpow_of_entire_isViscositySolution`, `eq_of_entire_isViscositySolution`, `exists_const_of_entire_isViscositySolution`, `liouville_of_entire_isViscositySolution` |
| Lemma 2.1 & Eq. (2.1) | `hFunc`, `existsUnique_root_hFunc`, `thresholdS0`, `thresholdS0_mem_Ioo` |
| Eq. (2.4) (Section 2) | `Metric.domainDist`, `domainDist_eq_infDist_frontier_of_mem`, `domainDist_eq_max_inwardSignedDist_zero` |
| Lemma 2.2 & Eq. (2.5) | `tendsto_domainDist_rescaled_of_isC1Domain` |
| Lemma 2.3 & Eqs. (2.8)–(2.9) | `barrierIntegral1D`, `barrierIntegral1D_neg`, `barrierIntegral1D_eq_zero`, `barrierIntegral1D_pos` |
| Lemma 2.4 & Eq. (2.10) | `secondDiff_radial_sq_le_of_concaveOn`, `secondDiff_norm_rpow_le_orth` |
| Section 3 doubling & $g_c$ analysis (Eqs. (3.7)–(3.27)) | `not_ishii_lions_doubling_max`, `interiorSignFunc`, `strictConvexOn_interiorSignFunc`, `existsUnique_root_interiorSignFunc_sqrt_two` (with Eq. (3.24) discrepancy repaired in `interiorSignFunc_one_eq`) |
| Proposition 4.1 & Eq. (4.1) | `exists_collar_isaacsOp_domainDist_rpow_le` |
| Proposition 4.2 & Eq. (4.11) | `exists_abs_le_mul_domainDist_rpow`, `exists_global_abs_le_mul_domainDist_rpow` |
| Section 5 entire supersolution (Eqs. (5.2)–(5.6)) | `radialSupersol`, `truncatedLaplacian2Plus`, `isaacsOp_radialSupersol_eq_truncatedLaplacian2Plus`, `exists_nontrivial_bounded_isViscositySupersolution` |
| Nonconstant $C^3$ Dirichlet solution on unit balls | `radialBump`, `contDiff_three_radialBump`, `isDirichletViscositySolution_radialBump_unitBall`, `exists_nonconstant_dirichlet_solution_unitDisk2D` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2310_11111
lake exe axioms --module Papers.arxiv_2310_11111
```

## Formalization Notes

Source: Isabeau Birindelli, Giulio Galise, and Yannick Sire, *Nonlocal degenerate Isaacs operators: Hölder regularity*, `arXiv:2310.11111v1` (`main.tex`).

### 1. Evaluation of $g_c(1)$ for $c > 1$ (Eq. (3.24), Section 3, `main.tex:595`)

- **Compiled source statement**: In Section 3 (`main.tex:567`), the auxiliary sign function is defined for $c > 0$ by
  $$g_c(\alpha) = \int_0^c \frac{\lvert 1 + \tau\rvert^\alpha + \lvert 1 - \tau\rvert^\alpha - 2}{\tau^{1 + 2s}}\,d\tau + 2 \int_0^{+\infty} \frac{(1 + \tau^2)^{\alpha / 2} - 1}{\tau^{1 + 2s}}\,d\tau,$$
  with parameter $c \in (1, \sqrt{2}]$ selected in `main.tex:634`. At Eq. (3.24) (`main.tex:595`), the proof writes
  $$g_c(1) = 2 \int_0^{+\infty} \frac{\sqrt{1 + \tau^2} - 1}{\tau^{1 + 2s}}\,d\tau > 0.$$
- **Discrepancy**: At $\alpha = 1$, the numerator $\lvert 1 + \tau\rvert + \lvert 1 - \tau\rvert - 2$ vanishes on $(0, 1]$ but equals $2(\tau - 1) > 0$ on $(1, c)$ whenever $c > 1$. Consequently, for every $c > 1$ and $s \in (\tfrac{1}{2}, 1)$, the first integral contributes the strictly positive term $\int_1^c \frac{2(\tau - 1)}{\tau^{1 + 2s}}\,d\tau > 0$, so the displayed equality in Eq. (3.24) does not hold literally.
- **Counterexample and repair in Lean**: In `Papers/arxiv_2310_11111/InteriorSignIntegral.lean` (under standard Lean axioms):
  - `Papers.arxiv_2310_11111.interiorSignFunc_one_eq` proves the exact identity
    $$g_c(1) = \int_1^c \frac{2(\tau - 1)}{\tau^{1 + 2s}}\,d\tau + 2 \int_0^{+\infty} \frac{\sqrt{1 + \tau^2} - 1}{\tau^{1 + 2s}}\,d\tau$$
    for all $s \in (\tfrac{1}{2}, 1)$ and $c > 1$.
  - `Papers.arxiv_2310_11111.interiorSignFunc_one_gt_two_mul_integral` and the concrete counterexample `Papers.arxiv_2310_11111.interiorSignFunc_one_ne_two_mul_integral_sqrt_two` (at the standing parameter $c = \sqrt{2}$ for every $s \in (\tfrac{1}{2}, 1)$) prove that $g_c(1)$ is strictly larger than $2 \int_0^{+\infty} \frac{\sqrt{1 + \tau^2} - 1}{\tau^{1 + 2s}}\,d\tau$.
  - Because the omitted integral on $(1, c)$ is strictly positive, the downstream positivity claim $g_c(1) > 0$ holds unchanged and is proved in `Papers.arxiv_2310_11111.interiorSignFunc_one_pos`.

### 2. Tubular $C^1$ regularity of the signed distance on bounded $C^1$ domains (Proof of Lemma 2.2, `main.tex:297`)

- **Compiled source statement**: In the proof of Lemma 2.2 (`main.tex:278–297`), assuming $\Omega \subset \mathbb{R}^N$ is a $C^1$-bounded domain, line `297` writes that "there exists $\mu > 0$ such that $\tilde d \in C^1(\Omega_\mu)$, where $\Omega_\mu = \{x \in \mathbb{R}^N : |\tilde d(x)| < \mu\}$" for the signed distance function $\tilde d$.
- **Discrepancy**: For an arbitrary bounded $C^1$ domain without a stronger boundary regularity assumption (such as $C^{1,1}$ or $C^2$), the boundary normal need not be Lipschitz and focal points with non-unique nearest boundary projections can accumulate arbitrarily close to $\partial\Omega$. Consequently, $\tilde d$ need not be differentiable throughout any open tubular neighborhood $\Omega_\mu$ around $\partial\Omega$.
- **Counterexample and repair in Lean**: Under standard Lean axioms:
  - In `PaperLib/Analysis/EllipticPDE/PinchedDiskCounterexample.lean`, `PDE.c1PinchedDisk` defines the bounded planar domain $\{(x_1, x_2) \in \mathbb{R}^2 : 1 - x_1^2 - x_2^2 - \tfrac{1}{4}|x_2|^{3/2} > 0\}$, `PDE.isC1Domain_c1PinchedDisk` proves it is a bounded $C^1$ domain (`TauCeti.PDE.IsC1Domain`), and `PDE.not_contDiffOn_one_inwardSignedDist_c1PinchedDisk` / `PDE.exists_isC1Domain_not_tubular_c1_inwardSignedDist` prove that for every $\mu > 0$, `Metric.inwardSignedDist PDE.c1PinchedDisk` fails to be $C^1$ on $\{x \in \mathbb{R}^2 : |\mathrm{inwardSignedDist}(x)| < \mu\}$.
  - The statement of Lemma 2.2 (Eq. (2.5)) itself remains true for every bounded $C^1$ domain and is proved directly from local $C^1$ boundary-flattening charts in `PDE.tendsto_infDist_compl_rescaled_of_isC1Domain` (`PaperLib/Analysis/EllipticPDE/C2Domain.lean`) and `Papers.arxiv_2310_11111.tendsto_domainDist_rescaled_of_isC1Domain` (`Papers/arxiv_2310_11111/BoundaryBarriers.lean`). Proposition 4.1 relies only on $C^2$-bounded domains, where tubular $C^2$ regularity of the distance function holds (`PDE.exists_collar_c2_infDist_compl_of_isC2Domain` in `PaperLib/Analysis/EllipticPDE/DistanceRegularity.lean`).
