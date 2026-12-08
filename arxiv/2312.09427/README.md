# Formalization of *The doubly asymmetric simple exclusion process, the colored Boolean process, and the restricted random growth model* (`arXiv:2312.09427v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Yuhan Jiang's paper `dasep.tex` (`arXiv:2312.09427v2`), built on `Mathlib`, `TauCeti`, and `PaperLib` and proved entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms and zero open-conjecture hypotheses.

## Formalization Notes

1. **Overlapping interior and wrap-around swap clauses at $n = 2, q = 1$ (Definitions 1.1 & 2.1, Figure 1 left, `dasep.tex:116–162, 313–327`, `arXiv:2312.09427v2`)**:
   - **Boundary discrepancy**: Both Definition 1.1 (`DASEP(n, p, q)`, `dasep.tex:117`) and Definition 2.1 (`CBP(n, p, q)`, `dasep.tex:314`) range over all positive integers $n, p, q$ with $n > q$, which permits $n = 2, q = 1$. When $n = 2$, the interior swap clause ($\mu_k \leftrightarrow \mu_{k+1}$, `dasep.tex:122` / `320`) and the wrap-around swap clause ($\mu_n \leftrightarrow \mu_1$, `dasep.tex:123` / `321`) address the same pair of sites (`Papers.arxiv_2312_09427.state10_swapBondDASEP_zero_and_one`, `Papers.arxiv_2312_09427.word10_swapBondWord_zero_and_one`). Taking the piecewise first-matching clause—matching the single-edge weights $1/6$ and $t/6$ in Figure 1 left (, `dasep.tex:138–161`) for $\mathrm{DASEP}(2, 2, 1)$—yields `Papers.arxiv_2312_09427.dasepPiecewiseFirstMatrix`.
   - **Formalized counterexample (standard Lean axioms only)**: In [`Errata.lean`](Papers/arxiv_2312_09427/Errata.lean), `Papers.arxiv_2312_09427.isStochasticMatrix_dasepPiecewiseFirstMatrix_221`, `Papers.arxiv_2312_09427.isIrreducible_dasepPiecewiseFirstMatrix_221`, `Papers.arxiv_2312_09427.not_cycShift_invariant_dasepPiecewiseFirstMatrix_221`, `Papers.arxiv_2312_09427.dasepPiecewiseFirstPoly_state01_ne_state10`, and `Papers.arxiv_2312_09427.stationary_dasepPiecewiseFirstMatrix_221_ne` prove that `dasepPiecewiseFirstMatrix` at $(n, p, q) = (2, 2, 1)$ and $(u, t) = (1, 1/2)$ satisfies all standing hypotheses yet violates cyclic-shift invariance (Remark 1.2, ) and Theorem 1.4(1): its primitive stationary vector is $(t, 1, u t, u)$, giving $2 \pi(\mathtt{01}) = \pi(\mathtt{10})$ and $\pi(\mathtt{01}) \neq \pi(\mathtt{10})$ (`dasepPiecewiseFirstMatrix_221_offDiag` matches all eight off-diagonal weights of Figure 1 left).
   - **Sharp repair**: Defining the swap contribution as a uniform sum over all $n$ cyclic bonds `(r, (r + 1) mod n)` (`Papers.arxiv_2312_09427.dasepMatrix` and `Papers.arxiv_2312_09427.cbpMatrix` in [`Defs.lean`](Papers/arxiv_2312_09427/Defs.lean)) agrees identically with the piecewise formulas for all $n \ge 3$ (`dasepMatrix_eq_piecewise_of_three_le`, `cbpMatrix_eq_piecewise_of_three_le`, `dasepPiecewiseFirstMatrix_eq_dasepMatrix_of_three_le`), while preserving cyclic invariance (`dasepMatrix_cycShift`, `dasepStationaryPoly_cycShift`), strong lumpability (`isRingStronglyLumpable_dasepMatrix`), and Theorem 1.4 at $n = 2$ (`dasepStationaryPoly_221`, `dasepStationaryPoly_221_state01_eq_state10`, giving primitive stationary vector $(1, 1, u, u)$ on `DASEP(2, 2, 1)`).

## Source & Attribution

- **Title**: *The doubly asymmetric simple exclusion process, the colored Boolean process, and the restricted random growth model*
- **Author(s)**: Yuhan Jiang
- **Copyright**: Copyright © 2023 Yuhan Jiang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09427 (`arXiv:2312.09427v2`, pinned to `arXiv:2312.09427v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, theorems, propositions, corollaries, remarks, tables, concrete examples, and state diagrams in `dasep.tex` (`arXiv:2312.09427v2`) are formalized in `namespace Papers.arxiv_2312_09427` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

In addition, stochasticity, irreducibility, primitive polynomial stationary vectors, lumpings, and homomesy also hold without requiring $1 \le q$ (including the singleton $q = 0$ boundary), and in the proof of Theorem 4.1 (`dasep.tex:570`), equation `(4.3)` prints $q_1^+ + q_1^-$ where the downgrade sum is $q_0^+ + q_0^-$ while the theorem statement itself holds unconditionally for all $n \ge 3$.

## Module Map

| File | Scope | Key Declarations (`Papers.arxiv_2312_09427`) |
| :--- | :--- | :--- |
| [`Papers/arxiv_2312_09427/`](Papers/arxiv_2312_09427/) | Root umbrella export | Re-exports all eight paper submodules |
| [`Defs.lean`](Papers/arxiv_2312_09427/Defs.lean) | State spaces, Young diagrams, fibers, cyclic bonds, covering relations, and $\mathbb{Q}$-algebra transition matrices | `BinaryWord`, `DASEPState`, `RectDiagram`, `CBPState`, `dasepToCBP`, `cbpToRRG`, `partPermSet`, `alignedPermSet`, `card_binaryWord`, `card_alignedPermSet`, `card_partPermSet`, `example_1_3_card`, `dasepMatrix`, `dasepMatrix_cycShift`, `dasepMatrix_eq_piecewise_of_three_le`, `cbpMatrix`, `cbpMatrix_eq_piecewise_of_three_le`, `rrgMatrix` |
| [`Stationary.lean`](Papers/arxiv_2312_09427/Stationary.lean) | Row-stochasticity, irreducibility on $(0, 1]^2$, unique primitive $\mathbb{Z}[u, t]$-stationary vectors, positivity, and cyclic invariance | `isStochasticMatrix_{dasep,cbp,rrg}Matrix`, `isIrreducible_{dasep,cbp,rrg}Matrix`, `dasepStationaryPoly`, `cbpStationaryPoly`, `rrgStationaryPoly`, `{dasep,cbp,rrg}StationaryPoly_eval_pos`, `dasepStationaryPoly_cycShift` |
| [`Lumping.lean`](Papers/arxiv_2312_09427/Lumping.lean) | Strong lumpability chain $\mathrm{DASEP} \to \mathrm{CBP} \to \mathrm{RRG}$, unordered lift, closed-form CBP/RRG polynomials, and fiber proportionality | `isRingStronglyLumpable_dasepMatrix`, `ringLumpedMatrix_dasepMatrix`, `cbpStationaryPoly_apply`, `cbpStationaryPoly_eq_mul_trivialRectDiagram`, `dasepStationaryPoly_toDASEPState_eq`, `sum_alignedPermSet_dasepStationaryPoly`, `example_3_1_{padded,cover}`, `ringLumpedMatrix_unorderedGrowthMatrix`, `isRingStronglyLumpable_cbpMatrix`, `sum_cbpStationaryPoly_eq_choose_mul_rrgStationaryPoly`, `rrgStationaryPoly_eval_div_eq`, `sum_partPermSet_dasepStationaryPoly_eval_div_eq` |
| [`Matchings.lean`](Papers/arxiv_2312_09427/Matchings.lean) | Two-particle recurrences $(a_k), (b_k)$, odd cycle/path matching weight sums, and $(u, t) = (1, 1)$ Hosoya-index OEIS specializations | `dasepSeqA`, `dasepSeqB`, `dasepSeqBInt`, `oddGraphMatchingWeightSum_cycleGraph_one`, `oddGraphMatchingWeightSum_pathGraph_one`, `dasepSeqA_eq_cycleGraph_matchingSum`, `dasepSeqB_eq_pathGraph_matchingSum`, `eval_dasepSeq{A,B}_one_one_values`, `eval_dasepSeq{A,B}_one_one_eq_hosoyaIndex` |
| [`Errata.lean`](Papers/arxiv_2312_09427/Errata.lean) | Explicit $n = 2, q = 1$ overlapping-bond counterexample (`dasepPiecewiseFirstMatrix`) and cyclic-sum resolution | `dasepPiecewiseFirstMatrix`, `dasepPiecewiseFirstMatrix_221_offDiag`, `not_cycShift_invariant_dasepPiecewiseFirstMatrix_221`, `stationary_dasepPiecewiseFirstMatrix_221_ne`, `dasepStationaryPoly_221`, `dasepStationaryPoly_221_state01_eq_state10` |
| [`TwoParticle.lean`](Papers/arxiv_2312_09427/TwoParticle.lean) | $p = 1$ uniform stationary law, $q = 1$ pure $u$-power law, and exact $\mathrm{DASEP}(n, 2, 2)$ stationary polynomial formula ($n \ge 3$) | `dasepStationaryPoly_p_one`, `stationary_eq_uniform_p_one`, `dasepStationaryPoly_q_one`, `twoParticleOddPoly`, `twoParticleEvenPoly`, `dasepStationaryPoly_twoParticle_odd`, `dasepStationaryPoly_twoParticle_even`, `dasepStationaryPoly_{odd,even}_{one_one,one_two,two_one,two_two}` |
| [`Examples.lean`](Papers/arxiv_2312_09427/Examples.lean) | Concrete Table 1, Example 1.6, Figure 1 right, Figure 2, and Figure 3 verifications for $\mathrm{DASEP}$, $\mathrm{CBP}$, and $\mathrm{RRG}$ | `table1_dasep322`, `table1_dasep422`, `example_1_6_dasep322`, `example_1_6_dasep422`, `figure_1_right_dasep322`, `figure_2_cbp322`, `figure_3_rrg22` |
| [`Homomesy.lean`](Papers/arxiv_2312_09427/Homomesy.lean) | Section 5 $S_q$ particle action and $S_n$ site action generalized polynomial homomesy, $u = 1$ group homomesy, and non-vacuity checks | `particlePerm`, `ParticleAction.instMulActionParticlePerm`, `SiteAction.instMulActionSitePerm`, `orbit_particlePerm_eq`, `isPolynomialHomomesic_particlePerm`, `orbit_sitePerm_eq`, `isPolynomialHomomesic_sitePerm`, `isGroupHomomesic_{particle,site}Perm_eval_one`, `nonvacuity_dasep322_{particle,site}` |

## Reusable Library Foundations (`PaperLib`)

Domain-general constructions developed for this formalization live in `PaperLib` under standard Lean axioms:
- `PaperLib.Combinatorics.Young.RowLens`: finite row-length constructors `YoungDiagram.ofRowLensFin` for rectangular Young diagrams.
- `PaperLib.Combinatorics.OrderedTuplePartition.Basic`: ordered tuple partitions and multinomial cardinality (`OrderedTuplePartition`, `card_orderedTuplePartition`).
- `PaperLib.Combinatorics.Domination.Basic`: graph matching finsets and Hosoya indices (`SimpleGraph.matchingFinsets`, `SimpleGraph.hosoyaIndex`).
- `PaperLib.Probability.MarkovChain.AlgebraicChain`: commutative-semiring tree weights, algebraic Markov Chain Tree Theorem, semiring strong lumpability and intertwining, irreducible cross-proportionality, and unique primitive $\mathbb{Z}[X_1, \dots, X_m]$-stationary polynomial vectors.
- `PaperLib.Combinatorics.Enumerative.Homomesy`: finite-orbit averages, Propp–Roby cyclic/group homomesy, generalized polynomial homomesy, equivariant transport, and non-vacuity witnesses.

## Source-to-Lean Result Index

| Source Item (`dasep.tex`) | Lean Formalization (`Papers.arxiv_2312_09427`) |
| :--- | :--- |
| Definition 1.1 (`dasep.tex:116–130`), Remark 1.2 (`remark:cyclic`) | `DASEPState`, `dasepMatrix`, `isStochasticMatrix_dasepMatrix`, `isIrreducible_dasepMatrix`, `dasepStationaryPoly`, `dasepMatrix_cycShift`, `dasepStationaryPoly_cycShift` |
| Figure 1 left & right (`fig:dasep221322`, `dasep.tex:136–221`) | `dasepPiecewiseFirstMatrix_221_offDiag` (Errata), `figure_1_right_dasep322` (Examples) |
| Fiber cardinalities & Example 1.3 (`dasep.tex:224–231`) | `card_binaryWord`, `card_alignedPermSet`, `card_partPermSet`, `example_1_3_card` |
| Theorem 1.4 (`thm:main`, `dasep.tex:233–247`) | `dasepStationaryPoly_toDASEPState_eq`, `sum_alignedPermSet_dasepStationaryPoly`, `sum_alignedPermSet_dasepStationaryPoly_multinomial` |
| Table 1 (`tab:3&4`) & Example 1.6 (`dasep.tex:253–290`) | `table1_dasep322`, `table1_dasep422`, `example_1_6_dasep322`, `example_1_6_dasep422` |
| Corollary 1.7 (`cor:restricted`, `dasep.tex:295–298`) | `sum_partPermSet_dasepStationaryPoly_cross_mul_eq`, `sum_partPermSet_dasepStationaryPoly_eval_div_eq` |
| OEIS A082762 & A084326 (`dasep.tex:300–303`) | `eval_dasepSeqA_one_one_values`, `eval_dasepSeqB_one_one_values`, `eval_dasepSeq{A,B}_one_one_eq_hosoyaIndex` |
| Definition 2.1 (`def:cBp`), Definition 2.2 (`def:lumping`), Figure 2 (`fig:omega322`) | `CBPState`, `cbpMatrix`, `cbpStationaryPoly`, `ProbabilityTheory.IsRingStronglyLumpable`, `figure_2_cbp322` |
| Theorem 2.3 (`thm:relationship`), Proposition 2.4 (`prop:lumping`), Corollary 2.5 | `isRingStronglyLumpable_dasepMatrix`, `ringLumpedMatrix_dasepMatrix`, `isStationaryMeasure_ringLumpedDist_dasepToCBP`, `cbpStationaryPoly_mul_sum_alignedPermSet_eq` |
| Theorem 2.6 (`thm:equal`, `eq:thmequal`, `dasep.tex:378–388`) | `cbpStationaryPoly_trivialRectDiagram_eq`, `cbpStationaryPoly_eq_mul_trivialRectDiagram` |
| Covering relations, Example 3.1, Definition 3.2, Figure 3 / Remark 3.2 | `partCoverUp`, `partCoverDown`, `example_3_1_{padded,cover}`, `rrgMatrix`, `UnorderedBoxTuple`, `unorderedGrowthMatrix`, `ringLumpedMatrix_unorderedGrowthMatrix`, `figure_3_rrg22` |
| Theorem 3.3 (`2ndlumping`), Corollary 3.4, Theorem 3.5 (`thm:multinomial`) | `isRingStronglyLumpable_cbpMatrix`, `ringLumpedMatrix_cbpMatrix`, `sum_cbpStationaryPoly_eq_choose_mul_rrgStationaryPoly`, `rrgStationaryPoly_eval_div_eq` |
| $p = 1$ and $q = 1$ boundary specializations (`dasep.tex:530–531`) | `dasepStationaryPoly_p_one`, `stationary_eq_uniform_p_one`, `dasepStationaryPoly_q_one` |
| Theorem 4.1 (`thm:n22`, `dasep.tex:535–599`) | `dasepStationaryPoly_twoParticle_odd`, `dasepStationaryPoly_twoParticle_even`, plus all odd/even row and pattern specializations |
| Figures 4–5 (`C3`, `L3`) & Remark 4.2 (`eq:ak`, `eq:bk`) | `oddGraphMatchingWeightSum_cycleGraph_one`, `oddGraphMatchingWeightSum_pathGraph_one`, `dasepSeqA_eq_cycleGraph_matchingSum`, `dasepSeqB_eq_pathGraph_matchingSum` |
| Definitions 5.1–5.2, Corollaries 5.3–5.4 (`dasep.tex:639–671`) | `Combinatorics.IsPermHomomesic`, `Combinatorics.IsPolynomialHomomesic`, `isPolynomialHomomesic_particlePerm`, `isPolynomialHomomesic_sitePerm`, `isGroupHomomesic_{particle,site}Perm_eval_one` |
