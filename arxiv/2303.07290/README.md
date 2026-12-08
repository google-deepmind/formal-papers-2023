# Finding Diverse Minimum $s$-$t$ Cuts (`arXiv:2303.07290`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all definitions, structural theorems, uniform Word-RAM
algorithms, and polynomial-time NP-hardness reductions in *"Finding Diverse Minimum s-t Cuts"*
by Mark de Berg, Andrés López Martínez, and Frits Spieksma (`arXiv:2303.07290`).

## Source & Attribution

- **Title**: *Finding Diverse Minimum s-t Cuts*
- **Author(s)**: Mark de Berg, Andrés López Martínez, Frits Spieksma
- **Copyright**: Copyright © 2023 Mark de Berg, Andrés López Martínez, Frits Spieksma (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07290 (`arXiv:2303.07290v3`); arXiv:2303.07290
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Reuse

The formalization builds directly on canonical carriers and theorems from `Mathlib` and
`CslibFrontier`:

- **Max-Flow / Min-Cut & Menger** (`Cslib.Algorithms.Lean.MaxFlow`): `Digraph`, `Network`,
  `Digraph.IsDipath`, `Digraph.ArcDisjoint`, `Digraph.outArcs`, `Digraph.IsArcCut`, max-flow
  min-cut duality, and Menger's theorem (`Digraph.card_le_card_of_arcDisjoint_of_isArcCut`).
- **Word-RAM & Realization** (`Cslib.WordRAM`, `Cslib.WordRAM.Realization`,
  `CslibFrontier.Computability.WordRAM.*`): `Program .exact`, `Runs`, `step`, `Fits`,
  `Memory.Prog`, `Realizes .exact`, and the `realize` compiler tactic for uniform strongly
  polynomial algorithms (Theorems 1.1, 1.2, 3.13; Claim 4.3; Lemma 4.10; Corollary 4.11).
- **Polynomial-Time Complexity** (`Cslib.Complexity`): `ComputableInPolyTime`,
  `PolyTimeReducible`, `NPHard`, `Clique`, and `enc_structure` binary encodings for the
  Section 5 Turing-machine NP-hardness chain.
- **Distributive Lattices & Birkhoff** (`Mathlib.Order.SupClosed`,
  `Mathlib.Order.CompleteLattice.Birkhoff` / `OrderIso.lowerSetSupIrred`,
  `LatticeHom.birkhoffFinset_injective`).

## Module Structure

| Module | Contents |
|---|---|
| `Papers/arxiv_2303_07290/` | Thin public umbrella re-exporting all 27 submodules. |
| `Defs.lean` | Birkhoff's theorem, SFM distributive-lattice reduction, min-cut carriers, diversity measures (`d_sum`, `d_cov`, `d_min`, duals). |
| `Lattice.lean` | Menger bridge, Escalante's distributive lattice `L`, left-right ordered lattice `L*`, Algorithm 2 (`LRO`), Proposition 3.1, Corollary 3.2. |
| `Submodularity.lean` | Modularity of `μ_e`, interval property, submodularity of `d̂_sum` and `d̂_cov`, Picard–Queyranne & `J(L*)` size `O(k n)`. |
| `SumCovNetwork.lean` | Layered minimum-cut network encoding `Sum-k-DMC` and `Cov-k-DMC` over `L*`. |
| `SumCovAlgo.lean` | Uniform `Basis.exact` Word-RAM `O((k n + 1)^5)` solvers for `Sum-k-DMC` and `Cov-k-DMC` (Theorems 1.1 & 3.13). |
| `DisjointCuts.lean` | `STPathGraph`, `AugmentedPathGraph`, invalid edges, Observation 4.2 (counterexample + repair), Claim 4.4 (counterexample + repair), Algorithm 1 correctness (Lemma 4.5, Claim 4.6, Observation 4.7, Claim 4.9). |
| `DisjointAlgoCore.lean` | Unit-flow residual-graph bridge (`IsUnitFlow`, `IsMaxUnitFlow`, `sweepVertSetFlow`, `lemma_algorithmCorrectness_flow`, `prunedAugPathGraph_same_minCuts`). |
| `DisjointCSR.lean` | Forward + reverse CSR digraph encoding `encodeCSRDigraph` / `encodeCSRWithFlow` and `CSRValid`. |
| `DisjointSweepDef.lean`, `DisjointSweepBfs.lean`, `DisjointSweepProg.lean` | Uniform `O(m + 1)` Word-RAM sweeping algorithm (`claim_4_3_sweepingAlgoComplexity`) and modular Corollary 4.11 (`corollary_4_11_disjointGeneral_of_maxFlow`). |
| `DisjointMaxFlowDef.lean`, `DisjointMaxFlowBfs.lean`, `DisjointMaxFlowProg.lean` | Uniform `O(m (λ + 1) + 1)` Word-RAM unit-capacity max-flow solver, concrete Corollary 4.11 (`corollary_4_11_disjointGeneral`), and Theorem 1.2 (`theorem_1_2_disjoint_min_cuts`). |
| `DisjointPathGraphPeelDef.lean`, `DisjointPathGraphDef.lean`, `DisjointPathGraphPeelBfs.lean`, `DisjointPathGraphPeel.lean`, `DisjointPathGraphProp.lean`, `DisjointPathGraphProg.lean` | Uniform `O(m (λ + 1) + 1)` Word-RAM augmented `s`–`t` path graph construction (Phase A path peeling + Phase B reverse-BFS propagation), both modular (`lemma_4_10_stPathGraphConstruction_of_maxFlow`) and concrete (`lemma_4_10_stPathGraphConstruction`). |
| `HardnessDefs.lean` | Bipartite graphs, `STDigraph`, `enc_structure` encodings, and decision languages `MinCVCB`, `MatchedMinCVCB`, `BalancedMinVCMB`, `TwoFixed3DMC`, `BipartiteTwoFixed3DMC`, `Min3DMC`, `MinKDMC`. |
| `HardnessPart1.lean` | Polynomial-time reduction from `Clique` to `MatchedMinCVCB` (Corollary 5.1). |
| `HardnessBalanced.lean` | Polynomial-time reduction from `MatchedMinCVCB` to `BalancedMinVCMB` (Lemma 5.2). |
| `HardnessTwoFixed.lean` | Polynomial-time reduction to `BipartiteTwoFixed3DMC` and `TwoFixed3DMC` (Lemma 5.3). |
| `HardnessMinDMCGadget.lean`, `HardnessMinDMC.lean` | Gadget `H_b` (including `hb_counterexample_h_eq_one` for `m/2 = 1`), Claim 5.5 (`claim_5_5_forced_EA_EB`), Theorem 5.4 (`theorem_5_4_min3DMC_npHard`), and Theorem 1.3 (`theorem_1_3_minKDMC_npHard`). |
| `Witnesses.lean` | Non-degenerate joint-hypothesis ground witnesses for `witnessDigraph`, `witnessSTPathGraph`, Word-RAM halting executions, and YES/NO instances of all Section 5 languages. |

## 1:1 Correspondence with Paper Claims

Every compiled definition, claim, observation, lemma, proposition, corollary, algorithm, fact,
remark, and theorem in `main.tex` (`arXiv:2303.07290`) is mapped
below (all declarations live in `namespace Papers.arxiv_2303_07290`):

| Paper Item | Source Location | Lean Declaration(s) | Module | Notes |
|---|---|---|---|---|
| **Theorem 1.1** (`thm:1`) | `main.tex:226-228` | `theorem_1_sum_cov_strongly_poly`, `exists_sumKDMC_program`, `exists_covKDMC_program` | `SumCovAlgo.lean` | Uniform `Basis.exact` Word-RAM `O((k n + 1)^5)` solvers. |
| **Theorem 1.2** (`thm:3`) | `main.tex:235-237` | `theorem_1_2_disjoint_min_cuts` | `DisjointMaxFlowProg.lean` | Uniform `Basis.exact` Word-RAM in `O(m (λ + 1) + 1) ≤ O((m + 1)^{4/3} + m λ)` instructions. |
| **Theorem 1.3** | `main.tex:241-243` | `theorem_1_3_minKDMC_npHard` | `HardnessMinDMC.lean` | `NPHard encMinKDMCInstance MinKDMC`. |
| **Theorem 2.1** (Birkhoff) | `main.tex:271-273` | `birkhoffRepresentation`, `birkhoff_representation_injective` | `Defs.lean` | Direct order isomorphism and `Finset` sublattice embedding. |
| **Theorem 2.2** (`theorem:sfmDistributiveLattices`) | `main.tex:354-356` | `sfm_distributive_lattice_reduction` | `Defs.lean` | Murota/Markowsky penalized SFM reduction on `J(L)`. |
| **Proposition 3.1** (`proposition:1`) | `main.tex:383-385` | `proposition_leftRightOrder` | `Lattice.lean` | Proved via Algorithm 2 (`lro`). |
| **Corollary 3.2** (`corollary:solutionSpace`) | `main.tex:396-398` | `corollary_solutionSpace_dSum`, `corollary_solutionSpace_dCov` | `Lattice.lean` | Restricts optimization of `d_sum` and `d_cov` to `U_lr^k`. |
| **Lemma 3.3** (`lemma:escalante`) | `main.tex:416-422` | `instDistribLatticeMinCut`, `minCut_sup_edges`, `minCut_inf_edges` | `Lattice.lean` | Distributive lattice `L = (Γ_G(s, t), ≤)`. |
| **Lemma 3.4** (`lemma:distributivity`) | `main.tex:426-432` | `OrderedMinCutTuple`, `instDistribLatticeOrderedMinCutTuple` | `Lattice.lean` | Distributive lattice `L* = (U_lr^k, ≼)`. |
| **Lemma 3.5** (`lemma:multiplicityModular`) | `main.tex:442-444` | `lemma_multiplicityModular` | `Submodularity.lean` | Modularity of `μ_e` on `L*`. |
| **Lemma 3.6** (`lemma:multiplicityProperty`) | `main.tex:448-450` | `lemma_multiplicityProperty` | `Submodularity.lean` | `max(μ_e(C₁ ∨ C₂), μ_e(C₁ ∧ C₂)) ≥ max(μ_e(C₁), μ_e(C₂))`. |
| **Claim 3.7** (`claim:binomialSubmodular`) | `main.tex:471-474` | `claim_binomialSubmodular` | `Submodularity.lean` | Submodularity of `B(C) = C(μ_e(C), 2)`. |
| **Theorem 3.8** (`theorem:submodularityTotalSum`) | `main.tex:484-486` | `theorem_submodularityTotalSum` | `Submodularity.lean` | Submodularity of `d̂_sum` on `L*`. |
| **Claim 3.9** (`claim:edgeSetSizesInequality`) | `main.tex:504-506` | `claim_edgeSetSizesInequality` | `Submodularity.lean` | Supermodularity of `|E(C)|` on `L*`. |
| **Theorem 3.10** (`theorem:submodularityCoverage`) | `main.tex:518-520` | `theorem_submodularityCoverage` | `Submodularity.lean` | Submodularity of `d̂_cov` on `L*`. |
| **Lemma 3.11** (`lemma:picard`) | `main.tex:527-534` | `lemma_picard_card_le` | `Submodularity.lean` | `|J(L)| ≤ |V|` compact representation bound. |
| **Lemma 3.12** (`lemma:joinIrreduciblesLStar`) | `main.tex:538-543` | `lemma_joinIrreduciblesLStar` | `Submodularity.lean` | Exact characterization and `O(k n)` size of `J(L*)`. |
| **Theorem 3.13** (`preciseruntime`) | `main.tex:565-567` | `theorem_1_sum_cov_strongly_poly`, `layeredCap_minCut_optimal` | `SumCovAlgo.lean`, `SumCovNetwork.lean` | Explicit `O((k n + 1)^5)` Word-RAM runtime. |
| **Definition 4.1** | `main.tex:588-591` | `STPathGraph` | `DisjointCuts.lean` | `s`–`t` path graph of height `λ`. |
| **Observation 4.2** (`observation:invalidBasic`) | `main.tex:707-709` | `observation_invalidBasic`, `observation_invalidBasic_counterexample` | `DisjointCuts.lean` | Repaired with standing `Disjoint X Y`; see Formalization Notes. |
| **Algorithm 1** (`algo.kdisjointMSP`) | `main.tex:714-752` | `sweepVertSet`, `sweepLen`, `sweepVertSetFlow`, `sweepProg`, `sweepStandaloneProg` | `DisjointCuts.lean`, `DisjointAlgoCore.lean`, `DisjointSweepDef.lean` | Sweeping algorithm (abstract + CSR Word-RAM). |
| **Claim 4.3** (`claim:sweepingAlgoComplexity`) | `main.tex:899-901` | `claim_4_3_sweepingAlgoComplexity`, `sweepProg_spec` | `DisjointSweepProg.lean` | Uniform `O(m + 1)` Word-RAM complexity given max flow. |
| **Claim 4.4** (`claim:leftmostGraph`) | `main.tex:916-918` | `claim_leftmostGraph`, `claim_leftmostGraph_literal_counterexample` | `DisjointCuts.lean` | Repaired orientation `d̂(C̃) ≤ d̂(C)` / `d(C) ≤ d(C̃)`; see Formalization Notes. |
| **Lemma 4.5** (`lemma.algorithmCorrectness`) | `main.tex:940-942` | `lemma_algorithmCorrectness`, `lemma_algorithmCorrectness_flow` | `DisjointCuts.lean`, `DisjointAlgoCore.lean` | Exact optimality, disjointness, and leftmost/rightmost endpoints. |
| **Claim 4.6** (`claim:leftmostCuts`) | `main.tex:973-975` | `claim_leftmostCuts` | `DisjointCuts.lean` | `X_i` is the leftmost min-cut disjoint from `X_{i-1}` with `X_{i-1} < X_i`. |
| **Observation 4.7** (`obs.new`) | `main.tex:981-983` | `obs_new` | `DisjointCuts.lean` | Exchange step against any maximum disjoint collection `C_max`. |
| **Definition 4.8** (`definition:stPathGraph`) | `main.tex:1003-1005` | `AugmentedPathGraph`, `augmentedPathGraph` | `DisjointCuts.lean` | Two-layer multigraph preserving non-path bypasses. |
| **Claim 4.9** (`claim:pathGraphSameSet`) | `main.tex:1009-1011` | `claim_pathGraphSameSet`, `prunedAugPathGraph_same_minCuts` | `DisjointCuts.lean`, `DisjointAlgoCore.lean` | Exact preservation of minimum `s`–`t` cuts (full and pruned). |
| **Lemma 4.10** (`lemma:stPathGraphConstruction`) | `main.tex:1022-1024` | `lemma_4_10_stPathGraphConstruction_of_maxFlow`, `lemma_4_10_stPathGraphConstruction` | `DisjointPathGraphProg.lean` | Modular `O(T_flow + m (λ + 1) + 1)` and concrete `O(m (λ + 1) + 1)` Word-RAM construction. |
| **Corollary 4.11** (`corollary:disjointGeneral`) | `main.tex:1040-1042` | `corollary_4_11_disjointGeneral_of_maxFlow`, `corollary_4_11_disjointGeneral` | `DisjointSweepProg.lean`, `DisjointMaxFlowProg.lean` | Modular `O(T_flow + m + 1)` and concrete `O(m (λ + 1) + 1)` solver for general digraphs. |
| **Corollary 5.1** (`corollary.1`) | `main.tex:1059-1061` | `corollary_5_1_matchedMinCVCB_npHard`, `minCVCB_npHard` | `HardnessPart1.lean` | Polynomial-time reduction from `Clique`. |
| **Lemma 5.2** | `main.tex:1069-1071` | `lemma_5_2_balancedMinVCMB_npHard`, `canonicalMatchedBalancedMinVCMB_npHard` | `HardnessBalanced.lean` | Reduction from `MatchedMinCVCB` to `BalancedMinVCMB`; see Formalization Notes. |
| **Lemma 5.3** (`theorem.1`) | `main.tex:1101-1103` | `lemma_5_3_bipartiteTwoFixed3DMC_npHard`, `lemma_5_3_twoFixed3DMC_npHard` | `HardnessTwoFixed.lean` | NP-hardness of `2-Fixed 3-DMC` on bipartite `s`–`t` graphs. |
| **Theorem 5.4** | `main.tex:1141-1143` | `theorem_5_4_min3DMC_npHard` | `HardnessMinDMC.lean` | NP-hardness of `Min-3-DMC`; see Formalization Notes for `m = 2`. |
| **Claim 5.5** (`claim:3`) | `main.tex:1153-1155` | `claim_5_5_forced_EA_EB`, `hb_counterexample_h_eq_one` | `HardnessMinDMCGadget.lean` | Forced `E_A` / `E_B` cut structure for `h = m/2 ≥ 2`. |
| **Claim A.1** (`claim:leftmostRightmost`) | `main.tex:1334-1336` | `claim_leftmostRightmost` | `Lattice.lean` | `S_min(X ∪ Y)` and `S_max(X ∪ Y)` are min-cuts preserving unions and intersections. |
| **Algorithm 2** (`algo:leftRightOrder`) | `main.tex:1356-1373` | `lroSwap`, `lroInner`, `lroLoop`, `lro` | `Lattice.lean` | Left-right ordering transformation preserving `μ_e`. |
| **Proposition A.2** (`proposition.interval`) | `main.tex:1395-1397` | `proposition_interval` | `Submodularity.lean` | Indices `{i | e ∈ C_i}` form a contiguous interval of length `μ_e(C)`. |
| **Remark A.3** (`remark:Interval`) | `main.tex:1402-1404` | `proposition_interval`, `lemma_multiplicityProperty` | `Submodularity.lean` | Interval representation of edge containment used in Lemma 3.6 and Claims 3.7 & 3.9. |
| **Fact C.1** | `main.tex:1548-1550` | `fact_edgeUnion_sup_inf` | `Submodularity.lean` | `e ∈ E(C₁ ∨ C₂) ∪ E(C₁ ∧ C₂) ↔ e ∈ E(C₁) ∪ E(C₂)`. |

## Formalization Notes

During formal verification against `main.tex` (`arXiv:2303.07290`),
five small discrepancies in intermediate statements or pseudocode were identified and resolved;
every repair preserves the paper's proof architecture and all main theorems remain unconditionally
true:

1. **Observation 4.2 (`observation:invalidBasic`, `main.tex:707-709`, `arXiv:2303.07290`)**:
   The displayed statement reads *"Let $Y > X$. Then $Y$ cannot contain an edge from
   $E_{\mathrm{inv}}(X)$"*, omitting the standing disjointness assumption `Disjoint X Y` stated
   earlier in the surrounding paragraph (`main.tex:667`). Without `Disjoint X Y`, the statement is
   false: `Papers.arxiv_2303_07290.observation_invalidBasic_counterexample` (`DisjointCuts.lean`)
   constructs a 5-vertex `s`–`t` path graph of height `2` with minimum cuts `X < Y` sharing an arc
   where `Y` contains an arc in `E_inv(X)`. Under the intended hypothesis `Disjoint X Y`, the
   repaired theorem `Papers.arxiv_2303_07290.observation_invalidBasic` holds unconditionally.
2. **Claim 4.4 (`claim:leftmostGraph`, `main.tex:914-918`, `arXiv:2303.07290`)**:
   The statement writes $d(\tilde{C}) \le d(C)$ for the diversity measure $d \in \{d_{\mathrm{sum}},
   d_{\mathrm{cov}}\}$ (`main.tex:914`, which is to be maximized, whereas the intersection dual
   $\hat{d}$ is minimized). Literally $d(\tilde{C}) \le d(C)$ is reversed:
   `Papers.arxiv_2303_07290.claim_leftmostGraph_literal_counterexample` (`DisjointCuts.lean`)
   exhibits a 4-vertex path graph where $d_{\mathrm{sum}}(\tilde{C}) > d_{\mathrm{sum}}(C)$ and
   $d_{\mathrm{cov}}(\tilde{C}) > d_{\mathrm{cov}}(C)$. The intended inequality
   $\hat{d}(\tilde{C}) \le \hat{d}(C)$ (equivalently $d(C) \le d(\tilde{C})$) is proved in
   `Papers.arxiv_2303_07290.claim_leftmostGraph` (for $d_{\mathrm{sum}}$, $d_{\mathrm{cov}}$,
   and $d_{\mathrm{min}}$).
3. **Index range in Eq. (3) and `Min-k-DMC` (`main.tex:209, 1132`, `arXiv:2303.07290`)**:
   The source writes $\min_{1 \le i \le j \le k} |X_i \triangle X_j|$ instead of
   $1 \le i < j \le k$; including $i = j$ would force $d_{\min} \equiv 0$. We formalize `dMin`
   and `dMinHat` over strict pairs $i < j$ as used throughout Section 5.
4. **Algorithm 1 pseudocode details (`algo.kdisjointMSP`, `main.tex:727-749`, `arXiv:2303.07290`)**:
   As illustrated in Figure 3 (`main.tex:846`), after advancing along path edges in Line 13,
   marking must propagate backward along path predecessors (the reverse of saturated flow arcs in
   the residual graph), and the algorithm stops as soon as `t` becomes marked inside the inner
   marking loop. The residual-closure formulation in `DisjointCuts.lean`, `DisjointAlgoCore.lean`,
   and `DisjointSweepDef.lean` faithfully implements this complete marking rule and verifies both
   Lemma 4.5 and Claim 4.3.
5. **Theorem 5.4 (`main.tex:1287`) and Lemma 5.2 (`main.tex:1078`, `arXiv:2303.07290`)**:
   - In Theorem 5.4, the auxiliary complete bipartite gadget $H_b = K_{m/2, m/2}$ uniquely forces
     its minimum cuts to be $\{E_A^b, E_B^b\}$ only when $h = m/2 \ge 2$ ($m \ge 4$). For
     $h = 1$, `Papers.arxiv_2303_07290.hb_counterexample_h_eq_one` (`HardnessMinDMCGadget.lean`)
     shows that the mixed cut with $(\alpha, \beta) = (1, 0)$ attains the same cardinality
     $1 = h$ as $E_A^b$ and $E_B^b$. Our reduction `balancedToMin3DMC` (`HardnessMinDMC.lean`)
     decides the trivial constant-size cases $m \in \{0, 2\}$ directly in polynomial time and
     applies the gadget construction for all $m \ge 4$ ($h \ge 2$), where
     `claim_5_5_forced_EA_EB` and `buildMin3DMC_mem_iff` hold unconditionally.
   - In Lemma 5.2 (`main.tex:1078`), the source writes $|V| + t$ where $|V|/2 + t$ is intended
     (adding $t = |l - k|$ dummy pairs to each side of a graph with $k + l$ pairs per side, after
     padding $k + l - m$ isolated matching pairs when $m < k + l$). `HardnessBalanced.lean`
     handles general $k + l \ge m$ uniformly via `matchedMinCVCBToBalanced`.
   - For Theorem 1.2 (`thm:3`), the paper states $O(m^{4/3 + o(1)} + m \lambda)$ by invoking a
     unit-capacity max-flow algorithm as a black box. We provide both modular Word-RAM theorems
     parameterized by any `Basis.exact` max-flow subroutine (`lemma_4_10_stPathGraphConstruction_of_maxFlow`,
     `corollary_4_11_disjointGeneral_of_maxFlow`) and an unconditional self-contained
     `O(m (\lambda + 1) + 1)` instantiation (`unitMaxFlowProg`), which unconditionally satisfies
     `O((m + 1)^{4/3} + m \lambda)` under standard Lean axioms.
