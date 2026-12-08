# On the Role of Volterra Integral Equations in Self-Consistent, Product-Limit, Inverse Probability of Censoring Weighted, and Redistribution-to-the-Right Estimators for the Survival Function

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2301.09020v4` (`main.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2301.09020v4`), together with compiling counterexamples and amended theorems in `Papers/arxiv_2301_09020/RTTR.lean`.

### 1. Omitted Interval-Constancy Hypothesis in the Step-Function Representation (Section 2.4, lines 372–378)

- **Source location**: Section 2.4 (`main.tex`, lines 372–378).
- **Note**: The text states that if $\widehat{H}(t)$ is right-continuous, satisfies $\widehat{H}(t) = 1$ for $t \in [0, X_{(1)})$, has $\widehat{H}(X_{(r)}-) - \widehat{H}(X_{(r)}) \ge 0$ for $r = 1, \dots, m$, and satisfies $\widehat{H}(t-) - \widehat{H}(t) = 0$ for $t \neq X_{(r)}$, then $\widehat{H}(t)$ is a non-increasing right-continuous step function satisfying
  $$
    \widehat{H}(t) = 1 - \sum_{r=1}^{k_t} \bigl\{\widehat{H}(X_{(r)}-) - \widehat{H}(X_{(r)})\bigr\}.
  $$
  Without requiring $\widehat{H}$ to be locally constant on intervals disjoint from $\{X_{(1)}, \dots, X_{(m)}\}$, continuous non-increasing functions (such as $t \mapsto 1 / \max(1, t)$) satisfy all listed hypotheses—including $\widehat{H}(t-) - \widehat{H}(t) = 0$ everywhere—while failing the jump-sum formula.
- **Counterexample**: `Papers.arxiv_2301_09020.erratum_stepFun_counterexample` (`Papers/arxiv_2301_09020/RTTR.lean`), taking $S = \{1\}$, $H(t) = (\max(1, t))^{-1}$, and $t = 2$, where $H(2) = 1/2 \neq 1 = 1 - \sum_{u \in S \cap (-\infty, 2]} (H(u-) - H(u))$.
- **Formalization**: Adding local constancy away from the finite jump set $S$ yields the exact jump-sum representations `Papers.arxiv_2301_09020.stepFun_eq_one_sub_sum_jumps` and `Papers.arxiv_2301_09020.stepFun_eq_one_sub_sum_jumps_Ici`.

### 2. Missing Terminal Multiplicity $Y(X_{(m)})$ and Index Typo in Eq. (21) (Section 2.4, lines 385–387)

- **Source location**: Section 2.4, Eq. (21) (`main.tex`, lines 385–387).
- **Note**: Eq. (21) writes
  $$
    \widehat{S}_{\mathit{RTTR}}(t) = 1 - \sum_{r=1}^{k_t} \Bigl\{ J_{(r)} \Delta N(X_{(k)}) I\{r < m\} + J_{(m)} I\{r = m\} \Bigr\},
  $$
  which differs in two ways from Eq. (20) (lines 364–368) and from the Appendix proof of Proposition 5 (lines 627–629):
  1. The terminal term at $r = m$ omits the multiplicity factor $Y(X_{(m)})$, writing $J_{(m)} I\{r = m\}$ instead of $J_{(m)} Y(X_{(m)}) I\{r = m\}$. Whenever $Y(X_{(m)}) > 1$, omitting $Y(X_{(m)})$ leaves $\widehat{S}_{\mathit{RTTR}}(X_{(m)}) = 1 - 1/Y(X_{(m)}) > 0$ instead of $0$.
  2. The first summand writes $\Delta N(X_{(k)})$ (the cutoff index) instead of $\Delta N(X_{(r)})$ (the summation index).
- **Counterexamples**:
  - `Papers.arxiv_2301_09020.erratum_rttr_gen_missing_atRiskCount` (`Papers/arxiv_2301_09020/RTTR.lean`), with $n = 2$ tied failures $X = (1, 1)$, $D = (\mathrm{true}, \mathrm{true})$ and $t = 1$, where $\widehat{S}_{\mathit{RTTR}}(1) = 0 \neq 1/2 = 1 - J_{(1)}$.
  - `Papers.arxiv_2301_09020.erratum_rttr_gen_wrong_index` (`Papers/arxiv_2301_09020/RTTR.lean`), with $n = 2$ untied observations $X = (1, 2)$, $D = (\mathrm{true}, \mathrm{false})$ and $t = 1$, where $\widehat{S}_{\mathit{RTTR}}(1) = 1/2 \neq 1 = 1 - J_{(1)} \Delta N(X_{(2)})$.
- **Formalization**: Using $\Delta N(X_{(r)})$ for $r < m$ and $J_{(m)} Y(X_{(m)})$ for $r = m$ (matching Eq. (20) and lines 627–629) gives `Papers.arxiv_2301_09020.rttrSurvival_eq_one_sub_sum_jumps` and `Papers.arxiv_2301_09020.rttrSurvival_eq_one_sub_sum_jumps_indexed`.

## Source & Attribution

- **Title**: *On the Role of Volterra Integral Equations in Self-Consistent, Product-Limit, Inverse Probability of Censoring Weighted, and Redistribution-to-the-Right Estimators for the Survival Function*
- **Author(s)**: Robert L. Strawderman, Benjamin R. Baer
- **Copyright**: Copyright © 2023 Robert L. Strawderman, Benjamin R. Baer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09020 (`arXiv:2301.09020v4`); arXiv stat.ME (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers every definition, equation, remark, proposition, Appendix proof, and Supplementary Appendix alternative proof in `arXiv:2301.09020v4`, allowing arbitrary ties between failure and censoring times and verified unconditionally under standard Lean axioms:

- **Self-consistency and Rogers convergence (Section 2.1)**: Efron's kernel $\phi_{S(\cdot)}(t; x, d)$ under $0/0 = 0$, the conditional expectation identity $\phi_{S(\cdot)}(t; X, D) = P[T > t \mid X, D]$ and $E[\phi_{S(\cdot)}(t; X, D)] = S(t)$ under independent censoring (holding without requiring $P\{S(U) > 0\} > 0$), Efron's iterative scheme $\widehat{S}_k(t)$, pointwise monotone convergence to $\widehat{S}_{\mathrm{SC}}(t)$, right-continuous and left-continuous self-consistency equations, and vanishing on $\{t : \widehat{S}_0(t) = 0\}$.
- **Volterra equations and product-limit equivalence (Section 2.2)**: Lebesgue–Stieltjes reformulation of Efron's self-consistency equation, anticipating Volterra equation and product-integral representation for the modified censoring estimator $\widehat{K}(t)$ (`prop_K2`), reduction to the swapped-indicator estimator under $\Delta N(u)\Delta C(u) = 0$ (plus almost-sure disjointness for atomless marginals and a discrete three-point simultaneous-jump counterexample), Gill's finite-sample identity $Y(t+)/n = \widehat{S}_{\mathrm{PL}}(t)\widehat{K}(t)$, uniqueness of the self-consistent solution and identification $\widehat{S}_{\mathrm{SC}}(t) = \widehat{S}_{\mathrm{PL}}(t)\mathbf{1}_{\{t < X_{(m)}\}}$ (`prop_PL_KM`), right-tail comparisons $\widehat{S}_{\mathrm{SC}}(t) \le \widehat{S}_{\mathrm{KM}}(t) \le \widehat{S}_{\mathrm{PL}}(t)$, and verification of Efron's left-continuous self-consistency equation.
- **IPCW representations (Section 2.3 and Supplementary Appendix)**: Volterra equation for $\widehat{S}_{\mathrm{PL}}(t)$, equivalence $\widehat{F}_{\mathrm{PL}}(t) = \widehat{F}_{\mathrm{IPCW}}(t)$ (`plCdf_eq_ipcwCdf`), total IPCW weight identity $\frac{1}{n}\sum_i D_i/\widehat{K}(X_i-) + \frac{\Delta C(X_{(m)})}{n\widehat{K}(X_{(m)}-)} = 1$, necessary and sufficient condition $\Delta N(X_{(m)}) = Y(X_{(m)})$ for $\widetilde{S}_{\mathrm{IPCW}}(t) = 1 - \widehat{F}_{\mathrm{IPCW}}(t)$ (`ipcwSurvival_eq_one_sub_ipcwCdf_iff`), right-tail separation, Oakes's jump-decomposition proof (`plCdf_eq_ipcwCdf_via_oakes`), and the last-failure-time $X_{(f)}$ proof (`sum_ipcw_weights_eq_one_iff_via_maxEventTime`).
- **Redistribution-to-the-right (RTTR) estimator (Section 2.4)**: Efron's iterative RTTR algorithm with arbitrary ties, mass conservation, explicit multiplier $J_{(k)} = \bigl(n\widehat{K}(X_{(k)}-)\bigr)^{-1}$ and no-ties rank product formula, jump identities, repaired step-function and jump-sum representations (see `## Formalization Notes`), mass balance, and equivalence of RTTR, self-consistent, and IPCW estimators (`prop_rttr_ipw_ties`).

## Module Map

- `Papers/arxiv_2301_09020/`: top-level module importing all four paper modules.
- `Papers/arxiv_2301_09020/Basic.lean`: Efron's kernel, conditional expectation under independent censoring, iterative scheme, Rogers convergence, and self-consistency equations (Section 2.1).
- `Papers/arxiv_2301_09020/Volterra.lean`: Volterra characterization of $\widehat{K}(t)$ (Proposition 1), simultaneous-jump remarks, Gill's identity, product-limit equivalence (Proposition 2), right-tail comparisons, and left-continuous self-consistency (Section 2.2).
- `Papers/arxiv_2301_09020/IPCW.lean`: IPCW CDF equivalence (Proposition 3), total IPCW weight identity and direct survival characterization (Proposition 4), and both Supplementary Appendix alternative proofs (Section 2.3 and Supplementary Appendix).
- `Papers/arxiv_2301_09020/RTTR.lean`: RTTR algorithm with ties, explicit jump formulas, step-function and jump-sum repairs, mass balance, and RTTR–self-consistent–IPCW equivalence (Proposition 5, Section 2.4).
- `## Formalization Notes`: statement discrepancies in `arXiv:2301.09020v4` with counterexamples and repairs.
