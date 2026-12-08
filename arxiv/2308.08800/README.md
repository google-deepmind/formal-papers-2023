# Formalization of `arXiv:2308.08800v1`: Secure Transmission in NOMA-enabled Industrial IoT with Resource-Constrained Untrusted Devices

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Sapna Thapar, Deepak Mishra, and Ravikant Saini, *"Secure Transmission in NOMA-enabled Industrial IoT with Resource-Constrained Untrusted Devices"*, `arXiv:2308.08800v1` (<https://arxiv.org/abs/2308.08800>, compiled source `R1.tex`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in the compiled LaTeX source of Sapna Thapar, Deepak Mishra, and Ravikant Saini, *"Secure Transmission in NOMA-enabled Industrial IoT with Resource-Constrained Untrusted Devices"*, `arXiv:2308.08800v1` (`R1.tex`, lines 1–468), together with explicit compiling Lean 4 counterexamples on genuine system parameters and the repaired sharp characterizations in `namespace InformationTheory.NOMA`.

---

### 1. Inequality Direction in Proof of Proposition 1 (`\label{P1}`, Equations `(4)`–`(5)`)

* **Source location**: `arXiv:2308.08800v1`, `R1.tex`, Section III-A, Proof of Proposition 1, Equations `(4)`–`(5)` (lines 176–182).
* **Note**: Under decoding order $\mathbf{D}_1 = [2, 2; 1, 1]$ with standing assumptions $0 < |h_2|^2 < |h_1|^2$, $\rho_t > 0$, $0 \le \alpha \le 1$, and $0 \le \beta_{ij} \le 1$, the condition $\Gamma^{[1]}_{11} > \Gamma^{[1]}_{12}$ for $R^{[1]}_{s1} > 0$ rearranges to
  $$(1 - \alpha)|h_1|^2 |h_2|^2 \rho_t (\beta_{21} - \beta_{22}) < |h_1|^2 - |h_2|^2.$$
  Equations `(4)`–`(5)` divide through by $\beta_{22} - \beta_{21}$ to state the upper bound
  $$0 < \alpha < 1 + \frac{|h_1|^2 - |h_2|^2}{|h_1|^2 |h_2|^2 \rho_t (\beta_{22} - \beta_{21})}.$$
  When $\beta_{22} < \beta_{21}$, the factor $\beta_{22} - \beta_{21}$ is strictly negative, so dividing by $\beta_{22} - \beta_{21}$ reverses the inequality sign: the exact condition on $\alpha \in [0, 1]$ is instead the lower bound
  $$\max\left\{0,\, 1 + \frac{|h_1|^2 - |h_2|^2}{|h_1|^2 |h_2|^2 \rho_t (\beta_{22} - \beta_{21})}\right\} < \alpha.$$
  Conversely, when $\beta_{21} \le \beta_{22}$, $(1 - \alpha)|h_1|^2|h_2|^2\rho_t(\beta_{21} - \beta_{22}) \le 0 < |h_1|^2 - |h_2|^2$ holds automatically for all $\alpha \in (0, 1]$, so the exact condition on $\alpha \in [0, 1]$ is simply $0 < \alpha$ (whereas `(4)`–`(5)` evaluates to an upper bound strictly below $1$ whenever $\beta_{21} < \beta_{22}$ and $|h_1|^2 - |h_2|^2 < |h_1|^2|h_2|^2\rho_t(\beta_{22} - \beta_{21})$).
* **Compiling Lean counterexample**: `erratum_prop1_proof_bound_counterexample` in [`DecodingOrders.lean`](Papers/arxiv_2308_08800/DecodingOrders.lean). On the valid parameter choice $|h_1|^2 = 2$, $|h_2|^2 = 1$, $\rho_t = 2$, $\beta_{21} = 1/2$, $\beta_{22} = 0$, the upper bound in `(4)`–`(5)` evaluates to $0 < \alpha < 1/2$, yet $\alpha = 1/4 \in (0, 1/2)$ yields $R^{[1]}_{s1} = 0$, while $\alpha = 3/4 \notin (0, 1/2)$ yields $R^{[1]}_{s1} > 0$.
* **Sharp formalization**: Proved in `isPositiveSecrecy_d1_u1_iff`, `isPositiveSecrecy_d1_u1_iff_of_lt` ($\beta_{22} < \beta_{21}$), and `isPositiveSecrecy_d1_u1_iff_of_le` ($\beta_{21} \le \beta_{22}$). Note that Proposition 1 itself (`exists_alpha_isPositiveSecrecy_d1_u1` and `not_isJointlySecure_d1`) remains valid on $[0, 1]$ because $\alpha = 1$ always lies above the true lower bound.

---

### 2. Joint Security Interval Nonemptiness in Propositions 2 and 4 (`\label{P2}`, Equations `(6)` and `(10)`)

* **Source location**: `arXiv:2308.08800v1`, `R1.tex`, Section III-B1, Proposition 2, Equation `(6)` (lines 193–196), and Section III-B3, Proposition 4, Equation `(10)` (lines 234–237).
* **Note**: Proposition 2 states unconditionally that decoding order $\mathbf{D}_2 = [2, 1; 1, 2]$ achieves positive secrecy rates for both devices on the open power-allocation interval
  $$\frac{|h_1|^2 - |h_2|^2}{|h_1|^2 |h_2|^2 \rho_t (1 - \beta_{12})} < \alpha < 1.$$
  Under the standing assumptions $0 < |h_2|^2 < |h_1|^2$, $\rho_t > 0$, $0 \le \alpha \le 1$, and $0 \le \beta_{ij} \le 1$, this open interval is nonempty if and only if both $\beta_{12} < 1$ and
  $$\frac{|h_1|^2 - |h_2|^2}{|h_1|^2 |h_2|^2 \rho_t (1 - \beta_{12})} < 1.$$
  When $\rho_t$ is small or $\beta_{12}$ is sufficiently close to $1$, the lower bound is $\ge 1$, so no $\alpha \in [0, 1]$ yields joint security. The same nonemptiness requirement $\frac{|h_1|^2 - |h_2|^2}{|h_1|^2 |h_2|^2 \rho_t (\beta_{11} - \beta_{12})} < 1$ applies to Equation `(10)` for $\mathbf{D}_4$ in Proposition 4 (in addition to $\beta_{12} < \beta_{11}$, which Remark 2 already notes).
* **Compiling Lean counterexample**: `erratum_prop2_feasibility_counterexample` in [`DecodingOrders.lean`](Papers/arxiv_2308_08800/DecodingOrders.lean). On the strictly interior parameters $|h_1|^2 = 2$, $|h_2|^2 = 1$, $\rho_t = 1$, and $\beta_{ij} = 1/2 \in (0, 1)$ (where every standing inequality is strict and all denominators are positive), the lower bound equals $1$ and $\neg \exists \alpha,\, \mathrm{IsJointlySecure}\; g\; \rho_t\; \alpha\; \beta\; \mathbf{D}_2$.
* **Sharp formalization**: Proved in `isJointlySecure_d2_iff`, `not_isJointlySecure_d2_of_beta12_eq_one`, and `exists_alpha_isJointlySecure_d2_iff` for $\mathbf{D}_2$, and in `isJointlySecure_d4_iff`, `not_isJointlySecure_d4_of_le`, and `exists_alpha_isJointlySecure_d4_iff` for $\mathbf{D}_4$.

---

### 3. Perfect-SIC Boundary Degeneration in Lemma 2 (`\label{Lemma_1}`, Equations `(17)` and `(19)`)

* **Source location**: `arXiv:2308.08800v1`, `R1.tex`, Section IV-C2, Lemma 2 (`\label{Lemma_1}` in `.tex` source), Equation `(11)`, Equation `(17)`, Equation `(19)`, and Case 4 (lines 302–374).
* **Note**: Section II-D (`\label{achievable_secrecyrates}`, line 131) explicitly defines $\beta_{\widehat{n}m} = 0$ as the perfect-SIC regime within the standing range $0 \le \beta_{\widehat{n}m} \le 1$. In Lemma 2, the closed-form quadratic root formulas `(17)` for Case 2 ($\alpha^*_1, \alpha^*_2$) and `(19)` for Case 3 ($\alpha^*_3, \alpha^*_4$) divide by $\beta_{12}(\beta_{12} - 1)|h_1|^2 |h_2|^2 \rho_t$ and $\beta_{21}(\beta_{21} - 1)|h_1|^2 |h_2|^2 \rho_t$, respectively. At $\beta_{12} = 0$ (respectively $\beta_{21} = 0$), the quadratic leading coefficient and denominator vanish identically, and the stationarity equation $\frac{\mathrm{d}R^{[2]}_{s2}}{\mathrm{d}\alpha} = 0$ (respectively $\frac{\mathrm{d}R^{[2]}_{s1}}{\mathrm{d}\alpha} = 0$) reduces to a linear equation with unique root
  $$\alpha^*_{2,0} = \alpha^*_{3,0} = \frac{1}{2} + \frac{|h_1|^2 - |h_2|^2}{2 |h_1|^2 |h_2|^2 \rho_t}.$$
  Moreover, at $\beta_{12} = \beta_{21} = 0$, the Case 4 cubic $M_1\alpha^3 + M_2\alpha^2 + M_3\alpha + M_4 = 0$ also degenerates and does not have $\alpha^*_{2,0}$ as a root.
* **Compiling Lean counterexample**: `erratum_lemma2_perfect_sic_counterexample` in [`OptimalPowerAllocation.lean`](Papers/arxiv_2308_08800/OptimalPowerAllocation.lean). At $|h_1|^2 = 2$, $|h_2|^2 = 1$, $\rho_t = 10$, and perfect SIC $\beta_{ij} = 0 \in [0, 1]$, the unique strict global maximizer of $\min\{R^{[2]}_{s1}, R^{[2]}_{s2}\}$ on the feasible interval $(1/20, 1)$ is $\widehat{\alpha} = 21/40$, where both quadratic denominators in `(17)` and `(19)` vanish and the Case 4 cubic polynomial evaluates to a nonzero value.
* **Sharp formalization**: `alphaStar2Zero_eq_of_deriv_eq_zero` and `alphaStar3Zero_eq_of_deriv_eq_zero` establish the exact linear stationary root at $\beta_{12} = 0$ and $\beta_{21} = 0$, and `allPowerCandidates` / `optimalPowerAlloc` incorporate these boundary roots cleanly so `optimalPowerAlloc_isMaxOn` and `optimalPowerAlloc_joint_global_optimal` hold across the entire range $0 \le \beta_{ij} \le 1$ with $\beta_{12} < 1$ and $\alpha_{\min} < 1$.

## Source & Attribution

* **Title**: *Secure Transmission in NOMA-enabled Industrial IoT with Resource-Constrained Untrusted Devices*
* **Authors**: Sapna Thapar, Deepak Mishra, and Ravikant Saini
* **Copyright**: Copyright © 2023 Sapna Thapar, Deepak Mishra, and Ravikant Saini (retained under the Creative Commons Attribution 4.0 International license)
* **Source**: <https://arxiv.org/abs/2308.08800> (`arXiv:2308.08800v1`, submitted 2023-08-17, `cs.IT` / `math.IT`)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL <https://creativecommons.org/licenses/by/4.0/>, legal code <https://creativecommons.org/licenses/by/4.0/legalcode>
* **Disclaimer of Warranties**: As provided in Section 5 of the CC BY 4.0 license (<https://creativecommons.org/licenses/by/4.0/legalcode>), the source preprint is licensed without warranties of any kind.
* **Modifications / Adaptation Notice**: The Lean 4 modules under [`Papers/arxiv_2308_08800/`](.), the umbrella module [`Papers/arxiv_2308_08800/`](Papers/arxiv_2308_08800/), and the documentation [`README.md`](README.md) are an AI-generated Lean 4 formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization is verified under standard Lean axioms (`[propext, Classical.choice, Quot.sound]`), with zero `sorry`s and no custom axioms. It formalizes the analytical mathematical model and optimization theory of `arXiv:2308.08800v1`:

1. **System Model & Physical-Layer Secrecy Rates (Section II)**: Two-device untrusted NOMA broadcast channel (`U_1`, `U_2`) with Rayleigh fading power gains (`rayleighPowerMeasure`, proved to be a probability measure supported on `(0, ∞)`), linear residual interference (RI) factors $\beta_{ij} \in [0, 1]$ under imperfect successive interference cancellation (SIC), all four $2 \times 2$ decoding orders $\mathbf{D}_1, \mathbf{D}_2, \mathbf{D}_3, \mathbf{D}_4$, SINRs, Shannon data rates, and physical-layer secrecy rates (both in terms of channel power gains $|h_m|^2$ and complex channel gains $h_m \in \mathbb{C}$).
2. **Feasible Secure Decoding Orders (Section III, Remarks 2–3, Appendices A–B)**: Necessary and sufficient power-allocation characterizations for positive secrecy rates under $\mathbf{D}_1$ (Proposition 1), $\mathbf{D}_2$ (Proposition 2), $\mathbf{D}_3$ (Proposition 3 and Appendix A), and $\mathbf{D}_4$ (Proposition 4, Remark 2, and Appendix B), establishing that $\mathbf{D}_1$ and $\mathbf{D}_3$ can never secure the weak device $U_2$ and reducing jointly secure decoding orders to $\mathbb{S} = \{\mathbf{D}_2, \mathbf{D}_4\}$ (Remark 3).
3. **Optimal Secure Decoding Order & Epigraph Reformulations (Section IV-A–C1)**: Joint max-min secrecy fairness problem $\mathcal{P}_1$, device-by-device SINR and secrecy-rate dominance of $\mathbf{D}_2$ over $\mathbf{D}_4$ (Lemma 1), and rigorous equivalences across the reduced formulations $\mathcal{P}_{1a}$, $\mathcal{P}_{1b}$, and $\mathcal{P}_{1c}$.
4. **KKT Analysis & Closed-Form Global Optimal Power Allocation (Section IV-C2)**: Smooth derivative calculus for $R^{[2]}_{s1}(\alpha)$ and $R^{[2]}_{s2}(\alpha)$, closed-form stationary roots for Case 2 ($\alpha^*_1, \alpha^*_2$ and the $\beta_{12} = 0$ boundary root $\alpha^*_{2,0}$), Case 3 ($\alpha^*_3, \alpha^*_4$ and the $\beta_{21} = 0$ boundary root $\alpha^*_{3,0}$), and Case 4 (the cubic equation $M_1\alpha^3 + M_2\alpha^2 + M_3\alpha + M_4 = 0$), KKT necessity on `p1cProgram` (`Optimization.NonlinearProgram`), and global optimality of `optimalPowerAlloc` ($\widehat{\alpha}$) over both power allocation and decoding order (Lemma 2).
5. **Deterministic Section V Benchmarks & Statement Discrepancies**: Deterministic analytical curve and benchmark witnesses for Section V (Figures 1, 2, and 5), together with three compiling counterexamples on genuine system parameters witnessing statement discrepancies in `arXiv:2308.08800v1` (detailed in `## Formalization Notes`).

**Scope boundary**: The empirical $10^3$-trial Monte Carlo Rayleigh simulation averages plotted in Section V (Figures 2–4, `R1.tex` lines 377–419) are numerical simulation figures rather than analytical theorems and are not executed in Lean, though the underlying Rayleigh channel power gain distribution (`rayleighPowerMeasure`) and deterministic analytical formulas are formalized.

## Module Structure & Source Correspondence

All declarations live in `namespace InformationTheory.NOMA`.

| Module | Source Location (`arXiv:2308.08800v1`) | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_08800/`](Papers/arxiv_2308_08800/) | Full paper umbrella | Re-exports all four submodules |
| [`SystemModel.lean`](Papers/arxiv_2308_08800/SystemModel.lean) | Section II (`\label{section2}`–`\label{achievable_secrecyrates}`), Equations `(1)`–`(5)`, Table 1, Remarks 1 & 3 | `otherDevice`, `pathLossMean`, `rayleighPowerMeasure`, `isProbabilityMeasure_rayleighPowerMeasure`, `superposedSignal`, `receivedSignal`, `DecodingOrder`, `decodingOrderOne`–`decodingOrderFour`, `allDecodingOrders`, `secureDecodingOrders`, `sigPowerCoeff`, `interfPowerCoeff`, `sinr`, `dataRate`, `secrecyRate`, `minSecrecyRate`, `IsJointlySecure`, `IsJointlySecureComplex` |
| [`DecodingOrders.lean`](Papers/arxiv_2308_08800/DecodingOrders.lean) | Section III, Propositions 1–4 (`\label{P1}`–`\label{P4}`), Remarks 2–3, Appendices A–B | `secrecyRate_d1_u2_eq_zero`, `not_isJointlySecure_d1`, `isPositiveSecrecy_d1_u1_iff`, `d2AlphaLowerBound`, `isJointlySecure_d2_iff`, `exists_alpha_isJointlySecure_d2_iff`, `secrecyRate_d3_u2_eq_zero`, `not_isJointlySecure_d3`, `isPositiveSecrecy_d3_u1_iff_of_lt`, `d4AlphaLowerBound`, `isJointlySecure_d4_iff`, `exists_alpha_isJointlySecure_d4_iff`, `mem_secureDecodingOrders_of_isJointlySecure`, `erratum_prop1_proof_bound_counterexample`, `erratum_prop2_feasibility_counterexample` |
| [`OptimalDecodingOrder.lean`](Papers/arxiv_2308_08800/OptimalDecodingOrder.lean) | Section IV-A–C1 (`\label{section4}`–`\label{problem_re_formulation}`), Lemma 1, Problems $\mathcal{P}_1, \mathcal{P}_{1a}, \mathcal{P}_{1b}, \mathcal{P}_{1c}$ | `ProblemP1Feasible`, `IsProblemP1Optimal`, `sinr_d4_le_d2_u1`, `sinr_d2_le_d4_u2`, `secrecyRate_d4_le_d2`, `minSecrecyRate_le_d2`, `optimal_secure_decoding_order`, `isProblemP1Optimal_d2_of_exists`, `isProblemP1Optimal_d2_iff_p1a`, `isProblemP1bOptimal_iff_p1a`, `isProblemP1Optimal_d2_iff_p1c` |
| [`OptimalPowerAllocation.lean`](Papers/arxiv_2308_08800/OptimalPowerAllocation.lean) | Section IV-C2, Lemma 2, Equations `(11)`–`(20)`, Section V (`\label{section5}`, Figures 1, 2, 5) | `hasDerivAt_secrecyRate_d2_0`, `hasDerivAt_secrecyRate_d2_1`, `alphaStar1`, `alphaStar2`, `alphaStar2Zero`, `alphaStar3`, `alphaStar4`, `alphaStar3Zero`, `case4CubicPoly`, `p1cProgram`, `exists_isKKTPoint_of_isMaxOn_d2`, `allPowerCandidates`, `feasiblePowerCandidates`, `optimalPowerAlloc`, `optimalPowerAlloc_isMaxOn`, `optimalPowerAlloc_joint_global_optimal`, `optimalPowerAlloc_joint_global_optimal_complex`, `section5_fig1_witness`, `section5_fig2_witness`, `section5_conventional_d1_zero_minSecrecyRate`, `erratum_lemma2_perfect_sic_counterexample` |

## Verification

Built and checked from the repository root with:

```bash
lake build
lake exe runLinter --no-build \
  'Papers.arxiv_2308_08800.SystemModel' \
  'Papers.arxiv_2308_08800.DecodingOrders' \
  'Papers.arxiv_2308_08800.OptimalDecodingOrder' \
  'Papers.arxiv_2308_08800.OptimalPowerAllocation'
lake exe axioms --module 'Papers.arxiv_2308_08800'
```
