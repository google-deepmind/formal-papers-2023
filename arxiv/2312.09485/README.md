# Probabilistic Degenerate Dowling Polynomials Associated with Random Variables

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Taekyun Kim and Dae San Kim**, *"Probabilistic degenerate Dowling polynomials associated with random variables"*, `arXiv:2312.09485v1` (2023-12-14).

## Formalization Notes

Source inspected: `main.tex` (`arXiv:2312.09485v1`, submitted 2023-12-14), Taekyun Kim and Dae San Kim, *"Probabilistic degenerate Dowling polynomials associated with random variables"*.

1. **Section 2, Theorem 2.1 (`main.tex`, line 199, `arXiv:2312.09485v1`) — Typographical subscript on the degenerate falling factorial**
   - **Compiled source text**: For $n, k$ with $n \ge k \ge 0$, line 199 displays
     $$W_{m,\lambda}^{Y}(n,k) = \frac{1}{m^{k}k!}\sum_{j=0}^{k}\binom{k}{j}(-1)^{k-j}E\big[(mS_{j}+1)_{m,\lambda}\big],$$
     with subscript $m, \lambda$ rather than $n, \lambda$.
   - **Comparison with proof**: Both the immediately preceding derivation in Eq. (25) (`main.tex`, line 193) and the subsequent derivation in Eq. (31) (`main.tex`, line 238), as well as the $r$-analogue in Theorem 2.10 (`main.tex`, line 361), write $(mS_j + 1)_{n,\lambda}$.
   - **Counterexample & amended theorem**: On a unit probability space with deterministic $Y = 1$, $m = 2$, $\lambda = 1 \neq 0$, $n = 1$, and $k = 1$, all standing and local hypotheses hold, $W_{2,1}^{1}(1, 1) = \frac{1}{2}\big((3)_{1,1} - (1)_{1,1}\big) = 1$, whereas the literal expression with subscript $m = 2$ evaluates to $\frac{1}{2}\big((3)_{2,1} - (1)_{2,1}\big) = \frac{1}{2}(6 - 0) = 3$. Formalized in `Papers.arxiv_2312_09485.exists_counterexample_thm_2_1_printed_subscript` (`Papers/arxiv_2312_09485/Whitney.lean`), with the amended identity proved in `Papers.arxiv_2312_09485.probDegWhitney_eq_alternating_sum`.

2. **Section 2, Theorem 2.7 (`main.tex`, line 311, `arXiv:2312.09485v1`) — Typographical inner summation variable**
   - **Compiled source text**: For $n \ge 0$, line 311 displays
     $$D_{m,\lambda}^{Y}(n,x) = \sum_{l=0}^{n}\sum_{n=0}^{l}\binom{n}{l}(1)_{n-l,\lambda}B_{l,k}\bigg(\frac{x}{m}E[(mY)_{1,\lambda}], \dots, \frac{x}{m}E[(mY)_{l-k+1,\lambda}]\bigg),$$
     writing $\sum_{n=0}^{l}$ for the inner summation instead of $\sum_{k=0}^{l}$, which shadows the outer degree $n$ and leaves $k$ unbound in $B_{l,k}$.
   - **Comparison with proof**: The final line of the derivation in Eq. (40) (`main.tex`, line 303) writes $\sum_{l=0}^{n}\binom{n}{l}(1)_{n-l,\lambda}\sum_{k=0}^{l}B_{l,k}(\dots)$.
   - **Counterexample & amended theorem**: On a unit probability space with deterministic $Y = 1$, $m = 2$, $\lambda = 1 \neq 0$, $x = 1$, and $n = 1$, all standing hypotheses hold and $D_{2,1}^{1}(1, 1) = (1)_{1,1} + \frac{1}{2}(2)_{1,1} = 2$, whereas for every $k \in \mathbb{N}$ the shadowed inner sum over $n' \in \{0, \dots, l\}$ evaluates to at most $1$. Formalized in `Papers.arxiv_2312_09485.exists_counterexample_thm_2_7_printed_index` (`Papers/arxiv_2312_09485/Dowling.lean`), with the intended expansion over $k \in \{0, \dots, l\}$ proved in `Papers.arxiv_2312_09485.probDegDowling_eq_sum_partialBellPoly`.

## Source & Attribution

- **Title**: *Probabilistic degenerate Dowling polynomials associated with random variables*
- **Author(s)**: Taekyun Kim, Dae San Kim
- **Copyright**: Copyright © 2023 Taekyun Kim, Dae San Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09485 (`arXiv:2312.09485v1`, submitted 2023-12-14); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory provides a complete, unconditional formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of all definitions, identities, generating functions, recurrences, infinite-series formulas, and derivative theorems in Sections 1 and 2 of `arXiv:2312.09485v1`. No external `megatheorem` axioms or unformalized conjectures are used.

Random variables $Y : \Omega \to \mathbb{R}$ are modeled on general measure-theoretic probability spaces $(\Omega, \mathcal{F}, \mu)$ (`[IsProbabilityMeasure μ]`), with the neighborhood moment-generating condition $\mathbb{E}[e^{tY}] = \sum_{n=0}^{\infty} \mathbb{E}[Y^n] \frac{t^n}{n!}$ ($|t| < r$) represented via `0 ∈ interior (ProbabilityTheory.integrableExpSet Y μ)` and verified equivalent to local MGF power-series convergence (`exists_hasSum_mgf_of_zero_mem_interior`, `zero_mem_interior_integrableExpSet_of_exists_integrable`). Generating-function theorems are established both algebraically in the formal power series ring $\mathbb{R}\llbracket X \rrbracket$ and analytically via convergent `HasSum` / `tsum` expansions in a neighborhood of the origin.

All paper-specific declarations reside in `namespace Papers.arxiv_2312_09485`.

## Section-to-Module Mapping

| Module | Paper Coverage | Main Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_09485/Defs.lean` | Section 1 (Eqs. 0–4, 9–16, 23); Section 2 definitions & Theorems 2.5, 2.16 | MGF neighborhood condition; classical & degenerate Whitney/$r$-Whitney numbers and Dowling/$r$-Dowling polynomials with falling-factorial basis expansions and $\lambda \to 0$ limits; real-analytic expectation Taylor bridge (`analyticAt_integral_degenerateExp`, `taylorSeries_integral_degenerateExp`); probabilistic degenerate Stirling numbers (`probDegStirlingSecond`); `probDegWhitney`, `probDegRWhitney`, `probDegDowling`, `probDegRDowling`, formal and convergent real-analytic EGFs (`eventually_hasSum_probDegDowling`, `eventually_hasSum_probDegRDowling`), and $Y = 1$ reductions |
| `Papers/arxiv_2312_09485/Whitney.lean` | Section 2, Eqs. (25)–(32), (38)–(39), (44), (59) & Theorems 2.1–2.4, 2.6, 2.10, 2.17 | Multiplicativity of degenerate moment series for i.i.d. partial sums $S_k$; alternating-sum expectations for $W_{m,\lambda}^{(Y,r)}(n,k)$ (`probDegRWhitney_eq_alternating_sum`) and $W_{m,\lambda}^Y(n,k)$ (`probDegWhitney_eq_alternating_sum`); iterated forward-difference identities and expectation formula (`inv_factorial_mul_pow_integral_iteratedFwdDiff_eq_probDegWhitney`); degenerate Stirling expansion (`probDegWhitney_eq_sum_degenerateStirlingSecond`); binomial inversion and hockey-stick finite sums (`sum_integral_degenerateDescFactorial_eq_sum_probDegWhitney`); convergent Dobinski-like series (`hasSum_probDegDowling_dobinski`, `hasSum_probDegRDowling_dobinski`); Rademacher i.i.d. non-vacuity and separation witness |
| `Papers/arxiv_2312_09485/Dowling.lean` | Section 1, Eq. (20); Section 2, Eqs. (40)–(42), (45)–(54) & Theorems 2.7–2.9, 2.11–2.15 | Complete/partial Bell polynomial bridge; partial Bell expansions of $W_{m,\lambda}^Y(n,k)$ (`probDegWhitney_eq_sum_partialBellPoly`) and $D_{m,\lambda}^Y(n,x)$ (`probDegDowling_eq_sum_partialBellPoly`); recurrence relation (`probDegDowling_succ`); non-binomial convolution identity (`sum_choose_degenerateDescFactorial_probDegDowling_add`) and failure of the standard binomial identity; Bell identities involving $D_{m,\lambda}^Y(j)$ and $W_{m,\lambda}^{(Y,k)}$ (`sum_choose_degenerateDescFactorial_probDegDowling_eq_sum_partialBellPoly`, `sum_choose_pow_probDegRWhitney_eq_partialBellPoly`, `partialBellPoly_probDegDowling_sub_eq_sum_stirlingSecond`); $k$-th and first derivatives in $x$ (`iteratedDeriv_probDegDowling`, `deriv_probDegDowling`) |
| `Papers/arxiv_2312_09485/` | Full paper (`arXiv:2312.09485v1`) | Top-level umbrella re-exporting `Defs`, `Whitney`, and `Dowling` |

## Statement Notes

Two minor typographical index/subscript discrepancies in displayed theorem statements of `arXiv:2312.09485v1` (Theorem 2.1 on line 199 and Theorem 2.7 on line 311, where the immediately preceding derivations in Eqs. (25) and (40) give the intended indices) are recorded in `## Formalization Notes` alongside compiling counterexamples and the amended statements.
