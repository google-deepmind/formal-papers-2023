# Combinatorial Curvature Flows for Generalized Hyperbolic Circle Packings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Te Ba and Chao Zheng**, *"Combinatorial curvature flows for generalized hyperbolic circle packings"* (`arXiv:2309.08901v1`).

## Formalization Notes

The notes below record two minor statement discrepancies encountered while formalizing **Te Ba and Chao Zheng**, *"Combinatorial curvature flows for generalized hyperbolic circle packings"*, `arXiv:2309.08901v1` (`paper_0915.tex`), together with the corresponding Lean counterexamples and amended statements in `namespace Papers.arxiv_2309_08901`.

---

### 1. Summation Index and Nonempty-Subset Range in Equation (1) (Theorem 1.1)

- **Source location**: `paper_0915.tex`, Section 1.2, Theorem 1.1 and Equation (1) (lines 192–198 of `arXiv:2309.08901v1`).
- **Source statement**: Equation (1) defines the admissible total geodesic curvature region as
  $$\Omega = \left\{(L_1, \dots, L_{|V|}) \in \mathbb{R}_+^{|V|} \;\middle|\; \sum_{i=1}^{|V|} L_i < \pi |F_I| \text{ for each } I \subset V\right\}.$$
- **Note**: In the cited theorem of Ba–Hu–Sun (`arXiv:2307.13572`, Theorem 1.2), the left-hand side sums only over vertices $i \in I$ rather than all $i \in \{1, \dots, |V|\}$, and $I$ ranges over all **nonempty** subsets $I \subseteq V$ (including $I = V$, excluding $I = \emptyset$ where $|F_\emptyset| = 0$). Under the literal Inequality (1):
  1. Even on nonempty proper subsets $I \subsetneq V$, summing over all vertices in $V$ excludes valid generalized hyperbolic circle packing metrics. On the regular tetrahedron triangulation `DiscreteConformal.tetrahedronSurface` ($|V| = 4, |E| = 6, |F| = 4$), the horocycle metric $k \equiv 1$ ($K \equiv 0$, $I_1 = \emptyset, I_2 = V$) has corner geodesic curvature $1$ in every face and total geodesic curvature $L = (3, 3, 3, 3)$, so $\sum_{i \in V} L_i = 12$, whereas the singleton subset $I = \{0\}$ meets $|F_{\{0\}}| = 3$ faces and $12 > 3\pi$.
  2. At $I = \emptyset \subsetneq V$, $F_\emptyset = \emptyset$ so $\pi |F_\emptyset| = 0$, which no positive vector $L \in \mathbb{R}_+^{|V|}$ can lie strictly below.
- **Lean counterexamples**:
  - `Papers.arxiv_2309_08901.tetrahedron_literal_eq_one_counterexample_singleton` (`SurfacePacking.lean`)
  - `Papers.arxiv_2309_08901.tetrahedron_zero_not_mem_literalEqOnePolytope` (`SurfacePacking.lean`)
- **Amended definition and theorems**:
  - `Papers.arxiv_2309_08901.curvaturePolytope` (`SurfacePacking.lean`): $(∀ i, 0 < L_i) \wedge (∀ I : \mathrm{Finset}\, V,\, I.\mathrm{Nonempty} \to \sum_{i \in I} L_i < \pi |F_I|)$.
  - `Papers.arxiv_2309_08901.exists_genHypCirclePackingMetric_iff_mem_curvaturePolytope` and `Papers.arxiv_2309_08901.existsUnique_genHypCirclePackingMetric_of_mem_curvaturePolytope` (`VariationalExistence.lean`).

---

### 2. Operator Comparison at $p = 2$ in Remark 1.6

- **Source location**: `paper_0915.tex`, Section 1.3, Remark 1.6 (lines 301–303 of `arXiv:2309.08901v1`).
- **Source statement**: *"If $p = 2$, then the discrete $p$-th Laplace operator (6) is reduced to the discrete Laplace operator (3) and hence the combinatorial $p$-th Calabi flow (7) is reduced to the combinatorial Calabi flow (2)."*
- **Note**: By Equation (6), $\Delta_2 f_i = \sum_{j \sim i} (-B_{ij})(f_j - f_i) = -(\Lambda_B f)_i$, whereas by Lemma 2.2 (lines 275–278), $\Delta f_i = -(\Lambda f)_i = \sum_{j \sim i} (-B_{ij})(f_j - f_i) + A_i f_i = \Delta_2 f_i + A_i f_i$. Because $A_i < 0$ at every vertex on every closed connected triangulated surface, $\Delta_2$ and $\Delta$ differ on nonzero constant functions: for $f \equiv 1$, $\Delta_2(1)_i = 0$ while $\Delta(1)_i = A_i < 0$. However, Definition 1.5 (Equation 7) defines the combinatorial $p$-th Calabi flow using the shifted operator $(\Delta_p + A_i)$, and $(\Delta_2 + A_i) f_i = \Delta f_i$ holds identically, so the combinatorial $p$-th Calabi flow (7) itself does reduce at $p = 2$ to the combinatorial Calabi flow (2).
- **Lean counterexamples**:
  - `Papers.arxiv_2309_08901.discretePLaplace_two_const_one_ne_discreteLaplace` (`MainTheorem.lean`) and `Papers.arxiv_2309_08901.discretePLaplace_two_const_one_ne` (`PCalabiFlow.lean`)
  - `Papers.arxiv_2309_08901.tetrahedron_discretePLaplace_two_ne_discreteLaplace` (`MainTheorem.lean`) and `Papers.arxiv_2309_08901.tetrahedron_remark_1_6_counterexample` (`PCalabiFlow.lean`)
- **Amended identities**:
  - `Papers.arxiv_2309_08901.discretePLaplace_two_apply_eq_discreteLaplace_sub` (`MainTheorem.lean`): $\Delta_2 f_i = \Delta f_i - A_i f_i$.
  - `Papers.arxiv_2309_08901.pCalabiOperator_two_eq_discreteLaplace` (`MainTheorem.lean`): $(\Delta_2 + A) f = \Delta f$.
  - `Papers.arxiv_2309_08901.pCalabiFlowField_two_eq_calabiFlowField` and `Papers.arxiv_2309_08901.isPCalabiFlowSol_two_iff` (`MainTheorem.lean`).

## Source & Attribution

- **Title**: *Combinatorial curvature flows for generalized hyperbolic circle packings*
- **Author(s)**: Te Ba, Chao Zheng
- **Copyright**: Copyright © 2023 Te Ba, Chao Zheng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08901 (`arXiv:2309.08901v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, remarks, and theorems of `arXiv:2309.08901v1`—together with full proofs of the cited foundational single-triangle Jacobian lemma (Lemma 2.1) and global existence/uniqueness theorem (Theorem 1.1) of Ba–Hu–Sun (`arXiv:2307.13572`)—are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No custom axioms or external theorem assumptions are used, and all paper-specific declarations reside in `namespace Papers.arxiv_2309_08901`.

### Highlights

1. **Hyperboloid Three-Circle Geometry & Single-Triangle Calculus**:
   - Generalized hyperbolic circles in the Minkowski hyperboloid model $\mathbb{H}^2 \subset \mathbb{R}^{2,1}$ unifying ordinary circles ($k > 1$), horocycles ($k = 1$), and hypercycles ($0 < k < 1$), external tangency, center/axis distance formulas, and existence plus $O^+(2,1)$-congruence uniqueness of three-circle configurations (`GenHypCircle`, `ThreeCircleConfig`, `exists_threeCircleConfig`, `ThreeCircleConfig.congruent`).
   - Unified smooth integral formula and three-regime closed-form evaluations (`arcsin`, algebraic, `arsinh`) for arc lengths $l_i^{jk}$, vertex geodesic curvatures $L_i^{jk} = k_i l_i^{jk}$, and enclosed curvilinear area $\mathrm{Area}(\Omega_{ijk})$, together with Lemma 2.1 (`triPartialGeodCurv_symm`, `triPartialGeodCurv_offDiag_neg`, `triPartialArea_neg`, `triPartialGeodCurv_diag_pos`), ray asymptotics (`tendsto_sum_mul_triGeodCurv_ray`), and the strictly convex single-triangle potential (`triPotential`, `strictConvexOn_triPotential`).
2. **Surface Packings, Jacobian Splitting & Variational Existence/Rigidity**:
   - Generalized hyperbolic circle packing metrics $(I_1, I_2, k)$ on closed connected triangulated surfaces `DiscreteConformal.TriangulatedSurface V`, extended pseudo-ideal edge lengths in `[0, +∞]`, vertex total geodesic curvature $L_v = l(v) k(v)$, and Lemma 2.2 (`curvatureJacobian_eq_neg_lambdaA_add_lambdaB`, `isSymm_curvatureJacobian`, `posDef_curvatureJacobian`).
   - Full variational proof of Ba–Hu–Sun Theorem 1.1 (`existsUnique_genHypCirclePackingMetric_of_mem_curvaturePolytope`, `exists_genHypCirclePackingMetric_iff_mem_curvaturePolytope`, `existsUnique_totalGeodesicCurvature_iff_mem_curvaturePolytope`) via finite layer-cake ray coercivity on the admissible curvature polytope $\Omega$ (`curvaturePolytope`), plus strict convexity, properness, and compact sublevel sets of the shifted global packing energy $\mathcal{E}(K)$ (`packingEnergy`).
3. **Combinatorial Curvature Flows & Longtime Equivalence**:
   - **Combinatorial Calabi flow** (Definition 1.2, Theorem 3.1: `calabiFlow_main_theorem`) and **$2s$-th order fractional combinatorial Calabi flow** for all $s \in \mathbb{R}$ via the continuous functional calculus fractional matrix power $\Delta^s = -\Lambda^s$ (Definition 1.3, Remark 1.4, Theorem 3.2, Remark 3.3: `fractionalCalabiFlow_main_theorem`, `ricciFlow_global_exponential_convergence`).
   - **Combinatorial $p$-th Calabi flow** for all $p > 1$ (Definition 1.5, Lin–Zhang summation by parts `sum_mul_discretePLaplace`, Cauchy–Peano global existence and Lin–Zhang strict-Lyapunov convergence for all $p > 1$, $C^1$ trajectory uniqueness for $p \ge 2$, Theorem 3.4: `pCalabiFlow_main_theorem`, `pCalabiFlow_global_unique_convergence_of_two_le`).
   - **Main Equivalence Theorem** (Theorem 1.7: `main_theorem_tfae` and `main_theorem_full_tfae`), together with concrete intended-domain benchmarks on `DiscreteConformal.tetrahedronSurface` including a mixed metric simultaneously inhabiting hypercycle ($k_0 = 1/2$), horocycle ($k_1 = 1$), and circle ($k_2 = 2, k_3 = 3$) vertices (`mixedTetrahedron_flows_converge`), an admissible rational profile (`tetrahedron_const_three_mem_curvaturePolytope`), and a non-admissible positive profile (`tetrahedron_const_four_no_calabiFlow_limit`).

## Section-to-Module Mapping

| Paper Section / Result (`paper_0915.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| §1.2 Hyperbolic three-circle configurations & edge distances | `Papers/arxiv_2309_08901/ThreeCircleGeometry.lean` | `GenHypCircle`, `AreExternallyTangent`, `ThreeCircleConfig`, `exists_threeCircleConfig`, `ThreeCircleConfig.congruent` |
| §1.2 & §2 Lemma 2.1 | `Papers/arxiv_2309_08901/SingleTriangleCalculus.lean` | `triArcLenCurv`, `triGeodCurv`, `triArea`, `triPartialGeodCurv_symm`, `triPartialGeodCurv_offDiag_neg`, `triPartialArea_neg`, `triPartialGeodCurv_diag_pos` |
| §1.2 & §2 Chordal bridge, ray asymptotics & potential $\Phi_\triangle$ | `Papers/arxiv_2309_08901/SingleTriangle.lean` | `ThreeCircleConfig.tangencyChord_gt_one`, `tendsto_sum_mul_triGeodCurv_ray`, `triPotential`, `strictConvexOn_triPotential` |
| §1.3 & §3 Matrix fractional powers, signed powers & Lyapunov ODE engine | `Papers/arxiv_2309_08901/LyapunovFlow.lean` | `posDef_rpow`, `exists_orthogonal_diag_rpow`, `contDiff_matrix_rpow_mulVec`, `signedPow`, `IsGlobalFlowSol`, `ConvergesExponentially`, `tendsto_of_isGlobalFlowSol_strict_lyapunov`, `convergesExponentially_of_calabiEnergy_decay` |
| §1.2 Eq. (1) | `Papers/arxiv_2309_08901/SurfacePacking.lean` | `IsGenHypCirclePackingMetric`, `genHypEdgeLength`, `totalGeodesicCurvature`, `curvaturePolytope` |
| §2 Lemma 2.2 | `Papers/arxiv_2309_08901/SurfacePacking.lean` | `edgeWeightB`, `vertWeightA`, `curvatureJacobian_eq_neg_lambdaA_add_lambdaB`, `posDef_curvatureJacobian` |
| §1.2 Theorem 1.1 & §3 Energy $\mathcal{E}(K)$ | `Papers/arxiv_2309_08901/VariationalExistence.lean` | `surfacePotential`, `totalGeodesicCurvature_injective`, `existsUnique_genHypCirclePackingMetric_of_mem_curvaturePolytope`, `exists_genHypCirclePackingMetric_iff_mem_curvaturePolytope`, `packingEnergy`, `isCompact_sublevel_packingEnergy` |
| §1.3 Defs. 1.2–1.3, Remark 1.4 & §3 Thms. 3.1–3.2, Remark 3.3 | `Papers/arxiv_2309_08901/CalabiFlows.lean` | `discreteLaplace`, `calabiFlowField`, `fractionalDiscreteLaplace`, `fractionalCalabiFlowField`, `calabiEnergy`, `calabiFlow_main_theorem`, `fractionalCalabiFlow_main_theorem` |
| §1.3 Def. 1.5 & Remark 1.6 | `Papers/arxiv_2309_08901/PCalabiFlow.lean` | `discretePLaplace`, `pCalabiOperator`, `pCalabiFlowField`, `sum_mul_discretePLaplace` |
| §3 Theorem 3.4 | `Papers/arxiv_2309_08901/PCalabiFlow.lean` | `pCalabiFlow_main_theorem`, `pCalabiFlow_global_unique_convergence_of_two_le` |
| §1.3 Remark 1.6 | `Papers/arxiv_2309_08901/MainTheorem.lean` | `pCalabiFlowField_two_eq_calabiFlowField` |
| §1.3 Theorem 1.7 & benchmarks | `Papers/arxiv_2309_08901/MainTheorem.lean` | `main_theorem_tfae`, `main_theorem_full_tfae`, `mixedTetrahedron_flows_converge`, `tetrahedron_const_four_no_calabiFlow_limit` |
| Paper umbrella | `Papers/arxiv_2309_08901/` | Re-exports all modules above |
