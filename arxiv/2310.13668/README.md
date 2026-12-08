# Variance Inequalities for Transformed Fréchet Means in Hadamard Spaces

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Christof Schötz, *Variance Inequalities for Transformed Fréchet Means in Hadamard Spaces* (`arXiv:2310.13668v4`, 2026).

## Source & Attribution

- **Title**: *Variance Inequalities for Transformed Fréchet Means in Hadamard Spaces*
- **Author(s)**: Christof Schötz
- **Copyright**: Copyright © 2023 Christof Schötz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13668 (`arXiv:2310.13668v4`); arXiv math.PR (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results are proved completely in Lean 4 (`v4.36.0`) **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatized pillars.

The formalization covers all formalizable definitions, propositions, lemmas, theorems, corollaries, mathematical remarks, and worked examples from the compiled paper (`_PaperVarIneq.tex` and included sections/appendices: Introduction & Sturm's characterization, Preliminaries & transformation classes $\mathcal{S}$ / $\mathcal{S}_0^+$, General metric-space variance bounds, $\mathcal{G}$-convexity / strong convexity / semi-Taylor inequalities, Hadamard-space $\tau$-Fréchet means and growth bounds, and Fréchet median reduction, concentration, uniqueness, stick-figure examples, bowtie variance inequalities, and geodesic concentration bounds). Six source statement discrepancies uncovered during formalization—together with compiling Lean counterexamples and sharp repaired statements—plus six minor typographical/convention notes are documented in [Formalization Notes](#formalization-notes).

Formalized results are stated directly on canonical upstream types:
- Hadamard and $\mathrm{CAT}(0)$ spaces via `CompleteSpace Q` and `TauCeti.IsCATZeroSpace Q` (`TauCeti.Topology.MetricSpace.CATZero`), with non-branching geodesics via `TauCeti.Topology.MetricSpace.Nonbranching` and Alexandrov angles via `PaperLib.Geometry.Metric.CATZeroAngle`.
- Fréchet barycenters bridged to `TauCeti.IsFrechetBarycenter` (`TauCeti.MeasureTheory.Measure.FrechetMean.Basic`).
- Branching tripod counterexample via `Metric.MetricTripod` (`PaperLib.Topology.MetricSpace.TakahashiConvex`), and one-point stick-figure gluing via `Metric.MetricGlue` and `Metric.MetricGlue.isCATZeroSpace` (`PaperLib.Geometry.ReshetnyakGluing.{MetricGlue,Gluing}`).
- Euclidean/Hilbert spaces via `EuclideanSpace ℝ (Fin k)` and `InnerProductSpace ℝ H`, plus Rademacher/Alexandrov theorems (`TauCeti.Analysis.Calculus.Rademacher`, `TauCeti.Analysis.Convex.Alexandrov`), sphere coordinate Beta laws (`TauCeti.Probability.Distributions.Uniform.Sphere.Coordinate`, `TauCeti.Probability.Distributions.Beta.Basic`), and uniform segment measures (`TauCeti.Probability.Distributions.Uniform.Basic`).

## Directory & Module Structure

- Package modules: `Papers/arxiv_2310_13668/` (`Papers.arxiv_2310_13668`, re-exporting all 38 leaf modules below).

### Core Definitions & Transformation Classes (Sections 1–2, Appendices A.3 & B)
- `Defs.lean`: one-sided derivatives (`rightDeriv`, `leftDeriv`, `HasRightDerivAt`, `HasLeftDerivAt`), interval trims (`leftTrim`, `rightTrim`, `interiorInterval`, `semiDerivs`), transformation classes (`IsClassS`, `IsClassS0Plus`), Huber / pseudo-Huber / $\log\cosh$ losses, variance functional (`varFunctional`), Fréchet mean/median sets (`IsTransformedFrechetMean`, `transformedFrechetMeans`, `frechetMeans`, `frechetMedians`), and equivalence with `TauCeti.IsFrechetBarycenter`.
- `GeometryDefs.lean`: `IsHadamardCN` (bridged to `CompleteSpace` + `TauCeti.IsCATZeroSpace`), unit-/constant-speed geodesics (`IsGeodesicOn`, `IsConstSpeedGeodesicOn`, `IsUnitSpeedGeodesicOn`, `catZeroUnitGeodesic`), $\mathcal{G}$-convexity (`IsFConvex`, `inClassG`, `IsInClassG`, `IsGConvexOn`), strong convexity (`IsStronglyConvexOn`, `subdifferential`), `IsNonbranchingMidpoint`, geodesic convexity (`IsGeodesicallyConvexSet`, `IsGeodesicallyConvexFun`, `IsGeodesicSegmentSet`), left/right extension sets (`geodesicLeftSet`, `geodesicRightSet`), and `bowtieComplement`.
- `Transformations.lean`: Lebesgue integration/differentiation prerequisites (Lemma 7.1), Rademacher/Alexandrov specializations (Lemma 7.2), concave/convex redistribution (`lmm:aux:redistri`), and continuity/derivative/second-derivative/concavity/Taylor bounds for $\mathcal{S}$ (Lemma 2.3, `eq:linquad`, `lmm:tranconcave`).
- `TransformationExamples.lean`: membership of $x^\alpha$ ($\alpha \in [1, 2]$), Huber, pseudo-Huber, and $\log\cosh$ in $\mathcal{S}_0^+$, conic closure of $\mathcal{S}$, and characterization of $\mathcal{S}_0^+$.
- `TransformationAsymptotics.lean`: difference bounds (Lemma 2.4, `lem:aux`, Lemma 2.5) and asymptotic limits (`lmm:limittran`, `lmm:limittran:finiteT`).

### General Metric Spaces (Section 3)
- `GeneralMetric.lean`: point-mass and identity-loss bounds (Proposition 3.1), moment equivalence and Lipschitz metric `varAbsDist` (Proposition 3.2), and localized upper/lower bounds (Lemma 3.3).
- `GeneralLimits.lean`: large-distance limit ratio $1$ (Theorem 3.5 (i)) and near-point linear upper slope (Theorem 3.5 (ii)).

### $\mathcal{G}$-Convexity, Distance Functions, Strong Convexity & Semi-Taylor (Section 4, Appendices A.1–A.2, B.2)
- `GConvexity.lean`: secant approximation (Lemma 8.1), explicit two-point $\mathcal{G}$-interpolation and ODE (Lemma 8.2, `lmm:secondDerivInG`), Hilbert-line characterization (Proposition 4.2), basic $\mathcal{G}$-element properties (Proposition 4.3), properties of $\mathcal{G}$-convex functions (Proposition 4.4 (i)–(ii), (iv)–(v)), and affine $\mathcal{F}$-convexity remark on open intervals with `[0, 1]` boundary caveat (`isFConvex_affine_iff_convexOn_of_isOpen`, `not_isFConvex_affine_neg_sqrt_Icc`).
- `GConvexityCharacterization.lean`: convexity of $\mathcal{G}$-convex functions (Proposition 4.4 (iii)), interpolant bracket and secant characterization (Proposition 4.6), second-order bound (Lemma 4.8), and `HasSecondTaylorAt` (Appendix B.2).
- `StrongConvexity.lean`: $\mathrm{CAT}(0)$ geodesic properties (Proposition 4.10), distance $\mathcal{G}$-convexity (Lemma 4.12), strong convexity characterizations (Proposition 4.14, with `prp_strongconv_chara_counterexample` and repaired equivalences), and comparison $\mathcal{G}$-convexity vs strong convexity (Proposition 4.15).
- `GConvexSecondDeriv.lean`: one-sided derivative chain rule and second-order bound $(\tau \circ f)''_\pm \ge \tau'^\oplus \circ f$ (Lemma 4.16).
- `SemiTaylor.lean`: semi-Taylor quadratic lower bounds for $\mathcal{G}$-convex functions and $\tau \circ f$ (Theorem 4.17 (i)–(ii)) and sharpness remarks for $f(t)=|t|$ and $\tau(x)=x^\alpha$ (`semitaylor_median_abs_eq`, `semitaylor_tran_rpow`).

### Transformed Fréchet Means in Hadamard Spaces (Sections 1 & 5)
- `HadamardMeans.lean`: geodesic convexity and continuity of the variance functional, nonemptiness, closedness, boundedness, geodesic convexity, and reference independence of $\tau$-Fréchet mean sets (Proposition 5.2), plus local-compactness compactness and separable closed convex hull containment.
- `HadamardVariance.lean`: main Hadamard variance inequality (Theorem 5.4), Sturm's 2003 quadratic variance characterization of Hadamard spaces (Proposition 1.2), general affine convex extension remark (`varFunctional_ge_affine_of_ge_dist`, `varFunctional_ge_affine_of_varinequ_sphere`), and universal strict-positivity / integrability existence remark (`exists_isClassS0Plus_tauRightSecondDeriv_pos_integrable` via `logCosh`).
- `HadamardExamples.lean`: symmetric $\pm 1$ example (`exa:pm1` (i)–(ii)), Taylor comparison, and contrast with power-transform bounds.
- `HadamardGrowth.lean`: uniqueness criteria (Corollaries 5.7 and 5.8), near/far two-sided growth rates (Corollary 5.9), and point-mass improvement (Theorem 5.10).

### Fréchet Median in Hadamard Spaces (Section 6)
- `MedianReduction.lean`: affine-tail characterization for finite flat threshold $x_0 < \infty$ and general-metric reduction when $B_0 \cap \mathrm{frechetMedians}$ is nonempty.
- `MedianReductionHadamard.lean`: Huber flat-threshold formula, general-metric counterexample to Remark (i) (`thm_affinereduction_general_metric_counterexample`), unconditional Hadamard-space reduction (Theorem 6.1), and Remark (ii) uniqueness/variance transfer (`affineReduction_unique_and_varineq`).
- `HuberExample.lean`: exact variance formulas, mean/median sets, `B₀`, and convexity tail extension for the Huber-Fréchet mean (`exa:huber` and `rem:exa:huber:convex`).
- `MedianAffineDist.lean`: affine expectation condition (Lemma 6.7) and geodesic collinearity (Lemma 6.8).
- `MedianUniqueCore.lean`: CAT(0) overlap concatenation, 3-point collinearity (Lemma 6.9), and global segment characterization (Lemma 6.10).
- `MedianLeftRight.lean`: interval-trim identities and closedness, measurability, and pairwise disjointness of `geodesicLeftSet`, interior geodesic images, and `geodesicRightSet`.
- `MedianExtensionUnion.lean`: left/right concatenation and full decomposition of `geodesicExtensionUnion` for `[a, b]`.
- `MedianUnique.lean`: Fréchet median geodesic-segment structure and half-probability concentration (Theorem 6.6), plus extension-union concentration (Remark (ii) following Theorem 6.6).
- `MedianTripodExample.lean`: CAT(0) Hadamard verification of `Metric.MetricTripod` and branching counterexample for Remark (ii) following Theorem 6.6 (`rem_nearmedianunique_proper_subsegment_counterexample`).
- `MedianUniqueCriteria.lean`: non-branching single-geodesic extension theorem, extension-union and non-branching uniqueness criteria (Corollary 6.13 (i)–(ii)), and convex-support uniqueness (Corollary 6.14).
- `StickFigureSpace.lean`: subset $Q_{\mathrm{stick}} \subset \mathbb{R}^2$, one-point glued model `GluedStick` on `Metric.MetricGlue` (`isHadamardCN_gluedStick` via `Metric.MetricGlue.isCATZeroSpace`), and `StickPoint` coordinate map `gluedToStick`.
- `StickFigureBijection.lean`: homeomorphism/isometry bijection between `StickPoint` and `GluedStick`, `IsHadamardCN StickPoint`, `TauCeti.IsCATZeroSpace StickPoint`, and Borel measurability.
- `StickFigureDistances.lean`: landmarks (`stickHeadCenter`, `stickNeck`, `stickArmJoint`, `stickBodyCenter`, `stickHip`, arms, leg bottoms), parametrizations, `isUnitSpeedGeodesicOn_stickTorsoGeo`, and exact intrinsic path distances.
- `StickFigureExamples.lean`: stick-figure partition (`fig:stickfig` (a)) and discrete worked median examples (`fig:stickfig` (b), (c), (d), (f)).
- `StickFigureHalfHead.lean`: general half-head / half-legs Fréchet median characterization on `StickPoint` (`fig_stickfig_half_head_half_legs`).
- `StickFigureContinuousExamples.lean`: continuous upper-half-disk + point-mass example (`fig:stickfig` (e)) and mixed rectangle / point / segment / leg example (`fig:stickfig` (g)).
- `MedianBowtie.lean`: measurability of `bowtieComplement`, bowtie variance inequality (Theorem 6.15), Hilbert bowtie equivalences (`rem:near:median` (i)), and CAT(0) first variational / angle characterizations (`rem:near:median` (ii)).
- `MedianMinskerExample.lean`: counterexample to the intermediate bowtie inclusion (`minsker_bowtie_subset_counterexample`), Beta tail limit, and asymptotic $1/8$ sphere median lower bound (`minsker_sphere_liminf_ge`).
- `MedianEuclideanCorollaries.lean`: counterexample (`cor_varinequ_median_case_i_counterexample`) and repaired theorem (`cor_varinequ_median_case_i_repaired`) for Corollary 6.18 (i), singular density inequality (Corollary 6.18 (ii)), ball-probability remark, and `x^\alpha` comparison remark (`cor_varinequ_median_remark_rpow_comparison`).
- `RealLineMedian.lean`: real-line median characterization, piecewise variance identity (Lemma 6.20), endpoint counterexample to Remark (i) following Theorem 6.6 (`rem_nearmedianunique_real_endpoint_counterexample`), and sharp repaired interior/endpoint half-probability theorem (`real_nonunique_median_interior_eq_half`).
- `MedianGeodesic.lean`: variance inequality for Fréchet medians concentrated on a closed geodesic (Theorem 6.21).
- `HilbertUniformMedian.lean`: Hilbert uniform-segment Fréchet median example (`hilbert_uniformSegment_median_example`).

## Formalization Notes

All source references below target the compiled LaTeX source of Christof Schötz, *Variance Inequalities for Transformed Fréchet Means in Hadamard Spaces*, `arXiv:2310.13668v4` (2026).

---

### Statement Discrepancies

### 1. Subdifferential nonemptiness in the characterization of strong convexity

- **Source location**: `sec_distfun.tex`, Proposition 4.14 (lines 266–277, `arXiv:2310.13668v4`).
- **Discrepancy**: Proposition 4.14 asserts equivalence of (i) $a$-strong convexity of $f$ on a convex set $D \subseteq \mathbb{R}^k$, (ii) convexity of $x \mapsto f(x) - a\|x\|^2$, (iii) the subgradient inequality $f(x) \ge f(x_0) + v^\top(x - x_0) + a\|x - x_0\|^2$ for all $x, x_0 \in D$ and $v \in \partial f(x_0)$, and (iv) monotonicity $(u - v)^\top(x - z) \ge 2a\|x - z\|^2$ for all $x, z \in D$, $u \in \partial f(x)$, $v \in \partial f(z)$, without assuming $\partial f(x) \ne \emptyset$ on $D$. When $\partial f(x_0) = \emptyset$ everywhere, conditions (iii) and (iv) hold vacuously even for strictly concave functions, whereas (i) and (ii) fail. (In addition, line 264 defines a subgradient via $f(x) - f(x_0) \ge v^\top(x - x_0)$ for all $x \in \mathbb{R}^k$, while condition (iii) evaluates at $x \in D$; on $D = \mathbb{R}^k$ the two notions coincide.)
- **Lean counterexample**: `Papers.arxiv_2310_13668.prp_strongconv_chara_counterexample` (`StrongConvexity.lean:356`), taking $D = \mathbb{R}^1$, $a = 1$, and $f(x) = -\|x\|^2$, where `subdifferential D f x₀ = ∅` for every $x_0$, so (iii) and (iv) hold while (i) fails.
- **Repaired statements**: `StrongConvexity.isStronglyConvexOn_tfae_of_subdifferential_nonempty` (adding `∀ x ∈ D, (subdifferential D f x).Nonempty`), `StrongConvexity.isStronglyConvexOn_tfae_of_isOpen_of_continuousOn` (continuous convex functions on open convex subsets of Hilbert spaces), and `StrongConvexity.isStronglyConvexOn_tfae_of_isOpen_of_convexOn` (convex functions on open convex subsets of finite-dimensional real inner product spaces).

### 2. Affine-tail median reduction in general metric spaces

- **Source location**: `sec_varineq_hadamard_median.tex`, Remark (i) after Theorem 6.1 (line 36, `arXiv:2310.13668v4`).
- **Discrepancy**: Remark (i) states that Theorem 6.1 applies in all metric spaces rather than only Hadamard spaces. In the proof of Theorem 6.1 (lines 49–55), an element $m_0 \in B_0 \cap \argmin_{q \in \mathcal{Q}} \mathbb{E}[d(Y, q) - d(Y, o)]$ is selected at the outset. In Hadamard ($\mathrm{CAT}(0)$) spaces, any $\tau$-Fréchet mean $m \in B_0$ automatically belongs to the Fréchet median set (`MedianReductionHadamard.mem_frechetMedians_of_mem_transformedFrechetMeans_hadamard`), so $B_0 \cap \argmin_{q \in \mathcal{Q}} v_1(q)$ is nonempty. In a general metric space, however, $B_0 \cap \argmin_{q \in \mathcal{Q}} v_\tau(q)$ can be nonempty while $B_0 \cap \argmin_{q \in \mathcal{Q}} v_1(q) = \emptyset$, causing $\argmin_{q \in \mathcal{Q}} v_\tau(q) = B_0 \cap \argmin_{q \in \mathcal{Q}} v_1(q)$ to fail.
- **Lean counterexample**: `Papers.arxiv_2310_13668.thm_affinereduction_general_metric_counterexample` (`MedianReductionHadamard.lean:114`), on the 3-point Euclidean subspace $S = \{(0, 0), (-12/13, 5/13), (12/13, 5/13)\} \subset \mathbb{R}^2$ with $P = \frac{1}{2}\delta_{y_1} + \frac{1}{2}\delta_{y_2}$ and Huber transformation $\tau = \tau_{\mathsf{h}, 1}$ ($x_0 = 1$). Here $m = (0, 0)$ satisfies $m \in B_0 \cap \mathrm{argmin}\, v_\tau$, yet $d(y_1, y_2) = 24/13 < 2$, so $y_1, y_2$ strictly minimize the median objective and $m \notin \mathrm{frechetMedians}$.
- **Repaired statements**: `MedianReduction.affineReduction_of_nonempty` (general metric spaces assuming `(B₀ ∩ frechetMedians P Y o).Nonempty`) and `MedianReductionHadamard.affineReduction_hadamard` ($\mathrm{CAT}(0)$ spaces without any auxiliary nonemptiness hypothesis).

### 3. Geodesic extension union for proper subsegments in branching Hadamard spaces

- **Source location**: `sec_varineq_hadamard_median.tex`, Remark (ii) on non-unique medians following Theorem 6.6 (lines 320–325, `arXiv:2310.13668v4`).
- **Discrepancy**: For arbitrary distinct points $p, m \in M$ and $\mathcal{Y} := \bigcup \{\bar\gamma \in \Gamma_1 \mid \gamma_{p \to m} \subset \bar\gamma\}$, Remark (ii) asserts $\mathcal{Y} = L(\gamma_M) \cup \mathring\gamma_M \cup R(\gamma_M)$, where $\gamma_M$ parametrizes the full median segment $M$. While $\mathbb{P}(Y \in \mathcal{Y}) = 1$ and $L(\gamma_M) \cup \mathring\gamma_M \cup R(\gamma_M) \subseteq \mathcal{Y}$ always hold, equality can fail in branching Hadamard spaces when $\gamma_{p \to m}$ is a proper subsegment of $M$ ending at an interior branching vertex of $M$, since extensions of $\gamma_{p \to m}$ may branch off before reaching the rest of $M$.
- **Lean counterexample**: `Papers.arxiv_2310_13668.rem_nearmedianunique_proper_subsegment_counterexample` (`MedianTripodExample.lean:238`), constructed on the 3-ray Hadamard tripod `Metric.MetricTripod` with $P = \frac{1}{2}\delta_{x_0} + \frac{1}{2}\delta_{y_0}$ ($x_0$ on ray 0 at distance $1$, $y_0$ on ray 1 at distance $2$). Here $M = [x_0, y_0]$ passes through the origin, and choosing $p = x_0$, $m = \mathrm{origin}$ puts ray 2 inside $\mathcal{Y} = \mathrm{geodesicExtensionUnion}(\gamma_{p \to m})$ even though ray 2 is disjoint from $L(\gamma_M) \cup \mathring\gamma_M \cup R(\gamma_M)$.
- **Repaired statements**: `MedianExtensionUnion.geodesicExtensionUnion_Icc_eq` (equality when $\gamma = \gamma_M$ spans all of $M$), `MedianUnique.medianConcentration_extensionUnion_prob`, `MedianUnique.medianConcentration_subset_extensionUnion_of_pair` ($\mathbb{P}(Y \in \mathcal{Y}) = 1$ and inclusion), and `MedianUniqueCriteria.geodesicExtensionUnion_eq_single_geodesic_of_nonbranching` (full characterization in non-branching $\mathrm{CAT}(0)$ spaces).

### 4. Intermediate bowtie inclusion in the Minsker sphere example

- **Source location**: `sec_varineq_hadamard_median.tex`, Example on the sphere of radius $\sqrt{k}$ (lines 648 and 655, `arXiv:2310.13668v4`).
- **Discrepancy**: In the derivation for $Y = \sqrt{k}\, X / \|X\|$ with $v = q / \|q\|$, lines 648 and 655 assert the inclusion
  $$A(0, q, \eta) \supseteq \{y \in \mathbb{R}^k \mid \eta^2 \|q\|^2 + \langle y, v \rangle^2 \le (1 - \eta^2) \|y\|^2\}.$$
  Using $\|y - q\|^2 = \|y\|^2 - 2\langle y, q \rangle + \|q\|^2$, this inequality only accounts for $\|y\|^2 + \|q\|^2$ and omits $-2\langle y, q \rangle$, which is positive whenever $\langle y, v \rangle < 0$ (making $\|y - q\|^2 > \|y\|^2 + \|q\|^2$).
- **Lean counterexample**: `Papers.arxiv_2310_13668.minsker_bowtie_subset_counterexample` (`MedianMinskerExample.lean:61`), taking $k = 2$, $q = (7/5, 0)$, $y = (-3\sqrt{2}/5, 4\sqrt{2}/5)$ (so $\|y\|^2 = 2$ and $\|q\| < \sqrt{2}$), and $\eta = 1/2$, which satisfies $\eta^2\|q\|^2 + \langle y, v \rangle^2 \le (1 - \eta^2)\|y\|^2$ while $y \notin A(0, q, \eta)$.
- **Repaired statements**: `MedianMinskerExample.minsker_sphere_varFunctional_ge`, `minsker_sphere_eventually_ge`, and `minsker_sphere_liminf_ge`, which bound $\|y - q\|^2 \le 2(1 + \sqrt{\delta})k$ whenever $|\langle u, v \rangle| \le \sqrt{\delta}$ and $\|q\| < \sqrt{k}$, choosing $\eta^2 = \frac{1 - \delta}{2(1 + \sqrt{\delta})}$ to recover the full $1/8$ asymptotic lower bound.

### 5. Domain and scale dependence in Corollary 6.18 (i)

- **Source location**: `sec_varineq_hadamard_median.tex`, Corollary 6.18 (i) (lines 722–745, specifically lines 727–732 and 740–744, `arXiv:2310.13668v4`).
- **Discrepancy**: Case (i) ($\zeta = 0$) assumes only that $\rho$ is continuous at $m + x$ and $\rho(m + x) \ge c$ on the boundary sphere $\|x\| = \delta$, and asserts a lower bound $C \|q - m\|^2$ on $B(m, \delta)$ with $C > 0$ depending only on $k, c, \zeta$ (not $\delta$). Without a lower density bound throughout the open ball $B(0, \delta)$ and allowing $C$ to depend on $\delta$ (scaling as $c\,\delta^{k-1}$ in the bowtie calculation), the claimed uniform constant $C$ fails: probability mass outside a thin shell near $\|x\| = \delta$ can be shifted arbitrarily far from $m$ while preserving uniqueness of the median and the boundary condition on $\|x\| = \delta$, making the quadratic coefficient arbitrarily small.
- **Lean counterexample**: `Papers.arxiv_2310_13668.cor_varinequ_median_case_i_counterexample` (`MedianEuclideanCorollaries.lean:231`), constructing for every $C > 0$ a radially symmetric probability density $\rho$ on $\mathbb{R}^2$ with unique Fréchet median $m = 0$, continuous and $\ge 1$ on the unit circle $\|x\| = 1$, such that $\mathbb{E}[\|Y - q\| - \|Y\|] < C\|q\|^2$ for all $q \in B(0, 1) \setminus \{0\}$.
- **Repaired statement**: `MedianEuclideanCorollaries.cor_varinequ_median_case_i_repaired`, assuming $\rho(m + x) \ge c$ for all $x \in B(0, \delta)$ and allowing $C > 0$ to depend on $k, c, \delta$ (with explicit scaling $c\,\delta^{k-1}$).

### 6. Endpoint behavior for non-unique real-line medians in Remark (i) following Theorem 6.6

- **Source location**: `sec_varineq_hadamard_median.tex`, Remark (i) on non-unique medians following Theorem 6.6 (line 318, `arXiv:2310.13668v4`).
- **Discrepancy**: After stating that $m \in \mathbb{R}$ is a median of $Y$ iff $\mathbb{P}(Y \ge m) \ge \frac{1}{2}$ and $\mathbb{P}(Y \le m) \ge \frac{1}{2}$, the second sentence of Remark (i) states: *"Furthermore, if the median is not unique, $\mathbb{P}(Y \ge m) = \mathbb{P}(Y \le m) = \frac{1}{2}$ for all medians $m$."* While this holds for every strictly interior median $m \in (m_{\mathsf{L}}, m_{\mathsf{R}})$ of a non-unique median interval $[m_{\mathsf{L}}, m_{\mathsf{R}}]$, it fails at the interval endpoints $m_{\mathsf{L}}$ and $m_{\mathsf{R}}$ whenever $Y$ places positive mass at an endpoint: at the left endpoint $m_{\mathsf{L}}$ one has $\mathbb{P}(Y \le m_{\mathsf{L}}) = \frac{1}{2}$ while $\mathbb{P}(Y \ge m_{\mathsf{L}}) = \frac{1}{2} + \mathbb{P}(Y = m_{\mathsf{L}})$, and symmetrically at $m_{\mathsf{R}}$.
- **Lean counterexample**: `Papers.arxiv_2310_13668.rem_nearmedianunique_real_endpoint_counterexample` (`RealLineMedian.lean:425`), taking $P = \frac{1}{2}\delta_{-1} + \frac{1}{2}\delta_1$ on $\mathbb{R}$, where the median set is $[-1, 1]$ (non-unique), yet $\mathbb{P}(Y \ge -1) = 1 \ne \frac{1}{2}$ at $m = -1$ and $\mathbb{P}(Y \le 1) = 1 \ne \frac{1}{2}$ at $m = 1$.
- **Repaired statement**: `RealLineMedian.real_nonunique_median_interior_eq_half` (`RealLineMedian.lean:502`), proving that for any two medians $a < b$, $[a, b] \subseteq \mathrm{frechetMedians}$, $\mathbb{P}(Y \ge m) = \mathbb{P}(Y \le m) = \frac{1}{2}$ and $\mathbb{P}(Y = m) = 0$ for all $m \in (a, b)$, while the endpoints satisfy $\mathbb{P}(Y \le a) = \mathbb{P}(Y \ge b) = \frac{1}{2}$ and $\mathbb{P}(Y \in (a, b)) = 0$.

---

### Typographical and Formalization Notes

1. **Proposition 4.10 (iii) sign typo (`sec_distfun.tex:200`, `arXiv:2310.13668v4`)**: The display equation prints `- t(t-1) d(q,p)^2` where `- t(1-t) d(q,p)^2` is intended (and used in Lemma 4.12 at line 231). Note that `- t(t-1) \ge - t(1-t)` on $t \in [0, 1]$, so the printed display is weaker rather than false; `StrongConvexity.dist_sq_catZeroGeodesic_le` proves the intended `- t(1-t)` $\mathrm{CAT}(0)$ inequality.
2. **Proposition 4.6 (ii) interval nontriviality (`sec_distfun.tex:79-90`, `arXiv:2310.13668v4`)**: `GConvexityCharacterization.isGConvexOn_of_secant_upper` makes explicit the assumption `I.Nontrivial` (that $I$ contains at least two points) so that secant conditions are non-vacuous and one-sided trims/derivatives are well-defined.
3. **Theorem 6.21 closed geodesic domain (`sec_varineq_hadamard_median.tex:920-937`, `arXiv:2310.13668v4`)**: `MedianGeodesic.median_geodesic_bound` makes explicit that the supporting unit-speed geodesic $(\gamma_0, I_0)$ has closed domain (`IsClosed I₀`, e.g. $I_0 = [a, b]$ or $\mathbb{R}$), ensuring that $\gamma_0(I_0)$ is closed and geodesically convex so the nearest-point projection $p$ exists inside $\gamma_0(I_0)$.
4. **Hilbert uniform-segment orientation (`sec_varineq_hadamard_median.tex:1023`, `arXiv:2310.13668v4`)**: Line 1023 writes $s := \langle q, v \rangle = \|p\|$ and relies on the orientation $\gamma^{-1}(p) \ge 0$ of Theorem 6.21. For arbitrary $q \in \mathcal{Q}$ (including $\langle q, v \rangle < 0$), $s := |\langle q, v \rangle| = \|p\|$, and reorienting $v$ by $\operatorname{sgn}(\langle q, v \rangle)$ leaves the symmetric distribution of $U v$ invariant; `HilbertUniformMedian.hilbert_uniformSegment_median_example` proves the bound for all $q \in \mathcal{Q}$ with $s = |\langle q, v \rangle|$.
5. **Affine $\mathcal{F}$-convexity boundary caveat (`sec_distfun.tex:15`, `arXiv:2310.13668v4`)**: Line 15 remarks that when $\mathcal{G}$ is the set of affine functions on $\mathbb{R}$, a function is $\mathcal{G}$-convex iff it is convex. On closed intervals with infinite one-sided slope at an endpoint—such as $f(t) = -\sqrt{t}$ on $[0, 1]$ at $t_0 = 0$—a finite-slope affine lower tangent at the boundary point need not exist unless the domain $I$ is open; `GConvexity.isFConvex_affine_iff_convexOn_of_isOpen` proves the equivalence on open intervals, and `GConvexity.not_isFConvex_affine_neg_sqrt_Icc` verifies the $[0, 1]$ boundary caveat.
6. **Stick-figure (`fig:stickfig`) caption subfigure range typos (`sec_varineq_hadamard_median.tex:505`, `arXiv:2310.13668v4`)**: The caption of the stick-figure illustration writes `"In (b) -- (f) the orange color depicts..."` and `"In (f) the probability mass in the legs and in the head each make up one half in total"` while the figure contains seven panels `(a)`–`(g)` where `(b)`–`(g)` carry orange distributions, `(f)` is a 4-point discrete distribution on the neck, hip, and arm outer tips, and `(e)` and `(g)` place mass $\frac{1}{2}$ on the head and $\frac{1}{2}$ on the legs. `StickFigureExamples` and `StickFigureContinuousExamples` formalize all seven panels `(a)`–`(g)` faithfully as drawn and described.
