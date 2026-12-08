# RIP-based Performance Guarantee for Low Rank Matrix Recovery via $L_{*-F}$ Minimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Yan Li and Liping Zhang, *RIP-based Performance Guarantee for Low Rank Matrix Recovery via $L_{*-F}$ Minimization* (`arXiv:2308.03642v1`, 2023-08-07), verified completely with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Discrepancies identified when formalizing Yan Li and Liping Zhang, *RIP-based Performance Guarantee for Low Rank Matrix Recovery via $L_{*-F}$ Minimization* (`main.tex`, `arXiv:2308.03642v1`, 2023-08-07):

### 1. Missing Dimension Factor $\sqrt{\min(m, n) - r}$ in Section 2.2 Frobenius-Tail Displays

* **Location**: `main.tex` (`arXiv:2308.03642v1`), Section 2.2:
  - Theorem `\ref{rip_exact}` (line 1244): $\lVert \bm{X}^o - \hat{\bm{X}}^* \rVert_F \le \alpha \lVert \bm{X}^o - \bm{X}^o_r \rVert_F$.
  - $\delta_{4r}$ Corollary (line 1420): $\lVert \bm{X}^o - \hat{\bm{X}}^* \rVert_F \le \hat{\alpha} \lVert \bm{X}^o - \bm{X}^o_r \rVert_F$.
  - Noisy Constrained Theorem (line 1431): $\lVert \bm{X}^o - \bm{X}^{\mathrm{opt}} \rVert_F \le \alpha \lVert \bm{X}^o - \bm{X}^o_r \rVert_F + \bar{\alpha}\epsilon$.
* **Description**: The proofs in Section 2.2 (lines 1408 and 1485) derive $\lVert \hat{\bm{X}}^* - \bm{X}^o \rVert_F \le \alpha \lVert \bm{X}^o_{r_c} \rVert_*$ and $\lVert \bm{X}^{\mathrm{opt}} - \bm{X}^o \rVert_F \le \alpha \lVert \bm{X}^o_{r_c} \rVert_* + \bar{\alpha}\epsilon$, using the nuclear norm of the rank-$r$ approximation residual $\bm{X}^o_{r_c} = \bm{X}^o - \bm{X}^o_r$. For matrices of rank strictly greater than $r$, the nuclear norm exceeds the Frobenius norm up to a factor of $\sqrt{\min(m, n) - r}$ (since $\mathrm{rank}(\bm{X}^o - \bm{X}^o_r) \le \min(m, n) - r$). Replacing $\lVert \bm{X}^o - \bm{X}^o_r \rVert_*$ with $\lVert \bm{X}^o - \bm{X}^o_r \rVert_F$ without the factor $\sqrt{\min(m, n) - r}$ makes the printed upper bounds false when $\alpha < \sqrt{\min(m, n) - r}$ (and similarly for $\hat{\alpha}$). The low-rank exact/noise-only conclusions when $\mathrm{rank}(\bm{X}^o) \le r$ are unaffected because $\bm{X}^o - \bm{X}^o_r = 0$.
* **Counterexample**: In `Papers/arxiv_2308_03642/ErrataWitnesses.lean` (`exists_counterexample_ripExact_frobTail` and `exists_counterexample_cor4r_frobTail`), taking $m = n = 484$, $r = 8$, $k = 16$, the trace-centering orthogonal projection $A = \mathrm{traceZeroProjVec}\,484 : \mathbb{R}^{484 \times 484} \to \mathbb{R}^{484^2 - 1}$ (which has $\delta_s(A) = s / 484$, hence $\delta_{32} = 8/121$), $\bm{X}^o = \mathrm{diag}(2\ (\times 8), -1\ (\times 476))$, and $\bm{b} = A(\bm{X}^o) \ne 0$:
  - Every hypothesis of Theorem `\ref{rip_exact}` (and of the noisy theorem at $\epsilon = 0$) and the $\delta_{4r}$ Corollary holds with $\beta < 1/5$, $\alpha < 1$, $\delta_{32} < \text{threshold}$, and $\hat{\alpha} < 1$.
  - $\bm{X}^* = \bm{X}^o + I_{484} = \mathrm{diag}(3\ (\times 8), 0\ (\times 476))$ globally minimizes $L_{*-F}$ over $\{X \mid A(X) = b\}$ (verified via `isExactLStarFSol_counterexampleMatXStar`).
  - Yet $\lVert \bm{X}^o - \bm{X}^* \rVert_F = \lVert I_{484} \rVert_F = 22 > \sqrt{476} = \lVert \bm{X}^o - \bm{X}^o_8 \rVert_F > \alpha \lVert \bm{X}^o - \bm{X}^o_8 \rVert_F$, and similarly $> \hat{\alpha} \lVert \bm{X}^o - \bm{X}^o_8 \rVert_F$.
* **Amended Formalization**: `Papers/arxiv_2308_03642/ConstrainedRecovery.lean` proves both the sharp nuclear-norm tail bounds (`frobNorm_sub_le_of_isExactLStarFSol_nuclear`, `frobNorm_sub_le_of_isExactLStarFSol_four_mul_nuclear`, `frobNorm_sub_le_of_isNoisyLStarFSol_nuclear`) and the valid scaled Frobenius-norm tail bounds carrying $\sqrt{\min(m, n) - r}$ (`frobNorm_sub_le_of_isExactLStarFSol`, `frobNorm_sub_le_of_isExactLStarFSol_four_mul`, `frobNorm_sub_le_of_isNoisyLStarFSol`), while keeping the rank-$\le r$ exact recovery statements unchanged (`isUniqueExactLStarFSol_of_rank_le`, `isUniqueExactLStarFSol_of_rank_le_four_mul`, `frobNorm_sub_le_of_isNoisyLStarFSol_of_rank_le`).

### 2. Uncoupled Column-Set Wording in Simultaneous Ordered SVD Definition

* **Location**: `main.tex` (`arXiv:2308.03642v1`), Section 1.2 (line 904), propagated to Section 2.1 (lines 1012–1074).
* **Description**: Line 904 defines "simultaneous ordered SVD" by requiring ordered SVDs $\bm{X} = \bm{U}_X \mathcal{D}(\sigma(\bm{X})) \bm{V}_X^\top$ and $\bm{Y} = \bm{U}_Y \mathcal{D}(\sigma(\bm{Y})) \bm{V}_Y^\top$ whose left and right orthogonal column sets agree separately ($\{(\bm{U}_X)_i\} = \{(\bm{U}_Y)_i\}$ and $\{(\bm{V}_X)_j\} = \{(\bm{V}_Y)_j\}$), and immediately asserts that this implies $\bm{Y} = \bm{U}_X \mathcal{D}(\bm{\pi}(\sigma(\bm{Y}))) \bm{V}_X^\top$ for some permutation $\bm{\pi}$ of singular values. When $\bm{U}_Y$ and $\bm{V}_Y$ permute columns independently (or reverse indices relative to each other), $\bm{U}_X^\top \bm{Y} \bm{V}_X$ need not be diagonal, breaking the simultaneous-diagonalization reduction used throughout Section 2.1 (`\label{pd_gl}`, and the locally sparse neighborhood and recovery results).
* **Counterexample**: In `Papers/arxiv_2308_03642/ErrataWitnesses.lean` (`colSetSimultaneousSVD_disproof`), on $2 \times 2$ real matrices with $\bm{X} = E_{00}$, $\bm{Y} = E_{01}$, $A(M) = (M_{00} + M_{01}, M_{10}, M_{11})$, and $\bm{b} = (1, 0, 0) \ne 0$:
  - Both $\bm{X}$ and $\bm{Y}$ admit full SVDs with $\bm{U}_X = \bm{U}_Y = I_2$, $\bm{V}_X = I_2$, and $\bm{V}_Y = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$, so their column sets coincide (`HaveColSetSimultaneousSVD colSetMatX colSetMatY`), yet $\bm{Y} \ne I_2 \mathcal{D}(\sigma(\bm{Y}) \circ \pi) I_2^\top$ for every permutation $\pi$ of $\{0, 1\}$.
* **Amended Formalization**: `Papers/arxiv_2308_03642/SimultaneousSVD.lean` formalizes both the coupled simultaneous ordered SVD predicate `HaveSimultaneousOrderedSVD` ($\exists U \in O(m), V \in O(n), \pi, X = U \mathcal{D}(\sigma(X)) V^\top \wedge Y = U \mathcal{D}(\sigma(Y) \circ \pi) V^\top$, used in `locallySparseSet` $\mathcal{F}_L$) and the literal column-set predicate `HaveColSetSimultaneousSVD`, proving `HaveSimultaneousOrderedSVD.haveColSetSimultaneousSVD` for the valid forward implication.

## Source & Attribution

* **Title**: RIP-based Performance Guarantee for Low Rank Matrix Recovery via $L_{*-F}$ Minimization
* **Authors**: Yan Li and Liping Zhang
* **Copyright**: Copyright © 2023 Yan Li and Liping Zhang (retained under the Creative Commons license below)
* **Source**: [arXiv:2308.03642v1](https://arxiv.org/abs/2308.03642) (`arXiv:2308.03642v1`, submitted 2023-08-07)
* **Source Paper License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), legalcode: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
* **Disclaimer of Warranties**: Provided on an "as is" basis without warranties or representations of any kind (CC BY 4.0 Section 5).
* **Modifications / Adaptation Notice**: This Lean 4 formalization, and `README.md` are an AI-generated adaptation translated and formalized from `main.tex` (`arXiv:2308.03642v1`). No endorsement by or affiliation with the original authors or licensor is implied.

## Scope

This formalization covers all compiled definitions, lemmas, theorems, and corollaries in Sections 1–3 of `main.tex` (`\begin{document}` to `\end{document}`, excluding `%`-commented draft blocks). Every theorem is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical matrix nuclear norms, Frobenius norms, singular value decompositions, and rank-restricted isometry constants; no extra axioms or unproved external pillars are used. Discrepancies resolved during formalization—specifically the missing $\sqrt{\min(m, n) - r}$ factor in Section 2.2 Frobenius-tail displays and the coupled permutation requirement for simultaneous ordered SVDs—are documented with machine-checked counterexamples and sharp amended bounds in `## Formalization Notes`.

## Module & Section Mapping

| Module | Paper Section(s) | Key Formalized Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_03642/Defs.lean`](Papers/arxiv_2308_03642/Defs.lean) | Sec. 1, 1.2 | `lStarF`, `feasibleSet`, `IsMinRankSol`, `IsExactLStarFSol`, `IsNoisyLStarFSol`, `IsRegLStarFSol`, `rectDiag`, `singularValuesVec`, `svdRankTrunc`, `IsBestRankApprox`, `topKSupport`, `vecIsometryConstant` |
| [`Papers/arxiv_2308_03642/SimultaneousSVD.lean`](Papers/arxiv_2308_03642/SimultaneousSVD.lean) | Sec. 1.2, 2.1 | `HaveSimultaneousOrderedSVD`, `HaveColSetSimultaneousSVD`, `locallySparseSet` ($\mathcal{F}_L$), strict descent into $\mathcal{F}_L$, optimality inclusions, `isUniqueExactLStarFSol_of_isUniqueMinRankSol` |
| [`Papers/arxiv_2308_03642/ConstrainedRecovery.lean`](Papers/arxiv_2308_03642/ConstrainedRecovery.lean) | Sec. 2.2 | Gap bounds, Candès–Plan polarization, minimax rank split, constrained noiseless, $\delta_{4r}$, and noisy recovery bounds (nuclear-norm and scaled Frobenius-norm forms, plus exact rank-$\le r$ recovery) |
| [`Papers/arxiv_2308_03642/UnconstrainedConvergence.lean`](Papers/arxiv_2308_03642/UnconstrainedConvergence.lean) | Sec. 3.1 | SVD split coercivity, existence of regularized minimizers under $\delta_1 < 1$, boundedness, cluster-point existence, and convergence to exact constrained minimizers as $\lambda_k \to 0^+$ |
| [`Papers/arxiv_2308_03642/RegularizedRecovery.lean`](Papers/arxiv_2308_03642/RegularizedRecovery.lean) | Sec. 3.2 | Polytope sparse representations, power-sum majorization, restricted $\ell_2$ bound, residual & tail $\ell_1$ bounds, main regularized error estimate under $\delta_{tk} < \sqrt{(t-1)/(t+\theta_k^2-1)}$ |
| [`Papers/arxiv_2308_03642/ErrataWitnesses.lean`](Papers/arxiv_2308_03642/ErrataWitnesses.lean) | Formalization notes & Benchmarks | $484 \times 484$ counterexamples for unscaled Frobenius-tail displays (`\label{rip_exact}`, $\delta_{4r}$ corollary, noisy theorem), $2 \times 2$ counterexample for column-set simultaneous SVD wording, and concrete recovery witnesses |
| [`Papers/arxiv_2308_03642/`](Papers/arxiv_2308_03642/) | Umbrella | Re-exports all modules for the paper |

Additional reusable mathematical infrastructure developed alongside this formalization lives in [`PaperLib/Analysis/Convex/SparsePolytope.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Convex/SparsePolytope.lean) and [`PaperLib/Analysis/Matrix/RankRIP.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/RankRIP.lean).
