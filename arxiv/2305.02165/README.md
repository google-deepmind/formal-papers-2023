# On a Unified and Simplified Proof for the Ergodic Convergence Rates of PPM, PDHG and ADMM

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On a Unified and Simplified Proof for the Ergodic Convergence Rates of PPM, PDHG and ADMM*
- **Author(s)**: Haihao Lu, Jinwen Yang
- **Copyright**: Copyright © 2023 Haihao Lu, Jinwen Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02165 (`arXiv:2305.02165v2`, submitted 3 May 2023); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This repository directory provides a complete, `sorry`-free Lean 4 formalization of Haihao Lu and Jinwen Yang's paper *On a Unified and Simplified Proof for the Ergodic Convergence Rates of PPM, PDHG and ADMM* (`arXiv:2305.02165v2`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The formalization establishes the unified degenerate-metric proximal point framework on real inner product spaces (along with finite-dimensional `EuclideanSpace ℝ (Fin n)` and `Matrix` specializations):

1. **Degenerate-Metric Proximal Point Equivalences (`Papers/arxiv_2305_02165/SplittingEquiv.lean`)**:
   - **Lemma 1 (`ppm_isGenericProxIter`, `isPpmIter_iff_isGenericProxIter`)**: equivalence of the Proximal Point Method (PPM, Algorithm 1) with $\frac{1}{\eta}(z^k - z^{k+1}) \in \mathcal{F}(z^{k+1})$.
   - **Lemma 2 (`pdhg_isGenericProxIter`, `pdhg_isGenericProxIter_iff`, `pdhgReal_isGenericProxIter`, `pdhgReal_isGenericProxIter_iff`, `pdhg_isGenericProxIter_fenchelConjugate`, `pdhg_isGenericProxIter_inGamma0`, `pdhg_isGenericProxIter_euclidean`)**: equivalence of Primal--Dual Hybrid Gradient (PDHG, Algorithm 2) with $M_{1/\eta}(z^k - z^{k+1}) \in \mathcal{F}_{\mathrm{PDHG}}(z^{k+1})$ where $M_{1/\eta} = \begin{pmatrix} \frac{1}{\eta} I & A^* \\ A & \frac{1}{\eta} I \end{pmatrix}$, including Fenchel-conjugate $g^*$ and Hilbert-space $\Gamma_0$ formulations.
   - **Lemma 3 (`admm_isGenericProxIter`, `admm_isGenericProxIter_iff`, `admmReal_isGenericProxIter`, `admm_isGenericProxIter_euclidean`)**: equivalence of three-block Alternating Direction Method of Multipliers (ADMM, Algorithm 3) with $P_{\mathrm{ADMM},\eta}(z^k - z^{k+1}) \in \mathcal{F}_{\mathrm{ADMM}}(z^{k+1})$ where $P_{\mathrm{ADMM},\eta} = \begin{pmatrix} 0 & 0 & 0 \\ 0 & \eta A^* A & -A^* \\ 0 & -A & \frac{1}{\eta} I \end{pmatrix}$.
2. **Unified $\mathcal{O}(1/k)$ Ergodic Convergence Rates (`Papers/arxiv_2305_02165/ErgodicRates.lean`)**:
   - **Theorem 1 (`unified_ergodic_rate`, `unified_ergodic_rate_constrained`, `unified_ergodic_rate_ereal`)**: for any self-adjoint positive-semidefinite operator $P \succeq 0$, the Cesàro average iterate $\bar{z}^k = \frac{1}{k}\sum_{i=1}^k z^i$ satisfies $L(\bar{x}^k, \lambda) - L(x, \bar{\lambda}^k) \le \frac{\|z - z^0\|_P^2}{2k}$ for all $k \ge 1$.
   - **Corollaries 1--3 & Remark 1 (`ppm_ergodic_rate`, `pdhg_ergodic_rate_real`, `pdhg_ergodic_rate_ereal`, `pdhg_ergodic_rate_fenchelConjugate`, `pdhg_ergodic_rate_inGamma0`, `pdhg_ergodic_rate_euclidean`, `admm_ergodic_rate_real`, `admm_ergodic_rate_ereal`, `admm_ergodic_rate_euclidean`, `admm_primal_bound_real`, `admm_primal_bound_ereal`, `admm_primal_bound_euclidean`, `admm_primal_feasibility_residual_bound`, `admm_primal_feasibility_residual_bound_ereal`, `admm_primal_objective_gap_bound`, `admm_primal_objective_gap_bound_ereal`)**: $\mathcal{O}(1/k)$ ergodic primal--dual gap bounds for PPM ($\eta > 0$), PDHG ($\eta > 0$ with $\eta \|A\| \le 1$), and ADMM ($\eta > 0$), together with the ADMM primal optimality--feasibility bound, $\mathcal{O}(1/k)$ primal feasibility residual estimate, and $\mathcal{O}(1/k)$ objective suboptimality bound in both real-valued and extended-real settings.
3. **Linearized and Inexact Extensions (`Papers/arxiv_2305_02165/Extensions.lean`)**:
   - **Theorem 2 & Corollaries 4--5 (`linearized_ergodic_rate`, `linearizedSet_ergodic_rate`, `gradientDescent_ergodic_rate`, `linearizedPdhg_ergodic_rate`, `linearizedPdhg_ergodic_rate_euclidean`)**: $\mathcal{O}(1/k)$ ergodic convergence under the gap-approximation condition (Assumption 1), specialized to gradient descent ($\eta L \le 1$) and Linearized PDHG (Algorithm 4, $\eta(L + \|A\|) \le 1$).
   - **Theorem 3 & Remark 2 (`inexact_ergodic_rate`, `inexact_ergodic_rate_diam`, `inexact_pdhg_ergodic_rate`, `inexact_admm_ergodic_rate`)**: $\mathcal{O}(1/k)$ ergodic convergence with additive subgradient error accumulation $\frac{D \sum_{i=1}^k \|\epsilon^i\|}{k}$ over bounded domains of diameter $D$, specialized to both inexact PDHG and inexact ADMM.
4. **Counterexample & Joint-Satisfiability Witnesses (`Papers/arxiv_2305_02165/Benchmarks.lean`)**:
   - **Case-1 Source Counterexample (`linearizedPdhg_diagMetric_counterexample`)**: explicit counterexample disproving the prose identity $P = \frac{1}{\eta} I$ in `average_rate.tex:564` for Linearized PDHG when $A \neq 0$, complementing the symmetric block repair `Optimization.symmBlockOp (1 / η) A A_adj`.
   - **Joint-Satisfiability Witnesses (`euclideanFin2_unified_ergodic_benchmark`, `euclideanFin2_nonstationary_ergodic_witness`, `euclideanFin2_ppm_pdhg_admm_remark_witness`)**: concrete non-degenerate instantiations on `EuclideanSpace ℝ (Fin 2)`, including non-stationary trajectories ($z^1 \neq z^0$) with nonzero quadratic objectives ($f \neq 0, g \neq 0$), nonzero couplings ($A \neq 0, b \neq 0$), ADMM saddle-point optimality/feasibility, and nonzero perturbations ($\epsilon^1 \neq 0$) across PPM, PDHG, ADMM, gradient descent, Linearized PDHG, inexact PDHG, and inexact ADMM.

## Formalization Notes

### Metric Operator $P$ for Linearized PDHG (`average_rate.tex:564`, `arXiv:2305.02165v2`)

- **Source statement**: In the second bullet of Section 3.1 (`average_rate.tex:564`), the prose states that Linearized PDHG (Algorithm 4) is an instance of the linearized update $P(z^k - z^{k+1}) = F^{k+1}$ with $P = \frac{1}{\eta} I$ and $F^{k+1} = \begin{pmatrix} \nabla f(x^k) - A^T \lambda^{k+1} \\ \nabla g^*(\lambda^k) + A x^{k+1} \end{pmatrix}$.
- **Discrepancy**: With $P = \frac{1}{\eta} I$, the identity $\frac{1}{\eta}(z^k - z^{k+1}) = F^{k+1}$ omits the off-diagonal coupling terms $A^T(\lambda^k - \lambda^{k+1})$ and $A(x^k - x^{k+1})$ whenever $A \neq 0$ and $z^{k+1} \neq z^k$. In Corollary 5 (`average_rate.tex:673-675`), the authors state the intended symmetric block operator $P = \begin{pmatrix} \frac{1}{\eta} I & A^T \\ A & \frac{1}{\eta} I \end{pmatrix}$.
- **Counterexample & Sharp Repair**:
  - `Papers.arxiv_2305_02165.linearizedPdhg_diagMetric_counterexample` (`Papers/arxiv_2305_02165/Benchmarks.lean`) constructs an explicit `EuclideanSpace ℝ (Fin 1)` trajectory of Algorithm 4 (`A = I`, `f = 0`, `g* = 0`, `η = 1 / 2`, `z^0 = (1, 0)`, `z^1 = (1, -1/2)`) where $\frac{1}{\eta}(z^0 - z^1) = (0, 1) \neq (1/2, 1) = F^1$, refuting $P = \frac{1}{\eta} I$.
  - `Papers.arxiv_2305_02165.linearizedPdhg_isLinearizedUpdate` and `Papers.arxiv_2305_02165.linearizedPdhg_ergodic_rate` (`Papers/arxiv_2305_02165/Extensions.lean`) establish the sharp repair using $P = \begin{pmatrix} \frac{1}{\eta} I & A^* \\ A & \frac{1}{\eta} I \end{pmatrix}$ (`Optimization.symmBlockOp (1 / η) A A_adj`), matching Corollary 5.

## Module Structure

- `Papers/arxiv_2305_02165/`: root module exporting all formalization modules.
- `Papers/arxiv_2305_02165/Defs.lean`: problem formulations, algorithm update predicates, and gap-approximation definitions.
- `Papers/arxiv_2305_02165/SplittingEquiv.lean`: proximal point equivalences for PPM, PDHG, and ADMM.
- `Papers/arxiv_2305_02165/ErgodicRates.lean`: unified $\mathcal{O}(1/k)$ ergodic rate theorem and corollaries for PPM, PDHG, and ADMM.
- `Papers/arxiv_2305_02165/Extensions.lean`: linearized and inexact ergodic convergence theorems and corollaries.
- `Papers/arxiv_2305_02165/Benchmarks.lean`: Case-1 prose counterexample and `EuclideanSpace ℝ (Fin 2)` non-stationary witnesses.
