# Algebraic identities on $q$-harmonic numbers and $q$-binomial coefficients (`arXiv:2301.13747v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Algebraic identities on q-harmonic numbers and q-binomial coefficients*
- **Author(s)**: Said Zriaa, Mohammed Mouçouf
- **Copyright**: Copyright © 2023 Said Zriaa, Mohammed Mouçouf (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13747 (`arXiv:2301.13747v1`, submitted 2023-01-31); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in Section 2 of `main.tex` (`arXiv:2301.13747v1`) — Theorems 2.1, 2.2, 2.11, 2.17, 2.18, and 2.19; Corollaries 2.3, 2.8, 2.9, 2.10, 2.12, and 2.14; and Identities 2.4, 2.5 (Equation (1.2)), 2.6 (Equation (1.1)), 2.7, 2.13 (including the $q \to 1$ analytic limit over $\mathbb{R}$), 2.15, and 2.16 — are formalized with zero `sorry`.

Every result is placed inside `namespace Papers.arxiv_2301_13747` and stated over canonical shared carriers (`TauCeti.qPochhammer`, `QAnalogue.qInt`, `QAnalogue.qBinom`, `QAnalogue.qFactorial`, `Harmonic.qHarmonic`, `Harmonic.paramQHarmonic`, `Combinatorics.completeBellPoly`, `Combinatorics.confluentNodeSeq`, `Combinatorics.deletedInvProd`). All pole-avoidance and non-degeneracy conditions left implicit in generic-$q$ / complex-variable prose in the source preprint (`q ≠ 0`, `q ≠ 1`, `q ^ k ≠ 1`, `1 - x * q ^ j ≠ 0`, `x ≠ 0`, `(y; q)_j ≠ 0`) are stated explicitly so each theorem holds universally across characteristic-zero fields `K` (with an explicit `ℂ` statement for Theorem 2.1 and real `q → 1` convergence statements for Identity 2.13).

Two printed factor omissions in the preprint (Identity 2.5 / Equation (1.2) and Identity 2.16) are repaired in the proved identities and accompanied by compiling rational counterexamples to the literal text; see [Formalization Notes](#formalization-notes).

## Module Overview

- `Papers.arxiv_2301_13747` ([Papers/arxiv_2301_13747/](Papers/arxiv_2301_13747/)): Public root module re-exporting all three paper sub-modules.
- `Papers.arxiv_2301_13747.ConfluentQBinomial` ([ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean)):
  Confluent partial fractions via complete exponential Bell polynomials (`Combinatorics.completeBellPoly`), specialization to geometric nodes $\alpha_i = q^{-i}$, double-pole and simple-pole partial fractions, asymptotic residue extraction at degree $m(n+1) - 1$, $q$-Euler alternating sums and their $q \to 1$ limit over $\mathbb{R}$, and a joint non-vacuity check (`confluentQBinomial_nonvacuity_witness`).
- `Papers.arxiv_2301_13747.QAperyIdentities` ([QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean)):
  Double-pole partial fraction specializations for $Q(x) = 1$, Zheng's $q$-Apéry identity (repaired), Krattenthaler–Rivoal–Zudilin / Straub partial fractions and $x = 0$ evaluations, double-pole residue identities for $q$-harmonic / $q$-Apéry sums (repaired), rational counterexamples to literal typos, and a joint non-vacuity check (`qApery_nonvacuity_witness`).
- `Papers.arxiv_2301_13747.ParametricQIdentities` ([ParametricQIdentities.lean](Papers/arxiv_2301_13747/ParametricQIdentities.lean)):
  Parametric $q$-binomial partial fraction identities with parameter $y$, $y = q$ specializations, vanishing at $x = q^l$ ($1 \le l \le n$), shifted-ratio extraction, $x = 0$ alternating sum, parametric $q$-harmonic difference sums, and a joint non-vacuity check (`parametricQ_nonvacuity_witness`).

## Correspondence to `arXiv:2301.13747v1` (`main.tex`)

| Paper Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2301_13747`) | File |
| :--- | :--- | :--- |
| Theorem 2.1 | `thm_confluentPartialFraction`, `thm_confluentPartialFraction_complex` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Theorem 2.2 | `confluentNodeSeq_inv_pow_eq`, `confluentNodeSeq_inv_pow_one`, `thm_qBinomialBellPartialFraction` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Corollary 2.3 | `cor_qBinomialDoublePolePartialFraction` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Identity 2.4 | `id_qPochhammerSq_div`, `id_qPochhammerSq_eq` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Identity 2.5 & Eq. (1.2) (repaired) | `polyShiftedRootSq`, `eval_polyShiftedRootSq_inv_pow`, `eval_derivative_polyShiftedRootSq_inv_pow`, `id_polyShiftedRootSq_partialFraction`, `id_zheng_qApery_partialFraction`, `id_zheng_qApery_partialFraction_literal_false` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Identity 2.6 & Eq. (1.1) | `eval_polyQPochhammerLinear_sq_inv_pow`, `eval_derivative_polyQPochhammerLinear_sq_inv_pow`, `id_qApery_partialFraction`, `id_qApery_partialFraction_proof_omission_false` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Identity 2.7 | `id_qApery_partialFraction_zero` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Corollary 2.8 | `cor_qBinomialBellPartialFraction_monomial` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Corollary 2.9 | `cor_qBinomialBellPartialFraction_one` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Corollary 2.10 | `cor_qBinomialSimplePolePartialFraction` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Theorem 2.11 | `thm_qBinomialBellAsymptoticResidue` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Corollary 2.12 | `cor_qBinomialSimplePoleResidue` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Identity 2.13 ($q$-Euler & $q \to 1$ limit) | `id_qEulerAlternatingSum`, `id_eulerAlternatingSum`, `tendsto_id_qEulerAlternatingSum_lhs`, `tendsto_id_qEulerAlternatingSum_rhs` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Corollary 2.14 | `cor_qBinomialDoublePoleResidue` | [ConfluentQBinomial.lean](Papers/arxiv_2301_13747/ConfluentQBinomial.lean) |
| Identity 2.15 | `id_qHarmonic_qBinomial_zero` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Identity 2.16 (repaired) | `id_qHarmonic_qBinomial_qApery_sum`, `id_qHarmonic_qBinomial_qApery_sum_literal_false` | [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) |
| Theorem 2.17 | `thm_parametricQBinomial_eval`, `thm_parametricQBinomial` | [ParametricQIdentities.lean](Papers/arxiv_2301_13747/ParametricQIdentities.lean) |
| Theorem 2.18 (, (1)–(4)) | `thm_qBinomialSq_partialFraction`, `thm_qBinomialSq_vanishing`, `thm_qBinomialSq_shiftedRatio_sum`, `thm_qBinomialSq_alternating_eq` | [ParametricQIdentities.lean](Papers/arxiv_2301_13747/ParametricQIdentities.lean) |
| Theorem 2.19 | `thm_paramQHarmonic_qBinomial_sum` | [ParametricQIdentities.lean](Papers/arxiv_2301_13747/ParametricQIdentities.lean) |

## Building & Checking

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2301_13747'
```

## Formalization Notes

All line numbers and labels below refer to the staged source `main.tex` (`arXiv:2301.13747v1`, submitted 2023-01-31).

### 1. Missing $\binom{n + j}{j}_q^2$ Factor in Equation (1.2) and Identity 2.5

- **Source location**: `main.tex`, Equation (1.2) (, line 141) and Identity 2.5 (line 225).
- **Printed formula**: Both displays write the summand on the right-hand side as
  $$\binom{n}{j}_q^2 q^{j(j - 2n)} \left(\frac{q^j - 1}{(1 - x q^j)^2} + \frac{1 - 4[j]_q \mathcal{H}_j(q) + 2[j]_q \mathcal{H}_{n+j}(q) + 2q[j]_q \mathcal{H}_{n-j}(q^{-1})}{1 - x q^j}\right),$$
  omitting the factor $\binom{n + j}{j}_q^2$.
- **Origin of discrepancy**: In the paper's own proof of Identity 2.5 (lines 236–240), the auxiliary polynomial $Q(x) = (1 - x) \prod_{k=1}^n (x - q^k)^2$ satisfies
  $$Q(q^{-j}) = q^{-j(2n+1)}(q^j - 1)(q; q)_n^2 \binom{n + j}{j}_q^2, \qquad Q'(q^{-j}) = q^{-2nj}(q; q)_n^2 \binom{n + j}{j}_q^2 \bigl(-1 - 2[j]_q(\mathcal{H}_{n+j}(q) - \mathcal{H}_j(q))\bigr).$$
  The factor $\binom{n + j}{j}_q^2$ (also present in the $q$-Apéry sum on line 136) was dropped when copying the final sum to line 141 and line 225.
- **Counterexample to literal text**: `Papers.arxiv_2301_13747.id_zheng_qApery_partialFraction_literal_false` in [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) verifies over $\mathbb{Q}$ at $n = 1$, $q = 2$, $x = 3$ that the left-hand side evaluates to $-1 / 50$ whereas the literal right-hand side without $\binom{n + j}{j}_q^2$ evaluates to $-67 / 150$.
- **Repaired formalization**: `Papers.arxiv_2301_13747.id_polyShiftedRootSq_partialFraction` and `Papers.arxiv_2301_13747.id_zheng_qApery_partialFraction` restore the factor $\binom{n + j}{j}_q^2$ and are proved in full.

### 2. Missing $[j]_q$ Factor in Identity 2.16

- **Source location**: `main.tex`, Identity 2.16 (line 351).
- **Printed formula**: The display writes
  $$\sum_{j=0}^n \binom{n}{j}_q^2 \binom{n + j}{j}_q^2 q^{j(j-1) - 2nj} \bigl(1 + 2[j]_q \mathcal{H}_{n+j}(q) - 4[j]_q \mathcal{H}_j(q) + 2 q \mathcal{H}_{n-j}(q^{-1})\bigr) = q^{-n(n+1)}$$
  (also containing a typo with an extra closing `\bigg)`), omitting $[j]_q$ on the final term $2 q [j]_q \mathcal{H}_{n-j}(q^{-1})$.
- **Origin of discrepancy**: Substituting $Q(x) = (1 - x) \prod_{k=1}^n (x - q^k)^2$ into Corollary 2.14 (, line 336) produces the term $-\frac{2 q^j Q(q^{-j})}{1 - q} (\mathcal{H}_j(q) - q\mathcal{H}_{n-j}(q^{-1}))$. Since $Q(q^{-j})$ carries $q^j - 1 = -(1 - q)[j]_q$, the factor $[j]_q$ multiplies both $\mathcal{H}_j(q)$ and $q \mathcal{H}_{n-j}(q^{-1})$.
- **Counterexample to literal text**: `Papers.arxiv_2301_13747.id_qHarmonic_qBinomial_qApery_sum_literal_false` in [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) verifies over $\mathbb{Q}$ at $n = 1$, $q = 2$ that the literal left-hand side evaluates to $17 / 4$ whereas the right-hand side equals $1 / 4$ (because at $j = 0$ one has $[0]_2 = 0$, whereas the unmultiplied term $2 \cdot 2 \cdot \mathcal{H}_1(2^{-1}) = 4$ adds $4$ to the $j = 0$ summand).
- **Repaired formalization**: `Papers.arxiv_2301_13747.id_qHarmonic_qBinomial_qApery_sum` includes $[j]_q$ in $2 q [j]_q \mathcal{H}_{n-j}(q^{-1})$ and is proved in full.

### 3. Omitted $(q; q)_n^2$ Factor in Intermediate Proof Formulas of Identity 2.6

- **Source location**: `main.tex`, proof of Identity 2.6 (lines 251–253).
- **Printed formula**: With $Q(x) = (x q^{-n}; q)_n^2$, the proof states $Q(q^{-j}) = q^{-n(n + 2j + 1)} \binom{n + j}{j}_q^2$ and $Q'(q^{-j}) = 2 q^{-n(n + 2j + 1) + j} \binom{n + j}{j}_q^2 \frac{\mathcal{H}_{n + j}(q) - \mathcal{H}_j(q)}{1 - q}$, omitting the factor $(q; q)_n^2$ in both displays.
- **Counterexample to literal text**: `Papers.arxiv_2301_13747.id_qApery_partialFraction_proof_omission_false` in [QAperyIdentities.lean](Papers/arxiv_2301_13747/QAperyIdentities.lean) verifies over $\mathbb{Q}$ at $n = 1, j = 0, q = 3$ that $Q(1) = 4/9 \neq 3^{-2}$ whereas $(3; 3)_1^2 = 4$.
- **Repaired formalization**: `Papers.arxiv_2301_13747.eval_polyQPochhammerLinear_sq_inv_pow` and `Papers.arxiv_2301_13747.eval_derivative_polyQPochhammerLinear_sq_inv_pow` include the $(q; q)_n^2$ factor. Because Corollary 2.3 divides both sides by $(q; q)_n^2$, the prefactor cancels and the statement of Identity 2.6 (`main.tex:246`) holds verbatim (`Papers.arxiv_2301_13747.id_qApery_partialFraction`).
