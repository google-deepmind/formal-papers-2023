# Formalization of `arXiv:2306.09757v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Sufficient Stability Conditions for a Class of Switched Systems with
Multiple Steady States** by Jacopo Piccini, Elias August, Sigurdur Hafstein, and Stefania Andersen
(`arXiv:2306.09757v1`).

## Source & Attribution

- **Title**: *Sufficient Stability Conditions for a Class of Switched Systems with Multiple Steady States*
- **Author(s)**: Jacopo Piccini, Elias August, Sigurdur Hafstein, Stefania Andersen
- **Copyright**: Copyright © 2023 Jacopo Piccini, Elias August, Sigurdur Hafstein, Stefania Andersen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09757 (`arXiv:2306.09757v1`); DOI: https://doi.org/10.1109/LCSYS.2023.3288735; arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions, theorems, corollaries, examples, and appendix characterizations from
  `Sufficient_Stability_for_a_Class_of_Switched_Systems.tex` (`arXiv:2306.09757v1`) are proved
  solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Boundary condition note & repair (Theorem 3)**: Theorem 3 admits a boundary counterexample at
  $\beta = 0, V(0) = \gamma$ (`Papers.arxiv_2306_09757.theorem3_counterexample_beta_zero`).
  Adding the minimal hypothesis $0 < \beta \lor V(0) < \gamma$ restores Theorem 3 in full
  (`Papers.arxiv_2306_09757.isAbsorbingSet_sublevel_of_sos`); see
  [Formalization Notes](#formalization-notes) for details.
- **Section IV examples & computational remarks**: All five switched systems in Section IV
  (Eqs. (7)–(15)) are formalized together with exact mathematical certificates: common quadratic
  Lyapunov LMI and GAS for Example IV-A on $b \in [0.1, 5.36]$ plus an exact degree-12 SOS
  Lyapunov and GAS proof at $b = 12$; complete exact SOS and end-to-end Theorem 3 compact
  absorbing-set proofs for both Example IV-B ($\gamma = 8725$) and Example IV-C ($\gamma = 38.43$);
  unique equilibrium and monomial basis reduction for Example IV-D; and nonlinear Van der Pol
  instability vs. linear mode GAS for Example IV-E. External MATLAB/YALMIP/SOSTOOLS/SeDuMi solver
  benchmarks and simulation figures (Figs. 2–5) are empirical computation notes rather than
  theorem claims.

## Module Structure

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2306_09757/` | Umbrella module re-exporting all six submodules |
| `Papers/arxiv_2306_09757/Defs.lean` | Autonomous & switched systems (Eq. (1)), Definitions 1–3, ultimate boundedness, piecewise-differentiable monotonicity, `IsSumSq` polynomial & Fréchet gradient bridge |
| `Papers/arxiv_2306_09757/AbsorbingSet.lean` | Theorem 1, ultimate boundedness corollaries, Theorem 2, Theorem 3 counterexample + sharp repair, 2D non-vacuity witness |
| `Papers/arxiv_2306_09757/LinearStability.lean` | Homogeneity of linear switched solutions, matrix exponential trajectories & origin interiority, Theorem 4, Corollary 1, 2D non-vacuity witness |
| `Papers/arxiv_2306_09757/AppendixSOS.lean` | Appendix: Gram-matrix SOS equivalence (`PaperLib.Optimization.SumOfSquares.GramMatrix`), monomial basis length $\binom{n+d}{d}$, non-uniqueness of $R$, SDP trace constraints $\mathrm{tr}(A_\alpha R) = c_\alpha$ |
| `Papers/arxiv_2306_09757/ExamplesLinear.lean` | Section IV-A: common quadratic LMI stability theorem (Eq. (9)), explicit certificate for $b \in [0.1, 5.36]$, exact degree-12 SOS Lyapunov & GAS proof at $b = 12$ |
| `Papers/arxiv_2306_09757/Examples.lean` | Section IV-B through IV-E: equilibria, complete exact SOS & end-to-end Theorem 3 compact absorbing-set proofs for Examples IV-B and IV-C, unique equilibrium & basis reduction for IV-D, Van der Pol instability & linear GAS for IV-E |

## Source Correspondence

| Paper item (`Sufficient_Stability_for_a_Class_of_Switched_Systems.tex`) | Lean 4 declaration (`Papers.arxiv_2306_09757.*`) |
| --- | --- |
| Eq. (1) (lines 50–57) | `IsSwitchingSignal`, `IsSwitchedSolution` |
| Definition 1 (lines 85–90) | `IsODESolution`, `IsPositiveLimitPoint` |
| Definition 2 (lines 91–98) | `IsInvariantSet`, `isInvariantSet_iff_exists_mem` |
| Definition 3 (lines 99–109) | `IsSwitchedPositivelyInvariant`, `IsAbsorbingSet` |
| Theorem 1 (lines 114–145) | `maxDirectionalDeriv`, `isSwitchedPositivelyInvariant_of_lyapunov_boundary`, `isAbsorbingSet_of_lyapunov_boundary` |
| Ultimate boundedness & local absorbing time (lines 147–150) | `IsUltimatelyBounded`, `isUltimatelyBounded_of_lyapunov_boundary`, `exists_absorbing_time_point`, `exists_absorbing_time_nhds` |
| Theorem 2 & Eqs. (2)–(4) (lines 157–180) | `exists_maxDirectionalDeriv_le_neg_of_sos`, `maxDirectionalDeriv_le_neg_on_norm_sq_ge` |
| Theorem 3 & Eq. (5) (lines 182–198) | `theorem3_counterexample_beta_zero`, `isAbsorbingSet_sublevel_of_sos`, `isAbsorbingSet_sublevel_of_sos_of_beta_pos`, `isAbsorbingSet_sublevel_of_sos_of_eval_zero_lt`, `theorem3_nonvacuity_witness_dim2` |
| Common Lyapunov remark $\beta = 0$ (lines 206–207) | `isAbsorbingSet_sublevel_of_beta_zero_of_eval_zero_eq_zero` |
| Theorem 4 (lines 219–241) | `IsSwitchedSolution.const_smul`, `zero_mem_interior_of_isAbsorbingSet_linear`, `isSwitchedGloballyAsymptoticallyStable_of_isBounded_isAbsorbingSet`, `isSwitchedGloballyAsymptoticallyStable_of_isAbsorbingSet`, `isSwitchedGloballyAsymptoticallyStable_of_isUltimatelyBounded` |
| Corollary 1 (lines 244–248) | `eq_zero_of_isPeriodicTrajectory_of_isAbsorbingSet`, `not_isNontrivialPeriodicTrajectory_of_isAbsorbingSet` |
| Section IV-A, Eqs. (7)–(9) (lines 267–296) | `SatisfiesCommonQuadraticLMI`, `isSwitchedGloballyAsymptoticallyStable_of_commonQuadraticLMI`, `satisfiesCommonQuadraticLMI_ex1_of_mem_Icc`, `isSwitchedGloballyAsymptoticallyStable_ex1_of_mem_Icc`, `ex1HomogeneousLyapunovPoly`, `ex1_deg12_eq2_sos_certificate`, `isAbsorbingSet_ex1_deg12_sublevel`, `isSwitchedGloballyAsymptoticallyStable_ex1_12` |
| Section IV-B, Eqs. (10)–(11) (lines 297–322) | `ex2Field`, `ex2Field_zero_eq_zero_iff`, `ex2Field_one_eq_zero_iff`, `ex2LyapunovPoly`, `isSumSq_ex2LyapunovPoly`, `ex2Multipliers`, `ex2_eq2_sos_certificate`, `ex2_sublevel_sos_certificate`, `isAbsorbingSet_ex2_sublevel` |
| Section IV-C, Eq. (12) (lines 323–349) | `ex3Field`, `ex3Field_eq_zero_iff`, `ex3LyapunovPoly`, `ex3_eq2_sos_certificate`, `ex3_sublevel_sos_certificate`, `isAbsorbingSet_ex3_sublevel` |
| Section IV-D, Eq. (13) (lines 351–375) | `ex4Field`, `ex4Field_eq_zero_iff`, `ex4Field_equilibrium_zero`, `ex4_monomialBasis_card_reduction` |
| Section IV-E, Eqs. (14)–(15) (lines 377–404) | `ex5Field`, `ex5Field_common_equilibrium`, `not_exists_quadraticLMI_ex5_mode0_linearization`, `not_tendsto_zero_of_isODESolution_ex5_mode0`, `isSwitchedGloballyAsymptoticallyStable_ex5_mode1` |
| Appendix: SOS Decomposition & SDP (lines 411–442) | `polyEval_gramPoly_eq_dotProduct`, `isBoundedDegreeSOS_iff_exists_posSemidef_gramPoly`, `isSumSq_iff_exists_degree_posSemidef_gramPoly`, `card_monomialBasis_eq_choose`, `exists_ne_posSemidef_gramPoly_eq`, `coeff_gramPoly_eq_trace_mul`, `isBoundedDegreeSOS_iff_exists_symm_sdp_feasible` |

## Formalization Notes

This section records mathematical discrepancies identified in the compiled LaTeX source of
Jacopo Piccini, Elias August, Sigurdur Hafstein, and Stefania Andersen,
*Sufficient Stability Conditions for a Class of Switched Systems with Multiple Steady States*
(`arXiv:2306.09757v1`, `Sufficient_Stability_for_a_Class_of_Switched_Systems.tex`).

### 1. Theorem 3 at the boundary parameter $\beta = 0$

- **Source location**: `Sufficient_Stability_for_a_Class_of_Switched_Systems.tex:157-198`
  (`arXiv:2306.09757v1`), Theorem 2 (line 158: $\beta \ge 0$) and Theorem 3 (lines 182–198).
- **Discrepancy**: Theorem 2 permits $\beta = 0$, and Theorem 3 asserts that if $\gamma > 0$ and
  there exists an SOS polynomial $q(x)$ such that
  $-(V(x) - \gamma) + q(x)(\|x\|_2^2 - \beta)$ is SOS, where $V$ and $\beta$ solve Eq. (2), then
  $\mathcal{B} = \{x \in \mathbb{R}^n \mid V(x) \le \gamma\}$ is an absorbing set of Eq. (1).
  However, when $\beta = 0$ and $V(0) = \gamma > 0$, all literal hypotheses of Theorems 2 and 3
  can hold simultaneously while $\mathcal{B} = \{0\}$ fails to be an absorbing set in finite time.
  - Related proof step in Theorem 2 (`Sufficient_Stability_for_a_Class_of_Switched_Systems.tex:174`,
    Eq. (4)): the proof writes $f_i(x) \cdot \nabla V(x) \le -\delta \tilde{\beta} < 0$ for
    all $\|x\|_2^2 \ge \beta$. While the conclusion of Theorem 2 (Eq. (3)) holds verbatim for all
    $\beta \ge 0$ (`Papers.arxiv_2306_09757.exists_maxDirectionalDeriv_le_neg_of_sos`), Eq. (4)
    requires $\beta > 0$ (`Papers.arxiv_2306_09757.maxDirectionalDeriv_le_neg_on_norm_sq_ge`)
    because at $\beta = 0$ the region $\|x\|_2^2 \ge 0$ includes $x = 0$, where
    $\|0\|_{2\ell}^{2\ell} = 0$.
- **Formal counterexample** (proved solely under standard Lean axioms):
  `Papers.arxiv_2306_09757.theorem3_counterexample_beta_zero` in
  `Papers/arxiv_2306_09757/AbsorbingSet.lean` exhibits $n = 1$, $N = 1$, $f_0(x) = -x_0$,
  $V(x) = 1 + x_0^2$, $p_0(x) = 0$, $q(x) = 1$, $\beta = 0$, $\delta = 1$, $\gamma = 1$, and
  $\ell = 1$. Every literal hypothesis of Theorems 2 and 3 holds, yet
  $\mathcal{B} = \{x \in \mathbb{R}^1 \mid 1 + x_0^2 \le 1\} = \{0\}$ is not an absorbing set
  because the trajectory $t \mapsto e^{-t} e_0$ starting at $e_0 = (1)$ never enters $\{0\}$ in
  finite time.
- **Sharp repair**: When $\beta = 0$, evaluating the SOS condition in Eq. (5) at $x = 0$
  automatically forces $V(0) \le \gamma$, so the only case excluded by the counterexample is
  $\beta = 0$ with $V(0) = \gamma$. Adding the minimal side condition $0 < \beta \lor V(0) < \gamma$
  restores the full conclusion of Theorem 3 (`Papers.arxiv_2306_09757.isAbsorbingSet_sublevel_of_sos`),
  with direct specializations for $\beta > 0$ (`isAbsorbingSet_sublevel_of_sos_of_beta_pos`),
  $V(0) < \gamma$ (`isAbsorbingSet_sublevel_of_sos_of_eval_zero_lt`), and the common-Lyapunov
  case $\beta = 0, V(0) = 0, \gamma > 0$ discussed on lines 206–207
  (`isAbsorbingSet_sublevel_of_beta_zero_of_eval_zero_eq_zero`).
