# Formalization of *Solving Cutting Stock Problems via an Extended Ryan-Foster Branching Scheme and Fast Column Generation*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalized in Lean 4 (`v4.36.0`, `module` system) under `namespace Papers.arxiv_2308_03595`, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Solving Cutting Stock Problems via an Extended Ryan-Foster Branching Scheme and Fast Column Generation*
- **Author(s)**: Renan F. F. da Silva, Rafael C. S. Schouery
- **Copyright**: Copyright © 2025 Renan F. F. da Silva, Rafael C. S. Schouery (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03595 (`arXiv:2308.03595v3`); arXiv math.OC (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All modules compile without `sorry` and depend exclusively on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Canonical optimization carriers from `PaperLib` (`LinearProgramming.StrongDuality`, `IntegerProgramming.ChvatalGomory`, `IntegerProgramming.ReducedCostFixing`, `Scheduling.UniformMachine`, `Scheduling.ParallelBatch`) and `Mathlib` (`SimpleGraph`, `Finset`, `Multiset`) are reused directly.
- Five Case 1 mathematical discrepancies in `article.tex` (missing demands `d_i` in the LM dual objective at line 146; `-16384 ≤ ∑ ρ_T` 64-bit `rc` overflow at line 250; wrong sign `+ ∑ ρ^int b_T` at line 275; linear conflict `a_i + a_j ≤ 1` on grouped items at line 277; `c = 0` DP base case when `u = true` at line 602) are witnessed with counterexamples and faithfully repaired as documented in [Formalization Notes](#formalization-notes).
- Pure empirical solver-timing/benchmark tables (`Table1.tex`–`Table9.tex`) report experimental runs and are not part of the mathematical claims; the mathematical construction of the hard IRUP benchmark in Appendix D (`app::benchmark`) is formalized in `Framework.lean`.

## Module Map

- [`Papers/arxiv_2308_03595/`](Papers/arxiv_2308_03595/) — Umbrella re-export module.
- [`Defs.lean`](Papers/arxiv_2308_03595/Defs.lean) — CSP instances (`CspInstance`), conflict graphs (`ConflictSpec`), valid patterns (`ValidPattern`), Set Covering Formulation (`SCF`), weak Subset-Row Inequalities (`sriTriples`, `sriPatterns`), Master LP (`LM`) weak/strong duality, Rank-1 Chvátal–Gomory closure membership, reduced costs, Ryan–Foster affinity (`affinity`), Vance et al. (1994) binary integrality, and a non-binary fractional counterexample.
- [`ConflictPropagation.lean`](Papers/arxiv_2308_03595/ConflictPropagation.lean) — Swap equivalence (`SolutionEquiv`, `definition::equivalance`), grouped-by-size left/right conflict propagation (`groupedBranchLeft`, `groupedBranchRight`, `definition::scheme`), Claims 1–3, conflict propagation soundness (`conflict_propagation_soundness`, `lemma::propagation`), and a concrete same-size superitem collision witness.
- [`NumericSafetyAndCRG.lean`](Papers/arxiv_2308_03595/NumericSafetyAndCRG.lean) — Scaled integer and diminished duals (`scaledDual`, `diminishedDual`), numerically safe lower bound `zSafe`, 64-bit integer overflow guard (`overflow_guard_pricer`, `overflow_guard_literal_16384_unsound`), KP-T-C pricing equivalence (`kptc_min_eq_min_reducedCost`), KP dynamic programming bound and multiple-pattern enumeration (`alg::enumeration`), SRI clique-cut bound lemma (`lemma:clique`), and root waste optimality (`rule::root`, `lemma:root`).
- [`HeuristicsAndOpt.lean`](Papers/arxiv_2308_03595/HeuristicsAndOpt.lean) — Solution binarization, Rounding and Relax-and-Fix heuristics, Polyhedron Integrality (PI) ratio, Constrained Relax-and-Fix (`(16)` strictly weaker than Local Branching `(15)`), historic branching list updates, Splay completeness (`splayKeep_completeness`) with concrete `Fig1a.tex`/`Fig1b.tex` witnesses, dual inequalities `(17)` counterexample, maximum waste budget, and Minimum Cost Reduction Criterion (`mcrc_eq_zero_of_isScfIntFeasible`).
- [`Ssp.lean`](Papers/arxiv_2308_03595/Ssp.lean) — Skiving Stock Problem: `W_max = 2(W - 1)` reduction, Set Packing Formulation volume bound, and Peeters–Degraeve (2006) greedy packing heuristic.
- [`Ipms.lean`](Papers/arxiv_2308_03595/Ipms.lean) — Identical Parallel Machines Scheduling (`P_m || C_max`): CSP equivalence, volume lower bound, Graham's `(4/3 - 1/(3m))` LPT approximation proof, and two-stage binary search (`alg::binarysearch`).
- [`Ooebpp.lean`](Papers/arxiv_2308_03595/Ooebpp.lean) — Ordered Open-End Bin Packing Problem: arrival-order superitem residual-capacity invariant, Best-Fit Decreasing-Time (`bfdtPack`) heuristic, and last-item hierarchical branching.
- [`Ccbpp.lean`](Papers/arxiv_2308_03595/Ccbpp.lean) — Class-Constrained Bin Packing Problem: repaired `O(n W C)` CCKP dynamic programming recurrence (`cckpDP_correct`), multi-class superitem highest-class lower bound (`cckpDP_multiClass_maxClass_lower_bound`), and `C = 1` aggregated lower bound.
- [`Framework.lean`](Papers/arxiv_2308_03595/Framework.lean) — CSP volume lower bound, CRG optimality certificate, non-binary highest-fractional fallback, `> 640` false-positive bound, heap pricer bound `B`, binary pricing safety, Algorithm 1 (`alg::framework`) global optimality (`framework_optimality`), Appendix D (`app::benchmark`) benchmark generation and multiplicity bounds, and concrete joint non-vacuity witness (`framework_joint_witness`).

## Formalization Notes

Target source: Renan F. F. da Silva and Rafael C. S. Schouery, *"Solving Cutting Stock Problems via an Extended Ryan-Foster Branching Scheme and Fast Column Generation"*, `article.tex` (`arXiv:2308.03595`).

Five Case 1 mathematical discrepancies in the compiled source text were identified, witnessed with genuine-carrier counterexamples, and repaired in the formalization so that every theorem holds faithfully under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), alongside five minor notational/typographical corrections:

### Repaired Formulations (Case 1)

1. **Missing item demands `d_i` in the Dual of LM (`article.tex:146`)**
   - **Compiled source**: The dual objective of `LM` is written as
     `\sum_{i \in \overline{I}} \pi_i + \sum_{T \in \mathcal{T}} \rho_T`, omitting the item demands `d_i`.
   - **Why false as written**: Whenever items are aggregated with `d_i ≥ 2` (or merged across branching), omitting `d_i` breaks both weak and strong duality with the primal Set Covering Formulation (`SCF`) whenever `d_i ≠ 1`.
   - **Counterexample (`Papers.arxiv_2308_03595.lm_dualObj_without_demand_unsound` in `Defs.lean`)**: For a single item with `W = 2`, `w_0 = 1`, `d_0 = 2`, primal minimum is `1` (`λ = 1` on `[2]`), whereas `\pi_0 = 1/2` gives `\sum \pi_i = 1/2 < 1` (and for `W = 1, w_0 = 1, d_0 = 2`, primal minimum is `2` while `\pi_0 = 1` gives `1 < 2`).
   - **Repair**: `lmDualObj` uses `\sum_{i \in I} d_i \pi_i + \sum_{T \in \mathcal{T}} \rho_T`, under which `lm_weak_duality` and `lm_strong_duality` hold in full generality.

2. **Wrong sign on Subset-Row dual terms in KP-T-C (`article.tex:275`)**
   - **Compiled source**: The KP-T-C pricing objective `form::begin-kp` is written as
     `K - \sum_{i \in \overline{I}} \pi_i^{\mathrm{int}} a_i + \sum_{T \in \overline{\mathcal{T}}} \rho_T^{\mathrm{int}} b_T`.
   - **Why false as written**: Because dual variables `\rho_T \le 0` satisfy `\rho_T^{\mathrm{int}} \le 0`, adding `+\rho_T^{\mathrm{int}} b_T` lowers the objective when `|P \cap T| \ge 2` instead of penalizing it by `-\rho_T^{\mathrm{int}} b_T = |\rho_T^{\mathrm{int}}| b_T`, disagreeing with the reduced cost formula `\overline{c}_P(\pi, \rho, K)` from `article.tex:154`.
   - **Counterexample (`Papers.arxiv_2308_03595.kptc_plus_sign_unsound` in `NumericSafetyAndCRG.lean`)**: Explicit dual vector on a distinct-size instance (`w = [1, 2, 3]`) with `\rho_T^{\mathrm{int}} < 0` showing the literal `+` objective is strictly smaller than `reducedCost` on a triggered triple `T`.
   - **Repair**: `kptcObj` uses `K - \sum_i \pi_i^{\mathrm{int}} a_i - \sum_T \rho_T^{\mathrm{int}} b_T`, matching `reducedCost` in `kptc_min_eq_min_reducedCost`.

3. **Linear conflict inequality excludes grouped items (`article.tex:277`)**
   - **Compiled source**: Conflict constraints in KP-T-C are written as `a_i + a_j \le 1` for `(i, j) \in E`.
   - **Why false as written**: For aggregated items with `d_i \ge 2` (`a_i \in \{0, \dots, d_i\}`), a valid pattern packing `a_i \ge 2` copies of item `i` with `a_j = 0` violates `a_i + a_j \le 1`.
   - **Counterexample (`Papers.arxiv_2308_03595.kptc_linear_conflict_excludes_grouped` in `NumericSafetyAndCRG.lean`)**: On a distinct-size instance (`w = [1, 2], d = [2, 1]`), a valid pattern with `a_0 = 2, a_1 = 0` violates `a_0 + a_1 \le 1` while respecting the conflict `{0, 1} \in E`.
   - **Repair**: `IsKptcFeasible` uses the logical mutual-exclusion constraint `a_i = 0 ∨ a_j = 0`, matching `IsValidPattern` and establishing `kptc_min_eq_min_reducedCost`.

4. **Class-Constrained Knapsack DP base case `c = 0` (`article.tex:602`)**
   - **Compiled source**: Equation `ineq::dp_CCBPP` sets `f(i, r, c, u) = 1` whenever `i = 0`, `w = 0`, or `c = 0`.
   - **Why false as written**: When `c = 0` and `u = 1` (`true`), item `i`'s class has already been charged to the class budget `C`, so subsequent items belonging to that *same* already-opened class can still be packed without opening a new class; forcing `f(i, r, 0, true) = 1` discards optimal negative-reduced-cost same-class extensions.
   - **Counterexample (`Papers.arxiv_2308_03595.cckbp_dp_zero_class_unsound` in `Ccbpp.lean`)**: Concrete 2-item, 1-class instance (`C = 1, W = 2, w = [1, 1]`) with a duplicate-free exhaustive item list `L` (`L.Nodup`, `∀ a, a ∈ L`) where the literal `c = 0` base rule returns `2/5` while the repaired `cckpDP` and valid pattern `{0, 1}` achieve reduced cost `-1/5`.
   - **Repair**: `cckpDP` triggers the `c = 0` base return `1` only when `u = false` (closing only new-class transitions when `c = 0`, while permitting same-class continuations when `u = true`), proved exact in `cckpDP_correct`.

5. **64-bit pricer overflow guard lower bound `-16384 ≤ ∑ ρ_T` (`article.tex:250`)**
   - **Compiled source**: For `K = 2^{49}`, `article.tex:250` asserts that `\sum d_i \pi_i^{\mathrm{int}} \le 16383` and `\sum_{T \in \overline{\mathcal{T}}} \rho_T^{\mathrm{int}} \ge -16384` prevent signed 64-bit underflow/overflow in the pricer.
   - **Why false as written**: Even interpreting `16383` and `-16384` on the unscaled sums `\sum d_i \pi_i` and `\sum \rho_T` (consistent with `\lfloor (2^{63}-1)/2^{49} \rfloor = 16383` and `-2^{63}/2^{49} = -16384`), setting `\pi = 0` and `\rho_T = -16384` on one active triple `T` gives `\rho_T^{\mathrm{int}} = -2^{63}` and reduced cost `rc = 2^{49} - 0 - (-2^{63}) = 2^{63} + 2^{49} > 2^{63} - 1`, overflowing signed 64-bit integer `rc`. Additionally, without bounding `|\overline{\mathcal{T}}|`, floor rounding `\lfloor 2^{49} \rho_T \rfloor` can subtract up to `1` per cut.
   - **Counterexample (`Papers.arxiv_2308_03595.overflow_guard_literal_16384_unsound` in `NumericSafetyAndCRG.lean`)**: Distinct-size instance (`W = 3, w = [1, 2, 3], d = [1, 1, 1]`) with `cuts = {univ}`, `\pi = 0`, `\rho = -16384`, and valid pattern `{0, 1}` triggering `univ`, giving `rc = 2^{63} + 2^{49} > 2^{63} - 1`.
   - **Repair**: `overflow_guard_pricer` enforces `\sum d_i \pi_i \le 16383`, `-16382 \le \sum_{T \in \overline{\mathcal{T}}} \rho_T`, and `|\overline{\mathcal{T}}| \le 2^{49}`, proving `pSum`, `rSum`, and `rc` stay in `[-2^{63}, 2^{63} - 1]`.

### Minor Notational Typos Noted

- `article.tex:136`: `\mathcal{P}(T) = \{P \in \mathcal{T} : |P \cap T| \ge 2\}` writes `\mathcal{T}` where `\mathcal{P}` is intended (`sriPatterns` in `Defs.lean`).
- `article.tex:250`: writes `\overline{\pi}_i^{\mathrm{int}}` and `\overline{\rho}_T^{\mathrm{int}}` for the unscaled sums compared against `16383` and `-16384` (`overflow_guard_pricer` in `NumericSafetyAndCRG.lean`).
- `article.tex:360` (`alg::enumeration`): Line 6 checks `rc < 0` on integer-scaled duals whereas numeric safety checks `rc < -K / M` (`line360_emits_non_violated_example` in `NumericSafetyAndCRG.lean`).
- `article.tex:602`: `w = 0` is written for remaining capacity `r = 0` in the `ineq::dp_CCBPP` base case.
- `article.tex:980` (`alg::binarysearch`): `LB + 2^P - 1` uses uppercase `P` for step counter `p` (`ipmsBinarySearch` in `Ipms.lean`).
