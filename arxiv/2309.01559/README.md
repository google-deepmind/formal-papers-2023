# Homomorphically Encrypted Gradient Descent Algorithms for Quadratic Programming

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of André Bertolace, Konstantinos Gatsis, and Kostas Margellos,
*Homomorphically encrypted gradient descent algorithms for quadratic programming*
(`arXiv:2309.01559`).

All definitions, propositions, algorithms, depth bounds, convergence proofs, and witness theorems
are proved unconditionally under standard Lean axioms inside `namespace Papers.arxiv_2309_01559`.
Empirical runtime measurements and Microsoft SEAL Monte Carlo box plots in Section V (Figures 1–2
and Table 3) are experimental benchmarks and are not formalized as theorems; the analytical
circuit-depth caps (Section IV-B and Section V) and fixed-depth condition-number trade-off are
proved formally.

## Source & Attribution

- **Title**: *Homomorphically encrypted gradient descent algorithms for quadratic programming*
- **Author(s)**: André Bertolace, Konstantinos Gatsis, Kostas Margellos
- **Copyright**: Copyright © 2023 André Bertolace, Konstantinos Gatsis, Kostas Margellos (arXiv
  preprint licensed under CC BY 4.0; compiled manuscript footnote also notes `© 2023 IEEE. Personal
  use of this material is permitted.`).
- **Source**: https://arxiv.org/abs/2309.01559 (`arXiv:2309.01559v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Modules

- [`Papers/arxiv_2309_01559/`](Papers/arxiv_2309_01559/): top-level re-export umbrella.
- [`Papers/arxiv-2309.01559/Defs.lean`](Papers/arxiv_2309_01559/Defs.lean): QP objective `qpObj`, gradient `qpGrad`,
  Definition 2.1 (`IsBetaSmooth`), Definition 2.2 (`IsAlphaStronglyConvex`), plaintext GD and
  Nesterov AGD recursions (`gdIter`, `agdIter`), negacyclic polynomial ring `CyclotomicPolyRing`
  with CKKS canonical embedding `ckksCanonicalEmbed`, exact SIMD homomorphic encryption interface
  `SimdHEAlgebra` with depth-tracking (`LeveledCipher`, `leveledSimd`) and RLWE-pair
  (`rlweIdealSimd`) models, and row-major / column-replicated encodings (`rowMajorEncode`,
  `rowMajorDecode`, `rowMajorEquiv`, `replicateColVec`).
- [`Papers/arxiv-2309.01559/QuadraticOptimization.lean`](Papers/arxiv_2309_01559/QuadraticOptimization.lean): QP
  differentiability, gradient, convexity, unique closed-form minimizer `x* = -Q⁻¹ p`, exact
  spectral operator norms, Section II Hessian strong-convexity criterion, QP `λ_max`-smoothness
  and `λ_min`-strong convexity, GD and Nesterov AGD convergence rates, and Table 1 iteration
  bounds.
- [`Papers/arxiv-2309.01559/SchemeChoice.lean`](Papers/arxiv_2309_01559/SchemeChoice.lean): Proposition 3.1 (both
  positive-definite contraction and positive-semidefinite convergence), sharpness counterexamples
  for clarified hypotheses, integer step-size bound (`λ_max < 2`), integer SPD rigidity (`Q = I`),
  and algebraic integrality of eigenvalues under similarity to integer matrices.
- [`Papers/arxiv-2309.01559/MatrixMult.lean`](Papers/arxiv_2309_01559/MatrixMult.lean): Algorithm 3 (`LinTrans`)
  correctness and depth `1 ⊙`, permutation matrices `V_k(a)` and `W_k(a)`, JKLS factorization,
  `k`-independent nonzero diagonal support cardinalities (`2 d - 1` and `d`), Algorithm 4 (`MMult`)
  correctness and depth `1 • + 1 ⊙` (`2` relinearizations), and Table 2 comparison against JKLS.
- [`Papers/arxiv-2309.01559/EncryptedDescent.lean`](Papers/arxiv_2309_01559/EncryptedDescent.lean): Algorithm 1
  (`HEagdQP`) and repaired Algorithm 2 (`HEgdQP`) homomorphic correctness, exact multiplicative
  depths (`3 N` and `2 N`), convergence theorems, literal-pseudocode counterexample for
  `main.tex:328`, depth-`18` iteration caps (`9` GD / `6` AGD vs. `6` / `4` for JKLS), fixed-depth
  Table 1 condition-number crossover (`κ = 9 / 4`), and joint non-vacuity witness on
  `Q = [[3, 1], [1, 3]]` (`κ = 2`, `x* = (1, 1)`, `x₀ = (3, 3)`).

## Upstream Libraries Reused

- `Mathlib`: `StrongConvexOn`, `HasGradientAt`, `gradient`, `Matrix.PosDef`, `Matrix.PosSemidef`,
  `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.eigenvectorBasis`, `Ideal.Quotient`,
  `Matrix.charpoly`, `IsIntegral`.
- `CslibFrontier`: `Cslib.MachineLearning.OnlineLearning.OCO.ogd` (bridged via `gdIter_eq_ogd`),
  `CslibFrontier.Foundations.Analysis.Convex.FirstOrder` (`convexOn_of_forall_add_inner_le`,
  `StrongConvexOn.add_inner_add_le_of_hasGradientAt`),
  `CslibFrontier.Foundations.Analysis.Calculus.LipschitzDeriv`
  (`image_le_of_lipschitzWith_hasFDerivAt`), and
  `CslibFrontier.Foundations.Analysis.SpecialFunctions.ExpBounds`
  (`Real.one_sub_pow_le_exp`, `Real.mul_exp_neg_le_of_log`).
- `PaperLib`: `PaperLib.NumericalAnalysis.FiniteElement.StiffnessMatrix.Basic`
  (`Matrix.IsSymm.minEigenvalue`, `Matrix.IsSymm.maxEigenvalue`, `Matrix.PosDef.spectralCond` and
  their Rayleigh bounds and eigenvector attainment theorems).

## Source-to-Lean Correspondence

| Compiled source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2309_01559` |
| :--- | :--- |
| Unconstrained QP, convexity, gradient, closed-form minimizer (`main.tex:135-150`) | `qpObj`, `qpGrad`, `hasGradientAt_qpObj`, `gradient_qpObj`, `convexOn_qpObj_of_posSemidef`, `isMinOn_qpObj_iff_qpGrad_eq_zero`, `existsUnique_isMinOn_qpObj_of_posDef`, `isMinOn_qpObj_neg_inv_mulVec` |
| Definition 2.1 (`β`-smoothness, `main.tex:156-160`) | `IsBetaSmooth`, `isBetaSmooth_iff_lipschitzWith`, `IsBetaSmooth.quad_upper_bound` |
| Definition 2.2 (`α`-strong convexity, `main.tex:162-167`) | `IsAlphaStronglyConvex`, `isAlphaStronglyConvex_iff_strongConvexOn` |
| Section II Hessian criterion & QP curvature (`main.tex:169`) | `isAlphaStronglyConvex_of_hessian_ge`, `qpObj_isBetaSmooth`, `qpObj_isAlphaStronglyConvex` |
| Table 1 (`tbl:algoComparison`, `main.tex:171-182`) | `gdIter`, `gdIter_eq_ogd`, `gdIter_suboptimality_le`, `agdIter`, `agdIter_lyapunov_step`, `agdIter_suboptimality_le`, `agdIter_norm_sq_le`, `agdIter_tendsto_minimizer`, `gd_table1_iterations_le`, `agd_table1_iterations_le` |
| Section III-A cyclotomic rings & CKKS embedding (`main.tex:190, 218-222`) | `CyclotomicPolyRing`, `ckksRoot`, `ckksRoot_pow_eq_neg_one`, `norm_ckksRoot`, `ckksRoot_conj_rev`, `ckksCanonicalEmbed` |
| Proposition 3.1 (`main.tex:255-261`) | `gdIter_qp_step`, `gdIter_qp_sub_minimizer_step`, `gdIter_qp_norm_sub_le`, `opNorm_one_sub_smul_lt_one`, `proposition_3_1_posDef`, `proposition_3_1_posSemidef` |
| Section III-B integer step-size & integer SPD rigidity (`main.tex:263-270`) | `exists_pos_int_stepsize_iff`, `pos_int_stepsize_eq_one_of_ge_one`, `int_posDef_eq_one_of_maxEigenvalue_lt_two`, `isIntegral_eigenvalue_of_similar_int` |
| Section IV-A HE arithmetic operators (`main.tex:275-280`) | `SimdHEAlgebra`, `LeveledCipher`, `leveledSimd`, `rlweIdealSimd`, `rotVec` |
| Algorithm 1 (`algo:HEAGDQP`, `main.tex:292-311`) | `heAgdStep`, `heAgdQPState`, `heAgdQP`, `dec_heAgdQPState`, `dec_heAgdQP`, `leveled_heAgdQP_depths`, `heAgdQP_convergence` |
| Algorithm 2 (`algo:HEGDQP`, `main.tex:313-334`) | `heGdStep`, `heGdQP`, `dec_heGdQP`, `leveled_heGdQP_depths`, `heGdQP_convergence` (with literal-pseudocode note `heGdQPLiteral`, `heGdQPLiteral_eq_init`) |
| Algorithm 3 (`algo:HaleviShoup`, `main.tex:342-356`) | `diagVec`, `linTrans`, `dec_linTrans`, `leveled_linTrans_depths` |
| Matrices `V_k, W_k`, JKLS comparison & Table 2 (`tbl:HaleviShoup`, `main.tex:358, 368-404`) | `permMatV`, `permMatW`, `permEquivV`, `permEquivW`, `permMatV_eq_jklsV_mul_jklsUSigma`, `permMatW_eq_jklsW_mul_jklsUTau`, `diagVec_permMatV_ne_zero_mem`, `card_permMatV_diagSupport`, `diagVec_permMatW_ne_zero_dvd`, `card_permMatW_diagSupport`, `jklsMMult`, `dec_jklsMMult`, `leveled_jklsMMult_depths`, `mmult_depth_savings_over_jkls` |
| Algorithm 4 (`algo:MMult`, `main.tex:405-421`) | `mmult`, `dec_mmult`, `dec_mmult_replicateCol`, `leveled_mmult_depths` |
| Sections IV-B & V depth caps & condition-number trade-off (`main.tex:403, 430, 457-462`) | `depth_18_iteration_caps`, `fixed_depth_table1_crossover`, `nonvacuity_nondiag_qp_witness` |

## Formalization Notes

1. **Proposition 3.1 hypotheses (`main.tex:255-261`, `arXiv:2309.01559`)**:
   The statement writes `$Q \succcurlyeq 0$ with $Q = Q^\top$` and `$\eta < 2 / \lambda_{\max}$`,
   while its proof assumes an unconstrained minimizer `$x^*$` exists and invokes strict contraction
   `$\|I - \eta Q\| < 1$` (tacitly requiring `$\eta > 0$` and `$Q \succ 0$`). We prove both the
   positive-definite contraction theorem (`proposition_3_1_posDef`) and the positive-semidefinite
   convergence theorem assuming `$\lambda_{\max} > 0$`, `$0 < \eta < 2 / \lambda_{\max}$`, and
   existence of an unconstrained minimizer (`proposition_3_1_posSemidef`, converging to the
   minimizer `$x^* + P_{\ker Q}(x_0 - x^*)$`). Three compiling counterexamples under standard Lean
   axioms confirm the sharpness of these clarified hypotheses:
   - `proposition_3_1_counterexample_no_minimizer`: for `$Q = \mathrm{diag}(1, 0) \succcurlyeq 0$`,
     `$p = (0, 1)$`, `$\lambda_{\max} = 1$`, `$\eta = 1 \in (0, 2)$`, the GD iterates satisfy
     `$x_t = (0, -t)$` and diverge.
   - `proposition_3_1_counterexample_nonpos_stepsize`: for `$Q = [1] \succ 0$`, `$p = 0$`,
     `$\eta = -1 < 2 / \lambda_{\max}$`, `$x_0 = 1$`, the GD iterates satisfy `$x_t = 2^t$` and
     diverge.
   - `proposition_3_1_counterexample_psd_opNorm_eq_one`: for `$Q = \mathrm{diag}(1, 0) \succcurlyeq 0$`,
     `$p = 0$`, `$\eta = 1$`, we have `$\|I - \eta Q\| = 1$` (not `$< 1$`), and starting from
     `$x_0 = (0, 1)$` stays fixed at `$(0, 1)$` rather than converging to the minimizer `$(0, 0)$`.

2. **Algorithm 2 state-update assignment (`algo:HEGDQP`, `main.tex:328`, `arXiv:2309.01559`)**:
   Line 7 of Algorithm 2 prints `$\mathtt{x_+} \gets \mathtt{x_-}$` instead of
   `$\mathtt{x_-} \gets \mathtt{x_+}$` (compare Algorithm 1, `main.tex:306`). Under literal
   execution (`heGdQPLiteral`), `heGdQPLiteral_eq_init` proves that the output is always `cx₀` for
   every `N`, and `heGdQPLiteral_counterexample_not_convergent` exhibits a non-degenerate `2 × 2`
   SPD QP where it fails to converge. The main formalization (`heGdQP`) uses the intended update
   `$\mathtt{x_-} \gets \mathtt{x_+}$` and proves exact decryption (`dec_heGdQP`), depth `2 N`
   (`leveled_heGdQP_depths`), and optimal-step convergence (`heGdQP_convergence`).

3. **Similarity to integer matrices (`main.tex:266-269`, `arXiv:2309.01559`)**:
   The prose discussion paraphrasing `[Kim22, Kim23]` states that requiring `$T Q T^{-1} \in
   \mathbb{Z}^{n \times n}$` restricts `$Q$` to matrices whose eigenvalues have integer real and
   imaginary parts. In general, similarity to an integer matrix implies that every eigenvalue is an
   algebraic integer (`isIntegral_eigenvalue_of_similar_int`), not necessarily a Gaussian integer;
   `int_spd_irrational_eigenvalue_counterexample` shows that the integer symmetric positive-definite
   matrix `[[1, 1], [1, 2]]` has irrational real eigenvalue `(3 + √5) / 2`.

4. **Rotation vs. plaintext-multiplication count in Table 2 (`tbl:HaleviShoup`, `main.tex:397`,
   `arXiv:2309.01559`)**:
   The theorems `diagVec_permMatV_ne_zero_mem`, `card_permMatV_diagSupport`,
   `diagVec_permMatW_ne_zero_dvd`, and `card_permMatW_diagSupport` establish that the nonzero
   diagonals of `V_k` and `W_k` belong to `k`-independent sets of cardinalities `2 d - 1` and `d`,
   respectively. Reusing (hoisting) ciphertext rotations across `k = 0, ..., d - 1` therefore uses
   at most `3 d - 3 = O(d)` distinct ciphertext rotations (and `d` ciphertext-ciphertext
   multiplications `•`), matching Table 2's `O(d)` complexity column, whereas calling `LinTrans`
   separately per `k` without hoisting executes `O(d²)` plaintext-ciphertext multiplications `⊙`.
