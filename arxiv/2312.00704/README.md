# Moments of the Poisson Distribution of Order $k$ (`arXiv:2312.00704`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of S. R. Mane, *Moments of the Poisson distribution of order $k$* (`arXiv:2312.00704`, 2023-12-01), proving all mathematical results of the preprint under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external megatheorems, using canonical shared carriers (`ProbabilityTheory.poissonOrderMeasure`, `ProbabilityTheory.moment`, `ProbabilityTheory.centralMoment`, `ProbabilityTheory.factorialMoment`, `ProbabilityTheory.cumulant`, `TauCeti.Probability.pgf`, `Combinatorics.completeBellPoly`, and `Polynomial.touchardPoly`).

## Source & Attribution

- **Title**: *Moments of the Poisson distribution of order $k$*
- **Author(s)**: S. R. Mane
- **Copyright**: Copyright © 2023 S. R. Mane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00704 (`arXiv:2312.00704v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- Every mathematical definition, identity, derivative ladder, recurrence, combinatorial partition sum, central-moment polynomial property, and $k = 1$ specialization from `main.tex` (`arXiv:2312.00704`) is proved inside `namespace Papers.arxiv_2312_00704` under standard Lean axioms.
- Six typographical discrepancies in the printed preprint (`main.tex` lines 161/344, 175, 258, 270, 332, and 364) are documented in [Formalization Notes](#formalization-notes), proved false as literally printed via counterexamples in `Papers/arxiv_2312_00704/Errata.lean`, and proved in corrected form in `Defs.lean`, `Moments.lean`, and `CentralMoments.lean`.

## Module Map

- `Papers/arxiv_2312_00704/` — root umbrella exporting the formalization (`Papers.arxiv_2312_00704`).
- `Papers/arxiv_2312_00704/Defs.lean` — auxiliary polynomials $F_j(k, z)$, exponential power sums $S_j(k, t)$, evaluation constants $\mathcal{F}_j(k)$ and $\mathcal{S}_j(k)$, Stirling/binomial identities, derivative ladders, PGF/MGF forms, exponential integrability, low-order derivatives, and standard Poisson ($k = 1$) moments.
- `Papers/arxiv_2312_00704/Moments.lean` — raw and factorial moment identities, orders $1$ to $4$, general binomial recurrences, cumulants $\kappa_n = r \mathcal{S}_n(k)$, complete Bell polynomial formulas, combinatorial partition sums (including the repaired upper limit $n$ for raw moments), and $k = 1$ specializations.
- `Papers/arxiv_2312_00704/CentralMoments.lean` — mean and variance, centered MGF and cumulants, central-moment recurrence, Bell polynomial representation, repaired central partition sum, explicit $\tilde{M}_2 \dots \tilde{M}_7$, polynomial degree $\lfloor n / 2 \rfloor$ and coefficient positivity in $r$, and $k = 1$ central moments $\mu_2 \dots \mu_7$.
- `Papers/arxiv_2312_00704/Errata.lean` — counterexamples under standard Lean axioms for all six printed discrepancies.
- [Formalization Notes](#formalization-notes) — detailed statement discrepancies and corresponding repairs.

## Formalization Notes

All items below concern compiled text in `main.tex` (`arXiv:2312.00704`). Every counterexample is proved under standard Lean axioms in `Papers/arxiv_2312_00704/Errata.lean` on canonical carriers satisfying all standing hypotheses ($k \ge 1$, $n \ge 1$, $r > 0$), and the corresponding repaired identities are proved in `Defs.lean`, `Moments.lean`, and `CentralMoments.lean`.

1. **Eq. (1) (`eq:Poisson_rawmom`, `main.tex:161`) and `main.tex:344` — Upper summation index $k$ vs. $n$ in Touchard raw moments**
   - *Printed statement*: Eq. (1) prints $M_n = \sum_{j=1}^k {n \brace j} \lambda^j$ for the standard Poisson distribution ($k = 1$), and line 344 states that $M_n$ is a polynomial with $k$ terms.
   - *Counterexample*: For $k = 1$, $n = 2$, and any rate $r > 0$, $M_2 = r^2 + r \neq r = \sum_{j=1}^1 {2 \brace j} r^j$ (`Papers.arxiv_2312_00704.erratum_eq1_poisson_rawmom` and `Papers.arxiv_2312_00704.erratum_eq1_poisson_rawmom_witness`).
   - *Repair*: The corrected upper summation limit is $n$, proved in `Papers.arxiv_2312_00704.poissonMeasure_moment_eq_sum_stirlingSecond` and `Papers.arxiv_2312_00704.moment_poissonOrderMeasure_one_right`.

2. **Eq. (2e) (`main.tex:175`) — Leading exponent of $M_5$ ($\lambda^6$ vs. $\lambda^5$)**
   - *Printed statement*: $M_5 = \lambda^6 + 10\lambda^4 + 25\lambda^3 + 15\lambda^2 + \lambda$.
   - *Counterexample*: For every rate $r > 0$ with $r \neq 1$ (e.g., $r = 2$, where $454 \neq 486$), $M_5$ differs from the printed expression (`Papers.arxiv_2312_00704.erratum_eq2e_poisson_moment_five` and `Papers.arxiv_2312_00704.erratum_eq2e_poisson_moment_five_two`).
   - *Repair*: The corrected leading term is $r^5$, proved in `Papers.arxiv_2312_00704.poissonMeasure_moment_five`.

3. **Eq. (10c) (`main.tex:258`) — Prefactor $e^{\lambda F_0}$ vs. $e^{\lambda S_0}$ in $d^3 M / dt^3$**
   - *Printed statement*: Eq. (10c) prints $\frac{d^3 M}{dt^3} = e^{-k\lambda} e^{\lambda F_0}(S_1^3 \lambda^3 + 3 S_1 S_2 \lambda^2 + S_3 \lambda)$.
   - *Counterexample*: At $t = 0$, $F_0(k, 0) = 0$ whereas $S_0(k, 0) = k$, so for every $k \ge 1$ and $r > 0$ the two expressions disagree; at $(k, r, t) = (1, 1, 0)$, the true value is $5$ whereas the printed prefactor gives $5 e^{-1}$ (`Papers.arxiv_2312_00704.erratum_eq10c_third_deriv_mgf_of_pos` and `Papers.arxiv_2312_00704.erratum_eq10c_third_deriv_mgf`).
   - *Repair*: The corrected prefactor $e^{-kr} e^{r S_0(k, t)}$ is proved in `Papers.arxiv_2312_00704.iteratedDeriv_three_mgf_poissonOrderMeasure`.

4. **Prose evaluation instructions (`main.tex:270`) — Swapped points $z = 0$ and $t = 1$**
   - *Printed statement*: Line 270 states: "Set $z = 0$ to obtain the factorial moment and $t = 1$ for the raw moment."
   - *Counterexample*: At $k = 1$, $r = 1$, $n = 1$, $G'(0) = e^{-1} \neq 1 = M_{(1)}$ and $M'(1) = e^e \neq 1 = M_1$ (`Papers.arxiv_2312_00704.erratum_line270_swapped_eval_points`).
   - *Repair*: The correct evaluation points are $z = 1$ for factorial moments and $t = 0$ for raw moments (matching `main.tex:222`), proved in `Papers.arxiv_2312_00704.iteratedDeriv_pgf_one_eq_factorialMoment` and `Papers.arxiv_2312_00704.iteratedDeriv_mgf_zero_eq_moment_poissonOrderMeasure`.

5. **Eq. (13c) (`eq:rawmom_sol_me`, `main.tex:332`) — Partition upper index $k$ vs. $n$ for raw moments**
   - *Printed statement*: Eq. (13c) sums over $n_1 + 2 n_2 + \dots + k n_k = n$ with product $\prod_{j=1}^k$.
   - *Counterexample*: Because $\mathcal{S}_j(k) > 0$ for all $j > k$ when $k \ge 1$, truncating at $k$ omits partitions with parts exceeding $k$ whenever $n > k$. At $(k, n, r) = (1, 2, 1)$, $M_2 = 2 \neq 1$; at $(k, n, r) = (2, 3, 1)$, $M_3 = 81 \neq 72$ (`Papers.arxiv_2312_00704.erratum_eq13c_rawmom_partition_upper_limit`).
   - *Repair*: Summing over $n_1 + 2 n_2 + \dots + n n_n = n$ with product $\prod_{j=1}^n$ holds for all $k, n \in \mathbb{N}$ (`Papers.arxiv_2312_00704.moment_poissonOrderMeasure_eq_partition_sum`), while the $k$-indexed sum holds whenever $n \le k$ (`Papers.arxiv_2312_00704.moment_poissonOrderMeasure_eq_partition_sum_of_le`).

6. **Eq. (16) (`eq:centeredmom_sol_me`, `main.tex:364`) — Partition upper index $k$ vs. $n$ for central moments**
   - *Printed statement*: Eq. (16) sums over $2 n_2 + \dots + k n_k = n$ with product $\prod_{j=2}^k$.
   - *Counterexample*: Truncating at $k$ omits partitions with parts in $(k, n]$ whenever $n > k$. At $(k, n, r) = (1, 2, 1)$ and $(2, 3, 1)$, the $k$-truncated partition set is empty (sum $0$), whereas $\tilde{M}_2(1, 1) = 1$ and $\tilde{M}_3(2, 1) = 9$ (`Papers.arxiv_2312_00704.erratum_eq16_central_partition_upper_limit`).
   - *Repair*: Summing over $2 n_2 + \dots + n n_n = n$ with product $\prod_{j=2}^n$ holds for all $n \ge 2$ and all $k \in \mathbb{N}$ (`Papers.arxiv_2312_00704.centralMoment_poissonOrderMeasure_eq_partition_sum`), while the $k$-indexed sum holds when $2 \le n \le k$ (`Papers.arxiv_2312_00704.centralMoment_poissonOrderMeasure_eq_partition_sum_of_le`).
