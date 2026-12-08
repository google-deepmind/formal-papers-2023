# Cyclic Finsler Metrics on Homogeneous Spaces (`arXiv:2304.01034`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ju Tan and Ming Xu, *Cyclic Finser metrics on homogeneous spaces* (`arXiv:2304.01034`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Overview

This formalization covers the algebraic and variational geometry of cyclic homogeneous Finsler spaces developed across Sections 1–4 of `arXiv:2304.01034`:

1. **Minkowski Norms & Homogeneous Finsler Curvature (Section 2 — `Basic.lean`)**:
   - Fundamental tensor $g_y$, Cartan tensor $C_y$, Euler homogeneity identities ($g_y(y, \cdot) = \frac{1}{2} D(F^2)(y)$, $g_y(y, y) = F(y)^2$), symmetry of $C_y$, and variational orthogonality $C_y(y, \cdot, \cdot) = C_y(\cdot, y, \cdot) = C_y(\cdot, \cdot, y) = 0$.
   - Reductive homogeneous spaces $\mathfrak{g} = \mathfrak{h} \oplus \mathfrak{m}$, naturally reductive Finsler metrics, the homogeneous spray vector $\eta(y)$, the connection operator $N(y, v)$, and the homogeneous Riemann curvature operator $R_y$.

2. **Cyclic Homogeneous Finsler Spaces & Lie-Algebraic Rigidity (Sections 1 & 3 — `CyclicCurvature.lean`)**:
   - **Theorem 1.1**: Every naturally reductive cyclic homogeneous Finsler space $(G/H, F)$ is locally symmetric ($[\mathfrak{m}, \mathfrak{m}] \subseteq \mathfrak{h}$).
   - **Lemma 3.2**: In a cyclic Finsler Lie algebra $(\mathfrak{g}, F)$, any nonzero $y \in \mathfrak{g}$ satisfying $g_y([\mathfrak{g}, \mathfrak{g}], y) = 0$ has $\eta(y) = 0$, $N(y, v) = -\mathrm{ad}(y)(v)$, $\mathrm{ad}(y)$ self-adjoint with respect to $g_y$, and $R_y(u) = -\mathrm{ad}(y)^2(u)$; in particular, $R_y = 0$ for every nonzero central element $y \in \mathfrak{c}(\mathfrak{g})$.
   - **Theorem 1.2**: Positivity of the Ricci trace $\mathrm{tr}(R_y) > 0$ on $\mathfrak{c}(\mathfrak{g}) \cap [\mathfrak{g}, \mathfrak{g}] \setminus \{0\}$ implies that every cyclic Finsler nilpotent Lie group is Abelian.
   - **Theorem 1.3**: Every flat cyclic left-invariant Finsler Lie algebra ($R_y = 0$ for all $y \ne 0$) is Abelian. **Claim I** (`isLieAbelian_derivedSeries_one_of_flat`) establishes unconditionally that $[\mathfrak{g}, \mathfrak{g}]$ is Abelian across `FlatRegularity.lean`, `FlatBerwald.lean`, `FlatFlow.lean`, and `FlatAveraging.lean` (proving $C^\infty$ regularity and constancy of the Berwald connection via geodesic flow ODEs and averaging the indicatrix second-moment bilinear form with Milnor's flat-metric theorem); **Claims II and III** (`center_sup_derivedSeries_one_eq_top`, `derivedSeries_one_le_center`) deduce $\mathfrak{c}(\mathfrak{g}) + [\mathfrak{g}, \mathfrak{g}] = \mathfrak{g}$ and $[\mathfrak{g}, \mathfrak{g}] \subseteq \mathfrak{c}(\mathfrak{g})$, yielding unconditional `isLieAbelian_of_isCyclicFinsler_of_flat`.

3. **Cyclic Homogeneous $(\alpha, \beta)$ Metrics of Douglas Type (Section 4 — `AlphaBeta.lean`)**:
   - Explicit computation of the fundamental tensor $g_y$ of $F = \alpha \phi(\beta/\alpha)$ (`fundamentalTensor_alphaBetaNorm`, Eq. `(4.1)` `\label{013}`).
   - **Lemma 4.1**: When $\alpha$ is cyclic and $F$ is a homogeneous Douglas metric ($\alpha(X, [\mathfrak{m}, \mathfrak{m}]_{\mathfrak{m}}) = 0$), $(G/H, F)$ is cyclic if and only if $\Phi(r)\,\Psi(u, v, y) = 0$ on $\mathfrak{m} \setminus \{0\}$.
   - Second-order ODE rigidity for $\Phi(r) = \phi(r)\phi'(r) - r\phi'(r)^2 - r\phi(r)\phi''(r) = 0$ on $(-b_0, b_0)$ (`exists_sq_eq_quad_of_alphaBetaPhi_eq_zero`), showing $\phi(r)^2 = c_1 r^2 + c_2$ so $F$ is Riemannian.
   - **Theorem 1.4**: For a non-Riemannian homogeneous $(\alpha, \beta)$ metric of Douglas type with cyclic $\alpha$ and $X \ne 0$, $(G/H, F)$ is cyclic if and only if $\alpha([y, u]_{\mathfrak{m}}, y)[\alpha(y,y)\alpha(X,v) - \alpha(X,y)\alpha(v,y)] = \alpha([y, v]_{\mathfrak{m}}, y)[\alpha(y,y)\alpha(X,u) - \alpha(X,y)\alpha(u,y)]$ for all $u, v, y \in \mathfrak{m}$.

4. **Solvable Lie Algebras & Left-Invariant Cyclic Randers Metrics (Section 4 — `SolvableRanders.lean`)**:
   - Minkowski norm criterion for Randers functionals $F(y) = \|y\| + \langle X, y \rangle$ with $\|X\| < 1$ (`isMinkowskiNorm_randers`).
   - **Proposition 4.2**: Characterization of cyclic left-invariant Riemannian metrics on solvable Lie algebras with a flag of ideals in terms of self-adjointness of $\mathrm{ad}(e_k)$ and structure constants $c_{ik}^j = c_{jk}^i$ for $i < j < k$ (`isCyclicBilinForm_iff_structureConstants`).
   - **Section 4 Solvable Randers Construction**: On the $(d+1)$-dimensional solvable Lie algebra (`EuclideanSpace ℝ (Fin (d + 1))` with $[e_d, e_i] = a e_i$ for $i < d$, $[e_i, e_j] = 0$ for $i, j < d$, $a > 0$) and drift $X = c e_d$ ($c \in (-1, 1) \setminus \{0\}$), proves via Proposition 4.2 and Theorem 1.4 that $\alpha$ is cyclic and $F = \alpha + \beta$ is a genuine non-Riemannian left-invariant cyclic Randers metric (`isCyclicFinslerLieAlgebra_solvableSemidirect`).

## Module Inventory

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2304_01034/`](Papers/arxiv_2304_01034/) | Umbrella | Re-exports all eight paper modules |
| [`Basic.lean`](Papers/arxiv_2304_01034/Basic.lean) | Section 2 | `fundamentalTensor`, `cartanTensor`, `IsMinkowskiNorm`, `IsNaturallyReductiveFinsler`, `sprayVector`, `connectionOp`, `riemannCurvature` |
| [`FlatRegularity.lean`](Papers/arxiv_2304_01034/FlatRegularity.lean) | Section 3 | `sprayVector_eq_inverse`, `connectionCLM`, `berwaldConnLie`, `contDiffOn_berwaldConnLie`, `riemannCurvature_eq_of_berwaldConnLie_const` |
| [`FlatBerwald.lean`](Papers/arxiv_2304_01034/FlatBerwald.lean) | Section 3 | `berwaldCurvLie`, `berwaldRiemCurvLie`, `landsbergLie`, `covDerivCartanLie`, `berwaldCurvLie_eq_zero_of_landsberg_of_covDerivCartanLie` |
| [`FlatFlow.lean`](Papers/arxiv_2304_01034/FlatFlow.lean) | Section 3 | `landsbergLie_eq_zero_of_flat`, `covDerivCartanLie_eq_zero_of_flat`, `exists_berwaldConnLie_eq_const_of_flat` |
| [`FlatAveraging.lean`](Papers/arxiv_2304_01034/FlatAveraging.lean) | Section 3 | `isLieAbelian_derivedSeries_one_of_berwaldConnLie_const` |
| [`CyclicCurvature.lean`](Papers/arxiv_2304_01034/CyclicCurvature.lean) | Sections 1 & 3 | `IsCyclicFinsler`, `isSymmetricDecomposition_of_isCyclicFinsler_of_isNaturallyReductiveFinsler` (Thm 1.1), `riemannCurvature_eq_neg_ad_sq_of_orth_derived` & `riemannCurvature_eq_zero_of_mem_center` (Lem 3.2), `isLieAbelian_of_isNilpotent_of_isCyclicFinsler` (Thm 1.2), `isLieAbelian_derivedSeries_one_of_flat`, `center_sup_derivedSeries_one_eq_top`, `derivedSeries_one_le_center`, `isLieAbelian_of_isCyclicFinsler_of_flat` (Thm 1.3) |
| [`AlphaBeta.lean`](Papers/arxiv_2304_01034/AlphaBeta.lean) | Section 4 | `alphaBetaNorm`, `fundamentalTensor_alphaBetaNorm` (Eq. 4.1), `isCyclicFinsler_alphaBetaNorm_iff_mul_eq_zero` (Lem 4.1), `exists_sq_eq_quad_of_alphaBetaPhi_eq_zero`, `isCyclicFinsler_alphaBetaNorm_iff_psi_eq_zero` & `isCyclicFinsler_alphaBetaNorm_iff_eq` (Thm 1.4) |
| [`SolvableRanders.lean`](Papers/arxiv_2304_01034/SolvableRanders.lean) | Section 4 | `isMinkowskiNorm_randers`, `not_isRiemannianAlphaBeta_randers`, `isCyclicBilinForm_iff_structureConstants` (Prop 4.2), `solvableSemidirectBracket`, `isCyclicFinslerLieAlgebra_solvableSemidirect` |

## Formalization Notes

- **Homogeneous Riemann Curvature (`Basic.lean`)**: Following Section 2 (`\label{thm-homogeneous-Riemann-curvature}`, `[Hu2015-1, Hu2015-2]`) of `arXiv:2304.01034`, `riemannCurvature` adopts Huang's Lie-algebraic Riemann curvature operator formula directly on $\mathfrak{g}$.
- **Unconditional Proof of Theorem 1.3 (`\label{main-thm-2}`, Claim I)**: In `main.tex` (line 544), Claim I in the proof of Theorem 1.3 cites Akbar-Zadeh's 1988 constant-flag-curvature rigidity theorem (`B = 0`) and averages the fundamental tensor over the indicatrix to apply Milnor's 1976 theorem on flat left-invariant Riemannian metrics. Here, `FlatRegularity.lean`, `FlatBerwald.lean`, `FlatFlow.lean`, and `FlatAveraging.lean` establish Claim I (`isLieAbelian_derivedSeries_one_of_flat`) directly on finite-dimensional Lie algebras $\mathfrak{g}$ from $R_y = 0$: proving $L = 0$ and $\nabla C = 0$ along the geodesic spray flow, deducing $B = 0$ and constancy of the Berwald connection `berwaldConnLie` when $\dim \mathfrak{g} > 1$, averaging the indicatrix second moment (`FinslerGeometry.secondMomentBilinForm`), and applying Milnor's flat-metric theorem (`LieAlgebra.IsFlatMetricLieAlgebra.isLieAbelian_derivedSeries_one`). Thus `isLieAbelian_of_isCyclicFinsler_of_flat` holds unconditionally on standard Lean axioms without any extra hypothesis on $[\mathfrak{g}, \mathfrak{g}]$.
- **Homogeneous Douglas Condition (`AlphaBeta.lean`)**: Following An–Deng (2008) and Liu–Deng (2015) as cited in Section 4 of `arXiv:2304.01034`, the homogeneous Douglas hypothesis for a non-Riemannian $(\alpha, \beta)$ metric $F = \alpha \phi(\beta/\alpha)$ on a reductive homogeneous space $\mathfrak{g} = \mathfrak{h} \oplus \mathfrak{m}$ is formulated via the equivalent Lie-algebraic orthogonality condition $\alpha(X, [\mathfrak{m}, \mathfrak{m}]_{\mathfrak{m}}) = 0$ on $\mathfrak{m}$.

## Source & Attribution

- **Title**: *Cyclic Finser metrics on homogeneous spaces*
- **Author(s)**: Ju Tan, Ming Xu
- **Copyright**: Copyright © 2023 Ju Tan, Ming Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01034 (`arXiv:2304.01034v1`); arXiv math.DG (2023)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: AI-generated mathematical formalization adapted from the source preprint; no endorsement by or affiliation with the original authors or copyright holders is implied.
