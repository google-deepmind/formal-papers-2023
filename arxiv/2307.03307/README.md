# Efficient Parallel Implementation of the Multiplicative Weight Update Method for Graph-Based Linear Programs (`arXiv:2307.03307v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All entries below document literal discrepancies identified in `sample-authordraft.tex` (`arXiv:2307.03307v3`) when formalizing Algorithms 1–3 and Section 3 under exact real arithmetic. Each discrepancy is paired with a compiling counterexample on genuine matrix/vector carriers and a verified repair proved under standard Lean axioms.

1. **Binary-search termination guard (Algorithm 3, `sample-authordraft.tex:1491`)**:
   - *Source statement*: Line 1491 writes the loop condition as $\mathrm{ub} - \mathrm{lb} > (1 - \epsilon)\,\mathrm{lb}$, whereas the surrounding prose (`sample-authordraft.tex:1451-1452`) requires terminating once the relative interval width satisfies $(\mathrm{ub} - \mathrm{lb})/\mathrm{lb} \le \epsilon$, i.e., looping while $\mathrm{ub} - \mathrm{lb} > \epsilon\,\mathrm{lb}$.
   - *Counterexample*: `literalBinSearch_not_eps_relative_counterexample` (`LineSearch.lean`) exhibits a feasible $2 \times 2$ positive LP with $\epsilon = 1/10$ and initial bracket $[\mathrm{lb}_0, \mathrm{ub}_0] = [1, 2]$ where `literalBinSearchBracket` (using $\mathrm{ub} - \mathrm{lb} > (1-\epsilon)\,\mathrm{lb}$) halts after a single bisection at $[3/2, 2]$, leaving $(\mathrm{ub} - \mathrm{lb})/\mathrm{lb} = 1/3 > 1/10 = \epsilon$ and relative step gap $(7/4 - 3/2)/(3/2) = 1/6 > 1/10$ below a feasible step size $\alpha_{\mathrm{feas}} = 7/4$.
   - *Repair*: `repairedBinSearchBracket_spec` (`LineSearch.lean`) uses `ub - lb > ε * lb` and proves exact relative width `(ub' - lb') / lb' ≤ ε` upon termination.

2. **Binary-search early return without covering-boundary truncation (Algorithm 3, `sample-authordraft.tex:1485-1487`)**:
   - *Source statement*: The early-return branch of Algorithm 3 (`sample-authordraft.tex:1485-1487`) breaks from the exponential doubling loop and returns raw $\alpha = 2^p$ as soon as $\min(\mathbf{z} + 2^p \mathbf{dz}) \ge 1$ and $f(2^p) \ge 1$.
   - *Counterexample*: `literalBinSearch_earlyReturn_overshoots_counterexample` (`Counterexamples.lean`) constructs a feasible $1 \times 2$ mixed LP with $\epsilon = 1/5$ where the doubling loop satisfies $\min(\mathbf{z} + 2^{16}\mathbf{dz}) \ge 1$ and $1 \le f(2^{16})$ at $p = 16$, yet returning $\alpha = 2^{16}$ yields $(P(\mathbf{x}_0 + 2^{16}\mathbf{d}))_0 > 1 + \epsilon$.
   - *Repair*: `coverTruncStep` (`LineSearch.lean`) truncates $\alpha$ to the earliest threshold covering all active constraints in $S$, $\max_{k \in S}(1 - z_k)/dz_k$ (achieving $\min_{k \in S}(z_k + \alpha\,dz_k) = 1$), whenever the upper endpoint already covers $S$, and `repairedStepSize_spec` establishes non-overshooting potential and bang-for-buck invariants.

3. **False infeasibility trigger without packing-matrix rescaling (Algorithm 1, `sample-authordraft.tex:705-709`; Algorithm 2, `sample-authordraft.tex:1250-1254`)**:
   - *Source statement*: Algorithms 1 and 2 test $d_i = \frac{1}{2\eta}\max\{0, 1 - g_i/h_i\}\,x_i$ directly against the unscaled packing matrix $\mathbf{P}$ and report `INFEASIBLE` when $\max(\mathbf{d}) = 0$.
   - *Counterexample*: `literalMwu_false_infeasible_counterexample` (`Counterexamples.lean`) exhibits the feasible $1 \times 1$ mixed LP $\mathbf{P} = [1]$, $\mathbf{C} = [1]$, $\mathbf{x}^\star = [1]$, $\epsilon = 1/10$, where the unscaled gradients satisfy $\mathbf{g} = [1]$ and $\mathbf{h} = [1]$, forcing $\mathbf{d} = [0]$ before any covering constraint reaches $1$ and falsely triggering the infeasibility return.
   - *Repair*: Rescaling $\mathbf{P}' = (1 + \epsilon/3)^{-1}\mathbf{P}$ (`mwuScaledPacking`, `Convergence.lean`) preserves $(1+\epsilon)$-relative soundness (`mwuOutput_sound`) while ensuring $g_i < h_i$ for at least one coordinate whenever the LP is feasible (`mwuOutput_infeasible_sound`).

4. **Initial smoothing potential exceeds $\epsilon$ without tolerance scaling (Algorithm 1, `sample-authordraft.tex:697-698`; Algorithm 2, `sample-authordraft.tex:1240`)**:
   - *Source statement*: Algorithms 1 and 2 set $\eta = 10\log(m)/\epsilon$ and $x_{0,i} = \epsilon/(n\|\mathbf{P}_{:,i}\|_\infty)$ using the outer tolerance $\epsilon$.
   - *Counterexample*: `literalMwu_init_potential_gt_eps_counterexample` (`Counterexamples.lean`) constructs a feasible $2 \times 12$ mixed LP (with $m = m_P + m_C = 4$) where the unscaled smooth potential satisfies $\mathrm{smax}_\eta(\mathbf{P}\mathbf{x}_0) - \mathrm{smin}_\eta(\mathbf{C}\mathbf{x}_0) = \frac{61}{60}\epsilon > \epsilon$ for all $0 < \epsilon \le 1$.
   - *Repair*: Setting the internal smoothing tolerance to $\epsilon' = \epsilon/4$ (`mwuInternalEps`, `Convergence.lean`) keeps the initial potential at most $(6/5)\epsilon' = 3\epsilon/10 \le \epsilon$, supporting the full convergence proof in `mwuTrace_iter_bound` (`ConvergenceBound.lean`).

5. **Minor matrix dimension notation in Eq. (13) (Section 3, `sample-authordraft.tex:995`)**:
   - *Source statement*: Eq. (13) prints $\mathbf{W} \in \{0,1\}^{n \times 2m}$, whereas each row corresponds to an edge $e \in E$ ($|E| = m$) as used in $\mathbf{W}\mathbf{z} \ge \mathbb{1}$ (Eq. (15)).
   - *Formalization note*: `interweavedIdentity E : Matrix E (E × Fin 2) ℝ` (`DensestSubgraph.lean`) uses the $m \times 2m$ dimension directly; no theorem proof is affected.

## Source & Attribution

- **Title**: *Efficient parallel implementation of the multiplicative weight update method for graph-based linear programs*
- **Author(s)**: Caleb Ju, Serif Yesil, Mengyuan Sun, Chandra Chekuri, Edgar Solomonik
- **Copyright**: Copyright © 2023 Caleb Ju, Serif Yesil, Mengyuan Sun, Chandra Chekuri, Edgar Solomonik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03307 (`arXiv:2307.03307v3`); arXiv cs.DC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, linear/integer programming formulations, implicit matrix-vector identities, bang-for-buck line-search monotonicity and bracketing guarantees, Newton/backtracking step analysis, MWU soundness and $\tilde{O}(\epsilon^{-3})$ convergence theorems, and optimization-to-feasibility reductions for graph-based positive linear programs from `arXiv:2307.03307v3`, **all proved under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

- **What is formalized**:
  - General, mixed packing-covering, and pure packing/covering LPs; maximum violation measure; smooth maximum/minimum (`smax`, `smin`) and their softmax/softmin gradients, additive error envelopes, convexity/concavity, and active-set monotonicity.
  - Multi-update MWU with standard steps ($\alpha = 1$, Algorithm 1) and bang-for-buck line search ($\alpha = \mathrm{repairedStepSize}$, Algorithm 2), exact $(1+\epsilon)$-relative soundness, infeasibility soundness, and the $\tilde{O}(\epsilon^{-3})$ iteration bound (`mwuTrace_iter_bound`).
  - Line-search convexity/concavity, monotonicity of bang-for-buck $f(\alpha)$ on $(0,\infty)$ (Proposition 4.2), exponential search, binary-search bracketing (`repairedBinSearchBracket_spec`), exact covering truncation (`coverTruncStep`), Newton derivative and multiplicative backtracking.
  - Pure packing and pure covering binary-search optimization-to-feasibility reductions, graph IP/LP formulations, strong duality, integrality gaps, implicit `SpMV` identities, and MWU approximation guarantees for maximum matching, dominating set, vertex cover, densest subgraph, generalized matching, and the Makari adaptive-error convex potential $\Gamma(x)$.
  - Compiling counterexamples and repairs for literal pseudocode discrepancies in Algorithms 1–3 (see `## Formalization Notes`).
- **Outside mathematical theorem scope**:
  - Hardware benchmarks, parallel scaling plots, OpenMP/MPI runtime schedules, PETSc/CPLEX/Gurobi/GBBS/ms-bfs-graft comparisons, and shared/distributed-memory CSB storage layouts (Sections 5–7) are empirical systems content without theorem statements.

## Module Map

All declarations live in `namespace Papers.arxiv_2307_03307` inside `Papers/arxiv_2307_03307/`.

| Module | Mathematical Content |
|:--- |:--- |
| `SmoothExtrema.lean` | `smaxOn`, `smax`, `sminOn`, `smin`, softmax/softmin gradients, additive error bounds, subset monotonicity, convexity/concavity, and Fréchet/directional derivatives atop `Finset.logSumExp`, `Finset.softmax`, and `Finset.softmin`. |
| `Defs.lean` | `IsLPFeasible`, `IsLPOptimal`, `IsMixedPCFeasible`, `IsMixedPCRelApprox`, `maxViolation`, pure packing/covering predicates and `purePackingUpperBound`, MWU smoothing `mwuEta`, initialization `mwuInit`, `packingGrad`, `coveringGradOn`, Lagrangian duality, `mwuGamma`, `mwuDirection`, `lineSearchPhiOn`, `lineSearchPsi`, and `bangForBuckOn`. |
| `GraphLPs.lean` | `edgeIncMatrix` and implicit `SpMV`s; matching, dominating set, and vertex cover IP/LP formulations, strong duality (`matchingLPOpt_eq_vertexCoverLPOpt`, bipartite integrality), $K_3$ and $C_5$ integrality gaps, Figure 1 diamond graph `fig1DiamondGraph`, generalized matching IP, and Makari convex potential `makariGamma`. |
| `LineSearch.lean` | Bang-for-buck potential equivalence (`mwuPotentialOn_le_iff_one_le_bangForBuckOn`), convexity/concavity and `bangForBuckOn_antitoneOn` (Proposition 4.2), `exists_expSearch_stop`, `literalBinSearchBracket` vs. `repairedBinSearchBracket`, `coverTruncStep`, `repairedStepSize`, Newton step `newtonStepOn`, and `exists_multiplicative_backtrack`. |
| `DensestSubgraph.lean` | Charikar's primal LP and Boob et al. dual LP equivalence with `SimpleGraph.maximalDensity`, interweaved identity `interweavedIdentity` (`W`), vertex-edge pair matrix `vertexEdgePairMatrix` (`O`), implicit `SpMV` identities, and `maximalDensity_diamondGraphFin4`. |
| `Convergence.lean` | Exponential envelopes, `one_le_bangForBuckOn_stdStep`, scaled MWU transition `mwuStep`/`mwuTrace`/`mwuOutput`, `mwuOutput_sound`, and `mwuOutput_infeasible_sound`. |
| `Counterexamples.lean` | Compiling genuine-carrier counterexamples (`literalMwu_false_infeasible_counterexample`, `literalMwu_init_potential_gt_eps_counterexample`, `literalBinSearch_earlyReturn_overshoots_counterexample`) for literal pseudocode parameters in Algorithms 1–3. |
| `ConvergenceBound.lean` | $(6/5)$-potential-phase monotonicity argument proving `mwuTrace_iter_bound` and `mwuTrace_iter_bound_exists_le` in $O(\log^2(m_P+m_C)\log(n/\epsilon)/\epsilon^3)$ iterations for both standard-step and line-search MWU. |
| `AlgorithmReductions.lean` | Optimization-to-feasibility reductions for pure packing (`purePacking_binarySearch_approx`) and pure covering (`pureCovering_binarySearch_approx`), `densestSubgraph_binarySearch_approx`, graph-LP solver corollaries (`matching_*`, `domSet_*`, `vertexCover_*`), and `fig1DiamondGraphEquiv`. |
| `Papers/arxiv_2307_03307/` | Public umbrella importing all nine submodules above. |
