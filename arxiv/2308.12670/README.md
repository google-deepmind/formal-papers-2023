# Optimal Data Pooling for Shared Learning in Maintenance Operations (`arXiv:2308.12670v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled LaTeX source `paper.tex` (`arXiv:2308.12670v2`).

### 1. One-Period-to-Horizon (`t = T - 1`) Bellman Formulas (`paper.tex:395,399`)

- **Source statements (`\label{eq:decomposedAltAsymtpote}` and `\label{eq:decomposedAltAsymtpoteEqn}`)**:
  In Section 4 (`paper.tex:394-400`), for $x < \xi_i$ at decision epoch $t = T - 1$, the source writes
  $$\tilde{V}^{N,i}_{T-1}(x,k) = \min\Bigl\{ c^i_p + \mathbb{P}[Z \ge \xi_i] \cdot c^i_u + (1 - \mathbb{P}[Z \ge \xi_i]) \cdot c^i_p \; ; \; \mathbb{P}[Z \ge \xi_i - x] \cdot c^i_u + (1 - \mathbb{P}[Z \ge \xi_i - x]) \cdot c^i_p \Bigr\}$$
  and characterizes non-optimality of preventive maintenance by the strict inequality
  $$c^i_p + \mathbb{P}[Z \ge \xi_i] \cdot c^i_u + (1 - \mathbb{P}[Z \ge \xi_i]) \cdot c^i_p > \mathbb{P}[Z \ge \xi_i - x] \cdot c^i_u + (1 - \mathbb{P}[Z \ge \xi_i - x]) \cdot c^i_p.$$
- **Note**:
  By the terminal cost definition $\tilde{V}^{N,i}_T(x', k') = C_i(x') = \mathbb{I}_i(x') c^i_u$ (`paper.tex:302`), a non-failed component ($x' < \xi_i$) incurs terminal cost $0$, not $c^i_p$. Thus the $(1 - \mathbb{P}[\cdots]) \cdot c^i_p$ terms do not appear in the exact $t = T - 1$ Bellman recursion; the exact identity is
  $$\tilde{V}^{N,i}_{T-1}(x,k) = \min\Bigl\{ c^i_p + \mathbb{P}[Z \ge \xi_i] \cdot c^i_u \; ; \; \mathbb{P}[Z \ge \xi_i - x] \cdot c^i_u \Bigr\}.$$
  Because $0 < c^i_p < c^i_u$ implies $c^i_u - c^i_p > 0$, the extra $(1 - \mathbb{P}[\cdots]) c^i_p$ terms change the threshold probability from $c^i_p / c^i_u$ to $c^i_p / (c^i_u - c^i_p)$, whereas the asymptotic conclusion $\lim_{k \to \infty} \delta_i^{(k,t)} = \xi_i$ in Proposition 3 remains unaffected.
- **Formalization & Counterexample**:
  - Corrected exact identity: `Papers.arxiv_2308_12670.cbmAltValue_pred_horizon_eq` in [`MaintenanceStructure.lean`](Papers/arxiv_2308_12670/MaintenanceStructure.lean).
  - Concrete witness showing disagreement at $(\alpha_0, \beta_0) = (1, 1)$, $N = 1$, $T = 1$, $\xi = 2$, $x = 1$, $k = 0$, $c_p = 1$, $c_u = 9/2$: `Papers.arxiv_2308_12670.exists_eq_decomposedAltAsymtpote_discrepancy` in [`MaintenanceStructure.lean`](Papers/arxiv_2308_12670/MaintenanceStructure.lean).

### 2. Strict Positivity of the Control Limit in Proposition 2 (`paper.tex:367`)

- **Source statement**:
  Proposition 2 states that for each $t \in \{0, 1, \ldots, T-1\}$, $k \in \mathbb{N}_0$, and $i \in \mathcal{N}$, there exists a control limit $\delta_i^{(k,t)}$ with $0 < \delta_i^{(k,t)} \le \xi_i$ such that replacement is optimal if and only if $x \ge \delta_i^{(k,t)}$.
- **Discrepancy & Resolution**:
  Section 2 (`paper.tex:231,233`) specifies $\xi_i \in \mathbb{N}_+$ (so $0 < \xi_i$) and $0 < c^i_p < c^i_u$. Both strict inequalities $0 < \xi_i$ and $0 < c^i_p$ are essential for $0 < \delta_i^{(k,t)}$: if $c^i_p = 0$, preventive replacement at $x = 0$ incurs no immediate cost and resets deterioration from $0$ to $0$, making replacement optimal at $x = 0$ and forcing $\delta_i^{(k,t)} = 0$.
- **Formalization & Boundary Witness**:
  - Formalized statement with explicit $0 < \xi$ and $0 < c_p$: `Papers.arxiv_2308_12670.exists_cbmControlLimit` and `Papers.arxiv_2308_12670.cbmControlLimit_pos` in [`MaintenanceStructure.lean`](Papers/arxiv_2308_12670/MaintenanceStructure.lean).
  - Boundary witness at $c_p = 0$: `Papers.arxiv_2308_12670.cbmControlLimit_eq_zero_of_cp_eq_zero` in [`MaintenanceStructure.lean`](Papers/arxiv_2308_12670/MaintenanceStructure.lean).

### 3. Spare Parts Inventory Parameter Conditions and Appendix A.6 Notation (`paper.tex:518-552,691-723`)

- **Standing parameter assumptions (`\label{Pooling:spare}`, `paper.tex:511-552`)**:
  Section 6 introduces unit transportation cost $c_v^i$, holding cost $c_h^i$, and backorder cost $c_b^i$ without explicitly writing $c_v^i \ge 0$, $c_h^i > 0$, and $c_v^i < c_b^i$ in the proposition statements. Positivity $c_h^i > 0$ ensures $\lim_{a \to +\infty} \Delta G^{N,i}_t(a, k) = c_v^i + c_h^i > 0$ so the unconstrained minimizer $\delta_i^{(k,t)} \in \mathbb{Z}$ exists, while $c_v^i < c_b^i$ ensures $\Delta G^{N,i}_t(a, k) < 0$ for $a < 0$ so backorders are never deliberately left unfulfilled ($\delta_i^{(k,t)} \ge 0$). These conditions are stated explicitly in [`SparePartsMDP.lean`](Papers/arxiv_2308_12670/SparePartsMDP.lean) and [`SparePartsPolicy.lean`](Papers/arxiv_2308_12670/SparePartsPolicy.lean).
- **Minor typographical slips in Appendix A.6**:
  - `paper.tex:691`: The piecewise value formula writes $G^{N,i}_{t+1}(\delta_i^{(k,t)}, k)$ instead of $G^{N,i}_t(\delta_i^{(k,t)}, k)$ (`spareAltValue_eq_piecewise` in [`SparePartsMDP.lean`](Papers/arxiv_2308_12670/SparePartsMDP.lean)).
  - `paper.tex:719`: The inductive step writes $\delta_i^{(k^+, t)} \ge \delta_i^{(k^-, t)}$ instead of $\delta_i^{(k^+, t+1)} \ge \delta_i^{(k^-, t+1)}$ when stating the induction hypothesis at epoch $t + 1$.
  - `paper.tex:721-723`: Expectation subscripts write $\mathbb{E}_{(Z(k^-), Z(k^-))}$ and $\mathbb{E}_{(Z(K^+), Z(k^+))}$ for $\mathbb{E}_{(Z(k^-), K(k^-))}$ and $\mathbb{E}_{(Z(k^+), K(k^+))}$.

## Source & Attribution

- **Title**: *Optimal data pooling for shared learning in maintenance operations*
- **Author(s)**: Collin Drent, Melvin Drent, Geert-Jan van Houtum
- **Copyright**: Copyright © 2023 Collin Drent, Melvin Drent, Geert-Jan van Houtum (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12670 (`arXiv:2308.12670v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a complete Lean 4 formalization of all theoretical results in Collin Drent, Melvin Drent, and Geert-Jan van Houtum, *Optimal data pooling for shared learning in maintenance operations* (`arXiv:2308.12670v2`, `paper.tex`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Gamma–Poisson Bayesian Learning & Stochastic Dominance (Section 2, Equations 1–2, Lemma 1, Appendix A.1)**:
   - Initial Gamma rate prior $\Lambda \sim \mathrm{Gamma}(\alpha_0, \beta_0)$ with mean $\mathbb{E}[\Lambda] = \alpha_0 / \beta_0$, coefficient of variation $\mathrm{cv}_\Lambda = 1 / \sqrt{\alpha_0}$, and inverse reparameterization.
   - Pooled conjugate posterior hyperparameters $\alpha_t = \alpha_0 + k$ and $\beta_t = \beta_0 + N \cdot t$, batch sequential updating along observation histories, and negative-binomial posterior predictive law $\mathrm{NB}(\alpha_t, \beta_t / (\beta_t + 1))$.
   - Coordinate-versus-complement product decomposition for $N$ i.i.d. negative-binomial increments and first-order stochastic monotonicity of the single-system and bivariate posterior predictive laws in the cumulative increment count $k$ (Lemma 1).
2. **Condition-Based Maintenance MDP Decomposition (Section 3, Theorem 1, Remark 1)**:
   - Joint $N$-system finite-horizon Bayesian MDP value function $V^N_t(\mathbf{x}, k)$ and two-dimensional single-system alternative MDP value function $\tilde{V}^{N,i}_t(x, k)$.
   - General conjugate-pair decomposition criterion (Remark 1) and exact additive value-function decomposition $V^N_t(\mathbf{x}, k) = \sum_{i=1}^N \tilde{V}^{N,i}_t(x_i, k)$ for all $t \le T$ (Theorem 1).
3. **Structural Properties, Asymptotic Control Limits & Pooling Savings (Sections 4–5, Propositions 1–3, Appendix A.2–A.4)**:
   - Monotonicity of $\tilde{V}^{N,i}_t(x, k)$ and $V^N_t(\mathbf{x}, k)$ in deterioration levels and cumulative pooled increments $k$ (Proposition 1).
   - Existence of optimal control limits $0 < \delta_i^{(k,t)} \le \xi_i$ characterizing preventive replacement (Proposition 2).
   - Asymptotic convergence $\lim_{k \to \infty} \delta_i^{(k,t)} = \xi_i$ (Proposition 3), together with an explicit non-monotonicity witness illustrating Figure 1 and formal properties of the relative pooling savings $\% \Delta = 100(1 - \tilde{V}^N_0(0, 0) / \tilde{V}^1_0(0, 0))$ (Section 5).
4. **Multi-Warehouse Spare Parts Inventory MDP (Section 6, Theorem 2, Propositions 4–6, Appendix A.5–A.6)**:
   - Multi-warehouse Bayesian spare parts inventory value function $V^N_t(\mathbf{x}, k)$ and decomposed two-dimensional value function $\tilde{V}^{N,i}_t(x, k)$, establishing the exact decomposition $V^N_t(\mathbf{x}, k) = \sum_{i=1}^N \tilde{V}^{N,i}_t(x_i, k)$ (Theorem 2).
   - Discrete convexity of $\tilde{V}^{N,i}_t(x, k)$ and coordinatewise convexity of $V^N_t(\mathbf{x}, k)$ in net inventory levels (Proposition 4).
   - Optimality of order-up-to policies $a_i = \max(x_i, \delta_i^{(k,t)})$, antitonicity of the discrete differences $\Delta G^{N,i}_t(a, k)$ and $\Delta \tilde{V}^{N,i}_t(x, k)$ in $k$ (Proposition 6), and monotonicity of the optimal order-up-to target levels $\delta_i^{(k,t)}$ in $k$ (Proposition 5), accompanied by a strict-increase witness.

Empirical simulation tables in Section 5 (`Table 1`, `Table 2`, `Figure 2`) are numerical evaluations rather than mathematical theorems; the mathematical definitions underlying Section 5 (`GammaPrior.mean`, `GammaPrior.cv`, `GammaPrior.ofMeanCv`, `poolingRelativeSavings`) and its analytical boundary bounds are formalized in `GammaPrior.lean` and `MaintenanceStructure.lean`.

## Module Map

- [`Papers/arxiv_2308_12670/`](Papers/arxiv_2308_12670/): Root umbrella module re-exporting all six formalization modules.
- [`Papers/arxiv_2308_12670/GammaPrior.lean`](Papers/arxiv_2308_12670/GammaPrior.lean): Initial Gamma prior, moment reparameterization, and pooled conjugate updates.
- [`Papers/arxiv_2308_12670/BayesianModel.lean`](Papers/arxiv_2308_12670/BayesianModel.lean): Negative-binomial posterior predictive distribution, coordinate-complement product reduction, and Lemma 1.
- [`Papers/arxiv_2308_12670/MaintenanceMDP.lean`](Papers/arxiv_2308_12670/MaintenanceMDP.lean): Condition-based maintenance MDP formulation, Remark 1, and Theorem 1.
- [`Papers/arxiv_2308_12670/MaintenanceStructure.lean`](Papers/arxiv_2308_12670/MaintenanceStructure.lean): Propositions 1–3, non-monotonicity witness, and Section 5 relative savings.
- [`Papers/arxiv_2308_12670/SparePartsMDP.lean`](Papers/arxiv_2308_12670/SparePartsMDP.lean): Spare parts inventory MDP, Theorem 2, and Proposition 4.
- [`Papers/arxiv_2308_12670/SparePartsPolicy.lean`](Papers/arxiv_2308_12670/SparePartsPolicy.lean): Proposition 5, Proposition 6, joint order-up-to optimality, and strict monotonicity witness.
- `## Formalization Notes`: Minor statement and proof discrepancies observed in `arXiv:2308.12670v2`.
