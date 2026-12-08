# A Short ODE Proof of the Fundamental Theorem of Algebra

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ramona Anton, Nicolae Mihalache, and François Vigneron**, *"A short ODE proof of the Fundamental Theorem of Algebra"* (`arXiv:2304.03776v2`, 2023).

## Source & Attribution

- **Title**: *A short ODE proof of the Fundamental Theorem of Algebra*
- **Authors**: Ramona Anton, Nicolae Mihalache, and François Vigneron
- **Copyright**: Copyright © 2023 Ramona Anton, Nicolae Mihalache, and François Vigneron (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2304.03776 (`arXiv:2304.03776v2`, submitted 2023-04-06)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/; full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2304_03776/` and `Papers/arxiv_2304_03776/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint by translating and formalizing its mathematical definitions, equations, and proofs in Lean 4. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Scope & Verification

Every definition, equation, intermediate claim, and theorem in `arXiv:2304.03776v2` is formalized without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), using zero external megatheorems and zero unproven hypotheses. All paper declarations live strictly inside `namespace Papers.arxiv_2304_03776`, reusing canonical shared carriers (`Polynomial.criticalPoints` from `PaperLib.Dynamics.Polynomial.PostcriticallyFinite`, `Polynomial.criticalValues` from `TauCeti.Algebra.Polynomial.CriticalValues`, and `ODE.IsLocalForwardODESol` / `ODE.IsGlobalForwardODESol` / `ODE.forwardExistenceSet` from `PaperLib.Analysis.ODE.CompactExit`).

Because the purpose of the paper is to establish the Fundamental Theorem of Algebra via ordinary differential equations, none of the formalization modules import `Mathlib.Analysis.Complex.Polynomial.Basic` or invoke any `IsAlgClosed ℂ` instance. Existence of a root in $\mathbb{C}$ for every non-constant polynomial $P \in \mathbb{C}[X]$ is proved directly from Cauchy–Lipschitz local continuation, compact exit on $\mathbb{C} \setminus \mathrm{Crit}(P)$, the exponential Lyapunov identity $P(\varphi_z(t)) = e^{-t} P(z)$, asymptotic ray selection outside the finite set $\arg(\mathcal{V}(P))$, and sequential compactness of the sublevel set $\mathcal{B}(z_0)$.

Figure 1 (`FTA.png`, cited in `FTA.tex`, lines 158 and 252–263) is an illustrative degree-5 phase-portrait plot omitted from the source bundle and not referenced by any definition, theorem statement, or proof.

## Module Mapping

| Paper content (`FTA.tex`, `arXiv:2304.03776v2`) | Lean module | Principal declarations |
| :--- | :--- | :--- |
| Zero set $\mathcal{Z}(P)$, critical points $\mathrm{Crit}(P) = \mathcal{Z}(P')$, critical values $\mathcal{V}(P)$, compact sublevel sets $\mathcal{B}(z)$, leading asymptotics $\lim_{\lvert z\rvert \to \infty} z^{-d} P(z) = \alpha$, and ray selection $P(z_0) \ne 0$, $\arg P(z_0) \notin \arg(\mathcal{V}(P))$ (lines 165–167, 189–190, 197, 204–206) | `Papers/arxiv_2304_03776/PolynomialLoci.lean` | `Papers.arxiv_2304_03776.newtonZeroSet`, `Papers.arxiv_2304_03776.finite_criticalPoints_of_degree_pos`, `Papers.arxiv_2304_03776.image_eval_criticalPoints_eq_criticalValues_of_degree_pos`, `Papers.arxiv_2304_03776.newtonSublevel`, `Papers.arxiv_2304_03776.isCompact_newtonSublevel`, `Papers.arxiv_2304_03776.exists_degree_tendsto_inv_pow_mul_eval_cocompact`, `Papers.arxiv_2304_03776.exists_ray_arg_eval_notMem_image_criticalValues` |
| Newton vector field $-P(z)/P'(z)$, Cauchy–Lipschitz maximal forward flow $\varphi_z$ on $[0, T(z))$, stationary zeros, Leibniz identity, exponential Lyapunov law $P(\varphi_z(t)) = e^{-t} P(z)$, and iso-angle invariance $\arg P(\varphi_z(t)) = \arg P(z)$ (`\eqref{eq:newtonFlow}`, `\eqref{eq:Lyapunov}`, lines 170–188, 200) | `Papers/arxiv_2304_03776/NewtonFlow.lean` | `Papers.arxiv_2304_03776.newtonVectorField`, `Papers.arxiv_2304_03776.newtonVectorField_eq_zero_iff_of_notMem_criticalPoints`, `Papers.arxiv_2304_03776.contDiffOn_newtonVectorField`, `Papers.arxiv_2304_03776.locallyLipschitzOn_newtonVectorField`, `Papers.arxiv_2304_03776.maximalNewtonTime`, `Papers.arxiv_2304_03776.newtonFlow`, `Papers.arxiv_2304_03776.isGlobalForwardODESol_const_univ_of_eval_eq_zero`, `Papers.arxiv_2304_03776.isGlobalForwardODESol_const_iff_of_notMem_criticalPoints`, `Papers.arxiv_2304_03776.eval_newtonFlow`, `Papers.arxiv_2304_03776.arg_eval_newtonFlow`, `Papers.arxiv_2304_03776.exists_compact_exit_newtonFlow_of_maximalNewtonTime_lt_top` |
| Sublevel trapping $\varphi_z(t) \in \mathcal{B}(z)$, finite-horizon critical collision $\varphi_z(t_n) \to c \in \mathrm{Crit}(P)$ with $P(c) \ne 0$ and $\arg P(z) \in \arg(\mathcal{V}(P))$, global existence $T(z_0) = \infty$, discrete orbit accumulation $\varphi_{z_0}(n_k) \to z_\ast \in \mathcal{Z}(P)$, the Fundamental Theorem of Algebra, and concrete regime witnesses on $X^2 + 1$ (lines 188–209) | `Papers/arxiv_2304_03776/FundamentalTheorem.lean` | `Papers.arxiv_2304_03776.newtonFlow_mem_newtonSublevel`, `Papers.arxiv_2304_03776.exists_tendsto_criticalPoints_of_maximalNewtonTime_lt_top`, `Papers.arxiv_2304_03776.arg_eval_mem_image_criticalValues_of_maximalNewtonTime_lt_top`, `Papers.arxiv_2304_03776.maximalNewtonTime_eq_top_of_arg_eval_notMem_image_criticalValues`, `Papers.arxiv_2304_03776.exists_subseq_newtonFlow_nat_tendsto_newtonZeroSet`, `Papers.arxiv_2304_03776.exists_mem_newtonZeroSet_of_degree_pos`, `Papers.arxiv_2304_03776.exists_isRoot_of_degree_pos`, `Papers.arxiv_2304_03776.exists_isRoot_of_forall_ne_C` |
| Umbrella re-export | `Papers/arxiv_2304_03776/` | Exports all three modules above |

## Formalization Notes

None.
