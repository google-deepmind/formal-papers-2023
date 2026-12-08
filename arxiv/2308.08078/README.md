# Formalization of `arXiv:2308.08078`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Existence and analyticity of solutions of the Kuramoto-Sivashinsky equation with singular data* by David M. Ambrose, Milton C. Lopes Filho, and Helena J. Nussenzveig Lopes (`arXiv:2308.08078v1`, DOI: `10.1017/prm.2024.106`).

All compiled definitions, lemmas, propositions, theorems, and Section 6 non-comparability examples in `KSExistAn_arxiv-version.tex` are formalized with zero `sorry`s using standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) strictly inside `namespace Papers.arxiv_2308_08078`, built on canonical periodic-distribution and pseudomeasure carriers (`PaperLib.Analysis.Fourier.Pseudomeasure.*`, `PaperLib.Analysis.FixedPoint.Bilinear.Basic`, `TauCeti.Algebra.Module.ZLattice.Summable`).

## Source & Attribution

- **Title**: *Existence and analyticity of solutions of the Kuramoto-Sivashinsky equation with singular data*
- **Author(s)**: David M. Ambrose, Milton C. Lopes Filho, Helena J. Nussenzveig Lopes
- **Copyright**: Copyright © 2023 David M. Ambrose, Milton C. Lopes Filho, Helena J. Nussenzveig Lopes (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08078 (`arXiv:2308.08078v1`); DOI: https://doi.org/10.1017/prm.2024.106; Proceedings of the Royal Society of Edinburgh Section A: Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

- `Papers/arxiv_2308_08078/`: Top-level re-export umbrella (`Papers.arxiv_2308_08078`).
- `Papers/arxiv_2308_08078/Defs.lean`: Physical-torus symbols $\sigma(\Delta)$, $\sigma(\Delta^2)$, $\sigma(\Delta^2+\Delta)$ on $\prod_{j=1}^n [0, L_j]$, Case A / Case B decomposition $\mathbb{Z}^n_* = \Omega_F \cup \Omega_I$, constants $M_1, M_2, M_3$, mean-zero projection $\mathbb{P}$, zero-mean weighted Wiener Banach spaces $Y^m$, abstract bilinear fixed-point lemma (Lemma 1), and the unified exponential weight structure `KSWeight`.
- `Papers/arxiv_2308_08078/SpaceTime.lean`: Space-time Banach spaces `SpaceTimeYX` ($\mathcal{Y}^{m_1} \cap \mathcal{X}^{m_2}$) and `SpaceTimePMX` ($\mathcal{PM}^{m_1} \cap \mathcal{X}^{m_2}$).
- `Papers/arxiv_2308_08078/MildOps.lean`: Mild Kuramoto–Sivashinsky solution predicate `IsMildKSSolution`, zero-mode lifting (`liftZeroMeanTraj`), weighted linear/bilinear Fourier operators, exponential unweighting bridge (`unweight_mild_eq`), and Tonelli/kernel integral bounds.
- `Papers/arxiv_2308_08078/WienerLinear.lean`: Section 3 frequency-ratio bounds and weighted linear semigroup estimates on $\mathcal{Y}^{-1} \cap \mathcal{X}^3$.
- `Papers/arxiv_2308_08078/WienerBilinear.lean`: Section 3 weighted bilinear kernel and modewise bounds in $\mathcal{Y}^{-1}$ and $\mathcal{X}^3$.
- `Papers/arxiv_2308_08078/WienerExistence.lean`: Section 3 continuous bilinear operator `ksWeightedBilinYX`, weighted fixed-point existence/unweighting, and **Theorem 2** (`existY_neg_one`) in arbitrary dimension $n \ge 1$.
- `Papers/arxiv_2308_08078/PseudomeasureLinear.lean`: Section 4.1 weighted semigroup estimates on $\mathcal{PM}^{m_1} \cap \mathcal{X}^{m_2}$, **Lemma 3** (`firstSemigroupLemma`), **Lemma 4** (`secondSemigroupLemma`), shared lattice inequalities, and zero-mode integrability.
- `Papers/arxiv_2308_08078/Pseudomeasure1D.lean`: Section 4.2 1D bilinear estimates in $\mathcal{PM}^{-p} \cap \mathcal{X}^{2+p}$ ($0 < p < 1/2$) and **Theorem 6** (`n1_pseudomeasure_theorem`).
- `Papers/arxiv_2308_08078/Pseudomeasure2D.lean`: Section 4.3 2D bilinear estimates in $\mathcal{PM}^{1-p} \cap \mathcal{X}^{2+p}$ ($0 < p < 1/2$) and **Theorem 7** (`n2_pseudomeasure_theorem`).
- `Papers/arxiv_2308_08078/Analyticity.lean`: Section 5 weight estimates (**Lemma 8** `goftLinEst_*`, **Lemma 9** `goftNonLinEst_*`), combined weight `KSWeight.maxWeight`, rescaled and physical-torus strip analyticity bridge, **Theorem 10** (`firstAnalyticityTheorem`), **Theorem 11** (`secondAnalyticityTheorem`), sharp physical-radius corollaries, and joint Case A/B non-vacuity witnesses.
- `Papers/arxiv_2308_08078/NonComparability.lean`: Section 6 non-comparability of $Y^{-1}$ and $PM^{(n-1)-p}$ ($n \in \{1, 2\}$, $0 < p < 1/2$), real-valued zero-mean counterexample for unrescaled physical strip width on $[0, \pi]$, and joint Case A/B non-vacuity witnesses for Theorems 2, 6, and 7.

## Paper-to-Lean Claim Map

| Paper item (`KSExistAn_arxiv-version.tex`) | Lean declaration (`Papers.arxiv_2308_08078.*`) | Module |
|---|---|---|
| Case A/B decomposition $\Omega_F \cup \Omega_I$, $M_1, M_2, M_3$ (Section 2, Equations (6)–(8)) | `omegaF`, `omegaI`, `omegaF_finite`, `exists_M1`, `exists_M2`, `exists_M3` | `Defs.lean` |
| **Lemma 1** (Section 2, abstract bilinear fixed-point lemma) | `bilinear_fixed_point` | `Defs.lean` |
| **Theorem 2** (Section 3, existence with $Y^{-1}$ data) | `existY_neg_one` | `WienerExistence.lean` |
| **Lemma 3** (Section 4.1, $\mathcal{PM}^m$ semigroup estimate) | `firstSemigroupLemma` | `PseudomeasureLinear.lean` |
| **Lemma 4** (Section 4.1, $\mathcal{X}^{m_2}$ semigroup gain) | `secondSemigroupLemma` | `PseudomeasureLinear.lean` |
| Elementary inequalities (Section 4.2, Equations (19) and (22)) | `elementaryBoundsThreeFactors_left`, `elementaryBoundsThreeFactors_right`, `elementaryEstimateTwoFactors_left`, `elementaryEstimateTwoFactors_right` | `PseudomeasureLinear.lean` |
| **Theorem 6** (Section 4.2, 1D pseudomeasure existence) | `n1_pseudomeasure_theorem` | `Pseudomeasure1D.lean` |
| **Theorem 7** (Section 4.3, 2D pseudomeasure existence) | `n2_pseudomeasure_theorem` | `Pseudomeasure2D.lean` |
| **Lemma 8** (Section 5, linear exponential-weight decay) | `goftLinEst_linear`, `goftLinEst_linear_sharp`, `goftLinEst_fourthRoot` | `Analyticity.lean` |
| **Lemma 9** (Section 5, nonlinear exponential-weight decay) | `goftNonLinEst_linear`, `goftNonLinEst_linear_sharp`, `goftNonLinEst_fourthRoot` | `Analyticity.lean` |
| **Theorem 10** (Section 5, analyticity for $Y^{-1}$ solutions) | `firstAnalyticityTheorem`, `firstAnalyticityTheorem_physicalRadius` | `Analyticity.lean` |
| **Theorem 11** (Section 5, analyticity for $PM^{(n-1)-p}$ solutions) | `secondAnalyticityTheorem`, `secondAnalyticityTheorem_1D`, `secondAnalyticityTheorem_2D`, `secondAnalyticityTheorem_physicalRadius` | `Analyticity.lean` |
| Section 6 non-comparability of $Y^{-1}$ and $PM^{(n-1)-p}$ | `exists_memPseudomeasure_not_memWiener`, `exists_memWiener_not_memPseudomeasure` | `NonComparability.lean` |
| Joint non-vacuity witnesses (Case A `L = 1, T = ⊤` & Case B `L = 4π, T = 1`, `Ω_F` nonempty, nonzero real-valued zero-mean `φ₀`) | `nonvacuity_caseA_wiener`, `nonvacuity_caseB_wiener`, `nonvacuity_caseA_caseB_pm1D`, `nonvacuity_caseA_caseB_pm2D`, `nonvacuity_firstAnalyticityTheorem`, `nonvacuity_secondAnalyticityTheorem` | `NonComparability.lean`, `Analyticity.lean` |

## Formalization Notes

1. **Physical vs. rescaled analyticity strip radius on $\mathbb{T}^n = \prod_{j=1}^n [0, L_j]$** (Section 5, Theorems 10 and 11, `arXiv:2308.08078v1`):
   In Section 5, the paper sets $V = e^{g(t)|D|}\psi$ and then writes the Fourier multiplier using the unrescaled integer frequency norm $|k|$ (Lemmas 8–9) rather than the physical symbol $|\Lambda k| = \sqrt{\sum_{j=1}^n (2\pi/L_j)^2 k_j^2}$ of $|D| = \sqrt{-\Delta}$ on $\prod_{j=1}^n [0, L_j]$, concluding via the periodic analogue of Reed–Simon Theorem IX.13 that $\psi$ has radius of analyticity at least $R(t) = \max\{a t^{1/4}, b t\}$ (`0 < b < M_2`, `a > 0`).
   - In **rescaled $2\pi$-periodic coordinates** $y_j = \frac{2\pi}{L_j} x_j \in [0, 2\pi]^n$, exponential Fourier decay at rate $R(t)$ in $|k|$ is exact and yields holomorphicity on the strip $|\operatorname{Im} y| < R(t)$ (`periodicStrip n (ksRadius a b t)`), proved in `Papers.arxiv_2308_08078.firstAnalyticityTheorem` and `Papers.arxiv_2308_08078.secondAnalyticityTheorem`.
   - In **physical coordinates** $x \in \prod_{j=1}^n [0, L_j]$, the same Fourier decay yields holomorphicity on the anisotropic strip $\left\|\left(\frac{2\pi}{L_j}\operatorname{Im} z_j\right)_{j=1}^n\right\|_2 < R(t)$ (`physPeriodicStrip L (ksRadius a b t)`), whose largest isotropic physical strip radius is $(L_{\min}/(2\pi)) R(t)$ where $L_{\min} = \min_j L_j$. When $L_j < 2\pi$ (Case A), the unrescaled physical strip width $R(t)$ fails in general: `Papers.arxiv_2308_08078.erratum_unrescaled_strip_radius_counterexample` exhibits for $n = 1$, $L_1 = \pi$ (Case A), and every $\rho > 0$ a nonzero, real-valued, zero-mean periodic distribution in $Y^{-1} \cap \bigcap_{p > 0} PM^{-p}$ satisfying `HasExpFourierDecay ρ` whose physical holomorphic extension diverges at $z = -i(\rho/2)$ and admits no $\pi$-periodic holomorphic extension to any strip of width $R > \rho/2$.
   - Conversely, rescaling $a, b$ by $2\pi / L_{\min}$ yields the sharp physical-coordinate radius corollaries `Papers.arxiv_2308_08078.firstAnalyticityTheorem_physicalRadius` and `Papers.arxiv_2308_08078.secondAnalyticityTheorem_physicalRadius`, establishing holomorphicity of the physical extension on the isotropic strip `periodicStrip n (ksRadius a b t)` for all $a > 0$ and $0 < b < (L_{\min}/(2\pi)) M_2$.

2. **Linear growth rate $b < M_2$ in Theorems 10–11 vs. $b < M_2/2$ in Lemmas 8–9** (Section 5, `arXiv:2308.08078v1`):
   Lemmas 8 and 9 are stated with $b < M_2/2$ (leaving parabolic damping rate $M_2/2$), whereas Theorems 10 and 11 state $b < M_2$. Both hold: splitting $M_2 = \delta + \gamma$ with $\delta = (M_2 - b)/2 > 0$ and $\gamma = (M_2 + b)/2 > 0$ yields the exact combined weight `KSWeight.maxWeight` for every $a > 0$ and $0 < b < M_2$ simultaneously (`goftLinEst_linear_sharp`, `goftNonLinEst_linear_sharp`, `firstAnalyticityTheorem`, `secondAnalyticityTheorem`), while the literal Lemma 8–9 bounds for $b < M_2/2$ are also formalized verbatim (`goftLinEst_linear`, `goftNonLinEst_linear`).

3. **Minor typographical slips in the source LaTeX**:
   - Lemma 4 (Section 4.1): prints `$PM^{m-1}$` for `$PM^{m_1}$` (as confirmed by the displayed norm inequality in Lemma 4); formalized with `m₁`.
   - Remark 5 (Section 4.1): prints `$m_2 - m_1 - 4 < n$` for `$m_2 - m_1 - 4 < -n$` (matching Lemma 4); formalized with `m₂ - m₁ - 4 < -n`.
   - Proof of Lemma 9 (Section 5): prints `$f(a\sqrt[4]{t}) - f(a\sqrt[4]{s})$` for `$f(\sqrt[4]{t}|k|) - f(\sqrt[4]{s}|k|)$`; proved directly using the algebraic identity $f(z_2) - f(z_1)$ at $z_1 = s^{1/4}|k| \le t^{1/4}|k| = z_2$.
