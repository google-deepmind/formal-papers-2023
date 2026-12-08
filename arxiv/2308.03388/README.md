# Formalization of `arXiv:2308.03388v1`: *Optimal Design of Line Replaceable Units*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the system model, graph-theoretic disassembly theory, set-partitioning
integrality analysis, column-generation pricing linearization, binary linear programming
formulations, and algorithmic/modeling appendices from *Optimal Design of Line Replaceable Units*
(`arXiv:2308.03388v1`).

## Formalization Notes

The notes below record factual mathematical discrepancies identified during formalization of
`main4.tex` (`arXiv:2308.03388v1`, *Optimal Design of Line Replaceable Units*, Driessen,
de Kruijff, Arts, and van Houtum), together with compiling counterexamples in
[`ErrataCounterexamples.lean`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) and the sharp amended definitions and
theorems in the formalization.

*Numbering note*: In `main4.tex` (`arXiv:2308.03388v1`), theorems and lemmas share a single global
counter rather than per-section numbering: **Lemma 1** (Section 2.2 / Lemma 2.1), **Theorem 2**
(Section 3.1 / Theorem 3.1), **Theorem 3** (Section 3.1 / Theorem 3.2), **Theorem 4** (Section 3.1
/ Theorem 3.3), and **Lemma 5** (Appendix D / Lemma D.1). Both conventions are noted below for
clarity.

### 1. Empty-Set Failure Rate Convention (`main4.tex:411`, `arXiv:2308.03388v1`)

- **Source location**: Section 2.2, `main4.tex:411` (`arXiv:2308.03388v1`).
- **Note**: The source writes $\lambda : 2^V \to \mathbb{R}_+$ with
  $\mathbb{R}_+ = \{x \in \mathbb{R} \mid x > 0\}$, together with superadditivity
  $\lambda(R) + \lambda(T) \le \lambda(R \cup T)$ for all disjoint $R, T \subseteq V$. Taking
  $R = T = \emptyset$ gives $2\lambda(\emptyset) \le \lambda(\emptyset)$, contradicting
  $\lambda(\emptyset) > 0$.
- **Lean witness**: [`Papers.arxiv_2308_03388.empty_failure_rate_inconsistent`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean).
- **Resolution**: [`Papers.arxiv_2308_03388.IsFailureRateFn`](Papers/arxiv_2308_03388/Model.lean) sets $\lambda(\emptyset) = 0$
  and requires $0 < \lambda(Q)$ for all nonempty $Q \subseteq V$ together with superadditivity on
  disjoint subsets. Under additive failure rates $\lambda(Q) = \sum_{v \in Q} \lambda(\{v\})$,
  $\lambda(\emptyset) = 0$ holds automatically.

### 2. Successor Edge Set $H(e)$ Need Not Form a Directed Tree (`main4.tex:417`, `arXiv:2308.03388v1`)

- **Source location**: Section 2.2, `main4.tex:417` (`arXiv:2308.03388v1`).
- **Note**: The text remarks that $H(e)$ is a directed tree rooted at $e \in E$. However, an
  acyclic precedence digraph satisfying the adjacent-edge condition
  $(\{u, v\}, \{v, x\}) \in A$ may contain undirected cycles/diamonds with multiple directed paths
  from $e$ to a common successor edge (including Figure 2, `main4.tex:335–400`, where $\{L, M\}$
  reaches $\{E, M\}$ via both $\{F, M\}$ and
  $\{H, L\} \to \{G, L\} \to \{G, H\} \to \{G, M\}$).
- **Lean witness**: [`Papers.arxiv_2308_03388.diamond_successorEdges_has_two_paths`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean)
  exhibits a connected 4-part graph `diamondGraph` and an acyclic adjacent-edge precedence digraph
  `diamondPrec` where `diamondE01` reaches `diamondE23` along two distinct directed paths via
  `diamondE12` and `diamondE13`.
- **Resolution**: [`Papers.arxiv_2308_03388.successorEdges`](Papers/arxiv_2308_03388/Model.lean) defines $H(e)$ directly
  as the reflexive-transitive reachability closure $\{e' \mid e \to_D^* e'\}$ on any acyclic
  precedence digraph without assuming tree structure, and all proofs (including Appendix A
  correctness in [`AlgorithmsAndVariants.lean`](Papers/arxiv_2308_03388/AlgorithmsAndVariants.lean)) hold without tree
  assumptions.

### 3. Triple Intersection Minimality Claim and Inclusions 1 and 3 in Lemma 5 / Lemma D.1 (`main4.tex:1691, 1774`, `arXiv:2308.03388v1`)

- **Source location**: Appendix D, Lemma 5 (Lemma D.1), Figure 10, `main4.tex:1691` and
  `main4.tex:1774` (`arXiv:2308.03388v1`).
- **Note**: The proof at `main4.tex:1774` asserts that taking a minimal-length LRU cycle
  $C = \{Q_1, \dots, Q_n\}$ forces $Q_{i-1} \cap Q_i \cap Q_{i+1} = \emptyset$ (arguing that
  otherwise omitting $Q_i$ would leave a shorter LRU cycle). This fails at $n = 3$ (since no LRU
  cycle has length $< 3$) and also at minimal $n = 4$ (where a 4-cycle sharing a single hub vertex
  contains no 3-cycle because antipodal pairs only share the hub). Moreover, when
  $Q_{i-1} \cap Q_i \cap Q_{i+1} \neq \emptyset$, the first and third inclusions of Lemma 5
  (Lemma D.1, `main4.tex:1691`) fail:
  $\Gamma(Q_i \cap Q_{i \pm 1}) \setminus \mathcal{F}(Q_i \cap Q_{i \pm 1}, Q_i) \not\subseteq
  \Gamma(Q_i) \setminus \mathcal{F}(Q_i \cap Q_{i \mp 1}, Q_{i \mp 1})$.
- **Lean witnesses**:
  - `n = 3` (`K_{1,3}`): [`Papers.arxiv_2308_03388.k13_triple_inter_nonempty`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean)
    and [`Papers.arxiv_2308_03388.k13_removal_path_fails`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean).
  - Minimal `n = 4` (`K_{1,4}`): [`Papers.arxiv_2308_03388.k14Cycle_minimal`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean),
    [`Papers.arxiv_2308_03388.k14_triple_inter_nonempty`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean), and
    [`Papers.arxiv_2308_03388.k14_removal_path_fails`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean).
- **Resolution**: In [`CycleSplitting.lean`](Papers/arxiv_2308_03388/CycleSplitting.lean), the difference inclusions (2 and 4
  of Lemma 5 / Lemma D.1) are proved unconditionally (`disassemblyEdges_sdiff_diff_extra_subset`),
  while the intersection inclusions (1 and 3) are proved under the sharp condition
  `Disjoint (C ∩ A) (A ∩ B)` (`disassemblyEdges_inter_diff_extra_subset` and `removal_path`).

### 4. Optimal-Cycle Counterexample, Split Formula, and Proof Dependency in Theorems 2 and 4 / Theorems 3.1 and 3.3 (`main4.tex:690–694, 699, 714, 727, 739, 1022`, `arXiv:2308.03388v1`)

- **Source location**: Section 3.1, Theorem 2 (Theorem 3.1,
  `main4.tex:690–694, 699, 714, 727, 739`) and Theorem 4 (Theorem 3.3, `main4.tex:1022`)
  (`arXiv:2308.03388v1`).
- **Discrepancies**:
  1. **Global refutation of Theorem 2 (Theorem 3.1) and the `Z*` total-balancedness step of
     Theorem 4 (Theorem 3.3)**:
     Theorem 2 (Theorem 3.1, `main4.tex:690–694`) claims that *an optimal solution $x^*$ to `LPM`
     does not contain an LRU cycle*, and Theorem 4's proof (Theorem 3.3, `main4.tex:1022`) invokes
     Theorem 2 to conclude that $x^*$ contains no LRU cycle and hence that its active column matrix
     $\mathcal{Z}^*$ is totally balanced. On the connected star $K_{1,3}$ (`Fin 4`) with empty
     precedence $D = \bot$, strictly positive edge weights $w \equiv 1$, strictly positive purchase
     costs $\ell \equiv 1/10$, and superadditive failure rate `k13SuperLam` ($\lambda(Q) = |Q|$ for
     $|Q| \le 3$, $\lambda(V) = 100$), the fractional vector `k13ConnThirdVec` assigning weight
     $1/3$ to $\{0, 1, 2\}, \{0, 2, 3\}, \{0, 1, 3\}, \{1\}, \{2\}, \{3\}$ (a convex combination of
     the three optimal 2-part partitions) is **globally optimal** for `LPM` (`IsLPMOptimal`,
     certified by dual multipliers $r = (17/10, 11/10, 11/10, 11/10)$), yet its connected support
     contains the minimal 3-LRU cycle `k13Cycle` and its active support matrix $\mathcal{Z}^*$ is
     **not** totally balanced.
  2. **Overwrite vs. additive split formula**: At `main4.tex:714`, the split vector $x'$ sets
     $x'_{Q_i \cap Q_{i+1}} = \tilde{x}_{Q_i}$ and $x'_{Q_i \setminus Q_{i+1}} = \tilde{x}_{Q_i}$
     while keeping all other coordinates equal to $\tilde{x}$. When $\tilde{x}$ already assigns
     positive weight to $Q_i \cap Q_{i+1}$ or $Q_i \setminus Q_{i+1}$, overwriting rather than
     adding $\tilde{x}_{Q_i}$ breaks the set-partitioning constraints $\sum_{Q \ni v} x'_Q = 1$.
  3. **Failure of split cost decrease on extreme points under additive failure rates**: At
     `main4.tex:699, 727, 739`, the proof claims $\sum_{e \in \Gamma(Q_i \cap Q_{i+1})} w(e) \le
     \sum_{e \in \Gamma(Q_i)} w(e)$ via Lemma 5 (Lemma D.1) and $\pi(S') < \pi(\tilde{S})$ for any
     feasible solution $\tilde{x}$ containing a minimal LRU cycle. When adjacent intersections
     share a hub vertex, both inequalities fail even on extreme feasible `LPM` points under
     additive positive failure rates and positive purchase costs. While Theorem 4's proof at
     `main4.tex:1022` invokes the refuted Theorem 2 (Theorem 3.1), the **statement** of Theorem 4
     (Theorem 3.3, `main4.tex:1017–1020`) itself remains true unconditionally because
     `k13ConnThirdVec` is a convex combination of optimal integer partitions rather than an extreme
     point of `{y | IsLPMFeasible y}`.
- **Lean witnesses**:
  - [`Papers.arxiv_2308_03388.k13_optimal_has_lruCycle`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) (together
    with [`Papers.arxiv_2308_03388.isFailureRateFn_k13SuperLam`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean))
    proves `IsLPMOptimal k13Graph ⊥ w ell k13SuperLam k13ConnThirdVec`, connected-support
    containment of `k13Cycle`, and `¬ Matrix.IsTotallyBalanced` on its active support submatrix.
  - [`Papers.arxiv_2308_03388.k13_all_splits_increase_cost`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) and
    [`Papers.arxiv_2308_03388.k4_all_splits_increase_cost`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) exhibit
    connected-support feasible (and on $K_4$, extreme) `LPM` points under additive $\lambda(Q) = |Q|$
    where every split violates $g(Q_i \cap Q_j) \le g(Q_i)$ and strictly increases `lpmObj`.
  - [`Papers.arxiv_2308_03388.k13_overwrite_split_infeasible`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) exhibits
    an `LPM`-feasible solution where overwriting at `main4.tex:714` violates feasibility.
- **Resolution**: [`CycleSplitting.lean`](Papers/arxiv_2308_03388/CycleSplitting.lean) uses the additive update
  `lpm_split_update` and proves Theorem 2 / Theorem 3.1 (`no_disjoint_lruCycle_of_isLPMOptimal`)
  under `Disjoint (Q (cycPrev i) ∩ Q i) (Q i ∩ Q (cycNext i))`.
  [`CycleIntegrality.lean`](Papers/arxiv_2308_03388/CycleIntegrality.lean) proves both the cycle-free total-balancedness
  step (`isMasterFeasible_of_no_lruCycle_extreme`) and **Theorem 4 / Theorem 3.3 unconditionally
  for all finite instances** (`isMasterFeasible_of_isLPMOptimal_extreme` and
  `isMasterOptimal_of_isLPMOptimal_extreme`) via symmetric submodularity of `disassemblyCost`,
  Gomory–Hu cut-tree existence (`TauCeti.TerminalCut.exists_isCutTree`), cut-tree component
  dominance on `LPM`-optimal supports, and leaf elimination on acyclic subtree incidence matrices.

### 5. Relative Disassembly Set Calculation in Example 1 (`main4.tex:880`, `arXiv:2308.03388v1`)

- **Source location**: Section 3.1, Example 1, Figure 3, `main4.tex:880` (`arXiv:2308.03388v1`).
- **Note**: Equation `main4.tex:880` prints
  $\mathcal{F}(Q_i \cap Q_{i+1}, Q_{i+1}) = \{\{2, 12\}, \{2, 13\}\}$. However, with
  $Q_i = \{1, 2, 3, 4\}$ and $Q_{i+1} = \{2, 11, 12, 13\}$ (`main4.tex:794–840`), the boundary
  $B(Q_{i+1})$ contains $\{5, 11\}$ and the precedence path $\{5, 11\} \to \{11, 12\} \to
  \{12, 2\}$ places $\{12, 2\}$ inside $\Gamma(Q_{i+1})$ (as already listed at line 876). Because
  $\{2, 12\} \in \Gamma(Q_{i+1})$, it cannot belong to $\mathcal{F}(Q_i \cap Q_{i+1}, Q_{i+1}) =
  \Gamma(Q_i \cap Q_{i+1}) \setminus \Gamma(Q_{i+1})$, so the exact relative disassembly set is
  $\{\{2, 13\}\}$. (Additionally, `main4.tex:776` refers to splitting $Q_i$ along $Q_{i+1}$ while
  lines `878–882` display sets along $Q_{i-1}$; both directions yield $W_i = 1$ and strictly
  improving splits.)
- **Lean witness**: [`Papers.arxiv_2308_03388.ex1_extraDisassembly_erratum`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean)
  and [`Papers.arxiv_2308_03388.extraDisassemblyEdges_ex1_inter_next_right`](Papers/arxiv_2308_03388/CycleExample.lean).

### 6. Pairwise-Disjointness Condition for `C-LRU Design` (`main4.tex:1667`, `arXiv:2308.03388v1`)

- **Source location**: Appendix C, `main4.tex:1667` (`arXiv:2308.03388v1`).
- **Note**: The formal condition at `main4.tex:1667` writes
  "$F_Q \cap F_{Q'} = \emptyset$ for all $Q, Q' \in S_c : F_Q \neq F_{Q'}$" alongside
  $\emptyset \notin S_c$. Taken literally on tuples $Q = (R_Q, F_Q)$, this permits both two
  distinct LRUs $(R_1, F)$ and $(R_2, F)$ sharing the same nonempty failure set $F$, and an LRU
  $(R, \emptyset)$ with empty failure set $F_Q = \emptyset$ (since $\emptyset \subseteq R \neq \emptyset$
  makes $(R, \emptyset) \neq \emptyset$ as a pair), contradicting line 1659's statement that every
  part belongs to exactly one failure set.
- **Lean witness**: [`Papers.arxiv_2308_03388.coverLRU_literal_fails_partition`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean).
- **Resolution**: [`Papers.arxiv_2308_03388.IsCoverLRUDesign`](Papers/arxiv_2308_03388/AlgorithmsAndVariants.lean)
  requires every $Q \in S_c$ to satisfy `Q.failureSet.Nonempty`, pairwise disjointness across all
  distinct `Q ≠ Q'` in `S_c` (`PairwiseDisjoint CoverLRU.failureSet`), and
  `S_c.biUnion CoverLRU.failureSet = Finset.univ`.

## Source & Attribution

- **Title**: *Optimal Design of Lines Replaceable Units*
- **Author(s)**: Joni Driessen, Joost de Kruijff, Joachim Arts, Geert-Jan van Houtum
- **Copyright**: Copyright © 2023 Joni Driessen, Joost de Kruijff, Joachim Arts, Geert-Jan van Houtum (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03388v1 (`arXiv:2308.03388v1`, submitted 2023-08-07); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Exact Scope of Integrality and Cycle Splitting**:
  - In `main4.tex` (`arXiv:2308.03388v1`), Appendix D, Lemma 5 (Lemma D.1, `main4.tex:1691, 1774`)
    assumes minimality of an LRU cycle implies empty triple intersections
    $Q_{i-1} \cap Q_i \cap Q_{i+1} = \emptyset$, and Theorem 2 (Theorem 3.1, `main4.tex:690–765`)
    and Theorem 4 (Theorem 3.3, `main4.tex:1017–1024`) depend on that step.
  - Because Lemma 5's (Lemma D.1's) triple-intersection assumption and intersection inclusions fail
    at $n = 3$ and minimal $n = 4$ — and because Theorem 2 (Theorem 3.1, `main4.tex:690–694`) and
    the active-support total-balancedness step of Theorem 4 (Theorem 3.3, `main4.tex:1022`) are
    **globally refuted** under general superadditive `IsFailureRateFn` by `k13_optimal_has_lruCycle`
    in [`ErrataCounterexamples.lean`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) — we prove Theorem 2 (Theorem 3.1)
    under the sharp disjoint-adjacent-overlap hypothesis
    `Disjoint (Q (cycPrev i) ∩ Q i) (Q i ∩ Q (cycNext i))` at the `cycleSplitWeight`-minimizing
    cycle index (`no_disjoint_lruCycle_of_isLPMOptimal`).
  - **Theorem 4 (Theorem 3.3, `main4.tex:1017–1020`) holds unconditionally and is proved in full
    generality** for arbitrary finite `V` (`isMasterFeasible_of_isLPMOptimal_extreme` and
    `isMasterOptimal_of_isLPMOptimal_extreme` in [`CycleIntegrality.lean`](Papers/arxiv_2308_03388/CycleIntegrality.lean),
    alongside the cycle-free total-balancedness step `isMasterFeasible_of_no_lruCycle_extreme`):
    combining symmetric submodularity of `disassemblyCost` with a Gomory–Hu cut tree `T`
    (`TauCeti.TerminalCut.exists_isCutTree`), every nonempty supported LRU in an `LPM`-optimal
    solution induces a connected subtree of `T`, and leaf elimination on acyclic subtree incidence
    matrices rules out fractional extreme points; see `## Formalization Notes`.
  - Numerical solver benchmarks and random-instance timing experiments (Section 5.2,
    `main4.tex:1230–1481`, Tables 2–4, Figures 4–6) are empirical and outside formalization scope;
    the deterministic acyclic edge-indexing precedence construction of Section 5.1
    (`main4.tex:1221`) is formalized. Section 2.1's introductory laptop illustration
    (`main4.tex:237–405`, Figures 1–2, Table 1) motivates the Section 2.2 generic model, while the
    technical cycle example (Section 3.1 Example 1, `main4.tex:775–887`, Figure 3) and two-cog-wheel
    chain example (Appendix B, `main4.tex:1572–1642`, Figures 7–9) are formalized in full.

## Shared Mathematical Foundations

General polyhedral and combinatorial theory used across this formalization resides in reusable
modules outside the paper folder:

- [`PaperLib/Optimization/IntegerProgramming/TotallyBalanced.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/IntegerProgramming/TotallyBalanced.lean):
  totally balanced `{0, 1}`-matrices, doubly lexical orderings, Lubiw's $\Gamma$-free
  characterization, Fulkerson–Hoffman–Oppenheim set-partitioning extreme-point integrality and
  integer-hull equality, and `Fin 3` separation witnesses.
- `TauCeti.Combinatorics.Network.MinimumCut.GomoryHu` (`TauCeti.TerminalCut.exists_isCutTree`):
  Gomory–Hu cut-tree existence for symmetric submodular set functions, used in the unconditional
  proof of Theorem 4 / Theorem 3.3 (`isMasterFeasible_of_isLPMOptimal_extreme`).
- [`PaperLib/Optimization/LinearProgramming/StrongDuality.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Optimization/LinearProgramming/StrongDuality.lean):
  linear programming strong duality used to obtain optimal dual multipliers for `LPM` and `RLPM`
  column-generation termination.
- [`PaperLib/Combinatorics/Digraph/Acyclic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/Acyclic.lean):
  acyclic directed graphs (`Digraph`, `Digraph.IsAcyclic`, sink extraction).

## Paper Module Overview

| Module | Source sections / results (`main4.tex`, `arXiv:2308.03388v1`) | Key contents |
|:--- |:--- |:--- |
| [`Model.lean`](Papers/arxiv_2308_03388/Model.lean) | Sec. 2.2 (`406–486`), Sec. 3 (`491–542`, `551`), Lemma 1 (Lemma 2.1), Remark 1, Eqs. (1)–(4) | Connection graph `G`, acyclic adjacent-edge precedence `D`, `successorEdges`, `boundaryEdges`, `disassemblyEdges`, symmetric submodularity of disassembly cost, `IsFailureRateFn`, `lruCost`, `partitionCost`, Remark 1 cost-difference invariance, connectedness of optimal LRUs in `LRU Design` and `LPM`, master (`M`) and relaxed (`LPM`) programs. |
| [`AlgorithmsAndVariants.lean`](Papers/arxiv_2308_03388/AlgorithmsAndVariants.lean) | App. A (`1518–1565`, Algs. 1–2), App. B (`1572–1642`, Figs. 7–9), App. C (`1652–1680`, C-LRU cost formula) | `degreeSinks`, `removalEdges`, termination and exact equivalence with `successorEdges`; 14-part two-cog-wheel chain graph, precedence DAG, and $\Gamma(\mathrm{chainLRU})$ calculation; `CoverLRU`, `IsCoverLRUDesign`, optimal cover existence, partition-cost bound, and 4-part strict separation. |
| [`CycleSplitting.lean`](Papers/arxiv_2308_03388/CycleSplitting.lean) | Sec. 3.1 (`554–765`, Def. 1, Theorem 2 / Theorem 3.1), App. D (`1685–1795`, Lemma 5 / Lemma D.1, Fig. 10) | `IsLRUCycle`, non-integral extreme point `k3HalfVec` on `Fin 3`, unconditional difference inclusions and repaired intersection inclusions of `removal_path`, additive `lpm_split_update`, and repaired cycle-splitting theorem `no_disjoint_lruCycle_of_isLPMOptimal`. |
| [`CycleIntegrality.lean`](Papers/arxiv_2308_03388/CycleIntegrality.lean) | Sec. 3.1 (`896–1030`, Def. 2, Theorem 3 / Theorem 3.2, Theorem 4 / Theorem 3.3) | Extraction of minimal `IsLRUCycle` from non-totally-balanced supports (`exists_lruCycle_of_not_isTotallyBalanced`), Theorem 3 / Theorem 3.2 (`isTotallyBalanced_lruIncidenceMatrix_submatrix_of_no_lruCycle`), unconditional Theorem 4 / Theorem 3.3 extreme-point integrality (`isMasterFeasible_of_isLPMOptimal_extreme`), cycle-free integrality (`isMasterFeasible_of_no_lruCycle_extreme`), and `LPM` to `M` / `LRU Design` extraction. |
| [`PricingAndBLP.lean`](Papers/arxiv_2308_03388/PricingAndBLP.lean) | Sec. 3.2 (`1059–1128`, pricing formulations), Sec. 4 (`1139–1195`, BNLP and BLP formulations), Sec. 5.1 (`1221`) | Column-generation optimality iff `∃ r` with `0 ≤ pricingReducedCost`, McCormick pricing equivalence (`pricingLinObj = pricingReducedCost`), `LRU Design ↔ BNLP ↔ BLP` feasibility and optimality equivalence under additive `lam`, and `edgeIndexDigraph` acyclicity. |
| [`CycleExample.lean`](Papers/arxiv_2308_03388/CycleExample.lean) | Sec. 3.1 Ex. 1 (`775–887`, Fig. 3) | 13-vertex graph `ex1Graph`, 6-edge chain precedence `ex1Prec`, 5-LRU cycle `ex1Cycle`, exact disassembly sets, corrected `F(Q_i ∩ Q_{i+1}, Q_{i+1}) = {{2, 13}}`, and strictly improving split witnesses. |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2308_03388/ErrataCounterexamples.lean) | Compiled-TeX discrepancies (`411`, `417`, `690–739`, `880`, `1022`, `1667`, `1691`, `1774`) | Genuine-carrier counterexamples for empty-set failure rate positivity, diamond non-tree `H(e)`, `K_{1,3}` (`n = 3`) and minimal `K_{1,4}` (`n = 4`) Lemma 5 / Lemma D.1 failures, global `LPM`-optimal 3-LRU cycle counterexample `k13_optimal_has_lruCycle` refuting Theorem 2 / Theorem 3.1 and `Z*` total balancedness in Theorem 4 / Theorem 3.3, additive split-increase witnesses, Example 1 relative disassembly typo, and literal `C-LRU` partition loopholes. |
| [`Papers/arxiv_2308_03388/`](Papers/arxiv_2308_03388/) | Umbrella module | Re-exports all seven paper modules inside `Papers.arxiv_2308_03388`. |

## Verification

```bash
lake build PaperLib.Optimization.IntegerProgramming.TotallyBalanced
lake exe runLinter --no-build PaperLib.Optimization.IntegerProgramming.TotallyBalanced
lake exe axioms --module Papers.arxiv_2308_03388
```

See `## Formalization Notes` for detailed mathematical notes and counterexample references.
