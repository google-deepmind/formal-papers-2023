# Cascading Failures: Dynamics, Stability and Control (`arXiv:2305.00838v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stefanny Ramirez, Maaike Odijk, and Dario Bauso, *Cascading failures: dynamics, stability and control* (`arXiv:2305.00838v2`).

## Formalization Notes

The notes below record minor mathematical statement discrepancies encountered while formalizing Stefanny Ramirez, Maaike Odijk, and Dario Bauso, *Cascading failures: dynamics, stability and control* (`arXiv:2305.00838v2`), together with the corresponding compiling counterexamples and amended theorems in `Papers.arxiv_2305_00838.FinancialNetwork`.

### 1. Section 3, Theorem 1: Boundary Behavior at Equality in `(13)`

- **Note**: Under the paper's threshold convention $U_i(x) = -\beta / 2$ for $x_i \ge 0$ and $U_i(x) = +\beta / 2$ for $x_i < 0$ (Eq. `(3)`), if $\beta > 0$ and equality holds in condition `(13)` for a failed company $i \in \mathcal{N}^{(r)}$, i.e., $(D p)_i = ((\hat{C}^{-1} - C \hat{C}^{-1})\underline{v})_i + \beta$, then a trajectory initialized at $x(0) \in \mathcal{O}^{(r)}$ ($X(0) > 0$) can reach the boundary $X_i(1) = 0$ ($x_i(1) = 0$), where the failure penalty turns off and drives $X_i(2) = -\hat{c}_{ii} \beta < 0$.
- **Counterexample**: `FinancialNetwork.counterexample_thm1_boundary_recovery` in [`Analysis.lean`](Papers/arxiv_2305_00838/Analysis.lean) constructs a one-company cross-holding network (`C = 0`, `vThreshold = 0`, `β = 2`, `D = 1`, `p = 2`, `r = ![false]`, `x₀ = ![-1]`) satisfying all hypotheses of Theorem 1 with `X 1 0 = 0` and `X 2 0 = -2 < 0`.
- **Formalization**: Requiring strict inequality in `(13)` on $\mathcal{N}^{(r)}$ (`FinancialNetwork.orthantErrorTrajectory_mem_orthantSet_and_nonneg`) keeps $X_i(t) > 0$ and $J^{(r)} X(t) \in \mathcal{O}^{(r)}$ for all $t \ge 0$, while requiring $(D p)_i \le ((\hat{C}^{-1} - C \hat{C}^{-1})\underline{v})_i$ on $\mathcal{N}^{(r)}$ (`FinancialNetwork.orthantErrorTrajectory_nonneg_of_le_threshold`) preserves $X(t) \ge 0$ even on the boundary $X_i(t) = 0$. The second assertion `(23)` (`FinancialNetwork.orthantErrorTrajectory_posIndexSet_nonneg`) holds unconditionally.

### 2. Section 3, Theorem 3: Missing Diagonal Factor $\hat{C}^{-1}_{ii}$

- **Note**: Inequality `(32)` in the statement of Theorem 3 writes
  $$(D p)_i \ge \bigl((\hat{C}^{-1} - C \hat{C}^{-1})\underline{v}\bigr)_i - \bigl(A^{(r)}_- \bar{X}_-\bigr)_i \quad \forall i \in \mathcal{P}^{(r)},$$
  omitting the diagonal factor $\hat{C}^{-1}_{ii} = \hat{c}_{ii}^{-1}$ before $(A^{(r)}_- \bar{X}_-)_i$ that appears in the proof (Eq. `(37)`) and in Theorem 5 (Eq. `(54)`). Because $A^{(r)}_- \le 0$ and $0 < \hat{c}_{ii} < 1$ implies $\hat{c}_{ii}^{-1} > 1$, the printed inequality `(32)` is strictly weaker than the threshold needed to cancel $A^{(r)}_- X_-(t)$.
- **Counterexample**: `FinancialNetwork.counterexample_thm3_missing_inv_externalShare` in [`Analysis.lean`](Papers/arxiv_2305_00838/Analysis.lean) gives a two-company cross-holding network (`c₀₁ = c₁₀ = 1 / 2`, `vThreshold = 0`, `β = 0`, `r = ![true, false]`, `XBar = 1`, `D = 1`, `p = ![1 / 2, 0]`, `X₀ = ![0, 1]`) satisfying `(32)` and `stateNeg r (X t) ∈ H` for all $t \ge 0$, yet `X 1 0 = -1 / 4 < 0`.
- **Formalization**: Restoring `(externalShare C i.1)⁻¹` as in Eq. `(37)` (`FinancialNetwork.orthantErrorTrajectory_posIndexSet_nonneg_of_inHyperbox`) establishes nonnegativity of $X_i(t)$ for all $i \in \mathcal{P}^{(r)}$ and $t \ge 0$.

### 3. Section 4.2, Theorem 4: Orthant-Constant vs State-Dependent Feedforward Law

- **Note**: Equation `(50)` includes the state-dependent term $U(J^{(r)} X) + \mathbf{1}(\beta / 2)$ in $\underline{u}^{(r)}$, whereas the surrounding text and proof of Theorem 4 treat $\underline{u}^{(r)}$ as constant across the orthant $J^{(r)} X \in \mathcal{O}^{(r)}$ (equal to $\beta$ on $\mathcal{N}^{(r)}$ and $0$ on $\mathcal{P}^{(r)}$). In addition, the sentence following Eq. `(53)` writes $\tilde{b}^{(r)} = \hat{C} J^{(r)} x^{(r)} \ge 0$ for the vector derived in Eq. `(53)` as $J^{(r)} \hat{C} J^{(r)} \xi = \hat{C} \xi$.
- **Formalization**: Both `FinancialNetwork.feedforwardControl` and `FinancialNetwork.constFeedforwardControl` are formalized in [`Control.lean`](Papers/arxiv_2305_00838/Control.lean), proved to coincide whenever `signMatrix r *ᵥ X ∈ orthantSet r` (`FinancialNetwork.feedforwardControl_eq_constFeedforwardControl`), and shown to reduce the closed-loop offset to `externalDiag C *ᵥ ξ` (`FinancialNetwork.closedLoopOffsetVec_feedforwardControl_eq`, `FinancialNetwork.closedLoopOffsetVec_constFeedforwardControl_eq`).

### 4. Section 4.2, Theorem 5: Unconstrained Feedback Gain and Lower Sign of $X_-(t)$

- **Note**: Theorem 5 applies the open-loop argument of Theorem 3 to the closed-loop system `(49)` without restricting the feedback matrix $\tilde{K}^{(r)}$ or the lower sign of $X_-(t)$ inside $H = \{X_- \mid X_l \le \bar{X}_l\}$. If $\tilde{K}^{(r)}$ has negative healthy-to-failed entries, or if $\tilde{A}^{(r)} \ge 0$ and $X_-(t)$ takes negative values inside $H$, then $X_i(1)$ can become strictly negative for $i \in \mathcal{P}^{(r)}$.
- **Counterexamples**: `FinancialNetwork.counterexample_thm5_unconstrained_feedback` and `FinancialNetwork.counterexample_thm5_nonneg_closedLoop_negative_stateNeg` in [`Control.lean`](Papers/arxiv_2305_00838/Control.lean) construct explicit two-company counterexamples (`c₀₁ = c₁₀ = 1 / 2`) in which all printed hypotheses hold for all $t \ge 0$ while `X 1 0 < 0`.
- **Formalization**: [`Control.lean`](Papers/arxiv_2305_00838/Control.lean) proves healthy-component nonnegativity for all $t \ge 0$ under two natural conditions: (i) when healthy-to-healthy closed-loop entries are nonnegative and healthy-to-failed feedback entries vanish (`FinancialNetwork.closedLoopTrajectory_posIndexSet_nonneg_of_uncoupledFeedback`, including $\tilde{K}^{(r)} = 0$ in `FinancialNetwork.closedLoopTrajectory_zero_feedback_posIndexSet_nonneg`), and (ii) when $\tilde{A}^{(r)}$ is entrywise nonnegative and $0 \le X_-(t) \le \bar{X}_-$ (`FinancialNetwork.closedLoopTrajectory_posIndexSet_nonneg_of_closedLoopNonneg`).

### 5. Section 4.3, `(LP1)` and Theorem 6: Column vs Row Vectorization

- **Note**: Under the column-stacking convention $\tilde{k} = \mathrm{vec}(\tilde{K}) = [\tilde{K}_{\bullet 1}^T \ldots \tilde{K}_{\bullet n}^T]^T$ of Subsection 4.3, the printed bound vector $\delta = [a_{\bullet 1}^T / \hat{c}_{11} \ldots a_{\bullet n}^T / \hat{c}_{nn}]^T$ scales entry $a_{il}$ by the column share $\hat{c}_{ll}$ instead of the row share $\hat{c}_{ii}$, and $\mathbf{e}_i = e_i \otimes \mathbf{1}_n$ sums the $i$-th column of $\tilde{K}$ rather than the $i$-th row used in the proof of Theorem 6 (Eqs. `(63)`–`(64)`) and Figure 3. (The proof of Theorem 6 also prints $\tilde{k}_{il} \le a_{il} / \hat{c}_{ii}$ for $\tilde{k}_{il} \ge -a_{il} / \hat{c}_{ii}$, and Section 5 writes $\hat{K}^{(r)}$ for $\tilde{K}^{(r)}$.)
- **Counterexamples**: `FinancialNetwork.counterexample_thm6_printed_lp1_neg_entry` and `FinancialNetwork.counterexample_thm6_printed_lp1_optimal_violates_contraction` in [`ControlLP.lean`](Papers/arxiv_2305_00838/ControlLP.lean) show on a two-company network that a feasible solution of printed `(LP1)` can yield $\tilde{a}_{01} < 0$, and the unique optimal solution of printed `(LP1)` yields $\tilde{a}_{01} = 251 / 100 > 1$.
- **Formalization**: Replacing $\delta$ by `FinancialNetwork.repairedLP1Delta` ($a_{il} / \hat{c}_{ii}$) and $\mathbf{e}_i$ by `FinancialNetwork.repairedLP1RowVec` ($\mathbf{1}_n \otimes e_i$) establishes entrywise nonnegativity, zero diagonal, strict off-diagonal row-sum contraction, $L_\infty$ operator-norm contraction, invertibility of $I - \tilde{A}^{(r)}$, and Schur stability (`FinancialNetwork.closedLoopMatrix_properties_of_isRepairedLP1Feasible` and `FinancialNetwork.closedLoopMatrix_properties_of_isRepairedLP1Optimal` in [`ControlLP.lean`](Papers/arxiv_2305_00838/ControlLP.lean)).

## Source & Attribution

- **Title**: *Cascading failures: dynamics, stability and control*
- **Author(s)**: Stefanny Ramirez, Maaike Odijk, Dario Bauso
- **Copyright**: Copyright © 2023 Stefanny Ramirez, Maaike Odijk, Dario Bauso (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00838 (`arXiv:2305.00838v2`, submitted 2023-05-01); arXiv `math.OC` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, lemmas, propositions, theorems, and control/benchmark formulations from Sections 2–5 of `arXiv:2305.00838v2` are formalized inside `namespace Papers.arxiv_2305_00838.FinancialNetwork` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Model and orthant reformulation (Section 2)**: discrete-time equity dynamics $V(t + 1) = C V(t) + D p - \phi(v)$, market values $v(t) = \hat{C} V(t)$, shifted market-value errors $x(t) = v(t) - \underline{v}$, symmetric bang-bang input $U(x)$ and offset $\mathbf{1}(\beta / 2)$, orthant reflection matrices $J^{(r)}$, positive-orthant dynamics $X(t + 1) = A^{(r)} X(t) + b^{(r)}(X(t))$, safe cones $\mathcal{S}^{(r)}$, and healthy/failed block partitions.
- **Positive-systems analysis, stability, and large-scale estimates (Section 3)**: offset-vector nonnegativity (Lemma 1), structure-matrix nonnegativity under decoupled cross-holdings (Lemma 2), positive invariance of the orthant and safe cone (Theorem 1), equilibrium existence/uniqueness and asymptotic Schur stability under row-sum contraction (Theorem 2), healthy-component invariance under bounded failed states (Theorem 3), and large-scale network safety link thresholds $\hat{k}_i$, binomial failed-neighbor distributions, exceedance function $\hat{F}_n(\tau)$, and cascade size estimate $\widehat{|\mathcal{N}^{(r)}|}$ (Subsection 3.1).
- **Feedback-feedforward control and linear programming synthesis (Section 4)**: closed-loop feedback-feedforward dynamics (Subsection 4.1), feedforward designs for offset nonnegativity and healthy-block invariance (Theorems 4 and 5, Subsection 4.2), linear program `(LP1)` for closed-loop positivity and Schur stability (Theorem 6, Subsection 4.3), and linear program `(LP2)` / bipartite network flow for external-asset investment allocation (Subsection 4.4).
- **Numerical benchmark verification (Section 5)**: exact specification of the 100-company benchmark parameters (Table 1) and formal proof of the 17 / 83 company partition with respect to condition `(14)`, together with joint non-vacuity witnesses across Sections 2–4. Empirical MATLAB time-series simulation plots (Figures 5–15) are outside the scope of deductive formalization.

Five minor statement discrepancies in the preprint are documented with compiling counterexamples and proved repairs in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2305_00838/`](Papers/arxiv_2305_00838/): Root umbrella module re-exporting all submodules below.
- [`Papers/arxiv_2305_00838/Defs.lean`](Papers/arxiv_2305_00838/Defs.lean): Cross-holding matrices, external ownership shares, equity and market-error trajectories, bang-bang failure penalties, orthant reflection matrices, positive-orthant dynamics, safe cones, and block-partition submatrices (Section 2 and Section 3 preliminaries).
- [`Papers/arxiv_2305_00838/Analysis.lean`](Papers/arxiv_2305_00838/Analysis.lean): Offset nonnegativity (Lemma 1), structure-matrix nonnegativity (Lemma 2), positive invariance of orthants and safe cones (Theorem 1), unique equilibrium and asymptotic Schur stability (Theorem 2), and hyperbox healthy-component invariance (Theorem 3) (Section 3).
- [`Papers/arxiv_2305_00838/LargeScale.lean`](Papers/arxiv_2305_00838/LargeScale.lean): Homogeneous large-scale network couplings, safety link thresholds, binomial failed-neighbor distributions, cascade exceedance counts, cascade size estimates, and Section 5 numerical benchmark verification (Subsection 3.1 and Section 5).
- [`Papers/arxiv_2305_00838/Control.lean`](Papers/arxiv_2305_00838/Control.lean): Feedback-feedforward control structure and feedforward investment designs for closed-loop offset positivity and healthy-block invariance (Theorems 4 and 5, Subsections 4.1–4.2).
- [`Papers/arxiv_2305_00838/ControlLP.lean`](Papers/arxiv_2305_00838/ControlLP.lean): State-feedback linear program `(LP1)` and closed-loop Schur stability (Theorem 6, Subsection 4.3), plus external-asset investment linear program `(LP2)` and bipartite network-flow equivalence (Subsection 4.4).
- `## Formalization Notes`: Statement discrepancies and formalization notes with references to compiling counterexamples and amended theorems.
