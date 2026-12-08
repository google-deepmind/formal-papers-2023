# Mutually avoiding Eulerian circuits (`arXiv:2304.11021`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Grahame Erskine, Terry Griggs, Robert Lewis, and James Tuite,
*Mutually avoiding Eulerian circuits* (`arXiv:2304.11021`, 2023), verified without `sorry`
strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero new
megatheorems.

## Source & Attribution

- **Title**: *Mutually avoiding Eulerian circuits*
- **Author(s)**: Grahame Erskine, Terry Griggs, Robert Lewis, James Tuite
- **Copyright**: Copyright © 2023 Grahame Erskine, Terry Griggs, Robert Lewis, James Tuite (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11021 (`arXiv:2304.11021v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Open Conjecture Formulation

Every compiled mathematical definition, lemma, theorem, corollary, observation, example, and TikZ
diagram witness in `Eulerian.tex` (Sections 1–6) is formalized in
`namespace Papers.arxiv_2304_11021` on top of canonical `SimpleGraph` and `IsEulerianGraph`
carriers from `Mathlib` and `PaperLib.Combinatorics.SimpleGraph.AvoidingEulerian`.

- All proved theorems depend solely on standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`), with zero external megatheorems. In Section 4, Theorem `thm:ba3` (`theorem_ba3`,
  stated without proof in `Eulerian.tex:585-589`) is proved in full via `MinimalGammaTours.lean`
  and `MinimalBa3.lean`.
- In Section 6, the open conjecture Problem `prob:Kstar` (`Eulerian.tex:910-912`) is formalized as
  an explicit `Prop` definition `Papers.arxiv_2304_11021.CrownAvoidanceConjecture` together with
  its proved `r = 2, 3` base cases (`crownAvoidanceConjecture_base_cases`). Exhaustive computer
  enumeration tables (`tab:small` in Section 1 and `tab:ind4reg` in Section 5) and open research
  problems are outside theorem scope, while the specific named graphs and parity/degree remarks in
  the text are formalized directly.
- See [Formalization Notes](#formalization-notes) for source correspondence notes.

## Module Map

### Shared Library Prerequisite (`PaperLib`)

- `PaperLib/Combinatorics/SimpleGraph/AvoidingEulerian.lean`
  - Defines `SimpleGraph.AreAvoidingWalks`, `SimpleGraph.IsAvoidingPair`,
    `SimpleGraph.MutuallyAvoidingEulerian`, `SimpleGraph.avoidingCircuitCounts`,
    `SimpleGraph.vertexAvoidanceIndex`, `SimpleGraph.avoidanceIndex`,
    `SimpleGraph.meanAvoidanceIndex`, `SimpleGraph.IsDoublyEulerian`,
    `SimpleGraph.IsSaturatedEulerian`, and `SimpleGraph.edgeExcess`, together with isomorphism,
    bipartite parity, and degree upper-bound lemmas.

### Paper Modules (`Papers/arxiv-2304.11021`)

- `Papers/arxiv_2304_11021/`: root umbrella importing all modules below.
- `Papers/arxiv_2304_11021/Defs.lean`: paper graph families (`consecutiveCirculant`,
  `completeMinusTrianglesGraph`, `cycleComplementGraph`, `doubledCycleComplement`,
  `multipartite4And6Cycle`, `gammaGraph`, `lambdaGraph`, `doubledCirculantGraph`) and explicit
  TikZ diagram graphs.
- **Section 2 (`sec:maximal`)**:
  - `MaximalBounds.lean`: `oddnvaln_one`, `evennvaln_two`, order-8 4-regular witnesses
    (`doublyOrder8_a..e`, `complementCube`).
  - `MaximalOdd3Mod6.lean`: `thm_3mod6` ($n \equiv 3 \pmod 6$).
  - `MaximalOddSmall.lean`, `MaximalOddBlocks.lean`, `MaximalOdd.lean`: `thm_oddncirc`
    (odd $n \ge 9$, small orders $9 \le n \le 21$ and general circulant block construction
    $n \ge 23$).
  - `MaximalEvenZero.lean`, `MaximalEvenZeroInd.lean`: `thm_max0mod4_proof1`,
    `thm_max0mod4_proof2`, `completeEquipartiteGraph_avoidanceIndex` ($= 3$), `thm_max0mod4`
    ($n \equiv 0 \pmod 4$).
  - `MaximalEvenMult.lean`, `MaximalEven.lean`: `thm_max2mod4_proof1`, `thm_max2mod4_proof2`,
    `example_max2mod4_m4`, `thm_max2mod4` ($n \equiv 2 \pmod 4$).
- **Section 3 (`sec:bipartite`)**:
  - `Bipartite.lean`: `exists_avoidingPair_of_k32` (`lem:bipgeneral`),
    `isDoublyEulerian_completeBipartiteGraph` (`thm:bipeven`),
    `not_isDoublyEulerian_completeBipartiteGraph_two` ($K_{2,2s}$),
    `isDoublyEulerian_crownGraph_odd` (`thm:bipodd`), and `not_isDoublyEulerian_crownGraph_three`
    ($K^*_{3,3} \simeq_g C_6$).
- **Section 4 (`sec:minimal`)**:
  - `Minimal.lean`: edge-excess $\xi \in \{0,1,2\}$ structure and impossibility results
    (`excess_zero_eulerian_structure`, `excess_one_eulerian_structure`,
    `excess_two_eulerian_dichotomy`, `excess_two_single_deg6_not_doublyEulerian`),
    `excessOneExample_props`, `excessTwoSingleHexExample_props`, and $\Gamma(a,b,c,d)$ walk API.
  - `MinimalGammaTours.lean`, `MinimalBa3.lean`: `lemma_abc3`, `lemma_ca1`, `theorem_a0`,
    `theorem_a1b4`, and full unconditional proof of `theorem_ba3`.
  - `MinimalWitnesses.lean`: `minimalOrder8_a_iso_gammaGraph`, `minimalOrder8_a_props`,
    `minimalOrder8_b_props`, `order9Excess3_a_props`, `order9Excess3_b_props`.
- **Sections 5 & 6 (`sec:index`, `sec:summary`)**:
  - `AvoidanceBounds.lean`: `lemma_avbounds` parts `(i)`–`(iii)` and walk-splicing API.
  - `AvoidanceIndexBipartite.lean`: `avoidanceIndex_completeBipartite_even` (`thm:K2s2s`),
    `avoidanceIndex_completeBipartite_unbalanced`, `meanAvoidanceIndex_completeBipartite_unbalanced`
    (`thm:K2r2s`), $K_{6,6}$ and $K_{4,6}$ zigzag square checks.
  - `AvoidanceIndexMultipartite.lean`: `avoidanceIndex_completeEquipartite_even`
    (`cor:multipartite`).
  - `AvoidanceSaturation.lean`: $K^*_{5,5}$ ($\mathrm{av} = 4$), $K^*_{7,7}$ ($\mathrm{av} = 6$), order-12
    Cayley and non-vertex-transitive (`k66MinusC8C4`) saturated graphs, and order-13 non-bipartite
    saturated circulant.
  - `AvoidanceCutVertex.lean`, `AvoidanceFourRegular.lean`: `order12FourRegInd1_avoidanceIndex_eq_one`
    and `thm_4regind1` ($\forall n \ge 5$).
  - `AvoidanceIndex.lean`: `not_isSaturatedEulerian_two`, `thm_gendoub`, 6-regular bounds,
    `CrownAvoidanceConjecture` (`prob:Kstar`), `odd_bipartite_isDoublyEulerian_three_le_edgeExcess`,
    and `lambdaGraph_not_isDoublyEulerian_of_odd`.

## Formalization Notes

All compiled theorem, lemma, corollary, observation, example, and diagram-witness statements in
`Eulerian.tex` (`arXiv:2304.11021`) hold faithfully as formalized
under standard Lean axioms.

*Minor typographical note (no false theorem or refutation)*: in Section 2, Table `table:333`
(`Eulerian.tex:309`) prints Block `2f+2` twice in the `Circuit C_2` column for edge generator `f`
(vertex pair `(f+1, 1)`), whereas the formal construction in Table `table:331`
(`Eulerian.tex:242-258`) is sound as written (`MaximalOddBlocks.lean` and `MaximalOdd.lean`
directly verify that `C_1` and `C_2` defined by Table `table:331` are Eulerian and avoiding,
establishing Theorem `thm:oddncirc` unconditionally).
