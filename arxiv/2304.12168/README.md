# On the Performance of a Novel Class of Linear System Solvers and Comparison with State-of-The-Art Algorithms (`arXiv:2304.12168v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical theory and algorithms in Chun Lau
and Bahman Kalantari, *"On the Performance of a Novel Class of Linear System Solvers and Comparison
with State-of-The-Art Algorithms"* (`arXiv:2304.12168v1`), inside `namespace Papers.arxiv_2304_12168`.

## Source & Attribution

- **Title**: *On the Performance of a Novel Class of Linear System Solvers and Comparison with State-of-The-Art Algorithms*
- **Author(s)**: Chun Lau, Bahman Kalantari
- **Copyright**: Copyright © 2023 Chun Lau, Bahman Kalantari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12168 (`arXiv:2304.12168v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

- **Mathematical coverage**: Formalizes Sections 2, 3 (3.1–3.4), 4 (4.1–4.4), 5.1 (theoretical
  multi-order CTA cycling contraction), and 6 of `arXiv:2304.12168v1` — covering all 6 definitions,
  5 propositions, 9 theorems, 1 corollary, 4 algorithms, 2 worked analytical examples, and
  mathematical remarks/figures. Empirical MATLAB runtime benchmarks and numerical plots in Sections
  5 and 6.1 are experimental comparisons rather than mathematical theorem statements.
- **Shared mathematical carriers**: Formulated directly on `EuclideanSpace ℝ n` (`PiLp 2`),
  `Matrix m n ℝ`, `Matrix.toEuclideanLin`, Moore–Penrose pseudoinverses (`Matrix.pinv`,
  `Matrix.IsLeastSquaresSol`), spectral condition numbers (`Matrix.l2CondNumber`), Krylov residual
  polynomials and cyclic subspaces (`Polynomial.residualPolySet`, `Module.End.krylovSubmodule`),
  matrix sparsity (`Matrix.nnz`), standard-form LP feasibility (`LinearProgramming.IsPrimalFeasible`),
  the nonnegative orthant proper cone (`ProperCone.nonnegOrthant`), and entrywise positive parts
  (`Matrix.posPartVec`).
- **Formalization notes**: Eight statement discrepancies in `arXiv:2304.12168v1` — together with
  compiling Euclidean/matrix counterexamples and sharp repaired theorems — are documented below
  under `## Formalization Notes`.

## Formalization Notes

Every discrepancy noted below from `main.tex` (`arXiv:2304.12168v1`)
is accompanied in `namespace Papers.arxiv_2304_12168` by both an explicit counterexample
theorem on Euclidean/matrix carriers satisfying all standing hypotheses of the paper and a sharp
repaired theorem proved under standard Lean axioms. All compiled definitions, lemmas, propositions,
theorems, and corollaries of the paper are formalized (no downstream theorems are omitted).

1. **Section 2, Proposition 1 (`main.tex:159-160`)**:
   - *Source statement*: For solvable $Ax = b$ with minimum-norm solution $x_*$, an
     $\varepsilon$-approximate minimum-norm solution $x_\varepsilon$ ($\varepsilon \in (0, 1)$)
     satisfying $\lVert x_* \rVert \le \lVert x_\varepsilon \rVert$ obeys $\lVert x_\varepsilon - x_* \rVert \le \varepsilon$.
   - *Counterexamples & resolution* (`MinNormBounds.lean`): As the immediately following prose at
     `main.tex:164` notes, Definition 2 bounds the **norm difference**
     $\lVert x_\varepsilon \rVert - \lVert x_* \rVert \le \varepsilon$, whereas the Euclidean vector
     distance $\lVert x_\varepsilon - x_* \rVert$ scales as $O(\sqrt{\varepsilon})$ due to
     ellipsoid curvature and nullspace components. This is witnessed even for invertible symmetric
     positive definite $A = \mathrm{diag}(1, 1/10)$ (`exists_not_norm_sub_pinv_le_of_isApproxMinNormSol_posDef`)
     and exact residual $Ax_\varepsilon = b$ on $A = \mathrm{diag}(1, 0)$
     (`exists_not_norm_sub_pinv_le_of_isApproxMinNormSol_exact`). The sharp norm-gap bounds
     (`norm_sub_norm_pinv_le_of_isApproxMinNormSol`, `abs_norm_sub_norm_pinv_le_of_isApproxMinNormSol`)
     and $O(\sqrt{\varepsilon})$ Euclidean vector bounds (`norm_sub_pinv_le_of_isApproxMinNormSol`,
     `norm_sub_pinv_le_of_isApproxMinNormSol_of_toEuclideanLin_eq`) are proved in full.

2. **Section 3.2, Example 2, Equation (14) (`main.tex:349-358`)**:
   - *Source statement*: Defines $\widehat{x}'' = x'' + \alpha_{1,1}(F_1(r')) F_1(r')$ ($H = A$) or
     $\widehat{x}'' = x'' + \alpha_{1,1}(F_1(r')) A^{\mathsf{T}} F_1(r')$ ($H = A A^{\mathsf{T}}$)
     under the stopping test $F_1(r')^{\mathsf{T}} H F_1(r') \le \varepsilon$.
   - *Counterexamples & resolution* (`CenteringIterates.lean`): Specializing Equation (11)
     (`main.tex:325-333`) at $t = 2, j = 1$ adds the first-order step onto the
     **pre-step** iterate $x'$ rather than $x''$, giving residual $b - A\widehat{x}'' = F_1(r')$ and
     normal-equation bound $\lVert A^{\mathsf{T}} A\widehat{x}'' - A^{\mathsf{T}} b \rVert \le \sqrt{\varepsilon}$
     (or $\sqrt{\varepsilon} \lVert A \rVert^{1/2}$ when $H = A$). Adding the step onto $x''$ violates
     the target normal-equation bound on $A = \mathrm{diag}(1, 3, 0)$, $x' = 0$,
     $b = (3/10, 1/10, 5)$ in both $H = A A^{\mathsf{T}}$ (`ε = 3/25`,
     `ctaPrintedEx2Enhanced_counterexample_fin_three`) and $H = A$ (`ε = 1/25`,
     `ctaSymmPrintedEx2Enhanced_counterexample_fin_three`). Equation (11) and its $j = 1$ bounds are
     proved in `ctaGenEnhancedStep`, `ctaSymmEnhancedStep`, `norm_normal_ctaGenEnhancedStep_one_le`,
     and `norm_normal_ctaSymmEnhancedStep_one_le`.

3. **Section 3.3, Theorem 2(i) (`main.tex:406-408`)**:
   - *Source statement*: For $r_0 = b - A x_0 \ne 0$ of Krylov minimal polynomial degree $s$,
     $\lVert F_1(r_0) \rVert > \cdots > \lVert F_s(r_0) \rVert = \lVert F_{s+1}(r_0) \rVert = \cdots$.
   - *Counterexample & resolution* (`PointwiseOrbits.lean`): When $Ax = b$ is unsolvable
     ($r_0 \notin \mathrm{range}(H)$), the minimal polynomial acquires a factor of $X$ from the
     nonzero $\ker(H)$ component (`vectorMinpoly_eq_X_mul_of_not_mem_range`), so stabilization occurs
     one step earlier at $s^+ = s - 1$, witnessed on $A = \mathrm{diag}(1, 0)$, $b = (1, 1)$
     (`exists_not_strictAnti_ctaResidualStep_of_unsolvable_fin_two`). Strict decrease through $s^+$
     and stabilization thereafter (`norm_ctaResidualStep_strictAntiOn_posKrylovDeg`) as well as the
     full chain to $s$ when $r_0 \in \mathrm{range}(H)$
     (`norm_ctaResidualStep_strictAntiOn_of_mem_range`) are proved.

4. **Section 4.1, Corollary 1 (Equation (38), `main.tex:595-599`) & Section 4.2, Proposition 3 (`main.tex:717-721`)**:
   - *Source statement*: For a witness $b' \in E_{A,\rho}$ ($b \notin E_{A,\rho}$),
     $\frac{(b - b')^{\mathsf{T}} b}{\lVert A^{\mathsf{T}}(b - b') \rVert} < \lVert x_* \rVert$.
   - *Counterexamples & resolution* (`TriangleSupport.lean`): Equality holds even for invertible
     positive definite $A = I_2$, $b = (2, 0)$, $\rho = 1/2$, $b' = 0$
     (`exists_witness_div_norm_eq_norm_pinv_posDef`), and on inconsistent systems the orthogonal
     residual $b - A x_* \in \ker(A^{\mathsf{T}})$ can make the left-hand side strictly larger than
     $\lVert x_* \rVert$ (`exists_witness_norm_pinv_lt_div_norm_inconsistent`). Solvable systems satisfy
     non-strict $\le \lVert x_* \rVert$ (`IsStrictPivotWitness.lt_div_norm_le_norm_pinv_of_exists_eq`)
     and strict inequality for the ordinary-pivot ratio (`IsEllipsoidWitness.sub_norm_sq_div_two_mul_lt_norm_pinv_of_exists_eq`),
     while general systems satisfy the residual-adjusted bound (`sub_norm_residual_sq_div_norm_taSupportDir_le_norm_pinv`)
     and open-ellipsoid exclusion (`not_mem_openEllipsoid_div_norm_taSupportDir`).

5. **Section 4.2, Theorem 7(ii) & Algorithm 2 (`main.tex:699-736`)**:
   - *Source statement*: When $b \notin E_{A,\rho}$, Algorithm 2 terminates in $O(\rho^2 \lVert A \rVert^2 / \delta_\rho^2)$
     iterations with a witness satisfying $\delta_\rho \le \lVert b - b' \rVert \le 2\delta_\rho$.
   - *Counterexamples & resolution* (`FixedEllipsoidTA.lean`): Because Algorithm 2 uses the
     **strict-pivot** test (`main.tex:705`) rather than the ordinary-pivot test of Theorem 4,
     it can stop at $x_0 = 0$ with a strict-pivot witness satisfying
     $\lVert b - b' \rVert > 2\delta_\rho$ (`exists_taFixedSeq_strictPivotWitness_gt_two_infDist`),
     and when $\varepsilon' > 0$ it can also halt via $\lVert A^{\mathsf{T}}(b - b') \rVert \le \varepsilon'$
     (`exists_taFixedSeq_approxNormalSol_only`, as noted in Remark 3). The exact three-outcome
     termination (`exists_taFixedSeq_stopped`, `exists_taFixedSeq_stopped_le_infDist`) and the
     ordinary-pivot $\delta_\rho \le \lVert b - b' \rVert < 2\delta_\rho$ guarantee
     (`exists_taOrdFixedSeq_approxSol_or_ellipsoidWitness`) are proved.

6. **Section 4.3, Theorem 8(i) & Algorithm 3 (`main.tex:750-772`)**:
   - *Source statement*: The adaptive radius $\rho$ in Algorithm 3 eventually satisfies $\rho \ge \lVert x_* \rVert$.
   - *Counterexample & resolution* (`AdaptiveRadiusTA.lean`): When $\varepsilon, \varepsilon' > 0$,
     Algorithm 3 can enter its `while` loop (`k = 0` not stopped) and terminate at an outer
     iteration $k \ge 1$ once an approximate linear or normal solution exists inside a smaller
     ball, halting at $\rho_k < \lVert x_* \rVert$ (`exists_taSolveSeq_stopped_fst_lt_norm_pinv`).
     Unconditional termination with $\rho_k \le 2\lVert b \rVert^2 / \varepsilon'$
     (`exists_isTASolveStopped_taSolveSeq`) and the sharp lower-bound characterization
     (`norm_pinv_le_taSolveSeq_fst_of_stopped`) are proved.

7. **Section 4.4, Algorithm 4 & Theorem 9 (`main.tex:789-814`)**:
   - *Source statement*: Algorithm 4 places $\rho \gets \frac{1}{2}(\overline{\rho} + \underline{\rho})$
     before the outer `while` loop, sets $\overline{\rho} \gets \rho$, and Theorem 9 states it outputs
     a normal-equation solution or an $\varepsilon$-approximate minimum-norm solution.
   - *Counterexamples & resolution* (`MinNormBisectionTA.lean`): Matching the prose at `main.tex:785-786`,
     the midpoint must be recomputed inside each outer iteration (keeping $\rho$ fixed leaves
     $\overline{\rho} - \underline{\rho} > \varepsilon$, witnessed by `exists_fixed_midpoint_gap_gt_eps`),
     and certifying `IsApproxMinNormSol` ($\underline{\rho} > 0$) requires $\varepsilon < \lVert b \rVert$
     (`exists_taMinNormSeq_zero_not_isApproxMinNormSol`). `taMinNormStep` and
     `taMinNormSeq_normal_eq_or_isApproxMinNormSol` establish Theorem 9 under $\varepsilon < \lVert b \rVert$.

8. **Section 6, Proposition 5 (Equation (48), `main.tex:1644-1653`)**:
   - *Source statement*: Assuming $\Omega = \{x : Ax = b, x \ge 0\}$ (if nonempty) lies in
     $\{x : \lVert x \rVert \le \rho\}$, writes
     $\mathrm{argmax}\{c_+^{\mathsf{T}} x : Ax \in E_{A,\rho}, x \ge 0\} = \rho \frac{A c_+}{\lVert c_+ \rVert}$.
   - *Counterexamples & resolution* (`LinearProgramming.lean`): Over the preimage
     $\{x \ge 0 : Ax \in E_{A,\rho}\}$, `⟪c_+, x⟫` is unbounded when $\ker(A) \cap \mathbb{R}^n_+ \ne \{0\}$
     (`exists_unbounded_inner_posPartVec_on_ellipsoid_preimage_fin_two`) and can exceed $\rho\lVert c_+ \rVert$
     even when $\Omega$ is nonempty and bounded in $\{x : \lVert x \rVert \le \rho\}$
     (`exists_gt_rho_norm_posPartVec_of_bounded_lpFeasibleSet`). Exact maximization holds over
     $\{x \ge 0 : \lVert x \rVert \le \rho\}$ (`max_inner_posPartVec_on_closedBall_nonneg`, coinciding
     with the preimage when $\ker(A) = \{0\}$ in `max_inner_posPartVec_of_ker_eq_bot`), and in image
     space over $E^+_{A,\rho} = \{Ax : \lVert x \rVert \le \rho \wedge x \ge 0\}$
     (`inner_sub_lpSupportPivot`, `mem_nonnegEllipsoid_iff_forall_inner_le`).

## Module Map

All modules live under [`Papers/arxiv_2304_12168/`](Papers/arxiv_2304_12168/) inside
`namespace Papers.arxiv_2304_12168`:

| Module | Paper Section(s) | Main Contents |
| :--- | :--- | :--- |
| [`ApproxSolutions.lean`](Papers/arxiv_2304_12168/ApproxSolutions.lean) | Section 2 (Def. 1, Eq. 1, Def. 4) | `IsApproxLinearSol`, `IsApproxNormalSol`, closed/open ellipsoids `ellipsoid` and `openEllipsoid` (interior characterization when invertible and singular boundary witness), and `leastSquaresResidual` |
| [`MinNormBounds.lean`](Papers/arxiv_2304_12168/MinNormBounds.lean) | Section 2 (Defs. 2–3, Prop. 1, Fig. 1) | `IsApproxMinNormSol`, `IsApproxMinNormNormalSol`, Moore–Penrose minimum-norm characterization, and Proposition 1 counterexamples and repaired norm-gap and Euclidean vector-error bounds |
| [`CenteringOperators.lean`](Papers/arxiv_2304_12168/CenteringOperators.lean) | Section 3.1 (Eqs. 3–10) | CTA moments `ctaMoment`, Krylov/Hankel matrices, minimum-norm step coefficients `ctaAlpha` (`existsUnique_aux_eq_norm_eq_ctaAlpha`), residual operator `ctaResidualStep`, `ctaResidualPoly`, and orthogonal `ker`/`range` decomposition |
| [`CenteringIterates.lean`](Papers/arxiv_2304_12168/CenteringIterates.lean) | Sections 3.1–3.2 (Ex. 1–2, Alg. 1, Eq. 11) | Symmetric (`ctaSymmSolStep`, `ctaSymmSolSeq`) and rectangular (`ctaGenSolStep`, `ctaGenSolSeq`) updates, `t = 1` contraction and `t = 2` Cramer formulas, enhanced iterates (`ctaSymmEnhancedStep`, `ctaGenEnhancedStep`), and Example 2 analysis |
| [`CenteringConvergence.lean`](Papers/arxiv_2304_12168/CenteringConvergence.lean) | Section 3.3 (Thm. 1, Rem. 1) & Section 5.1 | Order-`t` Kantorovich contraction, multi-order cycling `ctaCycleResidual`, spectral pseudo-condition number `posCondNumber`, Mode 1/2 least-squares and Moore–Penrose convergence, logarithmic/sublinear iteration bounds, and `ctaIterOps` complexity |
| [`PointwiseOrbits.lean`](Papers/arxiv_2304_12168/PointwiseOrbits.lean) | Section 3.3 (Thm. 2) | Krylov minimal polynomial `vectorMinpoly`, `vectorMinpolyDeg`, `posKrylovDeg`, pointwise CTA residual monotonicity/annihilation, solvability and exclusive normal-solvability characterizations, `O(N s + s^3)` complexity, and inconsistent `Fin 2` witness |
| [`FirstOrderDynamics.lean`](Papers/arxiv_2304_12168/FirstOrderDynamics.lean) | Section 3.4 (Def. 5, Thm. 3 i–iii) | Spectral/diagonal orbit conjugation, critical weights/vectors/lines (`ctaCritVecPlus`, `ctaCritVecMinus`), scale homogeneity, Kantorovich contraction, one-step eigenvector annihilation, and `2 √κ δ` / `2 √(‖H‖ δ)` approximate-eigenvector bounds |
| [`CriticalLines.lean`](Papers/arxiv_2304_12168/CriticalLines.lean) | Section 3.4 (Thm. 3 iv, Fig. 2, Rem. 2) | Critical-line family `ctaCritLineFinset` (`≤ m(m - 1)` bound and exact `m(m - 1)` count for simple spectrum), zig-zag sign alternation, Kantorovich attainment on extreme eigenpairs, two-step cancellation, `Fin 2` `diag(1, 5)` benchmark, and Remark 2 convex combination |
| [`TriangleDuality.lean`](Papers/arxiv_2304_12168/TriangleDuality.lean) | Section 4.1 (Def. 6, Eqs. 35–37, Prop. 2, Thm. 4) | `IsEllipsoidPivot`, `IsStrictEllipsoidPivot`, obtuse angle characterization `π / 2 ≤ angle`, `IsEllipsoidWitness`, `IsStrictPivotWitness`, `taStepAlpha`, `taNextIterate`, and Distance Duality (`δ_ρ ≤ ‖b - b'‖ < 2 δ_ρ`) |
| [`TriangleSupport.lean`](Papers/arxiv_2304_12168/TriangleSupport.lean) | Section 4.1 (Cor. 1, Eq. 38, Thm. 5, Thm. 6, Eqs. 40–43, Fig. 3) | Support direction `taSupportDir` and maximizer `taExtremePoint`, pivot/witness threshold equivalences, Corollary 1 counterexamples and repaired bounds, and Theorem 6 global infeasibility duality |
| [`FixedEllipsoidTA.lean`](Papers/arxiv_2304_12168/FixedEllipsoidTA.lean) | Section 4.2 (Alg. 2, Prop. 3, Thm. 7, Rems. 3–4) | `IsTAFixedStopped`, `taFixedStep`, `taFixedSeq`, `O(ρ^2 ‖A‖^2 / ε^2)` and `O(ρ^2 ‖A‖^2 / δ_ρ^2)` termination bounds, ordinary-pivot `taOrdFixedSeq`, interior-ball linear convergence `O((ρ ‖A‖ / ρ_b)^2 ln(‖b‖ / ε))`, and `Fin 2` boundary witnesses |
| [`AdaptiveRadiusTA.lean`](Papers/arxiv_2304_12168/AdaptiveRadiusTA.lean) | Section 4.3 (Alg. 3, Thm. 8, Rem. 5) | `IsTASolveStopped`, `taSolveStep`, `taSolveSeq`, radius freeze above `‖b‖^2 / ε'` or `‖A⁺ b‖`, unconditional global termination with `ρ_k ≤ 2 ‖b‖^2 / ε'`, minimum-norm lower bound, and early-stop witness |
| [`MinNormBisectionTA.lean`](Papers/arxiv_2304_12168/MinNormBisectionTA.lean) | Section 4.4 (Alg. 4, Thm. 9, Fig. 4) | `taInnerLoop`, `IsTAMinNormStopped`, `taMinNormStep`, `taMinNormSeq`, `‖x_ε‖ / 2^k` gap halving, `O(ln(‖x_ε‖ / ε))` certification of `IsApproxMinNormSol` or normal-equation optimality, and midpoint / `‖b‖ ≤ ε` boundary witnesses |
| [`LinearProgramming.lean`](Papers/arxiv_2304_12168/LinearProgramming.lean) | Section 6 (Eq. 46, Prop. 4, Rem. 6, Prop. 5, Eq. 48) | `IsNonnegVec`, `posPartVec`, `lpFeasibleSet` (bridged to `LinearProgramming.IsPrimalFeasible`), `lpNormalFeasibleSet`, Proposition 4 equivalence, Remark 6 Jordan separation witnesses, `nonnegEllipsoid`, Proposition 5 support maximization, LP Distance Duality, and Farkas certificate |
