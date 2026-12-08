# Quantization of Length in Spaces with Position-Dependent Noncommutativity (`arXiv:2309.12663v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies found while formalizing
`Quantization_of_length.tex` (`arXiv:2309.12663v1`), together with
the compiling counterexamples and adjusted formulations in `Papers/arxiv_2309_12663/Errata.lean`,
`Papers/arxiv_2309_12663/ThreeDimLadders.lean`, and `Papers/arxiv_2309_12663/SpectralLadder.lean`.

### 1. Section 3, Eq. (16) (`Quantization_of_length.tex`, line 173)

- **Source statement**: Eq. (16) writes $2i \theta^k{}_m \alpha_k = \lambda \alpha_m$ and
  subsequently assigns $\lambda = -2\sqrt{3}\theta$ to
  $\alpha_- = \rho(\sigma, -\sigma^*, 1)$ and $\lambda = +2\sqrt{3}\theta$ to
  $\alpha_+ = \alpha_-^*$.
- **Note**: In Section 2, Eq. (8) sums over the second index of $\theta$:
  $2i \theta_\mu{}^\rho U^\sigma{}_\rho = \lambda U^\sigma{}_\mu$. Because $\theta^{km}$ is
  antisymmetric ($\theta^{km} = -\theta^{mk}$), transposing the indices to $\theta^k{}_m$ in
  Eq. (16) negates the left-hand side. For every $\theta \ne 0$, the vector $\alpha_-$ satisfies
  $2i \sum_k \theta^{km} \alpha_{-,k} = +2\sqrt{3}\theta \, \alpha_{-,m} \ne -2\sqrt{3}\theta \, \alpha_{-,m}$,
  and $\alpha_+$ similarly receives $-2\sqrt{3}\theta$.
- **Counterexample and formalization**: `erratum_eigen_transposed_alphaMinus`,
  `erratum_eigen_transposed_alphaPlus`, and `erratum_eigen_transposed_counterexample` in
  `Papers/arxiv_2309_12663/Errata.lean` prove the sign flip and failure at index $\mu = 2$ for all
  $\theta \ne 0$; `thetaMatrix3_eigen_alphaMinus` and `thetaMatrix3_eigen_alphaPlus` in
  `Papers/arxiv_2309_12663/ThreeDimLadders.lean` formalize the consistent index order
  $2i \sum_\rho \theta_{\mu\rho} \alpha_\rho = \lambda \alpha_\mu$.

### 2. Section 3, Eq. (22) (`Quantization_of_length.tex`, line 218)

- **Source statement**:
  $$[\hat{a}_+ \hat{a}_-, \hat{a}_+] = \sqrt{3}(3\theta + B\hat{b} + \sqrt{3}B)\hat{a}_+.$$
- **Note**: By the Leibniz rule together with Eqs. (20) and (21),
  $$[\hat{a}_+ \hat{a}_-, \hat{a}_+] = \hat{a}_+ [\hat{a}_-, \hat{a}_+] =
  \sqrt{3}\bigl(3\theta + B(\hat{b} + \sqrt{3}B)\bigr)\hat{a}_+ =
  \sqrt{3}(3\theta + B\hat{b} + \sqrt{3}B^2)\hat{a}_+,$$
  so the final term carries $B^2$ rather than $B$. The two expressions differ by
  $3(B^2 - B)\hat{a}_+$.
- **Counterexample and formalization**: `erratum_aaaPlus_commutator_diff` and
  `erratum_aaaPlus_commutator_counterexample` in `Papers/arxiv_2309_12663/Errata.lean` construct
  the concrete $(2 \times 2)$ bounded self-adjoint linear-independent realization
  `spinCoordCLM 1 1 2 0` on `EuclideanSpace ℂ (Fin 2)` ($m = 1$, $\theta = 1 > 0$, $B = 2 > 0$),
  where the discrepancy on the ground state `EuclideanSpace.single 0 1` is $6 \hat{a}_+ v_0 \ne 0$.
  The repaired commutator is proved in `comm_numberOp_aPlusOp` in
  `Papers/arxiv_2309_12663/ThreeDimLadders.lean`.

### 3. Section 4, Threshold and $g(\bar{n})$ Arguments (`Quantization_of_length.tex`, lines 423–425)

- **Source statement**: When $\tilde{n} = \bar{n} + m$ with $m > 0$, lines 423–425 state that
  nonnegativity $\hat{L}^2 \ge 0$ leads to a real inequality between $\tilde{n}$ and $\bar{n}$
  only if $\theta / B^2 \le 1 / (4\sqrt{3})$, which makes Eq. (51) inconsistent with
  $m > 0$ and forces $\hat{L}^2_{\min} = 3\theta^2 / B^2$; it further states that this follows from
  Eq. (48) because the minimum of $g(\bar{n})$ in Eq. (46) is $-3\theta / B$.
- **Note**:
  1. For symmetric coordinate operators, $\hat{L}^2 = \sum_i (\hat{x}^i)^2 \ge 0$ holds
     unconditionally for all $\theta \in \mathbb{R}$, $B \ne 0$, and $m \ge 0$, without any bound
     $\theta / B^2 \le 1 / (4\sqrt{3})$. Moreover, for $\theta = 1$, $B = 1$, $m = 1$, one has
     $\theta / B^2 = 1 > 1 / (4\sqrt{3})$ and a strictly positive ground-state eigenvalue
     $15/4 - \sqrt{3} > 0$, while $15/4 - \sqrt{3} < 3 = 3\theta^2 / B^2$.
  2. For integer multiplets $m \in \mathbb{N}$, the inequality
     $3\theta^2 / B^2 \le \hat{L}^2_{\min}$ holds across all $m \ge 0$ if and only if
     $\theta / B^2 \le \sqrt{3} / 4$ (rather than $1 / (4\sqrt{3})$ or $1 / (2\sqrt{3})$). For
     example, at $\theta = 1$, $B = \sqrt{3}$ one has
     $1 / (4\sqrt{3}) < 1 / (2\sqrt{3}) < \theta / B^2 = 1/3 < \sqrt{3}/4$, and
     $3\theta^2 / B^2 \le \hat{L}^2_{\min}$ still holds for every $\bar{n} \le \tilde{n}$.
  3. Under the standing hypothesis $B \ne 0$, $g(\bar{n}) = \frac{m}{2}\sqrt{3} B - \frac{3\theta}{B}$
     has no lower bound when $B < 0$ (for instance $B = -1, \theta = 0, m = 2$ gives
     $g(\bar{n}) = -\sqrt{3} < -3\theta/B$). Even when $\theta > 0$ and $B > 0$ (so
     $g(\bar{n}) \ge -3\theta/B$ holds), the quadratic $\sqrt{3} B g + g^2$ in Eq. (48)
     is not monotone increasing on $[-3\theta/B, \infty)$ when $\theta / B^2 > 1/(2\sqrt{3})$: at
     $\theta = 1, B = 1, m = 1$ we have $-3\theta/B \le g(0)$ yet the eigenvalue at $g(0)$ is
     strictly smaller than at $-3\theta/B$.
- **Counterexample and formalization**: Proved in
  `erratum_sec4_nonneg_above_quarter_counterexample`, `erratum_sec4_quarter_not_necessary`,
  `erratum_sec4_sharp_threshold_iff`, and `erratum_sec4_gGround_not_min_and_nonmonotone` in
  `Papers/arxiv_2309_12663/Errata.lean`, together with `lengthSqEigval_nonneg` and
  `lengthSqEigval_ground_ge_base_of_sharp` in `Papers/arxiv_2309_12663/SpectralLadder.lean`.

## Source & Attribution

- **Title**: *Quantization of Length in Spaces with Position-Dependent Noncommutativity*
- **Author(s)**: Jishnu Aryampilly, Muthukumar Balasundaram, Aamir Rashid
- **Copyright**: Copyright © 2023 Jishnu Aryampilly, Muthukumar Balasundaram, Aamir Rashid (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12663 (`arXiv:2309.12663v1`); DOI: https://doi.org/10.1142/S021988782450244X; arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, algebraic derivations, spectral ladder
constructions, degeneracy results, shifted Lie coordinate identities, and Figure 1 geometric
claims in `Quantization_of_length.tex` (`arXiv:2309.12663v1`),
along with explicit finite-dimensional Hilbert-space realizations witnessing joint non-vacuity and
linear independence of the coordinate algebra.

All declarations live strictly inside `namespace Papers.arxiv_2309_12663` and are proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without custom axioms or
imported external literature postulates.

Three mathematical discrepancies in `arXiv:2309.12663v1` (Section 3 Eq. (16) index order,
Section 3 Eq. (22) missing $B^2$ exponent, and Section 4 lines 423–425 threshold and
$g(\bar{n})$ monotonicity claims) are amended in the main modules and refuted with compiling
counterexamples in `## Formalization Notes` and
[`Papers/arxiv_2309_12663/Errata.lean`](Papers/arxiv_2309_12663/Errata.lean). Explicit hypotheses omitted in the prose (such as $B \ne 0$,
$\theta > 0$ where spectral ordering or termination of lowering is asserted, and $\gamma \ne 0$ in
the similarity identity) are stated explicitly where needed.

## Canonical Carriers Used

- **Unital $\star$-algebras and Lie brackets**: `[Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]`
  with `⁅x, y⁆ = x * y - y * x` (`Ring.lie_def` from `Mathlib.Algebra.Ring.Commute`).
- **Matrices and 3D Levi-Civita tensor**: `Matrix (Fin D) (Fin D) ℝ` / `ℂ`, `Matrix.IsSymm`,
  `Matrix.IsHermitian`, `Matrix.diagonal`, `Matrix.charpoly`, and `Matrix.leviCivita3` from
  `Mathlib` and `PaperLib.Analysis.PDE.PiolaNullLagrangian`.
- **Inner product and Hilbert spaces**: `[NormedAddCommGroup H] [InnerProductSpace ℂ H]`,
  `LinearMap.IsSymmetric`, `EuclideanSpace ℂ (Fin (m + 1))`, `Matrix.toEuclideanCLM`, and
  `IsSelfAdjoint`.

## Module Map

- [`Papers/arxiv_2309_12663/`](Papers/arxiv_2309_12663/): top-level umbrella importing all six
  paper modules.
- [`Papers/arxiv_2309_12663/GeneralAlgebra.lean`](Papers/arxiv_2309_12663/GeneralAlgebra.lean): Section 2 — completely antisymmetric 3-tensor
  `IsCompletelyAntisym`, position-dependent commutator `HasPositionDepCommutator`, $D$-dimensional
  length-square operator `lengthSqOp`, commutator elimination (`comm_lengthSqOp_linearOpTransform`),
  eigenvalue characterization (`comm_lengthSqOp_of_eigenvector`, `eigenvector_of_comm_lengthSqOp`),
  self-adjointness, and similarity scaling `lengthSqOp_eq_scaled_transformed`.
- [`Papers/arxiv_2309_12663/ThreeDimLadders.lean`](Papers/arxiv_2309_12663/ThreeDimLadders.lean): Section 3 — 3D $\Theta$ matrix `thetaMatrix3`,
  eigenvectors `alphaMinusVec`, `alphaPlusVec`, `betaVec`, characteristic polynomial
  `charpoly_two_I_thetaMatrix3`, orthogonality and `U^\dagger U = 3 I_3` identities, ladder
  commutators (`comm_aMinusOp_aPlusOp`, `comm_bOp_aMinusOp`, `comm_bOp_aPlusOp`, repaired
  `comm_numberOp_aPlusOp`, `comm_numberOp_aMinusOp`), `lengthSq3_eq_ladder`, and coordinate inversion
  `coord_eq_ladder_linear`.
- [`Papers/arxiv_2309_12663/SpectralLadder.lean`](Papers/arxiv_2309_12663/SpectralLadder.lean): Section 4 — inner-product adjoint identities,
  nonnegativity `inner_lengthSq3_nonneg`, ground/top state existence (`exists_groundState_*`,
  `exists_topState_of_B_ne_zero`), ladder recurrence formulas (`h1SqDiff`, `h2SqDiff`,
  `gGroundFormula`), closed-form eigenvalues `lengthSqEigval`, unconditional spectral
  nonnegativity `lengthSqEigval_nonneg`, $\theta = 0$ angular-momentum reduction, and sharp
  ground-state threshold `lengthSqEigval_ground_ge_base_of_sharp`.
- [`Papers/arxiv_2309_12663/DegeneracyAndShift.lean`](Papers/arxiv_2309_12663/DegeneracyAndShift.lean): Section 5 & Figure 1 — Casimir operator
  `degeneracyOp` ($\hat{K}$), commutation relations, eigenvalues `degeneracyOpEigval`, shifted
  ladder form via `bPrimeOp`, common degeneracies (`common_degeneracy_8_2_5_and_9_3_6`,
  `common_degeneracy_iff`, `shifted_sphere_intersection_iff`), shifted Lie coordinates
  `shiftedCoord` ($\hat{y}^i = \hat{x}^i + d^i$), and proof that $\hat{y}_\pm$ neither commute
  with nor act as ladder operators for $\hat{L}^2$ when $\theta \ne 0$.
- [`Papers/arxiv_2309_12663/SpinRealization.lean`](Papers/arxiv_2309_12663/SpinRealization.lean): explicit $(m + 1)$-dimensional bounded
  self-adjoint coordinate operators `spinCoordCLM` on `EuclideanSpace ℂ (Fin (m + 1))` for all
  $m \in \mathbb{N}$, $B \ne 0$, $\theta \in \mathbb{R}$, $\delta_1 \in \mathbb{R}$, proving
  linear independence (`linearIndependent_spinCoordCLM`), explicit realization of $|8, 2, n\rangle$
  and $|9, 3, 6\rangle$, and joint non-vacuity (`spinCoordCLM_joint_nonvacuity`).
- [`Papers/arxiv_2309_12663/Errata.lean`](Papers/arxiv_2309_12663/Errata.lean) & `## Formalization Notes`: compiling counterexamples and sharp
  repairs for the three mathematical discrepancies in `arXiv:2309.12663v1`.
