# Formalization of Alves–Ribeiro–Sanchis (`arXiv:2307.03732v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Clustering and Cliques in P.A random graphs with edge insertion*
- **Author(s)**: Caio Alves, Rodrigo Ribeiro, Rémy Sanchis
- **Copyright**: Copyright © 2023 Caio Alves, Rodrigo Ribeiro, Rémy Sanchis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03732 (`arXiv:2307.03732`, formalized version `arXiv:2307.03732v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` ([Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, technical propositions, appendix regular-variation
results, main concentration inequalities, almost-sure logarithmic convergence corollaries, and
grand-coupling / total-variation theorems in the compiled LaTeX source of
`arXiv:2307.03732v1` (`ms.tex` and its `\input` modules up to `\end{document}`).

All theorems are proved strictly inside `namespace Papers.arxiv_2307_03732`. Because five
literal statements in `arXiv:2307.03732v1` contain minor quantitative inaccuracies as written, those
five results are formalized in sharp repaired form alongside machine-checked counterexamples to
the literal claims; see [Formalization Notes](#formalization-notes).

## Module Map

The umbrella module [`Papers/arxiv_2307_03732/`](Papers/arxiv_2307_03732/) re-exports all 17
paper modules:

- [`KaramataAppendix.lean`](Papers/arxiv_2307_03732/KaramataAppendix.lean): Appendix A Karamata regular-variation and
  generalized-inverse theorems (Proposition A.1 on small-power asymptotics of slowly varying
  functions, Theorem A.1 on the multiplicative representation, Proposition A.2 on Karamata
  integration for $\alpha > -1$, Proposition A.3 on slow variation of the log-integral,
  Proposition A.4 on tail Karamata integration for $\alpha < -1$, and Theorem A.2 on regular
  variation of the generalized inverse), edge-step function predicates (`IsEdgeStepFun`,
  `IsDecreasingEdgeStep`, `IsRVEdgeStep`), expected vertex count `expectedVertexSum` ($F$) and
  `expectedVertexInv` ($F^{-1}$), concrete RV witnesses, and the $2^{k^2}$ log-ratio squeeze
  (`tendsto_log_div_log_of_subseq_two_pow_sq`).
- [`AuxiliaryFunctions.lean`](Papers/arxiv_2307_03732/AuxiliaryFunctions.lean): generalized-inverse sandwich and
  asymptotic bounds for $F$ and $F^{-1}$, normalization products `paPhi`, `paXi`, `paPsi`
  (including Lemma 6.2 on slow variation of $\xi$), constant-$p$ power estimates, and Freedman
  degree tail sums.
- [`SimpleGraphBounds.lean`](Papers/arxiv_2307_03732/SimpleGraphBounds.lean): unordered triangle and cherry counts
  (`triangleNum`, `cherryNum`), global clustering identity (`globalClusteringCoeff = 3Δ/Λ`),
  injective-homomorphism monotonicity, Rivin's triangle–edge inequality $\Delta \le |E|^{3/2}$, and
  clique/degree lower bounds.
- [`MultigraphObservables.lean`](Papers/arxiv_2307_03732/MultigraphObservables.lean): multigraph observables via
  simplification (`multigraphCliqueNum`, `multigraphTriangleNum`, `multigraphCherryNum`,
  `multigraphGlobalClustering`, `simpleEdgeCount`, `multigraphMaxDegree`, `multigraphDiam`),
  vertex-quotient (`G.map r`) degree/diameter monotonicity, root-depth diameter bounds,
  looped-tree identities, and single-edge insertion `addLink`.
- [`Model.lean`](Papers/arxiv_2307_03732/Model.lean): infinite-product probability space `(PASample, paMeasure)`, prefix
  filtration `paFiltration`, preferential attachment kernel `paDist`/`sampleByDegree`, random
  multigraph process `paGraph` ($G_t(f)$), doubly-labeled Barabási–Albert tree `doublyLabeledTree`
  ($\mathcal{T}_t$), vertex-collapsing map `collapseRep`/`collapseGraph` ($f(\mathcal{T}_t)$), and
  marginal/process laws.
- [`ArrivalObservables.lean`](Papers/arxiv_2307_03732/ArrivalObservables.lean): vertex count `vertexCount`, arrival
  stopping times `arrivalTimeNat` ($\tau_i$), vertex degrees `vertexDegree` ($D_s(i)$), pair-edge
  multiplicities `pairEdgeCount` ($e_s^{ij}$), and the simple-edge indicator decomposition.
- [`GrandCoupling.lean`](Papers/arxiv_2307_03732/GrandCoupling.lean): Proposition 2.1 proving
  $f(\mathcal{T}_t) \stackrel{d}{=} G_t(f)$ at marginal and full-process level, and Theorem 1.4
  proving total variation $\ell^1(\mathbb{N})$ stability.
- [`MonotoneStats.lean`](Papers/arxiv_2307_03732/MonotoneStats.lean): increasing and decreasing graph statistics
  (`IsIncreasingGraphStat`, `IsDecreasingGraphStat`), stochastic domination transfer,
  Proposition 3.4 for maximum degree and diameter, and Proposition 3.5 establishing the universal
  $O(\log t)$ diameter upper bound.
- [`ModelTransitions.lean`](Papers/arxiv_2307_03732/ModelTransitions.lean): one-step Markov conditional expectations with
  respect to `paFiltration`, subset-degree transitions (`condExp_subsetGraphDeg_succ`), and
  birth/post-birth `pairEdgeCount` set-integral identities.
- [`DegreeConcentration.lean`](Papers/arxiv_2307_03732/DegreeConcentration.lean): shifted-filtration supermartingale
  bounds, Lemma 6.1 (`degree_lower_bound`, Theorem 1 of Alves–Ribeiro 2022), and conditional
  upper-tail degree concentration (`cond_exists_vertexDegree_ge_arrival`, Lemma 5 of
  Alves–Ribeiro–Valesin 2023).
- [`ArrivalConcentration.lean`](Papers/arxiv_2307_03732/ArrivalConcentration.lean): `vertexCount` Chernoff bounds,
  repaired Lemma 7.1 (`exists_arrivalTimeNat_concentration` with rate $\min(\delta^2, 1)\, i$),
  and the fourth-moment disproof of the literal linear-in-$\delta$ rate
  (`not_exists_arrivalTime_linear_delta_bound`).
- [`ConstantStepCliques.lean`](Papers/arxiv_2307_03732/ConstantStepCliques.lean): pairwise edge-linking estimates,
  block-clique lower-tail engine (`paMeasure_real_multigraphCliqueNum_ge_of_blocks`), and
  Theorem 4.1 (`tendsto_paMeasure_real_const_clique_ge`).
- [`LargeCliques.lean`](Papers/arxiv_2307_03732/LargeCliques.lean): Theorem 1.1
  (`exists_paMeasure_real_clique_ge_expectedVertexSum` and expectation form
  `exists_paMeasure_real_clique_ge_integral_vertexCount`) for decreasing edge-step functions.
- [`SimpleEdges.lean`](Papers/arxiv_2307_03732/SimpleEdges.lean): Lemma 7.2
  (`exists_paMeasure_real_exists_vertexDegree_ge_paPsi_le`), Lemma 7.3
  (`exists_integral_pairEdgeCount_le`), and repaired Theorem 6.1
  (`exists_integral_simpleEdgeCount_le` with $C(f, \delta)$ and asymptotic unit-constant form
  `eventually_integral_simpleEdgeCount_le`).
- [`Counterexamples.lean`](Papers/arxiv_2307_03732/Counterexamples.lean): plateau looped-tree counterexamples refuting
  $f$-independent constants and small-$t$ numerator `1` in literal Theorems 1.2, 1.3, 6.1 and
  Corollary 1.5 (`not_exists_const_indep_f_*`, `not_forall_*_numerator_one_at_three`), plus
  intended-domain joint non-vacuity witnesses (`nonvacuity_isRVEdgeStep_witnesses`).
- [`TrianglesCherries.lean`](Papers/arxiv_2307_03732/TrianglesCherries.lean): Theorem 1.2 lower bound
  (`exists_paMeasure_real_cliqueNum_ge`), Theorem 5.1 (`exists_paMeasure_real_triangleNum_bounds`),
  and Theorem 5.2 (`exists_paMeasure_real_cherryNum_bounds`).
- [`MainTheorems.lean`](Papers/arxiv_2307_03732/MainTheorems.lean): repaired Theorem 1.2
  (`exists_paMeasure_real_cliqueNum_bounds`), Corollary 1.3
  (`ae_tendsto_log_cliqueNum_div_log`), repaired Theorem 1.3
  (`exists_paMeasure_real_globalClustering_bounds`), Corollary 1.4
  (`ae_tendsto_log_globalClustering_div_log`), and repaired Corollary 1.5
  (`exists_paMeasure_real_inverseRelation_bounds`).

## Formalization Notes

This document records compiled-source statement discrepancies encountered while formalizing Caio
Alves, Rodrigo Ribeiro, and Rémy Sanchis, *Clustering and Cliques in P.A random graphs with edge
insertion*, [`arXiv:2307.03732`](https://arxiv.org/abs/2307.03732) (`arXiv:2307.03732v1`), in
compiled LaTeX (`ms.tex` and its `\input` files up to `\end{document}`). Each item below is
accompanied by a machine-checked counterexample under the paper's full standing assumptions
(`IsRVEdgeStep f γ` with `γ ∈ [0, 1)`) and a formalized repair under standard Lean axioms.

### 1. Arrival-Time Concentration Exponent (Lemma 7.1, `edgesghat.tex:28-74`)

- **Source location**: `edgesghat.tex:28-74` (Lemma 7.1, arrival-time concentration).
- **Discrepancy**: The concentration bound in Lemma 7.1 states a linear-in-$\delta$ decay
  exponent $\exp(-C_f (1 - \gamma) \delta i)$ for all $i \in \mathbb{N}$ and $\delta > 0$. In the
  proof (`edgesghat.tex:65-71`), the relative deviation factor in the Chernoff bound was entered
  linearly rather than squared. For $\delta \in (0, 1)$, the central limit fluctuation of
  `vertexCount` at scale $\delta \approx A / i$ has variance $\Theta(\sqrt{F^{-1}(i)}) \gg 1$, so
  a linear rate $\delta i = A$ prevents the tail from tending to $0$ as $C_f$ varies.
- **Counterexample (`ArrivalConcentration.lean`)**:
  `Papers.arxiv_2307_03732.not_exists_arrivalTime_linear_delta_bound` and
  `Papers.arxiv_2307_03732.not_exists_arrivalTime_linear_delta_bound_Ioo` construct an explicit
  witness `f(s) = (max s 0 + 1)^{-1/2}` (`IsRVEdgeStep f (1 / 2)`) and use fourth-moment
  Paley–Zygmund concentration (`fourth_moment_and_paley_zygmund`) to refute the uniform linear
  exponent bound over $1 \le i$ and $\delta \in (0, 1)$ (hence $\delta > 0$).
- **Repaired formalization (`ArrivalConcentration.lean`)**:
  `Papers.arxiv_2307_03732.exists_arrivalTimeNat_le_bound`,
  `Papers.arxiv_2307_03732.exists_arrivalTimeNat_ge_bound`, and
  `Papers.arxiv_2307_03732.exists_arrivalTimeNat_concentration` prove the sharp rate with
  exponent $\min(\delta^2, 1)\,i$:
  $$1 - C_f^{-1}\exp\bigl(-C_f (1 - \gamma)\min(\delta^2, 1)\, i\bigr).$$
  The downstream proof of Lemma 7.3 (`SimpleEdges.lean`, `exists_integral_pairEdgeCount_le`)
  only invokes Lemma 7.1 at fixed $\delta = 1/2$, so all downstream results remain unaffected.

### 2. Dependence on $f$ of Constants in Theorem 6.1 (`triangles.tex:5-8`)

- **Source location**: `triangles.tex:5-8` (Theorem 6.1, expected number of simple edges in
  $\widehat{G}_t$).
- **Discrepancy**: Theorem 6.1 states that for every $\delta > 0$ there exists a positive constant
  $C$ *depending on $\gamma$ and $\delta$ only* such that
  $\mathbb{E}[|E(\widehat{G}_t(f))|] \le C t^{1 - \gamma + \delta}$. However, for any $M \ge 3$
  and $f_M(s) = \min(1, \sqrt{M / s})$ on $s > 0$ (`isRVEdgeStep_min_one_sqrt_div`), $f_M$ is
  decreasing and regularly varying of index $-1/2$ (`γ = 1 / 2`), yet $f_M(s) = 1$ for all
  $s \le M$. Hence $G_M(f_M)$ is almost surely a looped tree on $M$ vertices with
  $|E(\widehat{G}_M(f_M))| = M - 1$, which grows faster than $C M^{3/4}$ as $M \to \infty$ for any
  fixed $C$ independent of $f$.
- **Counterexample (`Counterexamples.lean`)**:
  `Papers.arxiv_2307_03732.ae_looped_tree_observables_min_one_sqrt_div`,
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_simpleEdgeCount_le_from`, and
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_simpleEdgeCount_le` disprove any
  $f$-independent constant $C > 0$ (even starting from an arbitrary $f$-independent time $t_0$) at
  $\gamma = 1/2$ and $\delta = 1/4$.
- **Repaired formalization (`SimpleEdges.lean`)**:
  `Papers.arxiv_2307_03732.exists_integral_simpleEdgeCount_le` establishes the bound with
  $C = C(f, \delta) > 0$ for all $t \ge 1$, and
  `Papers.arxiv_2307_03732.eventually_integral_simpleEdgeCount_le` establishes the asymptotic
  unit-constant bound $\mathbb{E}[|E(\widehat{G}_t(f))|] \le t^{1 - \gamma + \delta}$ for
  eventually large $t$.

### 3. Dependence on $f$ in Theorem 1.2 (`intro.tex:98-101`)

- **Source location**: `intro.tex:98-101` (Theorem 1.2, clique number concentration for RV
  functions).
- **Discrepancy**: Theorem 1.2 states that $c_1, c_2, c_3 > 0$ depend *on $\delta$ only*. By the
  same plateau family $f_M(s) = \min(1, \sqrt{M / s})$ ($\gamma = 1/2$, $\delta = 1/2$),
  $\omega(G_M(f_M)) = 2$ almost surely, whereas $c_1 M^{(1-\gamma)(1-\delta)/2} = c_1 M^{1/8}$
  exceeds $2$ while $1 - c_3 / \log M > 0$ for sufficiently large $M = K^8$.
- **Counterexample (`Counterexamples.lean`)**:
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_clique_concentration_from` and
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_clique_concentration`.
- **Repaired formalization (`MainTheorems.lean`)**:
  `Papers.arxiv_2307_03732.exists_paMeasure_real_cliqueNum_bounds` proves the bound for all
  $t \ge 2$ with $f$- and $\delta$-dependent constants $c_1, c_2, c_3 > 0$ (matching the proof in
  `proof_thm_2_3.tex:21-67`, where the intermediate constants already depend on $f$ and $\delta$).

### 4. Unit Error Numerator and $f$-Dependence in Theorem 1.3 (`intro.tex:134-137`)

- **Source location**: `intro.tex:134-137` (Theorem 1.3, clustering coefficient concentration for
  RV functions).
- **Discrepancy**: Theorem 1.3 asserts both that $c_1, c_2 > 0$ depend on $\delta$ only and that
  the concentration probability is at least $1 - 1 / \log t$. First, for *every* edge-step function
  $f$ and every sample $\omega$, $G_3(f)(\omega)$ has $3$ edges including the initial self-loop at
  vertex $1$, hence at most $2$ simple edges and therefore $0$ triangles and
  $c^{\mathrm{glob}}(G_3(f)) = 0$ deterministically; thus at $t = 3$ the lower-bound event with
  $c_1 > 0$ has probability $0 < 1 - 1 / \log 3$. Second, on $f_M$ at large $M$,
  $c^{\mathrm{glob}}(G_M(f_M)) = 0$ almost surely, refuting $f$-independent constants even with
  an arbitrary numerator $c_3 > 0$ and large start time $t_0$. (The repaired formalization states
  these concentration bounds for $t \ge 2$, where $\log t > 0$.)
- **Counterexamples (`Counterexamples.lean`)**:
  `Papers.arxiv_2307_03732.multigraphTriangleNum_paGraph_three_eq_zero`,
  `Papers.arxiv_2307_03732.multigraphGlobalClustering_paGraph_three_eq_zero`,
  `Papers.arxiv_2307_03732.not_forall_clustering_numerator_one_at_three`,
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_clustering_concentration_from`, and
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_clustering_concentration`.
- **Repaired formalization (`MainTheorems.lean`)**:
  `Papers.arxiv_2307_03732.exists_paMeasure_real_globalClustering_bounds` proves the bound for
  all $t \ge 2$ with probability at least $1 - c_3 / \log t$ and $f$- and $\delta$-dependent
  constants $c_1, c_2, c_3 > 0$.

### 5. Unit Error Numerator and $f$-Dependence in Corollary 1.5 (`intro.tex:157-160`)

- **Source location**: `intro.tex:157-160` (Corollary 1.5, inverse relation between global
  clustering and clique number).
- **Discrepancy**: Corollary 1.5 inherits both the unit numerator $1 - 1 / \log t$ failure at
  $t = 3$ (where $c^{\mathrm{glob}}(G_3(f)) = 0$ while $\omega(G_3(f)) \ge 1$) and the
  $f$-dependence failure on $f_M$ from Theorems 1.2 and 1.3.
- **Counterexamples (`Counterexamples.lean`)**:
  `Papers.arxiv_2307_03732.not_forall_inverseRel_numerator_one_at_three`,
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_inverseRel_concentration_from`, and
  `Papers.arxiv_2307_03732.not_exists_const_indep_f_inverseRel_concentration`.
- **Repaired formalization (`MainTheorems.lean`)**:
  `Papers.arxiv_2307_03732.exists_paMeasure_real_inverseRelation_bounds` proves the bound for
  all $t \ge 2$ with probability at least $1 - c_3 / \log t$ and $f$- and $\delta$-dependent
  constants $c_1, c_2, c_3 > 0$.
