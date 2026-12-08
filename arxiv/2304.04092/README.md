# Formalization of *A comparison of Krylov methods for Shifted Skew-Symmetric Systems* (`arXiv:2304.04092`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source checked: `mrs3paper.tex` (`arXiv:2304.04092`, submitted `2023-04-08`; all citations strictly precede `\end{document}` at line 1262).

No discrepancies were found in the theorem statements of Sections 1, 2, 3.1, 4, or 5. Below are four verified discrepancies in the proof formulas of Theorem 3.1 and the pseudocode of Algorithm 3.2 (`\ref{algo:sss_solver}`), each accompanied by a Lean counterexample on genuine intended-domain inputs and a formalized repair, followed by one minor typographical note.

---

### 1. Missing square root in second-superdiagonal proof formulas (Section 3.2, proof of Theorem 3.1, lines 827, 834, 838, 845, 853)

- **Source text**: During the proof of Theorem 3.1 (lines 686–857), the formulas for entry $j - 2$ (1-based) of the transformed column vectors $\boldsymbol{\tau}_j^j$ and $\mathbf{u}_j^j$ ($j > 2$) write
  $$\frac{-\beta_{j-1}\beta_j}{Z_{j-1}}$$
  (displayed on lines 827, 834, and 838 for even $j$, and lines 845 and 853 for odd $j$).
- **Note**: Line 785 correctly evaluates entry $j - 2$ of $\boldsymbol{\tau}_j^j$ (and of $\mathbf{u}_j^j = G_j^j \boldsymbol{\tau}_j^j$, which only rotates rows $j$ and $j + 1$) as $\beta_j s_{j-2}$. Substituting $s_{j-2} = -\beta_{j-1} / \sqrt{Z_{j-1}}$ from display `\eqref{eq:givens_coefficients}` (source line 769) gives
  $$u_{j-2, j} = \frac{-\beta_{j-1}\beta_j}{\sqrt{Z_{j-1}}},$$
  requiring $\sqrt{Z_{j-1}}$ rather than $Z_{j-1}$ in the denominator. The sparsity statement of Theorem 3.1 itself (lines 686–695) and the resulting solver are unaffected.
- **Lean witness & repair**: [`erratum_missing_sqrt_j3`](Papers/arxiv_2304_04092/GivensQR.lean) verifies for $j = 3$, $\alpha = 1$, and $\beta \equiv 1$ (satisfying $0 < \beta_k$ for all $k$) that the `(0, 2)` entry (0-based, corresponding to `(1, 3)` 1-based) of `upperBandU 1 (fun _ ↦ 1) 3` equals $-1 / \sqrt{2} \neq -(\beta_2 \beta_3) / Z_2 = -1 / 2$. [`upperBandU_superdiag2`](Papers/arxiv_2304_04092/GivensQR.lean) proves the general corrected entry formula $-\beta_{k+2}\beta_{k+3} / \sqrt{Z_{k+2}}$.

---

### 2. Unsigned odd-indexed Givens cosines for $\alpha < 0$ (Section 3.2, lines 729, 768, 846)

- **Source text**: Equation `\eqref{eq:givens_coefficients}` and its base/inductive formulas (lines 729, 768, and entry $j$ of $\boldsymbol{\tau}_j^j$ on line 846) state
  $$c_1 = \frac{\sqrt{Z_1}}{\sqrt{Z_2}}, \qquad c_i = \sqrt{\frac{Z_1 Z_3 \cdots Z_i}{Z_2 Z_4 \cdots Z_{i+1}}} \quad (i \text{ odd}),$$
  using nonnegative square roots, with $Z_1 = \alpha^2$ (line 703).
- **Note**: Because $\sqrt{Z_1} = \sqrt{\alpha^2} = |\alpha|$ whereas the diagonal entry of $\tilde{T}_j$ is $\alpha$, the unsigned formulas agree with the Givens rotation $G_{\boldsymbol{\tau}_j^i}(i, i + 1)$ only when $\alpha \ge 0$. For $\alpha < 0$, every odd-indexed cosine $c_i$ and entry $j$ of $\boldsymbol{\tau}_j^j$ (odd $j > 2$) must carry the factor $\mathrm{sgn}(\alpha) = -1$:
  $$c_1 = \frac{\alpha}{\sqrt{Z_2}}, \qquad c_i = \mathrm{sgn}(\alpha)\sqrt{\frac{Z_1 Z_3 \cdots Z_i}{Z_2 Z_4 \cdots Z_{i+1}}} \quad (i \text{ odd}).$$
  Applying the positive-root formula when $\alpha < 0$ fails to annihilate entry $i + 1$ of $\boldsymbol{\tau}_j^i$.
- **Lean witness & repair**: [`erratum_neg_alpha_odd_sign`](Papers/arxiv_2304_04092/GivensQR.lean) establishes at $\alpha = -1 < 0$ and $\beta \equiv 1$ that `givensCosSeq (-1) β 1 = -1 / √2 ≠ +√(Z_1 / Z_2)`, that the positive-cosine Givens matrix leaves row 2 of $G_1 \mathbf{t}_1^1$ nonzero, and that for $j = 3$, entry $2$ (0-based) of `tauVec 3 (-1) β 2` equals $-\sqrt{3/2} \neq +\sqrt{Z_1 Z_3 / Z_2}$ and `givensCosSeq (-1) β 3 = -√(3 / 5)`. [`givensCosSeq_odd`](Papers/arxiv_2304_04092/GivensQR.lean) and [`tauVec_apply`](Papers/arxiv_2304_04092/GivensQR.lean) formalize the sign-preserving expressions for all $\alpha \in \mathbb{R}$.

---

### 3. Missing absolute value in the stopping criterion of Algorithm 3.2 (Section 3.2, line 981)

- **Source text**: Algorithm 3.2 (`\ref{algo:sss_solver}`) initializes $\varepsilon = \beta_1 = \|\mathbf{p}_1\|_2$ and $\mathbf{v}_0 = [-\beta_1]$ (lines 978–979), updates $\varepsilon = \mathbf{v}_j(j + 1)$ at the end of each loop iteration (line 1001), and guards the loop with `While ε > τ do` (line 981).
- **Note**: In the rotated right-hand side $\tilde{\mathbf{v}}_j = -G_j \cdots G_1 \|\mathbf{r}_0\|_2 \mathbf{e}_1$ (`\eqref{eq:rhs_rotated}`, line 865), $\mathbf{v}_0 = [-\|\mathbf{r}_0\|_2]$ is nonpositive and each Givens sine satisfies $s_j = -\beta_{j+1}/\sqrt{Z_{j+1}} \le 0$ whenever $\beta_k \ge 0$, so the recurrence $\varepsilon_j = -s_j \varepsilon_{j-1}$ yields $\varepsilon_j \le 0$ for every $j \ge 1$ (satisfying $\|\mathbf{r}_j\|_2 = |\varepsilon_j|$, line 900). Consequently, for any nonnegative tolerance $\tau \ge 0$, the unsigned check $\varepsilon > \tau$ terminates after iteration $j = 1$ even when $\|\mathbf{r}_1\|_2 > \tau$; the stopping condition requires $|\varepsilon| > \tau$.
- **Lean witness & repair**: [`erratum_algo_eps_no_abs`](Papers/arxiv_2304_04092/MRS3.lean) exhibits this on the genuine SSS system `finTwoShiftedWitness` ($\alpha = 2$, $\mathbf{b} = \mathbf{e}_0$, $\mathbf{x}_0 = \mathbf{0}$, tolerance $\tau = 1/4$): at step $1$, $\|\mathbf{r}_1\|_2 = 1/\sqrt{5} > 1/4$, while $\varepsilon_1 = -1/\sqrt{5} \not> 1/4$. [`mrs3ResScalar_nonpos`](Papers/arxiv_2304_04092/MRS3Reduction.lean) and [`norm_residual_mrs3Seq`](Papers/arxiv_2304_04092/MRS3.lean) formalize the signed scalar and exact identity $\|\mathbf{r}_j\|_2 = |\varepsilon_j|$.

---

### 4. Order of Givens rotations in Algorithm 3.2 (Section 3.2, lines 991–993)

- **Source text**: Lines 991–993 of Algorithm 3.2 (`\ref{algo:sss_solver}`) compute the column transformation via:
  1. $\mathbf{u}_j = [\mathbf{0}_{j-2} \;\; \beta_j \;\; \alpha \;\; -\beta_{j+1}]^T$,
  2. $G_j = \mathrm{GivensRotation}(\mathbf{u}_j, j, j + 1)$,
  3. $\mathbf{u}_j = G_j G_{j-1} G_{j-2} \mathbf{u}_j$.
- **Note**: Constructing $G_j$ from the *unrotated* vector $\mathbf{t}_j^j$ (whose entries $(j, j+1)$ are $(\alpha, -\beta_{j+1})$) prior to multiplying by $G_{j-1} G_{j-2}$ disagrees with lines 653–659 and 669–674, where $\boldsymbol{\tau}_j^j = G_{j-1} G_{j-2} \mathbf{t}_j^j$ and $G_j = G_{\boldsymbol{\tau}_j^j}(j, j + 1)$. For $j \ge 2$, $G_{j-1}$ alters row $j$ of the column vector, so the unrotated $G_j$ generally fails to annihilate row $j + 1$ of $G_{j-1} G_{j-2} \mathbf{t}_j^j$.
- **Lean witness & repair**: [`erratum_algo_givens_order`](Papers/arxiv_2304_04092/MRS3.lean) evaluates the unrotated update [`mrs3RawUpdate`](Papers/arxiv_2304_04092/MRS3.lean) at $j = 2$ on the $3 \times 3$ SSS matrix $I + S$ (`finThreeLanczosSkewWitness`, $\alpha = 1$, $\mathbf{b} = \mathbf{e}_0$, $\mathbf{x}_0 = \mathbf{0}$), showing its bottom entry equals $(2\sqrt{2} - 2)/\sqrt{5} \neq 0$, whereas applying $G_{j-1} G_{j-2}$ first (formalized in [`rotatedRitz`](Papers/arxiv_2304_04092/GivensQR.lean) and [`mrs3Step`](Papers/arxiv_2304_04092/MRS3.lean)) gives $0$ in row $3$ (`rotatedRitz 1 β 2 2 1 = 0`) and preserves minimal-residual optimality ([`mrs3Seq_x_eq_gmresIterate`](Papers/arxiv_2304_04092/MRS3.lean)).

---

### Minor Typographical Note (Section 3.2, lines 719–720)

- The denominators in the display for $c_i$ and $s_i$ on lines 719–720 print $\sqrt{\boldsymbol{\tau}_j^i(i) + \boldsymbol{\tau}_j^i(i + 1)}$ without squares, whereas the preceding definition on lines 647–648 writes $\sqrt{\mathbf{y}_k^2 + \mathbf{y}_l^2}$ with squares. The formalization uses the Euclidean Givens normalization of lines 647–648.

## Source & Attribution

- **Title**: *A comparison of Krylov methods for Shifted Skew-Symmetric Systems*
- **Author(s)**: R. Idema, C. Vuik
- **Copyright**: Copyright © 2023 R. Idema, C. Vuik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04092 (`arXiv:2304.04092v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the mathematical definitions, Krylov subspace algorithms, and theoretical results of R. Idema and C. Vuik, *A comparison of Krylov methods for Shifted Skew-Symmetric Systems* (`arXiv:2304.04092`, submitted `2023-04-08`; source file `mrs3paper.tex`).

- **Analytical & algorithmic coverage (Sections 1–4)**: All mathematical definitions, algorithms (`Full GCR`, `Truncated GCR / Orthomin(1)`, `Generalized CG`, `CGW`, `HWL`, `CGNR`, `SSS Lanczos`, and `MRS^3`), invariants, equivalences, breakdown separations, Gutknecht–Rozložník minimal-residual/Galerkin comparisons, small-$\alpha$ asymptotic scalings, and normal-equation conditioning results are formalized and checked on concrete `Fin 2`, `Fin 3`, and `Fin 4` witnesses. (Bi-CGSTAB is discussed qualitatively in the paper without pseudocode or proved theorems, and its non-optimality/applicability contrast is recorded alongside the analyzed methods.)
- **Section 5 numerical-experiment boundary**: The six PostScript figure files referenced in the TeX source (`./figures/figure1a.eps` through `./figures/figure3b.eps`), along with the empirical random right-hand side $\mathbf{b}$ floating-point convergence runs on the $20 \times 20$ grid and numerically reported condition numbers $\kappa$, are absent from the staged source directory and are not reproduced numerically. Instead, [`AdvectionDiffusion.lean`](Papers/arxiv_2304_04092/AdvectionDiffusion.lean) and [`Comparison.lean`](Papers/arxiv_2304_04092/Comparison.lean) formalize the 2D advection–diffusion finite-difference operators, block-tridiagonal structure, structural properties, rigorous operator-norm and condition-number upper bounds across the Section 5 parameter regimes, exact computable $2 \times 2$ ($4 \times 4$ matrix) witnesses, and symbolic theoretical explanations of all observed convergence phenomena.
- **Source discrepancies**: Four verified statement/pseudocode discrepancies (two in the proof of Theorem 3.1 and two in the `MRS^3` algorithm pseudocode, plus one minor typographical omission) are documented with compiling Lean counterexamples and corrected theorems in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section | Content Covered | Lean Module |
|:--- |:--- |:--- |
| Root umbrella | Re-exports all formalized modules | [`Papers/arxiv_2304_04092/`](Papers/arxiv_2304_04092/) |
| Section 1, Section 2 (Faber–Manteuffel remark) | Skew-symmetric (`Sᵀ = -S`) and shifted skew-symmetric (`A = α I + S`) matrices, Hermitian splitting, normality, invertibility for `α ≠ 0`, CFD small-/large-Reynolds preconditionings, LP diagonal scaling, complex normal-family embedding | [`SSS.lean`](Papers/arxiv_2304_04092/SSS.lean) |
| Section 2.2 | Full GCR, Truncated GCR / `Orthomin(1)`, biorthogonality, step-2 breakdown on skew-symmetric systems (`α = 0`), `Orthomin(1) = Full GCR = GMRES` for `α ≠ 0` | [`GCR.lean`](Papers/arxiv_2304_04092/GCR.lean) |
| Sections 2.3–2.4 | Generalized Conjugate Gradient (`0 < ω_j ≤ 1`), CGW two-term method, sign-flip reduction `-A x = -b` for `α < 0`, `H⁻¹`-biorthogonality, SSS Galerkin orthogonality | [`CGW.lean`](Papers/arxiv_2304_04092/CGW.lean) |
| Sections 2.1, 2.5 | HWL algorithm for skew-symmetric systems, CGNR normal-equation algorithm, exact-arithmetic coincidence `hwlSeq = cgnrSeq` and CG equivalence | [`HWL.lean`](Papers/arxiv_2304_04092/HWL.lean) |
| Section 3.1, Section 3.2 (Krylov basis) | Shifted skew-symmetric Lanczos algorithm, no-serious-breakdown (`β_k = 0 ↔ p_k = 0`), three-term recurrence `A Q_j = Q_{j+1} \tilde{T}_j`, Krylov basis span, Arnoldi equivalence up to alternating signs | [`SSSLanczos.lean`](Papers/arxiv_2304_04092/SSSLanczos.lean) |
| Section 3.2 (Givens QR & Theorem 3.1) | Extended Ritz matrix `\tilde{T}_j`, planar Givens chains, closed-form alternating-product sequences `R_i, Z_i`, sign-corrected `(c_i, s_i)`, band-sparsity, corrected entry formulas, invertibility of `U_j`, two proof-formula counterexamples | [`GivensQR.lean`](Papers/arxiv_2304_04092/GivensQR.lean) |
| Section 3.2 (Least-squares & `W_j` recurrence) | Givens-rotated right-hand side `\tilde{\mathbf{v}}_j`, least-squares reduction `U_j \boldsymbol{\xi}_j = \mathbf{v}_j`, nonpositive residual scalar `\varepsilon_j ≤ 0`, two-term recurrence `W_j U_j = Q_j` | [`MRS3Reduction.lean`](Papers/arxiv_2304_04092/MRS3Reduction.lean) |
| Section 3.2 (`MRS^3` solver) | Corrected finite-state `MRS^3` solver, step invariants, odd-step breakdown impossibility for `α = 0`, global coincidence with GMRES across all `α ∈ ℝ`, two pseudocode discrepancy counterexamples | [`MRS3.lean`](Papers/arxiv_2304_04092/MRS3.lean) |
| Section 5 (Operators, norms & witnesses) | 2D advection–diffusion finite-difference matrices (`advDiffSkew`, `advDiffMat`, flattened `Fin (n₂ * n₁)` forms), block-tridiagonal correspondence, operator-norm & condition-number bounds, `n₁ = n₂ = 20` regimes, exact `2 × 2` (`4 × 4`) witnesses | [`AdvectionDiffusion.lean`](Papers/arxiv_2304_04092/AdvectionDiffusion.lean) |
| Section 4, Section 5 (Theoretical analysis) | Minimal-residual uniqueness, `MRS^3 = GMRES = Full GCR = Truncated GCR` (`α ≠ 0`), GCR freeze vs. `MRS^3` progress (`α = 0`), small-`α` GCR direction collapse (`β₂ → 0`), Gutknecht–Rozložník identity & peak–plateau divergence, CGW step-1 blow-up (`α → 0⁺`) vs. `MRS^3` odd-step stagnation, `(Aᵀ A).l2CondNumber = A.l2CondNumber ^ 2`, CGNR/HWL vs. `MRS^3` summary | [`Comparison.lean`](Papers/arxiv_2304_04092/Comparison.lean) |

## Key Formalized Results

- **Global optimality and short recurrences of `MRS^3`**: [`isGMRESSeq_mrs3Seq`](Papers/arxiv_2304_04092/MRS3.lean), [`mrs3Seq_x_eq_gmresIterate`](Papers/arxiv_2304_04092/MRS3.lean), and [`norm_residual_mrs3Seq`](Papers/arxiv_2304_04092/MRS3.lean) prove that for every invertible shifted skew-symmetric matrix $A = \alpha I + S$ (including $\alpha = 0$) and every iteration $k$, the `MRS^3` iterates generated via short recurrences coincide with the full-GMRES minimal-residual iterates and terminate with exact zero residual by step $|I|$ ([`sub_toEuclideanLin_mrs3Seq_eq_zero_of_card_le`](Papers/arxiv_2304_04092/Comparison.lean)).
- **GCR collapse and small-$\alpha$ instability**: [`fullGcrSeq_skewSymm_breakdown`](Papers/arxiv_2304_04092/GCR.lean), [`fullGcrSeq_x_eq_initial_of_isSkewSymm`](Papers/arxiv_2304_04092/Comparison.lean), and [`truncGcrSeq_x_eq_initial_of_isSkewSymm`](Papers/arxiv_2304_04092/Comparison.lean) formalize GCR freeze at $\alpha = 0$; [`truncGcrSeq_eq_fullGcrSeq_of_ne_zero`](Papers/arxiv_2304_04092/GCR.lean) proves `Orthomin(1) = Full GCR` for $\alpha \neq 0$; and [`fullGcrSeq_sss_step2_beta_eq`](Papers/arxiv_2304_04092/Comparison.lean), [`fullGcrSeq_sss_step2_beta_le`](Papers/arxiv_2304_04092/Comparison.lean), and [`tendsto_fullGcrSeq_sss_step2_beta_zero`](Papers/arxiv_2304_04092/Comparison.lean) prove linear $O(|\alpha|)$ collapse of the step-2 direction norm as $\alpha \to 0$.
- **Gutknecht–Rozložník identity and CGW peak–plateau phenomenon**: [`gutknecht_rozloznik_residual_eq`](Papers/arxiv_2304_04092/Comparison.lean), [`mrs3Seq_vs_cgwSeq_residual_eq`](Papers/arxiv_2304_04092/Comparison.lean), and [`mrs3Seq_vs_cgwSeq_neg_residual_eq`](Papers/arxiv_2304_04092/Comparison.lean) prove $\lVert \mathbf{r}_j^{\mathrm{MR}} \rVert_2 = \sqrt{1 - c^2} \lVert \mathbf{r}_j^{\mathrm{G}} \rVert_2$ and strict superiority of `MRS^3` over CGW on non-stagnating steps; [`tendsto_inv_sqrt_one_sub_sq`](Papers/arxiv_2304_04092/Comparison.lean), [`tendsto_cgwSeq_step1_norm_residual_atTop`](Papers/arxiv_2304_04092/Comparison.lean), [`tendsto_mrs3Seq_step1_norm_residual`](Papers/arxiv_2304_04092/Comparison.lean), and [`mrs3Seq_zero_alpha_odd_stagnation`](Papers/arxiv_2304_04092/Comparison.lean) formalize small-$\alpha$ odd-step stagnation of `MRS^3` alongside $O(\alpha^{-1})$ step-1 blow-up of CGW.
- **HWL / CGNR equivalence and conditioning**: [`hwlSeq_eq_cgnrSeq_of_isSkewSymm`](Papers/arxiv_2304_04092/HWL.lean) proves exact iterate-by-iterate coincidence of HWL and CGNR on every skew-symmetric matrix, and [`l2CondNumber_transpose_mul_self`](Papers/arxiv_2304_04092/Comparison.lean), [`cgnrSeq_norm_residual_le`](Papers/arxiv_2304_04092/Comparison.lean), and [`hwlSeq_norm_residual_le`](Papers/arxiv_2304_04092/Comparison.lean) establish $\kappa_2(A^T A) = \kappa_2(A)^2$ and Chebyshev convergence bounds.
