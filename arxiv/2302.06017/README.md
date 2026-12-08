# On the $q$-Binomial Identities Involving the Legendre Symbol Modulo $3$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alexander Berkovich, *"On the $q$-binomial identities involving the Legendre symbol modulo $3$"* (`arXiv:2302.06017`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Statement discrepancy noted during formalization of Alexander Berkovich, *"On the $q$-binomial identities involving the Legendre symbol modulo $3$"*, `arXiv:2302.06017` (*Discrete Mathematics*, 2024, DOI: `10.1016/j.disc.2023.113824`):

1. **Boundary condition $(m, n) = (0, 0)$ in the $q$-binomial Pascal recurrence (`main.tex`, lines 95–99, , `arXiv:2302.06017`)**:
   - **Compiled source statement**: After defining the integer-indexed $q$-binomial coefficient $\binom{m+n}{m}_q$ for $m, n \ge 0$ (and $0$ otherwise), equation  states without excluding $(m, n) = (0, 0)$:
     $$\binom{m+n}{m}_q = \binom{m+n-1}{m}_q + q^n \binom{m+n-1}{m-1}_q.$$
   - **Note**: Under the paper's convention that $\binom{N}{k}_q = 0$ whenever $N - k < 0$ or $k < 0$, evaluating at $m = 0$ and $n = 0$ yields $\binom{0}{0}_q = 1$ on the left-hand side, whereas both terms $\binom{-1}{0}_q$ and $\binom{-1}{-1}_q$ on the right-hand side have negative upper index $-1$ and therefore evaluate to $0$, giving $1 = 0 + q^0 \cdot 0 = 0$. (In the cited reference Gasper and Rahman, *Basic Hypergeometric Series*, Appendix I.45, $\binom{n}{k}_q$ is defined via $(q^{n-k+1}; q)_k / (q; q)_k$, under which $\binom{-1}{0}_q = 1$; under the symmetric non-negative $(m, n)$ convention in `main.tex` lines 91–95, $\binom{-1}{0}_q = 0$.)
   - **Counterexample and formalization**:
     - Counterexample at $(m, n) = (0, 0)$ and $q = 1$: `Papers.arxiv_2302_06017.binomial_recurrence_counterexample_zero` in `Papers/arxiv_2302_06017/Capparelli.lean`.
     - Sharp amended identity for $m \ge 0$, $n \ge 0$, and $0 < m + n$: `Papers.arxiv_2302_06017.binomial_recurrence_repaired` in `Papers/arxiv_2302_06017/Capparelli.lean`. All downstream uses in Section 2 (`main.tex` lines 396–404, proved in `Papers.arxiv_2302_06017.theorem_1_10`) apply the recurrence with upper index $2L + 1 \ge 1$, where $0 < m + n$ holds automatically.

## Source & Attribution

- **Title**: *On the q-binomial identities involving the Legendre symbol modulo 3*
- **Author(s)**: Alexander Berkovich
- **Copyright**: Copyright © 2024 Alexander Berkovich (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06017 (`arXiv:2302.06017v1`); DOI: https://doi.org/10.1016/j.disc.2023.113824; Discrete Mathematics (Rank #107)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, recurrence, asymptotic limit, finite $q$-binomial seed identity, $v$-fold iterated $q$-hypergeometric hierarchy, $L \to \infty$ infinite-product evaluation, $v = 1$ specialization, and Section 3 identity in `arXiv:2302.06017` is formalized inside `namespace Papers.arxiv_2302_06017` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero open-conjecture hypotheses.

All statements are expressed on canonical shared carriers:
- Finite and infinite $q$-Pochhammer symbols `TauCeti.qPochhammer`, `TauCeti.qPochhammerInf`, and totalized reciprocal factorials `QSeries.A2Bailey.invQPoch`.
- Non-negative and integer-indexed $q$-binomial coefficients `QAnalogue.qBinom` and `QAnalogue.zBinom`.
- Watson's quintuple product `QCalculus.quintupleProduct` and the Legendre symbol `legendreSym 3`.
- Bilateral Bailey pairs `QCalculus.IsBilateralBaileyPair` and multisum tail sums `QCalculus.partialTailSum` over `QCalculus.simplexFinset`.

See `## Formalization Notes` for the $(m, n) = (0, 0)$ boundary condition in the $q$-binomial Pascal recurrence  (`binomial_recurrence_counterexample_zero` and `binomial_recurrence_repaired`).

## Section-to-Module Mapping

| Source section (`main.tex`) | Module | Formalized declarations (`namespace Papers.arxiv_2302_06017`) |
|:--- |:--- |:--- |
| Section 1 (`L82–204`): $q$-binomial recurrence, limits, Berkovich–Uncu / Capparelli identities, Jacobi triple product, quintuple product, Eisenstein's formula, bilateral Bailey lemma | `Papers/arxiv_2302_06017/Capparelli.lean` | `binomial_recurrence_counterexample_zero`, `binomial_recurrence_repaired`, `qBinom_tendsto_inv_qPochhammer`, `zBinom_central_tendsto_inv_qPochhammerInf`, `berkovich_uncu_capparelli_finite`, `quintupleProduct_capid_eq`, `capparelli_analytic_identity`, `quintuple_product_identity`, `polynomial_jacobi_triple_product`, `finite_q_binomial_sq`, `jacobi_triple_product_sq`, `eisenstein_odd_prime_formula`, `eisenstein_mod_three_formula`, `special_bailey_lemma` |
| Section 2 (`L205–460`): Six finite $q$-binomial seed identities involving $\left(\frac{\cdot}{3}\right)$ plus the McLaughlin–Sills polynomial seed | `Papers/arxiv_2302_06017/SeedIdentities.lean` | `theorem_1_5_sq`, `theorem_1_5`, `theorem_1_7`, `theorem_1_8`, `theorem_1_9`, `theorem_1_10`, `theorem_1_11`, `mclaughlin_sills_seed` |
| Section 2 (`L231–307`): Untwisted $v$-fold $q$-hypergeometric hierarchies, infinite-product limits, McLaughlin–Sills hierarchy, and $v = 1$ coincidence | `Papers/arxiv_2302_06017/UntwistedHierarchies.lean` | `untwisted_first_hierarchy_step`, `untwisted_first_hierarchy_finite`, `untwisted_first_hierarchy_series`, `untwisted_second_hierarchy_finite`, `untwisted_second_hierarchy_series`, `mclaughlin_sills_hierarchy`, `untwisted_coincidence_v_one` |
| Section 2 (`L331–480`): Squared-base ($\tilde{q} = q^2$) $v$-fold hierarchies, quintuple-product limits, and $v = 1$ specializations of McLaughlin–Sills, Ramanujan–Andrews–Berndt, and Slater (124), (125) | `Papers/arxiv_2302_06017/SquaredHierarchies.lean` | `squared_hierarchy_one_finite`, `squared_hierarchy_one_series`, `mclaughlin_sills_ms2_v_one`, `squared_hierarchy_two_finite`, `squared_hierarchy_two_series`, `ramanujan_andrews_berndt_v_one`, `squared_hierarchy_three_finite`, `squared_hierarchy_three_series`, `slater_124_v_one`, `squared_hierarchy_four_finite`, `squared_hierarchy_four_series`, `slater_125_v_one` |
| Section 3 (`L482–529`): Additional polynomial $q$-binomial identities, modulo-$3$ cycle vanishing, single-step Bailey $q$-series evaluations, and intended-domain non-vacuity witness | `Papers/arxiv_2302_06017/AdditionalIdentities.lean` | `poly_identity_y`, `series_identity_y`, `poly_identity_z`, `series_identity_z`, `legendreSym_three_cycle_vanishing`, `poly_identity_xy`, `series_identity_w`, `section_three_nonvacuity_witness` |
| Top-level paper export | `Papers/arxiv_2302_06017/` | Re-exports all five modules in `Papers.arxiv_2302_06017` |
