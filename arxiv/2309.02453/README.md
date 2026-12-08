# Designing Facilities to Improve Flexibility: Zone-based Dynamic Facility Layout with Embedded Input/Output Points

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, structural properties, and variable neighborhood search matheuristic (`MIP-VNS`) from Sadan Kulturel-Konak and Abdullah Konak, *"Designing Facilities to Improve Flexibility: Zone-based Dynamic Facility Layout with Embedded Input/Output Points"* (`arXiv:2309.02453`).

All definitions, theorems, and counterexamples are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s, no custom axioms, and no external theorem pillars.

## Formalization Notes

The items below record statement discrepancies and notation clarifications identified while formalizing the compiled source `27_Kulturel-Konak.tex` (`arXiv:2309.02453`).

### Statement Discrepancies in Algorithm 2

1. **Best-solution update `S* ← S_U` written as `S ← S_U` (`27_Kulturel-Konak.tex`, Algorithm 2, lines 237–240)**
   - **Compiled source**: In Algorithm 2 (`Finding`), inside the inner `while` loop, the test for updating the global incumbent reads:
     ```
     if TC(S_U) < TC(S*) then
         S ← S_U
         noupdate ← 0
     ```
     followed immediately by `if TC(S_U) < TC(S) then S ← S_U`, and at the end of the `for` loop (lines 246–249) by `if noupdate > 0 then K ← mod(K + 1, 4) + 1; S ← S*`.
   - **Note**: Because the first `if` branch overwrites `S` rather than `S*`, `S*` is never updated after initialization (`S* ← S` in line 215). Consequently, `S*` remains permanently equal to the initial Phase I solution, and whenever an outer iteration finishes with `noupdate > 0`, `S ← S*` resets the search trajectory back to that initial solution, discarding all earlier improvements.
   - **Counterexample (`Papers.arxiv_2309_02453.Matheuristic`)**:
     - `literalInnerUpdate_best_unchanged` proves `(literalInnerUpdate inst st cand).best = st.best` unconditionally for every instance, state, and candidate.
     - `exists_literal_best_suboptimal` constructs an explicit 2-period, 2-zone, 3-department state on `witnessInstance` starting from `st₀.best = st₀.cur = suboptimalWitnessSol` (feasible exact-area layout with total cost `460`) and taking the improving `U₁(0, 0)` candidate `witnessSolution` (feasible exact-area layout with total cost `442 < 460`). Under `literalInnerUpdate`, `stLit.best` remains `suboptimalWitnessSol` (`460 > 442`) and `literalOuterEndUpdate` resets `cur` back to `suboptimalWitnessSol`, whereas the repaired `innerUpdate` updates `best` to `witnessSolution` (`442`).
   - **Intended formulation**: The first branch updates the global best solution via `S* ← S_U` (`innerUpdate` in `Papers/arxiv_2309_02453/Matheuristic.lean`).

2. **Neighborhood index update `K ← mod(K + 1, 4) + 1` skips neighborhoods `U₂` and `U₄` (`27_Kulturel-Konak.tex`, Algorithm 2, lines 214, 246–249)**
   - **Compiled source**: Algorithm 2 initializes `K ← 1` (line 214) and updates `K ← mod(K + 1, 4) + 1` whenever `noupdate > 0` (line 247).
   - **Note**: Evaluating `k ↦ (k + 1) mod 4 + 1` on `1` yields `(1 + 1) mod 4 + 1 = 3`, and evaluating on `3` yields `(3 + 1) mod 4 + 1 = 1`. Thus `K` oscillates strictly between `1` and `3` and never visits `K = 2` (`U₂`) or `K = 4` (`U₄`), contrary to the prose in Section 4 (line 192) stating that when `TC` does not improve in `U_k`, `MIP-VNS` moves to `U_{k+1}`.
   - **Counterexample (`Papers.arxiv_2309_02453.Matheuristic`)**:
     - `literalNextNeighborhood_orbit_mem` proves `∀ n : ℕ, literalNextNeighborhood^[n] 1 = 1 ∨ literalNextNeighborhood^[n] 1 = 3`.
     - `literalNextNeighborhood_never_visits_two_or_four` proves `∀ n : ℕ, literalNextNeighborhood^[n] 1 ≠ 2 ∧ literalNextNeighborhood^[n] 1 ≠ 4`.
     - `exists_literal_best_suboptimal` checks directly that `literalOuterEndUpdate` from `nbhd = 1` jumps directly to `nbhd = 3`.
   - **Intended formulation**: Cyclic advancement across `{1, 2, 3, 4}` uses `K ← (K mod 4) + 1` (`nextNeighborhood` in `Papers/arxiv_2309_02453/Matheuristic.lean`), yielding `1 → 2 → 3 → 4 → 1` (`nextNeighborhood_cycle`).

### Formalization Notes (Notation & Model Conventions)

- **Neighborhood `U₃` exclusion condition (`27_Kulturel-Konak.tex`, Eq. (35) / line 202)**: The set definition of `U₃` writes `\forall j \neq i', k, r` while listing both `z_{i'jt'}^r, z_{ji't'}^r` and `z_{i''jt'}^r, z_{ji''t'}^r` (omitting `j \neq i''`, which allows self-index `z_{i''i''t'}^r` in the relaxed index set). Our definition `neighborhoodU3` follows the literal source predicate `j ≠ i'` (since self-precedence `z_{i''i''t'}^r` appears in no model constraint, this coincides in feasible sets with `j ≠ i' ∧ j ≠ i''`; meanwhile `U₄` explicitly requires `j ≠ i' ∧ j ≠ i''`, proved in `prec_mutual_not_mem_neighborhoodU4`).
- **Four-zone spine layout example (`27_Kulturel-Konak.tex`, Section 5, line 279)**: The prose for DFLP 12-3b partially fixes `γ_{12}^x = 1`, `γ_{43}^x = 1`, `γ_{14}^y = 1`, and writes `γ_{23}^x = 1` (rather than `γ_{23}^y = 1`) for the spine layout with two upper zones `{1, 2}` above two lower zones `{4, 3}`; our general partial zone-precedence fixing theorem `partialZoneFixing_spine_separation` formalizes the exact vertical spine separation (`γ_{14}^y = 1`, `γ_{23}^y = 1` in 0-based `Fin 4` indexing).
- **Nomenclature notation & standard minor indices (`27_Kulturel-Konak.tex`, lines 96, 104–105, 117–153)**: Routine typographical variations—such as omitting subscript `t` in nomenclature descriptions of `γ_{kht}^r`, writing `q_{it}^r` for `q_{kt}^r`, indexing periods starting at `1` (`t > 1` represented in 0-based `Fin T` by `0 < t.val`), and duplicating `\label{eq:model}` across Eqs. (29)–(31) (lines 150–152)—are normalized directly into canonical `Fin T` / `Fin K` / `Fin D` model fields in `Papers/arxiv_2309_02453/Model.lean`.

## Source & Attribution

- **Title**: *Designing Facilities to Improve Flexibility: Zone-based Dynamic Facility Layout with Embedded Input/Output Points*
- **Author(s)**: Sadan Kulturel-Konak, Abdullah Konak
- **Copyright**: Copyright © 2023 Sadan Kulturel-Konak, Abdullah Konak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02453 (`arXiv:2309.02453v1`); 16th International Material Handling Research Colloquium, Dresden, Saxony, Germany, June 20-23, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical content in `27_Kulturel-Konak.tex` (`arXiv:2309.02453`):

- **Section 3 (`Modelling Approach`, Figure 2, Eqs. 1–32)**: Complete mixed-integer programming (MIP) formulation of Problem `ZDFLP` over arbitrary planning horizons $T$, zone counts $K$, department counts $D$, and tangential cut counts $\Delta$, together with:
  - Equivalence between zone non-overlap constraints (`ZoneNonOverlap`) and axis-parallel rectangle packings inside $[0, L^x] \times [0, L^y]$, plus total zone-area capacity bounds.
  - Unique department-to-zone assignment, intra- and inter-zone non-overlap separation, full department rectangle packing inside $[0, L^x] \times [0, L^y]$, and exact/outer-approximated total department area bounds.
  - Embedded input/output (I/O) point containment in department boxes, centerline exactness ($g_{it}^x = c_{it}^x$ in $x$-oriented zones, $g_{it}^y = c_{it}^y$ in $y$-oriented zones), and explicit verification of the paper's interior-I/O observation (`witness_ioCoord_strict_interior`).
  - Exactness and sufficiency thresholds for the Big-$M$ relocation tracking inequalities and department containment constraints.
  - Exact nonlinear hyperbolic-area feasibility implies Sherali–Fraticelli–Meller polyhedral outer approximation, quantitative error guarantees on geometric and uniform support grids, objective nonnegativity, and rectilinear I/O and displacement lower bounds.
  - A concrete multi-period, multi-zone non-vacuity witness (`witnessInstance`, `witnessSolution`) satisfying every well-formedness, Big-$M$ sufficiency, and exact hyperbolic-area feasibility condition with strictly positive total cost.
- **Section 4 (`Solution Methodology`, Algorithms 1–2, neighborhoods $U_1$–$U_4$)**:
  - Formal definition of the relaxable variable space (`RelaxableVar`), reduced subproblem feasibility `ZDFLP(U)` (`ReducedFeasible`), and optimal subproblem oracle specification (`IsGenerateCandidate`), connected directly to `Optimization.MixedBinaryProgram` fix-and-optimize trajectories.
  - All four neighborhood structures (`neighborhoodU1`–`neighborhoodU4`), inclusion relations between $U_1$, $U_2$, and $U_3$, and mutual-precedence exclusion in $U_4$.
  - Formal state-transition model (`VNSState`, `IsMVNSStep`, `IsMVNSTrajectory`) for the repaired Phase II `MIP-VNS` algorithm, proving feasibility preservation, monotone non-increasing `best` and `cur` total costs, local optimality across all neighborhoods upon no-improvement sweeps, and a finite upper bound on strict improvement steps over `IsPatternOptimal` configurations.
  - Exact counterexamples identifying two literal-pseudocode discrepancies in Algorithm 2 (`## Formalization Notes`).
- **Section 5 (`Computational Experiments`)**:
  - Zone-boundary relayout cost upper bound ($\le 4 B_{kt}$ per zone and transition period) motivating the paper's $B_{kt} / 4$ parameter calibration against band-based benchmarks.
  - Partial zone-precedence fixing theorem for four-zone spine layouts.
  - Note: Empirical CPU runtime comparisons and stochastic solver trajectories reported in Table I (executed via CPLEX) are computational benchmarking experiments rather than mathematical theorems; the structural model, algorithm semantics, and benchmark parameter observations underlying Section 5 are formalized.

## Module Structure

| Module | Contents |
|:--- |:--- |
| [Papers/arxiv_2309_02453/](Papers/arxiv_2309_02453/) | Public umbrella module re-exporting `Model` and `Matheuristic` |
| [Papers/arxiv_2309_02453/Model.lean](Papers/arxiv_2309_02453/Model.lean) | Section 3 `ZDFLP` MIP instance/variables/objective, Eqs. 4–32, packing/area/I/O/Big-$M$ theorems, and multi-period non-vacuity witness |
| [Papers/arxiv_2309_02453/Matheuristic.lean](Papers/arxiv_2309_02453/Matheuristic.lean) | Section 4 `ZDFLP(U)`, `U₁`–`U₄`, `MIP-VNS` state/trajectory theorems, Section 5 structural bounds, and Algorithm 2 discrepancy counterexamples |
| `## Formalization Notes` | Statement discrepancies in Algorithm 2 and formalization notes on neighborhood indices and notation |

Reusable optimization theory supporting Eq. (32) is formalized separately in `PaperLib.Optimization.HyperbolicAreaEnvelope` (hyperbolic area envelopes, rotated/Lorentz second-order cone equivalences, Sherali–Fraticelli–Meller tangent outer approximations, $O(1 / k^2)$ geometric/uniform grid error rates, and strict relaxation-gap theorems), alongside `PaperLib.Geometry.RectanglePacking`, `PaperLib.Optimization.BigM.IntervalIndicator`, and `PaperLib.Optimization.IntegerProgramming.BlockFixing`.
