# Cross-ratio degrees and triangulations (`arXiv:2310.07377v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rob Silversmith, *"Cross‐ratio degrees and triangulations"* (`arXiv:2310.07377v2`, *Bulletin of the London Mathematical Society*, 2024).

## Source & Attribution

- **Title**: *Cross‐ratio degrees and triangulations*
- **Author(s)**: Rob Silversmith
- **Copyright**: Copyright © 2024 Rob Silversmith (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07377 (`arXiv:2310.07377v2`); DOI: https://doi.org/10.1112/blms.13148; *Bulletin of the London Mathematical Society* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, lemmas, corollaries, and theorems of `arXiv:2310.07377v2` are formalized and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms and zero `sorry`s.

Specifically, the formalization proves:
- Construction of the moduli forgetful map $\pi_T : M_{0, n}(K) \to \prod_{S \in \mathcal{U}_T} M_{0, S}(K)$ on `AlgebraicGeometry.GenusZeroModuli K (Fin n)` and the intrinsic cross-ratio degree `crossRatioDegree I U` / `triangulationDegree T`, with generic Zariski-open fiber counting and Jacobian nondegeneracy over every algebraically closed field of characteristic zero (`exists_zariskiOpen_crossRatio_fiber_ncard_eq`, `exists_zariskiOpen_triangulation_fiber_ncard_eq_pow`).
- **Lemma 2.1** (`lem:Surplus`): surplus subset vanishing (`crossRatioDegree_surplus`).
- **Lemma 2.2** (`lem:Alg`): Goldner's boundary recursion (`crossRatioDegree_goldner_recursion`, `crossRatioDegree_goldner_recursion_valid`), proved under standard Lean axioms from ultrametric specialization trees over $\mathbb{C}\llbracket\mathbb{Q}\rrbracket$, algebraic-dependence annihilators, and multivariable Hensel lifting.
- **Lemma 2.5** (`lem:3Overlap`): three-element overlap multiplicativity (`crossRatioDegree_three_overlap`).
- **Corollary 2.6** (`cor:NoInternalTriangles`): $d_T = 1$ whenever $I(T) = 0$ (`triangulationDegree_eq_one_of_internalTriangleCount_eq_zero`).
- **Lemma 3.1** (`lem:Double`): double-multiplicativity $d_{[n],\mathcal{U}} = 2 \cdot d_{X \cup S_1, \mathcal{U}_X} \cdot d_{Y \cup S_2, \mathcal{U}_Y} \cdot d_{Z \cup S_3, \mathcal{U}_Z}$ (`crossRatioDegree_double_multiplicative`).
- **Theorem 1.1** (`thm:main`): $d_T = 2^{I(T)}$ for every triangulation $T$ of a convex $n$-gon with $n \ge 3$ (`triangulationDegree_eq_pow_internalTriangleCount`, `exists_zariskiOpen_triangulation_fiber_ncard_eq_pow`), plus dihedral invariance and `triangulationDegree_fan`.
- **Figure 1** (`fig:ExampleTriangulation`): explicit verification of the $13$-gon triangulation with $10$ matching $1$-indexed quadruples, $I(T) = 3$, and $d_T = 8$ (`example13Triangulation`, `example13Triangulation_quadruples_oneIndexed`, `example13Triangulation_internalTriangleCount`, `triangulationDegree_example13Triangulation`).
- **Section 1 Open Problem ($C(n)$)**: definition of `maxCrossRatioDegree n`, the lower bound $2^{\lfloor n / 2 \rfloor - 2} \le C(n)$ for $n \ge 4$ (`two_pow_half_sub_two_le_maxCrossRatioDegree`), and exact small values $C(3) = C(4) = C(5) = 1$ and $C(6) = 2$ (`maxCrossRatioDegree_three`, `maxCrossRatioDegree_four`, `maxCrossRatioDegree_five`, `maxCrossRatioDegree_six`).

Non-theorem commentary in Section 1 — namely the passing mention of the external upper bound $C(n) \le 2^{n-5}$ ($n \ge 5$) from `[Silversmith2021, Rem. 4.3]`, the experimental table of numerical lower bounds for $7 \le n \le 14$ in the open problem subsection, and informal motivation remarks on tropical moduli cones — is outside the theorem inventory of this formalization.

## Module Architecture & Section Correspondence

Every paper declaration lives inside `namespace Papers.arxiv_2310_07377`.

| Module | Role & Paper Correspondence | Key Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2310_07377/](Papers/arxiv_2310_07377/) | Public package entrypoint re-exporting all formalization modules | — |
| [RationalDegreeBase.lean](Papers/arxiv_2310_07377/RationalDegreeBase.lean) | Function-field rational map degree, cleared systems, algebraic independence & Jacobian nondegeneracy | `ratMapDegree`, `ratMapFiber`, `ratMapDegree_eq_zero_of_dependent_subset`, `det_ratMapJacobiNumPoly_ne_zero_of_finite` |
| [RationalDegree.lean](Papers/arxiv_2310_07377/RationalDegree.lean) | Generic Zariski-open fiber counting over algebraically closed characteristic-zero fields | `exists_zariskiOpen_ratMapFiber_ncard_eq`, `ratMapDegree_eq_of_exists_zariskiOpen`, `ratMapDegree_sum` |
| [CrossRatioDegree.lean](Papers/arxiv_2310_07377/CrossRatioDegree.lean) | Section 1 (`eq:PiT`), **Lemma 2.1** (`lem:Surplus`), **Lemma 2.5** (`lem:3Overlap`) | `crossRatioDegree`, `exists_zariskiOpen_crossRatio_fiber_ncard_eq`, `crossRatioDegree_surplus`, `crossRatioDegree_three_overlap` |
| [UltrametricTree.lean](Papers/arxiv_2310_07377/UltrametricTree.lean) | Non-archimedean specialization over $\mathbb{C}\llbracket\mathbb{Q}\rrbracket$ & Buneman split tree bounds for **Lemma 2.2** | `hahnRes`, `four_tuple_residue_cases`, `buneman_sum_card_sub_two_le`, `ultrametric_specialization_dichotomy` |
| [GoldnerHensel.lean](Papers/arxiv_2310_07377/GoldnerHensel.lean) | Algebraic-dependence annihilator, split combinatorics, and rescaled multivariable Hensel lifting for **Lemma 2.2** | `exists_annihilator_of_gt_sub_three`, `splitSubsetsOne`, `splitSubsetsTwo`, `goldner_split_hensel_bijection` |
| [GoldnerRecursion.lean](Papers/arxiv_2310_07377/GoldnerRecursion.lean) | **Lemma 2.2** (`lem:Alg`, `eq:Alg`): Goldner's boundary recursion | `goldnerPartitions`, `crossRatioDegree_goldner_recursion`, `crossRatioDegree_goldner_recursion_valid` |
| [DoubleSplit.lean](Papers/arxiv_2310_07377/DoubleSplit.lean) | **Lemma 3.1** (`lem:Double`): `Option` renaming, `DoubleCtx`/`BalancedCtx`, unbalanced vanishing, and two-stage surplus vanishing | `liftOpt`, `DoubleCtx.unbalanced`, `BalancedCtx.typeOne_double_sum`, `BalancedCtx.lhsSupp_empty_inters` |
| [DoubleBijection.lean](Papers/arxiv_2310_07377/DoubleBijection.lean) | **Lemma 3.1** (`lem:Double`): vertex factorizations and Goldner-partition bijection setup | `vertex_three_overlap_eq`, `vertex_compl_eq`, `BalancedCtx.mk_goldner_iff` |
| [DoubleMultiplicativity.lean](Papers/arxiv_2310_07377/DoubleMultiplicativity.lean) | **Lemma 3.1** (`lem:Double`, `eq:DoubleMultiplicative`): double-multiplicativity formula | `crossRatioDegree_double_multiplicative` |
| [TriangulationDegree.lean](Papers/arxiv_2310_07377/TriangulationDegree.lean) | **Corollary 2.6** (`cor:NoInternalTriangles`), **Theorem 1.1** (`thm:main`), **Figure 1** (`fig:ExampleTriangulation`), and Open Problem $C(n)$ | `triangulationForgetMap`, `triangulationDegree`, `triangulationDegree_eq_one_of_internalTriangleCount_eq_zero`, `triangulationDegree_eq_pow_internalTriangleCount`, `maxCrossRatioDegree_six`, `example13Triangulation` |

### Shared Mathematical Modules

- [GenusZeroModuli.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/AlgebraicGeometry/Moduli/GenusZeroModuli.lean): `AlgebraicGeometry.GenusZeroModuli K I`, forgetful/reindexing maps, $(0, 1, \infty)$-gauge charts, cross-ratio polynomials, and Zariski openness of punctured configuration spaces.
- [Triangle.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Polytope/PolygonTriangulation/Triangle.lean): `PolygonDiagonal.incidentEdges`, `PolygonTriangulation.diagonalQuadruples`, `PolygonTriangle`, `PolygonTriangle.IsInternal`, and `PolygonTriangulation.internalTriangleCount`.
- [Decompose.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Polytope/PolygonTriangulation/Decompose.lean): `PolygonTriangulation.exists_noInternal_binary_decomp`, `PolygonTriangulation.exists_internal_ternary_decomp`, and `PolygonTriangulation.inscribedHalfGon`.
