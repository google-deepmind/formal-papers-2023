# Spatial Metric Space for Pattern Recognition Problems (`arXiv:2312.12020`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
Q. M. Danish Lohani, Ashutosh Tiwari, and Mohd Shoaib Khan, *Spatial Metric Space for Pattern
Recognition Problems* (`arXiv:2312.12020`).

## Formalization Notes

All references below cite the compiled source text of `main.tex`
(`arXiv:2312.12020`, stopping strictly before `\end{document}`). All counterexamples and sharp
amended statements compile in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) inside namespace `Papers.arxiv_2312_12020`.

### 1. Theorem 3.3 (Eq. (9), and item 4): `[0, 1]` Bound and Inclusion Monotonicity

- **Source location**: Section 3.2, Theorem 3.3 statement (lines 583–616), Proof
  item 1 (Eq. (9), line 625), Proof item 4 (lines 675–676), and SSM definition (lines
  1004–1040).
- **Discrepancy (a) — Range `[0, 1]`**: Eq. (9) bounds the membership-axis difference sum
  $\sum_{j=1}^k |\Delta_{11}^1((\mu_j, 0), (\mu_{j-1}, 0)) - \Delta_{11}^1((\mu_j^1, 0), (\mu_{j-1}^1, 0))|$
  above by $2$. Because intermediate terms for $2 \le j \le k$ can reach $2$ while the $j = 1$
  boundary term reaches $1$, the sum actually has sharp maximum $2k - 1$. Consequently, on
  $k$-element AIFS sequences `AIFSFinSeq k` ($k \ge 1$), `D₁` (`spatialDist1`) and `D₂`
  (`spatialDist2`) attain exact maximum $(6k - 3)/(4k)$, which exceeds $1$ for every $k \ge 2$
  (and hence `MD-S_bv = 1 - D₁` and `NMD-S_bv = 1 - D₂` attain negative values down to
  $(3 - 2k)/(4k)$), whereas `D₃` (`spatialDist3`) satisfies $D_3 \le (4k - 2)/(4k) \le 1$ and
  `ED-S_bv` stays in $[1/(2k), 1]$.
- **Discrepancy (b) — Inclusion monotonicity**: Theorem 3.3 item 4 cites the Dengfeng–Chuntian
  AIFS inclusion-monotonicity axiom ($A \le B \le C \implies D(A, B) \le D(A, C)$ and
  $D(B, C) \le D(A, C)$), while the proof replaces it by the triangle inequality ("Instead of this
  property, we will prove the triangle inequality"). At $k = 1$, all three distances and
  similarities satisfy both metricity and AIFS inclusion monotonicity/antitonicity; for every
  $k \ge 2$, inclusion monotonicity fails for $D_1, D_2, D_3$ (and even for the $[0, 1]$-rescaled
  variants) on chains in `AIFS (Fin k)`.
- **Lean counterexamples**:
  - Exceeding $1$ / negative similarity / failing `IsBoundedMetric` for $k \ge 2$:
    `Papers.arxiv_2312_12020.exists_spatialDist1_gt_one`,
    `Papers.arxiv_2312_12020.exists_spatialDist2_gt_one`,
    `Papers.arxiv_2312_12020.exists_spatialSimMD_lt_zero`,
    `Papers.arxiv_2312_12020.exists_spatialSimNMD_lt_zero`,
    `Papers.arxiv_2312_12020.not_isBoundedMetric_spatialDist1_of_two_le`,
    `Papers.arxiv_2312_12020.not_isBoundedMetric_spatialDist2_of_two_le`.
  - Inclusion monotonicity failure for $k \ge 2$:
    `Papers.arxiv_2312_12020.not_isAIFSDistance_spatialDist1_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSDistance_spatialDist2_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSDistance_spatialDist3_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSDistance_normSpatialDist1_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSDistance_normSpatialDist2_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSSimilarity_spatialSimMD_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSSimilarity_spatialSimNMD_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSSimilarity_spatialSimED_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSSimilarity_normSpatialSimMD_of_two_le`,
    `Papers.arxiv_2312_12020.not_isAIFSSimilarity_normSpatialSimNMD_of_two_le`.
- **Sharp repaired formalization**:
  - Exact sharp bounds: `spatialDist1_le_sharp`–`3`, `exists_spatialDist1_eq_sharp`–`3`,
    `spatialSimMD_ge_sharp`–`ED`, `exists_spatialSimMD_eq_sharp`–`ED`, `spatialDist3_le_one`,
    `spatialDist1_le_one_of_k_eq_one`, `spatialDist2_le_one_of_k_eq_one`.
  - `[0, 1]`-bounded metrics (`IsBoundedMetric`) and rescaled variants preserving pattern recognition rankings for all $k > 0$:
    `isBoundedMetric_spatialDist3`, `normSpatialDist1`–`2`, `isBoundedMetric_normSpatialDist1`–`2`,
    `normSpatialSimMD`–`NMD`, `isRecognizedBy_normSpatialSimMD_iff`,
    `isRecognizedBy_normSpatialSimNMD_iff`.
  - Exact $k = 1$ `IsAIFSSimilarity`, `IsAIFSDistance`, and `IsBoundedMetric` theorems:
    `isAIFSSimilarity_spatialSimMD_of_k_eq_one`, `isAIFSSimilarity_spatialSimNMD_of_k_eq_one`,
    `isAIFSSimilarity_spatialSimED_of_k_eq_one`, `isAIFSDistance_spatialDist1_of_k_eq_one`–`3`,
    `isAIFSDistance_normSpatialDist1_of_k_eq_one`–`2`,
    `isAIFSSimilarity_normSpatialSimMD_of_k_eq_one`, `isAIFSSimilarity_normSpatialSimNMD_of_k_eq_one`,
    `isBoundedMetric_spatialDist1_of_k_eq_one`, `isBoundedMetric_spatialDist2_of_k_eq_one`.

### 2. Corollary 3.3.1 (Eq. (13)): Fuzzy-Set Reduction Factor

- **Source location**: Section 3.2, Corollary 3.3.1 (lines 734–765, Eq. (13) at lines
  758–759).
- **Note**: Eq. (13) states that for fuzzy sets ($\nu_j = 1 - \mu_j$),
  $\Delta_{11}^1((\mu_j, \nu_j), (\mu_{j-1}, \nu_{j-1})) -
  \Delta_{11}^1((\mu_j^1, \nu_j^1), (\mu_{j-1}^1, \nu_{j-1}^1)) = 0$,
  concluding that $D_1$ and $D_2$ reduce to $D_1'$ (with prefactor $1/(4k)$). In fact, when
  $\nu_j = 1 - \mu_j$, one has
  $\Delta_{11}^1((\mu_j, 1 - \mu_j), (\mu_{j-1}, 1 - \mu_{j-1})) = 2(\mu_j - \mu_{j-1})$ for
  $j \ge 2$ and $2\mu_1 - 1$ at $j = 1$, so the pairwise difference equals
  $2\bigl(\Delta_{11}^1((\mu_j, 0), (\mu_{j-1}, 0)) -
  \Delta_{11}^1((\mu_j^1, 0), (\mu_{j-1}^1, 0))\bigr)$. Consequently, $D_3$ equals $D_2'$ as
  stated, whereas $D_1$ and $D_2$ equal $3 D_1'$ rather than $D_1'$.
- **Lean counterexample**: `Papers.arxiv_2312_12020.exists_isFuzzyFinSeq_spatialDist1_ne_fuzzyDist1'`.
- **Amended formalization**: `Papers.arxiv_2312_12020.novelDivDiff_sub_of_isFuzzy`,
  `Papers.arxiv_2312_12020.spatialDist3_eq_fuzzyDist2'`,
  `Papers.arxiv_2312_12020.spatialDist1_eq_three_mul_fuzzyDist1'`,
  `Papers.arxiv_2312_12020.spatialDist2_eq_three_mul_fuzzyDist1'`,
  `Papers.arxiv_2312_12020.spatialDist1_eq_spatialDist2_of_isFuzzy`.

### 3. Corollary 3.3.2 (Eq. (18)): Real-Sequence Embeddings

- **Source location**: Section 3.2, Corollary 3.3.2 (lines 769–803, Eq. (18) at lines
  799–802).
- **Note**: Corollary 3.3.2 identifies real sequences $(y_j)$ simultaneously with
  $(y_j, 0)$ and $(0, y_j)$ (writing Eq. (18) equating the corresponding differences) and
  states that $D_1, D_2, D_3$ all reduce to the univalued distance $D$ (`realSeqDist`). Because
  embedding via $j \mapsto (y_j, 0)$ keeps the second coordinate identically $0$ whereas $D_2$
  puts an extra factor on the second coordinate and $D_3$ splits across both axes, one gets
  $D_1((y, 0), (x, 0)) = D(y, x)$ while $D_2((y, 0), (x, 0)) = D_3((y, 0), (x, 0)) = \frac{1}{2} D(y, x)$
  (and symmetrically $D_2((0, y), (0, x)) = D(y, x)$ with
  $D_1((0, y), (0, x)) = D_3((0, y), (0, x)) = \frac{1}{2} D(y, x)$, while diagonal embedding
  $j \mapsto (y_j, y_j)$ yields $D_3((y, y), (x, x)) = D(y, x)$).
- **Lean counterexample**: `Papers.arxiv_2312_12020.exists_spatialDist2_embedFst_ne_realSeqDist`.
- **Amended formalization**: `Papers.arxiv_2312_12020.spatialDist1_embedFst_eq_realSeqDist`,
  `Papers.arxiv_2312_12020.spatialDist2_embedSnd_eq_realSeqDist`,
  `Papers.arxiv_2312_12020.spatialDist3_embedDiag_eq_realSeqDist`,
  `Papers.arxiv_2312_12020.spatialDist2_embedFst_eq`,
  `Papers.arxiv_2312_12020.spatialDist3_embedFst_eq`,
  `Papers.arxiv_2312_12020.spatialDist1_embedSnd_eq`,
  `Papers.arxiv_2312_12020.spatialDist3_embedSnd_eq`.

### 4. Example 6 Printed Input vs. Table 7

- **Source location**: Section 4.1, Example 6 input `A` (line 1808) vs. Table 7
  (lines 1874–1878).
- **Note**: Line 1808 lists the fourth coordinate of patient $A$ as $(y_4, 0.5, 0.5)$ (`ex6A`).
  Evaluating SSM on `ex6A` produces exact values `MD = (0.89, 0.82, 0.82, 0.81)`,
  `NMD = (0.885, 0.835, 0.725, 0.805)`, and `ED = (0.925, 0.885, 0.835, 0.865)`
  (`ex6_spatialSimilarity`), which differ from Table 7 (`MD = (0.92, 0.86, 0.84, 0.81)`,
  `NMD = (0.935, 0.915, 0.765, 0.815)`, `ED = (0.945, 0.925, 0.855, 0.875)`), though strong
  classification to state $B_1$ (Metastasis) still holds (`ex6_isStrongClassification`). With the
  fourth coordinate `(y_4, 0.5, 0.1)` (`ex6AAlt`), all 12 entries of Table 7 are
  reproduced identically (`ex6Alt_spatialSimilarity`, `ex6Alt_isStrongClassification`).
- **Lean witness**: `Papers.arxiv_2312_12020.ex6_printed_ne_table`.

## Source & Attribution

- **Title**: *Spatial Metric Space for Pattern Recognition Problems*
- **Author(s)**: Q. M. Danish Lohani, Ashutosh Tiwari, Mohd Shoaib Khan
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.12020 (`arXiv:2312.12020v1`); arXiv math.MG (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**: All mathematical definitions, theorems, corollaries, remarks,
  strong-classification definitions, and pattern-recognition/medical-diagnosis benchmarks in
  Sections 2, 3.1, 3.2, and 4 (Examples 1–6, Tables 2–7) of `main.tex`
  (`arXiv:2312.12020`) are formalized faithfully on canonical `Mathlib` and `PaperLib` carriers,
  with sharp statement repairs and compiling counterexamples documented in
  `## Formalization Notes`.
- **Non-formalized sections**: Expository motivation (Section 1, including literature summary
  Table 1), concluding summaries (Sections 5–6), and numerical evaluations of competing external
  similarity measures quoted from other papers in Tables 2–7 are not formalized.

## Module Map

### Supporting Reusable Modules (`PaperLib`)

| Module | Mathematical Content |
|:--- |:--- |
| `PaperLib/Analysis/SequenceSpace/DoubleSequenceBV/Basic.lean` | Zero-boundary extension `zeroPad`, bivariate difference operator `delta11`, rectangular prefix sums `rectPrefixSum`, two-sided inversion, and `R`-linear equivalence `delta11LinearEquiv`. |
| `PaperLib/Analysis/SequenceSpace/DoubleSequenceBV/Banach.lean` | Space `DoubleSequenceBV.BV11` of absolutely summable bounded-variation double sequences, linear isometry `BV11 ≃ₗᵢ[ℝ] lp (fun _ : ℕ × ℕ ↦ ℝ) 1`, completeness, coordinate bounds, and witnesses. |
| `PaperLib/Logic/ManyValued/IntuitionisticFuzzy/Basic.lean` | Atanassov intuitionistic fuzzy sets `IntuitionisticFuzzy.AIFS U`, hesitancy, complement involution, complete lattice structure, and `OrderEmbedding` of `(U → unitInterval)`. |
| `PaperLib/Logic/ManyValued/IntuitionisticFuzzy/Distance.lean` | Dengfeng–Chuntian `IsAIFSDistance`, Hung–Yang `IsAIFSSimilarity`, `IsBoundedMetric`, `1 - D` duality, normalized Hamming witness, and independence witnesses on `Fin 2`. |

### Paper Modules (`Papers/arxiv_2312_12020/`)

Package modules: [`Papers/arxiv_2312_12020/`](Papers/arxiv_2312_12020/).

| Paper Source | Module | Key Declarations (`Papers.arxiv_2312_12020.*`) |
|:--- |:--- |:--- |
| Section 2 | [`Defs.lean`](Papers/arxiv_2312_12020/Defs.lean) | `DoubleSeq`, `PairSeq`, `Partition`, `absTotalVariation`, `IsBoundedAbsVariation`, `isBoundedAbsVariation_iff_boundedVariationOn`, `bv11Metric_eq_tsum_delta11`, `toPairSeq`, `range_toPairSeq`. |
| Section 3.1 | [`DifferenceOperators.lean`](Papers/arxiv_2312_12020/DifferenceOperators.lean) | `seqZeroPad`, `diffOp`, `diffOp_aifs_sub`, `sum_range_diffOp`, `novelPairDiff`, `novelDivDiff`, `novelDivDiff_aifs_sub`, `novelDivDiff_eq_diffOp_sub`, `novelDivDiff_eq_delta11`, kernel characterizations. |
| Section 3.2 (carriers) | [`FinSeqCarriers.lean`](Papers/arxiv_2312_12020/FinSeqCarriers.lean) | `novelDivDiff_fst_zero`, `novelDivDiff_zero_snd`, `IsMultivaluedAbsBV`, `isMultivaluedAbsBV_iff_diffOp_summable`, `exists_aifs_isMultivaluedAbsBV`, `exists_aifs_not_isMultivaluedAbsBV`, `FinSupportPairSeq`, `AIFSFinSeq` (`orderIsoAIFSFin`, `ofList`). |
| Section 3.2 (Thm 3.3) | [`SpatialMetric.lean`](Papers/arxiv_2312_12020/SpatialMetric.lean) | `spatialDist1`–`3`, `spatialMetricSpace1`–`3`, `aifsMetricSpace1`–`3`, `spatialDist1_le_sharp`–`3`, `spatialDist3_le_one`, `exists_spatialDist1_eq_sharp`–`3`, `exists_spatialDist1_gt_one`–`2`, `normSpatialDist1`–`2`. |
| Section 3.2 (Cors 3.3.1–3.3.2) | [`Reductions.lean`](Papers/arxiv_2312_12020/Reductions.lean) | `IsFuzzyFinSeq`, `fuzzyDist1'`–`2'`, `spatialDist3_eq_fuzzyDist2'`, `spatialDist1_eq_three_mul_fuzzyDist1'`, `spatialDist2_eq_three_mul_fuzzyDist1'`, `fuzzyDist1'_le_one`–`2'`, `realSeqDist`, real-sequence embeddings, and counterexamples. |
| Section 3.2 (Thm 3.4, Remark) | [`SpatialNorm.lean`](Papers/arxiv_2312_12020/SpatialNorm.lean) | Translation invariance & homogeneity of `D₁`–`D₃`, `spatialNorm1`–`3`, `normedAddCommGroupOfInvariantHomogDist`, `normedSpaceOfInvariantHomogDist`, `SpatialBranch`, `SpatialSpace`, `SpatialSpace1`–`3`. |
| Section 3.2 (Thm 3.5) | [`Completeness.lean`](Papers/arxiv_2312_12020/Completeness.lean) | Coordinate bounds, `ℓ¹` upper bounds, factor-`2` pairwise norm equivalence, `toFinProdEquiv`, `equivSpatialSpace2`–`3`, `instCompleteSpace`, `NonnegConeFinSeq`, completeness of `NonnegConeFinSeq` and `AIFSFinSeq`. |
| Section 3.2 (SSM), Section 4 | [`Similarity.lean`](Papers/arxiv_2312_12020/Similarity.lean) | `spatialSimMD`, `spatialSimNMD`, `spatialSimED`, `spatialSimilarity`, sharp lower bounds, `[0, 1]`-rescaled `normSpatialSimMD`–`NMD`, SSM completeness (`complete_spatialSimMD`–`ED`, `complete_spatialSimilarity`), `IsRecognizedBy`, `IsStrongClassification`. |
| Section 3.2 (Thm 3.3 item 4, SSM axioms) | [`SimilarityAxioms.lean`](Papers/arxiv_2312_12020/SimilarityAxioms.lean) | Exact `k = 1` vs `k ≥ 2` classification for `IsAIFSSimilarity` / `IsAIFSDistance` and `IsBoundedMetric` across `spatialDist1`–`3`, `spatialSim*`, `normSpatialDist1`–`2`, and `normSpatialSim*`. |
| Section 4.1 (Examples 1–6, Tables 2–7) | [`Examples.lean`](Papers/arxiv_2312_12020/Examples.lean) | `ex1Patterns`–`ex6States`, `ex1A`–`ex6A`, `ex6AAlt`, exact rational SSM evaluations, non-strong classification (`ex1_not_isStrongClassification`), strong classifications (`ex2`–`ex6`), `ex6_printed_ne_table`. |
