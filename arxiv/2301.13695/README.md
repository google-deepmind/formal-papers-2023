# Note on the Chromatic Number of Minkowski Planes: The Regular Polygon Case (`arXiv:2301.13695v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Panna Gehér, *"Note on the chromatic number of Minkowski planes: the
regular polygon case"*, `arXiv:2301.13695v1`, proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: Panna Gehér, *Note on the chromatic number of Minkowski planes: the regular polygon case*,
`arXiv:2301.13695v1` (`szines.tex`).

All main geometric results of the paper — Theorem 1, Lemmas 1 and 2, and the Section 4 Corollary — hold as stated under standard
Lean axioms. Below we record three minor statement and typographical discrepancies encountered
while formalizing Section 4 and the Appendix, together with their verified counterexamples and
amended statements in `namespace Papers.arxiv_2301_13695`.

---

### 1. Non-distinct shift vectors in Theorem 2 (`szines.tex`, lines 474–482)

- **Source statement**: Theorem 2 assumes that $(\mathbb{R}^n, C)$ is properly $k$-colored by a
  subregular coloring defined by a unit-$C$-distance-avoiding set $C_1$ and shift vectors
  $v_1, \dots, v_k$ ($C_i \subseteq C_1 + v_i$), and states that $K = \{-v_1, \dots, -v_k\}$ is a
  "$k$-point configuration" whose translates are all avoided by the blue class $\mathbb{R}^n \setminus C_1$.
- **Note**: For a *regular* coloring ($C_i = C_1 + v_i$), pairwise disjointness of the
  nonempty translates forces $v_1, \dots, v_k$ to be pairwise distinct. For a *subregular*
  coloring ($C_i \subseteq C_1 + v_i$), two disjoint nonempty color classes can lie inside the same
  translate $C_1 + v$ ($v_i = v_j$), so the set $\{-v_1, \dots, -v_k\}$ can have cardinality
  strictly less than $k$ even when every color class is nonempty.
- **Counterexample**: `Papers.arxiv_2301_13695.exists_subregular_noninjective_shifts_plane`
  (`Papers/arxiv_2301_13695/SzlamCounterexamples.lean`) constructs a proper $17$-coloring of the
  planar Minkowski space $(\mathbb{R}^2, B_2)$ whose $17$ color classes are all nonempty and
  satisfy $C_i \subseteq C_1 + v_i$, while $\lvert\{-v_1, \dots, -v_{17}\}\rvert \le 16 < 17$.
- **Amended statements**:
  - `Papers.arxiv_2301_13695.theorem_two_subset` (`SzlamTheory.lean`) proves that
    $K_0 = \{-v_1, \dots, -v_k\}$ has cardinality $\le k$, $C_1$ avoids unit distance,
    $\mathbb{R}^n \setminus C_1$ avoids all translates of $K_0$, and consequently $k_n(C) < k$.
  - `Papers.arxiv_2301_13695.theorem_two` (`SzlamTheory.lean`) and
    `Papers.arxiv_2301_13695.theorem_two_minkowski` (`SzlamCounterexamples.lean`) prove that for
    every infinite metric additive group (in particular $(\mathbb{R}^n, C)$ for $n \ge 1$),
    $\{-v_1, \dots, -v_k\}$ extends to a finite configuration $K \supseteq \{-v_1, \dots, -v_k\}$
    of exact cardinality $k$ whose translates are all avoided by $\mathbb{R}^n \setminus C_1$.

---

### 2. Off-by-one shift in the subregular characterization of $k_n(C)$ (`szines.tex`, line 483)

- **Source statement**: Immediately after Theorem 2 (line 483), the text remarks:
  *"It follows that for all $n$ and $C$ the value $k_n(C)$ is exactly the smallest number $k$ such
  that there exists a subregular $k$-coloring of $(\mathbb{R}^n, C)$."*
- **Note**: By definition (line 464), $k_n(C)$ is the largest integer $m$ such that *every*
  configuration of at most $m$ points has a blue translate whenever the red class avoids unit
  $C$-distance. A subregular $k$-coloring produces a configuration of size $\le k$ with *no* blue
  translate (so $k_n(C) < k$, i.e., $k_n(C) + 1 \le k$), and failure of the Ramsey property at
  $k_n(C) + 1$ produces a subregular $(k_n(C) + 1)$-coloring via Szlam's Lemma I. Hence the minimum
  subregular coloring number equals $k_n(C) + 1$ rather than $k_n(C)$ (matching the $+1$ in Lemma 1,
  line 445: $k_n + 1 \ge \chi(\mathbb{R}^n)$).
- **Counterexamples**:
  - `Papers.arxiv_2301_13695.not_szlamNumber_eq_min_subregular_minkowski`
    (`SzlamCounterexamples.lean`) proves that for every $n \in \mathbb{N}$ and every centered
    symmetric convex body $C \subseteq \mathbb{R}^n$, $k_n(C)$ differs from the smallest positive
    $k$ admitting a subregular proper $k$-coloring of $(\mathbb{R}^n, C)$.
  - `Papers.arxiv_2301_13695.szlamNumber_real_one_eq_one`,
    `Papers.arxiv_2301_13695.min_subregular_real_one_eq_two`, and
    `Papers.arxiv_2301_13695.not_szlamNumber_eq_min_subregular_real_one`
    (`SzlamCounterexamples.lean`) compute explicitly on the $1$-dimensional Minkowski space
    $(\mathbb{R}^1, [-1, 1])$ that $k_1([-1, 1]) = 1$ whereas the minimum number of colors in a
    subregular proper coloring is $2$.
- **Amended statements**: `Papers.arxiv_2301_13695.szlamNumber_add_one_eq_min_subregular`,
  `Papers.arxiv_2301_13695.szlamNumber_add_one_eq_min_subregular_euclidean`, and
  `Papers.arxiv_2301_13695.szlamNumber_add_one_eq_min_subregular_minkowski`
  (`SzlamTheory.lean`, `SzlamCounterexamples.lean`) prove that $k_n(C) + 1$ equals the smallest
  positive $k$ admitting a subregular proper $k$-coloring of $(\mathbb{R}^n, C)$.

---

### 3. Coordinate subscript in separating line $l_1$ for the regular $22$-gon (`szines.tex`, lines 638 and 652)

- **Source statement**: In the Appendix (`szines.tex`, line 638), the first separating line $l_1$
  for the regular $22$-gon is printed as
  $$y - \sin\!\left(\frac{12\pi}{22}\right) - a^6_x - \frac{1}{300}
    = \frac{a^6_y - a^1_y}{a^6_x - a^1_x}\left(x - \cos\!\left(\frac{12\pi}{22}\right) - a^6_x\right),$$
  followed on line 652 by the statement that all vertex points of $H \oplus C/2$ lie below $l_1$.
- **Note**: The line $l_1$ is constructed in point-slope form by shifting the boundary line
  through the top-left vertex $(\cos(12\pi/22) + a^6_x, \sin(12\pi/22) + a^6_y)$ of $H \oplus C/2$
  upward by $\frac{1}{300}$. On the left-hand side of line 638, $-a^6_x$
  ($a^6_x = -\cos(2\pi/22) \approx -0.9595$) appears as a typographical slip in place of $-a^6_y$
  ($a^6_y = \sin(2\pi/22) \approx 0.2817$), shifting the line downward by
  $a^6_x - a^6_y \approx -1.2412$ so that vertices of $H \oplus C/2$ lie strictly above the printed
  line.
- **Counterexamples**:
  - `Papers.arxiv_2301_13695.twentyTwo_vertex_above_literal_line1` (`TwentyTwoGon.lean`) proves
    that the vertex $p = (\cos(12\pi/22) + a^6_x, \sin(12\pi/22) + a^6_y)$ belongs to the closed
    Minkowski sum $H \oplus C/2$ and satisfies `twentyTwoLiteralLine1Y (p 0) < p 1`.
  - `Papers.arxiv_2301_13695.exists_twentyTwo_hexTile_sum_above_literal_line1`
    (`TwentyTwoGon.lean`) proves that $0 + \mathrm{regHalfVertex}\,11\,6$ belongs to the half-open
    tile Minkowski sum $\mathrm{hexTile} + \frac{1}{2}C$ and likewise lies strictly above
    `twentyTwoLiteralLine1Y`.
- **Formalized statement**: Replacing $-a^6_x$ on the left-hand side with $-a^6_y$ defines
  `Papers.arxiv_2301_13695.twentyTwoRepairedLine1Y` (`TwentyTwoGon.lean`), for which all $26$
  vertices of $H \oplus C/2$ lie strictly below $l_1$
  (`twentyTwoMinkowskiVertices_below_repaired_line1`) and all $26$ vertices of $H_2 \oplus C/2$
  lie strictly above $l_1$ (`twentyTwoMinkowskiVertices_v1_above_repaired_line1`), establishing
  `exists_regularColoring_twenty_two_gon`.

## Source & Attribution

- **Title**: *Note on the chromatic number of Minkowski planes: the regular polygon case*
- **Author(s)**: Panna Gehér
- **Copyright**: Copyright © 2023 Panna Gehér (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13695 (`arXiv:2301.13695v1`, version `arXiv:2301.13695v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, lemma, corollary, geometric construction, and case calculation in
`szines.tex` (`arXiv:2301.13695v1`) is formalized inside
`namespace Papers.arxiv_2301_13695` on `Convex.MinkowskiNormedSpace`, `Polygon`, and
`SimpleGraph.unitDistGraph` under standard Lean axioms, with zero external axiomatizations and zero
unproved hypotheses. Introductory historical survey paragraphs (such as literature citations to de
Grey, Exoo–Fisher–Ismailescu, Frankl–Wilson, Larman–Rogers, and Kupavskii) are background context
not claimed as theorems of this note. Three minor statement and typographical discrepancies in
Section 4 and the Appendix are documented with verified counterexamples and adjusted formulations in
`## Formalization Notes`.

## Main Results

| Paper item (`szines.tex`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Section 1 Minkowski norm formula & affine invariance (lines 165–172) | `minkowski_isLeast_norm_pos_smul`, `minkowski_isLeast_norm_nonneg_smul`, `isometryEquivOfLinearEquiv`, `exists_regularColoring_iff_of_linearEquiv`, `exists_regularColoring_iff_of_affineEquiv`, `chromaticNumber_minkowskiNormedSpace_eq_of_affineEquiv` | `MinkowskiDefs.lean`, `Main.lean` |
| Section 1 regular coloring definition (line 231) | `IsRegularColoring`, `isRegularColoring_iff`, `IsRegularColoring.exists_shift_zero` | `MinkowskiDefs.lean` |
| **Theorem 1** (`\label{theorem1}`, lines 234–236): regular proper $6$-coloring and $\chi(\mathbb{R}^2, C) \le 6$ for regular $2k$-gons ($k \le 11$) | `theorem_one`, `theorem_one_regular`, `theorem_one_affine`, `exists_regularColoring_canonical_regular` | `Main.lean` |
| Section 2 hexagonal lattice–sublattice scheme & packing reduction (`\label{coloring}`, lines 248–324) | `hexTile`, `hexTile_partition`, `hexLatticeColorFn`, `hexLatticeColorFn_isRegular`, `exists_regularColoring_six_of_hexPacking`, `exists_regularColoring_six_of_triple` | `HexTile.lean`, `HexPacking.lean`, `RegularHexSetup.lean` |
| Individual even regular $2k$-gon colorings ($2k = 4, 6, \dots, 22$) | `exists_regularColoring_four_gon`, `exists_regularColoring_six_gon`, `exists_regularColoring_eight_gon`, `exists_regularColoring_ten_gon`, `exists_regularColoring_twelve_gon`, `exists_regularColoring_fourteen_gon`, `exists_regularColoring_sixteen_gon`, `exists_regularColoring_eighteen_gon`, `exists_regularColoring_twenty_gon`, `exists_regularColoring_twenty_two_gon` | `FourGon.lean`, `SixEightGon.lean`, `TenFourteenSixteenGon.lean`, `TwelveGon.lean`, `EighteenTwentyGon.lean`, `TwentyTwoGon.lean` |
| Section 3 regular dodecagon calculation (`\label{proof}`, lines 329–422) | `dodecagonMinkowskiVertices`, `dodecagonMinkowskiVertices_mem_sum`, `dodecagonMinkowskiVertices_below_line`, `exists_regularColoring_twelve_gon` | `TwelveGon.lean` |
| **Lemma 1 (Szlam I)** (`\label{SzlamI}`, lines 444–450): red-blue configuration avoidance implies $k$-colorability and $\chi \le k_n + 1$ | `szlam_one_subregular`, `szlam_one`, `szlam_one_colorable`, `chromaticNumber_le_szlamNumber_add_one`, `chromaticNumber_euclidean_le_szlamNumber_add_one`, `chromaticNumber_minkowski_le_szlamNumber_add_one` | `SzlamTheory.lean`, `SzlamCounterexamples.lean` |
| **Lemma 2 (Szlam II)** (`\label{SzlamII}`, lines 458–461): regular $k$-coloring yields $k$-point configuration and red-blue coloring | `szlam_two`, `szlam_two_exists` | `SzlamTheory.lean` |
| **Corollary** (lines 466–469): $6$-point configuration and red-blue coloring for regular $2k$-gons ($k \le 11$), $k_2(C) \le 5$ | `corollary_one`, `corollary_one_regular`, `corollary_one_affine` | `Main.lean` |
| **Theorem 2** (`\label{theorem2}`, lines 474–482): subregular converse (with repaired cardinality / extension) | `theorem_two_subset`, `theorem_two`, `theorem_two_euclidean`, `theorem_two_minkowski` | `SzlamTheory.lean`, `SzlamCounterexamples.lean` |
| Section 4 minimum subregular characterization (line 483, repaired $+1$) | `szlamNumber_add_one_eq_min_subregular`, `szlamNumber_add_one_eq_min_subregular_euclidean`, `szlamNumber_add_one_eq_min_subregular_minkowski` | `SzlamTheory.lean`, `SzlamCounterexamples.lean` |
| Appendix regular $22$-gon calculation (lines 569–652) | `twentyTwoA1`, `twentyTwoA2`, `twentyTwoA3`, `twentyTwoA6`, `twentyTwoMinkowskiPosVertices`, `twentyTwoMinkowskiVertices_below_repaired_line1`, `twentyTwoMinkowskiVertices_v1_above_repaired_line1`, `twentyTwoMinkowskiVertices_below_line2`, `twentyTwoMinkowskiVertices_v1_add_v2_above_line2`, `exists_regularColoring_twenty_two_gon` | `TwentyTwoGon.lean` |

## Module Layout

- `Papers/arxiv_2301_13695/` — Top-level umbrella module exporting the entire formalization.
- `Papers/arxiv_2301_13695/MinkowskiDefs.lean` — Minkowski gauge minimum characterization, `IsRegularColoring`, `IsSubregularColoring`, `IsSubregularBy`, and continuous linear / isometric invariance.
- `Papers/arxiv_2301_13695/TrigBounds.lean` — Degree-7 through degree-10 Maclaurin polynomial upper and lower bounds for `Real.cos` and `Real.sin` with quadrant interval helpers.
- `Papers/arxiv_2301_13695/RegularPolygonSetup.lean` — Regular `(2 * k)`-gon centroids, central symmetry, necessity of `2 ≤ k`, scaling/rotation reduction to circumradius `2` at angle `0`, and half-plane duality.
- `Papers/arxiv_2301_13695/FourGon.lean` — Closed-form gauge norm and regular proper $6$-coloring for the regular $4$-gon ($k = 2$).
- `Papers/arxiv_2301_13695/HexTile.lean` — Half-open centrally symmetric hexagon tile `hexTile`, edge linear forms, convex hull inclusion, and exact $\mathbb{Z} \times \mathbb{Z}$ plane partition.
- `Papers/arxiv_2301_13695/HexPacking.lean` — Strict half-open boundary exclusion, periodic lattice $6$-coloring `hexLatticeColorFn`, and Minkowski-sum packing properness criteria.
- `Papers/arxiv_2301_13695/RegularHexSetup.lean` — Half-radius regular polygon vertices `regHalfVertex`, edge-normal inner product bounds, and master Section 2 triple reduction `exists_regularColoring_six_of_triple`.
- `Papers/arxiv_2301_13695/SixEightGon.lean` — Shared polygon-verification lemmas and exact radical proofs for the regular $6$-gon ($k = 3$) and regular $8$-gon ($k = 4$).
- `Papers/arxiv_2301_13695/TwelveGon.lean` — Section 3 regular dodecagon ($k = 6$) proof, explicit Minkowski-sum vertices $B_1, \dots, B_8$, and separating line $l$.
- `Papers/arxiv_2301_13695/TenFourteenSixteenGon.lean` — Certified regular proper $6$-colorings for the regular $10$-gon ($k = 5$), $14$-gon ($k = 7$), and $16$-gon ($k = 8$).
- `Papers/arxiv_2301_13695/EighteenTwentyGon.lean` — Certified regular proper $6$-colorings for the regular $18$-gon ($k = 9$, using exact open-edge separation) and $20$-gon ($k = 10$).
- `Papers/arxiv_2301_13695/TwentyTwoGon.lean` — Appendix regular $22$-gon ($k = 11$) proof, $26$ Minkowski-sum boundary vertices, literal $l_1$ counterexamples, and repaired $l_1$ and $l_2$ separations.
- `Papers/arxiv_2301_13695/SzlamTheory.lean` — Section 4 asymmetric Ramsey translate property, Szlam numbers, Szlam's Lemmas I & II, subregular converse, and exact `szlamNumber + 1` characterization.
- `Papers/arxiv_2301_13695/SzlamCounterexamples.lean` — Finite-dimensional Euclidean/Minkowski boundedness and specializations, $1$-dimensional counterexample to literal line 483, and planar counterexample to shift distinctness in Theorem 2.
- `Papers/arxiv_2301_13695/Main.lean` — General affine invariance, synthesis of `theorem_one` and `corollary_one`, nontriviality lower bounds, and intended-domain non-vacuity witnesses.
