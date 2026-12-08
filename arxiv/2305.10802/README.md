# Effect of the Dynamic Pressure on the Shock Structure and Sub-Shocks Formation in a Mixture of Polyatomic Gases

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Effect of the dynamic pressure on the shock structure and sub-shocks formation in a mixture of polyatomic gases*
- **Author(s)**: Tommaso Ruggeri, Shigeru Taniguchi
- **Copyright**: Copyright © 2023 Tommaso Ruggeri, Shigeru Taniguchi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.10802 (`arXiv:2305.10802v1`); arXiv physics.flu-dyn (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Scope

This Lean 4 development formalizes the analytical mathematical framework and classification results of `arXiv:2305.10802v1` (`arXiv_shock_binary_ET6.tex`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Every declaration lives in `namespace Papers.arxiv_2305_10802` and builds on canonical shared components from Mathlib (`Matrix.PosDef`, `HasDerivAt`, `deriv`, `intermediate_value_Ioo`, `Filter.Tendsto`) and `PaperLib` (`MeasureTheory.SatisfiesRankineHugoniot`, `CompressibleEuler.normalShockDensityRatio`, `CompressibleEuler.normalShockPressureRatio`).

Scope notes:
- All analytical equations, algebraic identities, PDE system equivalences, Rankine–Hugoniot jump existence and uniqueness, characteristic speed orderings, closed-form thresholds ($c_0^*$, $c_{\mathrm{asym}}$, $M_{20}^*$), topological classification across Cases $\mathrm{A}_1$–$\mathrm{A}_4$ and $\mathrm{B}_1$–$\mathrm{B}_3$, Table 1 realizations across all 19 regions, dimensionless rescaling, and analytical classification of the Section 5 test points (circles I–XI) are proved in Lean 4 under standard Lean axioms.
- The Section 5 numerical PDE computations (the UCS2 finite-volume scheme for the Riemann problem shown in Figures 8–12) and the informal large-time Riemann-to-shock-structure convergence conjecture of Liu and Ruggeri referenced in Section 5 are not formalized as PDE convergence theorems or numerical solver runs; the analytical stability check and region assignments for all numerical points I–XI are proved in `RegionTable.lean`.
- Minor typographical and domain discrepancies identified in the source text are repaired with explicit counterexamples and witnesses documented in [Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2305_10802/`](Papers/arxiv_2305_10802/) — Umbrella module re-exporting all submodules below.
- [`Model.lean`](Papers/arxiv_2305_10802/Model.lean) — Section 2 constituent thermal/caloric equations of state, interaction production terms (`\eqref{eq:production_interaction}`–`\eqref{eq:main_field}`), positive-definite phenomenological stability matrix (`\eqref{eq:stability_matrix}`), global mixture quantities and algebraic identities, and non-equilibrium average temperature $\mathcal{T}$.
- [`Equilibrium.lean`](Papers/arxiv_2305_10802/Equilibrium.lean) — Section 2.2 equilibrium mixture averages $m(c)$ and $\gamma(c)$ (`\eqref{equ:avgTemp2}`), bounds, pressure/energy sum consistency, sharp equilibrium characterization `equilibrium_vanishing_iff`, and counterexample `interchange_zero_not_implies_dynPress_zero`.
- [`FieldEquations.lean`](Papers/arxiv_2305_10802/FieldEquations.lean) — Sections 2.1–2.2 pointwise PDE equivalence between the constituent RET$_6$ system `\eqref{finale1}` and the repaired global RET$_6$ system `\eqref{finale}`, reduction to the equilibrium Euler subsystem `\eqref{subsystem:finale}`, and counterexample `literal_finale_eq7_not_equivalent`.
- [`RankineHugoniot.lean`](Papers/arxiv_2305_10802/RankineHugoniot.lean) — Section 3 Rankine–Hugoniot jump (`\eqref{eq:RH0}`–`\eqref{eq:RH1}`, `rh_satisfiesRankineHugoniot`, `rh_unique_of_satisfiesRankineHugoniot`), Section 4 characteristic velocities and dimensionless speeds (`\eqref{l1l2}`, `\eqref{ll}`, `\eqref{MMM}`), intermediate-value sonic crossing, and Section 5 dimensionless rescaling and stability equivalence.
- [`SubshockCurve.lean`](Papers/arxiv_2305_10802/SubshockCurve.lean) — Mass-ratio adiabatic index `mixGamma`, exact quadratic analysis of $M_{20} \gtrless 1$ and $c_0^*(\mu)$, asymptote concentration $c_{\mathrm{asym}}(\mu)$, closed-form post-shock sonic curve $M_{20}^*(c_0)$, and `\eqref{state}` crossing equivalences.
- [`CaseClassification.lean`](Papers/arxiv_2305_10802/CaseClassification.lean) — Dimensional-to-dimensionless bridges, strict ordering of the thresholds separating Cases $\mathrm{A}_1$–$\mathrm{A}_4$ and $\mathrm{B}_1$–$\mathrm{B}_3$, blowup and intersection proofs in $\mathrm{A}_1$–$\mathrm{A}_2$, Bernstein non-intersection in $\mathrm{A}_3$, coincidence in $\mathrm{A}_4$, and Eulerian bounds across $\mathrm{B}_1$–$\mathrm{B}_3$.
- [`RegionTable.lean`](Papers/arxiv_2305_10802/RegionTable.lean) — Sub-shock decision rule `classifySubshock`, Table 1 encoding and distinctness, structural inclusion laws, realization of all 19 regions (`region_realized`), verification of Section 5 stability parameters and circles I–XI, and valid Case $\mathrm{B}_3$ parameter points lying outside Table 1.
- [Formalization Notes](#formalization-notes) — Statement discrepancies, domain clarifications, and typographical notes relative to `arXiv:2305.10802v1`.

## Formalization Notes

This note documents statement discrepancies, missing domain conditions, and minor typographical notes found while formalizing `arXiv_shock_binary_ET6.tex` (`arXiv:2305.10802v1`) under standard Lean axioms.

### 1. Species-1 Energy Flux in the Global System (`arXiv_shock_binary_ET6.tex:210`)

- **Compiled source claim**: Section 2.1 (`\eqref{finale}`, lines 197–215) states that summing `\eqref{finale1}` yields an equivalent 8-equation system in global variables, writing the seventh equation (line 210) with spatial flux
  $$\left[\rho v_1^2 + 2\rho_1 \varepsilon_1 + 2 p_1 + 2 \Pi_1\right] v_1$$
  using the total mixture density $\rho = \rho_1 + \rho_2$ in place of $\rho_1$.
- **Mathematical discrepancy and counterexample**: Because the seventh equation of `\eqref{finale}` reproduces the constituent-1 energy balance from `\eqref{finale1}`, the kinetic-energy term inside the species-1 flux must carry the constituent-1 density $\rho_1$, not $\rho$. The formalization establishes a concrete smooth, globally positive solution of `\eqref{finale1}` (with positive $\psi_{11}$ and positive-definite `stabilityMatrix`) for which the literal line-210 equation `Papers.arxiv_2305_10802.literalFinaleEq7` fails at $(t, x) = (0, 1)$:
  - Counterexample: `Papers.arxiv_2305_10802.literal_finale_eq7_not_equivalent` (`Papers/arxiv_2305_10802/FieldEquations.lean`).
- **Repair**: Using $\rho_1 v_1^2$ in `Papers.arxiv_2305_10802.IsRet6GlobalSolution`, `Papers.arxiv_2305_10802.isRet6ConstituentSolution_iff_isRet6GlobalSolution` proves exact pointwise equivalence with `\eqref{finale1}`.

### 2. Equilibrium Characterization Requires Dynamic-Pressure Relaxation (`arXiv_shock_binary_ET6.tex:240`)

- **Compiled source claim**: Section 2.2 (line 240) writes: *"The production terms $\hat{m}_\alpha$, $\hat{e}_\alpha$, and $\hat{\omega}_\alpha$ vanish in equilibrium and from \eqref{eq:production_interaction} and \eqref{eq:main_field}, we obtain $v_1 = v_2 = v$, $T_1 = T_2 = T$, and $\Pi_1 = \Pi_2 = 0$."*
- **Mathematical discrepancy and counterexample**: Vanishing of only the binary interchange terms $\hat{m}_1$, $\hat{e}_1$, and $\hat{\omega}_1$ forces $\hat{\Lambda}_1 = \hat{\eta}_1 = \hat{\zeta}_1 = 0$, which constrains only differences between the two constituents and leaves nonzero $\Pi_1, \Pi_2$ admissible whenever $\Pi_1/p_1 = \Pi_2/p_2 \ne 0$ and $(5 - 3\gamma_1)T_1 = (5 - 3\gamma_2)T_2$. Vanishing of the dynamic-pressure relaxation terms $-3\Pi_\alpha / \tau_\alpha = 0$ from `\eqref{finale1}` is also required to conclude $\Pi_1 = \Pi_2 = 0$.
  - Counterexample: `Papers.arxiv_2305_10802.interchange_zero_not_implies_dynPress_zero` (`Papers/arxiv_2305_10802/Equilibrium.lean`) exhibits positive parameters, positive-definite `stabilityMatrix`, and $\Pi_1 = \Pi_2 = 1/2 \ne 0$ for which $\hat{m}_1 = \hat{e}_1 = \hat{\omega}_1 = 0$.
- **Repair**: `Papers.arxiv_2305_10802.equilibrium_vanishing_iff` (`Papers/arxiv_2305_10802/Equilibrium.lean`) proves that vanishing of both $-3\Pi_\alpha/\tau_\alpha = 0$ ($\alpha = 1, 2$) and $\hat{m}_1 = \hat{e}_1 = \hat{\omega}_1 = 0$ is equivalent to $v_1 = v_2 = v$, $T_1 = T_2$, and $\Pi_1 = \Pi_2 = 0$.

### 3. Asymptote Domain Restriction in `\eqref{state}` Case A (`arXiv_shock_binary_ET6.tex:388`)

- **Compiled source claim**: Section 4 (`\eqref{state}`, line 388) states the Case A necessary sub-shock condition for constituent 2 as $M_0 > M_{20}^*$ for all $c_0^* < c_0 < 1$.
- **Discrepancy / domain clarification**: In Case $\mathrm{A}_1$ ($0 < \mu \le \frac{3}{10}(\gamma_1 - 1)$), the curve $M_{20}^*(c_0)$ has a vertical asymptote at $c_{\mathrm{asym}} \in (c_0^*, 1]$ (`caseA1_tendsto_m20Star_atTop`), and for $c_0 \in [c_{\mathrm{asym}}, 1)$ one has $q_{\mathrm{asym}} \le 0$ and $M_{2\mathrm{I}}(M_0) < M_0$ for all $M_0 \ge 1$ (`caseA1_no_subshock2_ge_cAsym`), so no constituent-2 sub-shock condition holds on $[c_{\mathrm{asym}}, 1)$.
- **Formalized characterization**: `Papers.arxiv_2305_10802.caseA_subshock2_crossing_iff` (`Papers/arxiv_2305_10802/SubshockCurve.lean`) includes the exact positivity guard `0 < qAsym γ₁ γ₂ μ c₀` (corresponding to $c_0 < c_{\mathrm{asym}}$ in Case $\mathrm{A}_1$), paired with `caseA1_no_subshock2_ge_cAsym` (`Papers/arxiv_2305_10802/CaseClassification.lean`).

### 4. Additional Sub-Shock Tuples in Case $\mathrm{B}_3$ Outside Table 1 (`arXiv_shock_binary_ET6.tex:503-531`)

- **Compiled source claim**: Table 1 (`\label{tbl:classification}`, lines 503–531) lists 19 distinct tuples $(S_1, S_2, S_1^{(E)}, S_2^{(E)})$ for the classified regions in the $(c_0, M_0)$ plane.
- **Discrepancy and witnesses**: While the 19 entries of Table 1 cover every region arising in Cases $\mathrm{A}_1$–$\mathrm{A}_4$, $\mathrm{B}_1$, $\mathrm{B}_2$, and the Figure 7 parameters $(\gamma_1, \gamma_2, \mu) = (7/6, 7/5, 0.9)$ of Case $\mathrm{B}_3$, general parameters in Case $\mathrm{B}_3$ ($1 < \gamma_1, \gamma_2 < 5/3$, $\gamma_1/\gamma_2 < \mu \le 1$) can satisfy $M_{20} < M_{10}^{*(E)}$ (or even $M_{10} < M_{10}^{*(E)}$), realizing two additional valid outcomes absent from Table 1:
  - `(no, maybe, no, yes)`: witnessed by `Papers.arxiv_2305_10802.exists_caseB3_outside_table1_no_maybe_no_yes` (`Papers/arxiv_2305_10802/RegionTable.lean`).
  - `(yes, maybe, no, yes)`: witnessed by `Papers.arxiv_2305_10802.exists_caseB3_outside_table1_yes_maybe_no_yes` (`Papers/arxiv_2305_10802/RegionTable.lean`).

### 5. Minor Typographical Notes

- **Coefficient symbol in Section 2 (`arXiv_shock_binary_ET6.tex:193`)**: Prose lists the phenomenological matrix entry as $\omega_{11}$, whereas `\eqref{eq:production_interaction}` and `\eqref{eq:stability_matrix}` (lines 174, 190) write $\phi_{11}$ (while $\hat{\omega}_1$ denotes the momentum-flux interchange source). The formalization uses $\phi_{11}$ consistently.
- **Circle X–XI concentration in Section 5 (`arXiv_shock_binary_ET6.tex:651` vs `665`, `Figure2.pdf`)**: Section 5 prose (line 651) writes $c_0 = 0.7$ for circles X and XI, whereas the Figure 12 caption (line 665) and the markers in Figure 2 use $c_0 = 0.75$. `Papers/arxiv_2305_10802/RegionTable.lean` verifies both values (`circleX_region17_fig12`, `circleX_region17_text`, `circleXI_region18_fig12`, `circleXI_region18_text`), showing that Region 17 ($M_0 = 1.5$) and Region 18 ($M_0 = 1.7$) hold in both cases.
