# Formalization of *"Fibonacci-like property of partition function"* (`arXiv:2308.06289`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two minor statement discrepancies observed while formalizing Qi-Yang Zheng, *"Fibonacci-like property of partition function"* (`arXiv:2308.06289`, staged source `main.tex` dated `2023-08-10`). Both items come strictly from compiled TeX before `\end{document}` and are accompanied by compiling Lean 4 counterexamples in [`ExamplesAndErrata.lean`](Papers/arxiv_2308_06289/ExamplesAndErrata.lean) and exact amended theorems in [`MainTheorems.lean`](Papers/arxiv_2308_06289/MainTheorems.lean).

---

### 1. Boundary value at `n = 0` under zero extension (`Section 1`, `main.tex` line 170)

* **Source location**: `main.tex`, Section 1, line 170 (`arXiv:2308.06289`, staged `2023-08-10`), immediately following Theorem 1.2 (lines 151–167).
* **Printed statement**: *"In fact, if we agree that $p(n) = 0$ for $n < 0$, then the theorem is satisfied for all $n$."*
* **Note**: Extending the restricted partition counts by $p(k \mid \dots) = 0$ for $k < 0$ (`Int.extendZero`) makes the right-hand side of Theorem 1.2 equal to the $[X^n]$ coefficient of the identity `1` in `ℤ⟦X⟧` (coming from dividing the pentagonal product identity by $\prod_{k=1}^\infty (1 - q^k)$ on line 327). Thus:
  * For every $n \in \mathbb{Z} \setminus \{0\}$ (including $1 \le n < m(3m+1)/2$ and all $n < 0$), the alternating sum indeed equals $0$.
  * At $n = 0$, however, the leading term is $p(0 \mid \mathrm{parts} \not\equiv 0, (2m+1)(3m+1), (2m+1)(3m+2) \pmod{3(2m+1)^2}) = 1$ (since the empty partition has no parts), while for every $1 \le i \le m$ both shifted arguments $-i(3i-1)/2 < 0$ and $-i(3i+1)/2 < 0$ evaluate to $0$. Hence the right-hand side evaluates to $1 \ne 0$ for every $m \ge 1$.
* **Compiling Lean counterexamples** (`ExamplesAndErrata.lean`):
  * `Nat.Partition.erratum_line170_counterexample_at_zero (m : ℕ)` proves that for every `m` (in particular every `m ≥ 1`), the `Int.extendZero`-extended sum at `n = 0` equals `1` and therefore `≠ 0`.
  * `Nat.Partition.erratum_line170_counterexample_m1_zero` instantiates the concrete `m = 1, n = 0` case, verifying $p(0 \mid \mathrm{parts} \not\equiv 12, 15, 27 \pmod{27}) - (0 + 0) = 1 \ne 0$.
* **Amended statement** (`MainTheorems.lean`):
  * `Nat.Partition.sum_extendZero_restricted_pentagonal_eq_ite` proves that for every `m : ℕ` and every `n : ℤ`, the zero-extended alternating sum equals `if n = 0 then 1 else 0` (so the vanishing relation holds precisely for `n ≠ 0`).

---

### 2. Lower product index on the `i = 0` factor after substituting $q \mapsto q^{2m+1}$ (`Section 2`, `main.tex` line 317)

* **Source location**: `main.tex`, Section 2, lines 316–322 (`arXiv:2308.06289`, staged `2023-08-10`).
* **Printed statement**: Line 303 correctly writes the `i = 0` product starting at `n = 0`,
  $$\prod_{n=0}^\infty (1-q^{3(2m+1)(n+1)})(1-q^{3(2m+1)n+3m+1})(1-q^{3(2m+1)n+3m+2}),$$
  whereas after substituting $q \mapsto q^{2m+1}$ on line 317, the printed formula starts the `i = 0` product at `n = 1` instead of `n = 0`:
  $$\prod_{n=1}^\infty (1-q^{3(2m+1)^2(n+1)})(1-q^{3(2m+1)^2 n+(2m+1)(3m+1)})(1-q^{3(2m+1)^2 n+(2m+1)(3m+2)})$$
  (while the `i = 1, ..., m` products on lines 318 and 320 keep $\prod_{n=0}^\infty$).
* **Note**: Starting the `i = 0` infinite product at `n = 1` drops its `n = 0` factor
  $$(1 - q^{3(2m+1)^2})(1 - q^{(2m+1)(3m+1)})(1 - q^{(2m+1)(3m+2)}).$$
  At $m = 1$, this dropped factor is $(1 - q^{27})(1 - q^{12})(1 - q^{15})$:
  * In formal power series (`ℤ⟦X⟧`), `PowerSeries.pentagonalSeries ℤ` has `[X^12]` coefficient $(-1)^3 = -1$, whereas the formula printed on line 317 (`PowerSeries.line317ErroneousRHS ℤ 1`) has `[X^12]` coefficient `0`.
  * Analytically on $|q| < 1$, at $q = 1 / 2 \in \mathbb{R}$ the missing $n = 0$ factor lies strictly in $(0, 1)$ while the $n \ge 1$ tail product is nonzero, so the printed equality fails strictly at $q = 1 / 2$.
* **Compiling Lean counterexamples** (`ExamplesAndErrata.lean`):
  * `PowerSeries.erratum_line317_formal_coeff_twelve_ne` proves `coeff 12 (pentagonalSeries ℤ) = -1`, `coeff 12 (line317ErroneousRHS ℤ 1) = 0`, and `pentagonalSeries ℤ ≠ line317ErroneousRHS ℤ 1`.
  * `QSeries.erratum_line317_analytic_real_ne` proves `(∏' n : ℕ, (1 - (1 / 2 : ℝ) ^ (n + 1))) ≠ QSeries.line317ErroneousAnalyticRHS 1 (1 / 2 : ℝ)`.
* **Amended statements** (`MainTheorems.lean`):
  * `PowerSeries.pentagonalSeries_eq_sum_tripleProd` and `QSeries.tprod_one_sub_pow_eq_sum_tripleProd` establish the corrected identity with the `i = 0` infinite product indexed over `n : ℕ` starting at `n = 0`.

## Source & Attribution

- **Title**: *Fibonacci-like property of partition function*
- **Author**: Qi-Yang Zheng (Department of Mathematics, Sun Yat-sen University, Zhuhai Campus)
- **Copyright**: Copyright © 2023 Qi-Yang Zheng (retained under CC BY 4.0; no separate copyright line appears in `main.tex`).
- **Source**: [https://arxiv.org/abs/2308.06289](https://arxiv.org/abs/2308.06289) (`arXiv:2308.06289v1`, `arXiv math.NT`, staged source dated `2023-08-10`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original preprint and this adapted formalization are provided on an "as-is" basis without warranties or conditions of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_06289/` and `Papers/arxiv_2308_06289/*.lean`) and companion documents (`README.md`) are an AI-generated formalization adapted from the source preprint. The mathematical definitions, statements, and proofs have been translated and formalized in Lean 4, with explicit documentation and formal repairs for the two statement discrepancies catalogued in `## Formalization Notes`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope

This formalization covers **all** formalizable theorems, lemmas, corollaries, numerical examples, and proofs from Sections 1 and 2 of `main.tex` (`arXiv:2308.06289`, staged `2023-08-10`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) over canonical `Nat.Partition`, `PowerSeries`, and `TauCeti.qPochhammerInf` carriers.

- Section 3 (*Musings*, `main.tex` lines 330–334) poses an informal open question (*"Is it possible to find a combinatorial explanation for Theorem 1.1?"*) rather than a mathematical theorem and is therefore outside the scope of formalized results.
- Two minor discrepancies in the compiled source—concerning the `n = 0` value of the zero-extended recurrence (`main.tex` line 170) and the lower product index in the final substitution (`main.tex` line 317)—are documented with compiling Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Overview

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2308_06289/`](Papers/arxiv_2308_06289/) | Public umbrella re-exporting all submodules |
| [`RestrictedPartitions.lean`](Papers/arxiv_2308_06289/RestrictedPartitions.lean) | Elementary inequality $p(n) \le p(n-1) + p(n-2)$, restricted partition generating series `Nat.Partition.restrictedSeries`, excluded-residue triple-product factorizations, and formal/analytic Section 2 Jacobi triple-product specializations |
| [`MainTheorems.lean`](Papers/arxiv_2308_06289/MainTheorems.lean) | Formal $(2m+1)$-residue splitting of Euler's pentagonal series, analytic $q$-series splittings on $\lVert q \rVert < 1$, generating-series identity, exact `ℤ`-extended recurrence, and all main restricted partition theorems (`m ≥ 1`, `m = 1`, `m = 2`, `m = 0`) |
| [`ExamplesAndErrata.lean`](Papers/arxiv_2308_06289/ExamplesAndErrata.lean) | Exact partition values for $n < 30$, verification of the $n = 29$ numerical example ($4133 = 2701 + 1432$), non-vacuity witnesses, and compiling counterexamples for `## Formalization Notes` |

## Section-to-Module Mapping

| Source Location (`main.tex`) | Mathematical Content | Lean Declaration(s) |
|:--- |:--- |:--- |
| Section 1, line 106 (abstract & intro) | $p(n) \le p(n-1) + p(n-2)$ for $n \ge 2$ | `Nat.Partition.card_partition_le_add` |
| Section 1, Theorem 1.1 (lines 108–121) | Fibonacci-like mod-$27$ restricted partition recurrence for $n \ge 2$ | `Nat.Partition.card_restricted_fibonacci_like` |
| Section 1, lines 124–134 | Concrete $n = 29$ example ($p(27)=3010$, $p(28)=3718$, $p(29)=4565$; $4133 = 2701 + 1432$) | `Nat.Partition.card_partition_eq_of_lt_thirty`, `Nat.Partition.card_partition_twentySeven_to_twentyNine`, `Nat.Partition.card_restricted_twentyNine_example` |
| Section 1, lines 142–144 | Euler's pentagonal recurrence for $p(n)$ | `Nat.Partition.card_partition_eq_sum_neg_negOnePow` (imported) |
| Section 1, Theorem 1.2 (lines 151–167) | Truncated mod-$3(2m+1)^2$ recurrence for $m \ge 1$, $n \ge m(3m+1)/2$ | `Nat.Partition.sum_restricted_pentagonal_eq_zero`, `Nat.Partition.restrictedSeries_add_sum_pentagonal_eq_one` |
| Section 1, line 170 | Zero-extended recurrence for all $n \in \mathbb{Z}$ (repaired: equals `1` at `n = 0` and `0` otherwise) | `Nat.Partition.sum_extendZero_restricted_pentagonal_eq_ite`, `Nat.Partition.erratum_line170_counterexample_at_zero`, `Nat.Partition.erratum_line170_counterexample_m1_zero` |
| Section 1, line 172 | Trivial $m = 0$ case ($1 \le n$) | `Nat.Partition.card_restricted_mod_three_eq_zero` |
| Section 1, Corollary 1.3 (lines 174–188) | Mod-$75$ ($m = 2$) restricted partition identity for $n \ge 7$ | `Nat.Partition.card_restricted_seventyFive` |
| Section 2, Lemma 2.1 (lines 244–255) | Bilateral triple-product specialization ($\sum (-1)^n q^{(2k+1)n(n+1)/2 - in}$) | `PowerSeries.tsum_negOnePow_mul_X_pow_sub_eq_tprod` (formal `R⟦X⟧`), `QSeries.tsum_negOnePow_mul_pow_sub_eq_tprod` (analytic `0 < i < 2k+1`), `QSeries.tsum_negOnePow_mul_zpow_sub_eq_tprod` (analytic `i : ℤ`, `q ≠ 0`) |
| Section 2, lines 298–308 | Analytic $(2m+1)$-residue splitting for $(w; w)_\infty$ with $w^{2m+1} = q$ | `QSeries.qPochhammerInf_eq_sum_tripleProd` |
| Section 2, lines 311–324 | Substituted $q \mapsto q^{2m+1}$ triple-product splitting (repaired $i = 0$ lower index `n = 0`) | `PowerSeries.pentagonalSeries_eq_sum_tripleProd`, `QSeries.tprod_one_sub_pow_eq_sum_tripleProd`, `PowerSeries.erratum_line317_formal_coeff_twelve_ne`, `QSeries.erratum_line317_analytic_real_ne` |
| Section 2, line 327 | Generating-series division and coefficient comparison | `Nat.Partition.pentagonalSeries_mul_restrictedSeries_eq_tprod`, `Nat.Partition.partitionSeries_mul_tprod_eq_restrictedSeries`, `Nat.Partition.restrictedSeries_add_sum_pentagonal_eq_one` |
| Section 3, lines 330–334 | Informal open question (*Musings*) | Not formalized (open question) |
