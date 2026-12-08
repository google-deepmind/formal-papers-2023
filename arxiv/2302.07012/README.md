# `arxiv-2302.07012` — Sparse Bayesian Inference with Regularized Gaussian Distributions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, standard Lean axioms: `propext`, `Classical.choice`,
`Quot.sound`) of:

> Jasper M. Everink, Yiqiu Dong, and Martin S. Andersen, *Sparse Bayesian Inference with
> Regularized Gaussian Distributions*, `arXiv:2302.07012v1` (published in *Inverse Problems*
> **39**(11), 115004, 2023, DOI `10.1088/1361-6420/acf9c5`).

## Formalization Notes

Source: Jasper M. Everink, Yiqiu Dong, and Martin S. Andersen, *Sparse Bayesian Inference with
Regularized Gaussian Distributions*, `arXiv:2302.07012v1` (`main.tex`;
published in *Inverse Problems* **39**(11), 115004, 2023, DOI `10.1088/1361-6420/acf9c5`). All line numbers and labels
below refer to the staged `arXiv:2302.07012v1` LaTeX manuscript `main.tex`.

---

### 1. Nonempty Interior / Relative-Interior Conditions in Theorems 2.4 and 2.5

* **Source location**: Section 2.1, Theorem 2.4 (`main.tex:255–281`),
  and Section 2.2, Theorem 2.5 (`main.tex:326–335`), in
  `arXiv:2302.07012v1`.
* **Note**:
  * Theorem 2.4 assumes only that $\mathbf{U} \subset \mathbb{R}^k$ and
    $\mathbf{V} \subset \mathbb{R}^{n-k}$ are compact, then argues in `main.tex:280` that the
    continuous injective image $h(\mathbf{U} \times \mathbf{V}) \subseteq \mathbb{R}^n$ of the
    "$n$-dimensional set" $\mathbf{U} \times \mathbf{V}$ contains a nonempty open subset of
    $\mathbb{R}^n$. If either $\mathrm{int}(\mathbf{U}) = \emptyset$ in $\mathbb{R}^k$ or
    $\mathrm{int}(\mathbf{V}) = \emptyset$ in $\mathbb{R}^{n-k}$, the product
    $\mathbf{U} \times \mathbf{V}$ has empty interior (and can lie inside a lower-dimensional
    subspace of Lebesgue measure zero), so $\mathbb{P}(\mathrm{prox}_f^{\Sigma^{-1}}(\mathbf{x}^\star)
    \in s(\mathbf{U}))$ can vanish.
  * Similarly, Theorem 2.5 assumes only that $\mathbf{F}_{\mathbf{I}}$ is a nonempty compact subset
    of $\{\mathbf{x} \in \mathbb{R}^n \mid D_i \mathbf{x} - \mathbf{d}_i = \mathbf{0}\ (\forall i \in
    \mathbf{I}) \text{ and } D_i \mathbf{x} - \mathbf{d}_i \neq \mathbf{0}\ (\forall i \notin
    \mathbf{I})\}$. When the active affine flat $\mathbf{A}_{\mathbf{I}} = \{\mathbf{x} \in
    \mathbb{R}^n \mid \forall i \in \mathbf{I},\, D_i \mathbf{x} = \mathbf{d}_i\}$ has positive
    dimension, a lower-dimensional compact subset $\mathbf{F}_{\mathbf{I}} \subset
    \mathbf{A}_{\mathbf{I}}$ (such as a singleton) has preimage of Lebesgue measure zero in
    $\mathbb{R}^n$, giving zero probability under the Gaussian law.
* **Lean counterexamples**:
  * `Papers.arxiv_2302_07012.regularizedGaussian_low_dim_empty_interior_eq_zero`
    (`Papers/arxiv_2302_07012/RegularizedGaussian.lean`): for $n = 3, k = 2$,
    $\mathbf{x}^\star \sim \mathcal{N}(\mathbf{0}, I_3)$, $f(\mathbf{x}) = |x_3|$, non-singleton
    compact segment $\mathbf{U} = [0, 1] \times \{0\} \subset \mathbb{R}^2$ with embedding
    $s(u_1, u_2) = (u_1, u_2, 0)$, and $\mathbf{V} = [-1, 1] \subset \mathbb{R}^1$ with
    $d(\mathbf{u}, v) = (0, 0, v) \in \partial f(s(\mathbf{u}))$, every printed hypothesis of
    Theorem 2.4 holds, while $\mathbb{P}(\mathrm{prox}_f^I(\mathbf{x}^\star) \in s(\mathbf{U})) = 0$.
  * `Papers.arxiv_2302_07012.groupSparsity_singleton_eq_zero`
    (`Papers/arxiv_2302_07012/GroupSparsity.lean`): for $n = 2, k = 1, p = 2$,
    $D_1 = \begin{bmatrix} 1 & 0 \end{bmatrix}$, $d_1 = 0$, $\mathbf{I} = \{1\}$, and singleton
    $\mathbf{F}_{\{1\}} = \{(0, 0)\} \subset \{0\} \times \mathbb{R}$, every printed hypothesis of
    Theorem 2.5 holds under $\mathbf{x}^\star \sim \mathcal{N}(\mathbf{0}, I_2)$, while
    $\mathbb{P}(\mathrm{prox}_f^I(\mathbf{x}^\star) \in \mathbf{F}_{\{1\}}) = 0$.
* **Amended statements**:
  * `Papers.arxiv_2302_07012.regularizedGaussian_pos_of_subdiff_param` and
    `Papers.arxiv_2302_07012.prob_variableMetricProx_mem_image_pos`
    (`Papers/arxiv_2302_07012/RegularizedGaussian.lean`) prove Theorem 2.4 via Brouwer's invariance
    of domain when $(\mathrm{int}\,\mathbf{U}) \neq \emptyset$ and
    $(\mathrm{int}\,\mathbf{V}) \neq \emptyset$ ($k \le n$).
  * `Papers.arxiv_2302_07012.regularizedGaussian_groupSparsity_pos` and
    `Papers.arxiv_2302_07012.prob_variableMetricProx_groupSparsity_pos`
    (`Papers/arxiv_2302_07012/GroupSparsity.lean`) prove Theorem 2.5 for all $p \ge 1$ when
    $\mathbf{F}_{\mathbf{I}}$ has nonempty relative interior in the active affine flat
    $\mathbf{A}_{\mathbf{I}}$ ($\exists \mathbf{x}_0 \in \mathbf{F}_{\mathbf{I}},\, \exists r > 0,\,
    B(\mathbf{x}_0, r) \cap \mathbf{A}_{\mathbf{I}} \subseteq \mathbf{F}_{\mathbf{I}}$).

---

### 2. Non-Convexity of Underdetermined Support in Corollary 3.2 (Second Paragraph)

* **Source location**: Section 3.2, Corollary 3.2, second paragraph (`main.tex:708–709`), in
  `arXiv:2302.07012v1`.
* **Note**: After establishing the union-of-closures support formula
  $\mathrm{supp}(\mathbf{x}^\star) = \bigcup_{j \in \tilde{\mathbf{J}}} \overline{\mathbf{F}_j}$ in
  the first paragraph (`main.tex:701–706`), the second paragraph states without proof that when $f$
  is symmetric and positively homogeneous under Assumption 2 and well-posedness of
  equation (3.8), $\mathrm{supp}(\mathbf{x}^\star)$ is a linear subspace, and that
  when $f = \chi_{\mathbf{C}} + g$ ($\mathbf{C}$ closed convex, $g$ symmetric and positively
  homogeneous), $\mathrm{supp}(\mathbf{x}^\star)$ is convex. In dimension $n \ge 3$, distinct
  coordinate rays can satisfy $\partial f(\mathbf{x}) \cap \mathrm{range}(A^T) \neq \emptyset$ while
  their positive combinations do not, so $\mathrm{supp}(\mathbf{x}^\star)$ is a finite union of
  closed polyhedral cones that need not be convex or closed under addition.
* **Lean counterexample**: `Papers.arxiv_2302_07012.underdetermined_lasso_support_not_convex_fin_three`
  (`Papers/arxiv_2302_07012/UnderdeterminedSupport.lean`) sets $n = 3, m = 2$,
  $A = \begin{bmatrix} 3 & 0 & 2 \\ 0 & 3 & 2 \end{bmatrix}$, and
  $\hat{\mathbf{q}} \sim \mathcal{N}(\mathbf{0}, I_2)$, and considers both $f_1(\mathbf{x}) =
  \|\mathbf{x}\|_1$ and $f_2(\mathbf{x}) = \chi_{\mathbb{R}_+^3}(\mathbf{x}) + \|\mathbf{x}\|_1$.
  Both satisfy Assumption 2 and well-posedness of equation (3.8), and both
  $\mathbf{e}_1 = (1, 0, 0)$ and $\mathbf{e}_2 = (0, 1, 0)$ belong to
  $\mathrm{supp}(\mathbf{x}^\star)$, whereas $\frac{1}{2}\mathbf{e}_1 + \frac{1}{2}\mathbf{e}_2 =
  (1/2, 1/2, 0)$ lies in neither support; hence neither support is convex and the support for $f_1$
  is not a linear subspace.
* **Amended statements**: `Papers/arxiv_2302_07012/UnderdeterminedSupport.lean` proves the exact
  first paragraph of Corollary 3.2 (`Papers.arxiv_2302_07012.support_underdeterminedSol_eq_biUnion_closure`),
  alongside the sharp cone and symmetry properties of the second paragraph: closure under all real
  scalar multiples (`Papers.arxiv_2302_07012.support_underdeterminedSol_smul_of_symm_posHomog`), closure
  under nonnegative scalar multiples when $\mathbf{C}$ is a convex cone
  (`Papers.arxiv_2302_07012.support_underdeterminedSol_indicator_cone_add_posHomog`), and invariance of
  the support under positive regularization rescaling $\gamma > 0$ as invoked in Section 5.3
  (`Papers.arxiv_2302_07012.support_underdeterminedSol_scale_invariant`).

---

### 3. Sign of the Dimension Exponent (and Zero Vertical Shift) in Lemma 4.1

* **Source location**: Section 4, Lemma 4.1 (equation (4.3), `main.tex:733–738`), in
  `arXiv:2302.07012v1`.
* **Note**: Equation (4.3) (`main.tex:736`) prints the
  exponent $\delta^{-\dim(\mathbf{F}_j)/2}$, whereas the proof's conclusion (`main.tex:751`) and all
  subsequent formulas (`main.tex:760, 768, 802`) use the normalized exponent
  $\delta^{+\dim(\mathbf{F}_j)/2}$ because the unnormalized integral scales as
  $\delta^{-\dim(\mathbf{F}_j)/2}$ so its reciprocal normalizing factor scales as
  $\delta^{+\dim(\mathbf{F}_j)/2}$. In addition, `main.tex:734` phrases positive homogeneity as
  equivalent to $\mathrm{epi}(f)$ being a polyhedral cone "up to an additive constant", whereas
  $f(\gamma \mathbf{x}) = \gamma f(\mathbf{x})$ requires that additive constant to be $0$
  ($f(\mathbf{0}) = 0$).
* **Lean counterexamples**: `Papers.arxiv_2302_07012.not_exists_const_neg_exp_scaledCondPrior_fin_one`
  (`Papers/arxiv_2302_07012/HierarchicalGibbs.lean`) verifies on $n = 1$, $f = 0$, $L = [1]$
  ($\mathbf{F} = \mathbb{R}$, $\dim(\mathbf{F}) = 1$) that no $\delta$-independent constant $K$
  normalizes $K \delta^{-1/2} \exp(-\frac{\delta}{2} x^2)$ simultaneously at $\delta = 1$ and
  $\delta = 4$; `Papers.arxiv_2302_07012.not_isPosHomogeneousEReal_const_one` records that $f \equiv 1$
  is not positively homogeneous.
* **Amended statements**: `Papers.arxiv_2302_07012.hasPolyhedralEpigraph_and_isPosHomogeneous_iff_cone`,
  `Papers.arxiv_2302_07012.setLIntegral_scaledCondPriorKernel`, and
  `Papers.arxiv_2302_07012.exists_normalizedCondPriorDensity`
  (`Papers/arxiv_2302_07012/HierarchicalGibbs.lean`) establish the exact cone-epigraph equivalence,
  the unconditional $\delta^{-\dim(\mathbf{F}_j)/2}$ integral scaling law, and the normalized
  $\delta^{+\dim(\mathbf{F}_j)/2}$ conditional prior density on $\mathbf{F}_j$.

---

### 4. Codomain in Lemma B.2 / Corollary B.3 and Pointwise Sum Image in Lemma B.4

* **Source location**: Appendix B, Lemma B.2 (`main.tex:1073–1075`), Corollary B.3
  (`main.tex:1089–1091`), and Lemma B.4 (`main.tex:1093–1098`), in
  `arXiv:2302.07012v1`.
* **Note**:
  * Lemma B.4 defines $h(\mathbf{u}, \mathbf{v}) = \phi(\mathbf{u}, \mathbf{v}) +
    \psi(\mathbf{u}, \mathbf{v})$ on compact $\mathbf{U} \times \mathbf{V}$ and states that when $h$
    is injective it is a homeomorphism onto the Minkowski sum $\phi(\mathbf{U}, \mathbf{V}) +
    \psi(\mathbf{U}, \mathbf{V})$. When $\phi$ and $\psi$ share a variable (as in Theorem 2.4 where
    $\psi(\mathbf{u}, \mathbf{v}) = \Sigma d(\mathbf{u}, \mathbf{v})$), the image
    $h(\mathbf{U} \times \mathbf{V})$ is the pointwise sum image rather than the Minkowski sum, and
    need not even have the same cardinality as the Minkowski sum.
  * Lemma B.2 and Corollary B.3 write $f : \mathbb{R}^n \to \mathbb{R} \cup \{\infty\}$ by notation
    carryover from convex functionals, whereas in Proposition 2.3 (`main.tex:250`) Corollary B.3 is
    applied to the vector-valued inverse proximal map $\mathbf{z} \mapsto \mathbf{z} + \Sigma
    \nabla f(\mathbf{z}): \mathrm{dom}(f) \to \mathbb{R}^n$; for a scalar-valued Lipschitz map
    $\mathbb{R}^n \to \mathbb{R}$ ($n \ge 2$), null sets in $\mathbb{R}^n$ need not map to null
    sets in $\mathbb{R}^1$.
* **Lean counterexamples**: `Papers.arxiv_2302_07012.sweeping_image_ssubset_minkowskiSum_fin_two`,
  `Papers.arxiv_2302_07012.isEmpty_homeomorph_sweeping_minkowskiSum`, and
  `Papers.arxiv_2302_07012.exists_lipschitz_real_codomain_volume_image_pos`
  (`Papers/arxiv_2302_07012/AppendixMeasureTopology.lean`).
* **Amended statements**: `Papers.arxiv_2302_07012.sweepingHomeomorph` and
  `Papers.arxiv_2302_07012.image_sweeping_eq_minkowskiSum_of_split` establish the homeomorphism onto the
  pointwise sum image (and its agreement with the Minkowski sum when $\phi, \psi$ depend on
  separate variables), while `Papers.arxiv_2302_07012.volume_image_eq_zero_of_locallyLipschitzOn`,
  `Papers.arxiv_2302_07012.measure_image_eq_zero_of_locallyLipschitzOn`, and
  `Papers.arxiv_2302_07012.absolutelyContinuous_map_of_range_subset_locallyLipschitzOn` establish Lemma
  B.2 and Corollary B.3 on open subsets of $\mathbb{R}^n$ into $\mathbb{R}^n$.

## Source & Attribution

- **Title**: *Sparse Bayesian inference with regularized Gaussian distributions*
- **Author(s)**: Jasper M Everink, Yiqiu Dong, Martin S Andersen
- **Copyright**: Copyright © 2023 Jasper M Everink, Yiqiu Dong, Martin S Andersen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07012 (`arXiv:2302.07012v1`); DOI: https://doi.org/10.1088/1361-6420/acf9c5; *Inverse Problems* **39**(11), 115004 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Mathematical Overview

This formalization covers all definitions, propositions, lemmas, theorems, corollaries, Bayesian
hierarchical conditional distributions, polyhedral face-dimension formulas, and analytical
optimization identities in Sections 1–5 and Appendices A–B of `arXiv:2302.07012v1`
(`main.tex`), proved under standard Lean axioms only (zero
external axioms and zero unproven conjecture hypotheses).

Empirical numerical experiments and figure plots in Section 5 (fixed-iteration ADMM trajectories
for 1D deblurring in Subsections 5.1–5.2 and 2D Shepp–Logan sparse-angle CT plots in Subsection
5.3) are numerical illustrations rather than formal theorems; all mathematical claims invoked in
Section 5 — strict positive definiteness and full rank of the 1D Gaussian blur Toeplitz operator
(`posDef_gaussianBlurMatrix`), equivalence between unperturbed regularized least squares and MAP
estimation (`isMin_regLeastSquares_iff_isMax_posteriorKernel`), and invariance of the
underdetermined support with respect to regularization strength $\gamma > 0$
(`support_underdeterminedSol_scale_invariant`) — are formalized explicitly. Four statement
discrepancies in `arXiv:2302.07012v1` are documented alongside compiling counterexamples and
amended theorems in `## Formalization Notes`.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_07012/` | Umbrella module re-exporting all 10 leaf modules. |
| `AppendixMeasureTopology.lean` | Appendix B: pushforward topological support (Lemma B.1), local Lipschitz preservation of Lebesgue null sets (Lemma B.2), pushforward absolute continuity (Corollary B.3), compact sweeping homeomorphism (Lemma B.4 + Minkowski-sum counterexamples), and product invariance-of-domain helper. |
| `RegularizedGaussian.lean` | Section 2.1: regularized Gaussian measure (`Definition 2.1`), full-rank least-squares and generalized Tikhonov closed forms, pushforward support (`Proposition 2.2`), smooth locally-Lipschitz-gradient absolute continuity (`Proposition 2.3`), and low-dimensional positive-mass theorem (`Theorem 2.4` + empty-interior counterexample). |
| `GroupSparsity.lean` | Section 2.2: group-sparsity regularizer $\sum_{i=1}^k \|D_i \mathbf{x} - \mathbf{d}_i\|_p$, $\ell_p$ smoothness off the origin and subdifferential ball inclusion at zero, and positive regularized Gaussian mass on active group-sparse flats for all $p \ge 1$ (`Theorem 2.5` + singleton counterexample). |
| `PolyhedralPartition.lean` | Section 2.2: polyhedral epigraph characterization and Rockafellar–Wets max-affine + polyhedral-indicator equivalence (`Assumption 2`), polyhedral partition equivalence between subdifferential classes and epigraph-face relative-interior projections (`Definition 2.6`), and cellwise constant subdifferential orthogonality (`Lemma 2.7`). |
| `PolyhedralDecomposition.lean` | Section 2.2: canonical Euclidean volume on affine subspaces, direct-sum decomposition $\mathbb{R}^n = W \oplus \Sigma W^\perp$, positive mass of every polyhedral cell, and `Theorem 2.8` conditional Gaussian and penalized-kernel density decomposition. |
| `BayesianInverseProblems.lean` | Sections 3.1–3.2: overdetermined joint precision $\lambda A^T A + \delta L^T L$, distributional equivalence of randomized regularized least squares with `regularizedGaussian`, face-conditional posterior and prior ratio, and underdetermined source-condition support characterization (`Lemma 3.1`). |
| `UnderdeterminedSupport.lean` | Sections 3.2 & 5.3: polyhedral union-of-closures support formula (`Corollary 3.2`, Part 1), symmetric/positive cone structure (`Corollary 3.2`, Part 2 repaired), regularization-scale invariance, and 3D $\ell_1$ non-convexity counterexample. |
| `FaceDimension.lean` | Section 4: `Proposition 4.2` polyhedral cell dimension formulas for $\chi_{\mathbb{R}_+^n}$, $\gamma \|\mathbf{x}\|_1$, full-row-rank $\gamma \|D\mathbf{x}\|_1$, graph and $d$-dimensional grid anisotropic total variation $N_{\mathrm{flat}}(\mathbf{x})$, and nonnegative anisotropic total variation $N_{\mathrm{nz\text{-}flat}}(\mathbf{x})$. |
| `HierarchicalGibbs.lean` | Section 4: polyhedral cone epigraph characterization, conditional prior scaling (`Lemma 4.1` + exponent-sign counterexample), Gamma hyperparameter conditionals, one-step Gibbs transition measure (`Algorithm 4.1`), and joint 2D nonnegative TV benchmark (`Figure 3`). |
| `SeparableAdmm.lean` | Section 1, Section 5.1 & Appendix A: MAP equivalence, consensus reformulation, block-separable proximal decoupling, Euclidean indicator projection, $\ell_1$ soft thresholding, ADMM step and fixed-point global optimality (`Algorithm A.1`), and positive definiteness of the 1D Gaussian blur Toeplitz matrix. |

## Source Correspondence

| Source item (`main.tex`, `arXiv:2302.07012v1`) | Lean declaration(s) (`Papers.arxiv_2302_07012.*`) | Module |
|:--- |:--- |:--- |
| Section 1, equation (1.2) (`lines 148–155`) | `isMin_regLeastSquares_iff_isMax_posteriorKernel` | `SeparableAdmm` |
| Section 2.1, equation (2.1) (`lines 190–200`) | `posDef_smul_transpose_mul_self_of_ker_eq_bot`, `leastSquares_minimizers_eq_variableMetricProxSet` | `RegularizedGaussian` |
| Assumption 1 & Definition 2.1 (`lines 203–217`) | `regularizedGaussian`, `hasLaw_variableMetricProx`, `isProbabilityMeasure_regularizedGaussian` | `RegularizedGaussian` |
| Section 2.1, Tikhonov example (`lines 218–221`) | `variableMetricProx_tikhonov`, `regularizedGaussian_tikhonov` | `RegularizedGaussian` |
| Proposition 2.2 (`lines 225–234`) | `closure_range_variableMetricProx`, `support_regularizedGaussian` | `RegularizedGaussian` |
| Proposition 2.3 (`lines 238–251`) | `absolutelyContinuous_regularizedGaussian_of_locallyLipschitzOn_grad` | `RegularizedGaussian` |
| Theorem 2.4 (`lines 255–281`) | `regularizedGaussian_pos_of_subdiff_param`, `prob_variableMetricProx_mem_image_pos`, `regularizedGaussian_low_dim_empty_interior_eq_zero` | `RegularizedGaussian` |
| Theorem 2.5 (`lines 326–352`) | `groupSparsityFun`, `regularizedGaussian_groupSparsity_pos`, `prob_variableMetricProx_groupSparsity_pos`, `groupSparsity_singleton_eq_zero` | `GroupSparsity` |
| Assumption 2 (`lines 356–363`) | `HasPolyhedralEpigraph`, `hasPolyhedralEpigraph_iff_exists_indicator_maxAffine` | `PolyhedralPartition` |
| Definition 2.6 (`lines 367–373`) | `polyhedralCell`, `polyhedralPartition`, `HasPolyhedralEpigraph.mem_polyhedralPartition_iff_exists_epigraph_face` | `PolyhedralPartition` |
| Lemma 2.7 (`lines 447–469`) | `cellSubdiff`, `exists_active_grad_orthogonal_on_cell`, `exists_active_grad_orthogonal_on_cell_of_repr` | `PolyhedralPartition` |
| Theorem 2.8 (`lines 472–519`) | `regularizedGaussian_cell_pos`, `exists_cond_density_proportional_gaussian_and_penalized`, `cond_regularizedGaussian_eq_withDensity` | `PolyhedralDecomposition` |
| Section 3.1, equations (3.1)–(3.5) (`lines 611–649`) | `posDef_jointPrecision_iff`, `jointLeastSquares_minimizers_eq_variableMetricProxSet`, `hasLaw_randomizedRegularizedLeastSquares`, `cond_overdetermined_eq_withDensity_and_likelihood_ratio` | `BayesianInverseProblems` |
| Lemma 3.1 (`lines 672–697`) | `exists_perturbation_mem_underdeterminedMinSet_iff`, `exists_perturbation_eq_underdeterminedSol_iff`, `support_underdeterminedSol_eq_closure`, `support_hasLaw_underdeterminedSol_eq_closure` | `BayesianInverseProblems` |
| Corollary 3.2 & Section 5.3 (`lines 701–709, 973`) | `subdiff_inter_range_nonempty_iff_of_mem_polyhedralPartition`, `support_underdeterminedSol_eq_biUnion_closure`, `support_underdeterminedSol_smul_of_symm_posHomog`, `support_underdeterminedSol_indicator_cone_add_posHomog`, `support_underdeterminedSol_scale_invariant`, `underdetermined_lasso_support_not_convex_fin_three` | `UnderdeterminedSupport` |
| Lemma 4.1 (`lines 733–753`) | `hasPolyhedralEpigraph_and_isPosHomogeneous_iff_cone`, `setLIntegral_scaledCondPriorKernel`, `exists_normalizedCondPriorDensity`, `not_exists_const_neg_exp_scaledCondPrior_fin_one` | `HierarchicalGibbs` |
| Section 4, equations (4.4)–(4.10) & Algorithm 4.1 (`lines 758–823`) | `hierarchicalJointKernel_eq_mul_factors`, `normalizeOnIoi_hierarchicalJointKernel_lam`, `normalizeOnIoi_hierarchicalJointKernel_del_of_eq_zero`, `setLIntegral_altPriorKernel`, `normalizeOnIoi_altGammaKernel`, `altHierarchicalGibbsStep`, `isProbabilityMeasure_altHierarchicalGibbsStep` | `HierarchicalGibbs` |
| Proposition 4.2 (`lines 827–853`) | `polyhedralCellDim_nonnegOrthantIndicator`, `polyhedralCellDim_scaledL1Reg`, `polyhedralCellDim_scaledMatrixL1Reg`, `polyhedralCellDim_anisotropicTV`, `polyhedralCellDim_nonnegAnisotropicTV`, `polyhedralCellDim_gridAnisotropicTV`, `polyhedralCellDim_gridNonnegAnisotropicTV` | `FaceDimension` |
| Section 5.1, Gaussian blur operator (`lines 866–886`) | `gaussianBlurMatrix`, `posDef_gaussianBlurMatrix`, `posDef_gaussianBlurMatrix_128` | `SeparableAdmm` |
| Appendix A, separable composite problem & Algorithm A.1 (`lines 1000–1053`) | `isMin_separableCompositeObj_iff_consensus`, `isMin_sum_proxObj_iff_forall_block`, `mem_variableMetricProxSet_indicator_iff_norm_le`, `variableMetricProx_smul_one_l1`, `admmStep`, `isMin_separableCompositeObj_of_admmStep_eq_self` | `SeparableAdmm` |
| Lemma B.1 (`lines 1056–1071`) | `support_map_eq_closure_image_of_continuousOn`, `support_map_eq_closure_image` | `AppendixMeasureTopology` |
| Lemma B.2 (`lines 1073–1087`) | `volume_image_eq_zero_of_locallyLipschitzOn`, `exists_lipschitz_real_codomain_volume_image_pos` | `AppendixMeasureTopology` |
| Corollary B.3 (`lines 1089–1091`) | `measure_image_eq_zero_of_locallyLipschitzOn`, `absolutelyContinuous_map_of_preimage_subset_locallyLipschitzOn`, `absolutelyContinuous_map_of_range_subset_locallyLipschitzOn` | `AppendixMeasureTopology` |
| Lemma B.4 (`lines 1093–1098`) | `sweepingHomeomorph`, `image_sweeping_eq_minkowskiSum_of_split`, `sweeping_image_ssubset_minkowskiSum_fin_two`, `isEmpty_homeomorph_sweeping_minkowskiSum` | `AppendixMeasureTopology` |
