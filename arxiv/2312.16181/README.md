# On Generalized Li-Yau Inequalities

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Li-Chang Hung, *On generalized Li-Yau inequalities* (`arXiv:2312.16181`).

## Formalization Notes

The notes below record two off-diagonal index-pair counting discrepancies in Theorem 2.2 of Li-Chang Hung, *On generalized Li-Yau inequalities*, `arXiv:2312.16181` (`Li-Yau_inequality_Proceedings_AMS.tex`), together with the sharp amended statements and compiling counterexamples in `Papers.arxiv_2312_16181.Counterexamples`.

### 1. Off-Diagonal Pair Count in the Constant Term of Theorem 2.2

- **Source location**: `Li-Yau_inequality_Proceedings_AMS.tex`, Theorem 2.2 (line 1121) and Step (2) of its proof (lines 1308, 1730, 1758, 1810–1811).
- **Note**: When summing the fourth-order mixed derivative identity (Lemma 1.2(f)) over all $n(n - 1)$ ordered off-diagonal pairs $(i, j) \in \{1, \dots, n\}^2$ with $i \neq j$, the constant numerator term $4t^2$ sums to $4n(n - 1)t^2$ rather than $4t^2$:
  $$\sum_{\substack{i,j=1 \\ i\neq j}}^n \frac{((x_i - y_i)^2 - 2t)((x_j - y_j)^2 - 2t)}{16t^4} = \frac{4n(n - 1)t^2 - 4(n - 1)t|x - y|^2 + \sum_{i \neq j}(x_i - y_i)^2(x_j - y_j)^2}{16t^4}.$$
  Carrying $4t^2$ instead of $4n(n - 1)t^2$ into $C = 12n + 4n(n - 1)k_1 + 4n^2 k_3$ yields the lower-bound factor $3n + k_1 + n^2 k_3 - \frac{n(3 + (n - 1)k_1 + n k_3)^2}{1 + n(k_2 + k_3)}$ in line 1121, which overestimates the true minimum when $n = 1$ and $k_1 > 0$ (since $n(n - 1) = 0 \neq 1$).
- **Counterexample (`Papers.arxiv_2312_16181.counterexample_paper_rhs_dim_one`)**: For $n = 1$, $x = 0$, $t = 1$, and $(k_1, k_2, k_3, k_4) = (1, 0, 0, -1)$ (which satisfies all parameter inequalities in Theorem 2.2), taking the shifted heat kernel initial datum $g(y) = K_{1/20}(y - \sqrt{6} e_0) \in C(\mathbb{R}) \cap L^\infty(\mathbb{R})$ gives $u(x, 1) = K_{21/20}(x - \sqrt{6} e_0)$ and
  $$\frac{u_{x_1 x_1 x_1 x_1}(0, 1)}{u(0, 1)} = -\frac{263700}{194481} < -\frac{5}{4},$$
  whereas the literal right-hand side in line 1121 evaluates to $-\frac{5}{4}$.
- **Formalization**: Replacing $3n + k_1 + n^2 k_3$ by $3n + n(n - 1)k_1 + n^2 k_3$ gives the valid bound for all $n \ge 1$ (`Papers.arxiv_2312_16181.fourth_order_li_yau_inequality`). Moreover, for $n \ge 2$, since $k_1 \ge -n(n - 1)k_4 \ge 0$ implies $n(n - 1)k_1 \ge k_1$, the literal right-hand side in line 1121 still holds (`Papers.arxiv_2312_16181.fourth_order_li_yau_inequality_paper_rhs_of_two_le`).

### 2. Cauchy–Schwarz Factor in Step (5) and Parameter Condition $k_1 \ge -n(n - 1)k_4$

- **Source location**: `Li-Yau_inequality_Proceedings_AMS.tex`, Theorem 2.2 hypothesis (line 1132) and Step (5) of its proof (lines 1583, 1751, 1774, 1783, 1795).
- **Note**: In Step (5), the sum $\sum_{i,j=1,\, i \neq j}^n |x_i - y_i||x_j - y_j|$ contains $n(n - 1)$ summands (agreeing with $n$ only when $n = 2$), so Cauchy–Schwarz gives
  $$\left(\sum_{\substack{i,j=1 \\ i\neq j}}^n |x_i - y_i||x_j - y_j|\right)^2 \le n(n - 1) \sum_{\substack{i,j=1 \\ i\neq j}}^n (x_i - y_i)^2 (x_j - y_j)^2$$
  rather than $n \sum_{i \neq j}(x_i - y_i)^2(x_j - y_j)^2$. Consequently, nonnegativity of the quadratic off-diagonal cross term $(k_1 + n(n - 1)k_4)\sum_{i \neq j}(x_i - y_i)^2(x_j - y_j)^2$ requires $k_1 \ge -n(n - 1)k_4$ rather than $k_1 \ge -n k_4$.
- **Counterexample (`Papers.arxiv_2312_16181.counterexample_paper_coeff_cond_dim_three`)**: For $n = 3$, $x = 0$, $t = 1$, and $(k_1, k_2, k_3, k_4) = (3, 0, 0, -1)$ (which satisfies $k_1 = 3 \ge -3(-1) = -n k_4$, while violating $k_1 \ge -n(n - 1)k_4 = 6$), taking $g(y) = K_1(y - (10, 10, 10)) \in C(\mathbb{R}^3) \cap L^\infty(\mathbb{R}^3)$ gives $u(x, 1) = K_2(x - (10, 10, 10))$ and left-hand side equal to $-\frac{5349}{8} < -\frac{231}{4}$, whereas the right-hand side in line 1121 evaluates to $-\frac{231}{4}$.
- **Formalization**: Strengthening line 1132 to $k_1 \ge -n(n - 1)k_4$ (which coincides with $k_1 \ge -2 k_4$ at $n = 2$, see `Papers.arxiv_2312_16181.fourth_order_li_yau_inequality_dim_two`) makes Theorem 2.2 hold unconditionally for all $n \ge 1$ (`Papers.arxiv_2312_16181.fourth_order_li_yau_inequality`).

## Source & Attribution

- **Title**: *On generalized Li-Yau inequalities*
- **Author(s)**: Li-Chang Hung
- **Copyright**: Copyright © 2023 Li-Chang Hung (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16181 (`arXiv:2312.16181v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All proofs are verified in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.
- Every formalizable result in `Li-Yau_inequality_Proceedings_AMS.tex` (`arXiv:2312.16181`) is formalized on `EuclideanSpace ℝ (Fin n)` using `TauCeti.heatKernel` (`TauCeti.Analysis.PDE.HeatKernel.Basic`), with all project declarations placed strictly inside `namespace Papers.arxiv_2312_16181`.
- Theorem 2.2 is formalized in its sharp amended form (`fourth_order_li_yau_inequality`), correcting two off-diagonal pair-count factors $n(n-1)$ in `arXiv:2312.16181`; explicit counterexamples for the un-amended statements in dimensions $n = 1$ and $n = 3$ are proved in `Papers.arxiv_2312_16181.Counterexamples` and documented in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2312_16181/`](Papers/arxiv_2312_16181/) | Top-level umbrella module exporting all paper formalization leaves |
| [`Papers/arxiv-2312.16181/Jensen.lean`](Papers/arxiv_2312_16181/Jensen.lean) | Weighted $L^p$ Jensen inequality via Hölder's inequality (`jensen_abs_mul_le`, Lemma 1.1) and quadratic weight specialization (`sq_integral_mul_le_integral_sq_mul`) |
| [`Papers/arxiv-2312.16181/HeatDerivatives.lean`](Papers/arxiv_2312_16181/HeatDerivatives.lean) | Heat equation representation formula (`heatRep`), positivity (`heatRep_pos`), normalized Gaussian weight (`heatWeight`), and first- through fourth-order spatial derivative identities (`heatRep_deriv_div` through `heatRep_deriv4_offdiag_div`, Lemma 1.2(a)–(f)) |
| [`Papers/arxiv-2312.16181/GeneralizedLiYau.lean`](Papers/arxiv_2312_16181/GeneralizedLiYau.lean) | Generalized second-order Li-Yau inequality (`generalized_li_yau_inequality`, Theorem 2.1), intermediate integral estimates, and classical Li-Yau corollary $\Delta \log u \ge -n/(2t)$ (`classical_li_yau_laplacian_log`) |
| [`Papers/arxiv-2312.16181/FourthOrderLiYau.lean`](Papers/arxiv_2312_16181/FourthOrderLiYau.lean) | Sharp fourth-order Li-Yau inequality for all $n \ge 1$ (`fourth_order_li_yau_inequality`, Theorem 2.2), intermediate fourth-order bounds, $n = 2$ specialization (`fourth_order_li_yau_inequality_dim_two`), and $n \ge 2$ literal right-hand side bound (`fourth_order_li_yau_inequality_paper_rhs_of_two_le`) |
| [`Papers/arxiv-2312.16181/Counterexamples.lean`](Papers/arxiv_2312_16181/Counterexamples.lean) | Explicit shifted heat-kernel counterexamples disproving the un-repaired $n = 1$ literal right-hand side (`counterexample_paper_rhs_dim_one`) and $n = 3$ condition $k_1 \ge -n k_4$ (`counterexample_paper_coeff_cond_dim_three`) |
| `## Formalization Notes` | Statement discrepancies and formalization notes for `arXiv:2312.16181` |
