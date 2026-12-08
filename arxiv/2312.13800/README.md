# Parabolic Fractal Geometry of Stable Lévy Processes with Drift (`arXiv:2312.13800v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Parabolic Fractal Geometry of Stable L\'evy Processes with Drift*
- **Author(s)**: Peter Kern, Leonard Pleschberger
- **Copyright**: Copyright © 2024 Peter Kern, Leonard Pleschberger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13800 (`arXiv:2312.13800`); DOI: https://doi.org/10.4171/jfg/152; Journal of Fractal Geometry
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a faithful Lean 4 formalization of Peter Kern and Leonard Pleschberger, *Parabolic Fractal Geometry of Stable Lévy Processes with Drift* (`arXiv:2312.13800v2`, `main.tex`), built on canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms or `megatheorem`s.

All definitions, lemmas, propositions, theorems, corollaries, and Remark 7.3 in the compiled source are proved directly—including Section 2 parabolic Hausdorff geometry, Section 3 main graph and range dimension formulas for unbounded Borel drifts, Section 4 random parabolic covering upper bounds, Section 5 graph potential-theoretic lower bounds and converted difference-kernel estimates, Section 6 range upper and lower bounds, and Section 7 deterministic parabolic estimates, Brownian drift corollaries, and Remark 7.3 on $d$-dimensional fractional Brownian motion (along with a complete proof of Xiao's 1995 graph Hausdorff dimension theorem under standard Lean axioms). Three mathematical errata discovered in `arXiv:2312.13800v2` are repaired and documented with compiling genuine-carrier counterexamples in [Formalization Notes](#formalization-notes); ambient dimension $d \ge 1$ is recorded via `[NeZero d]` where the paper's definitions divide by $d$ or use nontrivial spatial cylinders for $\alpha > 1$.

## Module Map

- [`Papers/arxiv_2312_13800/`](Papers/arxiv_2312_13800/): Root module re-exporting all 10 paper modules in `namespace Papers.arxiv_2312_13800`.
- [`Basic.lean`](Papers/arxiv_2312_13800/Basic.lean) *(Section 2)*: `graphOn`, `rangeOn`, Suslin analyticity and projection bounds, Peres–Sousi scaling (Proposition 2.2, Equation (2.2)), countable stability (Proposition 2.3), and Euclidean/parabolic comparison inequalities (Theorem 2.4).
- [`GraphUpperBound.lean`](Papers/arxiv_2312_13800/GraphUpperBound.lean) *(Section 4)*: Expected $\gamma$-parabolic random covers from Pruitt–Taylor bounds and almost-sure upper bounds on `dimH` and `parabolicHausdorffDim` of `graphOn (X · + f) T` (Theorem 4.1, Corollary 4.2), plus an intended-domain witness.
- [`GraphKernelBounds.lean`](Papers/arxiv_2312_13800/GraphKernelBounds.lean) *(Section 5)*: Converted graph difference kernel `graphDiffKernel` (Definition 5.1, Lemma 5.3), parabolic Frostman statements (Theorem 5.2, Theorem 5.4), radial convolution monotonicity (Lemma 5.5), and the six a priori kernel upper estimates (Lemma 5.6) with the repaired $\beta \le d + 1$ guard.
- [`GraphLowerBound.lean`](Papers/arxiv_2312_13800/GraphLowerBound.lean) *(Section 5)*: Dyadic parabolic shell summation, finite converted energy, and potential-theoretic graph dimension lower bounds (Theorem 5.7), together with the Blumenthal–Getoor tail lower bound and compiling counterexample refuting the unguarded $\beta > d + 1$ spatial bound in Equation (5.2) of Lemma 5.6.
- [`RangeUpperBound.lean`](Papers/arxiv_2312_13800/RangeUpperBound.lean) *(Section 6)*: Shifted dyadic subcube covers and almost-sure range dimension upper bounds (Theorem 6.1).
- [`RangeBounds.lean`](Papers/arxiv_2312_13800/RangeBounds.lean) *(Section 6)*: Converted range kernel `rangeDiffKernel` (Lemma 6.2), a priori estimates (Lemma 6.3), range lower bounds and exact formulas for bounded drifts (Theorem 6.4), plus an intended-domain witness.
- [`ParabolicEstimates.lean`](Papers/arxiv_2312_13800/ParabolicEstimates.lean) *(Section 7)*: Sharp ambient parabolic dimension caps $d/\alpha + 1$ and $d + \alpha$, constant-function bounds and equalities (Lemma 7.1, Corollary 7.4), a priori `dimH`/`parabolicHausdorffDim` inequalities (Theorem 7.6), and three-regime upper bounds for $\beta$-Hölder functions (Theorem 7.7).
- [`ErrataCounterexamples.lean`](Papers/arxiv_2312_13800/ErrataCounterexamples.lean) *(Section 7 errata)*: Explicit zero-function and dyadic self-affine $C^{2/9}$ drift `errataHolderDrift` counterexamples on $\mathbb{R}^1$ refuting the erroneous `∧ (d + 1)` caps in Theorem 7.6 and all three regimes of Theorem 7.7.
- [`MainResults.lean`](Papers/arxiv_2312_13800/MainResults.lean) *(Sections 3 & 7)*: Main almost-sure Euclidean graph and range formulas for unbounded Borel drifts via countable spatial lattice partitioning (Theorem 3.1, Theorem 3.2), improved lower bound (Corollary 3.3), sharp $\alpha \in (0, 1]$ equality of Theorem 7.6, undrifted stable graph and range corollaries (Theorem 7.2 and Corollary 7.5), repaired Brownian-plus-Hölder drift corollaries (Corollary 7.8), Brownian Regime 1 erratum counterexample, and unbounded-drift canonical witness.
- [`FractionalBrownianRemark.lean`](Papers/arxiv_2312_13800/FractionalBrownianRemark.lean) *(Remark 7.3)*: Jointly measurable continuous modification of fractional Brownian motion, Hölder parabolic upper bound, full proof of Xiao's 1995 graph dimension theorem (`thm_fbm_graph_dimH`), Remark 7.3 parabolic and Peres–Sousi graph dimensions for $d$-dimensional fBm, and a product fBm witness.
- [Formalization Notes](#formalization-notes): Detailed account of the three source discrepancies with repaired statements and compiling counterexample references.

## Reproducing Shared Foundations (`PaperLib`)

Paper-independent carriers and prerequisites used by this formalization live in the repository's `PaperLib` library under standard Lean axioms:

- `PaperLib.MeasureTheory.Geometric.ParabolicHausdorff.{Basic,Comparison,Frostman}`
- `PaperLib.MeasureTheory.Geometric.{AnisotropicDyadic,RieszCapacity}`
- `PaperLib.Probability.LevyProcess.IsotropicStable.{Basic,Covering}`
- `PaperLib.Probability.StochasticProcess.FractionalBrownian`
- `PaperLib.Probability.StochasticProcess.KolmogorovContinuity.{Brownian,Modification}`

## Formalization Notes

This section records mathematical claims in Peter Kern and Leonard Pleschberger, *Parabolic Fractal Geometry of Stable Lévy Processes with Drift* (`arXiv:2312.13800v2`, `main.tex`, DOI: `10.4171/jfg/152`) that do not hold under the paper's stated assumptions, together with the repaired Lean statements and compiling counterexamples verified under standard Lean axioms.

### 1. False `(d + 1)` Ambient Cap in Parabolic Estimates and Hölder Upper Bounds

- **Source location**: `arXiv:2312.13800v2`, `main.tex:1005-1044` — Theorem 7.6 (`main.tex:1010, 1011, 1024`) and Theorem 7.7 (`main.tex:1039, 1040, 1041`).
- **Issue**: Both theorems append an ambient minimum `∧ (d + 1)` with the rationale that the $\alpha$-parabolic Hausdorff dimension cannot exceed the topological dimension $d + 1$ of $\mathbb{R}^{1+d}$ (`main.tex:1029`). While classical Euclidean Hausdorff dimension satisfies $\dim_{\mathrm{H}} A \le d + 1$, parabolic Hausdorff dimension is defined using anisotropic cylinders of diameter $\asymp \max(c, c^{1/\alpha})$ and need not be bounded by $d + 1$ when $\alpha \ne 1$. Specifically, the sharp ambient cap on $\mathbb{R}^{1+d}$ is $d/\alpha + 1$ for $\alpha \in (0, 1]$ and $d + \alpha$ for $\alpha \in [1, \infty)$ (yielding $(d/\alpha + 1) \wedge (d + \alpha)$ in the upper bound of Theorem 7.6 and in Theorem 7.7, and $d/\alpha + 1$ in the $\alpha \in (0, 1]$ case of Theorem 7.6).
- **Compiling counterexamples** (`Papers/arxiv_2312_13800/ErrataCounterexamples.lean`):
  - `Papers.arxiv_2312_13800.errata_refute_cap_const_zero_three`: for $d = 1$, $\alpha = 3 \in [1, \infty)$, $\beta = 1$, $T = [0, 1]$, and $f \equiv 0 \in C^1([0, 1], \mathbb{R}^1)$, we prove $\mathcal{P}^3\text{-}\dim \mathcal{G}_{[0,1]}(f) = 3 > 2 = d + 1$, refuting the $\alpha \ge 1$ upper bound of Theorem 7.6 and Regime (iii) of Theorem 7.7.
  - `Papers.arxiv_2312_13800.errata_refute_cap_inv_three_errataHolderDrift`: for $d = 1$, $\alpha = 1/3 \in (0, 1]$, $\beta = 2/9$, $T = [0, 1]$, and the explicit dyadic self-affine drift `errataHolderDrift` $\in C^{2/9}(\mathbb{R}, \mathbb{R}^1)$, we prove $\dim_{\mathrm{H}} \mathcal{G}_{[0,1]}(f) \ge 5/3$ and hence $\mathcal{P}^{1/3}\text{-}\dim \mathcal{G}_{[0,1]}(f) \ge 3 > 2 = d + 1$, refuting the $\alpha \le 1$ upper bound and $\alpha \in (0, 1]$ equality of Theorem 7.6, and Regime (i) of Theorem 7.7.
  - `Papers.arxiv_2312_13800.errata_refute_cap_two_errataHolderDrift`: with the same $d = 1$, $T = [0, 1]$, and `errataHolderDrift` $\in C^{2/9}(\mathbb{R}, \mathbb{R}^1)$ at $\alpha = 2 \in [1, 1/\beta]$, we prove $\mathcal{P}^2\text{-}\dim \mathcal{G}_{[0,1]}(f) \ge 7/3 > 2 = d + 1$, refuting the $\alpha \ge 1$ upper bound of Theorem 7.6 and Regime (ii) of Theorem 7.7.
- **Repairs**: `parabolicHausdorffDim_le_div_add_one_of_le_one`, `parabolicHausdorffDim_le_add_of_one_le`, `parabolicHausdorffDim_graphOn_le_of_le_one`, `parabolicHausdorffDim_graphOn_le_of_one_le`, `parabolicHausdorffDim_graphOn_holder_le_*` (`ParabolicEstimates.lean`), and `thm_estimates_ph_alpha_eq3` (`MainResults.lean`).

### 2. False `(d + 1/2)` Brownian Regime 1 Graph Cap in Corollary 7.8

- **Source location**: `arXiv:2312.13800v2`, `main.tex:1087-1097` — Corollary 7.8 (Regime 1 at `main.tex:1092`).
- **Issue**: Combining Theorem 7.7 at $\alpha = 2$ with Corollary 4.2 gives $\dim_{\mathrm{H}} \mathcal{G}_T(B + f) \le \varphi_2 \wedge \frac{\varphi_2 + d}{2}$. Relying on the erroneous $\varphi_2 \le d + 1$ cap from Theorem 7.7 yields $\frac{\varphi_2 + d}{2} \le d + \frac{1}{2}$ in Regime 1 ($\beta \le \frac{\dim T}{d} \wedge \frac{1}{2} \wedge (\dim T - \frac{1}{2})$). Without the false `d + 1` cap, the sharp estimate from $\varphi_2 \le 2 \dim T + d(1 - 2\beta)$ is $\frac{\varphi_2 + d}{2} \le \dim T + d(1 - \beta)$ (which also stays below the sharp ambient bound $d + 1$ since $\dim T \le 1$ and $\beta > 0$).
- **Compiling counterexample** (`Papers/arxiv_2312_13800/MainResults.lean`):
  - `Papers.arxiv_2312_13800.errata_refute_brownian_cap_errataHolderDrift`: for $d = 1$ standard Brownian motion $B$ (`piGluedWienerProcess (Fin 1)` under `piGluedWienerMeasure (Fin 1)`), $T = [0, 1]$ ($\dim_{\mathrm{H}} T = 1$), and $f = \text{errataHolderDrift} \in C^{2/9}(\mathbb{R}, \mathbb{R}^1)$, the Regime 1 threshold holds ($2/9 \le \min(1, 1/2, 1 - 1/2) = 1/2$), yet almost surely $\dim_{\mathrm{H}} \mathcal{G}_{[0,1]}(B + f) \ge 5/3 > 3/2 = d + 1/2$.
- **Repairs**: `cor_brownian_graph_upper_bound_of_stable` and `cor_brownian_add_holder_upper_bounds` (`MainResults.lean`) merge Regimes 1 and 2 into the valid bound $\dim_{\mathrm{H}} \mathcal{G}_T(B + f) \le \dim_{\mathrm{H}} T + d(1 - \beta)$ for all $0 < \beta \le \min(\frac{\dim_{\mathrm{H}} T}{d}, \frac{1}{2})$.

### 3. Omitted `β ≤ d + 1` Condition in Spatial Kernel Estimate (Equation (5.2) of Lemma 5.6)

- **Source location**: `arXiv:2312.13800v2`, `main.tex:526-546` — Lemma 5.6 (Equation (5.2), `main.tex:542, 544`; proof at `main.tex:617, 629, 633, 637`).
- **Issue**: Lemma 5.6 assumes only $\beta \ge 0$, yet in the proof (`main.tex:617, 629, 633, 637`) the authors replace $|\tau|^{d + 1 - \beta}$ by $(\|\delta\|^\alpha)^{d + 1 - \beta}$ (or $\|\delta\|^{d + 1 - \beta}$ when $\alpha \le 1$) using $|\tau| \le \|\delta\|^\alpha$ (resp. $|\tau| \le \|\delta\|$). That monotonicity step requires $d + 1 - \beta \ge 0$, i.e., $\beta \le d + 1$. When $\beta > d + 1$ and $\alpha \in (0, 2)$, integrating around $X_{|\tau|} \approx -\mathrm{sign}(\tau)\delta$ using the positive polynomial tail $p_1(x) \gtrsim \|x\|^{-d-\alpha}$ shows that $K^\beta(\tau, \delta)$ diverges at rate $|\tau|^{d + 1 - \beta} \to +\infty$ as $\tau \downarrow 0$ for fixed nonzero $\delta$.
- **Compiling counterexamples** (`Papers/arxiv_2312_13800/GraphLowerBound.lean`):
  - `Papers.arxiv_2312_13800.not_exists_graphDiffKernel_delta_bound_of_gt` and `Papers.arxiv_2312_13800.canonicalStableProcess_kernel_estimate_counterexample`: for every $d \ge 1$, $\alpha \in (0, 2)$, and $\beta > d + 1$, at $\delta_0 = \frac{1}{2} e_0 \in \mathbb{R}^d$ ($0 < \|\delta_0\| \le 1$), there is no constant $B \in \mathbb{R}$ bounding `graphDiffKernel` by $B$ uniformly over $\tau \in (0, \min(\|\delta_0\|, \|\delta_0\|^\alpha)]$.
- **Repair**: `lemma_kernel_estimate_graph` (`GraphKernelBounds.lean`) requires $\beta \le d + 1$ in the spatial inequalities of Equation (5.2). Because the energy-method test exponents $\beta$ in Section 5 (Theorem 5.7) satisfy $\beta < \dim_{\mathrm{H}} \mathcal{G}_T(f) \le d + 1$ (and for $\alpha > 1$, $\beta < \frac{1}{\alpha}\varphi_\alpha + (1 - \frac{1}{\alpha})d \le d + 1$), the Section 5 lower bound and Section 3 main theorem remain valid as stated.
