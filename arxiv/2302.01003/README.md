# Termination of Linear Loops under Commutative Updates (`arXiv:2302.01003v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Ruiwen Dong, *Termination of linear loops under commutative
updates* (`arXiv:2302.01003v2`).

## Source & Attribution

- **Title**: Termination of linear loops under commutative updates
- **Author**: Ruiwen Dong
- **Copyright**: Copyright © 2023 Ruiwen Dong (retained under the Creative Commons license below)
- **Source**: [https://arxiv.org/abs/2302.01003](https://arxiv.org/abs/2302.01003)
  (`arXiv:2302.01003v2`); staged LaTeX source in `main.tex`
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (full legal text at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The licensed material is provided as-is and without warranties, as
  stated in Section 5 of the CC BY 4.0 license
  ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2302_01003/` and
  `Papers/arxiv_2302_01003/`, together with this `README.md`, are an
  AI-generated formalization adapted from the source preprint: mathematical definitions, lemmas,
  propositions, theorems, and proofs have been translated and formalized in Lean 4 and augmented
  with concrete intended-domain benchmarks. No endorsement by or affiliation with the original
  author or copyright holder is implied.

## Carriers & Supporting Infrastructure

- **Canonical carriers**: Vectors in $\mathbb{R}^d$ and $\mathbb{Q}^d$ are modeled on
  `Fin d → ℝ` and `Fin d → ℚ`, $d \times d$ update matrices on `Matrix (Fin d) (Fin d) ℝ` and
  `Matrix (Fin d) (Fin d) ℚ`, convex cones and conic hulls on Mathlib's
  `PointedCone ℝ (Fin d → ℝ)` and `ConvexCone.Salient`, multivariate polynomials in
  $\mathbb{A} = \mathbb{R}[X_1, \dots, X_k]$ and $\mathbb{Q}[X_1, \dots, X_k]$ on
  `MvPolynomial (Fin k) ℝ` and `MvPolynomial (Fin k) ℚ`, and multivariate Laurent polynomials in
  $\mathbb{B} = \mathbb{R}[X_1^{\pm 1}, \dots, X_k^{\pm 1}]$ on
  `AddMonoidAlgebra ℝ (Fin k →₀ ℤ)`.
- **Reusable `PaperLib/` infrastructure (under standard Lean axioms except the EMT pillar)**:
  `PaperLib.Computability.EffectiveAlgebra.Linear.RationalKernel`,
  `PaperLib.Computability.EffectiveAlgebra.Linear.RationalQuotient`,
  `PaperLib.ModelTheory.Algebra.IsRealClosed.OrderedRingDecidability`,
  `PaperLib.ModelTheory.Algebra.IsRealClosed.BoxPositivity`,
  `PaperLib.RingTheory.Groebner.ComputableElimination`,
  `PaperLib.RingTheory.Groebner.SubmoduleElimination`,
  `PaperLib.RingTheory.Groebner.RestrictedSubmoduleBasis`,
  `PaperLib.RingTheory.MvPolynomial.PositiveLaurent`, and
  `PaperLib.RingTheory.MvPolynomial.PositiveLaurentPillar`.

## Formalization Notes

None.

## Section-to-Module Map

Top-level umbrella: [`Papers/arxiv_2302_01003/`](Papers/arxiv_2302_01003/)
(`namespace Papers.arxiv_2302_01003`).

| Module | Source section (`main.tex`) | Main declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2302_01003/Defs.lean) | Section 2.1 (, lines 208–238) & Section 3 Equations ,  (lines 274–281) | `ratToRealVec`, `ratToRealMat`, `polyhedralCone`, `dualCone`, `mem_dualCone_iff`, `AreCommuting`, `AreInvertible`, `matrixProd`, `evalMatrix`, `vectorOrbit`, `setOrbit`, `coneHull`, `linSpan`, `closedHalfspace`, `ContainedInClosedHalfspace`, `IsSalientCone`, `IsSalientSet`, `containedInClosedHalfspace_or_eq_top`, `containedInClosedHalfspace_of_isSalientSet` |
| [`PolySemiring.lean`](Papers/arxiv_2302_01003/PolySemiring.lean) | Section 2.2 (, lines 239–269) | `IsNonnegPoly`, `nonnegPolySubsemiring`, `IsPosPoly`, `IsNonnegPolyTuple`, `IsNontrivialNonnegPolyTuple`, `IsPosPolyTuple`, `ratToRealPoly`, `evalMatrix_ratToRealPoly`, `ratToRealPolyTuple`, `IsRatPoly`, `IsRatPolyTuple`, `IsNontrivialNonnegPolyTupleRat` |
| [`Duality.lean`](Papers/arxiv_2302_01003/Duality.lean) | Section 3 Lemmas ,  (lines 285–308) & Section 4 (, , lines 407–456) | `evalDualPolyVec`, `AreCommuting.dotProduct_matrixProd_mulVec_eq`, `exists_nonzero_vectorOrbit_subset_polyhedralCone_iff`, `mem_coneHull_setOrbit_dualCone_iff`, `not_isSalientSet_setOrbit_dualCone_iff`, `isSalientSet_setOrbit_dualCone_iff`, `evalMonomialRatVec`, `exists_rat_line_in_coneHull_of_evalDualPolyVec_eq_zero`, `extractRatLineWitness`, `extractRatLineWitness_spec` |
| [`KernelModule.lean`](Papers/arxiv_2302_01003/KernelModule.lean) | Section 3 Equation , Proposition  (lines 312–322) & Section 5 (, lines 458–553) | `stdBasisPolyTuple`, `phiEval`, `phiLinearMap`, `kernelSubmodule`, `charpolyMv`, `AreCommuting.evalMatrix_transpose_charpolyMv`, `charpolyGenerators`, `boundedMonomialSet`, `embedBoundedMonomials`, `lambdaMap`, `kerLambdaGenerators`, `exists_mem_range_embedBoundedMonomials_add_mem_span_charpolyGenerators`, `span_kerLambdaGenerators_union_charpolyGenerators_eq_kernelSubmodule`, `rationalKernelBasis`, `computeKernelBasisLists`, `computable_computeKernelBasisLists`, `polySpanOfList_computeKernelBasisLists_eq_kernelSubmodule`, `polySpanRealOfLists_computeKernelBasisLists_eq_kernelSubmodule`, `computeKernelBasis` |
| [`PositiveMembership.lean`](Papers/arxiv_2302_01003/PositiveMembership.lean) | Section 3 Proposition  (lines 328–331) & Section 6 (, Lemmas –, Proposition , lines 554–668) | `extendFromSubset`, `restrictedSubmodule`, `IsPosPolyOn`, `exists_nontrivialNonnegPolyTuple_mem_iff_exists_nonempty_finset`, `LaurentPoly`, `IsNonnegLaurentPoly`, `IsPosLaurentPoly`, `IsPosLaurentPolyTuple`, `polyToLaurent`, `polyTupleToLaurent`, `polySpan`, `laurentSpan`, `exists_isPosPolyTuple_mem_polySpan_iff_exists_isPosLaurentPolyTuple_mem_laurentSpan`, `evalLaurent`, `ExistPosOnBox`, `existPosOnBox_of_exists_isPosLaurentPolyTuple`, `exists_mem_laurentSpan_eval_pos_iff_exists_real_comb`, `existPosOnBox_laurentSpan_iff_firstOrderFormula`, `exists_rat_isPosPolyTuple_mem_polySpan_iff`, `exists_rat_isPosLaurentPolyTuple_mem_laurentSpan_iff`, `exists_rat_isNontrivialNonnegPolyTuple_mem_polySpan_iff`, `partFindPositivePolyTupleLists`, `computablePred_existsPosPolyTupleInLists`, `exists_computable_decider_isPosPolyTuple`, `computablePred_existsNontrivialNonnegPolyTupleInLists`, `exists_computable_findPositivePolyTupleLists` |
| [`PositiveLaurentWitness.lean`](Papers/arxiv_2302_01003/PositiveLaurentWitness.lean) | Section 6 Lemma  (computable rational witness finding, lines 600–609) | `isPosTupleList`, `isPosTupleList_eq_true_iff`, `exists_computable_findPosPolyTupleLists`, `exists_computable_findPosLaurentPolyTupleLists` |
| [`QuotientReduction.lean`](Papers/arxiv_2302_01003/QuotientReduction.lean) | Section 3 Theorem  ($d = 1$ base case, invariant subspace $W$, and computable rational quotient realization, lines 338–405) | `HaveSameSign1D`, `ArePositiveScalars1D`, `containedInClosedHalfspace_setOrbit_dualCone_dim_one_iff`, `orbitSubspace`, `stepSubspace`, `iterOrbitSubspace`, `AreCommuting.iterOrbitSubspace_dim_eq_orbitSubspace`, `AreCommuting.orbitSubspace_subset_coneHull_setOrbit_dualCone`, `intertwine_matrixProd`, `image_setOrbit_dualCone_eq`, `coneHull_eq_top_iff_of_ker_subset`, `containedInClosedHalfspace_setOrbit_dualCone_iff_quotient`, `ratOrbitSpanningLists`, `computeQuotientReductionData`, `quotientDim`, `ratQuotientProj`, `realQuotientProj`, `ratQuotientMatrices`, `exists_rational_quotient_reduction` |
| [`LoopPrimitives.lean`](Papers/arxiv_2302_01003/LoopPrimitives.lean) | Section 3 Theorem  (list-level matrix/vector helpers, zero filtering, and rational witness extraction) | `listMatEntry`, `normVec`, `normMat`, `listMatTranspose`, `listMatMulVec`, `listMatPowMulVec`, `filterNonzeroVecLists`, `computable_filterNonzeroVecLists`, `dualCone_filterNonzeroVecLists`, `extractRatLineWitnessLists`, `vecOfList_extractRatLineWitnessLists`, `computable_extractRatLineWitnessLists` |
| [`Termination.lean`](Papers/arxiv_2302_01003/Termination.lean) | Section 3 Theorem  (salience decider, inductive dichotomy, and uniform/fixed-dimension loop termination deciders, lines 338–405) | `evalDualPolyVec_eq_phiEval`, `not_isSalientSet_setOrbit_dualCone_iff_exists_kernelSubmodule`, `not_isSalientSet_setOrbit_dualCone_rat_iff_exists_rat_kernelSubmodule`, `exists_rat_line_in_coneHull_of_not_isSalientSet`, `exists_computable_salienceDeciderLists`, `containedInClosedHalfspace_setOrbit_dualCone_step_iff`, `containedInClosedHalfspace_setOrbit_dualCone_rat_step_iff`, `exists_nonzero_vectorOrbit_subset_polyhedralCone_rat_iff`, `exists_computable_loopNonTerminationDecider`, `computablePred_validLoopNonTermination`, `instPrimcodableMatrix`, `exists_computable_loopNonTerminationDecider_fixed`, `computablePred_validLoopNonTermination_fixed` |
| [`Benchmarks.lean`](Papers/arxiv_2302_01003/Benchmarks.lean) | Intended-domain 2D multipath linear loop witnesses | `benchmark1_exists_nonzero_vectorOrbit_subset_polyhedralCone`, `benchmark1_isSalientSet_setOrbit_dualCone`, `benchmark2_not_isSalientSet_setOrbit_dualCone`, `benchmark2_not_exists_nonzero_vectorOrbit_subset_polyhedralCone`, `benchmark2_coneHull_setOrbit_dualCone_eq_top`, `benchmark3_not_isSalientSet_setOrbit_dualCone`, `benchmark3_containedInClosedHalfspace_setOrbit_dualCone`, `benchmark3_exists_nonzero_vectorOrbit_subset_polyhedralCone` |

## Intended-Domain Benchmarks

`Benchmarks.lean` verifies joint satisfiability of the hypotheses of Theorem ,
Lemma , and Lemma  on three concrete 2-dimensional multipath
linear loops over $\mathbb{Q}$:

1. **Salient non-terminating 2D loop (`benchmark1A`, `benchmark1C`)**: two commuting invertible
   diagonal scaling matrices $A_1 = \mathrm{diag}(2, 1)$ and $A_2 = \mathrm{diag}(1, 3)$ on the
   first quadrant $\mathcal{C} = \mathbb{R}_{\ge 0}^2$, where $\langle A_1^\top, A_2^\top \rangle
   \cdot \mathcal{C}^*$ is salient and $\boldsymbol{v} = (1, 1)^\top \ne 0$ has its entire orbit
   contained in $\mathcal{C}$.
2. **Non-salient terminating 2D loop (`benchmark2A`, `benchmark2C`, `benchmark2F`)**: two commuting
   invertible matrices $A_1 = -I_2$ and $A_2 = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ on the
   first quadrant $\mathcal{C} = \mathbb{R}_{\ge 0}^2$, where the kernel module $\mathcal{M}$
   contains the strictly positive polynomial tuple $(1 + X_1, 1 + X_1) \in (\mathbb{A}^{++})^2$,
   the conic hull of the dual orbit is all of $\mathbb{R}^2$, and the loop terminates from every
   non-zero initial vector $\boldsymbol{v} \in \mathbb{R}^2 \setminus \{0\}$.
3. **Non-salient quotient-reducible non-terminating 2D loop (`benchmark3A`, `benchmark3C`)**:
   constraint vectors $\boldsymbol{c}_1 = (1, 0)^\top$ and $\boldsymbol{c}_2 = (-1, 0)^\top$ in
   $\mathbb{R}^2$ with $A_1 = I_2$, where the dual orbit $\mathbb{R} \cdot (1, 0)^\top$ is not
   salient (spanning the 1-dimensional invariant subspace $W = \mathbb{R} \cdot (1, 0)^\top$), yet
   after quotienting by $W$ the loop admits the non-terminating vector
   $\boldsymbol{v} = (0, 1)^\top \ne 0$.
