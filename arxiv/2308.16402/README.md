# Formalization of *GDD type Spanning Bipartite Block Designs* (`arXiv:2308.16402`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three mathematical statement discrepancies identified while formalizing
Shoko Chisaki, Ryoh Fuji-Hara, and Nobuko Miyamoto, *"GDD type Spanning Bipartite Block Designs"*
(`GDD-SBBD.tex`, `arXiv:2308.16402`), together with the formal
counterexamples and amended theorem statements verified in Lean 4 under standard Lean axioms.

---

### 1. Spanning Hypothesis in the Tile-Pasting Theorem (Section 4, Theorem 4.6 & Table 1 Remark)

- **Source location**: `GDD-SBBD.tex` (`arXiv:2308.16402`), lines
  454–465 (Theorem 4.6) and lines 615–616 (Table 1 remark).
- **Source statement**: Theorem 4.6 states that if $(V, \mathcal{B})$ is an $(r, \lambda)$-design
  with $b$ blocks and $D$ is a $(b, s; \eta)$-difference matrix over $\mathbf{E}_b$, then pasting
  shifted tiles of $H$ onto $D$ gives a GDD-type $\mathrm{SBBD}^*(s, v, \eta b^2; (\eta b r,
  \eta b \lambda, \eta r^2, \eta r^2))$, and asserts in line 464 that *"if $s > b - r$, then it
  satisfies the spanning condition."* Lines 615–616 similarly state that pasting a $(b, v, r, k,
  \lambda)$-BIBD with a $(b, b; 1)$-DM yields a GDD-type $\mathrm{SBBD}(b, v, b^2; (br, b\lambda,
  r^2, r^2))$.
- **Note**: Under the definitions of $(r, \lambda)$-design (lines 341–348) and difference
  matrix (lines 353–360), the parameter inequality $s > b - r$ alone is insufficient for the two
  components of the spanning condition:
  1. **Row repetition in $D$**: A $(b, s; \eta)$-difference matrix can repeat entries within a row
     even when $s > b - r$ (for instance, row $0$ of the multiplication table of $\mathbb{F}_q$
     consists solely of $0$). If a row $i$ of $D$ takes at most $b - r$ distinct values, then for
     a point $v$ absent from $b - r$ blocks of $H$, a block $(i, e)$ can hit only zero entries in
     column $v$ across all $s$ groups.
  2. **Empty block in $H$**: The definition of an $(r, \lambda)$-design does not exclude empty
     blocks (all-zero rows in $H$). Any shift $(i, e)$ landing on an all-zero row produces a zero
     row in the group submatrix $X_j$.
- **Formal counterexamples (`Papers/arxiv_2308_16402/TileConstruction.lean`)**:
  - `erratum1_counterexample_row_repetition` (`not_isSpanningDesignMatrix_ceA`): takes $H$ to be
    the incidence matrix `ceAIncidence` of the symmetric $(4, 3, 2)$-BIBD on `Fin 4` (every block has
    size $3 > 0$, $b = 4, r = 3$) and $D$ to be the $(4, 4; 1)$-DM `Matrix.galoisFieldMulDM 2 2`
    over $\mathbb{F}_4$ ($s = 4 > 4 - 3 = 1$). The pasted matrix is a GDD-type
    $\mathrm{SBBD}^*(4, 4, 16; (12, 8, 9, 9))$ that fails `IsSpanningDesignMatrix`.
  - `erratum1_counterexample_empty_block` (`not_isSpanningDesignMatrix_ceB`): adjoins one empty
    block to the $(4, 3, 2)$-BIBD to form a $(3, 2)$-design `ceBIncidence` with $v = 4, b = 5$,
    and pastes it onto the shifted $(5, 5; 1)$-DM `ceBDiffMatrix` ($D_{ij} = i j + [0, 0, 0, 1, 2]_j$
    over $\mathbb{Z}/5\mathbb{Z}$), in which $s = 5 > 5 - 3$ and every row of $D$ has at least
    $3 > 5 - 3$ distinct entries; the resulting $\mathrm{SBBD}^*(5, 4, 25; (15, 10, 9, 9))$ fails
    `IsSpanningDesignMatrix` on block $(0, 0)$ in group $0$.
- **Amended formalization (`TileConstruction.lean` & `TileRealizations.lean`)**: `pasteTiles_isGDDTypeSBBDStar` establishes $\mathrm{SBBD}^*$ unconditionally from `IsRLambdaDesign` and `IsDifferenceMatrix`, while `pasteTiles_isSpanningDesignMatrix` and `pasteTiles_isGDDTypeSBBD` add the two missing hypotheses: no empty block in $H$ (`∀ x : E, ∃ v : V, H x v ≠ 0`) and strictly more than $b - r$ distinct entries in every row of $D$ (`∀ i : I, Fintype.card E - r < (Finset.univ.image (D i)).card`). Likewise, the Table 1 prime-power BIBD constructions in `TileRealizations.lean` (`exists_isGDDTypeSBBDStar_of_isBIBD_primePow`, `exists_isGDDTypeSBBDStar_pgTwo`, `paley_tablePrimeBIBD_orders`, `exists_isGDDTypeSBBDStar_fanoSevenCopies`) yield $\mathrm{SBBD}^*$, and full $\mathrm{SBBD}$ is established once suitable column shifts are applied (`isGDDTypeSBBD_fanoShifted`, `isGDDTypeSBBD_ex4DesignMatrix`).

---

### 2. Scale Factor, Unequal Part Sizes, and Spanning in the Decomposition Theorem (Section 5, Theorem 5.3)

- **Source location**: `GDD-SBBD.tex` (`arXiv:2308.16402`), Section 5,
  Theorem 5.3, lines 766–777 (and its proof, lines 783–786, which misapplies Equation
  (8)).
- **Source statement**: Given a partition of an $(r, \lambda)$-design $(V, \mathcal{B})$ ($b$
  blocks) into $m$ parts $\mathcal{B}_1, \dots, \mathcal{B}_m$ of sizes $b_i$ ($b = \sum_{i=1}^m b_i$)
  such that every point appears $r_i$ times in $\mathcal{B}_i$, together with $(b_i, s; \eta)$-DMs,
  the theorem claims existence of a GDD-type $\mathrm{SBBD}(s, v, \eta \sum_{i=1}^m b_i^2; \Lambda)$
  with
  \[
    \Lambda = \Bigl(\eta r b,\; \eta \lambda b,\; \eta \sum_{i=1}^m r_i^2,\; \eta \sum_{i=1}^m r_i^2\Bigr).
  \]
- **Discrepancies**:
  1. **Factor of $m$ in $(\mu, \lambda_{12})$**: Each diagonal submatrix satisfies
     $X_j^\top X_j = \sum_{i=1}^m \eta b_i H_i^\top H_i$. When all parts have uniform size
     $b_i = b_0$ (so $b = m b_0$), factoring out $\eta b_0$ gives
     $X_j^\top X_j = \eta b_0 (r I_v + \lambda (J_v - I_v))$, so $(\mu, \lambda_{12}) =
     (\eta b_0 r, \eta b_0 \lambda)$ rather than $(\eta r b, \eta \lambda b)$ (which is off by a
     factor of $m$). In particular, the paper's own Section 5 example (`ex5DesignMatrix`, lines
     886–896) has $m = 2, b_1 = b_2 = 5, b = 10, r = 6, \lambda = 3, \eta = 1$ and achieves
     $(\mu, \lambda_{12}) = (30, 15)$, not $(60, 30)$.
  2. **Unequal part sizes $b_i$**: When the part sizes $b_i$ are unequal and each part $H_i$ is
     only assumed to have constant column sums $r_i$ (not to be an $(r_i, \lambda_i)$-design in
     its own right), the weighted sum $\sum_{i=1}^m \eta b_i H_i^\top H_i$ need not have constant
     off-diagonal entries.
  3. **Omitted spanning hypothesis**: Even when $b_i = b_0$ uniformly, arbitrary $(b_i, s; \eta)$-DMs
     (such as an unshifted finite-field multiplication table with an all-zero row) need not satisfy
     the spanning condition unless column shifts and nonempty part rows are arranged.
- **Formal counterexamples (`Papers/arxiv_2308_16402/Decomposition.lean`)**:
  - `not_isGDDTypeSBBDStar_ex5DesignMatrix_unnormalized` (`not_isGDDTypeSBBDStar_ex5DesignMatrix_mu_60`,
    `not_isGDDTypeSBBDStar_ex5DesignMatrix_lam12_30`): proves on `ex5DesignMatrix` itself that
    $\mu = 60$ and $\lambda_{12} = 30$ fail (while `isGDDTypeSBBD_ex5DesignMatrix` proves
    $\mathrm{SBBD}(5, 5, 50; (30, 15, 18, 18))$).
  - `not_isGDDTypeSBBDStar_err2bDesignMatrix`: partitions the $(4, 2, 1)$-BIBD into two parts of
    unequal sizes $b_1 = 2$ ($r_1 = 1$, `err2bH₁`) and $b_2 = 4$ ($r_2 = 2$, `err2bH₂`) with
    $(b_i, 2; 1)$-DMs (`err2bD`), satisfying all stated hypotheses yet giving
    `(X₀ᵀ * X₀) 0 1 = 2 ≠ 4 = (X₀ᵀ * X₀) 0 2`.
  - `not_isSpanningDesignMatrix_err2cDesignMatrix` (`not_isGDDTypeSBBD_err2cDesignMatrix`): pairs
    `ex5H₁`, `ex5H₂` with the unshifted multiplication table `err2cD` over $\mathbb{Z}/5\mathbb{Z}$;
    this satisfies all explicit uniform-part hypotheses (`isGDDTypeSBBDStar_err2cDesignMatrix`) yet
    fails `IsSpanningDesignMatrix`.
- **Amended formalization**: `decompPasteMatrix_isGDDTypeSBBDStar_of_card_eq` and
  `decompPasteMatrix_isGDDTypeSBBD_of_card_eq` formalize the uniform-part case $b_i = b_0$ with
  corrected $(\mu, \lambda_{12}) = (\eta b_0 r, \eta b_0 \lambda)$ (plus the spanning conditions in
  `isSpanningDesignMatrix_decompPasteMatrix`), while
  `decompPasteMatrix_isGDDTypeSBBDStar_of_part_isRLambdaDesign` and
  `decompPasteMatrix_isGDDTypeSBBD_of_part_isRLambdaDesign` formalize arbitrary (possibly unequal)
  $b_i$ and $\eta_i$ when each part $H_i$ is an $(r_i, \lambda_i)$-design.

---

### 3. E-Optimality Criterion and Constant Block-Size Hypotheses (Section 6)

- **Source location**: `GDD-SBBD.tex` (`arXiv:2308.16402`), Section 6,
  Definition of E-optimality and Takeuchi Theorems, lines 931–949.
- **Source statement**:
  - Line 936 defines E-optimality via $\min_{1 \le i \le v - 1} \{\theta_i\}$ where
    $\theta_1, \dots, \theta_{v-1} > 0$ are described as eigenvalues of $X^\top X$ (rather than the
    reduced treatment-information matrix $C(X, k) = \mathrm{diag}(X^\top \mathbf{1}) - k^{-1} X^\top X$
    on the contrast subspace $\{w : \sum_v w_v = 0\}$).
  - Line 941 defines the competitor class $\Omega$ solely as $N \times v$ $(0, 1)$-matrices
    containing exactly $k N$ ones (without requiring constant block size $k$ per row).
  - Line 948 states Takeuchi's E-optimality for a GDD-type $\mathrm{SBBD}^*(v_1, v_2, N;
    (r, \lambda_1, \lambda_2, \lambda_2))$ with $\lambda_2 = \lambda_1 + 1$ relative to $\Omega$,
    without requiring constant block size $k \ge 2$ on the $\mathrm{SBBD}^*$ (or $v_1 \ge 1,
    v_2 \ge 2$).
- **Discrepancies and formal counterexamples (`Papers/arxiv_2308_16402/Optimality.lean`)**:
  1. **Raw $X^\top X$ contrast eigenvalues**: For `ex2DesignMatrix` ($\mathrm{GD}_{3, 4}(6, 3; 9)$ with
     $\lambda_2 = \lambda_1 + 1$, $9 \times 9$, $k = 6$), `Xᵀ * X` has contrast kernel vectors so
     `contrastMinEigenvalue (ex2DesignMatrixᵀ * ex2DesignMatrix) = 0`
     (`contrastMinEigenvalue_ex2DesignMatrix_transpose_mul`), whereas the $9 \times 9$ equiblock-sized
     circulant $6$-design `ex6CircMatrix` achieves `contrastMinEigenvalue (ex6CircMatrixᵀ *
     ex6CircMatrix) ≥ 9 / 61 > 0` (`ex6CircMatrix_transpose_mul_gt_ex2DesignMatrix`). By contrast, on
     `cMatrix _ 6`, `ex2DesignMatrix` strictly beats `ex6CircMatrix`
     (`contrastMinEigenvalue_cMatrix_ex6CircMatrix_lt`: $\le 43/8 < 11/2$).
  2. **Smallest strictly positive eigenvalue of $X^\top X$**: On `kTwoTwoIncidenceᵀ`
     ($\mathrm{GD}_{0, 1}(2, 2; 4)$, $4 \times 4$, $k = 2$, $8$ ones), `Xᵀ * X` has strictly positive
     eigenvalue $2$ (`exists_eigenvalue_two_kTwoTwoIncidence`), whereas the disconnected
     equiblock-sized design `disjointPairsFour` ($4 \times 4$, $k = 2$, $8$ ones) has every strictly
     positive eigenvalue of `Xᵀ * X` equal to $4 > 2$
     (`disjointPairsFour_hermitian_pos_eigenvalue_eq_four`), while having minimum contrast
     eigenvalue $0 < 1$ on `cMatrix _ 2` (`contrastMinEigenvalue_cMatrix_disjointPairsFour_lt`).
  3. **Omitted constant block size $k \ge 2$ on $\Omega$ and $\mathrm{SBBD}^*$**: When $\Omega$ only
     fixes total incidence weight $k N$, the unequal-block $4 \times 4$ matrix `unequalBlocksFour`
     (block sizes $4, 4, 0, 0$, weight $8$) strictly beats `kTwoTwoIncidenceᵀ` ($2 > 1$) on both
     `cMatrix _ 2` and `genCMatrix` (`unequalBlocksFour_beats_kTwoTwoIncidence`). Likewise, when
     constant block size is omitted from GDD-type $\mathrm{SBBD}^*$, `ex6UnequalSBBD`
     ($\mathrm{SBBD}^*(2, 2, 6; (3, 1, 2, 2))$, $\lambda_2 = \lambda_1 + 1$, block sizes
     $4, 2, 2, 2, 2, 0$, weight $12$) is strictly beaten by `unequalBlocksSix` (block sizes
     $4, 4, 4, 0, 0, 0$, weight $12$) on both `genCMatrix` and `cMatrix _ 2`
     (`unequalBlocksSix_beats_ex6UnequalSBBD`, $2 < 3$).
- **Amended formalization**: `takeuchi_gdd_eOptimal_cMatrix` and
  `isGDDTypeSBBDStar_eOptimal_cMatrix` state E-optimality via `BlockDesign.contrastMinEigenvalue`
  of the reduced information matrix `BlockDesign.cMatrix X k` over all equiblock-sized
  $\{0, 1\}$-designs $X'$ of constant block size $k \ge 2$ and total weight $|b'| k = |B| k$ (with
  non-degeneracy $v_1 \ge 1, v_2 \ge 2$).

## Source & Attribution

- **Title**: *GDD type Spanning Bipartite Block Designs*
- **Author(s)**: Shoko Chisaki, Ryoh Fuji-Hara, Nobuko Miyamoto
- **Copyright**: Copyright © 2023 Shoko Chisaki, Ryoh Fuji-Hara, Nobuko Miyamoto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16402 (`arXiv:2308.16402v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable definitions, properties, examples, lemmas, and theorems from
`GDD-SBBD.tex` (`arXiv:2308.16402`, Sections 1–6) are formalized
in Lean 4 (`v4.36.0`) **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`s and no additional axioms. Where formalization uncovered
hypotheses needed for the stated conclusions in Sections 4–6, the Lean theorems formalize the
amended statements alongside formal counterexamples to the literal unguarded formulations; see
`## Formalization Notes`.

## Repository Layout

### Reusable Foundation Modules (`PaperLib/`)

- [`PaperLib/Combinatorics/BlockDesign/DifferenceMatrix.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/BlockDesign/DifferenceMatrix.lean):
  $(r, \lambda)$-designs (`BlockDesign.IsRLambdaDesign`), Gram characterizations, difference
  matrices (`Matrix.IsDifferenceMatrix`), shift invariance, Galois field multiplication difference
  matrices, shifted tile matrices (`Matrix.tileMatrix`), tile pasting (`Matrix.pasteTiles`), the
  Kronecker block-Gram theorem, and concrete witnesses (`BlockDesign.fanoLines`).
- [`PaperLib/Combinatorics/BlockDesign/GeometricGDD.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/BlockDesign/GeometricGDD.lean):
  BIBD $(0, 1, k)$-partition GDDs, projective point-line designs and $t$-spread GDDs in
  $\mathrm{PG}(n, q)$, parallel $t$-flat GDDs in $\mathrm{AG}(n, q)$, finite-field
  orthogonal-array $\mathrm{GD}_{0, 1}(q + 1, q; q(q + 1))$ designs, and $\mathrm{AG}(n, q)$
  hyperplane parallel-class GDDs (`BlockDesign.agHyperplanesNonParallel`).
- [`PaperLib/Combinatorics/BlockDesign/GroupDivisibleOptimality.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/BlockDesign/GroupDivisibleOptimality.lean):
  contrast subspace (`BlockDesign.contrastSubspace`), contrast compression and Rayleigh–Ritz
  characterization of $\lambda_{\min}^{\mathrm{contrast}}$, reduced and generalized $C$-matrices
  (`BlockDesign.cMatrix`, `BlockDesign.genCMatrix`), exact GDD contrast spectrum, Takeuchi's
  E-optimality theorem (`BlockDesign.IsGroupDivisibleDesign.eOptimal_cMatrix`), and
  complementary GDDs (`BlockDesign.IsGroupDivisibleDesign.compl`).

### Paper Modules (`Papers/arxiv_2308_16402/`)

- [`Papers/arxiv_2308_16402/`](Papers/arxiv_2308_16402/): top-level umbrella module exporting
  `Papers.arxiv_2308_16402`.
- [`Basic.lean`](Papers/arxiv_2308_16402/Basic.lean) (Sections 1–3):
  combinatorial and matrix definitions of SBBDs and GDD-type SBBDs (`IsCombinatorialSBBD`,
  `IsSpanningDesignMatrix`, `IsSBBDStar`, `IsSBBD`, `IsGDDTypeSBBDStar`, `IsGDDTypeSBBD`),
  combinatorial-matrix equivalence (`isSBBD_designMatrix_iff`), Kronecker product formula for
  $X^\top X$ (`IsSBBDStar.transpose_mul_eq_kronecker`), Bose–Connor parameter relations
  (`gdd_bose_connor_relations`), GDD-to-$\mathrm{SBBD}^*$ / $\mathrm{SBBD}$ bridges, within-group
  permutation invariance (`permuteGroupMatrix`), and the $9 \times 9$ realizations
  `ex2DesignMatrix`, `ex3BeforeMatrix`, and `ex3AfterMatrix`.
- [`TileConstruction.lean`](Papers/arxiv_2308_16402/TileConstruction.lean) (Sections 4.1–4.2):
  symmetric BIBD-to-$(r, \lambda)$-design bridges, generalized Hadamard matrices
  (`IsGeneralizedHadamardMatrix`), tile Gram identities, the tile-pasting theorem
  (`pasteTiles_isGDDTypeSBBDStar`), and the repaired spanning criterion
  (`pasteTiles_isSpanningDesignMatrix`, `pasteTiles_isGDDTypeSBBD`) together with Note 1
  disproofs (`erratum1_counterexample_row_repetition`, `erratum1_counterexample_empty_block`).
- [`TileRealizations.lean`](Papers/arxiv_2308_16402/TileRealizations.lean) (Sections 4.3–4.4):
  the explicit $64 \times 56$ $\mathbb{F}_2^3$ design (`ex4Incidence`, `ex4DiffMatrix`,
  `isGDDTypeSBBD_ex4DesignMatrix`), the prime-power BIBD corollary, and realizations and parameter
  checks for all 27 entries of Table 1 (`fanoShiftedDM`, `exists_isGDDTypeSBBDStar_pgTwo`,
  `paley_tablePrimeBIBD_orders`, `exists_isGDDTypeSBBDStar_fanoSevenCopies`,
  `tablePrimeBIBDParams_valid`).
- [`Decomposition.lean`](Papers/arxiv_2308_16402/Decomposition.lean) (Section 5):
  vertical block-part stacking (`stackedIncidence`), partitioned tile pasting
  (`decompPasteMatrix`), part-wise Gram sums and tile-shift identities, repaired uniform-part and
  general per-part $(r_i, \lambda_i)$ decomposition theorems
  (`decompPasteMatrix_isGDDTypeSBBD_of_card_eq`,
  `decompPasteMatrix_isGDDTypeSBBD_of_part_isRLambdaDesign`), appending an all-ones block
  (`appendFullBlock_isRLambdaDesign`), the $50$-block $5 \times 5$ example (`ex5DesignMatrix`), and
  Note 2 counterexamples (`not_isGDDTypeSBBDStar_ex5DesignMatrix_unnormalized`,
  `not_isGDDTypeSBBDStar_err2bDesignMatrix`, `not_isSpanningDesignMatrix_err2cDesignMatrix`).
- [`Optimality.lean`](Papers/arxiv_2308_16402/Optimality.lean) (Section 6):
  minimum contrast eigenvalue and Takeuchi's E-optimality theorem for GDDs and equiblock-sized
  GDD-type $\mathrm{SBBD}^*$s (`takeuchi_gdd_eOptimal_cMatrix`,
  `isGDDTypeSBBDStar_eOptimal_cMatrix`, `ex2DesignMatrix_eOptimal_cMatrix`), Note 3
  counterexamples (`ex6CircMatrix_transpose_mul_gt_ex2DesignMatrix`,
  `disjointPairsFour_hermitian_pos_eigenvalue_eq_four`, `unequalBlocksFour_beats_kTwoTwoIncidence`,
  `unequalBlocksSix_beats_ex6UnequalSBBD`), geometric GDD families (`isGDD_of_bibdPartition`,
  `exists_gdd_pgSpread`, `exists_gdd_agParallel`, `exists_gdd_oa`), complementary GDDs
  (`compl_lam2_eq_lam1_add_one`, `compl_eOptimal_cMatrix`), and $\mathrm{AG}(n, q)$ hyperplane
  parallel-class GDDs (`ag_hyperplanes_isGDD`, `exists_gdd_agHyperplane`,
  `exists_gdd_agHyperplane_eOptimal`, `agTwoThreeHyperplane_eOptimal`).
- `## Formalization Notes`: detailed account of statement discrepancies in Sections 4–6 together
  with their formal counterexamples and repaired Lean theorem statements.

## Verification

Under Lean `v4.36.0` from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2308_16402
```
