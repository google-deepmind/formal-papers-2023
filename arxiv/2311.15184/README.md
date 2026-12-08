# Factorial Moments of the Poisson Distribution of Order $k$ (`arXiv:2311.15184v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Unconditional Lean 4 (`v4.36.0`) formalization of S. R. Mane, *Factorial moments of the Poisson
distribution of order $k$*, proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Formalization Notes

This file records statement discrepancies observed when formalizing S. R. Mane,
*Factorial moments of the Poisson distribution of order $k$*
(`main.tex`, `arXiv:2311.15184v1`, dated `2023-11-25`).

### 1. Omitted $\binom{k+1}{2}$ factor in the inline $n = 1$ example (`main.tex`, line 223)

- **Source location:** `main.tex` (`arXiv:2311.15184v1`), line 223
  (item 1 of the enumerated list illustrating the stabilization of equation `(3)` (`eq:facmom_orderk`)
  for $k \ge n$).
- **Discrepancy:** Specializing equation `(3)` (`eq:facmom_orderk`) to $n = 1$, where only $n_1 = 1$
  is nonzero, line 223 states: *"For $n=1$, only $n_1$ is nonzero and the factorial moment is
  $M_{(1)}(k,\lambda) = \lambda$ for all $k\ge1$."* In equation `(3)` (`eq:facmom_orderk`), the
  $j = 1$ factor carries $\binom{k+1}{2}^{n_1} = \frac{k(k+1)}{2}$, so for $n = 1$ the formula yields
  $$M_{(1)}(k, \lambda) = \binom{k+1}{2}\lambda = \frac{k(k+1)}{2}\lambda = \kappa_1\lambda,$$
  which agrees with $M_{(1)}(1, \lambda) = \lambda$ only at $k = 1$ and strictly exceeds $\lambda$
  whenever $k \ge 2$ and $\lambda > 0$. Later in the same preprint (lines 167, 248, 279, and 373),
  the author writes the exact expression $M_{(1)} = \binom{k+1}{2}\lambda = \kappa_1\lambda$.
- **Formalized counterexamples and amended statements**
  (`Papers/arxiv_2311_15184/PolynomialProperties.lean` and
  `Papers/arxiv_2311_15184/GeneratingFunction.lean`):
  - `Papers.arxiv_2311_15184.factorialMoment_one_poissonOrderMeasure_two_one_eq` and
    `Papers.arxiv_2311_15184.factorialMoment_one_poissonOrderMeasure_two_one_ne`: prove on the
    genuine order-$2$ Poisson distribution at rate $\lambda = 1$ (`poissonOrderMeasure 2 1`) that
    $M_{(1)}(2, 1) = 3 \ne 1$.
  - `Papers.arxiv_2311_15184.factorialMoment_one_poissonOrderMeasure_ne_of_two_le`: proves that for
    every order $k \ge 2$ and positive rate $r > 0$, $M_{(1)}(k, r) \ne r$.
  - `Papers.arxiv_2311_15184.factorialMoment_one_poissonOrderMeasure_eq_kappa`,
    `Papers.arxiv_2311_15184.poissonOrderFactorialPoly_one_right`, and
    `Papers.arxiv_2311_15184.factorialMoment_one_poissonOrderMeasure_eq_choose`: prove the exact
    formula $M_{(1)}(k, r) = \kappa_1(k)\,r = \binom{k+1}{2} r$ for all $k \ge 0$ and $r \ge 0$.

## Source & Attribution

- **Title:** Factorial moments of the Poisson distribution of order $k$
- **Author:** S. R. Mane (Convergent Computing Inc., Shoreham, NY 11786, USA)
- **Copyright:** Copyright © 2023 S. R. Mane (retained under CC BY 4.0)
- **Source:** [https://arxiv.org/abs/2311.15184](https://arxiv.org/abs/2311.15184) (`arXiv:2311.15184v1`, dated `2023-11-25`; compiled LaTeX source in `main.tex`)
- **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legalcode: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** The source work and this adaptation are provided without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice:** The Lean 4 modules (`Papers/arxiv_2311_15184/` and `Papers/arxiv_2311_15184/*.lean`) along with `README.md` are an AI-generated formalization adapted from the source preprint, translating its definitions, combinatorial identities, polynomial characterizations, and generating-function derivations into Lean 4.
- **Non-Endorsement Notice:** No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

This formalization covers every mathematical definition, formula, identity, and derivation in
`main.tex` (`arXiv:2311.15184v1`):

- **Poisson distribution of order $k$ and compound Poisson representation:** Defined on `Measure ℕ`
  (`ProbabilityTheory.poissonOrderMeasure`) as the law of $\sum_{j=1}^k j N_j$ for independent
  $\mathrm{Poisson}(\lambda)$ counts $N_j$, together with its finite weighted-partition probability
  mass function, $k = 1$ reduction to `ProbabilityTheory.poissonMeasure`, compound Poisson
  representation with uniform jump measure on $\{1, \dots, k\}$ (`Adelson 1966`), and Philippou's
  exact mean $\frac{k(k+1)}{2}\lambda$ and variance $\frac{k(k+1)(2k+1)}{6}\lambda$.
- **Explicit combinatorial sum and Charalambides's (1986) formula:** Proof that the $n$-th
  falling-factorial moment $M_{(n)}(k, \lambda)$ (`ProbabilityTheory.factorialMoment`) equals
  $$n! \sum_{n_1 + 2n_2 + \dots + k n_k = n} \prod_{j=1}^k \frac{\lambda^{n_j}}{n_j!} \binom{k+1}{j+1}^{n_j},$$
  formalization of Charalambides's quantities $g_j$, $Q(n+r, r, k+1)$, and $T_{n,r;k}$ together
  with their exponential generating function and truncation to $m = \min\{n, k\}$, and confirmation
  that $n! \sum_{r=0}^n \lambda^r Q(n+r, r, k+1) / r!$ coincides with $M_{(n)}(k, \lambda)$.
- **Polynomial properties, support, low-order tables, and closed-form coefficients:** Representation
  of $M_{(n)}(k, \lambda)$ as the unique polynomial
  `Papers.arxiv_2311_15184.poissonOrderFactorialPoly` in `Polynomial ℝ` of degree $n$ (for
  $k \ge 1$), index-set stabilization for $k \ge n$, the $k = 2$ single-sum formula and explicit
  expressions for $M_{(1)}, \dots, M_{(6)}$ (for $k = 2$ and for arbitrary $k$ in terms of
  $\kappa_j = \binom{k+1}{j+1}$), exact monomial support $\{\lfloor (n + k - 1)/k \rfloor, \dots, n\}$,
  unboundedness of the number of nonzero terms in $n$ if and only if $k > 1$, trailing-degree
  characterization $n \in [jk - k + 1, jk]$, and closed-form formulas for $[\lambda^n] M_{(n)}$,
  $[\lambda^{n-1}] M_{(n)}$, $[\lambda^{n-2}] M_{(n)}$, $[\lambda^{n-3}] M_{(n)}$, and
  $[\lambda] M_{(n)}$.
- **Factorial moment generating function:** Proof that `TauCeti.Probability.pgf` of
  `poissonOrderMeasure k r` equals $M(t) = e^{-k\lambda} \exp(\lambda(t + t^2 + \dots + t^k))$ on
  all of $\mathbb{R}$, that $M_{(n)}(k, \lambda) = \left.\frac{\mathrm{d}^n M(t)}{\mathrm{d}t^n}\right|_{t=1}$,
  and explicit formulas for the first, second, and third derivatives of $M(t)$ and their evaluations
  at $t = 1$.

See [Formalization Notes](#formalization-notes) for a note on the omitted $\binom{k+1}{2}$ factor in the inline $n = 1$
example on line 223 of `main.tex`.

## Module Map

### Paper Modules (`Papers/arxiv_2311_15184/`)

| Module | Contents | Source (`main.tex`) |
|:--- |:--- |:--- |
| [`Papers.arxiv_2311_15184`](Papers/arxiv_2311_15184/) | Umbrella re-exporting all paper modules | Full paper |
| [`CombinatorialSum.lean`](Papers/arxiv_2311_15184/CombinatorialSum.lean) | Binomial weights $\kappa_j$, Mane's combinatorial sum for $M_{(n)}(k, \lambda)$, `poissonOrderFactorialPoly`, Charalambides's generating function and equivalence, and $k = 1$ reduction | Lines 173–215, 234–238 |
| [`PolynomialProperties.lean`](Papers/arxiv_2311_15184/PolynomialProperties.lean) | Bell-type polynomial recurrence, degree $n$, leading/constant coefficients, index stabilization, $k = 2$ sum and $M_{(1)} \dots M_{(6)}$ tables, and line 223 note | Lines 216–260, 275–298, 304–307 |
| [`CoefficientFormulas.lean`](Papers/arxiv_2311_15184/CoefficientFormulas.lean) | Monomial support $\{\lfloor(n+k-1)/k\rfloor, \dots, n\}$, term-count growth, trailing-degree intervals, and closed-form coefficients $[\lambda^{n-1}] M_{(n)}$, $[\lambda^{n-2}] M_{(n)}$, $[\lambda^{n-3}] M_{(n)}$, and $[\lambda] M_{(n)}$ | Lines 262–272, 299–349 |
| [`GeneratingFunction.lean`](Papers/arxiv_2311_15184/GeneratingFunction.lean) | FMGF $M(t)$, bridge to `TauCeti.Probability.pgf`, derivative formula $M_{(n)} = M^{(n)}(1)$, explicit 1st–3rd derivatives on $\mathbb{R}$, and $t = 1$ evaluations for $M_{(1)}$, $M_{(2)}$, $M_{(3)}$ | Lines 352–428 |

### Reusable Infrastructure (`PaperLib/Probability/Distributions/PoissonOrder/`)

- [`WeightedSum.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Distributions/PoissonOrder/WeightedSum.lean):
  Extends [`Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Distributions/PoissonOrder/Basic.lean)
  with weighted partition bounds, part-count achievability, and zero-extension stabilization on
  `ProbabilityTheory.poissonOrderPartitionFinset`, inhomogeneous weighted Poisson sum laws
  (`ProbabilityTheory.weightedPoissonMeasure`), the homogeneous weighted-sum identity
  `ProbabilityTheory.poissonOrderMeasure_eq_weightedPoissonMeasure`, entire monomial and
  exponential integrability, falling-factorial moments via iterated PGF derivatives, closed-form
  variance, and strict overdispersion for $k \ge 2$.
