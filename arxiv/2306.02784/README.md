# Tight Big-Ms for Optimal Transmission Switching

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Tight Big-Ms for Optimal Transmission Switching*
- **Author(s)**: Salvador Pineda, Juan Miguel Morales, Álvaro Porras, Concepción Domínguez
- **Copyright**: Copyright © 2023 Salvador Pineda, Juan Miguel Morales, Álvaro Porras, Concepción Domínguez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02784 (`arXiv:2306.02784v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical formulations, operators, algorithms, equivalence theorems, iterative monotonicity
results, dominance comparisons, cost-bounding heuristics, and explicit network separation examples
from `arXiv:2306.02784v2` are formalized in Lean 4 inside `namespace Papers.arxiv_2306_02784` and
verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero
`sorry`s, zero external megatheorems, and zero unproved conjecture hypotheses.

Empirical Gurobi 9.1.2 computational runtime benchmarks and summary statistics on PGLib-OPF test
networks reported in Section IV (`Figure 1`, `Tables I–III`, and `results.csv`) are numerical
solver experiments rather than mathematical propositions and lie outside formal theorem scope; the
sequential dynamic bound-tightening update procedure introduced in Section IV and the relative
tightening metrics $\Delta^M$ and $\Delta^L$ evaluated in Section III-C / Section IV are
formalized.

Two standard modeling conventions from the source text are made explicit:
- In Eq. (9) (`naiveCostBound`, Section III-C of `arXiv:2306.02784v2`), the compact display
  `\label{eq:cost_naive}` omits repeating the standing generator limits
  $\underline{p}_n \leq p_n \leq \overline{p}_n$ from Eq. (1e), while assuming them so the
  maximization is bounded over a compact set; `naiveCostSet` includes both total power balance and
  `G.pMin n ≤ p n ≤ G.pMax n`.
- In $\mathcal{BL}$ (`blUpdate`, Eq. (8) of `arXiv:2306.02784v2`), for non-switchable lines
  $(n,m) \in \mathcal{L} \setminus \mathcal{L}_S$, Section III-B defines
  $\mathcal{X}^1_{nm} := \{\mathbf{x} \in \mathbb{R}^{|\mathcal{L}_S|} : \mathbf{0} \leq \mathbf{x} \leq \mathbf{1}\}$,
  so `switchOnSet G e` enforces `pt.x e = 1` when `e ∈ G.switchable` and imposes no extra
  constraint otherwise.

## Formalization Notes

None.

## Module Map

- `Papers/arxiv_2306_02784/` — Top-level umbrella re-exporting all modules of the paper.
- `Papers/arxiv_2306_02784/Defs.lean` — Network and dispatch carriers (`DirectionalCap`,
  `PowerGrid`, `PowerGrid.toDirectedMultigraph`, `SwitchingDispatch` with Euclidean product
  topology, `TighteningVariant`), DC-OTS MINLP and MILP feasible regions (`minlpFeasibleSet`,
  `relaxedSet`, `mipFeasibleSet`), off-state / on-state / cost slices (`switchOffSet`, `switchOnSet`,
  `costSet`), valid big-M predicates (`IsValidBigMOn`, `IsValidBigM`), directed non-switchable
  walks (`DirectedLineWalk`, `walkCost`, `shortestPathDist`), Fattahi et al.'s shortest-path
  operator `spBounds` ($\mathcal{SP}$, Eq. (5)), and optimal big-Ms `optBigM` ($M^{\mathrm{OPT}}$,
  Eq. (4)).
- `Papers/arxiv_2306_02784/Model.lean` — Exact MINLP-to-MILP reformulation equivalence under valid
  big-Ms (`minlpFeasibleSet_eq_mipFeasibleSet`, Eqs. (1)–(3)), telescoping angle-difference bounds
  along non-switchable paths (`theta_sub_le_walkCost`, `theta_sub_le_shortestPathDist`), validity,
  symmetry, and capacity monotonicity of `spBounds` (`isValidBigM_spBounds`, `spBounds_symm`,
  `spBounds_mono`, `spBounds_mono_of_core`), equivalence with `Quiver.dijkstraDist`
  (`coe_shortestPathDist_eq_dijkstraDist`, `spBounds_fwd_eq_dijkstraDist`,
  `spBounds_bwd_eq_dijkstraDist`), topological compactness of LP/MILP/MINLP feasible sets
  (`isCompact_relaxedSet`, `isCompact_mipFeasibleSet`, `isCompact_minlpFeasibleSet`), and validity
  and minimality of `optBigM` (`isValidBigM_optBigM`, `optBigM_le_spBounds`,
  `optBigM_le_of_isValidBigM`).
- `Papers/arxiv_2306_02784/BoundTightening.lean` — LP-relaxation big-M operator `linBigM` (Eq. (6)),
  cost-driven big-M operator `bmUpdate` ($\mathcal{BM}$, Eq. (7)), and cost-driven line-capacity
  tightening operator `blUpdate` ($\mathcal{BL}$, Eq. (8)); slice compactness, boundedness above,
  and supremum attainment; monotonicity and dominance relations (`optBigM_le_linBigM`,
  `bmUpdate_le_linBigM`, `bmUpdate_mono_at`, `blUpdate_mono_at`, `bmUpdate_le_spBounds_at`,
  `bmUpdate_le_spBounds_blUpdate_at`); and preservation of cost-sublevel MINLP solutions
  (`costSublevelMINLP_subset_mip_blUpdate`, `isValidBigMOn_costSublevel_bmUpdate`,
  `costSublevelMINLP_subset_mip_of_core_valid`).
- `Papers/arxiv_2306_02784/CostBounds.lean` — Optimal DC-OTS objective `otsOptCost` and optimal
  solution set `otsOptimalSet` with Weierstrass attainment (`exists_mem_otsOptimalSet`), Kirchhoff
  power-balance conservation (`sum_p_eq_sum_load`), naive LP upper bound `naiveCostBound`
  ($\overline{C}^N$, Section III-C), fixed-topology DC-OPF objective `opfCost` and all-connected
  benchmark `allConnectedOPFCost`, Fuller et al.'s (2012) iterative greedy line-deactivation
  heuristic `fullerGreedySet` and `greedyCostBound` ($\overline{C}^H$), the ordering
  `otsOptCost ≤ greedyCostBound ≤ allConnectedOPFCost ≤ naiveCostBound`
  (`otsOptCost_le_greedy_le_opf_le_naive`), and relative big-M and capacity range metrics
  `relBigMRange`, `avgRelBigMRange`, `relCapRange`, `avgRelCapRange`.
- `Papers/arxiv_2306_02784/Algorithm.lean` — Algorithm 1 (`algInit`, `algStep`, `algIter`)
  covering all four variants (`SP-OC`, `SP-RC`, `BT-OC`, `BT-RC`), Section IV sequential
  Gauss–Seidel dynamic line-by-line updates (`bmUpdateEdge`, `blUpdateEdge`, `seqBMSweep`,
  `seqBLSweep`, `seqBTRCStep`, `seqBTRCIter`), and exact DC-OTS optimal-cost and optimal-solution-set
  preservation across all iterations (`algIter_optCost_eq`, `algIter_optimalSet_eq`,
  `seqBTRCIter_optCost_eq`, `seqBTRCIter_optimalSet_eq`).
- `Papers/arxiv_2306_02784/Dominance.lean` — Stationarity of `SP-OC` (`spOC_iter_eq`),
  iterative antitonicity (`algStep_le_self`, `algIter_antitone`), sequential sweep tightening
  (`seqBLSweep_le_self`, `seqBMSweep_le_self`), and method dominance (`btRC_le_spRC`,
  `btRC_le_btOC`, `btOC_le_spOC`, `spRC_le_spOC`, plus `avgRelBigMRange` and `avgRelCapRange`
  inequalities).
- `Papers/arxiv_2306_02784/Witnesses.lean` — Concrete 3-bus power-grid witness (`triangleGrid`)
  demonstrating joint satisfiability of all main-theorem hypotheses
  (`triangleGrid_joint_standing_hypotheses`, `triangleGrid_alg_joint_hypotheses`) and strict
  separation between cost bounds, symmetric shortest-path big-Ms, and asymmetric cost-tightened
  big-Ms.
- `Papers/arxiv_2306_02784/GreedyWitness.lean` — Concrete 4-bus power-grid witness
  (`greedySuboptGrid`) proving strict suboptimality of single-line greedy deactivation heuristics
  (`greedySuboptGrid_strict_greedy_suboptimality`).
