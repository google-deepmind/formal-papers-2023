# A Verified Cost Analysis of Joinable Red-Black Trees (`arXiv:2309.11056`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Runming Li, Harrison Grodin, and Robert Harper,
*A Verified Cost Analysis of Joinable Red-Black Trees* (`arXiv:2309.11056`).
All definitions, algorithms, lemmas, and theorems in the paper are formalized unconditionally
under standard Lean axioms with zero `sorry`s.

## Source & Attribution

- **Title**: *A Verified Cost Analysis of Joinable Red-Black Trees*
- **Author(s)**: Runming Li, Harrison Grodin, Robert Harper
- **Copyright**: Copyright © 2023 Runming Li, Harrison Grodin, Robert Harper (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11056 (`arXiv:2309.11056v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Upstream Libraries

The formalization embeds the sequential-and-parallel work/span cost model of **calf**
(Niu et al., 2022, §6) directly on top of `Cslib.Algorithms.Lean.TimeM` parameterized by the
additive/parallel `WorkSpan` cost monoid, uses `Mathlib.Data.Tree.Basic` (`BinaryTree`) to
relate indexed trees to uncolored binary trees, and uses `Mathlib.Data.Nat.Log` (`Nat.clog`)
together with `Mathlib.Analysis.SpecialFunctions.Log.Base` (`Real.logb`, `Real.natCeil_logb_natCast`)
to prove both natural-number and real-logarithm formulations of the logarithmic size-height
and cost bounds.

All declarations live in `namespace Papers.arxiv_2309_11056` and are exported via
`Papers/arxiv_2309_11056/`:

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2309_11056/CostModel.lean` | `WorkSpan`, `CostM` (`TimeM WorkSpan`), `step`, `parComp`, `IsBounded`, `OrderedSeq` (§1.2, `fig:seq-sig`, `fig:seq-sig-cbpv`). |
| `Papers/arxiv_2309_11056/Defs.lean` | `Color`, `IRBT` (`code:irbt`), `RBT`, `ARRBT` (`code:arrbt`), symmetric `ALRBT`, invariant-4 path verification, and `2n + 1` height bound (§1.1, §2). |
| `Papers/arxiv_2309_11056/Join.lean` | `joinRight` (`alg:join-right`), symmetric `joinLeft`, `joinIndexed`/`join` (`alg:join`), `rbtOrderedSeq`, Lemmas 2.1–2.2, and Theorem 2.3 (§2.1–§2.2). |
| `Papers/arxiv_2309_11056/CostAnalysis.lean` | Theorems 3.1–3.2, Lemmas 3.3–3.4, and Theorem 3.5 in both `Nat.clog` and `Real.logb` floor/ceil forms (§3.1–§3.2). |
| `Papers/arxiv_2309_11056/Sequences.lean` | Generic `seqSum` (`alg:sum`), `seqMap`, `seqReverse` (`code:seq-examples`), `seqSplit`, `seqInsert`, `seqUnion` (`fig:seq-more-examples`), Theorem 4.1 (`sum/bounded`), and concrete figure witnesses (§4). |

## Source-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2309_11056` |
| :--- | :--- |
| Sequence signature (`fig:seq-sig`, L547; `fig:seq-sig-cbpv`, L722) | `OrderedSeq`, `rbtOrderedSeq` |
| Indexed RBTs (`code:irbt`, L783) | `Color`, `IRBT`, `RBT`, `IRBT.mem_pathBlackCounts_eq`, `IRBT.height_le_two_mul_bheight_add_one` |
| Almost-right RBTs (`code:arrbt`, L1075) & symmetric dual | `ARRBT`, `ALRBT` |
| Algorithm 1: `Join` (`alg:join`, L824) | `joinIndexed`, `join` |
| Lemma 2.1 (`lem:join`, L1087) | `join_valid` |
| Algorithm 2: `JoinRight` (`alg:join-right`, L1111) & symmetric `JoinLeft` | `joinRight`, `joinLeft` |
| Lemma 2.2 (`lem:left-black-red`, `lem:left-black`, `lem:left-red`, L1182) | `joinRight_black_isValid`, `joinRight_red_arrbt`, `joinLeft_black_isValid`, `joinLeft_red_alrbt` |
| Theorem 2.3 (`thm:bheight-bound`, L1231) | `join_bheight_bound` |
| Theorem 3.1 (`thm:cost-joinRight-is-bounded`, `joinRight/is-bounded`, L1253) | `joinRight_isBounded`, `joinRight_isBounded_black`, `joinRight_isBounded_red`, `joinLeft_isBounded` |
| Theorem 3.2 (`thm:cost-join-is-bounded`, `join/is-bounded`, L1301) | `join_isBounded` |
| Lemma 3.3 (`lem:nodes-upper-bound`, `nodes/upper-bound`, L1315) | `nodes_upper_bound`, `irbt_nodes_upper_bound`, `nodes_upper_bound_real` |
| Lemma 3.4 (`nodes/lower-bound`, L1320) | `nodes_lower_bound`, `irbt_nodes_lower_bound`, `nodes_lower_bound_real` |
| Theorem 3.5 (`join/is-bounded/nodes`, L1327) | `join_isBounded_nodes`, `join_isBounded_nodes_real` |
| Algorithm 3: `Sum` (`alg:sum`, L1359) | `seqSum`, `rbtSum` |
| Theorem 4.1 (`sum/bounded`, L1385) | `rbtSum_isBounded`, `rbtSum_isBounded_real`, `rbtSum_ret_eq`, `rbtSum_work_eq`, `rbtSum_span_le_bheight` |
| Sample sequence & finite-set functions (`code:seq-examples`, L565; `fig:seq-more-examples`, L1540) | `seqMap`, `seqReverse`, `seqSplit`, `seqInsert`, `seqUnion` |
| Paper figures & concrete witnesses (`fig:rbt-example`, `fig:rbts-smaller-join`, `fig:join-equal`, `fig:join-violation`) | `witness_figSmallerJoin`, `witness_figJoinEqual`, `witness_figJoinViolation`, `witness_join_and_sum_nondegenerate` |

## Implementation Notes

- In `alg:join-right` (Cases III and IV, `main.tex:1141,1148`), the pseudocode writes
  `black(t_{2,1}, a_2, t_{2,2})` and `black(t_{1,2,1}, a_{1,2}, t_{1,2,2})` as shorthand for
  black-colored subtrees without destructing their children. In Lean, matching on the color index
  `y₂ = .black` and `y₁₂ = .black` handles both `IRBT.leaf` (when `n₂ = 0`) and `IRBT.black`
  uniformly.
- The symmetric `JoinLeft` branch (`n₁ < n₂`), elided in `alg:join`, is implemented and verified
  in full alongside `JoinRight` using the dual type `ALRBT`, so `join_valid`, `join_bheight_bound`,
  `join_isBounded`, and `join_isBounded_nodes` hold unconditionally for all pairs of red-black trees.
- In `fig:seq-more-examples` (`main.tex:1562-1570`, explicitly marked as unverified future work in
  §4.2), `seqUnion` wraps the base-case identity in `pure` and passes the bound pivot `a` to
  `S.join`.
