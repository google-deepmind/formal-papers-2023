# Two Parallel PageRank Algorithms via Improving Forward Push (`arXiv:2302.03245v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algorithms, invariants, convergence rate,
error bounds, and work-complexity results from Qi Zhang, Rongxia Tang, Zhengan Yao, and Jun Liang,
*"Two Parallel PageRank Algorithms via Improving Forward Push"* (`arXiv:2302.03245v1`), proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All line citations below refer to the compiled source
`Two_Parallel_PageRank_Algorithms_via_Improving_Forward_Push.tex`
(`arXiv:2302.03245v1`). Each item records an exact discrepancy between the written formula and
the standing hypotheses of the paper, the amended statement proved under standard Lean axioms,
and a Lean-verified counterexample on a concrete finite digraph.

---

### 1. Omission of `t = 0` in `α = max_{t ≥ 1} α(t)` (§3.3.1, lines 292–297 & 305)

- **Source statement**: Line 292 defines $\alpha = \max_{t \ge 1} \{\alpha(t)\}$ and
  $\lambda = \alpha c$, and lines 301–305 write
  $$
  \|\overline{\bm{\pi}}^{R}(T)\|_{1}
    = n \prod_{t=0}^{T-1} c \alpha(t)
    \le n \lambda^{T}.
  $$
- **Note**: The product $\prod_{t=0}^{T-1} c \alpha(t)$ includes the $t = 0$ factor
  $c \alpha(0)$, whereas $\alpha$ is defined only as the maximum over $t \ge 1$. On a digraph
  whose non-dangling active mass fraction drops after step $0$, $\alpha(0)$ can strictly exceed
  $\sup_{t \ge 1} \alpha(t)$, causing $n \prod_{t=0}^{T-1} c \alpha(t) > n \lambda^{T}$.
- **Counterexample (`Papers.arxiv_2302_03245.counterexample_omitting_zero_in_max_alpha`)**:
  On the loopless acyclic path `finThreeWitnessDigraph` ($0 \to 1 \to 2$, $n = 3$, $c = 1/2$,
  $U = \emptyset$), we have $\alpha(t) \le 1/2$ for every $t \ge 1$ (so $\lambda = 1/4$), whereas
  $\alpha(0) = 2/3$ yields
  $\|\text{syncResidual}\;G\;(1/2)\;1\|_1 = 1 > 3/4 = 3 \cdot (1/4)^1$ and
  $\|\text{syncResidual}\;G\;(1/2)\;2\|_1 = 1/4 > 3/16 = 3 \cdot (1/4)^2$.
- **Formalized statement**: `Papers.arxiv_2302_03245.l1Norm_syncResidual_le_card_mul_pow`
  (`Convergence.lean`) assumes $\alpha(t) \le \alpha$ for all $0 \le t < T$ (including $t = 0$).

---

### 2. Average `ℓ¹` Mass Bound vs. `ℓ_∞` Convergence Threshold (§3.3.1, lines 303–305)

- **Source statement**: Lines 303–305 state that because IFP1 terminates when
  $\|\bm{\pi}_R(t)\|_\infty < \xi$ and mass on $V_1(t)$ drops to $0$, a sufficient condition for
  convergence at round $T$ is
  $$
  n \prod_{t=0}^{T-1} c \alpha(t) \le n \lambda^T < |V - V_U(t) - V_D| \, \xi.
  $$
- **Note**: An `ℓ¹` sum bound $\sum_{v \in V_2(T)} \overline{\pi}_v^R(T) < |V_2(T)| \xi$
  implies by averaging only that *at least one* vertex $v \in V_2(T)$ satisfies
  $\overline{\pi}_v^R(T) < \xi$, not that *every* active vertex has residual below $\xi$
  ($\|\overline{\bm{\pi}}^R(T)\|_\infty < \xi$).
- **Counterexample (`Papers.arxiv_2302_03245.counterexample_average_bound_not_linfty_converged`)**:
  On the loopless sink-free digraph `finThreeTailCycleDigraph` ($0 \to 1$, $1 \leftrightarrow 2$,
  $n = 3$) with $c = 1/2$, $\xi = 4/5$, and $T = 1$, we have $\alpha(0) = 1$,
  $n \cdot c \alpha(0) = 3/2 < 12/5 = 3 \xi$ (and $3/2 < 8/5 = 2 \xi$ for $U(1) = \{0\}$), while
  $\text{syncResidual}\;D\;(1/2)\;1 = [0, 1, 1/2]$ has $\ell_\infty$ norm $1 > 4/5 = \xi$.
- **Amended theorems**: `Papers.arxiv_2302_03245.exists_mem_nonDanglingActiveSet_lt_of_l1Norm_lt`
  establishes the existence of a single active non-dangling vertex below $\xi$ under
  $n \lambda^T < |V_2| \xi$, and `Papers.arxiv_2302_03245.linftyVecNorm_syncResidual_lt_of_logb_sub_lt`
  proves $\|\overline{\bm{\pi}}^R(T)\|_\infty < \xi$ under the stronger threshold
  $n \lambda^T < \xi$ (i.e., $T > \log_\lambda \xi - \log_\lambda n$).

---

### 3. Strict `<` and `= ξ` Limit in Equation (6) (§3.3.2, lines 318–325)

- **Source statement**: Under the geometric model $\|\overline{\bm{\pi}}^R(t)\|_1 = n \lambda^t$,
  Equation (6) (line 324) writes
  $$
  ERR(\xi)
    = \lim_{t \to \infty}
      \frac{\|\bm{\pi}^{I}(T + t) - \bm{\pi}^{I}(T)\|_1}{\|\bm{\pi}^{I}(T + t)\|_1}
    < \lim_{t \to \infty}
      \frac{|\lambda^T - \lambda^{T + t}|}{1 - \lambda^{T + t}}
    = \xi.
  $$
- **Note**: For $I(0) = 0$ and $I(k+1) = I(k) + (1 - c) R(k)$ with
  $\|R(k)\|_1 = n \lambda^k$ ($0 \le \lambda < 1$, $c < 1$), the scaling factor $n (1 - c)/(1 - \lambda)$
  appears identically in both numerator and denominator, so
  $\|I(T+t) - I(T)\|_1 / \|I(T+t)\|_1 = |\lambda^T - \lambda^{T+t}| / (1 - \lambda^{T+t})$ for
  every $t$. Consequently, both $t \to \infty$ limits equal $\lambda^T$ (never strict $<$ between
  the two limits), and when $\lambda^T < \xi$ (the threshold condition from §3.3.1), the middle
  limit $\lambda^T$ is strictly less than $\xi$ rather than equal to $\xi$.
- **Counterexample (`Papers.arxiv_2302_03245.counterexample_relative_error_limit_eq_pow`)**:
  On `finThreeTailCycleDigraph` with $c = \lambda = 1/2$, $T = 2$, and $\xi = 1/2$, the exact
  identity $\|\text{syncResidual}\;D\;(1/2)\;t\|_1 = 3 \cdot (1/2)^t$ holds for all $t \ge 0$
  and $3 \cdot (1/2)^2 < 3 \xi$, yet both limits in Equation (6) equal $1/4 \ne \xi = 1/2$.
- **Amended theorems**: `Papers.arxiv_2302_03245.relative_error_ratio_eq_of_geom_residual`,
  `Papers.arxiv_2302_03245.tendsto_relative_error_of_geom_residual`,
  `Papers.arxiv_2302_03245.not_tendsto_geom_error_ratio_of_pow_lt`, and the normalized vector
  bound `Papers.arxiv_2302_03245.l1Norm_normalized_sub_le_two_mul_geom_ratio`.

---

### 4. Geometric Work Sum Exponent `β^T` vs. `β^(T+1)` and `t = 0` Index (§3.3.3, lines 337–339)

- **Source statement**: Line 337 sets $\beta = \max_{1 \le t \le T}\{\beta(t)\}$ and line 339
  states
  $$
  M = \sum_{t=0}^{T} m(t) < (m + n)\frac{1 - \beta^T}{1 - \beta}.
  $$
- **Note**: The sum $\sum_{t=0}^T m(t)$ has $T + 1$ terms ($t = 0, \dots, T$), so the
  geometric series upper bound is $(m + n)(1 - \beta^{T+1})/(1 - \beta)$ (at $T = 0$, the RHS
  with $\beta^T$ vanishes while $m(0) = m + n > 0$). Moreover, excluding $t = 0$ from
  $\beta = \max_{1 \le t \le T} \beta(t)$ leaves $\beta(0) = m(1)/m(0)$ unconstrained.
- **Counterexample (`Papers.arxiv_2302_03245.counterexample_work_geom_exponent_and_index`)**:
  On `finThreeWitnessDigraph` ($m + n = 5$) with $U(t) = \mathrm{peeledSources}\;G\;t$, the
  per-round work sequence is $m(0) = 5, m(1) = 3, m(2) = 1, m(3) = 0$. At $T = 1$ with
  $\beta = 3/5$, $\sum_{t=0}^1 m(t) = 8 > 5 = 5 (1 - (3/5)^1)/(1 - 3/5)$; restricting the maximum
  to $1 \le t \le 2$ yields $\beta_1 = 1/3$, for which
  $\sum_{t=0}^2 m(t) = 9 > 65/9 = 5 (1 - (1/3)^3)/(1 - 1/3)$.
- **Amended theorems**: `Papers.arxiv_2302_03245.sum_iterWork_le_geom` and
  `Papers.arxiv_2302_03245.sum_iterWork_lt_div_one_sub` (assuming `workRatio ≤ β` for all
  $0 \le t < T$ and using $\beta^{T+1}$ and $1 / (1 - \beta)$).

---

### 5. Missing Initial Mass `1` in the Synchronous Dangling Accumulation Equation (§3.4, line 355)

- **Source statement**: Line 355 states for a dangling vertex $v_d$ with incoming neighbors
  $S(v_d)$:
  $$
  \sum_{t=0}^{T} \overline{\pi}_d^{R}(t)
    = \sum_{v_i \in S(v_d)} \frac{c}{\mathrm{deg}(v_i)} \sum_{t=0}^{T} \overline{\pi}_i^{R}(t).
  $$
- **Note**: In both `IFP1` (Algorithm 2, line 210) and `IFP2` (Algorithm 3, lines 369 and
  390), every vertex starts with initial residual $h_d(0) = 1$. In the synchronous model
  $\overline{\bm{\pi}}^R(0) = \bm{e}$, the round-$0$ contribution $\overline{\pi}_d^R(0) = 1$ is
  omitted on the right-hand side of line 355, and the synchronous transition adds incoming
  contributions from rounds $0 \le t < T$ rather than $0 \le t \le T$. (Algorithm 3 line 390
  itself includes `h_i` via $\overline{\pi}_i = h_i$ before adding incoming contributions.)
- **Counterexample (`Papers.arxiv_2302_03245.counterexample_dangling_sum_missing_initial_one`)**:
  On `finThreeWitnessDigraph` at dangling vertex $d = 2$ with $c = 1/2$ and any $T \ge 2$,
  $\sum_{t=0}^T \text{syncResidual}\;G\;(1/2)\;t\;2 = 7/4$, whereas the unshifted incoming sum
  without initial mass $1$ equals $3/4 \ne 7/4$.
- **Amended theorems**: `Papers.arxiv_2302_03245.sum_range_succ_syncResidual_eq` and
  `Papers.arxiv_2302_03245.tsum_syncResidual_eq` (`Convergence.lean`), together with the
  asynchronous trace identity `Papers.arxiv_2302_03245.ifp1Steps_residual_of_isSink` and
  `Papers.arxiv_2302_03245.ifp2Phase2_reserved_eq_ifp1Steps_of_isSink` (`Algorithms.lean`).

## Source & Attribution

- **Title**: *Two Parallel PageRank Algorithms via Improving Forward Push*
- **Author(s)**: Qi Zhang, Rongxia Tang, Zhengan Yao, Jun Liang
- **Copyright**: Copyright © 2023 Qi Zhang, Rongxia Tang, Zhengan Yao, Jun Liang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03245 (`arXiv:2302.03245v1`); arXiv `cs.DS` / `cs.NA` / `math.NA` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Compiled source covered**: `Two_Parallel_PageRank_Algorithms_via_Improving_Forward_Push.tex`
  (`arXiv:2302.03245v1`, lines 1–551 up to `\end{document}`, excluding commented draft blocks).
- **Formalized content (Sections 2 and 3)**:
  - **§2.1 & §3.1** (`Papers/arxiv_2302_03245/Defs.lean`): Directed-graph adjacency and
    column-substochastic transition matrices (`graphAdjMatrix`, `probTransMatrix`), dangling and
    unreferenced vertices together with iterative peeling (`peeledSources`, `peeledSinks`), the
    Google-matrix PageRank equation (1), resolvent and Neumann-series representations
    (2)–(3), and the dangling-free normalization formula (4) plus uniform/unit
    scale invariance.
  - **§2.2, §3.2 & §3.4** (`Papers/arxiv_2302_03245/Algorithms.lean`): Push-state operational
    semantics and arbitrary-schedule resolvent invariants for Algorithm 1 (`Forward Push` on `P`
    and `P'`), Algorithm 2 (`IFP1`), and Algorithm 3 (`IFP2`); dangling-mass loss vs.
    conservation, monotonicity, finite active-step bounds, `O(ξ)` `ℓ¹` PageRank approximation
    bounds, stabilization on `peeledSources`, dangling-push operation counts, and a concrete
    witness trace on `finThreeWitnessDigraph`.
  - **§3.3 & §3.4** (`Papers/arxiv_2302_03245/Convergence.lean`): Synchronous `(1 - c)`-reserved
    iteration (`syncResidual`, `syncReserved`), conservation `‖syncReserved + syncResidual‖₁ ≤ n`,
    PageRank convergence, finite-round vanishing on `peeledSources`, active vertex-set
    partitions (`danglingActiveSet`, `nonDanglingActiveSet`), non-dangling ratio `α(t)` and
    logarithmic iteration bounds (5), relative error analysis (6), geometric
    work-complexity bounds (`iterWork`, `workRatio`, `totalWork`), synchronous dangling-mass
    accumulation, and five compiling counterexamples documenting exact source discrepancies.
- **Excluded empirical material**: Section 4 (`Experiment`, Figures 1–3, Tables 1–3) reports C++
  benchmark measurements on six web graphs and contains no mathematical theorems to formalize.
- **Formalization note on push order (`Algorithms 1–3`)**: The algebraic push steps
  `forwardPushRawStep` and `ifp1RawStep` update `h` using `Function.update s.residual v 0 + ...`,
  which preserves the resolvent invariants unconditionally even on digraphs with self-loops, and
  agrees identically with the sequential pseudocode (`h_i = 0` after the neighbor loop) whenever
  `¬ D.Adj v v` (in particular for `D.IsLoopless`, see
  `forwardPushRawStep_residual_self_of_isLoopless`).

## Module Layout & Shared Infrastructure

- `Papers/arxiv_2302_03245/`: Root re-export module importing `Defs`, `Algorithms`, and
  `Convergence`.
- `Papers/arxiv_2302_03245/Defs.lean`: Graph matrices, vertex peeling, PageRank equations, and
  dangling-free reduction.
- `Papers/arxiv_2302_03245/Algorithms.lean`: Operational semantics and theorems for Algorithms 1–3.
- `Papers/arxiv_2302_03245/Convergence.lean`: Convergence rate, relative error, work analysis, and
  discrepancy counterexamples.
- `## Formalization Notes`: Verified statement discrepancies in `arXiv:2302.03245v1`
  together with repaired Lean theorems and concrete counterexamples.
- Reusable column-substochastic matrix and damped resolvent theory built alongside this
  formalization lives in `PaperLib/LinearAlgebra/Matrix/ColSubstochastic.lean` (extending
  `PaperLib.Combinatorics.Digraph.*`, `PaperLib.LinearAlgebra.Matrix.*`, and
  `PaperLib.NumericalAnalysis.LinearAlgebra.DampedStochastic`).

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) via:

- `lake build --no-ansi -q PaperLib.LinearAlgebra.Matrix.ColSubstochastic Papers.arxiv_2302_03245`
- `lake exe runLinter --no-build PaperLib.LinearAlgebra.Matrix.ColSubstochastic Papers.arxiv_2302_03245`
- `lake exe module-system PaperLib.LinearAlgebra.Matrix.ColSubstochastic Papers.arxiv_2302_03245`
- `lake exe axioms --module PaperLib.LinearAlgebra.Matrix.ColSubstochastic` and
  `lake exe axioms --module Papers.arxiv_2302_03245`
