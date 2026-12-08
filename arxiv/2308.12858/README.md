# Formalization of `arXiv:2308.12858`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marcos Salvatierra, Juan G. Colonna, Mario Salvatierra Jr., and
Alcides de C. Amorim Neto,
*A note on improving the search of optimal prices in envy-free perfect matchings*
(`arXiv:2308.12858v1`).

All 13 compiled mathematical results in Sections 2 and 3 of `main.tex` (2 lemmas, 4 corollaries,
and 7 theorems) are proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), together with concrete non-degenerate intended-domain witnesses
and a concrete verification of the Section 5 suboptimal-matching divergence remark. Section 4
reports empirical C++ timing experiments and is outside the scope of formalization.

## Source & Attribution

- **Title**: *A note on improving the search of optimal prices in envy-free perfect matchings*
- **Author(s)**: Marcos Salvatierra, Juan G. Colonna, Mario Salvatierra Jr., Alcides de C. Amorim Neto
- **Copyright**: Copyright © 2023 Marcos Salvatierra, Juan G. Colonna, Mario Salvatierra Jr., Alcides de C. Amorim Neto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12858 (`arXiv:2308.12858v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

- `Papers/arxiv_2308_12858/`: root module exporting all formalization submodules.
- `Papers/arxiv_2308_12858/Defs.lean`: unit-demand combinatorial auction valuations and
  perfect-matching allocations bridged to `Cslib.GameTheory.CombinatorialAuction`, envy-free
  perfect matchings and revenue optimality, maximum-weight perfect matchings, permuted valuation
  matrix `V' = Xᵀ * V`, reduced-utility matrix `𝒰 = (v'_{ij} - v'_{jj})`, and iterative utility
  sequences `y_j^{(t)}`.
- `Papers/arxiv_2308_12858/Foundation.lean`: Section 2 (Mathematical foundation) — First Social
  Welfare Theorem (via `Cslib.GameTheory.CombinatorialAuction.IsWalrasianEquilibrium.welfare_le`),
  invariance of envy-free prices across maximum-weight perfect matchings, and all 8 claims from
  Lemma 2.1 through Theorem 2.8.
- `Papers/arxiv_2308_12858/Algorithm.lean`: Section 3 (Method for finding the envy-free prices) —
  instrumented `PricesEFPM` procedure in `Cslib.Algorithms.Lean.TimeM ℕ`, Theorems 3.1–3.5
  (invariant, termination, utility correctness, price/revenue optimality, and `O(n³)` time
  complexity), concrete `3 × 3` worst-case witness (`witnessV₃`, `witnessσ₃`), and `2 × 2`
  suboptimal-matching divergence witness (`suboptimalV₂`).

## Source-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2308_12858`.

| Paper item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Section 2, First Social Welfare Theorem (`L134`) | `IsEnvyFreePerfectMatching.isMaxWeightMatching`, `IsEnvyFreePerfectMatching.transfer_of_isMaxWeightMatching` |
| Lemma 2.1 (`L135–140`) | `lemma_max_diag` |
| Corollary 2.2 (`L148–151`) | `corollary_max_du` |
| Lemma 2.3, Eq. (1) (`L161–167`) | `lemma_utilities_of_feasible`, `lemma_utilities` |
| Theorem 2.4, Eqs. (2)–(3) (`L182–184`) | `theorem_converge`, `theorem_converge_tendsto` |
| Corollary 2.5 (`L202–207`) | `corollary_j0` |
| Corollary 2.6 (`L212–214`) | `corollary_max_local`, `corollary_max_local_card`, `corollary_max_local_equiv`, `corollary_max_local_strict` |
| Corollary 2.7 (`L220–222`) | `corollary_minimal` |
| Theorem 2.8, Eq. (4) (`L248–254`) | `theorem_max_prices` |
| Theorem 3.1 (invariant), Eq. (5) (`L296–301`) | `theorem_invariant` |
| Theorem 3.2 (termination) (`L317–318`) | `theorem_termination` |
| Theorem 3.3 (correctness for utilities), Eq. (6) (`L327–333`) | `theorem_correctness_utilities` |
| Theorem 3.4 (correctness for prices) (`L342–344`) | `theorem_correctness_prices` |
| Theorem 3.5 (time complexity) (`L350–352`) | `pricesEFPM_time_eq`, `pricesEFPM_time_le`, `theorem_time_complexity`, `theorem_worstCase_time_complexity` |
| Section 5, suboptimal-matching divergence remark (`L428`) | `suboptimal_not_isMaxWeightMatching`, `suboptimal_utilitySeq_eq`, `suboptimal_diverges` |

## Upstream Library Reuse

- `Cslib.Algorithms.Lean.TimeM` (`Cslib.Algorithms.Lean.TimeM`, `TimeM.tick`): elementary
  operation-count instrumentation for `PricesEFPM`.
- `CslibFrontier.GameTheory.Mechanism.CombinatorialAuction.Walrasian`
  (`Cslib.GameTheory.CombinatorialAuction.Allocation`, `welfare`, `IsDemand`,
  `IsWalrasianEquilibrium`, `IsWalrasianEquilibrium.welfare_le`): combinatorial-auction carrier
  and First Welfare Theorem.
- `Mathlib.Data.Matrix.PEquiv` (`PEquiv.toMatrix` for permutation matrices),
  `Mathlib.LinearAlgebra.Matrix.Trace` (`Matrix.trace`), and `Mathlib.Analysis.Asymptotics.Defs`
  (`Asymptotics.IsBigO`).

## Scope & Modeling Notes

- **Perfect-matching scope for revenue optimality:** Following Section 1 (`main.tex:79,107`),
  envy-free allocations in the envy-free perfect matching problem assign exactly one item to each
  of the `n` consumers (`permAllocation σ`), while demand optimality (`IsDemand`) still checks
  every bundle `S ⊆ I` including `∅` and multi-item bundles. Theorems 2.8 and 3.4 establish not
  only total-revenue optimality over all envy-free perfect-matching price vectors, but pointwise
  maximality `q_j ≤ p_j` for every item `j`.
- **Stronger optimal substructure in Corollary 2.6:** In addition to the literal statement
  `corollary_max_local`, we formalize the stronger properties stated in Section 1.2
  (`main.tex:122`): by step `t < n`, at least `t + 1` distinct consumers have reached their
  maximum utility (`corollary_max_local_card`, `corollary_max_local_equiv`), and at every
  pre-convergence step some consumer achieves its maximum utility for the first time
  (`corollary_max_local_strict`).
- **Fuel-independent termination of `PricesEFPM`:** The Step 4 while loop is implemented as
  `whileLoopFuel` in `Cslib.Algorithms.Lean.TimeM ℕ`; `theorem_termination` proves that for any
  maximum-weight perfect matching and *every* `fuel ≥ n - 1`, the loop exits strictly via its
  stopping condition in `stoppingStep U - 1 ≤ n - 1` iterations without exhausting fuel.
- **Empirical section:** Section 4 (Computational experiments, Table 1) presents empirical C++
  benchmark timings comparing `PricesEFPM` against Bellman–Ford and contains no mathematical
  theorems to formalize.
