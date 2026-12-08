# Formalization of *Dual of the Hopf Algebra Consisting of the Adjacency Matrices* (`arXiv:2309.05009v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhou Mai, *Dual of the Hopf Algebra Consisting of the Adjacency Matrices*
(`arXiv:2309.05009v1`, `main.tex`).

## Source & Attribution

- **Title**: *Dual of the Hopf Algebra Consisting of the Adjacency Matrices*
- **Author(s)**: Zhou Mai
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2309.05009 (`arXiv:2309.05009v1`); arXiv math-ph (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope & Verification Summary

- **Axiom profile**: Every declaration across all 28 modules in `Papers/arxiv_2309_05009/` and the
  export barrel [`Papers/arxiv_2309_05009/`](Papers/arxiv_2309_05009/) is proved with zero
  `sorry`s strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`),
  with **zero megatheorems**, **zero conjecture axioms**, and **zero preprint axioms**.
- **Full paper coverage (Sections 2–4)**: Every compiled definition, construction, lemma,
  proposition, theorem, corollary, and remark in `arXiv:2309.05009v1` is formalized inside
  `namespace Papers.arxiv_2309_05009` on canonical `Mathlib`, `TauCeti`, and `PaperLib`
  carriers (`Matrix.IsSymm`, `SimpleGraph`, `Finpartition`, `MonoidAlgebra`, `Coalgebra`,
  `Bialgebra`, `HopfAlgebra`, `DirectSum`, `Module.Dual`, `UniversalEnvelopingAlgebra`,
  `SymmetricAlgebra`). Both the unextended (`HAdj`, `M_{adj}(+∞, ℕ)`) and extended
  (`HAdjExt`, `M_{adj}(+∞, ℕ)_{(e)}`) adjacency-matrix settings are formalized.
- **Unconditional Cartier–Milnor–Moore theorem**: The paper's citation of the Cartier–Milnor–Moore
  theorem (`main.tex`:4301–4313) is proved unconditionally over `ℂ` (`milnorMooreBialgEquiv` and
  `milnorMooreDualBialgEquiv` in `InsertionMilnorMoore.lean`) via PBW symmetrization and
  injectivity of the symmetric-to-primitive map, alongside the direct polynomial-generation proof
  (`prop_adjoin_primitive_eq_top`).
- **Source discrepancies & repairs**: Eight repairable statement discrepancies in `arXiv:2309.05009v1`
  are proven via concrete standard-Lean-axioms-only counterexamples (`ErrataSection2.lean`,
  `ErrataQuotient.lean`, `ErrataHopfLit.lean`, `ErrataHopfP4.lean`, `ErrataDual.lean`) and
  documented in [Formalization Notes](#formalization-notes). Every main-pipeline theorem and downstream construction
  uses the sharp repaired formulation.

---

## Module Map

Root barrel: [`Papers/arxiv_2309_05009/`](Papers/arxiv_2309_05009/) (exports all 28 modules below).

### Section 2.1 — Adjacency Matrices, Orbits, Submatrices, and Connectivity
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2309_05009/Defs.lean) | `SymMat`, `AdjMatrix`, `ExtSymMat`, `ExtAdjMatrix`, `SymMat.supportGraph`, `SymMat.NoIsolated`, `SymMat.IsConn`, `elemAdj`, `closure_elemAdj_eq_top`, `multiIndexAppend` |
| [`Isomorphism.lean`](Papers/arxiv_2309_05009/Isomorphism.lean) | `MatrixIso`, `ExtMatrixIso`, `SymMat.Aut`, `SymMat.autCard`, `AdjClass`, `ConnClass`, `ExtAdjClass`, `instFiniteDegreeSlice` |
| [`Submatrix.lean`](Papers/arxiv_2309_05009/Submatrix.lean) | `PartialPartition`, `PartialPartition.Refines`, `SymMat.submat`, `SymMat.submatHom`, `SymMat.extendZeroHom`, `SymMat.submatNestedIso` |
| [`Connectivity.lean`](Papers/arxiv_2309_05009/Connectivity.lean) | `IsDef22Connected`, `isDef22Connected_iff_isConn`, `cor_2_3_refines_of_subset`, `SymMat.compFinpartitionIso`, `cor_2_1_disconnected_iff_finpartition`, `prop_2_2_disconnected_decomp`, `cor_2_2_closure_connClass`, `cor_2_2_ext_closure_isConn` |
| [`ComponentMonoid.lean`](Papers/arxiv_2309_05009/ComponentMonoid.lean) | `SymMat.compFinsupp`, `AdjClass.decompMulEquiv` (`AdjClass ≃* Multiplicative (ConnClass →₀ ℕ)`), `AdjClass.compCount` |

### Section 2.2 — Quotient Matrices and Admissible Refinements
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`Quotient.lean`](Papers/arxiv_2309_05009/Quotient.lean) | `SingleQuotVert`, `BlockQuotVert`, `SymMat.contractSingle`, `SymMat.contractBlocks`, `ExtSymMat.contractSingle`, `ExtSymMat.contractBlocks`, `ExtSymMat.finSubmat`, `quotMatrix`, `lemma_2_1_submat_contractSingle`, `prop_2_3_permAct_contractSingle`, `cor_2_4_ext_permAct_contractSingle`, `prop_2_5_contractBlocks_isConn_iff` |
| [`QuotientDecomp.lean`](Papers/arxiv_2309_05009/QuotientDecomp.lean) | `PartialPartition.restrictTo`, `prop_2_4_quotient_decomp`, `PartialPartition.sum`, `lemma_2_2_sum_contractBlocks`, `prop_2_6_contractBlocks_submat_and_quot`, `prop_2_6_contractBlocks_submat_isConn_iff_of_parts_ne` |
| [`QuotientRefinement.lean`](Papers/arxiv_2309_05009/QuotientRefinement.lean) | `PartialPartition.quotientBlocks`, `PartialPartition.liftBlocks`, `prop_2_7_refinement_forward`, `prop_2_8_refinement_converse`, `SymMat.IsAdm`, `SymMat.contractAdm`, `cor_2_5_sum_contractAdm`, `cor_2_6_nested_subset_forward`, `cor_2_7_nested_subset_converse` |

### Section 2.3 — The Hopf Algebras `ℋ_{adj}` and `ℋ_{adj,(e)}`
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`HopfAdjBase.lean`](Papers/arxiv_2309_05009/HopfAdjBase.lean) | `HAdj` (`MonoidAlgebra ℂ AdjClass`), `HAdjExt` (`MonoidAlgebra ℂ ExtAdjClass`), `toExtAlgHom`, `forgetExtAlgHom`, `SymMat.admFinset` |
| [`HopfAdj.lean`](Papers/arxiv_2309_05009/HopfAdj.lean) | `comulAdjAlgHom`, `comulAdjExtAlgHom`, `counitAdjAlgHom`, `counitAdjExtAlgHom`, `SymMat.comulSum_sum`, `ExtSymMat.comulSum_sum` |
| [`HopfAdjRefinement.lean`](Papers/arxiv_2309_05009/HopfAdjRefinement.lean) | Admissible refinement isomorphisms (`univPart`, `extContractBlocksRefinementIso`, `isAdm_quotientBlocks`, `isAdm_liftBlocks`, `liftBlocks_quotientBlocks`, `admToBlocksPart`) |
| [`HopfAdjCoassoc.lean`](Papers/arxiv_2309_05009/HopfAdjCoassoc.lean) | `comulAdjExtAlgHom_coassoc`, `thm_2_1_coassoc` |
| [`HopfAdjAntipode.lean`](Papers/arxiv_2309_05009/HopfAdjAntipode.lean) | `instHopfAlgebraHAdj`, `instHopfAlgebraHAdjExt`, `hadjGrade`, `instFiniteDimensionalHAdjGrade`, `prop_2_9_conilpotent`, `eq_2_15_antipode_takeuchi`, `eq_2_15_antipode_takeuchi_split`, `eq_2_15_antipode_takeuchi_of_isConn` |

### Section 3 — Insertion of Adjacency Matrices
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`Insertion.lean`](Papers/arxiv_2309_05009/Insertion.lean) | `DecompMap`, `SingleDecompMap`, `ExtSingleDecompMap`, `MultiDecompMap`, `ExtMultiDecompMap`, `SeqDecompMap`, `ExtSeqDecompMap`, `SymMat.insertSingle`, `SymMat.finInsertSingle`, `SymMat.insertMulti`, `SymMat.insertSeq`, `SymMat.insertSeqIsoMulti`, `prop_3_1_permAct_insertSingle`, `prop_3_2_insertSingle_isConn` |
| [`InsertionDuality.lean`](Papers/arxiv_2309_05009/InsertionDuality.lean) | `remark_3_1_insertSingle_sum_inl_adjClass`, `remark_3_1_insertSingle_sum_inr_adjClass`, `remark_3_1_insertSingle_sigmaSum_adjClass`, `prop_3_3_eq_3_6`, `prop_3_4_quotient_iff_insertSingle`, `prop_3_4_card_eq` |
| [`InsertionAssoc.lean`](Papers/arxiv_2309_05009/InsertionAssoc.lean) | `lemma_3_1_insertSingle_mem`, `lemma_3_1_insertSingle_notMem`, `stepSingleInsertEquiv`, index partition definitions for nested multi-insertion |
| [`InsertionNested.lean`](Papers/arxiv_2309_05009/InsertionNested.lean) | `prop_3_5_insertMulti_nested_single`, `prop_3_5_insertMulti_converse`, `prop_3_5_decompEquiv`, `sigmaSum_insertMulti_partition` |
| [`InsertionFourPart.lean`](Papers/arxiv_2309_05009/InsertionFourPart.lean) | `fourPartXi_partition`, `fourPartGamma_partition`, `fourPartLambda_partition`, `prop_3_6_eq_3_8`, `remark_3_2_eq` |

### Section 4 — Graded Dual `ℋ_{adj}^*`, Insertion Hopf Algebra `ℋ_{adj}`, and Cartier–Milnor–Moore
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`DualHopf.lean`](Papers/arxiv_2309_05009/DualHopf.lean) | `HAdjDual`, `dualBasis`, `dualPair`, `instHopfAlgebraHAdjDual`, `dualPair_antipode`, `prop_4_1_comul_dualBasis`, `prop_4_1_subset_sum_weighted`, `prop_4_1_eq_4_2_of_injective`, `prop_4_1_repeated_ne_comul`, `cor_4_1_isConn_iff_comul_dualBasis`, `cor_4_1_isConn_iff_isPrimitiveElem`, `eq_4_3_primitiveLieSubalgebra_eq_span` |
| [`InsertionHopf.lean`](Papers/arxiv_2309_05009/InsertionHopf.lean) | Orbit-stabilizer extraction equivalences `sigmaSumMatrixIsoEquiv` and `admPartitionInsertEquiv` relating admissible quotients to insertion triples |
| [`InsertionMul.lean`](Papers/arxiv_2309_05009/InsertionMul.lean) | `adm_card_mul_eq_insert_card_mul`, `prop_4_2_dual_mul_single`, `thm_4_1_dual_mul`, `HAdjInsert`, `insertMul`, `def_4_1_eq_4_6`, `thm_4_2_insertMul_assoc`, `scaledDualEquiv`, `prop_4_3_scaledDualEquiv_single` |
| [`InsertionBialgebra.lean`](Papers/arxiv_2309_05009/InsertionBialgebra.lean) | `autCard_sigmaSum_conn`, `autCard_eq_prod_factorial`, `def_4_2_eq_4_9`, `thm_4_3_comulInsert_coassoc`, `thm_4_3_comulInsert_threePart`, `thm_4_4_comulInsert_eq_4_11`, `scaledDualBialgEquiv`, `scaledDualBialgEquiv_antipode`, `instHopfAlgebraHAdjInsert`, `prop_4_4_conilpotent` |
| [`InsertionMilnorMoore.lean`](Papers/arxiv_2309_05009/InsertionMilnorMoore.lean) | `cor_4_1_isConn_iff_comulInsert_single`, `primitiveLieSubalgebra_insert_eq_span`, `eq_4_12_bracket_coe`, `eq_4_13_lieBracket_conn`, `prop_adjoin_primitive_eq_top`, `milnorMooreBialgEquiv`, `milnorMooreBialgEquiv_antipode`, `milnorMooreDualBialgEquiv` |

### Source Discrepancy Counterexamples
| Module | Contents & Key Declarations |
| :--- | :--- |
| [`ErrataSection2.lean`](Papers/arxiv_2309_05009/ErrataSection2.lean) | Concrete matrices (`adjK2`, `adjP3`, `adjP4`, `adjK4`, `adjK5`), `erratum_prop_2_1_diag_nonzero`, `erratum_prop_2_1_fin_two`, `erratum_eq_2_2_infinite_degree_one`, `erratum_def_2_2_k2_zero1`, `erratum_def_2_2_k2_zero2` |
| [`ErrataQuotient.lean`](Papers/arxiv_2309_05009/ErrataQuotient.lean) | `erratum_prop_2_8_not_pairwiseDisjoint`, `erratum_cor_2_7_k5`, `erratum_cor_2_7_k4` |
| [`ErrataHopfLit.lean`](Papers/arxiv_2309_05009/ErrataHopfLit.lean) | `comulLitAlgHom`, `comul_classK2`, `comul_classP3`, `antipodeLit`, `erratum_eq_2_15_antipode_fails` |
| [`ErrataHopfP4.lean`](Papers/arxiv_2309_05009/ErrataHopfP4.lean) | `p4LitSubsetComul`, `erratum_eq_2_14_coassoc_fails_P4` |
| [`ErrataDual.lean`](Papers/arxiv_2309_05009/ErrataDual.lean) | `erratum_prop_4_1_eq_4_2_K2_sq`, `erratum_prop_4_2_eq_4_4_K2`, `erratum_thm_4_1_eq_4_5_K2_sq`, `erratum_prop_4_3_eq_4_8_unscaled_not_mul` |

---

## Source Correspondence (`arXiv:2309.05009v1`)

| Paper Item (`main.tex`) | Lean Formalization (`Papers.arxiv_2309_05009`) | Status |
| :--- | :--- | :--- |
| Def. 2.1, Rem. 2.1 (`239–284`) | `SymMat`, `AdjMatrix`, `ExtSymMat`, `ExtAdjMatrix`, `degree`, `extLineCount` (`Defs.lean`) | Exact |
| Prop. 2.1 (`286–292`) | `closure_elemAdj_eq_top`, `adjMatrix_eq_sum_elemAdj` (`Defs.lean`); `erratum_prop_2_1_*` (`ErrataSection2.lean`) | Repaired (`i < j`) |
| Eq. (2.2)–(2.7) (`299–537`) | `MatrixIso`, `ExtMatrixIso`, `AdjClass`, `ExtAdjClass`, `instFiniteDegreeSlice` (`Isomorphism.lean`); `erratum_eq_2_2_infinite_degree_one` (`ErrataSection2.lean`) | Repaired (`NoIsolated`) |
| Def. 2.2, Rem. 2.2 (`539–585`) | `IsDef22Connected`, `isDef22Connected_iff_isConn` (`Connectivity.lean`); `erratum_def_2_2_*` (`ErrataSection2.lean`) | Repaired (`NoIsolated`) |
| Prop. 2.2, Cor. 2.1–2.3 (`587–630`) | `prop_2_2_disconnected_decomp`, `cor_2_1_disconnected_iff_finpartition`, `cor_2_2_closure_connClass`, `cor_2_3_refines_of_subset` (`Connectivity.lean`), `AdjClass.decompMulEquiv` (`ComponentMonoid.lean`) | Exact (with `NoIsolated`) |
| Def. 2.3, Lem. 2.1, Rem. 2.3 (`680–887`) | `SymMat.contractSingle`, `SymMat.contractBlocks`, `quotMatrix`, `lemma_2_1_submat_contractSingle` (`Quotient.lean`) | Exact |
| Prop. 2.3, Cor. 2.4, Rem. 2.4 (`893–1032`) | `prop_2_3_permAct_contractSingle`, `cor_2_4_ext_permAct_contractSingle` (`Quotient.lean`) | Exact |
| Prop. 2.4–2.5, Lem. 2.2, Cor. 2.5 (`1069–1255`) | `prop_2_5_contractBlocks_isConn_iff` (`Quotient.lean`); `prop_2_4_quotient_decomp`, `lemma_2_2_sum_contractBlocks` (`QuotientDecomp.lean`); `cor_2_5_sum_contractAdm` (`QuotientRefinement.lean`) | Exact (Prop. 2.5 with `Nontrivial (BlockQuotVert P)`) |
| Prop. 2.6–2.7 (`1260–1421`) | `prop_2_6_contractBlocks_submat_and_quot`, `prop_2_6_contractBlocks_submat_isConn_iff_of_parts_ne` (`QuotientDecomp.lean`); `prop_2_7_refinement_forward` (`QuotientRefinement.lean`) | Exact (Prop. 2.6 iff with `Nontrivial J` / `P.parts ≠ {K}`) |
| Prop. 2.8 (`1425–1476`) | `prop_2_8_refinement_converse` (`QuotientRefinement.lean`); `erratum_prop_2_8_not_pairwiseDisjoint` (`ErrataQuotient.lean`) | Repaired (`B* ∉ R.support`) |
| Cor. 2.6–2.7 (`1511–1620`) | `cor_2_6_nested_subset_forward`, `cor_2_7_nested_subset_converse` (`QuotientRefinement.lean`); `erratum_cor_2_7_k5`, `erratum_cor_2_7_k4` (`ErrataQuotient.lean`) | Cor. 2.6 exact; Cor. 2.7 repaired (no cross-edges) |
| Def. 2.4 / Eq. (2.18) (`1659–1690`) | `comulAdjAlgHom`, `comulAdjExtAlgHom` (`HopfAdj.lean`); `erratum_eq_2_14_coassoc_fails_P4` (`ErrataHopfP4.lean`) | Repaired (`P ∈ Adm(M)`) |
| Thm. 2.1 (`1695–1795`) | `thm_2_1_coassoc`, `comulAdjExtAlgHom_coassoc` (`HopfAdjCoassoc.lean`) | Exact (on `Adm(M)`) |
| Prop. 2.9, antipode display (`1800–1875`) | `instHopfAlgebraHAdj`, `instHopfAlgebraHAdjExt`, `prop_2_9_conilpotent`, `eq_2_15_antipode_takeuchi` (`HopfAdjAntipode.lean`); `erratum_eq_2_15_antipode_fails` (`ErrataHopfLit.lean`) | Repaired (no duplicate `-{M}`) |
| Def. 3.1, Prop. 3.1–3.2 (`1933–2395`) | `SingleDecompMap`, `MultiDecompMap`, `SeqDecompMap`, `SymMat.insertSingle`, `SymMat.insertMulti`, `SymMat.insertSeqIsoMulti`, `prop_3_1_permAct_insertSingle`, `prop_3_2_insertSingle_isConn` (`Insertion.lean`) | Exact |
| Rem. 3.1, Prop. 3.3–3.4 (`2080–2121`, `2401–2553`) | `remark_3_1_insertSingle_sigmaSum_adjClass`, `prop_3_3_eq_3_6`, `prop_3_4_quotient_iff_insertSingle`, `prop_3_4_card_eq` (`InsertionDuality.lean`) | Exact |
| Lem. 3.1 (`2584–2692`) | `lemma_3_1_insertSingle_mem`, `lemma_3_1_insertSingle_notMem` (`InsertionAssoc.lean`) | Exact (typo `N ⊕ M`) |
| Prop. 3.5 (`2696–2814`) | `prop_3_5_insertMulti_nested_single`, `prop_3_5_insertMulti_converse`, `prop_3_5_decompEquiv` (`InsertionNested.lean`) | Exact |
| Prop. 3.6, Rem. 3.2 (`2816–3114`) | `prop_3_6_eq_3_8`, `remark_3_2_eq` (`InsertionFourPart.lean`) | Exact |
| Eq. (4.1), Prop. 4.1 / Eq. (4.2) (`3130–3287`) | `HAdjDual`, `dualBasis`, `prop_4_1_comul_dualBasis`, `prop_4_1_subset_sum_weighted`, `prop_4_1_eq_4_2_of_injective` (`DualHopf.lean`); `erratum_prop_4_1_eq_4_2_K2_sq` (`ErrataDual.lean`) | Repaired (binomial weights) |
| Cor. 4.1, Eq. (4.3) (`3289–3316`) | `cor_4_1_isConn_iff_comul_dualBasis`, `cor_4_1_isConn_iff_isPrimitiveElem`, `eq_4_3_primitiveLieSubalgebra_eq_span` (`DualHopf.lean`) | Exact |
| Prop. 4.2 / Eq. (4.4), Thm. 4.1 / Eq. (4.5) (`3330–3503`) | `prop_4_2_dual_mul_single`, `thm_4_1_dual_mul` (`InsertionMul.lean`); `erratum_prop_4_2_eq_4_4_K2`, `erratum_thm_4_1_eq_4_5_K2_sq` (`ErrataDual.lean`) | Repaired (`\|Aut(-)\|`) |
| Def. 4.1 / Eq. (4.6), Thm. 4.2 (`3508–3951`) | `HAdjInsert`, `insertMul`, `def_4_1_eq_4_6`, `thm_4_2_insertMul_assoc` (`InsertionMul.lean`) | Exact |
| Eq. (4.8), Prop. 4.3 (`3963–3981`) | `scaledDualEquiv`, `prop_4_3_scaledDualEquiv_single` (`InsertionMul.lean`); `erratum_prop_4_3_eq_4_8_unscaled_not_mul` (`ErrataDual.lean`) | Repaired (`\|Aut(M)\| • f_{\{M\}}`) |
| Def. 4.2 / Eq. (4.9), Thm. 4.3–4.4 (`3998–4216`) | `def_4_2_eq_4_9`, `thm_4_3_comulInsert_coassoc`, `thm_4_4_comulInsert_eq_4_11`, `scaledDualBialgEquiv`, `instHopfAlgebraHAdjInsert` (`InsertionBialgebra.lean`) | Exact (with multiplicity weights) |
| Prop. 4.4, Eq. (4.12)–(4.13), Milnor–Moore, Rem. 4.1 (`4235–4336`) | `prop_4_4_conilpotent` (`InsertionBialgebra.lean`); `cor_4_1_isConn_iff_comulInsert_single`, `eq_4_12_bracket_coe`, `eq_4_13_lieBracket_conn`, `prop_adjoin_primitive_eq_top`, `milnorMooreBialgEquiv`, `milnorMooreDualBialgEquiv` (`InsertionMilnorMoore.lean`) | Exact (unconditional CMM) |

---

## Formalization & Notational Notes

- **Canonical carriers & order conventions**: Symmetric matrices `SymMat V` and zero-diagonal
  matrices `AdjMatrix m` are built over Mathlib's `Matrix.IsSymm`, block sums (`Matrix.fromBlocks`),
  `SimpleGraph.Connected`, `Finpartition`, and `MonoidAlgebra ℂ`. For Section 2.1, `AdjClass` uses
  `NoIsolated` representatives (`Fin 0` for `{0}`) so `{0}` is the identity of `AdjClass` and each
  degree slice `hadjGrade n` is finite-dimensional (`instFiniteDimensionalHAdjGrade`).
- **Quotient connectivity non-degeneracy (`main.tex`:1133–1160, 1288–1291)**: When a full
  connected component `K` is contracted as a single block (`P.parts = {K}`), the quotient
  `(M / P)_J` has a single vertex (`¬ Nontrivial J`), so its `SymMat.IsConn` fails even when `M_K`
  is connected. Proposition 2.5 (`prop_2_5_contractBlocks_isConn_iff`) and Proposition 2.6
  (`prop_2_6_contractBlocks_submat_and_quot`, `prop_2_6_contractBlocks_submat_isConn_iff_of_parts_ne`)
  assume the sharp non-degeneracy condition `Nontrivial J` (equivalently `P.parts ≠ {K}`).
- **Typographical & index alignments in `main.tex`**:
  - *Lemma 3.1 (`main.tex`:2598)*: `a ∉ M` prints `N ⊕ N`; formalized with the intended `N ⊕ M`
    (`lemma_3_1_insertSingle_notMem`).
  - *Prop. 4.1 / Eq. (4.2) (`main.tex`:3222)*: prints `I ≠ I, ∅`; handled as `I ≠ ∅ ∧ I ≠ [k]`.
  - *Thm. 4.1 (`main.tex`:3395 vs. 3399–3412)*: preamble writes `(i = 1, ..., k; j = 1, ..., l)`
    while the formula uses `[m]` and `[n]`; unified on arbitrary finite index types `S_N`, `S_M`.
  - *Proof-internal slips*: `main.tex`:2743 prints `[n] = Γ ∪ Γᶜ` for `Λ ∪ Λᶜ`; `main.tex`:3050–3054
    prints `≠ ∅` for `= ∅`; unresolved `"see ?"` references at `main.tex`:1851, 3161, and 4302 are
    all proved from first principles.
  - *Unused hypotheses & sequential insertion order*: Connectedness of `M` / `Q` and `n ≥ m` in
    Lemma 3.1 (`main.tex`:2585–2586) and Props. 3.5–3.6 (`main.tex`:2697–2698, 2817–2820) are not
    needed and are generalized cleanly (`IsConn` only on inserted pieces `N_j`); Definition 3.1(2)'s
    sequential-vs-parallel vertex indexing shift is proved equivalent in `insertSeqIsoMulti`
    (`Insertion.lean`).

## Formalization Notes

This section records the mathematical statement discrepancies found in Zhou Mai, *Dual of the Hopf
Algebra Consisting of the Adjacency Matrices* (`arXiv:2309.05009v1`,
`main.tex`), together with the standard-Lean-axioms-only
counterexample theorems proving why each literal phrasing fails and the sharp repaired statements
formalized across all downstream results in `Papers/arxiv_2309_05009/`.

Every item below is a repairable discrepancy: all sound claims, repaired formulas, and downstream
theorems in Sections 2–4 (including coassociativity, conilpotency, Takeuchi's antipode formula, dual
multiplication and comultiplication, insertion bialgebra duality, and the Cartier–Milnor–Moore
isomorphism) are formally proved under standard Lean axioms.

---

### 1. Proposition 2.1 (`main.tex`:286–292): Diagonal Generators (`i ≤ j` vs. `i < j`)

- **Literal statement (`main.tex`:289–291)**: Defines generators `M(i, j)` satisfying
  `m_{kl} = m_{lk} = δ_{ik} δ_{jl}` for `i ≤ j` and `k ≤ l`.
- **Discrepancy**: Allowing `i = j` yields a symmetric matrix whose `(i, i)` entry is `1 ≠ 0`,
  which violates the zero-diagonal condition (`m_{ii} = 0`) of `M_{adj}(m, ℕ)`.
- **Formal counterexamples (`ErrataSection2.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_prop_2_1_diag_nonzero` (for every `m ≥ 1`)
  - `Papers.arxiv_2309_05009.erratum_prop_2_1_fin_two` (for `m = 2`)
- **Sharp repair (`Defs.lean`)**: Restrict generators to strictly off-diagonal pairs `i < j`
  (`elemAdj`), proving generation in `closure_elemAdj_eq_top` and `adjMatrix_eq_sum_elemAdj`.

### 2. Equation (2.3), Definition 2.2, Remark 2.2(1), and Corollary 2.1 (`main.tex`:394–397, 539–607, 3139): Isolated Vertices

- **Literal statements**:
  - Equation (2.3) (`main.tex`:394–397) defines
    `M_{adj}(+∞, ℕ) = (⋃_{m ≥ 2} (M_{adj}(m, ℕ) / ~) \ {0}) ∪ {0}` without excluding all-zero
    rows (isolated vertices), while Section 4.1 (`main.tex`:3139) asserts each degree-`n` slice
    `ℋ_{adj, n}` is finite-dimensional.
  - Definition 2.2 (`main.tex`:539–558) defines connectivity for `m ≥ 4` by ruling out splits into
    two nonzero matrices of orders `k ≥ 2` and `m - k ≥ 2`, while Remark 2.2(1) (`main.tex`:570–572)
    equates this with graph connectivity and Corollary 2.1 (`main.tex`:600–607) asserts a
    partition of `[m]` into `k ≥ 2` connected blocks for every disconnected matrix.
- **Discrepancy**:
  1. Without excluding isolated vertices, the orbits `{K₂ ⊕ 0_r}` (`r : ℕ`) are pairwise
     non-isomorphic (differing vertex counts `2 + r`) of degree `1`, making the degree-`1` slice
     infinite.
  2. On `3` vertices, `K₂ ⊕ 0₁` fails Definition 2.2 connectivity (it has a zero row) yet admits no
     partition of `Fin 3` into `k ≥ 2` connected nonzero blocks (every such partition has a
     singleton block), refuting Corollary 2.1.
  3. On `4` vertices, `K₂ ⊕ 0₂` satisfies literal Definition 2.2 connectivity (no split with both
     summands nonzero exists because the single edge cannot be in both blocks) yet its support
     graph is disconnected, refuting Remark 2.2(1).
- **Formal counterexamples (`ErrataSection2.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_eq_2_2_infinite_degree_one`
  - `Papers.arxiv_2309_05009.erratum_def_2_2_k2_zero1`
  - `Papers.arxiv_2309_05009.erratum_def_2_2_k2_zero2`
- **Sharp repair (`Defs.lean`, `Isomorphism.lean`, `Connectivity.lean`)**: Require `NoIsolated` on
  nonzero representatives in `AdjClass` (representing `{0}` by `Fin 0`, which preserves every
  connected matrix on `≥ 2` vertices) and characterize connectivity via `IsGraphConnected`
  (`supportGraph.Connected` + `2 ≤ order`, with `Fin 0` connected), recovering
  `instFiniteDegreeSlice`, `isDef22Connected_iff_isConn`, `cor_2_1_disconnected_iff_finpartition`,
  and `prop_2_2_disconnected_decomp`.

### 3. Proposition 2.8 (`main.tex`:1425–1476, line 1438): Duplicate Blocks via `I_i ∩ J' = ∅`

- **Literal statement (`main.tex`:1438)**: Lists `K_k = I_i` whenever `I_i ∩ J' = ∅`, alongside
  `J_j' ∪ ⋃_{i* ∈ J_j} I_i` whenever `J_j ∩ {1*, ..., p*} ≠ ∅`, where `J' = (⋃_j J_j) \ {1*, ..., p*}`.
- **Discrepancy**: By construction `I_i ⊆ I` and `J' ⊆ [m] \ I`, so `I_i ∩ J' = ∅` holds for
  every `i`! Whenever some contracted-block index `i*` lies in a `J_j` with `J_j' ≠ ∅` or
  another `i₂*`, `I_i` enters both as `I_i` and inside `J_j' ∪ ⋃_{i* ∈ J_j} I_i`, violating
  pairwise disjointness of `{K_k}`.
- **Formal counterexample (`ErrataQuotient.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_prop_2_8_not_pairwiseDisjoint` (on connected `P₃` with
    `P = {{0, 1}}` and `R = {{{0, 1}*, 2}}`, both `{0, 1}` and `{0, 1, 2}` enter `prop28LitBlocks`)
- **Sharp repair (`QuotientRefinement.lean`)**: Replace `I_i ∩ J' = ∅` by the condition that the
  contracted block vertex `i*` is not in the support of `R` (`PartialPartition.liftBlocks` and
  `prop_2_8_refinement_converse`).

### 4. Corollary 2.7 (`main.tex`:1552–1620, lines 1566–1573): Missing Cross-Edge Condition for `K = I ∪ (J ∩ [m])`

- **Literal statement (`main.tex`:1552–1574)**: Asserts that for *every* subset
  `J ⊂ ([m] \ I) ∪ {1*, ..., p*}`, taking `K = I ∪ (J ∩ [m])` gives
  `(M / M_I) / (M / M_I)_J = M / M_K` and merges connected components solely via `J_j` vs `I_i`.
- **Discrepancy**: When `M` has edges between a block `I_i` (with `i* ∉ J`) and `J ∩ [m]`, taking
  `M_K` joins `I_i` and `J ∩ [m]` into a single connected component even though `i* ∉ J` kept them
  separate in `M / M_I`; hence `(M / M_I)_J` is not `M_K / M_I` and `(M / M_I) / (M / M_I)_J`
  has strictly more vertices than `M / M_K`.
- **Formal counterexamples (`ErrataQuotient.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_cor_2_7_k5` (`M = K₅`, `I = {0, 1}`, `J = {2, 3}`: `M_K = K₄`
    is connected instead of `K₂ ⊕ K₂`, and `(M / M_I) / (M / M_I)_J` has `3` vertices vs `2` in
    `M / M_K`)
  - `Papers.arxiv_2309_05009.erratum_cor_2_7_k4` (`M = K₄`, `I = {0, 1}`, `J = {2, 3}`: `2` vs
    `1` raw / `0` active vertices)
- **Sharp repair (`QuotientRefinement.lean`)**: Add the sharp no-cross-edges compatibility condition
  between unchosen blocks `I_i` (`i* ∉ J`) and `J ∩ [m]` (or pass to admissible partitions via
  Proposition 2.8) in `cor_2_7_nested_subset_converse`.

### 5. Definition 2.4 / Equation (2.18) and Theorem 2.1 (`main.tex`:1669–1673, 1695–1795): Spanning Multi-Block Admissible Partitions

- **Literal statement (`main.tex`:1669–1673)**: Defines the coproduct on a connected class `{M}`
  as `{M} ⊗ {0} + {0} ⊗ {M} + ∑_{I ⊂ [m], I ≠ [m]} {M_I} ⊗ {M / M_I}`, contracting a single subset
  `I` at a time and excluding `I = [m]` (and implicitly partitioning `M_I` into connected components
  without allowing disconnected-block contractions whose support happens to equal `[m]`).
- **Discrepancy**: On connected `P₄` (`0–1–2–3`), the admissible two-block partition
  `P = {{0, 1}, {2, 3}}` has support `[4]` (`P.support = univ`) and contracts to `P₄ / P = K₂`,
  which cannot arise from any single proper subset `I ⊊ [4]` (where `P₄ / M_I` has `3` vertices).
  Omitting `P = {{0, 1}, {2, 3}}` drops `{K₂ ⊕ K₂} ⊗ {K₂}` from `Δ({P₄})` and breaks coassociativity
  of `Δ_lit` on `{P₄}` (`6 ≠ 4` at `f_{K₂} ⊗ f_{K₂} ⊗ f_{K₂}`).
- **Formal counterexample (`ErrataHopfP4.lean`, built on `ErrataHopfLit.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_eq_2_14_coassoc_fails_P4`
- **Sharp repair (`HopfAdj.lean`, `HopfAdjCoassoc.lean`)**: Sum over all admissible partial
  partitions `P ∈ Adm(M)` (whose blocks are connected subsets of size `≥ 2`, including spanning
  partitions with `2 ≤ |P.parts|`), yielding `comulAdjAlgHom`, `comulAdjExtAlgHom`, and full
  coassociativity `thm_2_1_coassoc` and `comulAdjExtAlgHom_coassoc`.

### 6. Unnumbered Antipode Display (`main.tex`:1868–1870): Duplicate Leading `-{M}` in Takeuchi's Antipode Formula

- **Literal statement (`main.tex`:1868–1870)**: Writes
  `S({M}) = -{M} + ∑_{n ≥ 1} (-1)^n ⊕^n (Δ̄^{n-1} {M})` for all `{M} ∈ M_{adj}(+∞, ℕ)`.
- **Discrepancy**: At `n = 1`, `(-1)^1 ⊕^1 (Δ̄^0 {M}) = -{M}`, so the leading `-{M}` double-counts
  the `n = 1` term (`S_lit({M}) = -2{M}` on `{0}` and primitive `{K₂}`), violating both `S({0}) = {0}`
  and the antipode convolution identities.
- **Formal counterexample (`ErrataHopfLit.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_eq_2_15_antipode_fails` (for every truncation `N ≥ 1`)
- **Sharp repair (`HopfAdjAntipode.lean`)**: Drop the duplicate leading `-{M}` on `ker η` (`n ≥ 1`
  only) and preserve `S({0}) = {0}`, proved unconditionally via Takeuchi's formula on connected
  graded bialgebras in `eq_2_15_antipode_takeuchi`, `eq_2_15_antipode_takeuchi_split`, and
  `eq_2_15_antipode_takeuchi_of_isConn`.

### 7. Proposition 4.1 / Equation (4.2) (`main.tex`:3214–3228): Multiplicity Weights on Repeated Components

- **Literal statement (`main.tex`:3220–3225)**: Writes
  `Δ f_{\{M\}} = f_{\{M\}} ⊗ η + η ⊗ f_{\{M\}} + ∑_{I ⊂ [k], I ≠ ∅, [k]} f_{⊕_{i ∈ I} {M_i}} ⊗ f_{⊕_{i ∈ I^c} {M_i}}`
  for `{M} = ⊕_{i=1}^k {M_i}` with connected `{M_i}` (note also the print typo `I ≠ I, ∅` at line
  3222).
- **Discrepancy**: When connected components repeat, distinct index subsets `I` produce the same
  product factorization `({N₁}, {N₂})`, so the unweighted subset sum overcounts each factorization by
  `∏_{a ∈ supp μ} \binom{μ(a)}{μ₁(a)}`. On `{K₂ ⊕ K₂}`, the literal subset sum has coefficient `2`
  on `f_{K₂} ⊗ f_{K₂}` whereas `Δ(f_{K₂ ⊕ K₂})` has coefficient `1`.
- **Formal counterexamples (`ErrataDual.lean`, `DualHopf.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_prop_4_1_eq_4_2_K2_sq`
  - `Papers.arxiv_2309_05009.prop_4_1_repeated_ne_comul`
- **Sharp repair (`DualHopf.lean`, and inherited by `Δ₁` in `InsertionBialgebra.lean`)**: State `Δ f_{\{M\}}`
  either directly over factorization pairs (`prop_4_1_comul_dualBasis`) or with explicit binomial
  component-multiplicity weights (`prop_4_1_subset_sum_weighted`, `prop_4_1_subset_sum_proper_weighted`),
  together with exact unweighted agreement when components are pairwise distinct
  (`prop_4_1_eq_4_2_of_injective`) and the corresponding weighted form `def_4_2_eq_4_9` for `Δ₁`.

### 8. Proposition 4.2 / Eq. (4.4), Theorem 4.1 / Eq. (4.5), and Proposition 4.3 / Eq. (4.8) (`main.tex`:3330–3503, 3963–3981): Automorphism Weights `|Aut(-)|`

- **Literal statements**:
  - Proposition 4.2 / Eq. (4.4) (`main.tex`:3330–3340) and Theorem 4.1 / Eq. (4.5)
    (`main.tex`:3393–3413) omit matrix automorphism cardinalities `|Aut(-)|` from the coefficients of
    the dual product `f_{\{N\}} * f_{\{M\}}`.
  - Proposition 4.3 / Eq. (4.8) (`main.tex`:3967–3981) asserts that the unscaled map
    `ℳ_lit : {M} ↦ f_{\{M\}}` is an algebra isomorphism from `(ℋ_{adj}, •, {0})` to
    `(ℋ_{adj}^*, *, η)`.
- **Discrepancy**: In `ℋ_{adj}`, the coproduct `Δ({Q})` counts distinct admissible partitions
  `P ∈ Adm(Q)` rather than isomorphism-equivalence classes of insertion slots, introducing an
  exact combinatorial factor `|Aut(Q)| / (|Aut(N)| · |Aut(M)|)` between the dual product in
  `ℋ_{adj}^*` and the unweighted insertion sum in `ℋ_{adj}`:
  1. For `f_{K₂} * f_{K₂}`, the true dual product has coefficient `|Aut(K₂ ⊕ K₂)| / |Aut(K₂)|² = 8 / 4 = 2`
     at `f_{K₂ ⊕ K₂}` and `4 · |Aut(P₃)| / |Aut(K₂)|² = 4 · 2 / 4 = 2` at `f_{P₃}`, whereas literal
     Eq. (4.4) gives `1` and `4`.
  2. For `f_{K₂ ⊕ K₂} * f_{K₂}`, the true dual product has coefficient
     `|Aut(K₂ ⊕ K₂ ⊕ K₂)| / (|Aut(K₂ ⊕ K₂)| · |Aut(K₂)|) = 48 / (8 · 2) = 3` at `f_{K₂ ⊕ K₂ ⊕ K₂}`,
     whereas literal Eq. (4.5) gives `1`.
  3. The unscaled linear isomorphism `ℳ_lit({M}) = f_{\{M\}}` fails multiplicativity:
     `ℳ_lit({K₂} • {K₂})` has coefficient `1` at `{K₂ ⊕ K₂}`, whereas `ℳ_lit({K₂}) * ℳ_lit({K₂})` has
     coefficient `2`, so no `ℂ`-algebra homomorphism can satisfy `φ({M}) = f_{\{M\}}` for all `M`.
- **Formal counterexamples (`ErrataDual.lean`)**:
  - `Papers.arxiv_2309_05009.erratum_prop_4_2_eq_4_4_K2`
  - `Papers.arxiv_2309_05009.erratum_thm_4_1_eq_4_5_K2_sq`
  - `Papers.arxiv_2309_05009.erratum_prop_4_3_eq_4_8_unscaled_not_mul`
- **Sharp repair (`InsertionHopf.lean`, `InsertionMul.lean`, `InsertionBialgebra.lean`)**: Prove the
  exact orbit-stabilizer counting identity `adm_card_mul_eq_insert_card_mul`, deduce the
  `|Aut(-)|`-weighted product formulas `prop_4_2_dual_mul_single` and `thm_4_1_dual_mul`, and prove
  that the automorphism-rescaled map `{M} ↦ |Aut(M)| • f_{\{M\}}` is a `ℂ`-bialgebra (hence Hopf
  algebra) isomorphism `scaledDualBialgEquiv : HAdjInsert ≃ₐc[ℂ] HAdjDual` (`scaledDualEquiv` on
  algebras).
