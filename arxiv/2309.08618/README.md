# Superpositioner -- A Non-Logical Computation Model (`arXiv:2309.08618v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, examples, truth tables, structural
properties, and complete-expression lemma of Chuyu Xiong, *"Superpositioner -- A non-logical
computation model"* (`arXiv:2309.08618v1`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

The source preprint is written in Chinese under the title *"叠加体 -- 一种非逻辑的计算模型"*. All
Lean 4 declarations and documentation are written in English inside
`namespace Papers.arxiv_2309_08618`, with a 1-to-1 correspondence to the original Chinese
section and statement labels (`定义 3.1`–`定义 3.3`, `例 3.1`–`例 3.6`, `表 1`–`表 3`,
`定义 4.1`–`定义 4.4`, `例 4.1`–`例 4.2`, and `引理 4.5`). Sections 5 and 6 of the preprint
consist of conceptual discussion regarding potential cognitive/AI applications and physical
realization without additional mathematical theorem statements.

## Source & Attribution

- **Title**: *Superpositioner -- A non-logical computation model*
- **Author(s)**: Chuyu Xiong
- **Copyright**: Copyright © 2023 Chuyu Xiong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08618v1 (`arXiv:2309.08618v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure & Source Correspondence

All modules live under `Papers/arxiv_2309_08618/` on canonical `Cslib.BitString`,
`Cslib.BooleanFunction`, and `PMF` carriers:

- **`Papers/arxiv_2309_08618/Defs.lean`** — Core definitions and concrete superpositioners:
  - `Superpositioner`, `Superpositioner.scale` (`定义 3.1`, `content.tex:47-57`).
  - `reflexiveSuperpositioner`, `yinYangSuperpositioner`, `yangYangSuperpositioner`,
    `yinYinSuperpositioner`, `negYinYangSuperpositioner`, `pqrSuperpositioner`, `shengKe`,
    `wuXingSuperpositioner` (§2 Eqs. (1)–(3), `content.tex:30-34`; `例 3.1`,
    `content.tex:61-84`).
  - `Superpositioner.stepMap`, `Superpositioner.zeroMap`, `Superpositioner.evalSchedule`,
    `ReentrySeq`, `ExtendedReentrySeq`, `Superpositioner.evalConfig`, `Superpositioner.dispose`,
    `Superpositioner.intrinsicFunctionsAt`, `Superpositioner.intrinsicFunctions`,
    `Superpositioner.stateMaps` (`定义 3.2`, `定义 3.3`, `定义 4.2`;
    `content.tex:89-103, 182-187, 220-223`).
  - `Dispositioner`, `Dispositioner.outputDistribution`, `Dispositioner.evalAt` (`定义 3.3`,
    `content.tex:182-187`).
  - `ConceivingSpace`, `ConceivingSpace.HostsSuperpositioner`, `Superpositioner.construct`,
    `Superpositioner.constructedFunctions`, `ParamBooleanFunction`,
    `paramBooleanFunctionUncurriedEquiv` (`定义 4.1`, `定义 4.3`, `定义 4.4`;
    `content.tex:210-213, 231-237, 250-253`).
- **`Papers/arxiv_2309_08618/IntrinsicStructure.lean`** — General structural theorems:
  - `Superpositioner.exists_reentrySeq_head_eq_of_mem`,
    `Superpositioner.intrinsicFunctions_eq_iUnion_intrinsicFunctionsAt`,
    `Superpositioner.intrinsicFunctions_eq_stateMap_coords` (equivalence of `定义 3.2` and
    `定义 4.2`), and `Superpositioner.range_disposeExt_eq_intrinsicFunctions`.
  - `infinite_reentrySeq`, `card_booleanFunction`, `Superpositioner.finite_intrinsicFunctions`,
    `Superpositioner.ncard_intrinsicFunctions_le` (`content.tex:105, 221`).
  - `Dispositioner.support_outputDistribution_subset` and `Dispositioner.exists_of_support_subset`
    (`content.tex:182-200`).
- **`Papers/arxiv_2309_08618/Examples.lean`** — Concrete superpositioner proofs and truth tables:
  - `univ_booleanFunction_one`, `card_booleanFunction_one` (`例 3.1`, `content.tex:63`).
  - `reflexiveSuperpositioner_dispose_of_odd`, `reflexiveSuperpositioner_dispose_of_even`,
    `table1_reflexiveSuperpositioner`, `reflexiveSuperpositioner_intrinsicFunctions`,
    `reflexiveSuperpositioner_ncard_intrinsicFunctions`,
    `reflexiveSuperpositioner_bernoulli_dispositioner` (`例 3.2`, `表 1`, `例 3.5`;
    `content.tex:109-123, 191-193`).
  - `table2_yinYangSuperpositioner`, `yinYangSuperpositioner_intrinsicFunctionsAt_zero`,
    `yinYangSuperpositioner_intrinsicFunctionsAt_one`, `yinYangSuperpositioner_ncard_per_node`,
    `yinYangSuperpositioner_intrinsicFunctions`,
    `yinYangSuperpositioner_ncard_intrinsicFunctions`, `yinYangSuperpositioner_sliding_chain`,
    `yangYangSuperpositioner_intrinsicFunctions`, `yangYangSuperpositioner_counts`,
    `yinYinSuperpositioner_intrinsicFunctions` (`例 3.3`, `表 2`, `例 3.6`;
    `content.tex:125-143, 175-176, 196-200`).
  - `pqrSuperpositioner_order_sensitivity`, `pqrSuperpositioner_symbolic_maps`,
    `table3_pqrSuperpositioner`, `pqrSuperpositioner_node_zero_examples` (`例 3.4`, `表 3`;
    `content.tex:87, 145-167`).
  - `shengKe_laws`, `wuXingSuperpositioner_equations`, `wuXingSuperpositioner_cyclic_equivariance`
    (`例 3.1`, `content.tex:75-84`).
  - `reflexiveSuperpositioner_constructedFunctions`,
    `yinYangSuperpositioner_constructedFunctions` (`例 4.1`, `content.tex:242-246`).
- **`Papers/arxiv_2309_08618/CompleteExpression.lean`** — Parameterized Boolean functions and
  complete expression:
  - `exampleParamAndXor`, `exampleParamAndXor_false`, `exampleParamAndXor_true`,
    `exampleParamAndXor_complete_expression_yinYang` (`例 4.2`, `content.tex:255-259`).
  - `complete_expression_scale_two_pow`, `lemma_4_5_complete_expression`,
    `complete_expression_via_zero_readout`, `not_forall_const_config_complete_expression`,
    `exampleParamAndXor_slices_ne`, `exists_conceivingSpace_containing_all_slices`,
    `exists_nontrivial_hosted_conceivingSpace` (`引理 4.5`, `content.tex:261-265`).

## Formalization Notes

- **Yang-Yang intrinsic function count (`content.tex:143`, `arXiv:2309.08618v1`)**: In the prose
  remark following `例 3.3`, the Yang-Yang superpositioner ($f_1(b_1, b_2) = b_1 \land b_2$,
  $f_2(b_1, b_2) = b_1 \land b_2$) is described as having 4 intrinsic functions. As proved in
  `Papers.arxiv_2309_08618.yangYangSuperpositioner_counts` and
  `Papers.arxiv_2309_08618.yangYangSuperpositioner_intrinsicFunctions`, its transformation
  monoid on $B^2$ has 4 distinct maps and nodes $b_1$ and $b_2$ each admit 2 intrinsic functions
  ($\{b_1, b_1 \land b_2\}$ and $\{b_2, b_1 \land b_2\}$, totaling $2 + 2 = 4$ node-indexed
  pairs), while their union across nodes has 3 distinct Boolean functions
  ($\{b_1, b_2, b_1 \land b_2\}$) because $b_1 \land b_2$ is shared by both nodes.
- **Node-indexed readout in the proof of `引理 4.5` (`content.tex:264`, `arXiv:2309.08618v1`)**: The
  statement of `引理 4.5` (`content.tex:261-263`) holds unconditionally as written and is proved
  in `Papers.arxiv_2309_08618.lemma_4_5_complete_expression`. In the printed proof
  (`content.tex:264`), writing a single unindexed configuration $S_{p_i} = (0)$ without recording
  which coordinate $i \in \{1, \ldots, 2^J\}$ is read out would yield a single parameter-independent
  function whenever $\varphi$ has two distinct parameter slices
  (`Papers.arxiv_2309_08618.not_forall_const_config_complete_expression` and
  `Papers.arxiv_2309_08618.exampleParamAndXor_slices_ne`). Indexing the readout node by
  $i = \mathrm{equivFin}(p) \in \mathrm{Fin}\,2^J$ realizes every slice both via the length-1
  reentry configuration $S_p = (i)$ on `projectionSuperpositioner (2 ^ J)`
  (`Papers.arxiv_2309_08618.complete_expression_scale_two_pow`) and via node-$i$ identity
  readout `ExtendedReentrySeq.zero i` on any scale-$2^J$ superpositioner
  (`Papers.arxiv_2309_08618.complete_expression_via_zero_readout`).
