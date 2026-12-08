# Multiplicative Topological Indices: Analytical Properties and Application to Random Networks (`arXiv:2306.02511v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), `sorry`-free, with zero `megatheorem` axioms and zero open-conjecture hypotheses.

## Formalization Notes

1. **Section 2, Theorem 3 (`multiplicative_v5.tex`, lines 388–408)**:
   - **Note**: The theorem statement assumes $a_V \le F_V(d_u) \le b_V$ for all $u \in V(G)$ and $a_E \le F_E(d_u, d_v) \le b_E$ for all $uv \in E(G)$, while stating the conclusions
     $$\frac{1}{n}\, X_{\Sigma, F_V}(G) \le e^{a_V} + e^{b_V} - \frac{e^{a_V + b_V}}{X_{\Pi, F_V}(G)^{1/n}}, \qquad \frac{1}{m}\, X_{\Sigma, F_E}(G) \le e^{a_E} + e^{b_E} - \frac{e^{a_E + b_E}}{X_{\Pi, F_E}(G)^{1/m}}.$$
     In the proof (`multiplicative_v5.tex`, lines 413–424), Theorem 2 is applied to $\ln F_V(d_u)$ and $\ln F_E(d_u, d_v)$ on $[a_V, b_V]$ and $[a_E, b_E]$, which requires $a_V \le \ln F_V(d_u) \le b_V$ and $a_E \le \ln F_E(d_u, d_v) \le b_E$ (or, equivalently, replacing $e^{a_V}, e^{b_V}$ by $a_V, b_V$ when $0 < a_V \le F_V(d_u) \le b_V$).
   - **Counterexample**: Taking $G = K_2$ (`⊤ : SimpleGraph (Fin 2)`), $a_V = b_V = a_E = b_E = 1$, and $F_V(d) = F_E(d_1, d_2) = 1$, all hypotheses of the printed statement hold ($1 \le 1 \le 1$), whereas both conclusion inequalities reduce to $1 \le 2e - e^2$, which is false since $(e - 1)^2 > 0$. Formalized in `Papers.arxiv_2306_02511.theorem_two_literal_counterexample` (`Papers/arxiv-2306.02511/IndexInequalities.lean`).
   - **Amended Statements**: Proved in both equivalent sharp forms in `Papers/arxiv-2306.02511/IndexInequalities.lean`:
     - Logarithmic bounds (`0 < F` and $a \le \ln F \le b$): `Papers.arxiv_2306_02511.converse_amgm_vertex_of_log_bounds` and `Papers.arxiv_2306_02511.converse_amgm_edge_of_log_bounds`.
     - Direct positive bounds ($0 < a \le F \le b$ with $a, b$ in place of $e^a, e^b$): `Papers.arxiv_2306_02511.converse_amgm_vertex_of_bounds` and `Papers.arxiv_2306_02511.converse_amgm_edge_of_bounds`.

2. **Section 2, Theorem 7 (`multiplicative_v5.tex`, lines 515–547)**:
   - **Note**: The theorem statement writes $X_{\Sigma, F_V}(G) \le X_{\Pi, F_V}(G) + n - 1$ and $X_{\Sigma, F_E}(G) \le X_{\Pi, F_E}(G) + m - 1$ without an explicit lower bound on $F_V$ or $F_E$. In the proof, Proposition 6 (`unweighted_petrovic_le`) is applied to $\varphi(x) = e^x$ on $[0, a]$ with $t_i = \ln F_V(d_u)$ (respectively $\ln F_E(d_u, d_v)$), which requires $t_i \ge 0$, i.e., $F_V(d_u) \ge 1$ and $F_E(d_u, d_v) \ge 1$.
   - When $F$ takes values both below and above $1$, the inequality can fail: for example, for the multiplicative inverse degree index $ID_\Pi$ on the path graph $P_4$ (degrees $1, 2, 2, 1$, $m = 3$ edges), the edge weights are $5/4$, $1/2$, and $5/4$, giving $X_{\Sigma, F_E}(P_4) = 3 > 89/32 = 25/32 + 2 = X_{\Pi, F_E}(P_4) + m - 1$.
   - Accordingly, `Papers.arxiv_2306_02511.petrovic_vertex_sum_le_prod` and `Papers.arxiv_2306_02511.petrovic_edge_sum_le_prod` (`Papers/arxiv-2306.02511/IndexInequalities.lean`) include the hypotheses $1 \le F_V(d_u)$ and $1 \le F_E(d_u, d_v)$.

## Source & Attribution

- **Title**: *Multiplicative topological indices: Analytical properties and application to random networks*
- **Authors**: R. Aguilar-Sanchez, J. A. Mendez-Bermudez, Jose M. Rodriguez, Jose M. Sigarreta
- **arXiv**: [`arXiv:2306.02511`](https://arxiv.org/abs/2306.02511) (formalized version: `arXiv:2306.02511v1`, `multiplicative_v5.tex`)
- **Copyright & License**: Original paper copyright (c) 2023 the author(s), distributed under the Creative Commons Attribution 4.0 International License ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); full legal text at https://creativecommons.org/licenses/by/4.0/legalcode), provided without warranties.
- **Adaptation Notice**: This formalization is an AI-generated Lean 4 adaptation translating and proving the mathematical definitions, lemmas, propositions, and theorems of the source article. No endorsement by the original authors is implied.

## Scope

- **Formalized**: All mathematical definitions, auxiliary convex inequalities, graph-theoretic inequalities, and analytical random-network scaling laws in Sections 1–4 of `arXiv:2306.02511v1` are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Out of formal scope**: The numerical Monte Carlo ensemble simulations plotted in Figures 1–7 (Sections 3–4) are empirical visualizations rather than deductive theorem claims and lie outside the formal scope.
- **Note**: Theorem 3 (`multiplicative_v5.tex` lines 388–408) omits $\ln$ in its hypothesis and Theorem 7 (`multiplicative_v5.tex` lines 515–547) requires $1 \le F$; see `## Formalization Notes` for details, the $K_2$ counterexample, and the sharp amended statements.

## Module Structure

| Module | Paper Section(s) | Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv-2306.02511/Indices.lean`](Papers/arxiv_2306_02511/Indices.lean) | Sections 1, 2 & 4 | General vertex/edge degree sums and products ($X_{\Sigma, F}, X_{\Pi, F}$), additive indices ($H, \chi, ID$), multiplicative indices ($NK, \Pi_1, R_\Pi, H_\Pi, \chi_\Pi, ID_\Pi, GA_\Pi$), positivity, and logarithmic identities. |
| [`Papers/arxiv-2306.02511/ConvexInequalities.lean`](Papers/arxiv_2306_02511/ConvexInequalities.lean) | Section 2 | Reflection Jensen integral inequality (`Theorem 2`), Kober's sharp sum-of-square-roots bounds (`Lemma 1`), weighted Petrović inequality (`Theorem 5`), and unweighted Petrović inequality (`Proposition 6`). |
| [`Papers/arxiv-2306.02511/IndexInequalities.lean`](Papers/arxiv_2306_02511/IndexInequalities.lean) | Section 2 | AM-GM inequalities (`Proposition 1`), converse AM-GM bounds and $K_2$ counterexample (`Theorem 3`), Kober quadratic index bounds (`Theorem 4`), Petrović linear upper bounds (`Theorem 7`), and exponential-logarithm lower bounds (`Theorem 8`). |
| [`Papers/arxiv-2306.02511/RandomNetworks.lean`](Papers/arxiv_2306_02511/RandomNetworks.lean) | Sections 3 & 4 | Exact regular-graph normalized logarithmic realizations (Eqs. 18–25), Erdős–Rényi $G(n,p)$ expected degree (Eq. 17), unit-square random geometric graph connection probability $g(r)$ (Eqs. 26–27), complete bipartite graph realizations (Eqs. 36–42), and equal-size bipartite scaling universality (Eq. 43). |
| [`Papers/arxiv_2306_02511/`](Papers/arxiv_2306_02511/) | All | Top-level public re-export module for `Papers.arxiv_2306_02511`. |
