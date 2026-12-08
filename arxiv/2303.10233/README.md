# Fast Solution of Incompressible Flow Problems with Two-Level Pressure Approximation (`arXiv:2303.10233`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results in Jennifer Pestana and David J. Silvester,
*Fast solution of incompressible flow problems with two-level pressure approximation*.

## Formalization Notes

Source: Jennifer Pestana and David J. Silvester, *Fast solution of incompressible flow problems
with two-level pressure approximation*, `arXiv:2303.10233` (Numerische Mathematik, DOI
`10.1007/s00211-024-01420-z`), compiled file
`two_level_pressure.tex`.

None.

## Source & Attribution

- **Title**: *Fast solution of incompressible flow problems with two-level pressure approximation*
- **Author(s)**: Jennifer Pestana, David J. Silvester
- **Copyright**: Copyright © 2024 Jennifer Pestana, David J. Silvester (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10233 (`arXiv:2303.10233v3`); DOI: https://doi.org/10.1007/s00211-024-01420-z; Numerische Mathematik
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formal theorems and proofs are verified completely under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with no additional axioms and no `sorry`.

The formalization covers all mathematical propositions, remarks, algorithmic invariance analyses,
and linear-algebraic claims in `two_level_pressure.tex`:
- **Section 2.1 (`prop:Qnull`, `rem:Bnull`, `eq:anull`) and Section 2.3**: Enriched Taylor--Hood
  two-level pressure frame on bounded connected open Euclidean domains, $2 \times 2$ block
  decomposition of the pressure mass matrix $M_Q$, diagonal structure of the piecewise-constant
  mass block $Q_0$, exact one-dimensional kernel characterization $\mathrm{null}(M_Q) =
  \mathrm{span}\{\boldsymbol{k}\}$ (Proposition 1), divergence nullspace $\boldsymbol{k} \in
  \mathrm{null}(B^T)$ (Remark 2), enclosed-flow two-dimensional divergence nullspace, local
  incompressibility identity $\|B_0 \mathbf{u}\|_2^2 = \sum_j (\int_{T_j} \nabla \cdot
  \vec{u}_h)^2$, and saddle-point / block-diagonal preconditioner nullspace structure.
- **Algorithm 3 (`alg:minres`) and Section 2.2 (`sec:singular_preconditioner`)**: Preconditioned
  MINRES with a singular positive semidefinite preconditioner sharing a one-dimensional nullspace
  $\mathrm{span}\{\boldsymbol{w}\}$ with the symmetric saddle-point matrix, inductive consistency
  of all preconditioner solves, exact-arithmetic invariance of Lanczos vectors, scalars, Givens
  rotations, and residuals under arbitrary nullspace perturbations $\zeta_j \boldsymbol{w}$,
  constrained quadratic minimization on $\boldsymbol{w}^\perp$, nonsingularity of the augmented
  Lagrange-multiplier system, and block decoupling to the singular pressure block alone.
- **Section 2 (ideal preconditioner) and Section 2.4 (`eq:spec_q`, `eq:inf-sup_eig`)**: Ideal
  block-diagonal Stokes preconditioner generalized spectrum $\{1, (1 \pm \sqrt{5})/2\}$ with
  realization of all three eigenvalues and joint nullspace characterization, together with the
  singular generalized eigenvalue pencil $(B \boldsymbol{A}^{-1} B^T, M_Q)$, shift invariance
  along $\boldsymbol{k}$, orthogonal projection onto $\boldsymbol{k}^\perp$, and discrete inf--sup
  spectral equivalence enclosures.
- **Section 3 (`sec:oseen`), Section 3.1 (`sec:pcd`, `pr.residualbound`), and Section 3.2
  (`sec:lsc`)**: Discrete Oseen saddle-point system and Euclidean residual norm, block-triangular
  preconditioners (including two-step exact GMRES termination for the ideal Schur-complement
  preconditioner), two-field pressure convection-diffusion (PCD) discrete commutators and exact
  nullspace equality $\mathrm{null}(M_S) = \mathrm{null}(B \boldsymbol{F}^{-1} B^T)$ for
  positive-definite velocity mass scaling and coercive velocity operators, the two-stage refined
  PCD residual bound $\|\mathbf{z}^*\|^2 \le c^2 \eta^2 \|\mathbf{f}\|^2 + \|B_0 \mathbf{u}_1^*\|^2$
  (Proposition 4) with saturation lower bound $\|B_0 \mathbf{u}_1^*\|^2 \le \|\mathbf{z}^*\|^2$,
  and least-squares commutator (LSC) preconditioning properties.
- **Concrete finite-element instantiation**: A concrete two-triangle $\mathbb{P}_1^*$ finite
  element mesh on the open unit square $(0, 1)^2 \subset \mathbb{R}^2$ jointly instantiating all
  main hypotheses and theorems, including an explicit nonzero velocity vector witnessing the
  strictly positive two-stage local-incompressibility residual jump.

Numerical benchmark experiments (T-IFISS / IFISS3D iteration tables, timing measurements, and
residual plots in Examples 1--4 and Figures 1--9) and unproved heuristic remarks (such as AMG
convergence behavior and finite-precision rounding heuristics) are outside the scope of formal
proofs.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2303_10233` and are exported through
`Papers/arxiv_2303_10233/`:

- `Papers/arxiv_2303_10233/PressureMassMatrix.lean`: Enriched two-level pressure frame, $M_Q$
  block decomposition, Proposition 1 (`ker_pressureMassMatrix_eq_span_pressureNullVec`), Remark 2
  (`pressureNullVec_mem_ker_divergenceMatrix_transpose`), enclosed-flow two-dimensional nullspace,
  and local incompressibility norm identity.
- `Papers/arxiv_2303_10233/SingularPreconditionedMinres.lean`: Algorithm 3 (`minresIter`),
  singular PSD preconditioner consistency (`minres_orth_and_consistent`), exact-arithmetic
  invariance (`minres_invariance_scalars_and_lanczos`, `minres_residual_invariant`), constrained
  quadratic minimization (`isMinOn_precondQuadForm_orth_iff`), augmented Lagrange-multiplier system
  (`isUnit_augmentedPrecondMatrix`, `augmentedPrecondMatrix_mulVec_iff`), and block decoupling
  (`augmentedPrecondMatrix_block_decouple`).
- `Papers/arxiv_2303_10233/InfSupAndIdealPrecond.lean`: Ideal block-diagonal Stokes preconditioner
  spectrum (`idealStokesPrecond_genEigenvalue_mem`, `idealStokesPrecond_exists_eigenpair_golden`,
  `idealStokesPrecond_exists_eigenpair_one`), singular generalized eigenvalue pencil
  (`infSupPencil_singular_at_nullVec`, `infSupPencil_shift_invariant`, `orthDecomp_infSupPencil`),
  and inf--sup spectral enclosures (`infSupGenEigenvalue_mem_Icc_of_spectralEquiv`,
  `infSupGenEigenvalue_mem_Icc_of_not_mem_span`).
- `Papers/arxiv_2303_10233/OseenPreconditioning.lean`: Discrete Oseen system and block-triangular
  preconditioners (`oseenBlockPrecond_ideal_gmres_two_steps`), two-field PCD commutators and
  nullspace equality (`pcdBlockError_identity`, `twoFieldPcdSchur_exact_of_commutators_eq_zero`,
  `ker_twoFieldPcdSchur_eq_ker_oseenSchur`), Proposition 4 (`twoStage_residual_bound`,
  `twoStage_residual_bound_of_norm_le`, `twoStage_residual_lower_bound`), and LSC scaling and
  preconditioner properties (`lscScaledMass_posDef`, `lscSchurApprox_smul_eq`,
  `isUnit_lscSchurApprox_of_eq`).
- `Papers/arxiv_2303_10233/ConcreteMeshWitness.lean`: Concrete two-triangle $\mathbb{P}_1^*$
  mesh on $(0, 1)^2$ jointly instantiating all main theorems across the four modules.
