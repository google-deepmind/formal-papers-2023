# Intervals and Outer Measure on $\mathbb{R}$ (`arXiv:2312.12440v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ross Ure Anderson, *Intervals and Outer Measure on $\mathbb{R}$* (`arXiv:2312.12440v1`).

## Formalization Notes

1. **Uniform boundedness hypothesis in Appendix A, Theorem A.1.1 (`IntervalsAndOuterMeasureOnRAppendices.tex:37-45`)**:
   - **Compiled statement**: Theorem A.1.1 states that if $\delta > 0$ and $(E_n)_{n \ge 1}$ is a sequence of subsets of $\mathbb{R}$ such that each $E_n$ contains finitely many non-overlapping closed intervals of total length at least $\delta$, then there exists a point $x \in \mathbb{R}$ belonging to infinitely many $E_n$.
   - **Note**: Without requiring the sequence $(E_n)$ to lie inside a common bounded interval $[a_0, b_0]$ (as in Section 2.9 Example 3, where $E_n \subseteq [0, 1]$, and in Bartle §22.14), the conclusion fails for $E_n = [n, n + 1] \subseteq \mathbb{R}$ with $\delta = 1$: each $E_n$ is a closed interval of length $1 \ge \delta$, yet $\bigcap_{n=1}^\infty \bigcup_{m=n}^\infty [m, m + 1] = \emptyset$. In the proof (`IntervalsAndOuterMeasureOnRAppendices.tex:44`), continuity from above $|F| = \lim_{n \to \infty} |\bigcup_{m=n}^\infty F_m|$ is applied to $T_n = \bigcup_{m=n}^\infty F_m$, which requires $|T_1| < \infty$.
   - **Lean formalization**:
     - Counterexample: `Papers.arxiv_2312_12440.unbounded_intervals_problem_counterexample` in [`RiemannConvergence.lean`](Papers/arxiv_2312_12440/RiemannConvergence.lean) proves both the interval-length hypothesis and $\forall x \in \mathbb{R}, \neg \exists^\infty n, x \in [n, n + 1]$.
     - Amended theorem: `Papers.arxiv_2312_12440.exists_mem_frequently_of_finite_closed_intervals` in [`RiemannConvergence.lean`](Papers/arxiv_2312_12440/RiemannConvergence.lean) assumes $E_n \subseteq [a_0, b_0]$ for a common bounded interval $[a_0, b_0]$ (with `exists_mem_Icc_zero_one_frequently_of_finite_closed_intervals` recording the $[0, 1]$ specialization of Section 2.9 Example 3).

## Source & Attribution

- **Title**: *Intervals and Outer Measure on $\mathbb{R}$*
- **Author(s)**: Ross Ure Anderson
- **Copyright**: Copyright © 2023 Ross Ure Anderson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.12440 (`arXiv:2312.12440v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, theorems, examples, and appendix results in `arXiv:2312.12440v1` are formalized inside `namespace Papers.arxiv_2312_12440` and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- Intervals in $\mathbb{R}$ are represented using Mathlib's `Set.OrdConnected` predicate, and interval length $l(I) \in [0, \infty]$ is defined via extended metric diameter `Metric.ediam`.
- Outer measure on $\mathbb{R}$ is constructed as `MeasureTheory.OuterMeasure.ofFunction` over countable open interval covers (`realOuterMeasure`) and proved to agree with Lebesgue outer measure `MeasureTheory.volume.toOuterMeasure`.
- One statement discrepancy in Appendix A (Theorem A.1.1, where the sets $E_n$ must lie inside a common bounded interval $[a_0, b_0]$) is documented with a compiling counterexample and amended theorem in `## Formalization Notes`.

## Module Map

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2312_12440/`](Papers/arxiv_2312_12440/) | Umbrella | Re-exports all modules in `Papers.arxiv_2312_12440` |
| [`IntervalLength.lean`](Papers/arxiv_2312_12440/IntervalLength.lean) | Section 2 (Def. 2.1 – Thm. 2.8, Corollary) | `intervalLength`, `systemOfIntervals`, `ordConnected_eq_interval_cases`, `intervalLength_sum_le`, `intervalLength_tsum_le`, `ordConnected_sdiff_two_intervals`, `ordConnected_sdiff_finset_intervals`, `countable_union_intervals_eq_disjoint`, `finite_union_intervals_eq_disjoint`, `mem_systemOfIntervals_iff_disjoint`, `intervalLength_sum_eq_of_iUnion_eq`, `intervalLength_le_sum_of_subset_iUnion` |
| [`OuterMeasure.lean`](Papers/arxiv_2312_12440/OuterMeasure.lean) | Section 3 (Def. 3.1 – Thm. 3.6) | `realOuterMeasure`, `realOuterMeasure_apply`, `realOuterMeasure_mono`, `realOuterMeasure_iUnion_le`, `realOuterMeasure_singleton`, `realOuterMeasure_insert`, `realOuterMeasure_diff_singleton`, `realOuterMeasure_eq_intervalLength_of_bdd`, `realOuterMeasure_union_of_sSup_lt_sInf` |
| [`OuterMeasureAdditivity.lean`](Papers/arxiv_2312_12440/OuterMeasureAdditivity.lean) | Section 3 (Thms. 3.7 – 3.11) & Section 2.9 (Examples 1 & 2) | `realOuterMeasure_biUnion_finset_eq_of_bdd`, `realOuterMeasure_iUnion_eq_of_bdd`, `realOuterMeasure_eq_top_of_not_bdd`, `realOuterMeasure_eq_intervalLength`, `realOuterMeasure_iUnion_eq_of_ordConnected`, `realOuterMeasure_iUnion_eq_of_mem_systemOfIntervals`, `realOuterMeasure_apply_eq_volume`, `intervalLength_tsum_eq_of_iUnion_eq`, `iUnion_ssubset_Icc_zero_one_of_tsum_lt_one` |
| [`BorelAndCantor.lean`](Papers/arxiv_2312_12440/BorelAndCantor.lean) | Section 3.12 & Appendix B | `borel_eq_generateFrom_systemOfIntervals`, `borel_eq_generateFrom_ordConnected`, `borel_eq_generateFrom_open_intervals`, `borel_eq_generateFrom_closed_intervals`, `measurableSet_caratheodory_realOuterMeasure`, `realOuterMeasure_toMeasure_eq_volume`, `realOuterMeasure_iUnion_eq_of_measurableSet`, `realOuterMeasure_iInter_of_antitone`, `sdiff_ordConnected_mem_systemOfIntervals`, `realOuterMeasure_cantorSet`, `cantorSet_notMem_systemOfIntervals`, `systemOfIntervals_not_compl_closed` |
| [`RiemannConvergence.lean`](Papers/arxiv_2312_12440/RiemannConvergence.lean) | Section 2.9 (Example 3) & Appendix A (Thms. A.1.1 – A.3) | `exists_mem_frequently_of_finite_closed_intervals`, `exists_mem_Icc_zero_one_frequently_of_finite_closed_intervals`, `unbounded_intervals_problem_counterexample`, `exists_closed_intervals_subset_preimage_ge`, `riemann_bounded_convergence`, `riemann_monotone_convergence_of_monotone`, `riemann_monotone_convergence_of_antitone`, `riemann_dominated_convergence_Ici`, `riemann_dominated_convergence_Iic`, `riemann_dominated_convergence_univ` |
