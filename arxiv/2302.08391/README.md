# Formalization of *On integer partitions corresponding to numerical semigroups* (`arXiv:2302.08391v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations below refer to the compiled source `main.tex`
(`arXiv:2302.08391v1`, strictly before `\end{document}`). Formal Lean counterexamples on the
paper's canonical `Nat.Partition` and `IsNumSemigroupPartition` definitions are verified in
[Errata.lean](Papers/arxiv_2302_08391/Errata.lean) and [Genus.lean](Papers/arxiv_2302_08391/Genus.lean).

1. **Boxed-partition genus formulas (Section 3, Theorem 3 and Corollary 4, lines 286–357 of `main.tex`)**
   - **Compiled claim**: For $n \ge 4$ and $k \in \{0, 1, 2\}$,
     `PG(3n + 2 - k, 2n - k) = b(n) - (k + 2)` and `PG(3n + 2 - k, 2n - k) = p(n + 2) - 6 - k`.
   - **Note**: In the proof, the two partitions `{n + 2, 2, 1^{2n-k-2}}` and
     `{n + 3, 1^{2n-k-1}}` are removed from the domain of `φ` before counting `k + 2` exceptions
     inside `B(n)` and are not added back. Both formulas are off by `2` for all $n \ge 4$ and
     $k \in \{0, 1, 2\}$ (verified at $n = 4, k = 0$: `PG(14, 8) = 7`, `b(4) = 7`, and
     `p(6) = 11`, so `7 ≠ 7 - 2` and `7 ≠ 11 - 6`). In addition, in the proof table `E(n, k)`
     for $k = 1$, `{2, 2, 1^{n-2}}` fails to map to a numerical semigroup while `{3, 1^{n-1}}`
     succeeds; and at `(n, k) ∈ {(4, 1), (4, 2), (5, 2)}`, one excluded partition fails to
     correspond to a numerical semigroup while one listed exception in `E(n, k)` has largest part
     `> n` outside `B(n)` (`{5, 1}`, `{6}`, and `{6, 1}` respectively), leaving the net count
     unchanged.
   - **Counterexamples**: [`erratum_thm3_counterexample`](Papers/arxiv_2302_08391/Genus.lean),
     [`erratum_cor4_counterexample`](Papers/arxiv_2302_08391/Genus.lean), [`erratum_genus_boxed_all`](Papers/arxiv_2302_08391/Errata.lean),
     [`erratum_genus_boxed_cor_all`](Papers/arxiv_2302_08391/Errata.lean).
   - **Amended statements**: `PG(3n + 2 - k, 2n - k) = b(n) - k` and
     `PG(3n + 2 - k, 2n - k) = p(n + 2) - 4 - k` for all $n \ge 4$ and $k \in \{0, 1, 2\}$
     ([`pg_three_mul_add_two_sub`](Papers/arxiv_2302_08391/Genus.lean),
     [`pg_three_mul_add_two_sub_eq_partCount`](Papers/arxiv_2302_08391/Genus.lean)).

2. **Small-$n$ thresholds in the fixed-difference Frobenius formulas (Section 4, Theorem 7, lines 451–460 of `main.tex`)**
   - **Compiled claim**: All five identities hold for $n > 2$ (`3 ≤ n`).
   - **Note**: Parts (1)–(2) hold for $n \ge 3$, whereas:
     - Part (3), `PF(2n, 2n - 2) = PF(2n - 1, 2n - 3) = 2n - 7`, fails at $n = 3$ (`0 ≠ -1` in
       $\mathbb{Z}$) and $n = 4$ (`PF(8, 6) = PF(7, 5) = 0 ≠ 1`), and holds for $n \ge 5$.
     - Part (4), `PF(2n, 2n - 3) = 3n - 11`, fails for $n \in \{3, 4, 5, 6\}$ (e.g., at $n = 4$,
       `PF(8, 5) = 0 ≠ 1`), and holds for $n \ge 7$.
     - Part (5), `PF(2n - 1, 2n - 4) = 3n - 17`, fails for $n \in \{3, 4, 5, 6\}$ (e.g., at
       $n = 6$, `PF(11, 8) = 0 ≠ 1`), and holds for $n \ge 7$.
   - **Counterexamples**: [`erratum_pf_sub_two_n4`](Papers/arxiv_2302_08391/Errata.lean),
     [`erratum_pf_sub_three_n4`](Papers/arxiv_2302_08391/Errata.lean), [`erratum_pf_sub_four_n6`](Papers/arxiv_2302_08391/Errata.lean).
   - **Amended statements**: [`pf_two_mul_sub_two`](Papers/arxiv_2302_08391/Frobenius.lean) and
     [`pf_two_mul_sub_one_sub_three`](Papers/arxiv_2302_08391/Frobenius.lean) assume `5 ≤ n`;
     [`pf_two_mul_sub_three`](Papers/arxiv_2302_08391/Frobenius.lean) and [`pf_two_mul_sub_four`](Papers/arxiv_2302_08391/Frobenius.lean) assume
     `7 ≤ n`.

3. **Small-$n$ threshold in the `PM(2n - 3, n - 3)` formula (Section 5, Theorem 10, line 625 of `main.tex`)**
   - **Compiled claim**: For $n \ge 5$, `PM(2n - 3, n - 3) = a(n + 1) - 5`.
   - **Note**: The identity fails at $n = 5$ (`PM(7, 2) = 0`, whereas `a(6) = 3` gives
     `(a(6) : ℤ) - 5 = -2`) and at $n = 6$ (`PM(9, 3) = 1` via `(3, 2, 2, 1, 1)`, whereas
     `a(7) = 3` gives `a(7) - 5 = 0` in $\mathbb{N}$ and `-2` in $\mathbb{Z}$), because the
     exceptional lists in the proof table of Theorem 10 require $n \ge 7$ to produce five distinct
     partitions inside `A(n + 1)`.
   - **Counterexamples**: [`erratum_pm_sub_three_n5`](Papers/arxiv_2302_08391/Errata.lean),
     [`erratum_pm_sub_three_n6`](Papers/arxiv_2302_08391/Errata.lean).
   - **Formalized statement**: [`pm_two_mul_sub_three`](Papers/arxiv_2302_08391/MultiplicityAlmostHalf.lean) holds for
     `7 ≤ n`.

4. **Lower bound on $n$ in the multiplicity injection (Section 5, Lemma 11, lines 672–679 of `main.tex`)**
   - **Compiled claim**: For positive integers $j$ and $n$ with $n \le 3j$, the map
     `\mu ↦ {\mu_1 + 1, \mu_2, \dots, \mu_k, 1^j}` is a bijection from `PM(n, j)` onto
     `PM_dist(n + 2, j + 1)`.
   - **Note**: The lower bound `j + 1 ≤ n` is omitted. On the diagonal $n = j \ge 1$,
     `PM(j, j) = 0` whereas `(2, 1^j)` gives `PM_dist(j + 2, j + 1) = 1`; and at
     $n = j - 1$ for $j \ge 2$, `(1^{j-1})` gives `PM(j - 1, j) = 1` whereas
     `PM_dist(j + 1, j + 1) = 0`.
   - **Counterexamples**: [`erratum_mult_injection_diag`](Papers/arxiv_2302_08391/Errata.lean),
     [`erratum_mult_injection_sub_one`](Papers/arxiv_2302_08391/Errata.lean).
   - **Amended statements**: [`pm_equiv_pmDist`](Papers/arxiv_2302_08391/MultiplicityCore.lean) and
     [`pm_eq_pmDist`](Papers/arxiv_2302_08391/MultiplicityCore.lean) hold for `0 < j`, `j + 1 ≤ n`, and `n ≤ 3 * j`.

## Source & Attribution

- **Title**: *On integer partitions corresponding to numerical semigroups*
- **Author(s)**: Hannah E. Burson, Hayan Nam, Simone Sisneros-Thiry
- **Copyright**: Copyright © 2023 Hannah E. Burson, Hayan Nam, Simone Sisneros-Thiry (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.08391 (`arXiv:2302.08391v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary structural facts, theorems, propositions,
lemmas, corollaries, and quantitative remarks in Sections 2–5 of `arXiv:2302.08391v1`
(`main.tex`), proved entirely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s. Four compiled-source statement
discrepancies are formalized with their amended hypotheses/constants and explicit Lean
counterexamples (see `## Formalization Notes` and [Errata.lean](Papers/arxiv_2302_08391/Errata.lean)).

Numerical sets, integer partitions, Young diagrams, hook lengths, and numerical semigroups are
represented using canonical types (`Nat.Partition`, `YoungDiagram`, `YoungDiagram.betaSet`,
`YoungDiagram.hookLength`, `AddSubmonoid ℕ`, `AddSubmonoid.IsNumericalSemigroup`). All
paper-specific definitions, lemmas, and theorems live inside `namespace Papers.arxiv_2302_08391`.

## Section-to-Module Mapping

| Source section | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 2 (Preliminaries & Keith–Nath bijection) | [`Defs.lean`](Papers/arxiv_2302_08391/Defs.lean) | `IsNumericalSet`, `numSet`, `keithNathEquiv`, `IsNumSemigroupPartition`, `numSemigroup`, `genus`, `mult`, `frob`, `frobInt`, `one_mem_parts_of_isNumSemigroupPartition`, `isNumSemigroupPartition_of_frob_lt_two_mul_mult`, `rowLen_sub_succ_lt_mult`, `PG`, `PF`, `PM`, `partCount`, `pBar`, `bCount`, `aCount`, `aBarCount`, `partGeLargestCount`, `PMDist` |
| Section 3 (Genus) | [`Genus.lean`](Papers/arxiv_2302_08391/Genus.lean) | `pg_eq_partCount`, `pg_three_mul_sub_one`, `pg_three_mul_sub_two`, `pg_three_mul_sub_three`, `bCount_eq_partCount_sub_four`, `pg_three_mul_add_two_sub`, `pg_three_mul_add_two_sub_eq_partCount`, `pg_recurrence_add`, `pg_recurrence` |
| Section 4 (Frobenius number) | [`Frobenius.lean`](Papers/arxiv_2302_08391/Frobenius.lean) | `pf_self_eq`, `pf_two_mul_sub_one`, `pf_two_mul_add_one`, `pf_two_mul_sub_two`, `pf_two_mul_sub_one_sub_three`, `pf_two_mul_sub_three`, `pf_two_mul_sub_four`, `pf_le_bound`, `pf_le_mul`, `pf_lt_of_pos`, `pf_eq_add_partCount`, `pf_recurrence` |
| Section 5 (Multiplicity, core) | [`MultiplicityCore.lean`](Papers/arxiv_2302_08391/MultiplicityCore.lean) | `pm_le_pBar`, `pm_eq_pBar`, `pm_equiv_pmDist`, `pm_eq_pmDist` |
| Section 5 (Multiplicity, near-half & recurrence) | [`MultiplicityAlmostHalf.lean`](Papers/arxiv_2302_08391/MultiplicityAlmostHalf.lean) | `pm_two_mul`, `pm_two_mul_sub_one`, `pm_two_mul_sub_two`, `pm_two_mul_sub_three`, `pm_recurrence_add`, `pm_recurrence`, `aCount_succ_eq_add`, `aCount_succ_sub_aCount` |
| Section 5 (Multiplicity, boundary recurrences) | [`Multiplicity.lean`](Papers/arxiv_2302_08391/Multiplicity.lean) | `pm_three_mul_add_two_recurrence`, `pm_three_mul_recurrence` (plus re-exports of `MultiplicityCore` and `MultiplicityAlmostHalf`) |
| Source discrepancies | [`Errata.lean`](Papers/arxiv_2302_08391/Errata.lean) | `erratum_genus_boxed_all`, `erratum_genus_boxed_cor_all`, `erratum_pf_sub_two_n4`, `erratum_pf_sub_three_n4`, `erratum_pf_sub_four_n6`, `erratum_pm_sub_three_n5`, `erratum_pm_sub_three_n6`, `erratum_mult_injection_diag`, `erratum_mult_injection_sub_one` |
| Umbrella re-export | [`Papers/arxiv_2302_08391/`](Papers/arxiv_2302_08391/) | Re-exports all paper modules under `Papers.arxiv_2302_08391` |
