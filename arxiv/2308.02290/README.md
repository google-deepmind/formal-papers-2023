# Krylov Subspace Recycling with Randomized Sketching for Matrix Functions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Liam Burke and Stefan Güttel, *Krylov Subspace Recycling with Randomized Sketching for Matrix Functions* (`arXiv:2308.02290v2`, 2023; *SIAM Journal on Matrix Analysis and Applications*, 2024), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Mathematical discrepancies identified in the compiled LaTeX source (`main.tex`, `arXiv:2308.02290v2`, Liam Burke and Stefan Güttel, *Krylov Subspace Recycling with Randomized Sketching for Matrix Functions*), together with formalized counterexamples and repairs:

1. **Remark 2.1 (`main.tex:312`) — Fixed-$A$ Arnoldi-like update for $A U^{(i+1)}$**:
   - **Compiled statement**: For $U^{(i+1)} := \mathbf{V}_m^{(i)} X = [V_m^{(i)}, U^{(i)}] X$ with $X \in \mathbb{C}^{(m+k)\times k}$ and $Y^{(i)} := A U^{(i)}$, `main.tex:312` writes
     $$A U^{(i+1)} = \left[ V_m^{(i)} (H_m^{(i)} X) + h_{m+1,m}^{(i)} \mathbf{v}_{m+1}^{(i)} \mathbf{e}_m^T X \, , \, Y^{(i)} X \right]$$
     as a two-block horizontal concatenation using unpartitioned $X$.
   - **Note**: Because $\mathbf{V}_m^{(i)} = [V_m^{(i)}, U^{(i)}] \in \mathbb{C}^{N \times (m+k)}$, the coefficient matrix $X \in \mathbb{C}^{(m+k) \times k}$ partitions vertically as $X = \begin{bmatrix} X_1 \\ X_2 \end{bmatrix}$ with $X_1 \in \mathbb{C}^{m \times k}$ and $X_2 \in \mathbb{C}^{k \times k}$. Multiplying $\mathbf{V}_m^{(i)} X = V_m^{(i)} X_1 + U^{(i)} X_2$ by $A$ produces the $N \times k$ sum
     $$A U^{(i+1)} = V_m^{(i)} (H_m^{(i)} X_1) + h_{m+1,m}^{(i)} \mathbf{v}_{m+1}^{(i)} (\mathbf{e}_m^T X_1) + Y^{(i)} X_2,$$
     whereas the horizontal block concatenation in `main.tex:312` has $2k$ columns (and conformable products $H_m^{(i)} X$ only when $m = k$).
   - **Formalization**: Amended in `Papers.arxiv_2308_02290.fixedMatrix_arnoldi_update` and disproved in its literal form in `Papers.arxiv_2308_02290.fixedMatrix_arnoldi_update_literal_hcat_counterexample` (`Papers/arxiv_2308_02290/SubspaceExtraction.lean`).

2. **Section 4.2 (`main.tex:547`) — Index typo in the $t$-truncated Arnoldi recurrence**:
   - **Compiled statement**: In describing the $(j+1)$-st step of the $t$-truncated Arnoldi process (`main.tex:547`–`551`), line `547` writes $\mathbf{w}_j := A \mathbf{v}_{j+1}$ before orthogonalizing $\mathbf{w}_j$ against $\mathbf{v}_{\max\{1, j+1-t\}}, \dots, \mathbf{v}_j$ and defining $\mathbf{v}_{j+1} := \widehat{\mathbf{w}}_j / \|\widehat{\mathbf{w}}_j\|$.
   - **Note**: Defining $\mathbf{w}_j := A \mathbf{v}_{j+1}$ prior to $\mathbf{v}_{j+1} := \widehat{\mathbf{w}}_j / \|\widehat{\mathbf{w}}_j\|$ is circular and violates the Krylov recurrence $\mathbf{w}_j := A \mathbf{v}_j$ whenever $\mathbf{v}_j$ is not an eigenvector of $A$.
   - **Formalization**: Formalized with the standard index $\mathbf{w}_j := A \mathbf{v}_j$ in `Papers.arxiv_2308_02290.truncated_arnoldi_sketched_relation`, with a constructive inconsistency witness in `Papers.arxiv_2308_02290.truncated_arnoldi_self_referential_typo_inconsistent` (`Papers/arxiv_2308_02290/StabilizationAndError.lean`).

3. **Section 4.3 (`main.tex:572`–`576`) — Subspace-embedding domain for the two-iterate error estimator**:
   - **Compiled statement**: Line `572` assumes that $S$ is an $\varepsilon$-subspace embedding for $\mathbf{V}_m$ (Eq. (3.1)), and then deduces in `main.tex:574`–`576` that
     $$\frac{1}{\sqrt{1+\varepsilon}} \|S(\widehat{\mathbf{f}}_{m+d} - \widehat{\mathbf{f}}_m)\| \le \|\widehat{\mathbf{f}}_{m+d} - \widehat{\mathbf{f}}_m\| \le \frac{1}{\sqrt{1-\varepsilon}} \|S(\widehat{\mathbf{f}}_{m+d} - \widehat{\mathbf{f}}_m)\|.$$
   - **Note**: Because $\widehat{\mathbf{f}}_{m+d} \in \mathrm{span}(\mathbf{V}_{m+d})$ generally has components outside $\mathrm{span}(\mathbf{V}_m)$, the difference $\widehat{\mathbf{f}}_{m+d} - \widehat{\mathbf{f}}_m$ lies in $\mathrm{span}(\mathbf{V}_{m+d})$ rather than $\mathrm{span}(\mathbf{V}_m)$. When $S$ is an $\varepsilon$-subspace embedding only on $\mathrm{span}(\mathbf{V}_m)$ and not on $\mathrm{span}(\mathbf{V}_{m+d})$, the upper bound can fail.
   - **Formalization**: Repaired on $\mathrm{span}(\mathbf{V}_{m+d})$ in `Papers.arxiv_2308_02290.sketched_error_est_range_two_sided` and disproved on $\mathrm{span}(\mathbf{V}_m)$ alone in `Papers.arxiv_2308_02290.not_sketched_error_est_of_only_smaller_subspace` (`Papers/arxiv_2308_02290/StabilizationAndError.lean`).

## Source & Attribution

- **Title**: *Krylov Subspace Recycling with Randomized Sketching for Matrix Functions*
- **Author(s)**: Liam Burke, Stefan Güttel
- **Copyright**: Copyright © 2023–2024 Liam Burke, Stefan Güttel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02290v2 (`arXiv:2308.02290v2`, submitted 2023-08-04, updated 2023-08-22); DOI: https://doi.org/10.1137/23m1595904; *SIAM Journal on Matrix Analysis and Applications* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live in `namespace Papers.arxiv_2308_02290` under [`Papers/arxiv_2308_02290/`](Papers/arxiv_2308_02290/):

- [`Papers/arxiv_2308_02290/Defs.lean`](Papers/arxiv_2308_02290/Defs.lean): Complex matrix functions via the holomorphic functional calculus, Stieltjes scalar and matrix functions, Bubnov–Galerkin and augmented FOM approximants, sketched/whitened/stabilized FOM and GMRES-type approximants, and spectral condition-number and Chebyshev convergence-rate definitions.
- [`Papers/arxiv_2308_02290/SubspaceExtraction.lean`](Papers/arxiv_2308_02290/SubspaceExtraction.lean): Section 2, Section 2.1, Remark 2.1, Algorithm 1 (`rFOM`), and Section 2.3 — Petrov–Galerkin shifted-system orthogonality, GMRES normal-equation equivalence, Cauchy contour integral equivalence, oblique projector characterization, invariance-subspace exactness, thin QR basis invariance, block Arnoldi compression and fixed-$A$ updates, and the closed-form GMRES-type Arnoldi identity.
- [`Papers/arxiv_2308_02290/StieltjesConvergence.lean`](Papers/arxiv_2308_02290/StieltjesConvergence.lean): Section 2.2 — Shifted energy-norm comparison, minimal $(A + t I)$-error optimality, subspace enlargement monotonicity, Krylov shift invariance and Conjugate Gradient identification, sharp Chebyshev and AM-GM bounds, antitone decay of $\alpha_m(t)$, and the main Stieltjes convergence theorem for augmented FOM on Hermitian positive definite matrices.
- [`Papers/arxiv_2308_02290/RandomizedSketching.lean`](Papers/arxiv_2308_02290/RandomizedSketching.lean): Section 3 and Section 3.1 — Equivalence between $\varepsilon$-subspace embeddings and approximate inner-product preservation, full-column-rank preservation, thin-QR basis whitening equivalence, basis-change and isometry invariance, sketched Rayleigh–Ritz (`sRR`) Frobenius least-squares optimality and minimum-norm uniqueness, partial Schur subspace updates, and Algorithm 2 (`srFOM`).
- [`Papers/arxiv_2308_02290/StabilizationAndError.lean`](Papers/arxiv_2308_02290/StabilizationAndError.lean): Section 4.1, Remark 4.1, Section 4.2, and Section 4.3 — Truncated-SVD stabilization for sketched FOM and GMRES-type approximants, ordered QZ generalized eigenvalue and deflating-subspace updates, sketched and $t$-truncated Arnoldi inner-product complexity bounds, and two-sided and zero-padded a-posteriori sketched error bounds.
- `## Formalization Notes`: Mathematical discrepancies identified in `arXiv:2308.02290v2` together with counterexamples and repairs formalized in the Lean modules above.

## Scope & Verification

Every mathematical definition, equation, remark, algorithm (`rFOM` and `srFOM`), and theorem in Sections 1–4 of `arXiv:2308.02290v2` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with intended-domain non-vacuity witnesses in each module. Section 5 of the paper presents empirical MATLAB runtime and relative-error plots (`Figures 1–4`, `Tables 1–2`) on SuiteSparse and finite-element benchmark matrices, which contain no mathematical theorem statements.
