# On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Sublevel Set

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Jake Roth and Ying Cui
- **Title**: *On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Sublevel Set* (`v1` preprint titled *On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Constraint*)
- **Source**: `arXiv:2310.07224v2` (https://arxiv.org/abs/2310.07224; *Mathematical Programming Computation*, 2024, DOI: https://doi.org/10.1007/s12532-024-00273-9)
- **Umbrella module**: `Papers.arxiv_2310_07224` (`Papers/arxiv_2310_07224/`)

## Formalization Notes

The notes below record statement and pseudocode nuances observed while formalizing Jake Roth and Ying Cui, *On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Sublevel Set*, `arXiv:2310.07224v2` (`topksum.tex`), together with historical notes on items from `arXiv:2310.07224v1` that were subsequently corrected or removed in `v2`. Each item cites the compiled section, theorem/lemma/claim, or algorithm location in `arXiv:2310.07224v2`, explains the mathematical point, points to a compiling counterexample on `EuclideanSpace ℝ (Fin n)` satisfying the paper's standing and local assumptions, and gives the formalized theorem proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Full-Sum (`k = n`) Edge Case Shift Sign (Section 2; Corrected in v2)

- **Source location**: Section 2, opening paragraph (`arXiv:2310.07224v2`; originally observed in `arXiv:2310.07224v1`).
- **Note**: Assuming $x^0 \in \mathbb{R}^n$ is infeasible for $\mathcal{B}^r_{(n)}$ ($\mathbf{1}_n^\top x^0 > r$), `arXiv:2310.07224v1` wrote the $k = n$ projection in the Section 2 prose as
  $$\tilde{x}_i = x^0_i - (r - \mathbf{1}_n^\top x^0) / n.$$
  Because $r - \mathbf{1}_n^\top x^0 < 0$, subtracting $(r - \mathbf{1}_n^\top x^0)/n$ adds a positive shift to every coordinate and moves $x^0$ away from the half-space $\mathbf{1}_n^\top x \le r$. In `arXiv:2310.07224v2`, this typographical slip in Section 2 was corrected to $\tilde{x}_i = x^0_i - (\mathbf{1}_n^\top x^0 - r)/n$, matching Algorithms 1 and 3.
- **Lean counterexample (for the `v1` sign)**: `Papers.arxiv_2310_07224.exists_infeasible_fullSum_reversed_sign_not_mem` (`Papers/arxiv_2310_07224/Defs.lean`) shows on `EuclideanSpace ℝ (Fin 2)` with $r = 0$ and $x^0 = (1, 1)$ ($T_{(2)}(x^0) = 2 > 0$) that $x^0 - ((0 - \mathbf{1}_2^\top x^0)/2)\mathbf{1}_2 = (2, 2) \notin \mathcal{B}^0_{(2)}$.
- **Formalized statement**: `Papers.arxiv_2310_07224.projTopKSumBall_full_of_lt` (`Papers/arxiv_2310_07224/Defs.lean`) proves that for $1 \le n$ and $r < T_{(n)}(x^0)$, the Euclidean projection onto $\mathcal{B}^r_{(n)}$ is $x^0 - ((\sum_i x^0_i - r)/n)\mathbf{1}_n$.

---

### 2. Dependence of $B$ on $c$ in Lemma 2 (Section 2.1 & Appendix A)

- **Source location**: Section 2.1 and Appendix A, Lemma 2 (`arXiv:2310.07224v2`).
- **Note**:
  1. Lemma 2 states that for $B$ defined in equation (5) (from a fixed primal vector $x^0$) and arbitrary $c \in \mathbb{R}^n$, the support function $\delta^*_{\mathcal{B}^r_{(k)}}(c)$ equals $\frac{r}{k}\mathbf{1}^\top c$ if $B^{-\top} c \ge 0$ and $+\infty$ otherwise, via the step $\max_x \{c^\top x : x \in \mathcal{B}^r_{(k)}\} = \max_x \{c^\top x : B x \le b\}$. Because $\{x : B(x^0) x \le b\}$ is in general a strict subset of $\mathcal{B}^r_{(k)}$, holding $B = B(x^0)$ fixed evaluates $\delta^*_{\{x : B(x^0)x \le b\}}(c)$ rather than $\delta^*_{\mathcal{B}^r_{(k)}}(c)$; as the second paragraph of the proof of Lemma 2 indicates, $B = B(c)$ must be built from a top-$k$ index-pivot pair of $c$ itself. Remarkably, when evaluating $\mathrm{prox}_{\delta^*_{\mathcal{B}^r_{(k)}}}(x^0)$ at the specific point $x^0$ in equation (6), the fixed matrix $B(x^0)$ still yields the exact dual proximal vector $\tilde{y} = x^0 - \mathrm{proj}_{\mathcal{B}^r_{(k)}}(x^0)$ by Moreau decomposition and Lemma 1.
  2. In `arXiv:2310.07224v1`, the proof of Lemma 2 also contained typographical slips in the displayed $B^{-1}$ column multiplier ($\frac{k+1}{k}$ instead of $1$ in $\frac{1}{k}\mathbf{1} - e^i$ for $i \in \kappa \setminus \{[k]\}$) and the inequality direction ($B^{-\top} c \le 0$ instead of $B^{-\top} c \ge 0$); both were already corrected in `arXiv:2310.07224v2`.
- **Lean counterexample**: `Papers.arxiv_2310_07224.exists_fixed_unsortedMatrix_conjugate_discrepancy` (`Papers/arxiv_2310_07224/MoreauDuality.lean`) exhibits $n = 2, k = 1, r = 0$, strictly infeasible $x^0 = (2, 0)$ with unique top-$1$ pivot pair $(\{0\}, 0)$, and $c = (-1, 2)$, for which $B(x^0)^{-\top} c = (1, 2)^\top \ge 0$ while $\delta^*_{\mathcal{B}^0_{(1)}}(c) = +\infty$.
- **Formalized statements**: `Papers.arxiv_2310_07224.fenchelConjugate_indicator_topKSumBall`, `Papers.arxiv_2310_07224.nonneg_inv_transpose_unsortedMatrix_mulVec_iff`, and `Papers.arxiv_2310_07224.fenchelConjugate_indicator_topKSumBall_of_isTopKPivotPair` (`Papers/arxiv_2310_07224/MoreauDuality.lean`) prove the conjugate formula with $B = B(c)$; `Papers.arxiv_2310_07224.unsortedMatrix_mul_unsortedMatrixInv` (`Papers/arxiv_2310_07224/Formulations.lean`) verifies the v2 inverse $B^{-1}$; and `Papers.arxiv_2310_07224.isMinOn_unsortedDualCone_iff` and `Papers.arxiv_2310_07224.isLCPSolution_unsortedDualCone_iff` (`Papers/arxiv_2310_07224/MoreauDuality.lean`) prove equation (6) and its dual LCP at $x^0$ with fixed $B(x^0)$.

---

### 3. Cumulative-Sum Multiplier Update in Algorithm 2 and Tie-Case Breakpoint Recovery in PLCP (Section 3.1 & Appendix C.1)

- **Source location**: Section 3.1, Algorithm 2 (referenced by Lemma 3, proved in Appendix B.1), and Appendix C.1 (`arXiv:2310.07224v2`).
- **Note**:
  1. Given $z_\xi = M_{\xi\xi}^{-1}(-q_\xi + \lambda e^k_\xi)$ on a contiguous basis $\xi = \{a, \dots, b\}$ of length $m = b - a + 1$, row $a$ of $D_{:,\xi}^\top z_\xi$ weights the reversed entries of $-q_\xi + \lambda e^k_\xi$ by $i \in \{1, \dots, m\}$, and each subsequent coordinate subtracts the corresponding entry $-q_j + \lambda \mathbf{1}_{j = k}$ from the running value $c$. In Algorithm 2, the first loop writes `c = c + \lambda` instead of `c = c + i \cdot \lambda`, and the second loop writes `c = c + \lambda` instead of `c = c - \lambda`.
  2. In Appendix C.1, recovering the order-structure breakpoints $(\bar{k}_0, \bar{k}_1)$ of $\bar{x}$ without inspecting $\bar{x}$ via $(k - 1, k)$ at $t = 0$ and $(\max\{\bar{a} - 1, 0\}, \min\{\bar{b} + 1, n\})$ for $t \ge 1$ yields inner bounds $\bar{k}_0 \le \bar{a} - 1$ and $\bar{b} + 1 \le \bar{k}_1$ ($1$-indexed); equality holds if and only if the adjacent non-basic dual slacks $w_{\bar{a}-1}(\bar{\lambda})$ and $w_{\bar{b}+1}(\bar{\lambda})$ are strictly positive (degenerate ties at the boundary enlarge the tie block $\beta$ without entering the active basis $\bar{\xi}$).
- **Lean counterexamples**:
  - `Papers.arxiv_2310_07224.exists_plcpBtzLiteral_counterexample_fin4` (`Papers/arxiv_2310_07224/PLCPBtz.lean`): on sorted infeasible $x^0 = (4, 4, 2, 0) \in \mathbb{R}^4$ with $k = 2, r = 0$, at the terminating optimal basis $\xi = \{1, 2\}$ ($1$-indexed) and $\bar{\lambda} = 5$, the literal Algorithm 2 loop differs from $D_{:,\xi}^\top z_\xi(\bar{\lambda})$ and produces $(0, 0, 10, 0) \notin \mathcal{B}^0_{(2)}$.
  - `Papers.arxiv_2310_07224.exists_plcpBreak_strict_fin4` (`Papers/arxiv_2310_07224/PLCP.lean`): on strictly decreasing infeasible $x^0 = (4, 2, 1, 0) \in \mathbb{R}^4$ with $k = 2, r = 4$, Algorithm 1 terminates at $t = 0$ with $\bar{\lambda} = 1 = q_2$ and $\bar{x} = (3, 1, 1, 0)$, which has $\bar{k}_1 = 3 > 2 = k$.
- **Formalized statements**: `Papers.arxiv_2310_07224.plcpBtzUpdate_eq` (`Papers/arxiv_2310_07224/PLCPBtz.lean`) proves that `plcpBtzUpdate` computes $y + D_{:,\xi}^\top z_\xi$ in $O(|\xi|)$ operations, and `Papers.arxiv_2310_07224.plcpBreak_bounds_and_eq_iff` (`Papers/arxiv_2310_07224/PLCP.lean`) proves both the general breakpoint bounds and the strict-slack condition for equality.

---

### 4. Early-Stop Uniqueness Wording in Lemma 5 and Boundary Indices in Claim 4 (Section 3.2.3 & Appendix B.2)

- **Source location**: Section 3.2.3, Lemma 5 (the second lemma of Section 3.2.3, on early stopping), and Appendix B.2, Claim 4, items 2 and 3 (`arXiv:2310.07224v2`).
- **Note**:
  1. Lemma 5 states that if KKT condition 2 holds at $(k_0, k_1)$ along the trajectory of Algorithm 3, then no $(k_0', k_1)$ with $k_0' < k_0$ satisfies KKT condition 2. By Claim 3(2), KKT condition 2 is downward closed in $k_0$, so *every* $k_0' < k_0$ satisfies KKT condition 2; as the proof of Lemma 5 itself argues, what fails for all $k_0' < k_0$ is KKT condition 3, so no $k_0' < k_0$ satisfies KKT conditions 2 *and* 3 jointly (hence none is optimal).
  2. In Claim 4, item 2 states $\Delta_{k_0}\lambda(k_0 - 1, k_1) \le 0 \iff \neg\mathtt{kkt}_2(k_0, k_1)$ for $k_1 \in \{k, \dots, n\}$, and item 3 states $\Delta_{k_1}\theta(k_0, k_1) \ge 0 \iff \neg\mathtt{kkt}_5(k_0, k_1)$ for $k_0 \in \{0, \dots, k - 1\}$. From the identities
     $$\rho(k_0 - 1, k_1)\Delta_{k_0}\lambda(k_0 - 1, k_1) = (k - k_1)\bigl((\theta + \lambda)(k_0, k_1) - x^0_{k_0}\bigr),$$
     $$\rho(k_0, k_1 + 1)\Delta_{k_1}\theta(k_0, k_1) = k_0\bigl(x^0_{k_1 + 1} - \theta(k_0, k_1)\bigr),$$
     the $\impliedby$ directions hold on the entire grid (which suffices for Lemma 4, the first lemma of Section 3.2.3), whereas the forward $\implies$ directions require $k_1 > k$ in item 2 (since $\lambda(k_0, k) = (T_{(k)}(x^0) - r)/k$ is independent of $k_0$) and $k_0 > 0$ in item 3 (since $\theta(0, k_1) = r/k$ is independent of $k_1$).
- **Lean counterexamples**:
  - `Papers.arxiv_2310_07224.exists_esgsTrajectory_kkt2_and_lt_kkt2` (`Papers/arxiv_2310_07224/ESGS.lean`): on sorted infeasible $x^0 = (10, 9, 4, 4) \in \mathbb{R}^4$ with $k = 3, r = 0$, the trajectory point $(k_0, k_1) = (2, 3)$ satisfies $\mathtt{kkt}_2(2, 3) \land \neg\mathtt{kkt}_5(2, 3)$, and $k_0' = 1 < 2$ satisfies $\mathtt{kkt}_2(1, 3)$ while failing $\mathtt{kkt}_3(1, 3)$.
  - `Papers.arxiv_2310_07224.exists_esgsDelta_k0_lambda_nonpos_and_kkt2_at_eq` and `Papers.arxiv_2310_07224.exists_esgsDelta_k1_theta_nonneg_and_kkt5_at_zero` (`Papers/arxiv_2310_07224/ESGSKKT.lean`): `Fin 3` sorted infeasible witnesses at $(k_0, k_1) = (1, 2)$ ($k = 2, r = 0, x^0 = (4, 1, 0)$) and $(k_0, k_1) = (0, 2)$ ($k = 2, r = 2, x^0 = (2, 2, 0)$).
- **Formalized statements**: `Papers.arxiv_2310_07224.esgsEarlyStop_not_kkt3_of_lt` (`Papers/arxiv_2310_07224/ESGS.lean`), together with `Papers.arxiv_2310_07224.esgsDelta_k0_lambda_nonpos_of_not_kkt2`, `Papers.arxiv_2310_07224.esgsDelta_k0_lambda_nonpos_iff_not_kkt2_of_lt`, `Papers.arxiv_2310_07224.esgsDelta_k1_theta_nonneg_of_not_kkt5`, and `Papers.arxiv_2310_07224.esgsDelta_k1_theta_nonneg_iff_not_kkt5_of_pos` (`Papers/arxiv_2310_07224/ESGSKKT.lean`).

---

### 5. Zero-Budget Partial-Sorting Bounds from `v1` Section 3.2.4 (Removed in v2)

- **Source location**: Section 3.2.4 of `arXiv:2310.07224v1` (these zero-budget lower-bound remarks were already removed in `arXiv:2310.07224v2`).
- **Note**:
  1. For $r = 0$, `arXiv:2310.07224v1` (Section 3.2.4) stated $\bar{x}_{\bar{k}_1} \ge \max\{(1 - k)(\vec{x}^0_1 - \vec{x}^0_k), \vec{x}^0_n\}$. While $\bar{x}_{\bar{k}_1} \ge (1 - k)(\vec{x}^0_1 - \vec{x}^0_k)$ (and the sharper $-\frac{\bar{k}_0}{k}(\vec{x}^0_1 - \vec{x}^0_k)$) holds for every infeasible input $T_{(k)}(x^0) > 0$, the second term $\bar{x}_{\bar{k}_1} \ge \vec{x}^0_n$ relies on KKT condition 5 ($\bar{\theta} > \vec{x}^0_{\bar{k}_1 + 1} \ge \vec{x}^0_n$), which requires the unperturbed tail block $\gamma$ to be nonempty ($\bar{k}_1 < n$). When $\bar{k}_1 = n$, $\gamma$ is empty and $\bar{x}_{\bar{k}_1} = \bar{\theta}$ can lie strictly below $\vec{x}^0_n$ (whereas $\bar{x}_{\bar{k}_1} \ge \bar{x}_n$ always holds).
  2. The same `v1` paragraph also stated that if $\sum_{i=1}^p \vec{x}^0_i \le 0$ for some integer $p > 0$, then $\bar{k}_0 < p$ and the bound improves to $\bar{x}_{\bar{k}_1} \ge \max\{\frac{p}{p - k}(\vec{x}^0_1 - \vec{x}^0_k), \vec{x}^0_n\}$. For any nontrivial projection instance ($T_{(k)}(x^0) > 0$), nonincreasingness of $\vec{x}^0$ together with $\sum_{i=1}^p \vec{x}^0_i \le 0$ forces $k < p$, so $\bar{k}_0 < k < p$ gives no sharpening over $\bar{k}_0 \le k - 1$ and makes $\frac{p}{p - k} > 0$, causing $\frac{p}{p - k}(\vec{x}^0_1 - \vec{x}^0_k) \le \bar{x}_{\bar{k}_1}$ to fail even when $\bar{k}_1 < n$. Conversely, whenever an external upper bound $\bar{k}_0 \le p < k$ is known, $\frac{p}{p - k} \le -\frac{p}{k} \le -\frac{\bar{k}_0}{k} \le 0$, so both $\frac{p}{p - k}(\vec{x}^0_1 - \vec{x}^0_k)$ and $-\frac{p}{k}(\vec{x}^0_1 - \vec{x}^0_k)$ validly bound $\bar{x}_{\bar{k}_1}$ from below.
  Both remarks were removed in `arXiv:2310.07224v2`; the Lean development retains the supplementary valid bounds and `Fin 3` witnesses below for completeness.
- **Lean counterexamples (for the removed `v1` bounds)** (`Papers/arxiv_2310_07224/ESGS.lean`):
  - `Papers.arxiv_2310_07224.exists_zero_budget_last_gt_kthSortedVal_projTopKSumBall_fin3`: on sorted infeasible $x^0 = (3, 2, 1) \in \mathbb{R}^3$ with $k = 2, r = 0$, $\bar{x} = (0, 0, 0)$ with $\bar{k}_1 = 3 = n$, so $\bar{x}_{\bar{k}_1} = 0 < 1 = \vec{x}^0_3$.
  - `Papers.arxiv_2310_07224.exists_zero_budget_prefix_nonpos_ratio_counterexample_fin3`: on sorted infeasible $x^0 = (2, 1, -3) \in \mathbb{R}^3$ with $k = 2, r = 0, p = 3$, $T_{(2)}(x^0) = 3 > 0$, $\sum_{i=1}^3 \vec{x}^0_i = 0 \le 0$, and $\bar{x} = (\frac{1}{2}, -\frac{1}{2}, -3)$ has $\bar{k}_1 = 2 < 3$, yet $\bar{x}_{\bar{k}_1} = -\frac{1}{2} < 3 = \frac{3}{3 - 2}(2 - 1)$.
- **Formalized supplementary bounds** (`Papers/arxiv_2310_07224/ESGS.lean`): `Papers.arxiv_2310_07224.zero_budget_kthSortedVal_projTopKSumBall_ge_neg_breakK0_div`, `Papers.arxiv_2310_07224.zero_budget_kthSortedVal_projTopKSumBall_ge`, `Papers.arxiv_2310_07224.zero_budget_kthSortedVal_projTopKSumBall_ge_max_sortedProj`, `Papers.arxiv_2310_07224.zero_budget_kthSortedVal_projTopKSumBall_ge_max_of_breakK1_lt`, `Papers.arxiv_2310_07224.lt_of_zero_lt_topKSum_of_prefix_nonpos`, and `Papers.arxiv_2310_07224.zero_budget_kthSortedVal_projTopKSumBall_ge_of_breakK0_le`.

## Source & Attribution

- **Title**: *On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Sublevel Set* (`v1` preprint titled *On $O(n)$ Algorithms for Projection onto the Top-$k$-sum Constraint*)
- **Author(s)**: Jake Roth, Ying Cui
- **Copyright**: Copyright © 2024 Jake Roth, Ying Cui (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07224 (`arXiv:2310.07224v2`); DOI: https://doi.org/10.1007/s12532-024-00273-9 (*Mathematical Programming Computation*, 2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This development formalizes the mathematical theory, equivalent optimization and complementarity formulations, finite-termination $O(n)$ projection algorithms (parametric LCP and early-stopping grid search), partial-sorting optimality guarantees (together with supplementary zero-budget threshold bounds), and Ky-Fan vector-$k$-norm ball reductions across Sections 1–3 and Appendices A–C of `arXiv:2310.07224v2`.

- **Empirical benchmarks**: Section 4 (*Numerical Experiments*) reports double-precision `Julia` and `Gurobi` wall-clock timing tables on synthetic random inputs and contains no formal mathematical theorems.

## Mathematical Overview

For $1 \le k \le n$, budget $r \in \mathbb{R}$, and input $x^0 \in \mathbb{R}^n$ (`EuclideanSpace ℝ (Fin n)`), the top-$k$-sum operator $T_{(k)}(x) = \sum_{i=1}^k \vec{x}_i$ sums the $k$ largest coordinates of $x$, and the Euclidean projection problem seeks the unique minimizer of $\frac{1}{2}\|x - x^0\|_2^2$ over the closed convex sublevel set $\mathcal{B}^r_{(k)} = \{x \in \mathbb{R}^n : T_{(k)}(x) \le r\}$.

1. **Variational structure and equivalent formulations (Sections 1–2 & Appendix A)**:
   - Capped-simplex representation $T_{(k)}(x) = \max_{w \in \phi_{n,k}} \langle w, x \rangle$, discrete uniform superquantile (Rockafellar–Uryasev) formula, permutation equivariance, translation reduction to $r = 0$, boundary tightness $T_{(k)}(\tilde{x}) = r$ when $T_{(k)}(x^0) > r$, and closed-form projections for $k = 1$ and $k = n$.
   - Equivalence of the lifted Rockafellar–Uryasev quadratic program, the unsorted top-$k$ polyhedral formulation $B x \le b$ (Lemma 1) with explicit inverse $B^{-1}$ and dual LCP $0 \le \eta \perp B B^\top \eta + B x^0 - b \ge 0$, the Moreau decomposition and Fenchel conjugate / support function of $\mathcal{B}^r_{(k)}$ (Lemma 2) with dual-cone LCP characterization, and the sorted isotonic formulation $C x \le b$ whose KKT Gram matrix $C C^\top$ is a symmetric positive definite $Z$-matrix (Stieltjes / $K$-matrix).
2. **Parametric-LCP algorithm — PLCP (Section 3.1, Appendix B.1 & Appendix C.1)**:
   - Penalizing the budget constraint on the isotonic cone $\{x : D x \ge 0\}$ yields the parametric LCP with Stieltjes tridiagonal matrix $M = D D^\top$, nonnegative vector $q = D \vec{x}^0$, and sparse direction $d = -D \mathbf{1}_k = -e^k$.
   - General Stieltjes PLCP unique solvability, coordinatewise monotonicity, and convexity of $\lambda \mapsto z(\lambda)$; closed-form inverses of $M_{\xi\xi}$ on contiguous bases $\xi = \{a, \dots, b\}$; $O(|\xi|)$ cumulative-sum dual-to-primal updates (`plcpBtzUpdate`, Lemma 3); $O(1)$ minimum-ratio breakpoint tests and Schur-complement updates; and termination of `plcpProj` at the projection in at most $n - 1$ pivots (Proposition 1).
3. **Early-stopping grid-search algorithm — ESGS & partial sorting (Section 3.2, Appendix B.2 & Appendix C.2)**:
   - Characterization of the convex subdifferential $\partial T_{(k)}(x^0)$ via the three-block partition $(\alpha, \beta, \gamma)$ induced by $(k_0, k_1)$, candidate $2 \times 2$ primal-dual system $(\theta, \lambda)$, and reduced KKT conditions 1–5.
   - Initial KKT validity at $(k - 1, k)$ (Claim 1), row/column linking and contiguity relations (Claims 2–3), polynomial difference identities (Claim 4), trajectory preservation of KKT 1, 3, and 4 (Lemma 4), early-stop uniqueness of KKT 2 & 3 (Lemma 5), late-start bounds (Lemma 6), termination of `esgsProj` at `projTopKSumBall` in $(k - 1 - \bar{k}_0) + (\bar{k}_1 - k) \le n - 1$ transitions (Proposition 2), and partial-sorting recovery, optimality certificates (Proposition 3), and supplementary zero-budget threshold bounds.
4. **Ky-Fan vector-$k$-norm ball projection (Section 3.3)**:
   - Norm, convexity, and sign/permutation equivariance of $\mathcal{V}^r_{(k)} = \{z \in \mathbb{R}^n : \sum_{i=1}^k \vec{|z|}_i \le r\}$, sorted polyhedral formulation with upper-unitriangular operator $E$ and Stieltjes Gram matrix $E E^\top$, and the two-step threshold dichotomy ($\bar{z}_{[k]} = 0$ vs $\bar{z}_{[k]} > 0$) showing that whenever the $k$-th sorted coordinate is positive (equivalently when `esgsProj` has positive $k$-th coordinate on $\vec{|z^0|}$), `projVecKNormBall` coincides directly with `esgsProj`.

## Section-to-Module Mapping

All declarations reside in `namespace Papers.arxiv_2310_07224`:

| Paper Section | Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 & Section 2 (edge cases) | `Papers/arxiv_2310_07224/Defs.lean` | `sortedVec`, `topKSum`, `phiSet`, `div_topKSum_eq_sInf`, `topKSumBall`, `projTopKSumBall`, `breakK0`, `breakK1`, `topKSum_projTopKSumBall_eq_of_lt`, `projTopKSumBall_one`, `projTopKSumBall_full_of_lt` |
| Section 2.1 (RU & Lemma 1), Section 2.2 & Appendix A | `Papers/arxiv_2310_07224/Formulations.lean` | `inner_le_inner_sortedVec`, `inner_eq_inner_sortedVec_iff_exists_perm`, `antitone_projTopKSumBall_of_antitone`, `mem_topKSumBall_iff_exists_isRUFeasible`, `hilbertProjection_unsortedFeasibleSet_eq`, `unsortedMatrixInv`, `isLCPSolution_unsortedMatrix_iff`, `diffMatrix`, `sortedConstraintMatrix`, `isStieltjes_sortedConstraintMatrix_mul_transpose`, `isLCPSolution_sortedConstraintMatrix_iff` |
| Section 2.1 (Moreau & Lemma 2) & Appendix A | `Papers/arxiv_2310_07224/MoreauDuality.lean` | `moreau_decomposition_topKSumBall`, `fenchelConjugate_indicator_topKSumBall`, `nonneg_inv_transpose_unsortedMatrix_mulVec_iff`, `fenchelConjugate_indicator_topKSumBall_of_isTopKPivotPair`, `isMinOn_unsortedDualCone_iff`, `isLCPSolution_unsortedDualCone_iff` |
| Section 3.1, Appendix B.1 & Appendix C.1 (PLCP foundations & inverses) | `Papers/arxiv_2310_07224/PLCPMatrix.lean` | `plcpMatrix`, `isStieltjes_plcpMatrix`, `isLCPSolution_plcpMatrix_iff_unique_minimizer`, `stieltjesPLCPSol`, `stieltjesPLCPSol_mono`, `convexOn_stieltjesPLCPSol`, `tridiagInv`, `plcpMatrix_mul_tridiagInv` |
| Section 3.1, Appendix B.1 & Appendix C.1 (Algorithm 2, Lemma 3 & Schur updates) | `Papers/arxiv_2310_07224/PLCPBtz.lean` | `plcpBtzUpdate`, `plcpBtzUpdate_eq`, `plcpNextLambda`, `isLCPSolution_plcpBasisDual_between`, `plcpBasisRoot`, `plcpSchurLeft_a`, `plcpSchurRight_b` |
| Section 3.1 & Appendix C.1 (Algorithm 1, Proposition 1 & breakpoint recovery) | `Papers/arxiv_2310_07224/PLCP.lean` | `plcpLoop`, `plcpProj`, `plcpPivots`, `plcpPivots_le`, `plcpProj_eq_projTopKSumBall_of_antitone`, `plcpBreak_bounds_and_eq_iff` |
| Section 3.2.1, Appendix B.2 & Appendix C.2 (KKT & Claims 1–4) | `Papers/arxiv_2310_07224/ESGSKKT.lean` | `mem_subdifferential_topKSum_of_antitone_iff`, `mem_subdifferential_topKSum_iff`, `esgsTheta`, `esgsLambda`, `esgsCandidate`, `esgsKKTAll`, `esgsCandidate_eq_projTopKSumBall_of_esgsKKTAll`, `esgsInitial_kkt134`, `esgsLinking_kkt2_iff_not_kkt3_pred`, `esgsContiguous_kkt2`, `esgsDelta_k0_theta_nonneg_iff_not_kkt2` |
| Section 3.2.2–3.2.4 (Algorithm 3, Lemmas 4–6 & Propositions 2–3) | `Papers/arxiv_2310_07224/ESGS.lean` | `esgsTrajectory_satisfies_kkt134`, `esgsEarlyStop_not_kkt3_of_lt`, `esgsLateStart_bounds`, `esgsSteps_eq`, `esgsProj`, `esgsProj_eq_projTopKSumBall`, `eq_projTopKSumBall_iff_kkt`, `partialSort_projTopKSumBall_recovery`, `partialSort_esgsCandidate_eq_projTopKSumBall`, `zero_budget_kthSortedVal_projTopKSumBall_ge_neg_breakK0_div`, `zero_budget_kthSortedVal_projTopKSumBall_ge_max_of_breakK1_lt` |
| Section 3.3 | `Papers/arxiv_2310_07224/VectorKNorm.lean` | `vecKNorm`, `vecKNormBall`, `projVecKNormBall`, `augDiffMatrix`, `isStieltjes_augDiffMatrix_mul_transpose`, `kthSortedVal_projVecKNormBall_eq_zero_or_pos`, `projVecKNormBall_eq_esgsProj_of_kthSortedVal_pos`, `kthSortedVal_projVecKNormBall_pos_iff` |
