# New Relaxation Modulus Based Iterative Method for Large and Sparse Implicit Complementarity Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Bharat Kumar, Deepmala, and A. K. Das, *New Relaxation Modulus Based Iterative Method for Large and Sparse Implicit Complementarity Problem*, `arXiv:2306.03563` (2023).

## Formalization Notes

All references below cite `main.tex` (`arXiv:2306.03563`, 2023-06-06). Compiling Lean counterexamples on genuine carriers appear in `Papers/arxiv-2306.03563/Errata.lean`.

### 1. Monotonicity of Spectral Radius in Lemma 2.1(3) (`main.tex:154`)

- **Source statement**: Lemma 2.1(3) (`main.tex:154`) states: *"If $A \le B$ then $\rho(A) \le \rho(B)$ where $\rho(\star)$ represents the spectral radius of the matrix."*
- **Note**: Entrywise inequality $A \le B$ does not imply $\rho(A) \le \rho(B)$ without entrywise nonnegativity $0 \le A$.
- **Counterexample (`lemma2_1_part3_counterexample`)**: Taking $A = -2 I_2$ and $B = 0$ in $\mathbb{R}^{2 \times 2}$ satisfies $A_{ij} \le B_{ij}$ for all $i, j$, whereas $\rho(A) = 2 > 0 = \rho(B)$.
- **Formalized statement**: Assuming $0 \le A$ entrywise (`A.IsEntrywiseNonneg`) alongside $A \le B$ yields `perronRoot A ≤ perronRoot B` (`Matrix.perronRoot_le_of_entrywise_le`).

### 2. Scaling of $\zeta(z)$ in the Hong–Li Transformation in Lemma 2.5(1) and Eq. (2) (`main.tex:175–177`)

- **Source statement**: Lemma 2.5(1) and Eq. (2) (`main.tex:175–177`) write $x = \frac{\gamma}{2}(z - \Omega^{-1}\omega) - \zeta(z)$ and $(\Omega + M x) = N x + \dots$.
- **Note**: Placing $-\zeta(z)$ outside the $\frac{\gamma}{2}$ factor violates $z - \zeta(z) = \frac{1}{\gamma}(|x| + x)$ and $\omega = A z + q = \frac{\Omega}{\gamma}(|x| - x)$ whenever $\gamma \ne 2$ and $\zeta(z) \ne 0$; in addition, $(\Omega + M x)$ is a typographical slip for $(\Omega + M) x$.
- **Counterexample (`lemma2_5_hongLi_formula_counterexample`)**: On $\mathbb{R}^{1 \times 1}$ with $A = 1$, $M = 1$, $N = 0$, $q = 0$, $\zeta(v) = 1$, $\Omega = 1$, $\gamma = 4$, and the ICP solution $z = 1$ (where $z - \zeta(z) = 0$ and $\omega = A z + q = 1$), the literal formula yields $x_{\mathrm{lit}} = \frac{4}{2}(1 - 1) - 1 = -1$, for which $\frac{\Omega}{\gamma}(|x_{\mathrm{lit}}| - x_{\mathrm{lit}}) = \frac{1}{2} \ne 1 = A z + q$.
- **Formalized statement**: `hongLi_fixedPoint_of_isICPSolution` in `Preliminaries.lean` uses $x = \frac{\gamma}{2}(z - \zeta(z) - \Omega^{-1}(A z + q))$ (yielding $x = -2$ in the example above) and $(\Omega + M) x$.

### 3. Nonnegative Relaxation Diagonal $\phi \ge 0$ in Theorem 4.2 (`main.tex:382–443`)

- **Source statement**: Theorem 4.2 (`main.tex:382–386`) assumes that $A = (M + \phi) - (N + \phi)$ is an $H$-splitting of an $H_+$-matrix $A$, $\Omega_2 \ge D_{\Omega_1}$, and $\langle M_{\Omega_1} \rangle - |N_{\Omega_1}| - 2 |A| \Psi |A^{-1}| \Omega_2$ is an $M$-matrix, without explicitly stating $0 \le \phi$.
- **Formalization note**: The proof (`main.tex:392, 417`) uses $|\phi_{\Omega_1}| = \phi_{\Omega_1}$ and compares $\langle M_{\Omega_1} + \phi_{\Omega_1} \rangle - |N_{\Omega_1} + \phi_{\Omega_1}|$ against $\langle M_{\Omega_1} \rangle - |N_{\Omega_1}|$, which requires $0 \le \phi$ so that $|N_{ii} + \phi_i| \le |N_{ii}| + \phi_i$ and $M_{ii} + \phi_i > 0$. `tendsto_nrmIterSeq_of_isHPlusMatrix_of_isHSplitting` in `Convergence.lean` includes `(hφ : ∀ i, 0 ≤ φ i)`.

### 4. Parameter Nonnegativity and Parenthesization in Theorem 4.3 (`main.tex:446, 449–450`)

- **Source statement**: Theorem 4.3 (`main.tex:446, 449–450`) considers an $H_+$-matrix $A = D - L - U = D - B$ with $\Omega_2 \ge D_{\Omega_1}$ and parameters $\alpha, \beta$ satisfying
  $$0 \le \max\{\alpha, \beta\}\,\rho\bigl(D_{\Omega_1}^{-1}|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2\bigr) < \min\{1, \alpha\}.$$
- **Discrepancies**:
  1. **Omitted $\beta \ge 0$**: The proof (`main.tex:465, 500–502`) uses $|\beta| = \beta$ and $\beta + |\alpha - \beta| + \alpha = 2\max\{\alpha, \beta\}$. Without $0 \le \beta$, negative $\beta$ can satisfy the inequality while causing the `NRMAOR` iteration matrix to have spectral radius greater than $1$.
  2. **Omitted parentheses around $|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2$**: Lines `446` and `450` omit the parentheses distributing $D_{\Omega_1}^{-1}$ over both summands, whereas line `518` of the proof writes $D_{\Omega_1}^{-1}(|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2)$.
  3. **Nonnegative relaxation diagonal $\phi \ge 0$**: Line `463` of the proof treats $|\phi_{\Omega_1}| = \phi_{\Omega_1}$, requiring $0 \le \phi$ so that $\Omega_2 + M_{\Omega_1} + \phi_{\Omega_1}$ remains an $H_+$-matrix.
- **Counterexamples (`theorem4_3_negative_beta_counterexample`, `theorem4_3_unparenthesized_gain_counterexample`)**:
  1. For the $2 \times 2$ $H_+$-matrix $A = \begin{pmatrix} 2 & -1 \\ -1 & 2 \end{pmatrix}$ with $\Omega_1 = I_2$, $\Omega_2 = 2 I_2$, $\phi = 0$, $\Psi = 0$, $\alpha = 1$, and $\beta = -10$, we have $\rho(D_{\Omega_1}^{-1}(|B_{\Omega_1}| + 0)) = 1/2$ so $0 \le \max\{1, -10\} \cdot (1/2) < \min\{1, 1\}$ holds, yet the `NRMAOR` contraction matrix $L = \begin{pmatrix} 0 & 1/2 \\ 3 & 5/4 \end{pmatrix}$ satisfies $\rho(L) \ge 5/4 > 1$.
  2. For the $1 \times 1$ $H_+$-matrix $A = (2)$ with $\Omega_1 = (1)$, $\Omega_2 = (2)$, $\Psi = (3/5)$, $\alpha = \beta = 1$, and $\phi = 0$, the unparenthesized quantity $D_{\Omega_1}^{-1}|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2 = 6/5 > 1$, whereas the parenthesized quantity $D_{\Omega_1}^{-1}(|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2) = 3/5 < 1$.
- **Formalized statement**: `tendsto_nrmaorIterSeq_of_isHPlusMatrix` in `Convergence.lean` includes $0 \le \beta$, $0 \le \phi$, and the parenthesized gain $D_{\Omega_1}^{-1}(|B_{\Omega_1}| + |A|\Psi|A^{-1}|\Omega_2)$ from `main.tex:518`.

### 5. Subscript $\Omega_1$ and Modulus in Theorem 4.4 (`main.tex:528`)

- **Source statement**: Theorem 4.4 (`main.tex:528`) assumes a positive diagonal matrix $V$ such that $(\langle M + \phi \rangle - (N + \phi)) V$ is strictly diagonally dominant.
- **Formalization note**: In the proof (`main.tex:539, 616`), the matrix scaled by $V$ is $\bar{A}_{\Omega_1} = \langle M_{\Omega_1} + \phi_{\Omega_1} \rangle - |N_{\Omega_1} + \phi_{\Omega_1}|$ (with entrywise modulus on $N_{\Omega_1} + \phi_{\Omega_1}$ and right scaling by $\Omega_1$, matching conditions (1) and (2) in `main.tex:530–535`). `tendsto_nrmIterSeq_of_isHPlusMatrix_of_sdd_scaling` in `Convergence.lean` uses `(⟨M_{\Omega_1} + \phi_{\Omega_1}⟩ - |N_{\Omega_1} + \phi_{\Omega_1}|) * diagonal v`.

### 6. Minor Typographical Slips in Section 3 Displays (`main.tex:258, 274, 279, 285, 292`)

- Step 1 of Method 3.1 (`main.tex:258`) writes $\Omega$ for $\Omega_2$ (compare `main.tex:231`).
- Specializations (1) and (2) (`main.tex:274, 279`) write $-\gamma q \zeta(z^{(k)})$ for $-\gamma A \zeta(z^{(k)})$ (compare Eq. (5), `main.tex:251`).
- Specialization (3) (`main.tex:285`) contains an unmatched `\lvert` before $(\Omega_2 - A_{\Omega_1})|x^{(k)}|$.
- Item 1 (`main.tex:292`) writes $(\alpha, \beta)$ for $(\alpha, \alpha)$ when specializing `NRMAOR` to `NRMSOR`.

## Source & Attribution

- **Title**: *New Relaxation Modulus Based Iterative Method for Large and Sparse Implicit Complementarity Problem*
- **Author(s)**: Bharat Kumar, Deepmala, A. K. Das
- **Copyright**: Copyright © 2023 Bharat Kumar, Deepmala, A. K. Das (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03563 (`arXiv:2306.03563v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, fixed-point reformulations, iterative schemes, structured splitting specializations, and convergence theorems in `main.tex` (`arXiv:2306.03563`, Sections 1–4), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Implicit Complementarity Problem (`ICP(q, A, ζ)`) and Matrix Preliminaries** (`Preliminaries.lean`):
  - Definition of `IsICPSolution` for $A z + q \ge 0$, $z - \zeta(z) \ge 0$, $(z - \zeta(z))^T (A z + q) = 0$ (Eq. (1)), coordinatewise complementarity characterization, and equivalence with the linear complementarity problem `LCP(A, q)` when $\zeta = 0$.
  - Inverse-positivity characterization of nonsingular $M$-matrices, $H_+$-matrices (`IsHPlusMatrix`) and their inclusion in $P$-matrices (`IsHPlusMatrix.isPMatrix`), $M$-splittings (`IsMSplitting`), and $H$-splittings (`IsHSplitting`).
  - Monotone $Z$-matrix domination, Perron–Frobenius subinvariant upper bounds, Perron-root matrix-power convergence, $\ell_\infty$ inverse-product bounds for strictly row diagonally dominant matrices, positive diagonal scaling for nonsingular $M$-matrices, and the repaired Hong–Li implicit modulus fixed-point equivalence.
- **Relaxation Modulus Fixed-Point Reformulation and Iterative Method** (`Method.lean`):
  - Two-parameter relaxation modulus fixed-point equivalence (Theorem 3.1, Eq. (4)).
  - General relaxation modulus-based iterative scheme (Method 3.1, Eq. (5)), candidate recovery map `zStep`, Euclidean minimum-function residual `icpResidual` with zero-residual characterization, and exact bijection between `ICP(q, A, ζ)` solutions and fixed points of `nrmStep`.
- **Structured Splitting Specializations** (`Specializations.lean`):
  - Accelerated overrelaxation (`AOR`) splitting `aorM`, `aorN`, and its specializations to `SOR`, Gauss–Seidel, and Jacobi.
  - The six named iterative schemes derived from Method 3.1: `NRM`, `NRMM`, `NRMAOR`, `NRMSOR`, `NRMGS`, and `NRMJ`.
- **Convergence and Uniqueness Criteria** (`Convergence.lean`):
  - Entrywise contraction bound `abs_nrmStep_sub_le` and Perron-root convergence and uniqueness bridge.
  - $P$-matrix convergence criteria: Theorem 4.1, Corollary 4.1, and Euclidean $\ell_2$ operator-norm Corollary 4.2.
  - $H_+$-matrix convergence criteria: Theorem 4.2, Theorem 4.3 for `NRMAOR`, and Theorem 4.4 via strictly row diagonally dominant scaling.
  - Following the standing assumption in Section 4 (`main.tex:297`), each convergence theorem assumes a solution $z^*$ of `ICP(q, A, ζ)` and proves both uniqueness of $z^*$ and convergence $z^{(k)} \to z^*$ from every initial vector $x^{(0)}$. Section 5 of the manuscript is a brief conclusion with no additional mathematical statements or numerical tables.
- **Source Discrepancy Counterexamples** (`Errata.lean` and `## Formalization Notes`):
  - Compiling Lean counterexamples on genuine carriers for four minor statement discrepancies in `arXiv:2306.03563`.

## Module Map

| Module | Source Section | Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2306_03563/` | Sections 1–4 | Root entry module re-exporting all submodules |
| `Papers/arxiv-2306.03563/Preliminaries.lean` | Sections 1–2 (`main.tex:104–221`) | `IsICPSolution`, `IsHPlusMatrix`, `IsMSplitting`, `IsHSplitting`, comparison & Perron–Frobenius lemmas, repaired Hong–Li equivalence |
| `Papers/arxiv-2306.03563/Method.lean` | Section 3 (`main.tex:222–269`) | Theorem 3.1 (`relaxationModulusEq_of_isICPSolution`, `isICPSolution_of_relaxationModulusEq`), Method 3.1 (`nrmStep`, `nrmIterSeq`, `icpResidual`) |
| `Papers/arxiv-2306.03563/Specializations.lean` | Section 3 (`main.tex:270–295`) | `aorM`, `aorN`, and `NRM`, `NRMM`, `NRMAOR`, `NRMSOR`, `NRMGS`, `NRMJ` specializations |
| `Papers/arxiv-2306.03563/PMatrixConvergence.lean` | Section 4 (`main.tex:296–380`) | Contraction bounds, Theorem 4.1, and Corollaries 4.1–4.2 |
| `Papers/arxiv-2306.03563/Convergence.lean` | Section 4 (`main.tex:381–630`) | `H_+`-matrix convergence Theorems 4.2, 4.3, and 4.4 |
| `Papers/arxiv-2306.03563/Errata.lean` | Sections 2 & 4 | Compiling counterexamples for source statement discrepancies |
