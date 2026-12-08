# Bilingualism beyond a transitional state and its societal stability

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model and dynamical analysis in `arXiv:2306.09041v1`.

## Source & Attribution

- **Title**: Bilingualism beyond a transitional state and its societal stability
- **Authors**: Chami Kariyapperuma, Kushani De Silva
- **Copyright**: Copyright © 2023 the author(s), retained under the terms of the source license.
- **Source**: [https://arxiv.org/abs/2306.09041](https://arxiv.org/abs/2306.09041) (`arXiv:2306.09041v1`, math.DS, 2023-06-15)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work and this adapted formalization are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_09041/`, `Papers/arxiv_2306_09041/*.lean`) and this `README.md` are an AI-generated formalization adapted from the source preprint `arXiv:2306.09041v1`, translating its definitions, theorems, and stability arguments into Lean 4 and documenting verified formalization notes and counterexamples below. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Overview

Sections 1–2 of `LD_preprint.tex` (`arXiv:2306.09041v1`) are literature-review prose; all formal mathematical definitions, global forward well-posedness, equilibria, Jacobian stability analyses, asymptotic limits, coexistence Lyapunov theorems, and bistable basin-of-attraction results from Sections 3–5 and Appendices 1–2 are formalized across the modules below inside `namespace Papers.arxiv_2306_09041`:

| Module | Source correspondence | Key declarations |
| :--- | :--- | :--- |
| `Defs` | Sections 3–4, Eqs. `(8)`–`(13)` | `mutuality`, `bilingualStatus`, `ModelParams`, `simulationParams`, `transitionProb`, `rhsM1`, `rhsM2`, `rhsB`, `vecField`, `reducedVecField`, `simplex`, `openSimplex`, `mem_simplex_iff`, `mem_openSimplex_iff` |
| `Foundations` | Sections 3–4, Eqs. `(8)`–`(13)`, Tables 3–5 | `mutuality_comm`, `table4_mutuality`, `bilingualStatus_pos`, `bilingualStatus_le_add`, `bilingualStatus_perfect`, `ModelParams.ofCompetencies`, `coexistenceWitnessParams`, `bistableWitnessParams`, `vecField_sum_zero`, `writtenEq13_not_conserved` |
| `Proposition1` | Appendix 1.1, Proposition 1, Eqs. `(18)`–`(29)` | `jacobian3D`, `jacobian2D`, `charpoly_jacobian3D_eq`, `aeval_charpoly_jacobian3D_eq_zero_iff`, `trace_jacobian3D_eq_trace_jacobian2D`, `embedSimplex`, `hasFDerivAt_reducedSystem`, `writtenCharpoly_ne_trueCharpoly` |
| `Equilibria` | Section 4, , Eq. `(31)` | `deltaExp`, `mul_deltaExp_eq_one`, `eqE1`–`eqE7`, `vecField_eqE1`–`vecField_eqE7`, `interior_equilibrium_unique`, `no_interior_equilibrium_at_threshold`, `simplex_equilibrium_classification`, `rhsB_eq_zero_iff_of_openSimplex` |
| `EquilibriumAsymptotics` | Sections 4.1–4.3, Appendix 2.4 | `eqE7_strictMono_b_sB`, `eqE7_strictAnti_m1_sB`, `eqE7_strictAnti_m2_sB`, `eqE6_strictMono_b_sB`, `eqE6_strictAnti_m2_sB`, `tendsto_eqE7_eqE3`, `tendsto_eqE6_eqE3`, `tendsto_eqE7_eqE2`, `tendsto_eqE7_eqE1`, `tendsto_eqE6_eqE2`, `appendix2_4_counterexample` |
| `WellPosedness` | Sections 3.3 & 4, Eqs. `(11)`–`(13)` | `contDiff_vecField`, `locallyLipschitz_vecField`, `isCompact_simplex`, `localSol_mem_simplex`, `localSol_mem_openSimplex`, `globalSol_sum_one`, `globalSol_mem_openSimplex`, `isPositivelyInvariant_openSimplex`, `existsUnique_globalForwardODESol_openSimplex` |
| `JacobianStability` | Section 4.1, Eq. `(14)`, Appendix 1.2 | `hasFDerivAt_vecField`, `hasFDerivAt_reducedVecField`, `jacobian2DE7`, `det_jacobian2DE7_pos`, `trace_jacobian2DE7_neg_iff`, `isHurwitzStable_jacobian2DE7_iff`, `isLocallyAsymptoticallyStable_reducedVecField_eqE7`, `trace_jacobian2DE7_pos_of_gt`, `writtenEq14_sign_iff`, `writtenJ7_ne_trueJacobian` |
| `BoundaryStability` | Section 4.2, Appendices 2.1–2.3 | `subJacobianE6`, `subJacobianE5`, `trace_subJacobianE6_neg_iff`, `trace_subJacobianE5_neg_iff`, `rhsM1_pos_near_eqE6`, `rhsM2_pos_near_eqE5`, `hasFDerivAt_reducedVecField_eqE4_of_one_lt_alpha`, `jacobian2DE4AlphaOne`, `hasFDerivAt_reducedVecField_eqE4_of_alpha_eq_one`, `jacobian2DE4AlphaOne_ne_zero`, `writtenApp21_sign_iff`, `writtenApp22_sign_iff` |
| `CoexistenceInvariantBox` | Sections 4.1–4.3 | `flow_eq_factor_of_lt`, `flow_eq_factor_of_gt`, `localSol_mem_invariantBox_of_lt`, `globalSol_mem_invariantBox_of_lt`, `isLyapunovStable_vecField_eqE7` |
| `PhasePortrait` | Sections 4.1–4.3, Figs. 2–7 | `lyapunovV`, `tendsto_eqE7_of_lt`, `exists_globalSol_tendsto_eqE7_of_lt`, `isGloballyAsymptoticallyStableIn_openSimplex_eqE7` |
| `CoexistenceWitnesses` | Sections 4.1–4.3, Figs. 2, 4–7 | `coexistence_global_witness_fig2`, `coexistence_global_witness_fig4`, `coexistence_global_witness_fig5`, `coexistence_global_witness_fig6`, `coexistence_global_witness_fig7` |
| `BistableBasins` | Section 4.4, Fig. 8 | `basinE3`, `basinE4`, `basinE3_mono_sB`, `tendsto_eqE3_of_mem_basinE3`, `exists_limit_eqE4_of_mem_basinE4` |
| `BistableLyapunov` | Section 4.4, Fig. 8 | `exists_globalSol_tendsto_eqE3_of_mem_basinE3`, `exists_globalSol_limit_eqE4_of_mem_basinE4`, `distinct_limits_on_eqE4`, `bistableLyapunovW`, `bistableLyapunovW_deriv_nonneg`, `bistable_witness_fig8` |

## Formalization Notes

Each note below concerns compiled LaTeX in `LD_preprint.tex` (`arXiv:2306.09041v1`, preceding `\end{document}` on line 757) and documents a mathematical discrepancy between a printed expression or numerical-simulation interpretation and the exact analytical behavior of the ODE system defined by Eqs. `\eqref{ref:model_eq_1}`–`\eqref{trans_prob_func}`, accompanied by a compiling Lean counterexample on valid model parameters and a proof of the repaired result:

1. **Status-index typos in the expanded ODE system (`LD_preprint.tex`, lines 265–272, Eq. `(13)`)**:
   Substituting $P_{i,j} = \lambda s_j j^\alpha i^\beta$ (`\eqref{trans_prob_func}`) into the balance equations (`\eqref{ref:model_eq_1}`) produces withdrawal terms proportional to $s_B$ in $\dot m_1, \dot m_2$ and $s_{M_1}, s_{M_2}$ in $\dot b$. The expanded display (`\eqref{ref:model_eq_2}`, lines 268–270) prints $s_{M_2}$ in place of $s_B$ in $\dot m_1$, $s_{M_1}$ in place of $s_B$ in $\dot m_2$, and $s_{M_2}$ in place of $s_{M_1}$ in the first negative term of $\dot b$, so the literal expanded formula fails conservation $\dot m_1 + \dot m_2 + \dot b = 0$.
   - *Counterexample witness*: `Papers.arxiv_2306_09041.writtenEq13_not_conserved` (`Foundations.lean`).
   - *Repaired formulation*: `Papers.arxiv_2306_09041.vecField` (`Defs.lean`) implements `\eqref{ref:model_eq_1}`–`\eqref{trans_prob_func}` directly (matching all equilibria and Jacobians in Section 4 and Appendices 1–2) and satisfies `Papers.arxiv_2306_09041.vecField_sum_zero` identically.

2. **Sign convention and cross-term factor in Proposition 1 (`LD_preprint.tex`, lines 520, 535, 554, 559, 564)**:
   In Appendix 1.1, Eqs. `\eqref{char_eq}` and `\eqref{char_eq2}` define $p_{J_k} = \det(J_k - \lambda I)$ whereas the expanded polynomials `\eqref{char_eq_subs}`, `\eqref{approach1}`, and `\eqref{approach2}` give the monic characteristic polynomial $\det(\lambda I - J_k)$ (which differs by $-1$ for $3 \times 3$ matrices); line 554 prints $b = 1 - m_1 + m_2$ instead of $b = 1 - m_1 - m_2$; and `\eqref{approach1}` and `\eqref{approach2}` print $(f_{m_2} - f_b)(g_{m_1} - g_{m_2})$ in place of $(f_{m_2} - f_b)(g_{m_1} - g_b)$.
   - *Counterexample witness*: `Papers.arxiv_2306_09041.writtenCharpoly_ne_trueCharpoly` (`Proposition1.lean`).
   - *Repaired theorems*: `Papers.arxiv_2306_09041.charpoly_jacobian3D_eq`, `Papers.arxiv_2306_09041.aeval_charpoly_jacobian3D_eq_zero_iff`, and `Papers.arxiv_2306_09041.hasFDerivAt_reducedSystem` (`Proposition1.lean`).

3. **Global stability of $E_7$ across $\alpha - \beta < 1$ and printed $J_7$ matrix entries (`LD_preprint.tex`, lines 326, 355, 371, 399, 432–449, 585–600)**:
   - In Appendix 1.2 (`LD_preprint.tex`, lines 585–600), the display for $J_7$ omits the $(3,3)$ entry due to line wrapping, prints $(b + 1)$ in place of $(\beta + 1)$, and omits the scaling factor $\lambda$.
   - In Sections 4.1–4.3 and 5 (`LD_preprint.tex`, lines 326, 355, 371, 399, 432–449), finite-time numerical simulations are interpreted as showing that $E_7$ is globally stable only below a threshold $\alpha - \beta < d$ ($d \approx 0.75 \pm 0.15$) and that trajectories converge to $E_6, E_4$, or $E_3$ for $\alpha - \beta \in (d, 1)$, while Appendix 2.1 infers stability of $E_6$ from the boundary face trace alone. Analytically, $E_7$ is locally and globally asymptotically stable on the entire open simplex $\Delta_2^\circ$ for **every** $\alpha - \beta < 1$, while $E_6$ and $E_5$ are transversely unstable (`rhsM1_pos_near_eqE6`, `rhsM2_pos_near_eqE5`). For $\alpha - \beta$ near $1^-$, $\delta = (1 - (\alpha - \beta))^{-1}$ is large and $E_7$ approaches the boundary closely (e.g., $b^* < 10^{-3}$ in Fig. 5), explaining the apparent boundary convergence in finite-time numerical integration.
   - *Counterexample witnesses*: `Papers.arxiv_2306_09041.writtenJ7_ne_trueJacobian` (`JacobianStability.lean`) and `Papers.arxiv_2306_09041.coexistence_global_witness_fig4`–`coexistence_global_witness_fig7` (`CoexistenceWitnesses.lean`).
   - *Repaired theorems*: `Papers.arxiv_2306_09041.isHurwitzStable_jacobian2DE7_iff`, `Papers.arxiv_2306_09041.isLocallyAsymptoticallyStable_reducedVecField_eqE7`, `Papers.arxiv_2306_09041.tendsto_eqE7_of_lt`, and `Papers.arxiv_2306_09041.isGloballyAsymptoticallyStableIn_openSimplex_eqE7`.

4. **Boundary Jacobian $J_4$ at $\alpha = 1$ (`LD_preprint.tex`, lines 723–731, Eq. `(35)`)**:
   Appendix 2.3 states without restricting $\alpha \ge 1$ that the reduced Jacobian at $E_4(m_1^*, 1 - m_1^*, 0)$ is the $2 \times 2$ zero matrix. This holds whenever $\alpha > 1$, whereas at the boundary value $\alpha = 1$ (permitted by $\alpha \ge 1$ on line 264), $\partial(b^\alpha)/\partial m_i = -1$ at $b = 0$ produces a nonzero matrix with a strictly positive eigenvalue $\lambda s_B ((m_1^*)^{\beta+1} + (1 - m_1^*)^{\beta+1}) > 0$.
   - *Counterexample & repaired theorems*: `Papers.arxiv_2306_09041.hasFDerivAt_reducedVecField_eqE4_of_alpha_eq_one`, `Papers.arxiv_2306_09041.jacobian2DE4AlphaOne_ne_zero`, and `Papers.arxiv_2306_09041.hasFDerivAt_reducedVecField_eqE4_of_one_lt_alpha` (`BoundaryStability.lean`).

5. **Missing condition $s_B > s_{M_2}$ in Appendix 2.4 (`LD_preprint.tex`, line 746)**:
   Appendix 2.4 states the condition for $\lim_{\alpha - \beta \to 1^-} E_7 = E_3 = (0, 0, 1)$ as $s_B > s_{M_1}$ (whereas Section 4.3, line 399 states $s_B > s_{M_2}$ under $s_{M_1} < s_{M_2}$). When $s_{M_1} < s_B < s_{M_2}$, $(s_{M_2}/s_B)^\delta \to +\infty$ while $(s_{M_1}/s_B)^\delta \to 0$, so $E_7 \to E_2 = (0, 1, 0) \ne E_3$.
   - *Counterexample witness*: `Papers.arxiv_2306_09041.appendix2_4_counterexample` (`EquilibriumAsymptotics.lean`).
   - *Repaired theorems*: `Papers.arxiv_2306_09041.tendsto_eqE7_eqE3` (requiring $s_B > \max(s_{M_1}, s_{M_2})$) and `Papers.arxiv_2306_09041.tendsto_eqE7_eqE2` (`EquilibriumAsymptotics.lean`).
