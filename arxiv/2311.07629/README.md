# Note on the Second Eigenvalue of Regular Graphs (`arXiv:2311.07629v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Igor Balla, Eero Räty, Benny Sudakov, and István Tomon, *Note on the second eigenvalue of regular graphs* (`arXiv:2311.07629v2`).

## Source & Attribution

- **Title**: *Note on the second eigenvalue of regular graphs*
- **Author(s)**: Igor Balla, Eero Räty, Benny Sudakov, István Tomon
- **Copyright**: Copyright © 2023 Igor Balla, Eero Räty, Benny Sudakov, István Tomon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07629 (`arXiv:2311.07629v2`, submitted 2023-11-13); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization establishes under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) the complete proof of the main theorem and all supporting lemmas and remarks in `arXiv:2311.07629v2`:

- **Main Theorem**: For every $d$-regular simple graph $G$ on $n \ge 2$ vertices with second largest adjacency eigenvalue $\lambda_2$, there is a universal error term $o(n) \to 0$ as $n \to \infty$ such that for every $\varepsilon > 0$:
  1. if $1 \le d \le n^{2/3}$, then $\lambda_2 \ge \frac{\sqrt{d}}{2}(1 - o(n))$;
  2. if $n^{2/3} < d \le n^{3/4}$, then $\lambda_2 \ge \frac{n}{2d} - 1$;
  3. if $n^{3/4} < d \le (1/2 - \varepsilon)n$, then $\lambda_2 \ge (\varepsilon/4)^{1/3} d^{1/3} - 1$.
- **Trace & Cubic-Moment Estimates (`\label{equ:sum1}`–`\label{equ:sum3}`)**: Linear, quadratic, and cubic eigenvalue sum bounds via $\mathrm{tr}(A) = 0$, $\mathrm{tr}(A^2) = dn$, and $\mathrm{tr}(A^3) \ge 0$, together with the cubic Cauchy–Schwarz inequality and the non-asymptotic lower bound $\lambda_2 \ge \min\bigl\{\frac{n}{2d} - 1, \frac{\sqrt{d}}{2}\sqrt{1 - 2d/n}\bigr\}$.
- **Product Lemma**: $(1 + \lambda_2) \lvert \lambda_n \rvert \ge d/4$ for all $d$-regular graphs on $n \ge 2$ vertices with $G \neq K_n$ and $1 \le d \le n/2$.
- **Schur-Product Matrix Bound**: Positive semidefiniteness of $M = (1 - \alpha)I - \beta A + \alpha J$ and of its entrywise Hadamard square $M \circ M$ via the Schur product theorem, yielding $\lambda_2 \ge (\varepsilon/4)^{1/3} d^{1/3} - 1$ for $1 \le d \le (1/2 - \varepsilon)n$.
- **Sharpness & Regime Witnesses**: Verification that balanced complete bipartite graphs $K_{m,m}$ ($m \ge 2$, $n = 2m$, $d = m = n/2$) have $\lambda_2 = 0$, alongside concrete regular graphs inhabiting each of the three degree regimes.

## Module Structure

| Paper Section / Label | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2 (`\label{equ:sum1}`–`\label{equ:sum3}`) | `Papers/arxiv_2311_07629/SpectralMoments.lean` | `sum_abs_neg_adjEigenvalues_eq`, `le_sum_sq_neg_adjEigenvalues`, `sum_cube_abs_neg_adjEigenvalues_le`, `sq_sum_sq_le_sum_mul_sum_cube`, `second_eigenvalue_ge_min_bound`, `one_add_second_eigenvalue_mul_abs_last_ge` |
| Section 2 (Schur product on $M = (1-\alpha)I - \beta A + \alpha J$) | `Papers/arxiv_2311_07629/HadamardMatrixBound.lean` | `schurTestMatrix`, `hadamard_schurTestMatrix_self`, `posSemidef_schurTestMatrix`, `posSemidef_hadamard_schurTestMatrix`, `hadamard_schurTestMatrix_mulVec_one`, `hadamard_schurTestMatrix_mulVec_eigenvector`, `second_eigenvalue_ge_of_le_half_sub_eps` |
| Section 1 (`\label{thm:main}`, $d = n/2$ sharpness) | `Papers/arxiv_2311_07629/MainTheorem.lean` | `secondEigenvalueErrorTerm`, `tendsto_secondEigenvalueErrorTerm`, `second_eigenvalue_regular_graph`, `second_eigenvalue_regular_graph_piecewise`, `completeEquipartiteGraph_two_second_eigenvalue`, `regime_one_witness`, `regime_two_witness`, `regime_three_witness` |
| Root umbrella | `Papers/arxiv_2311_07629/` | Re-exports all three submodules under `Papers.arxiv_2311_07629` |
