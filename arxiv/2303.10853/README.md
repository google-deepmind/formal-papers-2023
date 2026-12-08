# On an Exponential Power Sum (`arXiv:2303.10853`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On an exponential power sum* by Neha Elizabeth Thomas and K Vishnu
Namboothiri (`arXiv:2303.10853`).

## Formalization Notes

Compiled source: `main.tex` (*On an exponential power sum*, Neha
Elizabeth Thomas & K Vishnu Namboothiri, `arXiv:2303.10853`).

The main results (Proposition 2.1, Lemma 2.2, Corollary 2.3, Lemma 2.4, and Corollary 2.5) hold as
stated. Formalizing the intermediate steps of Section 2 surfaced two minor algebraic/notational
discrepancies in displayed derivations:

### 1. Swapped arguments in the composition set $C(a, r + 1)$ (Section 2, Proof of Proposition 2.1, `main.tex` lines 202–203)

- **Printed statement**: Section 2 (line 110) defines $C(m, n)$ as the set of compositions of $n$
  with length $m$ (used consistently as $C(r + 1, p)$ in Lemma 2.2 and lines 186–188). In computing
  the coefficient of $k^a g(p - a)$ on lines 202–203, the inner summation index is printed with
  swapped arguments as $(j_1, j_2, \ldots, j_{r+1}) \in C(a, r + 1)$ (with outer index
  $r = 0, \ldots, p - 1$):
  $$(-1)^{p-a}\binom{p}{a} \sum_{r=0}^{p-1} \sum_{(j_1,\ldots,j_{r+1}) \in C(a, r+1)} (-1)^{a+r+1}\binom{a}{j_1,\ldots,j_{r+1}} = (-1)^{p-a}\binom{p}{a}.$$
- **Discrepancy & Lean counterexample**: Under the paper's definition of $C(m, n)$, at $p = 2$,
  $a = 2$ (satisfying $2 \le a \le p$), the $r = 0$ domain $C(2, 1)$ is empty and the $r = 1$
  domain $C(2, 2) = \{(1, 1)\}$ contributes $(-1)^4 \binom{2}{1, 1} = 2$, so the left-hand side
  evaluates to $2$ rather than $(-1)^{2-2}\binom{2}{2} = 1$. This is certified in
  `Papers.arxiv_2303_10853.erratum_posCompositionsOfLength_swap`
  (`Papers/arxiv_2303_10853/BinomialChains.lean`).
- **Formalization**: Replace $C(a, r + 1)$ with $C(r + 1, a)$ (compositions of $a$ of length $r + 1$; for
  $r \ge a$ the set $C(r + 1, a)$ is empty, so summing over $0 \le r \le a - 1$ or
  $0 \le r \le p - 1$ gives the same value $1$). Proved in
  `sum_alternating_multinomial_posCompositionsOfLength` and
  `sum_alternating_multinomial_posCompositionsOfLength_of_le`, and used in
  `sum_alternating_binomialChainProd` to complete the proof of Proposition 2.1.

### 2. Linear coefficient $-4 B_3 k$ instead of $-B_3 k$ in the $p = 3$ Faulhaber expansion (Section 2, `main.tex` line 257)

- **Printed statement**: On lines 255–258, substituting $p = 3$ into Faulhaber's formula
  Eq. (2),
  $$h(p, k) = \frac{1}{p+1}\left(k^{p+1} + \sum_{j=1}^p (-1)^j \binom{p+1}{j} B_j k^{p-j+1}\right),$$
  is written on the left-hand side as
  $$\frac{k^4}{4} - B_1 k^3 + \frac{3}{2} B_2 k^2 - 4 B_3 k.$$
- **Discrepancy & Lean counterexample**: For $p = 3$ and $j = 3$, the coefficient of $B_3 k$ in
  Faulhaber's formula is $\frac{1}{3 + 1}(-1)^3 \binom{4}{3} = -1$, not $-4$ (the factor
  $\frac{1}{p+1} = \frac{1}{4}$ was omitted on the $j = 3$ term). Treating $(B_1, B_2, B_3)$ as
  unknowns to be retrieved by comparing polynomial coefficients, the printed left-hand side
  disagrees with `faulhaberPoly b 3` whenever $b_3 \ne 0$. This is certified in
  `Papers.arxiv_2303_10853.erratum_faulhaber_p3_coeff_B3`
  (`Papers/arxiv_2303_10853/FaulhaberBernoulli.lean`). Because the third Bernoulli number satisfies
  $B_3 = 0$, the displayed polynomial equation holds numerically for the actual Bernoulli numbers
  and the retrieved value $B_2 = 1/6$ is unaffected.
- **Formalization**: Replace $-4 B_3 k$ with $-B_3 k$. Proved in `faulhaberPoly_three`, with the
  corresponding retrieval of $B_2 = 1/6$ verified in `bernoulli_two_from_faulhaber_eq` and
  `bernoulli_two_via_oddPowerSumRecPoly`.

## Source & Attribution

- **Title**: *On an exponential power sum*
- **Author(s)**: Neha Elizabeth Thomas, K Vishnu Namboothiri
- **Copyright**: Copyright © 2023 Neha Elizabeth Thomas, K Vishnu Namboothiri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10853 (`arXiv:2303.10853v4`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all numbered results, intermediate combinatorial identities, explicit
power-sum evaluations, and Bernoulli-number retrieval arguments in Sections 1–2 of
`main.tex` (`arXiv:2303.10853`), verified completely under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms. Introductory
historical remarks citing external literature (Alkan's $L$-function and Ramanujan-sum identities,
Schaumberger's generating-function method, Singh's coprime power sums, and Parks's non-integral
power-sum approximations) are outside the paper's own proofs and are not formalized here.

Two minor notation/algebraic discrepancies in intermediate derivations of the compiled TeX source
(swapped composition parameters $C(a, r + 1)$ vs. $C(r + 1, a)$ on lines 202–203, and the printed
coefficient $-4 B_3 k$ vs. $-B_3 k$ in the $p = 3$ Faulhaber expansion on line 257) are documented
with Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Map

All declarations live in `namespace Papers.arxiv_2303_10853` and are exported through
[`Papers/arxiv_2303_10853/`](Papers/arxiv_2303_10853/).

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [`Compositions.lean`](Papers/arxiv_2303_10853/Compositions.lean) | Strictly decreasing tuples `strictDecTuple`, bijection with compositions (`strictDecTupleEquivComposition`, Lemma 2.2), cardinality `(p - 1).choose r` (`card_strictDecTuple`, Corollary 2.3), and the Gessel–Li power series inverse formula (`oneSubSeries`, `coeff_invOfUnit_oneSubSeries`, `coeff_inv_oneSubSeries`, `coeff_invOfUnit_oneSubSeries_eq_sum_composition`, `coeff_inv_oneSubSeries_eq_sum_composition`, Lemma 2.4). |
| [`BinomialChains.lean`](Papers/arxiv_2303_10853/BinomialChains.lean) | Shifted tuples `strictDecTupleIn`, descending binomial chains `descChainBinom` / `binomialChainProd`, multinomial factorization (`binomialChainProd_eq_choose_mul_multinomial`), alternating multinomial and binomial-chain sums (`sum_alternating_multinomial_posCompositionsOfLength`, `sum_alternating_binomialChainProd`, `sum_alternating_binomialChainProd_zero`), head-splitting recurrence (`sum_alternating_binomialChainProd_split`), and the lines 202–203 formalization note witness (`erratum_posCompositionsOfLength_swap`). |
| [`ExponentialPowerSum.lean`](Papers/arxiv_2303_10853/ExponentialPowerSum.lean) | Exponential power sums `expPowerSum` and `posExpPowerSum`, binomial-shift recurrence (`expPowerSum_eq_rec`, Eq. (3)), binomial-chain expansion (`expPowerSum_chain_expansion`), main identity (`expPowerSum_eq_main`, Proposition 2.1; concrete non-degenerate specialization `expPowerSum_two_three_one_eq_main`), and divisibility specialization (`natPowerSum_sub_eq_sum`, Eq. (6)). |
| [`FaulhaberBernoulli.lean`](Papers/arxiv_2303_10853/FaulhaberBernoulli.lean) | Natural power sums `natPowerSum`, Faulhaber polynomials (`faulhaberPoly`, `natPowerSum_eq_faulhaberPoly_bernoulli`, Eq. (2)), odd-exponent recurrence (`natPowerSum_odd_rec_sub`, `natPowerSum_odd_rec`, Corollary 2.5), even-exponent cancellation (`natPowerSum_even_cancellation`), closed forms for `p = 1, ..., 5`, Bernoulli number retrieval (`oddPowerSumRecPoly`, `faulhaberPoly_eq_oddPowerSumRecPoly`, `faulhaberPoly_coeff_unique`, `bernoulli_eq_from_oddPowerSumRecPoly`, `bernoulli_one_from_faulhaber_eq`, `bernoulli_two_from_faulhaber_eq`, `bernoulli_two_from_printed_faulhaber_eq`, concrete retrievals of `B_1, B_2, B_4`, `bernoulli_odd_ge_three_eq_zero`), and the line 257 formalization note witness (`faulhaberPoly_three`, `erratum_faulhaber_p3_coeff_B3`). |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2303_10853
```
