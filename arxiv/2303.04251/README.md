# Formalization of `arXiv:2303.04251v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory, algorithms, and analysis in *Optimal Solutions of Well-Posed Linear Systems via Low-Precision Right-Preconditioned GMRES with Forward and Backward Stabilization* (`fbsmr.tex`, `arXiv:2303.04251v1`, submitted 2023-03-07).

## Source & Attribution

- **Title**: *Optimal Solutions of Well-Posed Linear Systems via Low-Precision Right-Preconditioned GMRES with Forward and Backward Stabilization*
- **Author(s)**: Xiangmin Jiao
- **Copyright**: Copyright © 2023 Xiangmin Jiao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04251 (`arXiv:2303.04251v1`, submitted 2023-03-07); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Theoretical coverage (Sections 1–4)**: Every declaration across `Papers/arxiv_2303_04251/` and all 13 modules in `Papers/arxiv-2303.04251/` is verified with zero `sorry`s, formalizing all compiled mathematical definitions, claims, examples, lemmas, propositions, theorems, corollaries, and algebraic/analytic components of Algorithms 1–2 (`alg:PGMRES`, `alg:FBSMR`) over `RCLike` scalar fields (`ℝ` and `ℂ`), built on canonical `EuclideanSpace 𝕜 (Fin n)`, `Matrix` L2 operator norms (`Matrix.Norms.L2Operator`), `Matrix.l2CondNumber`, `Matrix.linearResidual`, `LinearMap.singularValues`, `Matrix.unitaryGroup`, `Matrix.givensMatrix`, `Module.End.krylovSubspace`, `Matrix.gmresIterate`, and `dirichletLaplacian2DMatrix`.
- **Empirical exclusions (Section 5)**: Section 5 (`sec:numerical-experiments`, Tables 1–2, Figures 1–3) reports numerical MATLAB and single-precision MUMPS experiments and convergence plots on `randsvd` and UF Sparse Matrix Collection systems; those experimental benchmarks are outside the scope of the Lean formalization.
- **Repaired statement discrepancies**: Six compiled-source discrepancies are repaired with explicit side conditions or corrected formulas and accompanied by verified counterexamples on genuine carriers in [Formalization Notes](#formalization-notes) and `Papers/arxiv-2303.04251/ErrataCounterexamples.lean`.

## Module Map

| Module | Source Coverage | Summary |
| :--- | :--- | :--- |
| `Papers/arxiv_2303_04251/` | Umbrella export | Publicly re-exports all 13 modules inside `namespace Papers.arxiv_2303_04251`. |
| `Defs.lean` | Defs 1–8, Algs 1–2 | Core definitions, `@[simp]` evaluation APIs, and `*_iff` / `*_def` lemmas. |
| `WellPosednessAndICN.lean` | Defs 1–3, L547–565 | Hadamard equivalence, Lipschitz/Fréchet IWC criteria, and closed-form linear ICNs. |
| `DirichletFdmCorrelation.lean` | `exa:fdm`, `claim:The-rounding-errors` | 2D Dirichlet Laplacian scaling, $O(h^{-2})$ condition growth, and strong correlation. |
| `SVDConditioning.lean` | `thm:condition-number-instance`, `cor:cond-mat-vec`, `thm:cond-inv`, `thm:conservation-condition-number` | Unitary SVD condition-number formulas and conservation law $\kappa_{\delta b}\kappa_{\delta x} = \kappa(A)$. |
| `RandsvdBasic.lean` | `exa:well-conditioned`, `exa:random` | Effective well-conditioning and exact finite-$n$ `randsvd` $\kappa_{\delta b}$ identities. |
| `RandsvdAsymptotics.lean` | `exa:random` (L658–667) | Monotonicity in $r$ and asymptotic `randsvd` regimes ($r=1$, $r \to 0^+$, $r \to \infty$, $n \to \infty$). |
| `PollutionNeumann.lean` | `lem:total-perturb`, `lem:bound-perturb` | Guarded Neumann expansion and $(1 - C)^{-1}$ residual bound under $\|\delta A \cdot A^{-1}\| < 1$. |
| `PollutionConditionNumbers.lean` | `def:ecn`, `thm:cond-num-relation`, `def:correlation` | Inequality $\hat{\kappa}_{\delta A} \le \tilde{\kappa}_{\delta A} \le \kappa_{\delta b}$ and correlation-regime separation. |
| `EFBSTransfer.lean` | Sec 2.3d, `def:fs-ebs` | Ground-truth EFBS transfer and working-precision residual amplification $O(\kappa(A)\varepsilon_w \|b\|)$. |
| `RpGmresSubspaces.lean` | `alg:PGMRES`, `def:Arnoldi-Krylov`, `def:primal-dual`, `eq:petrov-galerkin`, `eq:leastsq-alt` | Left/right operator equivalence, Arnoldi/primal/dual Krylov subspaces, and PG quasi-minimization. |
| `GivensQRAndRpGmres.lean` | `thm:restarted-rpgmres`, Rem, `alg:FBSMR` Givens QR | Restarted RP-GMRES `logb` convergence, complex Givens rotations, and Hessenberg QR optimality. |
| `FbsmrConvergence.lean` | `alg:FBSMR` convergence | Cycle contraction, finite-step halting, restart counts, asymptotic `IsEFBS`, and `Fin 2` witness. |
| `ErrataCounterexamples.lean` | Compiled discrepancies | Six formal counterexamples to the unguarded or mistyped compiled statements. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_04251'
```

## Formalization Notes

All references below are to the compiled source `fbsmr.tex` (`arXiv:2303.04251v1`, submitted 2023-03-07). Every item below identifies a statement discrepancy in the compiled text under its stated hypotheses, records the corresponding formal counterexample in `Papers/arxiv-2303.04251/ErrataCounterexamples.lean` (verified under standard Lean axioms `propext`, `Classical.choice`, `Quot.sound`), and documents the repaired formulation proved in `Papers/arxiv-2303.04251/`.

### 1. Hadamard Well-Posedness Does Not Imply Intrinsic Well-Conditioning

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), lines 536–539 (following Definition 3).
- **Compiled statement**: Asserts that continuity in Definition 1 requires $\kappa_{\delta x}(f, x) \le C$ for some $C > 0$, so Hadamard well-posedness implies intrinsic well-conditioning when $f$ is a bijection.
- **Discrepancy**: Topological continuity of a bijection $f$ and its inverse does not yield local Lipschitz continuity or a finite intrinsic condition number at a point.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_hadamard_not_iwc` (`ErrataCounterexamples.lean`) exhibits the map $v \mapsto \bigl[1 + \operatorname{sign}(v_0 - 1)\sqrt{|v_0 - 1|}\bigr]$ on `EuclideanSpace ℝ (Fin 1)`, which satisfies `IsHadamardWellPosedBijOn f Set.univ Set.univ` and `IsHadamardWellPosedProblem` for both `f` and `Function.invFunOn f Set.univ` with $x_0 \ne 0$ and $f(x_0) \ne 0$, yet satisfies `perturbationAmpSup f x₀ ε = 1 / √ε` for every $\varepsilon > 0$ and `¬ IsIntrinsicallyWellConditioned f x₀`.
- **Repaired formulation**: `WellPosednessAndICN.lean` proves intrinsic well-conditioning under local Lipschitz continuity (`isIntrinsicallyWellConditioned_of_lipschitz`) and Fréchet differentiability (`isIntrinsicallyWellConditioned_of_hasFDerivAt`).

### 2. Left vs. Right Singular Vectors in Corollary 1

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), Corollary 1, lines 589–593.
- **Compiled statement**: Expands $x = \|x\|(d_1 u_1 + \dots + d_n u_n)$ in the *left* singular vectors $u_i$ of $A = U \Sigma V^H$ and concludes $\kappa_{\delta x}(A, x) = 1 / \sqrt{\sum_{i=1}^n |d_i \sigma_i / \sigma_1|^2}$.
- **Discrepancy**: Evaluating $\|Ax\|$ requires expanding $x$ in the *right* singular vectors $v_i$; expanding in $u_i$ fails whenever $U \ne V$.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_cor_cond_mat_vec_left_singular` (`ErrataCounterexamples.lean`) takes $A = \begin{bmatrix}0 & 2\\ 1 & 0\end{bmatrix}$ over any `RCLike` field (`U = 1`, `σ = ![2, 1]`, `V = !![0, 1; 1, 0]`) and $x = u_1 = e_1$ ($d = (1, 0)$), giving `linearIntrinsicCondMatVec A x = 2` while the left-singular formula yields `1`.
- **Repaired formulation**: `cor_cond_mat_vec` in `SVDConditioning.lean` states the identity using the right singular vector expansion `svdVec V i`.

### 3. Exponent Sign in the Geometric-Sum Denominator of Example 3

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), Example 3, line 655.
- **Compiled statement**: Evaluates $\frac{1}{n}\sum_{j=0}^{n-1} 10^{-2\alpha j/(n-1)}$ as $\frac{1}{n}\frac{1 - 10^{-2\alpha n/(n-1)}}{1 - 10^{2\alpha/(n-1)}}$.
- **Discrepancy**: The geometric ratio is $10^{-2\alpha/(n-1)} < 1$ (for $\alpha > 0$, $n \ge 2$), so the denominator must be $1 - 10^{-2\alpha/(n-1)}$ rather than $1 - 10^{2\alpha/(n-1)} < 0$.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_exa_random_denominator_sign` (`ErrataCounterexamples.lean`) shows for $n = 2$, $\alpha = 1$ that the sum equals $101/200 > 0$ (matching `randsvdSigma 2 1 1`), whereas the printed quotient with $1 - 10^{2\alpha/(n-1)}$ is strictly negative.
- **Repaired formulation**: `randsvd_geom_sum_r_one` and `randsvd_condRhs_r_one_eq` in `RandsvdBasic.lean` use the negative-exponent denominator $1 - 10^{-2\alpha/(n-1)}$.

### 4. Missing Neumann Convergence Condition in Lemma 1

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), Lemma 1 and Equation (10), lines 703–709.
- **Compiled statement**: Claims unconditionally for $(A + \delta A)(x + \Delta x) = b + \delta b$ that $A(x + \Delta x) = b + \sum_{i=0}^\infty (-\delta A A^{-1})^i(\delta b - \delta A x)$.
- **Discrepancy**: Invertibility of $A$ and $A + \delta A$ alone does not ensure convergence of the Neumann series $\sum_{i=0}^\infty (-\delta A A^{-1})^i(\delta b - \delta A x)$.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_lem_total_perturb_divergent` (`ErrataCounterexamples.lean`) sets $A = \delta A = 1$ on `Fin 1`, $x = b = [1]$, $\delta b = 0$, and $\Delta x = -(1/2)x$: both $A$ and $A + \delta A$ are units and $(A + \delta A)(x + \Delta x) = b + \delta b$, yet the series terms have constant norm $1$ and are not summable (and the identity fails).
- **Repaired formulation**: `totalPerturb_neumann`, `totalPerturb_neumann_of_l2_opNorm_inv_mul_lt_one`, and `totalPerturb_neumann_of_l2CondNumber_lt_one` in `PollutionNeumann.lean` include the convergence condition `‖δA * A⁻¹‖ < 1` (or `‖A⁻¹‖ * ‖δA‖ < 1` / `κ(A) * ‖δA‖ / ‖A‖ < 1`).

### 5. Subspace Projector and Exponent Discrepancies in Definitions 7 and 8

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), Definition 7 (lines 914, 917) and Definition 8 (line 931).
- **Compiled statements**:
  1. Line 917 requires $q_{i+1} \in P_i^\perp \mathcal{K}_i(A, v)$ for $i \ge 1$ (with $P_i^\perp = I - Q_{i-1}Q_{i-1}^H$ projecting orthogonally away from $\operatorname{span}\{q_0, \dots, q_{i-1}\} = \mathcal{K}_i(A, v)$).
  2. Line 914 writes $\mathcal{K}_k(A, v) = \langle q_0, A q_0, \dots, A^{k-1} q_{k-1}\rangle$, and line 931 writes $\mathcal{K}_k(A M^{-1}, v) = \langle q_0, A M^{-1} q_0, \dots, (A M^{-1})^k q_{k-1}\rangle$.
- **Discrepancy**:
  1. When $\mathcal{K}_i(A, v) = \operatorname{span}\{q_0, \dots, q_{i-1}\}$, $P_i^\perp \mathcal{K}_i(A, v) = \{0\}$, so no unit vector $q_i$ can lie in $P_i^\perp \mathcal{K}_i(A, v)$; Arnoldi instead projects a vector from $\mathcal{K}_{i+1}(A, v)$ (so $q_i \in P_i^\perp \mathcal{K}_{i+1}(A, v)$ for $1 \le i < k$).
  2. For $k \ge 2$, the power terms $A^{k-1} q_{k-1}$ and $(A M^{-1})^k q_{k-1}$ generally lie outside $\mathcal{K}_k$.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_def_arnoldi_krylov_and_primal_dual` (`ErrataCounterexamples.lean`) exhibits a `Fin 2` Arnoldi sequence with $P_1^\perp \mathcal{K}_1(A_2, v_2) = \bot$ and $q_2(1) \notin \bot$, and a `Fin 4` cyclic shift $A_4$ with $M_4 = I$ where $q_4$ generates a $2$-step Arnoldi sequence yet neither $(A_4 M_4^{-1})^1 q_4(1)$ nor $(A_4 M_4^{-1})^2 q_4(1)$ belongs to $\mathcal{K}_2(A_4 M_4^{-1}, v_4)$.
- **Repaired formulation**: `IsArnoldiGeneratingSeq` (`Defs.lean`) requires $q_i \in P_i^\perp \mathcal{K}_{i+1}(A, v)$ for $1 \le i < k$, `arnoldiKrylovSubspace k q` is $\operatorname{span}\{q_0, \dots, q_{k-1}\}$, and `RpGmresSubspaces.lean` proves equality with `Module.End.krylovSubspace` (`arnoldiKrylovSubspace_eq_krylovSubspace`, `dualKrylovSubspace_eq_krylovSubspace`).

### 6. Logarithm Sign in Theorem 5

- **Compiled location**: `fbsmr.tex` (`arXiv:2303.04251v1`), Theorem 5, lines 988 and 995.
- **Compiled statement**: States that $\|b - A x_k\|/\|b\|$ converges to $\varepsilon_w$ after $\log_C(\varepsilon_w) - \log_C(\|b\|/\|b - A x_0\|)$ restarts (writing $\log_C(\varepsilon_w \|b\| / \|b - A x_0\|) = \log_C(\varepsilon_w) - \log_C(\|b\| / \|b - A x_0\|)$ in the proof).
- **Discrepancy**: $\log_C(\varepsilon_w \cdot \|b\|/\|b - A x_0\|) = \log_C(\varepsilon_w) + \log_C(\|b\|/\|b - A x_0\|)$; subtracting the second term instead of adding it underestimates the restart count whenever $\|b - A x_0\| > \|b\|$.
- **Formal counterexample**: `Papers.arxiv_2303_04251.erratum_thm_restarted_rpgmres_logb_sign` (`ErrataCounterexamples.lean`) constructs a `Fin 2` sequence ($A = I$, $b = e_0$, $C = 1/2$, $\varepsilon_w = 1/4$, $\|r_0\| = 4$) satisfying all unitary-column, Petrov–Galerkin, quasi-minimization, contraction, and intrinsic well-conditioning hypotheses with $\log_C(\varepsilon_w) - \log_C(\|b\|/\|r_0\|) = 0 \le 0$ at $m = 0$, yet $\|r_0\|/\|b\| = 4 > \varepsilon_w$.
- **Repaired formulation**: `div_norm_linearResidual_le_of_logb_restarts`, `div_norm_sub_inv_le_mul_of_logb_restarts`, and `div_norm_sub_inv_le_of_quasiMinimizer_restarts` (`GivensQRAndRpGmres.lean`), as well as `fbsmrRelativeResidual_fbsmrIterate_le_of_logb_restarts` and `fbsmrRelativeResidual_rpgmresQmStep_le_of_logb_restarts` (`FbsmrConvergence.lean`), use $\log_C(\varepsilon_w) + \log_C(\|b\| / \|r_0\|)$.
