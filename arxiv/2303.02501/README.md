# Generalized Fractional Maps and Period-Doubling Bifurcations (`arXiv:2303.02501v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mark Edelman, Avigayil B. Helman, and Rasa Smidtaite, *Bifurcations and
transition to chaos in generalized fractional maps of the orders $0 < \alpha < 1$*
(`arXiv:2303.02501v1`, DOI `10.1063/5.0151812`).

## Formalization Notes

All notes below refer to the compiled LaTeX source `BifurcationsCSMar.tex`
of Mark Edelman, Avigayil B. Helman, and Rasa Smidtaite, *Bifurcations and transition to chaos in
generalized fractional maps of the orders $0 < \alpha < 1$* (`arXiv:2303.02501v1`, DOI
`10.1063/5.0151812`).

### 1. Vanishing Sum of Cycle Coefficients (, Section 2, line 239)

- **Compiled statement**: Under the standing kernel assumptions $U_\alpha(n) = 0$ for $n \le 0$ and
  $U_\alpha \in \mathbb{D}^0(\mathbb{N}_1)$, Eq. states
  $$\sum_{j=1}^{l} S_{j, l} = 0, \qquad S_{j+1, l} = \sum_{k=0}^{\infty} \bigl[U_\alpha(lk + j) - U_\alpha(lk + j + 1)\bigr].$$
- **Note**: Summing the partial sums of $S_{j+1, l}$ over $0 \le j < l$ telescopes
  to $U_\alpha(0) - U_\alpha(l N)$. Whenever $U_\alpha(0) = 0$, $|\Delta U_\alpha|$ is summable on
  $\mathbb{N}_1$, and $\lim_{n \to \infty} U_\alpha(n) = L$, the exact sum is $-L$ rather than $0$.
  Membership in $\mathbb{D}^0(\mathbb{N}_1)$ requires divergence of $\sum_{k=1}^M U_\alpha(k)$ and
  absolute summability of $\Delta U_\alpha$, which does not force $\lim_{n \to \infty} U_\alpha(n) = 0$.
- **Compiling counterexample**: For any $0 < \alpha < 1$, the shifted power-law kernel
  `Papers.arxiv_2303_02501.shiftedPowerLawKernel α` ($U_{\mathrm{shift}}(n) = 1 + n^{\alpha - 1}$ for
  $n > 0$ and $0$ for $n \le 0$) satisfies $U_{\mathrm{shift}}(n) = 0$ for $n \le 0$ and
  $U_{\mathrm{shift}} \in \mathbb{D}^0(\mathbb{N}_1)$ (`shiftedPowerLawKernel_mem_divergentDiffSpace`),
  yet `sum_cycleCoeff_shiftedPowerLawKernel_eq_neg_one` proves
  $\sum_{j=0}^{l-1} S_{j+1, l} = -1 \ne 0$ for every $l \ge 1$.
- **Formalization**: `sum_cycleCoeff_eq_neg_limit` proves $\sum_{j=0}^{l-1} S_{j+1, l} = -L$ whenever
  $\lim_{n \to \infty} U(n) = L$, and `sum_cycleCoeff_eq_zero_of_tendsto_zero` recovers
  $\sum_{j=0}^{l-1} S_{j+1, l} = 0$ under the additional condition $\lim_{n \to \infty} U(n) = 0$
  (satisfied by both `powerLawKernel` and `fallingFactorialKernel` for $0 < \alpha < 1$).

### 2. Half-Cycle Shift Identity and Bifurcation Condition (, , , Section 3, lines 371–476)

- **Compiled statement**: Equations and simplify the
  half-cycle sum by omitting $(\sum_{q=1}^{2^n} S_{q, 2^n}) \sum_{p=1}^{2^{n-1}} G^0(x_{2^n, 2^{n-1}+p})$,
  and Theorem 3.1 concludes $\det(A) = 0$ at a period-$2^{n-1}$ to period-$2^n$
  bifurcation point under the standing kernel hypotheses $U_\alpha(n) = 0$ ($n \le 0$) and
  $U_\alpha \in \mathbb{D}^0(\mathbb{N}_1)$ (together with implicit local $C^1$ linearization of $G$).
- **Note**: Without $\lim_{n \to \infty} U_\alpha(n) = 0$, the nonvanishing sum
  $\sum_{q=1}^{2^n} S_{q, 2^n} = -L$ introduces an extra linear term in the half-cycle equations and
  shifts the bifurcation locus away from $\det(A) = 0$.
- **Compiling counterexample**: For $h = 1$, $\alpha = 1/2$, and
  $U_{\mathrm{shift}} = \mathrm{shiftedPowerLawKernel}(1/2) \in \mathbb{D}^0(\mathbb{N}_1)$,
  `shiftedPowerLaw_bifurcation_counterexample` exhibits an explicit split asymptotic period-$2$
  branch of the logistic family $G_K(x) = x - K x (1 - x)$ accumulating at a fixed point $(K_*, x_*)$
  where `(bifurcationMatrix 1 (1 / 2) (logisticDefect K_star) U_shift 1 (fun _ ↦ x_star)).det ≠ 0`
  (specifically $\det(A) = -1 / (2 S_{2, 2} + 1) \ne 0$).
- **Formalization**: `diff_halfCycle_eq_short_add_boundary` establishes the exact half-cycle identity
  retaining the explicit boundary term, `diff_halfCycle_eq_short_of_sum_eq_zero` recovers
   when $\sum_{r=1}^{2^n} S_{r, 2^n} = 0$, and `bifurcationPoint_eqs` proves
  Theorem 3.1 under the explicit hypotheses $U(0) = 0$,
  $U \in \mathbb{D}^0(\mathbb{N}_1)$, $\lim_{k \to \infty} U(k) = 0$, and local $C^1$ regularity of $G$.

## Source & Attribution

- **Title**: *Bifurcations and transition to chaos in generalized fractional maps of the orders 0 < alpha < 1*
- **Author(s)**: Mark Edelman, Avigayil B. Helman, Rasa Smidtaite
- **Copyright**: Copyright © 2023 Mark Edelman, Avigayil B. Helman, Rasa Smidtaite (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02501 (`arXiv:2303.02501v1`); DOI: https://doi.org/10.1063/5.0151812; arXiv nlin.CD (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All formal theorems in `Papers.arxiv_2303_02501` are proved completely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized analytical content (Sections 2–4)**:
  - Generalized universal $\alpha$-maps, forward-difference spaces $\mathbb{D}^i(\mathbb{N}_1)$,
    power-law kernels $U_\alpha(n) = n^{\alpha - 1}$, falling-factorial kernels
    $U_\alpha(n) = (n + \alpha - 2)^{(\alpha - 1)}$, Caputo $h$-difference–Volterra equivalence,
    Gamma-ratio asymptotics, and $\mathbb{D}^0(\mathbb{N}_1)$ membership (`Defs.lean`).
  - Finite half-cycle summation reindexings and exact boundary-corrected half-cycle difference
    identities (`HalfCycleAlgebra.lean`).
  - Infinite-series cycle coefficients $S_{j+1, l}$, periodic extension, repaired telescoping sum
    $\sum_{j=1}^l S_{j, l} = -\lim_{n \to \infty} U(n)$, period-doubling coefficient splitting, and
    asymptotic period-$l$ equations for convergent trajectories (`AsymptoticCycles.lean`).
  - The $2^{n-1} \times 2^{n-1}$ bifurcation matrix $A$, half-cycle secant linear system, and
    period-$2^{n-1}$ to period-$2^n$ bifurcation-point equations (`BifurcationTheorem.lean`).
  - Exact closed-form period-$2$ cycle coefficients $S_{2, 2} = \Gamma(\alpha) 2^{-\alpha}$ for
    falling-factorial kernels and certified convex tail brackets for power-law kernels at
    $\alpha = 1/2$ (`KernelEvaluations.lean`).
  - Generalized fractional logistic map $G_K(x) = x - K x (1 - x)$, explicit split period-$2$
    branch, exact $n = 1$ bifurcation thresholds ($K_* = 1 + 2^\alpha / h^\alpha$ for fractional
    difference maps, $K_{.5}(1) = 1 + \sqrt{2} \in (2.4142135, 2.4142136)$ in Table 1,
    $K_1(1) = 3$ and $K_1(2) = 1 + \sqrt{6} \in (3.449489, 3.449490)$ for the regular logistic map,
    and $K_{.5}(1) \in (3.92, 3.94)$ in Table 2), and Feigenbaum ratio definitions (`LogisticMaps.lean`).
- **Scope boundaries (numerical simulations & open conjecture)**:
  - Numerical trajectory/bifurcation plots (`Fig1n.eps`, `Fig2Chaos2023.eps` in Section 4),
    high-order numerical root-finding entries for $n \ge 2$ in Tables 1 and 2, and the authors' open
    numerical conjecture that the generalized fractional Feigenbaum constant $\delta_f$ equals the
    classical Feigenbaum constant $\delta \approx 4.6692016$ are outside the formal theorems.
- **Formalization notes**: Two related discrepancies concerning the missing condition
  $\lim_{n \to \infty} U_\alpha(n) = 0$ in , , ,
  and  are documented with compiling counterexamples and adjusted formulations in
  `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_02501/` | Public umbrella importing all six paper modules |
| `Papers/arxiv_2303_02501/Defs.lean` | Universal $\alpha$-map, $\mathbb{D}^i(\mathbb{N}_1)$, kernels, Caputo $h$-difference, Gamma asymptotics |
| `Papers/arxiv_2303_02501/HalfCycleAlgebra.lean` | Half-cycle reindexing and boundary-corrected summation identities (–) |
| `Papers/arxiv_2303_02501/AsymptoticCycles.lean` | Series coefficients $S_{j+1, l}$, repaired , doubling, trajectory limit equations |
| `Papers/arxiv_2303_02501/BifurcationTheorem.lean` | Bifurcation matrix $A$, secant system, Theorem 3.1, and counterexample kernel |
| `Papers/arxiv_2303_02501/KernelEvaluations.lean` | Exact $S_{2, 2}$ for falling-factorial kernels and certified $\alpha = 1/2$ power-law bounds |
| `Papers/arxiv_2303_02501/LogisticMaps.lean` | Logistic map, split period-$2$ branch, Table 1 & Table 2 thresholds, and $n = 1$ counterexample |
