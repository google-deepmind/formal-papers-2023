# Tight Convergence Rate in Subgradient Norm of the Proximal Point Algorithm

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Guoyong Gu and Junfeng Yang, *Tight Convergence Rate in Subgradient Norm of
the Proximal Point Algorithm* (`arXiv:2301.03175v1`).

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` of
Guoyong Gu and Junfeng Yang, *Tight Convergence Rate in Subgradient Norm of the Proximal Point
Algorithm*, `arXiv:2301.03175v1`.

1. **Missing metric factor $B$ in the introductory restatement of Conjecture 1.2 (`main.tex`,
   Section 1.1, , line 198)**:
   - **Compiled source text (`arXiv:2301.03175v1`)**: Under a general symmetric positive-definite
     matrix $B$ of order $n$ and the weighted initial-distance hypothesis $\|x_0 - x_*\|_B \le R$,
     Conjecture 1.2 asserts the dual-norm subgradient bound
     $\|g_N\|_{B^{-1}} \le R / \sum_{i=1}^N \alpha_i$ and concludes on line 198:
     *"In particular, the choice $g_N = \frac{x_{N-1} - x_N}{\alpha_N}$ is a subgradient satisfying
     the inequality."*
   - **Note**: In Taylor, Hendrickx, and Glineur (*SIAM J. Optim.*, 27(3):1283–1313, 2017,
     Conjecture 4.2), the conjecture is stated for the unweighted Euclidean norm ($B = I$). Under a
     general positive-definite metric $B \neq I$, Fermat's optimality condition gives
     $g_N = \alpha_N^{-1} B(x_{N-1} - x_N) \in \partial f(x_N)$, as the paper itself writes both in
     Equation (1.4) (, line 152) and in Corollary 4.2 (`main.tex`, line 752).
     Without the matrix factor $B$, the unweighted vector $(x_{N-1} - x_N) / \alpha_N$ need neither
     belong to $\partial f(x_N)$ nor satisfy $\|(x_{N-1} - x_N) / \alpha_N\|_{B^{-1}} \le R /
     \sum_{i=1}^N \alpha_i$.
   - **Counterexample & amended theorem**: On $\mathbb{R}^2$ with $B = \mathrm{diag}(1/4, 1)$,
     $f(x) = \frac{1}{2}\|x\|^2 \in \mathcal{F}_{0,\infty}(\mathbb{R}^2)$, $x_* = 0$,
     $x_0 = (-2, 0)$, $R = 1$, $N = 1$, and $\alpha_1 = 1$, all standing and local hypotheses of
     Conjecture 1.2 hold, yet $(x_0 - x_1) / \alpha_1 = (-8/5, 0) \notin \{(-2/5, 0)\} =
     \partial f(x_1)$ and $\|(x_0 - x_1) / \alpha_1\|_{B^{-1}} = 16/5 > 1 = R / \alpha_1$
     (`Papers.arxiv_2301_03175.conjecture_unweighted_subgradient_counterexample` in
     `Papers/arxiv_2301_03175/SubgradientRate.lean`). The intended $B$-weighted statement matching
     Corollary 4.2 (`main.tex`, line 752) is proved in
     `Papers.arxiv_2301_03175.ppa_weighted_subgradient_mem_and_norm_le` and
     `Papers.arxiv_2301_03175.exists_weighted_subgradient_norm_le_ppa`.

2. **Unbound index $k$ in place of separator $s$ in Case (ii) of the sum-of-squares reformulation
   (`main.tex`, Section 4, line 659)**:
   - **Compiled source text (`arXiv:2301.03175v1`)**: In the Case (ii) ($2 \le s \le N - 1$)
     decomposition of $A_3$ on lines 655–661, the fourth displayed summand reads
     $$
     \frac{(\alpha_{1:s} - \alpha_{s+1:N})(\alpha_{s:N} - \alpha_{1:s-1})}
       {\alpha_{1:N}\alpha_s\alpha_{s+1}^2(\alpha_s\alpha_{1:N} + 2\alpha_{1:s-1}\alpha_{s+1:N})}
       \Bigl\|\alpha_{k+2:N} x_k - \alpha_{k+1:N} x_{k+1}\Bigr\|^2,
     $$
     with an unbound index $k$ in place of the separator $s$ (compare Case (i) at $s = 1$ on line
     651, which writes $\|\alpha_{3:N} x_1 - \alpha_{2:N} x_2\|^2$).
   - **Counterexample & amended identity**: Along the PPA trajectory for $f(x) = \frac{1}{2}\|x\|^2$
     on $\mathbb{R}^1$ with $N = 3$, $\alpha_1 = 2$, $\alpha_2 = 2$, $\alpha_3 = 3$ (so $s = 2$ lies
     in $2 \le s \le N - 1$), and $x_0 = 1$, evaluating that fourth term at $k = 1 \neq s$ makes the
     displayed sum strictly unequal to $A_3$
     (`Papers.arxiv_2301_03175.lagrangianA3_sos_mid_wrong_index_counterexample` in
     `Papers/arxiv_2301_03175/SubgradientRate.lean`). Replacing $k$ by
     $s = \mathrm{separator}(\alpha, N)$ yields an exact algebraic identity over every real inner
     product space, proved in `Papers.arxiv_2301_03175.lagrangianA3_eq_sos_sep_mid`
     (`Papers/arxiv_2301_03175/SumOfSquares.lean`).

## Source & Attribution

- **Title**: Tight Convergence Rate in Subgradient Norm of the Proximal Point Algorithm
- **Authors**: Guoyong Gu and Junfeng Yang (Department of Mathematics, Nanjing University)
- **Copyright**: Copyright © 2023 Guoyong Gu and Junfeng Yang, retained under the Creative Commons
  Attribution 4.0 International license.
- **Source**: [https://arxiv.org/abs/2301.03175](https://arxiv.org/abs/2301.03175) (formalized
  version: `arXiv:2301.03175v1`, submitted 2023-01-09)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The source work is licensed "as-is" and without warranties of any
  kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of
  `CC BY 4.0` (`https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2301_03175/`,
  `Papers/arxiv_2301_03175/`, and the accompanying `README.md` files constitute
  an AI-generated formalization adapted from `arXiv:2301.03175v1`, translating the paper's
  definitions, statements, performance-estimation reformulations, analytical dual multipliers, and
  proofs into machine-checked Lean 4. No endorsement by, or affiliation with, the original authors
  or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, theorems, corollaries, convex-interpolation and
semidefinite-programming (SDP) reformulations, analytical Lagrange multipliers, sum-of-squares
identities, and one-dimensional and multi-dimensional tightness examples in `arXiv:2301.03175v1`.
All paper declarations live inside `namespace Papers.arxiv_2301_03175` and build directly on the
canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers `EuclideanSpace ℝ (Fin n)`,
`Matrix.weightedInner`, `Matrix.weightedNorm`, `Optimization.ProxMoreau.IsClosedProperConvex`,
`TauCeti.subdifferential`, and `TauCeti.variableMetricProx`.

Subsection 2.2 of the paper briefly describes numerical floating-point experiments in SeDuMi for
$N = 20$ random step sizes that motivated the analytical multiplier construction; while raw
floating-point solver logs are prose motivation rather than formal statements, the exact primal SDP
upper bound and rank-one attainment illustrated by Subsection 2.2 are formalized analytically in
`Papers/arxiv_2301_03175/PerformanceEstimation.lean`
(`Papers.arxiv_2301_03175.isGramSDPFeasible_bound`,
`Papers.arxiv_2301_03175.exists_isGramSDPFeasible_rank_le_one_eq`, and
`Papers.arxiv_2301_03175.isGreatest_gramSDPObjective`).

For an unconstrained minimization problem $\min_{x \in \mathbb{R}^n} f(x)$ over a closed, proper,
convex extended-real function $f \in \mathcal{F}_{0,\infty}(\mathbb{R}^n)$ equipped with the
weighted Euclidean norm $\|x\|_B = \sqrt{\langle B x, x \rangle}$ and dual norm
$\|u\|_{B^{-1}} = \sqrt{\langle u, B^{-1} u \rangle}$ induced by a symmetric positive-definite
matrix $B \in M_n(\mathbb{R})$, the proximal point algorithm (PPA) generates iterates
$$
x_i = \mathrm{prox}_{\alpha_i f}(x_{i-1})
  = \arg\min_{y \in \mathbb{R}^n}
    \Bigl\{ \alpha_i f(y) + \frac{1}{2} \|y - x_{i-1}\|_B^2 \Bigr\}, \qquad 1 \le i \le N,
$$
for positive step sizes $\alpha_1, \dots, \alpha_N > 0$. Resolving Conjecture 4.2 of Taylor,
Hendrickx, and Glineur (*SIAM J. Optim.*, 27(3):1283–1313, 2017), the paper proves that whenever
$x_* \in \arg\min f$ and $\|x_0 - x_*\|_B \le R$, the residual subgradient
$g_N = \alpha_N^{-1} B(x_{N-1} - x_N) \in \partial f(x_N)$ satisfies the tight rate
$$
\|g_N\|_{B^{-1}} \le \frac{R}{\sum_{i=1}^N \alpha_i},
$$
and that equality is attained already in dimension one by the $\ell_1$-shaped objective
$f(x) = \sqrt{B} R |x| / \sum_{i=1}^N \alpha_i$ started at $x_0 = -R / \sqrt{B}$.

## Section-to-Module Mapping

| Paper section (`arXiv:2301.03175v1`) | Lean module | Key formalized declarations (`Papers.arxiv_2301_03175.*`) |
|:--- |:--- |:--- |
| Section 1 | `Papers/arxiv_2301_03175/ProximalPoint.lean` | `weightedInner_eq_inner_toEuclideanLin_left`, `weightedNorm_inv_toEuclideanLin`, `isGreatest_inner_eq_weightedNorm_inv`, `posDef_sqrt`, `shiftAtMin`, `scaledWeightedProx`, `ppaIter`, `IsPPASeq`, `ppa_subgradient_mem` |
| Section 1.1 (Güler's bound, ) | `Papers/arxiv_2301_03175/FunctionValueRate.lean` | `IsPPASeq.toReal_sub_toReal_le`, `ppa_function_value_sub_le`, `ppa_function_value_sub_le_guler`, `ppaIter_function_value_sub_eq_fin_one` |
| Section 2.1 ($\mathcal{F}_{0,\infty}$ convex interpolation) | `Papers/arxiv_2301_03175/ConvexInterpolation.lean` | `zeroAugmentedPts`, `IsConvexInterpolable`, `isConvexInterpolable_iff_subgradient_ineq`, `isConvexInterpolable_zero_cons_iff` |
| Section 2.1, Section 3.1, Section 4 (, , Gram SDP, primal optimal $(P, F)$, ) | `Papers/arxiv_2301_03175/PerformanceEstimation.lean` | `IsPEPFeasible`, `IsQuadPEPFeasible`, `isQuadPEPFeasible_of_isPEPFeasible`, `exists_isPEPFeasible_of_isQuadPEPFeasible`, `IsGramSDPFeasible`, `exists_isQuadPEPFeasible_iff_exists_isGramSDPFeasible_rank_le`, `isGreatest_gramSDPObjective`, `primalOptX`, `primalOptF`, `IsGenQuadPEPFeasible`, `isGenQuadPEPFeasible_inv_sqrt_iff` |
| Section 3.2 & Section 4 Lagrangian reduction | `Papers/arxiv_2301_03175/LagrangeMultipliers.lean` | `stepSum`, `IsSeparator`, `separator`, `existsUnique_isSeparator`, `multInit`–`multFinal`, `lagrangian_rhs_eq_inv_sq_sub_lagrangianA3`, `norm_sub_div_sq_le_inv_stepSum_sq_sub_lagrangianA3` |
| Section 4 SOS certificate (Cases (i)–(iii), unit-radius bound) | `Papers/arxiv_2301_03175/SumOfSquares.lean` | `lagrangianA3_eq_norm_sq_one`, `lagrangianA3_eq_sos_sep_one`, `lagrangianA3_eq_sos_sep_mid`, `lagrangianA3_eq_sos_sep_last`, `lagrangianA3_nonneg`, `unit_radius_subgradient_norm_le`, `exists_unit_radius_subgradient_norm_eq_of_norm_eq_one` |
| Section 1.1 & Section 4 main bounds (, , , $B$-weighted corollary) | `Papers/arxiv_2301_03175/SubgradientRate.lean` | `subgradient_norm_le_div_stepSum`, `ppa_subgradient_mem_and_norm_le`, `exists_subgradient_norm_le_ppa`, `ppa_weighted_subgradient_mem_and_norm_le`, `exists_weighted_subgradient_norm_le_ppa`, `ppaIter_weighted_subgradient_norm_eq_fin_one`, `exists_ppaIter_weighted_subgradient_norm_eq`, `exists_fin_two_nondiag_ppa_witness` |
| Umbrella export | `Papers/arxiv_2301_03175/` | Publicly re-exports all seven modules above |

See `## Formalization Notes` for formalization notes on two minor typographical
discrepancies in `arXiv:2301.03175v1`.
