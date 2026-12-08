# Approximation Algorithms for the Graph Burning on Cactus and Directed Trees (`arXiv:2307.08505`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Rahul Kumar Gautam, Anjeneya Swami Kare, and S. Durga Bhavani,
*Approximation Algorithms for the Graph Burning on Cactus and Directed Trees* (`arXiv:2307.08505`).

All four headline polynomial-time approximation theorems (**Theorems 1–4**) and all upstream
combinatorial and algorithmic lemmas (**Lemmas 1–5**, **Corollary 1**, and directed tree **Lemmas
`lemmabs`, `lemmabsd`, `lem:first1`, `lm:bvertex`, `lem:ele`**) are proved strictly under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom or
megatheorem axioms. **Lemma 6** (`\label{lemma6}`, `main.tex:351–366`) for Algorithm 1 is disproved
on an explicit finite connected cactus (`Papers.arxiv_2307_08505.not_lemma6_burnGuessCactus`),
and **Theorem 1** (`main.tex:369–371`) is proved unconditionally and in polynomial time via an
independent exact ear-peeling cactus $r$-dominating-set dynamic program achieving a stronger
$2$-approximation ($2 b(G) - 1 \le 2.75\, b(G)$).

## Source & Attribution

- **Title**: *Approximation Algorithms for the Graph Burning on Cactus and Directed Trees*
- **Author(s)**: Rahul Kumar Gautam, Anjeneya Swami Kare, S. Durga Bhavani
- **Copyright**: Copyright © 2023 Rahul Kumar Gautam, Anjeneya Swami Kare, S. Durga Bhavani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08505 (`arXiv:2307.08505v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **Lemma 1 (`\label{lemma1}`, `main.tex:262–265`, `arXiv:2307.08505`)**: The stated hypothesis
   requires $v_k$ to be a cut vertex on a shortest $f$–$r$ path at distance $b$ from $f$, without
   explicitly stating that $v_k$ separates $f$ from $r$. When $f$ and $r$ remain connected around a
   cycle bypassing $v_k$, unmarked vertices at distance $\le b$ from $v_k$ can lie at distance
   $> 1.75\, b$ from $f$; this is witnessed on $C_{20}$ with two pendant leaves by
   `Papers.arxiv_2307_08505.not_lemma1_without_separation` (`CactusLemmas.lean`). Adding the
   separation hypothesis `Separates G v_k f r` yields the repaired statement proved in
   `Papers.arxiv_2307_08505.unmarkedBall_subset_of_separates`.
2. **Lemma 2 (`\label{lemma2}`, `main.tex:292–295`, `arXiv:2307.08505`)**: The stated hypothesis
   assumes only that no cut vertex lies at distance $b$ on a shortest $f$–$r$ path, omitting the
   lower bound $0.25\, b \le d(f, r)$ (which holds whenever Algorithm 1 enters the corresponding
   branch). On the 3-vertex path $P_3$ with $b = 5$, there is no cut vertex at distance $5$ and no
   cycle; this is witnessed by `Papers.arxiv_2307_08505.not_lemma2_small_dist`
   (`CactusLemmas.lean`). Adding the lower bound $b \le 4\, d(f, r)$ yields the repaired statement
   proved in `Papers.arxiv_2307_08505.exists_cycle_ge_three_mul_of_no_cutVertex`.
3. **Lemma 6 (`\label{lemma6}`, `main.tex:351–366`) & Algorithm 1 (`\label{algo:cactus}`,
   `main.tex:374–418`, `arXiv:2307.08505`)**: In Algorithm 1 (`BurnGuessCactusOracle`,
   `burnGuessCactus`), selecting cut vertices $v_k$ at distance $b$ from the farthest unmarked
   vertex $f$ and adding them to $C$ while marking radius-$(\lfloor 2.75\, b \rfloor - 1)$ balls
   can exceed the threshold $|C| \le 0.75\, b$ even when $b(G) \le b$. On the finite connected
   cactus `roseGraph` (`Papers.arxiv_2307_08505.rose_isCactus`,
   `Papers.arxiv_2307_08505.rose_connected`) with $b = 224$, we prove `b(roseGraph) ≤ 224`
   (`Papers.arxiv_2307_08505.burningNumber_roseGraph_le`) while Algorithm 1 returns `none`
   (`Papers.arxiv_2307_08505.not_lemma6_burnGuessCactus`, `CactusRefutation.lean`), paired with
   the Algorithm 1 non-vacuity sanity witness
   `Papers.arxiv_2307_08505.exists_burnGuessCactus_success`. No downstream results are left
   unformalized: to establish **Theorem 1** (`main.tex:369–371`), we formalize an independent
   exact ear-peeling dynamic program for minimum $r$-dominating sets on connected cacti
   (`Papers.arxiv_2307_08505.cactusRDomList_exact`), giving a polynomial-time $(2 b(G) - 1)$-step
   burning algorithm (`Papers.arxiv_2307_08505.exists_polyTime_cactus_approx_275`,
   `Papers.arxiv_2307_08505.exists_cactus_burningSeq_approx_275`) that satisfies
   $2 b(G) - 1 \le \lfloor 11 b(G) / 4 \rfloor \le 2.75\, b(G)$.
4. **Algorithm 3 (`\label{algo:lb3}`, `main.tex:498–541`, `arXiv:2307.08505`)**: The pseudocode
   initializes $i \leftarrow b$ and loops `while i > 0` (`main.tex:513`), which halts after $b$
   iterations even when unmarked vertices remain and both $|BS| \le b$ and $|BS'| \le b$. On the
   40-vertex directed path $P_{40}$ with $b = 4$, the literal loop leaves vertices unburned,
   witnessed by `Papers.arxiv_2307_08505.polytree_literal_guard_fails_P40` (`Polytree.lean`).
   In addition, line 15 (`main.tex:527`) writes $d(u, v) \le b - 1$ for the set of vertices
   removed around center $v$, whereas the proofs of Lemmas `lemmabs`, `lemmabsd`, and Theorems 2–3
   use the directed out-ball $d(v, u) \le b - 1$. Using the loop guard `while |V(T)| > 0` together
   with out-ball removal (`extractCenterStep`, `getCentersPolytreeList`) yields complete proofs of
   Lemmas `lemmabs`, `lemmabsd`, and Theorems 2, 3, and 4.

## Upstream Libraries Reused

- **`Mathlib`**: `SimpleGraph`, `SimpleGraph.Walk`, `SimpleGraph.IsCycle`, `SimpleGraph.IsTree`,
  `SimpleGraph.IsCutVertex`, `SimpleGraph.IsBlock`, `SimpleGraph.blockCutForest`,
  `SimpleGraph.cycleGraph`, `SimpleGraph.dist`, `SimpleGraph.edist`, `Finset`, `Relation.ReflTransGen`.
- **`PaperLib`**: `PaperLib.Combinatorics.SimpleGraph.GraphBurning`
  (`SimpleGraph.closedBallFinset`, `SimpleGraph.burnedFinset`, `SimpleGraph.IsBurningSeq`,
  `SimpleGraph.burningNumber`, `SimpleGraph.burningNumber_le_iff`).
- **`Cslib`**: `Cslib.Data.Digraph` (`Digraph`, `Digraph.IsOutArborescence`),
  `Cslib.Complexity.Graph` (`UGraphInstance`, `encUGraph`),
  `Cslib.Complexity.Digraph` (`DigraphInstance`, `encDigraph`).
- **`CslibFrontier`**: `CslibFrontier.Computability.Machines.Turing.MultiTape.Complexity.PolyTime.*`
  (`ComputableInPolyTime`, `encUnary`, `encBool`, `encPair`, `encList`, `encOption`,
  `foldlWith`, `mapWithInput`, `filterWithInput`, `findWithInput`, `optionElimWithInput`,
  `listGetDWithInput`).

## Source-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) in `namespace Papers.arxiv_2307_08505` | Module | Status |
| :--- | :--- | :--- | :--- |
| Cactus graph definition (`main.tex:125–131`) | `IsCactus`, `isCactus_iff` | `Defs.lean` | Faithful |
| Directed graph burning & $b(D)$ (`main.tex:132–150`) | `DigraphReachIn`, `digraphDist`, `DigraphIsBurningSeq`, `digraphBurningNumber`, `card_inDegZero_le_digraphBurningNumber` | `Defs.lean` | Faithful |
| Polytree & single-rooted directed tree (`main.tex:421–435`, `630–645`) | `IsPolytree`, `IsSingleRootedTree`, `isSingleRootedTree_iff` | `Defs.lean` | Faithful |
| Lemma 1 (`\label{lemma1}`, `main.tex:262–265`) | `unmarkedBall_subset_of_separates`, `not_lemma1_without_separation` | `CactusLemmas.lean` | Repaired (with counterexample) |
| Lemma 2 (`\label{lemma2}`, `main.tex:292–295`) | `exists_cycle_ge_three_mul_of_no_cutVertex`, `not_lemma2_small_dist` | `CactusLemmas.lean` | Repaired (with counterexample) |
| Lemma 3 (`\label{lemma3}`, `main.tex:305–308`) | `exists_pairwise_far_arcs_of_cycles` | `CactusCycleBounds.lean` | Faithful |
| Lemma 4 (`\label{lemma4}`, `main.tex:317–320`) | `lt_burningNumber_of_cycles_ge_three_mul` | `CactusCycleBounds.lean` | Faithful |
| Lemma 5 (`\label{lemma:r2rm1}`, `main.tex:328–331`) | `le_burningNumber_of_pairwise_dist`, `le_burningNumber_of_pairwise_dist_connected` | `Defs.lean` | Faithful |
| Corollary 1 (`\label{cor:r2rm1}`, `main.tex:335–338`) | `succ_le_burningNumber_of_pairwise_dist`, `succ_le_burningNumber_of_pairwise_dist_connected` | `Defs.lean` | Faithful |
| Algorithm 1 (`\label{algo:cactus}`, `main.tex:374–418`) | `BurnGuessCactusOracle`, `burnGuessCactus`, `exists_burnGuessCactus_success` | `CactusRefutationGraph.lean` | Faithful (with sanity witness) |
| Lemma 6 (`\label{lemma6}`, `main.tex:351–366`) | `not_lemma6_burnGuessCactus`, `burningNumber_roseGraph_le`, `rose_isCactus` | `CactusRefutation.lean`, `CactusRefutationStructure.lean` | Refuted on `roseGraph` ($b = 224$) |
| Theorem 1 (`main.tex:369–371`) | `exists_polyTime_cactus_approx_275`, `computableInPolyTime_cactusBurnApprox`, `exists_cactus_burningSeq_approx_275`, `cactusBurnApproxList_length_le_275`, `cactusRDomList_exact` | `PolyTimeCactus.lean`, `CactusApprox.lean` | Proved (stronger $2$-approx via exact DP) |
| Algorithm 2 (`\label{algo:bcut}`, `main.tex:441–471`) | `bCuttingList`, `bCutting_sink_properties` | `PolytreeCore.lean` | Faithful |
| Lemma `lemmabs` (`main.tex:485–489`) | `card_bs_gt_imp_lt_digraphBurningNumber` | `Polytree.lean` | Faithful |
| Algorithm 3 (`\label{algo:lb3}`, `main.tex:498–541`) | `extractCenterStep`, `getCentersPolytreeList`, `polytreeBurnApproxList`, `polytree_literal_guard_fails_P40` | `PolytreeCore.lean`, `Polytree.lean` | Repaired (with counterexample) |
| Lemma `lemmabsd` (`main.tex:544–548`) | `card_bsPrime_gt_imp_lt_digraphBurningNumber` | `Polytree.lean` | Faithful |
| Theorem 2 (`main.tex:556–559`) | `exists_polyTime_polytree_approx_3`, `computableInPolyTime_polytreeBurnApprox`, `exists_polytree_burningSeq_approx_3`, `polytreeBurnApproxList_spec` | `PolyTimeDirected.lean`, `Polytree.lean` | Faithful |
| Theorem 3 (`\label{thm:multiRootedTree}`, `main.tex:566–570`) | `exists_polyTime_arborescence_approx_2`, `computableInPolyTime_arborescenceBurnApprox2`, `exists_arborescence_burningSeq_approx_2`, `arborescenceBurnApprox2List_spec` | `PolyTimeDirected.lean`, `Polytree.lean` | Faithful |
| Lemma `lem:first1` (`main.tex:658–662`) | `card_bs_gt_imp_lt_digraphBurningNumber_arb` | `ArborescenceApprox.lean` | Faithful |
| Algorithms 4–6 (`main.tex:673–787`) | `mergeStepList`, `mergeAndBurnList`, `getCentersSingleRootedList`, `arborescenceBurnApprox1905List`, `getCentersSingleRootedList_spec` | `ArborescenceApprox.lean` | Faithful |
| Lemma `lm:bvertex` (`main.tex:812–816`) | `card_outBall_inter_subpaths_le` | `ArborescenceApprox.lean` | Faithful |
| Lemma `lem:ele` (`main.tex:850–854`) | `lt_digraphBurningNumber_of_card_gt_triangular` | `ArborescenceApprox.lean` | Faithful |
| Theorem 4 (`\label{thm:directedTree}`, `main.tex:873–876`) | `exists_polyTime_arborescence_approx_1905`, `computableInPolyTime_arborescenceBurnApprox1905`, `exists_arborescence_burningSeq_approx_1905`, `arborescenceBurnApprox1905List_spec` | `PolyTimeDirected.lean`, `ArborescenceApprox.lean` | Faithful |
| Concrete non-vacuity witnesses | `witness_nontrivial_cactus`, `witness_nontrivial_polytree`, `witness_nontrivial_arborescence`, `exists_burnGuessCactus_success` | `PolyTimeCactus.lean`, `PolyTimeDirected.lean`, `CactusRefutationGraph.lean` | Verified |

## Module Structure

- `Papers/arxiv_2307_08505/`: Public entry point exporting all 19 submodules.
- `Papers/arxiv_2307_08505/Defs.lean`: Core definitions (`IsCactus`, directed graph burning,
  `IsPolytree`, `IsSingleRootedTree`), Lemma 5, Corollary 1, and in-degree-zero lower bound.
- `Papers/arxiv_2307_08505/CactusBlocks.lean`: Block–cut tree and cycle-block geometry of cacti.
- `Papers/arxiv_2307_08505/CactusLemmas.lean`: Lemmas 1 and 2 with counterexamples and repairs.
- `Papers/arxiv_2307_08505/CactusCycleBounds.lean`: Lemmas 3 and 4 (far cycle arcs and burning
  number lower bound).
- `Papers/arxiv_2307_08505/CactusRefutationGraph.lean`, `CactusRefutationStructure.lean`,
  `CactusRefutation.lean`: Faithful model of Algorithm 1, sanity witness, the $b = 224$ connected
  cactus `roseGraph`, and disproof of Lemma 6 (`not_lemma6_burnGuessCactus`).
- `Papers/arxiv_2307_08505/CactusDP.lean`, `CactusDPCycle.lean`, `CactusPeelWalk.lean`,
  `CactusPeelStep.lean`, `CactusApprox.lean`: Exact ear-peeling cactus $r$-dominating-set DP and
  correctness proof of Theorem 1.
- `Papers/arxiv_2307_08505/PolytreeCore.lean`, `Polytree.lean`: Algorithms 2 and 3, Lemmas
  `lemmabs` and `lemmabsd`, literal-guard counterexample on $P_{40}$, and Theorems 2 and 3.
- `Papers/arxiv_2307_08505/ArborescenceApprox.lean`: Algorithms 4–6, ancestor-chain LCA engine,
  Lemmas `lem:first1`, `lm:bvertex`, `lem:ele`, and Theorem 4.
- `Papers/arxiv_2307_08505/PolyTimeHelpers.lean`, `PolyTimeDirected.lean`, `PolyTimeCactusDP.lean`,
  `PolyTimeCactus.lean`: Multi-tape Turing machine polynomial-time certificates
  (`ComputableInPolyTime`) for Theorems 1–4 on `UGraphInstance` and `DigraphInstance`, plus
  concrete non-degenerate joint-hypothesis witnesses.
