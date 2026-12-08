# Formalization of *Sum of squares decomposition of positive polynomials with rational coefficients* (`arXiv:2312.16801v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Santiago Laplagne's paper constructs and theorems proving that there exists a strictly positive rational quartic in $8$ variables that is a sum of squares over $\mathbb{R}$ (in fact, over $\mathbb{Q}(\sqrt[3]{2})$) but not over $\mathbb{Q}$, and whose complex projective hypersurface is nonsingular—answering the second and third parts of Claus Scheiderer's Open Question 5.1.

## Formalization Notes

Target source: Santiago Laplagne, *"Sum of squares decomposition of positive polynomials with rational coefficients"*, `arXiv:2312.16801v1` (`nonRatStrictrlyPositive-arxiv.tex`, compiled body lines 108–361 prior to `\end{document}`).

### 1. Typographical $+2$ Offset in the Kernel Generators $u_5$ and $u_6$ (Section 3.1)

- **Source location**: `arXiv:2312.16801v1`, Section 3.1, display of the second set of kernel generators on lines 239–240.
- **Note**: The printed first coordinates of $u_5$ and $u_6$ (corresponding to the monomial $x_0^2$) carry an extra $+2$ term:
  $$u_5 = \left(\alpha^2 + 2\alpha + 2\beta + 2,\; 0,\; 0,\; 0,\; \frac{\alpha^2 - 4\alpha}{4\alpha^2 - 2},\; 0,\; 1,\; 0,\; 0,\; 0\right)_{\mathcal{M}_{\mathbf{x}}},$$
  $$u_6 = \left(-\alpha + 2,\; 0,\; 0,\; 0,\; \frac{-\alpha + 4}{4\alpha^2 - 2},\; 1,\; 0,\; 0,\; 0,\; 0\right)_{\mathcal{M}_{\mathbf{x}}}.$$
  Because $\ell_{\mathbf{x}} \in \Sigma_{4,4}^*$ vanishes on $f = p_1^2 + p_2^2 + p_3^2$, the summands $p_1, p_2, p_3$ must lie in $\ker(\mathsf{Q}_{\mathbf{x}}) = \langle u_1, \dots, u_6 \rangle$. With the $+2$ offset present in $u_6$, $p_1$ does not lie in the span of the printed vectors (its $x_0^2$ coefficient $-4\alpha^2 + 4\alpha - 2$ differs by $-4$ from $-2 u_3 + 2 u_4 - 2 u_6$ under the printed $u_6$, and similarly $p_2$ differs by $+4$). Moreover, the cancellation step in the proof of the kernel lemma (line 259, setting $c_6 = -c_3$ in $c_3 u_3 + c_6 u_6$ to cancel $\alpha$ in the first coordinate) matches $u_6$ with first coordinate $-\alpha$ rather than $-\alpha + 2$. Removing $+2$ from the first coordinates of $u_5$ and $u_6$ gives the exact generators of $\ker(\mathsf{Q}_{\mathbf{x}})$.
- **Formal counterexample (`Papers/arxiv_2312_16801/Block1.lean`)**: `LaplagneSOS.p1Vec_notMem_span_uPrinted` proves
  $$\mathrm{coordVecX}(p_1) \notin \mathrm{span}_{\mathbb{R}}(\mathrm{Set.range}(\mathrm{uPrinted})),$$
  constructed on the exact polynomials `p1Poly` and coordinate vectors `uPrinted` in `MvPolynomial (Fin 4) ℝ` and `Fin 10 → ℝ` (while `LaplagneSOS.span_uPrinted_inter_rat_eq_zero` confirms that the lemma $W \cap \mathbb{Q}^{10} = \{0\}$ still holds for the printed vectors).
- **Amended formalization (`Papers/arxiv_2312_16801/Block1.lean`)**: `LaplagneSOS.uVec` defines the corrected kernel generators (without the $+2$ offset in $u_5$ and $u_6$), and `LaplagneSOS.p1Vec_mem_span_uVec`, `LaplagneSOS.p2Vec_mem_span_uVec`, `LaplagneSOS.p3Vec_mem_span_uVec`, `LaplagneSOS.ellX_sq_eq_zero_iff`, `LaplagneSOS.span_uVec_inter_rat_eq_zero`, and `LaplagneSOS.fPoly_not_isSumSq_rat` verify that $p_1, p_2, p_3 \in \ker(\mathsf{Q}_{\mathbf{x}}) = \langle \mathrm{uVec} \rangle$ and complete the obstruction proof.

## Source & Attribution

- **Title**: *Sum of squares decomposition of positive polynomials with rational coefficients*
- **Author / Creator**: Santiago Laplagne
- **Source & Version**: [`arXiv:2312.16801v1`](https://arxiv.org/abs/2312.16801) (`arXiv:2312.16801v1`; published in *Journal of Pure and Applied Algebra*, 2024-07-01, DOI: [`10.1016/j.jpaa.2024.107631`](https://doi.org/10.1016/j.jpaa.2024.107631))
- **Copyright Notice**: Copyright © 2023–2024 Santiago Laplagne (retained under the source license; no explicit verbatim copyright notice appears in the compiled preprint source).
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — deed: https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The source work and this adaptation are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0).
- **Modification / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2312_16801/`, `Papers/arxiv_2312_16801/*.lean`) and documentation (`README.md`) are an AI-generated adaptation and formal verification derived from the compiled LaTeX preprint `arXiv:2312.16801v1`.
- **Non-Endorsement Notice**: No endorsement by the original author or publisher of this formalization or adaptation is implied.

## Verification Scope

- **Scope**: Formalizes all theorems, propositions, lemmas, and constructions in the compiled body of `nonRatStrictrlyPositive-arxiv.tex` (Sections 1–4 prior to `\end{document}`), together with the underlying rational Gram-matrix theory in [`PaperLib.Optimization.SumOfSquares.RationalGram`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/SumOfSquares/RationalGram.lean).
- **Discrepancy Note**: Section 3.1 contains a typographical $+2$ offset in the printed first coordinates of the kernel generators $u_5, u_6$ (lines 239–240), documented and verified with a counterexample in `## Formalization Notes`. Minor notational slips in the source (an extra 11th trailing zero entry printed on the 10-element vector $p_3$ and $4 o_1 + 4 \alpha o_2$ for $4 u_1 + 4 \alpha u_2$ on line 230, writing $g(\mathbf{x}, \mathbf{y})$ for $g(\mathbf{y})$ on line 310, and writing $f$ for $h$ inside the Section 4 Jacobian radical display on line 348) are normalized directly to the unambiguous objects in the formalization.

## Module Overview

| Module | Contents |
|:--- |:--- |
| [`PaperLib.Optimization.SumOfSquares.RationalGram`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/SumOfSquares/RationalGram.lean) | Openness of real `PosDef`, Hillar's rational density theorem, Schur-complement $U^\top D U$ factorization, Lagrange four-squares extraction for `IsSumSq` |
| [`Papers.arxiv_2312_16801.Block1`](Papers/arxiv_2312_16801/Block1.lean) | Section 3.1: cubic/sextic scalars $\alpha = \sqrt[3]{2}$ and $\beta$, first block $f = p_1^2 + p_2^2 + p_3^2$, nonvanishing for $x_2 = 0$, dual functional $\ell_{\mathbf{x}}$, PSD matrix $\mathsf{Q}_{\mathbf{x}}$, PD slice $A_{\mathbf{x}}$, `fPoly_not_isSumSq_rat` |
| [`Papers.arxiv_2312_16801.Block2`](Papers/arxiv_2312_16801/Block2.lean) | Section 3.2: strictly positive quartic $g = q_1^2 + q_2^2 + q_3^2 + q_4^2 \in \partial\Sigma_{4,4}$, rank-6 dual functional $\ell_{\mathbf{y}}$, matrix $\mathsf{Q}_{\mathbf{y}}$, PD slice $A_{\mathbf{y}}$, Gram-matrix singularity |
| [`Papers.arxiv_2312_16801.NonsingularGroebner`](Papers/arxiv_2312_16801/NonsingularGroebner.lean) | Section 4: 13-step certified integer Gröbner basis derivation for $(\partial g / \partial y_0, \partial g / \partial y_1, \partial g / \partial y_3)\vert_{y_2 = 1}$ in characteristic $0$ |
| [`Papers.arxiv_2312_16801.NonsingularData`](Papers/arxiv_2312_16801/NonsingularData.lean) | Section 4: $5$-local $\mathbb{Z}_{(5)}$ multiplication matrices and $\mathbb{Z}/5\mathbb{Z}$ invertibility certificates ruling out $u \in \{0, 1\}$ and the $x$-side degree-3 and degree-5 eliminants |
| [`Papers.arxiv_2312_16801.Nonsingular`](Papers/arxiv_2312_16801/Nonsingular.lean) | Section 4: projective nonsingularity of $\{h = 0\} \subset \mathbb{P}^7$ over every characteristic-$0$ field and $\mathbb{C}$, radical Jacobian ideal equalities over $\mathbb{C}$ and $\mathbb{Q}$, common-zero exclusion for factors |
| [`Papers.arxiv_2312_16801.MainTheorem`](Papers/arxiv_2312_16801/MainTheorem.lean) | Section 2 & 3.3: Hillar boundary criterion, glued quartic $h = f + g + (x_2^2 - y_2^2)^2$, strict positivity, $8$-square $\mathbb{Q}(\sqrt[3]{2})$-SOS decomposition, dual functional $\ell_{\mathbf{xy}}$, `hPoly_not_isSumSq_rat`, and Scheiderer Open Questions 5.1(2)–(3) |
| [`Papers.arxiv_2312_16801`](Papers/arxiv_2312_16801/) | Root umbrella module exporting the complete formalization |

## Source Correspondence

| Source Reference (`arXiv:2312.16801v1`) | Lean Declarations |
|:--- |:--- |
| Section 2: Hillar's Theorem (`Theorem 1.2`) and SOS boundary | `Optimization.SumOfSquares.exists_rat_posDef_homGramPolyOver_of_real_posDef`, `Optimization.SumOfSquares.isSumSq_of_exists_real_posDef_homGramPolyOver`, `LaplagneSOS.hillar_rational_gram_of_real_posDef`, `LaplagneSOS.hillar_rational_bounded_gram_of_real_posDef`, `LaplagneSOS.not_exists_invertible_real_gram_of_not_isSumSq_rat` |
| Section 3.1: $f$, $\alpha$, $\beta$, roots, dual form $\ell_{\mathbf{x}}$, kernel $W \cap \mathbb{Q}^{10} = \{0\}$ | `LaplagneSOS.alpha`, `LaplagneSOS.beta`, `LaplagneSOS.one_alpha_alphaSq_linIndep`, `LaplagneSOS.beta_notMem_qAlpha`, `LaplagneSOS.fPoly_map_real_eq_sum_sq`, `LaplagneSOS.fPoly_eval_r2_eq_zero`, `LaplagneSOS.fPoly_no_real_root_with_x2_zero`, `LaplagneSOS.span_uVec_inter_rat_eq_zero`, `LaplagneSOS.matQX_posSemidef`, `LaplagneSOS.matAX_posDef`, `LaplagneSOS.ellX_sq_eq_zero_iff` |
| Section 3.1: $f$ is not a $\mathbb{Q}$-SOS | `LaplagneSOS.fPoly_not_isSumSq_rat` |
| Section 3.2: strictly positive $g \in \partial\Sigma_{4,4}$ and $\mathsf{Q}_{\mathbf{y}}$ | `LaplagneSOS.gPoly`, `LaplagneSOS.gPoly_isSumSq_rat`, `LaplagneSOS.gPoly_strictly_positive`, `LaplagneSOS.matQY_eq_paperMatrix`, `LaplagneSOS.matQY_posSemidef`, `LaplagneSOS.ellY_sq_eq_zero_iff`, `LaplagneSOS.matAY_posDef`, `LaplagneSOS.gPoly_gram_not_isUnit` |
| Section 3.3 Main Theorem (`h = f + g + r^2`) | `LaplagneSOS.hPoly_eq_fPoly_add_gPoly_add_rPoly_sq`, `LaplagneSOS.hPoly_strictly_positive`, `LaplagneSOS.hPoly_eq_sum_eight_sq_qAlpha`, `LaplagneSOS.hPoly_isSumSq_real`, `LaplagneSOS.ellXY_sq_nonneg`, `LaplagneSOS.ellXY_sq_eq_zero_iff`, `LaplagneSOS.hPoly_not_isSumSq_rat`, `LaplagneSOS.hPoly_gram_not_isUnit`, `LaplagneSOS.hPoly_main_theorem` |
| Section 4 & Section 1: nonsingular hypersurface & Scheiderer 5.1(2)–(3) | `LaplagneSOS.ySideGroebner_sum_eq`, `LaplagneSOS.ySide_no_root`, `LaplagneSOS.hPoly_nonsingular_charZero`, `LaplagneSOS.hPoly_nonsingular_complex`, `LaplagneSOS.hPoly_radical_jacobianIdeal_complex`, `LaplagneSOS.hPoly_radical_jacobianIdeal_rat`, `LaplagneSOS.hPoly_no_common_zero_of_mul`, `LaplagneSOS.exists_strictly_positive_nonsingular_real_sos_not_rat_sos` |
