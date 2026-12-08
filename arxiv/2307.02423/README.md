# Matroids Arising From Nested Sequences of Flats In Projective And Affine Geometries (`arXiv:2307.02423v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Matroids Arising From Nested Sequences of Flats In Projective And Affine Geometries*
- **Author(s)**: Matthew Mizell, James Oxley
- **Copyright**: Copyright © 2024 Matthew Mizell, James Oxley (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02423v1 (`arXiv:2307.02423v1`); DOI: https://doi.org/10.37236/12183; The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary propositions, sublemmas, and all five main
theorems (Theorems 1.1–1.5, plus induced-minor characterizations) from the compiled source
`main.tex` (`arXiv:2307.02423v1`). Every declaration in
`Papers.arxiv_2307_02423` and in the three supporting `PaperLib` matroid modules is proved
exclusively **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero
`sorry`s and zero non-standard axioms.

For two minor statement-level boundary issues in the compiled source (the empty flat $F = \emptyset$
in the full-rank dichotomies, and the binary/non-canonical subtleties in the Section 4.1 hyperplane
compatibility proposition), see [Formalization Notes](#formalization-notes) together with the verified counterexamples
in `Papers/arxiv-2307.02423/AffineCompatibility.lean`.

## Module Structure & Paper Correspondence

- **`Papers/arxiv_2307_02423/`**: Top-level entry module re-exporting all nine paper modules.
- **`Papers/arxiv-2307.02423/Defs.lean`** (Sections 1, 2, 4): Ambient geometries
  `projGeom K r = projGeomMatroid K (Fin r → K)` and
  `affGeom K r = affGeomMatroid K (Fin (r - 1) → K)`, `TwoColoring`, `IsMonochromatic`,
  `IsNestedFlatSeq`, `IsCanonicalNestedFlatSeq`, `nestedUnion`, `IsFlatTarget`,
  `isFlatTarget_iff_isCanonicalFlatTarget`, `isFlatTarget_compl_iff`, `IsMinimalNonTarget`,
  `IsGreenFlat`, `IsRedFlat`, `IsHalfGreenHalfRedFlat`, and `AreCompatibleInHyperplane`.
- **`Papers/arxiv-2307.02423/ProjectivePreliminaries.lean`** (Section 2): Rank-sequence
  uniqueness (`projTarget_isIso_of_rk_eq`), closure under induced restrictions
  (`projTarget_closed_under_inducedRestriction`), nonempty flat dichotomy
  (`projTarget_fullRank_dichotomy`), closure under simplified contractions and induced minors
  (`projTarget_contract_elem`, `projTarget_simplifyContract`, `projTarget_closed_under_inducedMinor`),
  connectedness (`projTarget_connected`), and complementary rank (`projMinimalNonTarget_rk_compl_eq`).
- **`Papers/arxiv-2307.02423/ProjectiveSublemmas.lean`** (Section 3, Part 1): Forward necessities
  for binary and $q$-ary projective targets (`binaryProjTarget_not_hasInducedRestriction_claw`,
  `binaryProjTarget_not_hasInducedRestriction_anticlaw`, `qaryProjTarget_not_hasInducedRestriction`),
  rank lower bound $r \ge 4$ (`projMinimalNonTarget_four_le_r_of_binary_claw_anticlaw_free`),
  hyperplane sublemmas (Sublemmas 3.2–3.5), and bipartite incidence double-counting
  (`projMinimalNonTarget_green_red_hyperplane_ineq`).
- **`Papers/arxiv-2307.02423/ProjectiveTargets.lean`** (Section 3, Part 2 & Theorems 1.1–1.2):
  Elimination of binary minimal non-targets (`not_projMinimalNonTarget_binary_of_claw_anticlaw_free`),
  $q$-ary rank upper bound $r \le 3$ (`projMinimalNonTarget_qary_r_le_three`) and projective-plane
  elimination (`not_projMinimalNonTarget_qary_rank_three`), **Theorem 1.1** (`binaryProjTarget_iff`
  and `binaryProjTarget_iff_no_hasInducedMinor`), **Theorem 1.2** (`qaryProjTarget_iff` and
  `qaryProjTarget_iff_no_hasInducedMinor`), and intended-domain witnesses in $\mathrm{PG}(3, 2)$
  and $\mathrm{PG}(2, 3)$.
- **`Papers/arxiv-2307.02423/AffinePreliminaries.lean`** (Section 4.1, Part 1): Affine target
  well-definedness (`affTarget_isIso_of_rk_eq`), induced-restriction closure
  (`affTarget_closed_under_inducedRestriction`), parallel hyperplane partitions
  (`affGeom_partition_hyperplanes`), hyperplane intersections (`affGeom_hyperplane_inter_rk`),
  binary equal-cardinality rank equality (`affGeom_binary_rk_eq_of_ncard_eq`), binary and $q$-ary
  nonempty flat rank dichotomies (`binaryAffTarget_rank_dichotomy`, `qaryAffTarget_fullRank_dichotomy`),
  and hyperplane deletion / standard projective target (`projTarget_sdiff_hyperplane_isAffTarget`,
  `standardProjectiveTarget`, `standardProjectiveTarget_isFlatTarget`).
- **`Papers/arxiv-2307.02423/AffineCompatibility.lean`** (Section 4.1, Part 2 & Counterexamples):
  Repaired projective/affine hyperplane compatibility (`proj_aff_compatibility_exists_iff` over
  arbitrary fields, `affTarget_canonical_unique_of_three_le_card` and `proj_aff_compatibility_iff`
  for $|K| \ge 3$), together with explicit rank-`3` counterexamples
  (`compatibility_canonical_forward_false_pg22`, `projTarget_fullRank_empty_flat_counterexample`,
  `affTarget_fullRank_empty_flat_counterexample`).
- **`Papers/arxiv-2307.02423/AffineGrid.lean`** (Section 4.2): Minimal affine-non-target
  complementary rank (`affMinimalNonTarget_rk_compl_eq`), binary and $q$-ary disjoint red/green
  hyperplanes (`binaryAffMinimalNonTarget_exists_disjoint_red_green_hyperplanes`,
  `qaryAffMinimalNonTarget_exists_disjoint_red_green_hyperplanes`), parallel hyperplane partitions
  `IsHyperplanePartition`, and grid line/plane/two-plane intersection lemmas
  (`affGeom_grid_line_inter_ncard`, `affGeom_grid_plane_inter_ncard` generalized to all fields,
  and `affGeom_binary_grid_two_planes_rk_four_inter_ncard`).
- **`Papers/arxiv-2307.02423/AffineBinaryTarget.lean`** (Section 4.3 & Theorem 1.3): `AG(3, 2)`
  complement isomorphism (`ag32_compl_isIso_unif_four_four`), rank-`5` lower bound, the four binary
  grid sublemmas (`affGeom_binary_diag_isHyperplane`, `binaryAffMinimalNonTarget_F22_not_subset_green`,
  `binaryAffMinimalNonTarget_diag_not_isRedFlat`, `binaryAffMinimalNonTarget_diag_not_isGreenFlat`),
  **Theorem 1.3** (`binaryAffTarget_iff`), and an intended-domain witness in $\mathrm{AG}(3, 2)$.
- **`Papers/arxiv-2307.02423/AffineQaryTargets.lean`** (Section 4.4 & Theorems 1.4–1.5): Ternary
  rank-`3` classification (`ternaryAffGeom_rank_three_dichotomy`), ternary sublemmas,
  **Theorem 1.4** (`ternaryAffTarget_iff`, excluding $U_{3,3}$, $U_{3,4}$, $U_{2,3} \oplus U_{1,1}$,
  $U_{2,3} \oplus_2 U_{2,4}$, $P(U_{2,3}, U_{2,3})$, and $\mathcal{W}^3$), $q$-ary ($q \ge 4$)
  sublemmas, **Theorem 1.5** (`qaryAffTarget_iff`), and intended-domain witnesses in $\mathrm{AG}(2, 3)$
  and $\mathrm{AG}(2, 5)$.

## Supporting Reusable Matroid Library Modules

All statements use shared `Mathlib` and `PaperLib` carriers:
- `PaperLib.Combinatorics.Matroid.AffineGeometry` (affine geometry matroids
  `Matroid.affGeomMatroid`, affine-subspace flat lattice, projective hyperplane-complement
  realizations, parallel hyperplane partitions, and hyperplane intersection dichotomy)
- `PaperLib.Combinatorics.Matroid.InducedMinor` (`Matroid.IsInducedRestriction`,
  `Matroid.HasInducedRestriction`, `Matroid.simplifyContract`, `Matroid.HasInducedMinor`,
  rank-`3` collinear-triple isomorphism criterion, and uniform strictness witnesses)
- `PaperLib.Combinatorics.MatroidRelaxation.Whirl` (wheel rim circuit–hyperplane, whirl family
  `Matroid.whirl`, ternary representation and self-duality of $\mathcal{W}^3$, and recognition of
  small rank-`3` simple matroids)

## Formalization Notes

This document records statement discrepancies and minor proof-index adjustments encountered when
formalizing the compiled source `main.tex` of Matthew Mizell and
James Oxley, *Matroids Arising From Nested Sequences of Flats In Projective And Affine Geometries*
(`arXiv:2307.02423v1`, published in *The Electronic Journal of Combinatorics*, DOI
`https://doi.org/10.37236/12183`). All references below are to the compiled text of
`main.tex` (excluding commented-out and `\iffalse...\fi` passages).

### 1. Empty-Flat Boundary Case in Rank Dichotomies

- **Compiled source**: Section 2, Lemma 2.3 (`main.tex` lines 121–126); Section 4.1,
  Lemmas 4.6 (`main.tex` lines 288–296) and 4.7 (`main.tex` lines 299–305).
- **Discrepancy**: In Section 1 (`main.tex` line 71), a flat in a nested sequence is explicitly
  allowed to be empty (*"each $F_i$ is a, possibly empty, flat of $M$"*). When $F = \emptyset$, one
  has $r(G \cap \emptyset) = r(R \cap \emptyset) = 0 = r(\emptyset)$, so both $G \cap F$ and
  $R \cap F$ have rank $r(F)$ (and in the binary affine case $r(G \cap \emptyset) + 1 \neq
  r(\emptyset)$). Thus $F = \emptyset$ is simultaneously a green flat and a red flat, rather than
  exclusively one of the two (or half-green and half-red).
- **Verified counterexamples**:
  - `Papers.arxiv_2307_02423.projTarget_fullRank_empty_flat_counterexample`
    (`Papers/arxiv-2307.02423/AffineCompatibility.lean`) constructs an explicit `2`-coloring
    `(G, R)` of `PG(2, 2)` (`rank = 3`) where `G` is a projective target, both `G` and `R` are
    nonempty, and `F = ∅` satisfies `rk (G ∩ F) = rk F` and `rk (R ∩ F) = rk F`.
  - `Papers.arxiv_2307_02423.affTarget_fullRank_empty_flat_counterexample`
    (`Papers/arxiv-2307.02423/AffineCompatibility.lean`) constructs explicit `2`-colorings
    `(G, R)` of `AG(2, 2)` and `AG(2, 3)` (`rank = 3`) where `G` is an affine target, both `G`
    and `R` are nonempty, and `F = ∅` violates the exclusive rank dichotomy (and the binary
    half-green/half-red clause).
- **Formalization repair**: `projTarget_fullRank_dichotomy`, `TwoColoring.isGreenFlat_iff_not_isRedFlat`,
  `TwoColoring.not_isGreenFlat_and_isRedFlat` (`Papers/arxiv-2307.02423/ProjectivePreliminaries.lean`),
  and `binaryAffTarget_rank_dichotomy`, `qaryAffTarget_fullRank_dichotomy`
  (`Papers/arxiv-2307.02423/AffinePreliminaries.lean`) include the hypothesis `F.Nonempty`.

### 2. Hyperplane Compatibility Characterization Across a Projective Hyperplane

- **Compiled source**: Section 4.1, Proposition 4.10 (`main.tex` lines 327–350).
- **Discrepancies**:
  1. **Subscript typo in `(ii)`**: `main.tex` line 332 writes
     `(F_{\beta + \alpha} \cup S_{m + \alpha}) - (F_{\beta + \alpha - 1} \cup S_{\beta + \alpha - 1})`
     with index `\beta + \alpha - 1` on `S` instead of `m + \alpha - 1`.
  2. **Canonicity of `(S, t)` on `H`**: In the forward direction (`main.tex` line 343), the trace
     sequence `(X_0 \cap H, \dots, X_s \cap H)` (or `(X_2 \cap H, \dots, X_s \cap H)` in case `(a)`)
     need not be canonical in `PG(r - 1, q)|H`, because consecutive projective flats `X_i \subsetneq
     X_{i+1}` can have equal intersection with `H`.
  3. **Non-uniqueness of canonical `(F, k)` over `GF(2)`**: When `q = 2`, an affine target on
     `AG(r - 1, 2) = PG(r - 1, 2) \setminus H` can admit distinct canonical nested flat sequences
     `(F, k)`. Consequently, the forward direction does not hold universally for every canonical
     sequence `(F, k)` of `G \setminus H` paired with a canonical sequence `(S, t)` of `G \cap H`.
- **Verified counterexample**:
  - `Papers.arxiv_2307_02423.compatibility_canonical_forward_false_pg22`
    (`Papers/arxiv-2307.02423/AffineCompatibility.lean`) constructs a compatible `2`-coloring
    `(G, R)` of `PG(2, 2)` across a hyperplane `H`, a canonical sequence `(S, 1)` for `G ∩ H`,
    and two canonical sequences `(F₂, 3)` (`β = 2`) and `(F₁, 2)` (`β = 1`) for `G \ H` such that:
    `(F₂, 3)` has no `m ≤ 1` matching `1 = m + 3 - 2` and `rk(S m) + 1 = rk(F₂ 2)`; and
    `(F₁, 2)` admits no nested flat sequence `(S', t')` of `G ∩ H` (even non-canonical) satisfying
    the compatibility shell flatness and monochromaticity conditions.
- **Formalization repair**:
  - `proj_aff_compatibility_exists_iff` (`Papers/arxiv-2307.02423/AffineCompatibility.lean`) proves
    the exact existential equivalence over every field `K` (existence of a canonical `(F, k)` for
    `G \ H` and a possibly non-canonical `(S, t)` for `G ∩ H` satisfying `(i)` and the corrected
    `(ii)` with `S_{m + \alpha - 1}`).
  - `affTarget_canonical_unique_of_three_le_card` establishes uniqueness of canonical nested flat
    sequences for affine targets when `3 ≤ Fintype.card K`, yielding the universal-in-`(F, k)`
    equivalence `proj_aff_compatibility_iff` for `|K| ≥ 3`.

### 3. Minor Proof-Index Notes in Sections 4.3 and 4.4

These typographical slips occur only inside proofs and do not affect the theorem statements:

- **Section 4.3, Sublemma 4.17.2 (`main.tex` line 435)**: For `f \in F_{2,1}` and
  `h, x \in F_{1,2}`, the fourth point `y` of `\cl(\{f, h, x\})` lies in `F_{2,1} \setminus F`
  rather than `F_{1,2} \setminus F` (documented and proved in `binaryAffMinimalNonTarget_F22_not_subset_green`
  in `Papers/arxiv-2307.02423/AffineBinaryTarget.lean`).
- **Section 4.3, Sublemma 4.17.4 and concluding case (`main.tex` lines 452, 457, 459)**:
  At line 452, the circuit `{g_1, g_3, g_3, u_2}` stands for `{g_1, g_3, g_4, u_2}`; at line 457,
  `g_1` lies in the intersection `V_{2,2} \cap W_{2,2}` (written `V_{2,2} \cup W_{2,2}`) and `g_4`
  lies in `W_{1,2}` (written `W_{2,1}`); and at line 459, the fourth point `g_3` of
  `\cl(\{g_1, g_2, u_1\})` lies in `F_{2,1} \cap V = V_{2,1} = Z_{2,1}` (written
  `F_{2,2} \cap V = V_{2,2}`).
- **Section 4.4, Sublemma 4.19.3 (`main.tex` line 520)**: When choosing
  `e \in R \cap (Y_1 \setminus X_1)` and `f \in G \cap (Y_2 \setminus X_1)` not sharing any
  hyperplane in `\mathbf{X}`, if a chosen pair `(e_0, f_0)` shares a single `H_0 \in \mathbf{X}
  \setminus \{X_1\}`, selecting two additional hyperplanes `H_a, H_b \in \mathbf{X} \setminus
  \{X_1, H_0\}` (available since `q \ge 4`) and analyzing points in `H_a \cap Y_2` and
  `H_b \cap Y_1` handles this case cleanly (`qaryAffMinimalNonTarget_sublemma_not_unique_color_Y` in
  `Papers/arxiv-2307.02423/AffineQaryTargets.lean`).
