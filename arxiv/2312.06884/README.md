# Formalization of *"An $LDL^T$ Trust-Region Quasi-Newton Method"* (`arXiv:2312.06884v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, derivations, complexity bounds, and convergence results of Johannes J. Brust and Philip E. Gill, *"An $LDL^T$ Trust-Region Quasi-Newton Method"*, `arXiv:2312.06884v1` (2023-12-11).

All declarations live in `namespace Papers.arxiv_2312_06884` and depend only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms or unproved conjecture hypotheses.

## Scope & Mathematical Coverage

- **Section 2.1 (Rank-one $LDL^T$ updates)**: Augmented $(n+1)\times(n+1)$ block identity, Givens-rotation sweep eliminating the rank-one column while preserving symmetry (`GivensElimination.lean`), and Gill–Golub–Murray–Saunders Algorithm C1 (`ldltRankOneUpdateC1`, `ldltRankOneUpdateC1_spec` in `RankOneUpdate.lean`).
- **Section 2.2 & Algorithm 1 (Moré–Sorensen trust-region subproblem)**: Global minimality characterization on the closed $\ell_2$ trust-region ball via `Optimization.IsTrBallKKT` and positive semidefiniteness of $B + \sigma^+ I$, uniqueness when $B + \sigma^+ I \succ 0$, Cauchy predicted decrease bound, secular function $\varphi(\sigma) = 1/\Delta - 1/\|s(\sigma)\|_2$ (`msSecular`), and Algorithm 1 Newton step equivalence (`MoreSorensen.lean`).
- **Section 2.3, Algorithm 2 & Appendix A (Modified shift $L(D + \sigma^+ E)L^T$)**: Shifted congruence $L D L^T + \sigma I = L(D + \sigma T^T T)L^T$, diagonal Gram approximation $E = \mathrm{diag}(T^T T)$ with $\|E\|_2 \le \|T^T T\|_2$, closed-form diagonalized solves for $s^+(\sigma)$ and $q^+(\sigma)$, exact secular derivative $\phi'(\sigma)$ for $\phi(\sigma) = 1/\|s^+(\sigma)\|_2 - 1/\Delta_k$ and Algorithm 2 Newton step, and existence of modified-shift KKT pairs `(s⁺, σ⁺)` for general (possibly indefinite) $D$ (`ModifiedShift.lean`).
- **Sections 2.4–2.6, 3.1, 5 & Algorithm 3 (Phase 2 preconditioned CG, shift backtracking, complexity & performance profiles)**: Algebraic equivalence between $(B + \sigma I)s = -g$ and the $T^T$-preconditioned system $(D + \sigma T^T T)v = -T^T g$, finite $n$-step termination and Chebyshev / $\ell_2$-condition-number energy-norm error bounds via `Matrix.cgIterate`, strict descent and negative model value of CG iterates, geometric shift backtracking (`backtrackShift`, Algorithm 3) with convergence $\lim_{i \to \infty} s(\gamma^i \sigma_0) = s(0)$, quadratic $O(n^2)$ multiplication counts for Algorithms 2–4, and extended performance profiles (`PhaseTwoCG.lean`).
- **Sections 2.6, 3.2, 4 & Appendix B (Inverse $LDL^T$/$TGT^T$ factorization, two-stage inverse BFGS, inverse SR1, and Strong Wolfe initialization)**: Inverse relation $(L D L^T)^{-1} = T G T^T$ ($L^T T = I$, $G = D^{-1}$), two-stage rank-one representation of inverse BFGS (`Optimization.bfgsInvUpdate`) with stage-wise positive definiteness, upper-triangular $TGT^T$ rank-one updates (`tgtRankOneUpdate_spec`), inverse SR1 secant identity (`Optimization.sr1Update`, `Optimization.sr1Update_mulVec`), spectral norm vs. inverse quadratic form equivalence, and positive curvature $y_0^T s_0 > 0$ under Strong Wolfe initialization (`InverseBFGS.lean`).
- **Sections 3, 3.2 & Algorithm 4 (`LDLtr` outer iteration and global first-order convergence)**: Safeguarded two-stage $TGT^T$ updates (`safeTgtBfgsUpdate_spec`) preserving `Matrix.IsUpperUnitriangular`, clamped initial scale $\phi$, adaptive $\gamma$ updates (`gammaUpdate`), `LDLtr` outer step and iterate invariants (`ldlTrStep`, `ldlTrIter`, `hasPosFactors_ldlTrIter`), generalized trust-region stationarity convergence (`tendsto_liminf_grad_zero_of_trustRegion` in `TrustRegionConvergence.lean`), diagonal conditioning $(1/M_2) e_i \le d_i \le M_1 e_i$ and modified-shift Cauchy bounds (`ModifiedShiftBounds.lean`), and end-to-end global convergence $\liminf_{k \to \infty} \|\nabla f(x_k)\|_2 = 0$ (under $c_1 < c_5$ and $c_2 < 1$; see `## Formalization Notes` below) in both the small-dimension regime ($n \le n_{\max}$) and the unrestricted-dimension regime ($\forall n \in \mathbb{N}$) (`Algorithm4.lean`, `Algorithm4Examples.lean`, `GlobalConvergence.lean`).
- **Empirical benchmark tables and plots (Section 5)**: The mathematical definitions and properties of the extended performance profile metric (`extPerfRatio`, `extPerfProfile`, `monotone_extPerfProfile`, `exists_extPerfProfile_eq_one`) are formalized in `PhaseTwoCG.lean`; empirical CUTEst solver runtime tables and figure plots in Section 5 are experimental measurements rather than mathematical theorems.

## Module Map

| File | Main Contents |
| :--- | :--- |
| `Papers/arxiv_2312_06884/` | Umbrella module exporting all eleven submodules |
| `Papers/arxiv_2312_06884/GivensElimination.lean` | Augmented block identity and Givens rank-one $LDL^T$ elimination (Sec. 2.1) |
| `Papers/arxiv_2312_06884/RankOneUpdate.lean` | Algorithm C1 $LDL^T$ update and upper-triangular $TGT^T$ rank-one update (Secs. 2.1, 2.6, 3) |
| `Papers/arxiv_2312_06884/MoreSorensen.lean` | Trust-region KKT characterization, Cauchy bound, and Algorithm 1 Newton step (Sec. 2.2) |
| `Papers/arxiv_2312_06884/PhaseTwoCG.lean` | Preconditioned CG, Algorithm 3 shift backtracking, $O(n^2)$ counts, performance profiles (Secs. 2.4–2.6, 3.1, 5) |
| `Papers/arxiv_2312_06884/ModifiedShift.lean` | Diagonal Gram bound, Algorithm 2 secular Newton step, indefinite-$d$ `IsModShiftKKT` existence (Sec. 2.3, App. A) |
| `Papers/arxiv_2312_06884/InverseBFGS.lean` | Two-stage $LDL^T$/$TGT^T$ inverse BFGS, inverse SR1, norm duality, and Strong Wolfe initialization (Secs. 2.6, 3.2, 4, App. B) |
| `Papers/arxiv_2312_06884/Algorithm4.lean` | `LDLtr` thresholds, iterate invariants, Phase 1/2 dispatch, outer iteration (Secs. 3, 4, Alg. 4) |
| `Papers/arxiv_2312_06884/Algorithm4Examples.lean` | Algorithm 4 ratio and threshold counterexamples, `stdThresholds`, concrete `Fin 2` outer-step executions (Sec. 3, Alg. 4) |
| `Papers/arxiv_2312_06884/ModifiedShiftBounds.lean` | Diagonal factor conditioning and modified-shift / Phase 2 Cauchy bounds (Sec. 3.2) |
| `Papers/arxiv_2312_06884/TrustRegionConvergence.lean` | Taylor/model bounds, generalized trust-region convergence, shifted SPD solve bounds (Sec. 3.2) |
| `Papers/arxiv_2312_06884/GlobalConvergence.lean` | End-to-end global first-order convergence of `ldlTrIter` in small- and unrestricted-dimension regimes (Sec. 3.2) |

## Formalization Notes

All items below record formulas or conditions in `arXiv:2312.06884v1` (`article.tex`) for which explicit counterexamples and sharp repairs are formalized in `namespace Papers.arxiv_2312_06884` under standard Lean axioms:

1. **Givens rotation row index in rank-one $LDL^T$ elimination** (`article.tex:175`, Section 2.1):
   - *Source text (`arXiv:2312.06884v1`)*: Defines $Q_k^{(j)}(j,j) = Q_k^{(j)}(n+1,n+1) = \bar{L}_k^{(j)}(j,j) / \sqrt{(\bar{L}_k^{(j)}(j,j))^2 + (\bar{L}_k^{(j)}(j,n+1))^2}$ (`article.tex:167`), but defines $Q_k^{(j)}(j, n+1) = -Q_k^{(j)}(n+1, j)$ using the final row $\bar{L}_k^{(j)}(n, n+1)$ instead of row $j$'s entry $\bar{L}_k^{(j)}(j, n+1)$ (`article.tex:175`). When $\bar{L}_k^{(j)}(j, n+1) \ne \bar{L}_k^{(j)}(n, n+1)$, the resulting matrix $Q_k^{(j)}$ fails both orthogonality $Q_k^{(j)} (Q_k^{(j)})^T = I$ and column-$(n+1)$ elimination (`Papers.arxiv_2312_06884.givens_paper_row_index_not_orthogonal` in `GivensElimination.lean`).
   - *Formalized repair*: `rankOneGivens` and `givens_rankOne_factorization` (`GivensElimination.lean`) use $\bar{L}_k^{(j)}(j, n+1)$ in both the cosine and sine entries.

2. **Non-diagonality of the intermediate rotated middle block** (`article.tex:142`, `article.tex:200-213`, Section 2.1):
   - *Source text (`arXiv:2312.06884v1`)*: Section 1.2 (`article.tex:142`) reserves $D_k$ for diagonal matrices, yet (`article.tex:200-213`) writes $\bar{D}_k^{(n+1)} = Q_k^T \mathrm{diag}(D_k, \alpha_k) Q_k$ directly with leading $n \times n$ block $D_{k+1}$ as if unscaled right-acting Givens elimination already leaves the leading $n \times n$ block diagonal. In general, that leading $n \times n$ block has nonzero off-diagonal entries even for $L_k = I$ and $D_k \succ 0$ (`Papers.arxiv_2312_06884.not_isDiag_givens_rankOne_leadingBlock` in `GivensElimination.lean`), so a triangular scaling step (such as Algorithm C1 in `RankOneUpdate.lean`) is needed to restore $L_{k+1} D_{k+1} L_{k+1}^T$ with diagonal $D_{k+1}$.
   - *Formalized repair*: `givens_rankOne_factorization` (`GivensElimination.lean`) proves the exact factorization with symmetric middle block `givensUpdatedMiddle`, and `ldltRankOneUpdateC1_spec` (`RankOneUpdate.lean`) proves the diagonalized $L_{k+1} D_{k+1} L_{k+1}^T$ recurrence.

3. **Inverse SR1 rank-one update formula** (`article.tex:427`, Section 2.6, eq. (2.18) `\label{eq:sr1inv}`):
   - *Source text (`arXiv:2312.06884v1`)*: Equation (2.18) writes $H_{k+1} = H_k + \frac{1}{(y_k - H_k s_k)^T s_k}(y_k - H_k s_k)(y_k - H_k s_k)^T$, which is the direct-Hessian SR1 update with $H_k$ substituted for $B_k$ rather than the inverse-Hessian SR1 update, and therefore satisfies $M^+ s_k = y_k$ while failing the inverse secant equation $H_{k+1} y_k = s_k$ (`Papers.arxiv_2312_06884.sr1Inv_paper_formula_fails_inverse_secant_witness` in `InverseBFGS.lean`).
   - *Formalized repair*: Canonical `Optimization.sr1Update` (`PaperLib.Optimization.CubicRegularization.SR1`) applied to `(H, y, s)`, namely $H_k + \frac{1}{y_k^T (s_k - H_k y_k)}(s_k - H_k y_k)(s_k - H_k y_k)^T$, satisfies $H_{k+1} y_k = s_k$ whenever $y_k^T (s_k - H_k y_k) \ne 0$ (`Optimization.sr1Update_mulVec`).

4. **Sign of predicted model decrease in Algorithm 4 ratio $\rho_k$** (`article.tex:470`, Section 3, Algorithm 4):
   - *Source text (`arXiv:2312.06884v1`)*: Defines $T_k G_k T_k^T h_k = s_k$ (i.e., $h_k = B_k s_k$) and sets $\rho_k = \frac{f(x_k) - f(x_k + s_k)}{s_k^T g_k + \frac{1}{2} s_k^T h_k}$. Along any quadratic-model descent step, $s_k^T g_k + \frac{1}{2} s_k^T B_k s_k = -(m_k(0) - m_k(s_k)) < 0$, yielding $\rho_k = -1 < c_1$ on an exact unconstrained quadratic minimizer (`Papers.arxiv_2312_06884.alg4_paper_ratio_neg_on_exact_quadratic` in `Algorithm4Examples.lean`).
   - *Formalized repair*: `ldlTrRatio` (`Algorithm4.lean`) divides actual reduction $f(x_k) - f(x_k + s_k)$ by predicted reduction `trPredDec B_k g_k s_k` $= -(s_k^T g_k + \frac{1}{2} s_k^T B_k s_k)$.

5. **Trust-region threshold ordering $c_1 < c_5$ and $c_2 < 1$** (`article.tex:453`, `article.tex:571-575`, Section 3 Algorithm 4 & Section 3.2):
   - *Source text (`arXiv:2312.06884v1`)*: Algorithm 4 specifies $0 < c_1 \le c_2$ and $0 < c_5 \le c_6 \le c_2$ without requiring $c_1 < c_5$ or $c_2 < 1$. When $c_5 \le c_1$, an iterate with $c_5 \le \rho_k \le c_1$ rejects the trial step while leaving $\Delta_{k+1} = \Delta_k$ and factors unchanged, causing permanent stalling at a nonstationary point (`Papers.arxiv_2312_06884.alg4_stalling_at_nonstationary_iterate` in `Algorithm4Examples.lean`).
   - *Formalized repair*: `tendsto_liminf_grad_zero_of_trustRegion` (`TrustRegionConvergence.lean`), `tendsto_liminf_grad_zero_of_ldlTrIter_smallDim`, and `tendsto_liminf_grad_zero_of_ldlTrIter` (`GlobalConvergence.lean`) include $c_1 < c_5$ and $c_2 < 1$.

6. **Polynomial factoring in Algorithm 2 multiplication count** (`article.tex:555`, Section 3.1):
   - *Source text (`arXiv:2312.06884v1`)*: Rewrites $O\bigl(\frac{1}{2} n^2 + i_{\max}^{\mathrm{alg2}} \cdot (\frac{1}{2} n^2 + n^2)\bigr)$ as $O\bigl(\frac{1}{2}(3 + i_{\max}^{\mathrm{alg2}}) n^2\bigr)$, whereas the exact simplification is $\frac{1}{2}(1 + 3 i_{\max}^{\mathrm{alg2}}) n^2$ (`Papers.arxiv_2312_06884.alg2Mults_printed_factoring_ne` in `PhaseTwoCG.lean`); the asymptotic $O(n^2)$ conclusion remains valid (`alg4Mults_isBigO_sq`).
   - *Formalized repair*: `alg2Mults`, `alg2Mults_eq`, `alg4Mults_eq`, and `alg4Mults_isBigO_sq` (`PhaseTwoCG.lean`).

7. **Independence of direct and inverse Hessian norm bounds $\|B_k\|_2 \le \widehat{c}_1$ and $\|H_k\|_2 \le \widehat{c}_2$** (`article.tex:572-573`, Section 3.2):
   - *Source text (`arXiv:2312.06884v1`)*: States that $\|L_k D_k L_k^T\|_2 \le \widehat{c}_1$ ($\forall k$) is equivalent to $\|T_k G_k T_k^T\|_2 \le \widehat{c}_2$ ($\forall k$) (also alternating $\widetilde{c}_1, \widehat{c}_1$ and $\widehat{c}_2, \widetilde{c}_2$). Neither uniform upper norm bound implies the other along inverse-factorized symmetric positive definite sequences $B_k H_k = I$; rather, $\|B_k\|_2 \le M_1$ is equivalent to the uniform *lower* quadratic bound $(1/M_1)\|v\|_2^2 \le v^T H_k v$ (`opNorm_le_iff_inv_quad_ge`, `Papers.arxiv_2312_06884.not_bdd_inv_of_bdd_direct_witness`, and `Papers.arxiv_2312_06884.not_bdd_direct_of_bdd_inv_witness` in `InverseBFGS.lean`).
   - *Formalized repair*: `tendsto_liminf_grad_zero_of_ldlTrIter_smallDim` (`GlobalConvergence.lean`) proves convergence for $n \le n_{\max}$ under $\|B_k\|_2 \le M$ alone, and `tendsto_liminf_grad_zero_of_ldlTrIter` (`GlobalConvergence.lean`) proves convergence for arbitrary $n$ under both $\|B_k\|_2 \le M_1$ and $\|H_k\|_2 \le M_2$.

8. **Intermediate derivative expression for the modified secular function $\phi(\sigma)$** (`article.tex:1136`, Appendix A):
   - *Source text (`arXiv:2312.06884v1`)*: In the derivation of $\phi'(\sigma)$ for $\phi(\sigma) = 1/\|s^+(\sigma)\|_2 - 1/\Delta_k$, line 1136 writes $\bigl(1 / ((s^+)^T s^+)\bigr)'$ in place of $\bigl(1 / \sqrt{(s^+)^T s^+}\bigr)'$ as the intermediate step before writing $-((q^+)^T s^+) / \|s^+\|_2^3$ on line 1137. Using $\bigl(1 / ((s^+)^T s^+)\bigr)'$ gives a different derivative (`Papers.arxiv_2312_06884.modShift_inv_dotProduct_deriv_ne_secular_deriv` in `ModifiedShift.lean`), whereas the intended derivative $-((q^+)^T s^+) / \|s^+\|_2^3$ and resulting Algorithm 2 Newton step are exact.
   - *Formalized repair*: `hasDerivAt_modShiftSecular`, `modShiftNewtonStep_eq`, and `modShiftAlg2Step_eq_newton` (`ModifiedShift.lean`).

## Source & Attribution

- **Title**: *An $LDL^T$ Trust-Region Quasi-Newton Method*
- **Author(s)**: Johannes J Brust, Philip E Gill
- **Copyright**: Copyright © 2023 Johannes J Brust, Philip E Gill (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06884 (`arXiv:2312.06884v1`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
