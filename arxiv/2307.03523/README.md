# Parallel drone scheduling vehicle routing problems with collective drones (`arXiv:2307.03523`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Roberto Montemanni, Mauro Dell'Amico, and Andrea Corsini, *Parallel drone scheduling vehicle routing problems with collective drones* (`arXiv:2307.03523v1`, `math.OC`, 2023), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Overview and Scope

The paper studies last-mile delivery systems in which one truck (PDSTSP-c) or a fleet of $s$ homogeneous trucks (PDSVRP-c) operates in parallel with $m$ homogeneous drones capable of coupling into collective formations of size $k \in [q_j, p_j]$ to serve drone-eligible customers $j \in \mathcal{C}_{\mathcal{F}} = \mathcal{C} \setminus \mathcal{C}_{\mathcal{T}}$ with precomputed round-trip duration $\tau^k_j$.

This formalization covers all mathematical problem definitions, Constraint Programming and Mixed Integer Linear Programming formulations, valid inequalities, inter-model projections, schedule soundness theorems, and cycle-separation guarantees in Sections 1–3 of `PDSTSP-c404.tex` (`arXiv:2307.03523v1`, submitted `2023-07-07`). Five minor discrepancies/omissions in the displayed `(CP3)` and `(MILP)` systems are explicitly disproved via concrete counterexample theorems and repaired in the formal models (detailed in `## Formalization Notes`). Section 4 consists of empirical solver runtime and optimality-gap tables on benchmark instances and is outside the scope of formal mathematical proof.

## Module Map

- **`Papers/arxiv_2307_03523/`**: Root umbrella module re-exporting all formalization modules below.
- **`Papers/arxiv_2307_03523/Defs.lean`** (Sections 1, 2.1, 3.1; Figure 1):
  - `Papers.arxiv_2307_03523.ProblemInstance`, `droneEligible`, `IsSingleTruck`, `IsDroneNode`, `droneNodes`: problem data for PDSVRP-c and its single-truck specialization PDSTSP-c ($s = 1$).
  - `Papers.arxiv_2307_03523.truckRouteDuration`, `Schedule`, `Schedule.makespan`: closed truck tour durations and combinatorial truck-and-collective-drone schedules with makespan $\alpha$.
  - `Papers.arxiv_2307_03523.figureOneInstance`, `figureOneSchedule`, `figureOneSchedule_makespan`: formal model of the 8-customer single-truck, 3-drone PDSTSP-c example in Figure 1.
- **`Papers/arxiv_2307_03523/SingleTruckCP.lean`** (Sections 2.2–2.3):
  - `Papers.arxiv_2307_03523.CP1Solution`, `IsCP1Feasible`: 2-index Constraint Programming model `(CP1)` (Section 2.2, equations `(1)`–`(15)`, source labels `1a`–`18a`) with optional-loop `Circuit` subtour elimination.
  - `Papers.arxiv_2307_03523.valid_inequality_cp1`: proof of valid inequality `(16)` (Section 2.3, source label `va`), $m \alpha \ge \sum_{j \in \mathcal{C}_{\mathcal{F}}} \sum_{k=q_j}^{p_j} k \tau^k_j z^k_j$.
  - `Papers.arxiv_2307_03523.cp1_feasible_truckRoute_exists`: unique duplicate-free truck route reconstruction from any feasible `(CP1)` solution.
  - `Papers.arxiv_2307_03523.schedule_to_cp1_feasible`: embedding of any single-truck combinatorial `Schedule` into `(CP1)` with $\alpha = \mathrm{makespan}$.
  - `Papers.arxiv_2307_03523.exists_waiting_time_slack_witness`: 3-drone, 3-customer witness showing that valid inequality `(16)` yields lower bound $32/3$ while multi-drone synchronization forces $\mathrm{makespan} \ge 12$.
- **`Papers/arxiv_2307_03523/MultiTruckCP.lean`** (Sections 2.3, 3.2–3.3):
  - `Papers.arxiv_2307_03523.CP2Solution`, `IsCP2Feasible`: 2-indices CP model `(CP2)` (Section 3.2, equations `(17)`–`(33)`, source labels `1b`–`18b`).
  - `Papers.arxiv_2307_03523.CP3Solution`, `IsCP3Feasible`: 3-indices CP model `(CP3)` (Section 3.3, equations `(34)`–`(50)`, source labels `1c`–`18c`, repairing the complement in equation `(37)` / label `4c` and off-diagonal domain $i \neq j$ in equation `(40)` / label `6ac`).
  - `Papers.arxiv_2307_03523.valid_inequality_cp2`, `valid_inequality_cp3`: validity of inequality `(16)` (source label `va`) for `(CP2)` and `(CP3)`.
  - `Papers.arxiv_2307_03523.schedule_to_cp3_feasible`: embedding of any combinatorial `Schedule` into `(CP3)` with $\alpha = \mathrm{makespan}$.
  - `Papers.arxiv_2307_03523.literal_4c_forces_double_service`, `literal_6ac_diagonal_infeasible`: counterexample witnesses for equations `(37)` (`4c`) and `(40)` (`6ac`) (see `## Formalization Notes`).
- **`Papers/arxiv_2307_03523/MultiTruckCPProjection.lean`** (Sections 3.2–3.3):
  - `Papers.arxiv_2307_03523.cp3_to_cp2_feasible`: projection of any feasible `(CP3)` solution to a feasible `(CP2)` solution preserving $\alpha$.
  - `Papers.arxiv_2307_03523.schedule_to_cp2_feasible`: embedding of any combinatorial `Schedule` into `(CP2)` with $\alpha = \mathrm{makespan}$.
  - `Papers.arxiv_2307_03523.cp2_general_travelTime_conditional`, `cp2_eq_2b_implies_conditional`: formalization of the Section 3.2 conditional return-time bound without the triangle inequality.
- **`Papers/arxiv_2307_03523/MultiTruckMILP.lean`** (Section 3.4):
  - `Papers.arxiv_2307_03523.MILPSolution`, `IsMILPFeasible`: 3-indices Mixed Integer Linear Programming model `(MILP)` (Section 3.4, equations `(51)`–`(66)`, source labels `milp:1`–`milp:13`) with repaired directed in-degree/out-degree conservation, inherited drone flow constraints `(41)`–`(43)` (labels `7c`–`9c`), and binary depot activation `u r none ∈ {0, 1}`.
  - `Papers.arxiv_2307_03523.literal_milp7_allows_non_circuit`, `literal_milp_omitting_drone_flow_violates_va`, `literal_milp11bis_allows_multi_depot_loops`: counterexample witnesses for equation `(57)` (`milp:7`), omitted drone flow constraints `(41)`–`(43)` (`7c`–`9c`), and omitted depot domain $u^k_0 \in \{0, 1\}$ in equation `(64)` (`milp:11bis`) (see `## Formalization Notes`).
  - `Papers.arxiv_2307_03523.valid_inequality_milp`: validity of inequality `(16)` (source label `va`) for `(MILP)`.
  - `Papers.arxiv_2307_03523.schedule_to_milp_feasible`: embedding of any combinatorial `Schedule` into `(MILP)` with $\alpha = \mathrm{makespan}$ for sufficiently large big-$M$.
  - `Papers.arxiv_2307_03523.milp_subtour_separation_exact`: exact cycle separation of Dantzig–Fulkerson–Johnson subtour elimination cuts `(58)` (source label `milp:SEC`, Section 3.4.1).
- **`PaperLib/Optimization/SubtourElimination/DantzigFulkersonJohnson.lean`**:
  - General paper-independent Dantzig–Fulkerson–Johnson (DFJ) rooted tour flow theory (`Optimization.IsDFJTourFlow`), equivalence with Miller–Tucker–Zemlin tour flows (`Optimization.isDFJTourFlow_iff_exists_isMTZTourFlow`), unique tour reconstruction (`Optimization.IsDFJTourFlow.existsUnique_tourList`), and exact directed-cycle separation (`Optimization.exists_subtour_cycle_of_not_dfj`).

## Formalization Notes

1. **Section 3.3, equation `(37)` (source label `4c`) — Missing complement `1 -` in truck-versus-drone customer partitioning**:
   - **Location**: `PDSTSP-c404.tex` (`arXiv:2307.03523v1`), Section 3.3, equation `(37)` (source label `4c`):
     $$\sum_{k=1}^s (1 - w^k_{jj}) = \sum_{q_j \le k \le p_j} z^k_j \qquad j \in \mathcal{C}_{\mathcal{F}}.$$
   - **Note**:
     By Section 3.3, $w^k_{jj} = 1$ means customer $j$ is *not* served by truck $k$ (so $1 - w^k_{jj} = 1$ indicates truck $k$ visits $j$), while $\sum_{q_j \le k \le p_j} z^k_j = 1$ indicates $j$ is served by a collective drone team. The prose states that equation `(37)` (`4c`) enforces that each drone-eligible customer is visited either by one of the trucks or by the drones (agreeing with equation `(54)` / label `milp:4` in Section 3.4, $\sum_{k \in S} u^k_j + \sum_{q_j \le k \le p_j} z^k_j = 1$ under $u^k_j = 1 - w^k_{jj}$). Omitting `1 -` before $\sum_{q_j \le k \le p_j} z^k_j$ instead equates the truck-visit indicator with the drone-visit indicator, requiring every drone-eligible customer to be served by both a truck and drones, or by neither.
   - **Formal counterexample and repair**:
     - Counterexample: `Papers.arxiv_2307_03523.literal_4c_forces_double_service` in `Papers/arxiv_2307_03523/MultiTruckCP.lean` proves on a 1-customer, 1-truck, 1-drone instance (`C = Fin 1`, `numTrucks = 1`, `numDrones = 1`, `truckOnly = ∅`) that any binary `(w, z)` satisfying `(39)` (`6c`) and literal `(37)` (`4c`) has customer `0` visited by the truck iff it is served by the drone, ruling out both the pure-truck and pure-drone partitions.
     - Repair: `Papers.arxiv_2307_03523.IsCP3Feasible` uses the intended complement $1 - \sum_{q_j \le k \le p_j} z^k_j$ on the right-hand side of equation `(37)` (`4c`).

2. **Section 3.3, equation `(40)` (source label `6ac`) — Diagonal terms `i = j` forbid unused trucks**:
   - **Location**: `PDSTSP-c404.tex` (`arXiv:2307.03523v1`), Section 3.3, equation `(40)` (source label `6ac`):
     $$w^k_{ij} \le 1 - w^k_{00} \qquad k \in S,\ i, j \in \mathcal{C}.$$
   - **Note**:
     By equation `(39)` (`6c`), if truck $k$ is not operated ($w^k_{00} = 1$), then every customer $j \in \mathcal{C}$ is skipped by truck $k$ and therefore has diagonal self-loop $w^k_{jj} = 1$. Because equation `(40)` (`6ac`) ranges over all $i, j \in \mathcal{C}$ without requiring $i \neq j$, setting $i = j$ when $w^k_{00} = 1$ yields $1 = w^k_{jj} \le 1 - w^k_{00} = 0$, a contradiction. Thus literal `(40)` (`6ac`) prohibits idle trucks whenever $\mathcal{C} \neq \emptyset$, and renders `(CP3)` infeasible whenever $s > |\mathcal{C}|$ (or whenever any truck stays at the depot).
   - **Formal counterexample and repair**:
     - Counterexample: `Papers.arxiv_2307_03523.literal_6ac_diagonal_infeasible` in `Papers/arxiv_2307_03523/MultiTruckCP.lean` constructs a 1-customer, 2-truck, 1-drone instance (`C = Fin 1`, `numTrucks = 2`, `numDrones = 1`, `truckOnly = ∅`) that admits a valid combinatorial `Schedule` (and a feasible repaired `(CP3)` solution with truck `1` unused), and proves that any binary `w` satisfying `(39)` (`6c`, `Optimization.IsDFJTourFlow`) and literal `(40)` (`6ac`) over all $i, j \in \mathcal{C}$ forces `w r none none = 0` and `w r (some 0) (some 0) = 0` for both trucks `r : Fin 2` (so both trucks must visit the sole customer, violating $\sum_r (1 - w^r_{00,\text{cust}}) \le 1$ in equations `(37)`–`(38)` / labels `4c`–`4ac`).
     - Repair: `Papers.arxiv_2307_03523.IsCP3Feasible` restricts equation `(40)` (`6ac`) to off-diagonal arcs $i \neq j$.

3. **Section 3.4, equation `(57)` (source label `milp:7`) — Superscript typo $u^h_j$ and combined incoming/outgoing degree sum**:
   - **Location**: `PDSTSP-c404.tex` (`arXiv:2307.03523v1`), Section 3.4, equation `(57)` (source label `milp:7`):
     $$\sum_{i \in V,\, i \neq j} w^k_{ij} + \sum_{l \in V,\, l \neq j} w^k_{jl} = 2 u^h_j \qquad j \in V,\ k \in S.$$
   - **Note**:
     1. The right-hand side carries superscript $u^h_j$ for an unbound index $h$, whereas the truck index on the left-hand side is $k \in S$ ($u^k_j$).
     2. Summing incoming arcs and outgoing arcs into a single equation $\sum_{i \neq j} w^k_{ij} + \sum_{l \neq j} w^k_{jl} = 2 u^k_j$ instead of enforcing separate directed in-degree and out-degree conservation ($\sum_{i \neq j} w^k_{ij} = u^k_j$ and $\sum_{l \neq j} w^k_{jl} = u^k_j$) fails to enforce directed flow balance at active vertices. Even when all binary constraints, loopless constraints, depot-activation constraints, and Dantzig–Fulkerson–Johnson subtour elimination cuts `(58)` (`milp:SEC`) are imposed, an arc assignment can satisfy the combined sum `2` at every active vertex while assigning in-degree `2` and out-degree `0` to one customer and in-degree `0` and out-degree `2` to another, so the active arcs do not form a directed circuit.
   - **Formal counterexample and repair**:
     - Counterexample: `Papers.arxiv_2307_03523.literal_milp7_allows_non_circuit` in `Papers/arxiv_2307_03523/MultiTruckMILP.lean` constructs an explicit binary loopless assignment on two customers (`C = Fin 2`) and one truck (`s = 1`) activating arcs `none → some 0`, `some 1 → none`, and `some 1 → some 0` with `u 0 v = 1` for all `v`, satisfying the literal combined degree sum `2` and all DFJ subtour cuts while having in-degree `2` and out-degree `0` at `some 0` and admitting no closed truck tour `L`.
     - Repair: `Papers.arxiv_2307_03523.IsMILPFeasible` replaces equation `(57)` (`milp:7`) with separate directed in-degree and out-degree conservation equalities $\sum_{a \neq v} w^r_{av} = u^r_v$ and $\sum_{b \neq v} w^r_{vb} = u^r_v$, under which `Papers.arxiv_2307_03523.schedule_to_milp_feasible` and `Papers.arxiv_2307_03523.milp_subtour_separation_exact` hold.

4. **Section 3.4, system `(MILP)` (equations `(51)`–`(66)`) — Omitted inherited collective drone flow constraints `(41)`–`(43)` (source labels `7c`–`9c`)**:
   - **Location**: `PDSTSP-c404.tex` (`arXiv:2307.03523v1`), Section 3.4, equations `(51)`–`(66)` (source labels `milp:1`–`milp:13`).
   - **Note**:
     While the prose introducing `(MILP)` states that it inherits the collective drone constraints from `(CP3)`, equations `(51)`–`(66)` omit the three drone flow equations corresponding to `(41)`–`(43)` (`7c`–`9c`: $\sum_{j \in \mathcal{C}_{\mathcal{F}}} f_{0j} \le m$, $\sum_{a \neq j} f_{aj} = \sum_{q_j \le k \le p_j} k z^k_j$, and drone flow conservation $\sum_{a \neq v} f_{av} = \sum_{b \neq v} f_{vb}$). Without them, assigning $z^k_j = 1$ imposes no positive drone flow $f$ into $j$ and decouples the completion-time variable $T_j$ from $\tau^k_j$, so `(51)`–`(66)` admits solutions with $\alpha = 0$ even when drone missions require positive effort, violating valid inequality `(16)` (source label `va`).
   - **Formal counterexample and repair**:
     - Counterexample: `Papers.arxiv_2307_03523.literal_milp_omitting_drone_flow_violates_va` in `Papers/arxiv_2307_03523/MultiTruckMILP.lean` constructs a 1-customer, 1-truck, 1-drone instance (`C = Fin 1`, `numTrucks = 1`, `numDrones = 1`, `truckOnly = ∅`, `droneTime 0 1 = 5`) and a solution (`w = 0`, `u = 0`, `z 0 1 = 1`, `y = 0`, `f = 0`, `T = 0`, `alpha = 0`, `bigM = 5`) satisfying every displayed constraint `(52)`–`(66)` (`milp:2`–`milp:13`, even with directed `(57)` and binary `u 0 none`) while yielding `m * alpha = 0 < 5`, falsifying `(16)`.
     - Repair: `Papers.arxiv_2307_03523.IsMILPFeasible` includes the three inherited drone flow constraints `(41)`–`(43)` (`7c`–`9c`), under which `Papers.arxiv_2307_03523.valid_inequality_milp` holds.

5. **Section 3.4, equation `(64)` (source label `milp:11bis`) — Omitted binary depot activation $u^k_0 \in \{0, 1\}$**:
   - **Location**: `PDSTSP-c404.tex` (`arXiv:2307.03523v1`), Section 3.4, equation `(64)` (source label `milp:11bis`):
     $$u^k_j \in \{0; 1\} \qquad j \in \mathcal{C},\ k \in S.$$
   - **Note**:
     Equation `(64)` (`milp:11bis`) restricts the binary domain of $u^k_j$ to customer vertices $j \in \mathcal{C}$ and omits the depot vertex $0 \in V$, whereas equations `(56)`–`(57)` (`milp:6`–`milp:7`) use $u^k_0$ as the depot visit count / truck-activation indicator. Without $u^k_0 \in \{0, 1\}$, a single truck can execute $d \ge 2$ disjoint depot-to-depot loops with $u^k_0 = d$ while satisfying all other constraints of `(MILP)`, including directed `(57)` (`milp:7`), `(58)` (`milp:SEC`), and `(41)`–`(43)` (`7c`–`9c`).
   - **Formal counterexample and repair**:
     - Counterexample: `Papers.arxiv_2307_03523.literal_milp11bis_allows_multi_depot_loops` in `Papers/arxiv_2307_03523/MultiTruckMILP.lean` constructs a 2-customer, 1-truck, 1-drone instance (`C = Fin 2`, `numTrucks = 1`, `numDrones = 1`, `truckOnly = ∅`) and a solution activating two disjoint depot loops `none → 0 → none` and `none → 1 → none` with `u 0 none = 2` and `u 0 (some j) = 1`, satisfying every literal MILP constraint (with directed `(57)` and inherited `(41)`–`(43)`) while `w 0` equals no closed tour `Optimization.tourArcFlow L`.
     - Repair: `Papers.arxiv_2307_03523.IsMILPFeasible` and `Papers.arxiv_2307_03523.milp_subtour_separation_exact` enforce `Optimization.IsBinary (sol.u r v)` across all `v : Option C` (including `sol.u r none`), matching the intended single-tour semantics of equations `(56)`–`(57)` (`milp:6`–`milp:7`).

## Source & Attribution

- **Title**: *Parallel drone scheduling vehicle routing problems with collective drones*
- **Author(s)**: Roberto Montemanni, Mauro Dell'Amico, Andrea Corsini
- **Copyright**: Copyright © 2023 Roberto Montemanni, Mauro Dell'Amico, Andrea Corsini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03523 (`arXiv:2307.03523v1`, submitted `2023-07-07`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
