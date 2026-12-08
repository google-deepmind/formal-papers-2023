# Formalization of *An alternate proof of Payan's theorem on cubelike graphs* (`arXiv:2303.06267`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record the compiled-source statement discrepancy identified while formalizing
Jonathan Cervantes and Mike Krebs, *An alternate proof of Payan's theorem on cubelike graphs*
(`arXiv:2303.06267v1`, submitted `2023-03-10`;
LaTeX source `chromatic-numbers-Cayley-graphs-Payan.tex`).
Only compiled TeX strictly preceding `\end{document}` is considered; `%`-commented lines and
`\begin{comment}...\end{comment}` blocks are excluded.

All numbered theorems and proofs in the paper (Theorem 2.1, Payan's theorem, and Theorem 2.2,
Sokolová's theorem) are mathematically valid under the paper's standing assumptions (in particular,
the standing positivity assumption $n > 0$ in the Section 2 definition of $Q_n^d$, formalized
explicitly as `0 < n` on `Papers.arxiv_2303_06267.chromaticNumber_cubeWithDiagonals_of_even`).

### Statement Discrepancy (with Counterexample and Adjusted formulations)

#### 1. Section 2, Remark 2.3 (`chromatic-numbers-Cayley-graphs-Payan.tex`, lines 298–299; `arXiv:2303.06267v1`)

- **Compiled source statement**: Remark 2.3 writes:
  > "We briefly digress to remark that Sokolová's theorem can be restated as follows. In any (not
  > necessarily proper) $3$-coloring of the vertices of an even-dimensional hypercube, there must
  > exist two antipodal vertices, both of which are assigned the same color."
- **Note**: Dropping properness on the hypercube $Q_n$ removes all adjacency constraints
  between non-antipodal vertices. For every positive integer $n$, the antipodal involution
  $v \mapsto v + w_n$ is fixed-point-free and partitions $(\mathbb{Z}/2\mathbb{Z})^n$ into $2^{n-1}$
  disjoint antipodal pairs $\{v, v + w_n\}$. Consequently, an unrestricted (and even surjective for
  $n \ge 2$) map $c : (\mathbb{Z}/2\mathbb{Z})^n \to \mathbb{Z}/3\mathbb{Z}$ can assign distinct
  colors to the two vertices of every antipodal pair. Non-$3$-colorability of
  $Q_n^d = \mathrm{Cay}((\mathbb{Z}/2\mathbb{Z})^n, \{e_1, \dots, e_n, w_n\})$ instead requires that
  the $3$-coloring already be *proper* on the hypercube edges $\{e_1, \dots, e_n\}$ (or, for an
  unrestricted $3$-coloring, concludes that some monochromatic pair is *either* hypercube-adjacent
  *or* antipodal).
- **Compiling Lean counterexample**: For every positive even integer $n$ (`0 < n`, `Even n`),
  `Papers.arxiv_2303_06267.exists_surjective_three_coloring_antipode_ne` and
  `Papers.arxiv_2303_06267.not_forall_unrestricted_three_coloring_exists_antipode_eq`
  (`Papers/arxiv_2303_06267/SokolovaTheorem.lean`) construct a surjective function
  `c : (Fin n → ZMod 2) → ZMod 3` satisfying `∀ v, c v ≠ c (v + cubeAntipode n)`.
- **Sharp amended statements** (all in `Papers/arxiv_2303_06267/SokolovaTheorem.lean`):
  1. **Proper hypercube $3$-coloring equivalence**: For every $n > 0$,
     `Papers.arxiv_2303_06267.not_colorable_three_cubeWithDiagonals_iff_hypercubeCayley_antipode_eq`
     proves that $Q_n^d$ is not properly $3$-colorable if and only if every *proper* $3$-coloring
     `c : (hypercubeCayleyGraph n).Coloring (ZMod 3)` of the $n$-dimensional hypercube $Q_n$
     assigns the same color to at least one antipodal pair `c v = c (v + cubeAntipode n)`.
     Combining this with Sokolová's theorem yields
     `Papers.arxiv_2303_06267.exists_antipode_color_eq_of_hypercubeCayley_coloring` and (on the
     canonical Boolean hypercube `SimpleGraph.hypercubeGraph n`)
     `Papers.arxiv_2303_06267.exists_antipode_color_eq_of_hypercubeGraph_coloring` for every
     positive even $n$.
  2. **Unrestricted $3$-coloring formulation**: For every positive even $n$ and every unrestricted
     function `c : (Fin n → ZMod 2) → ZMod 3`,
     `Papers.arxiv_2303_06267.exists_hypercube_adj_or_antipode_color_eq` proves that there exist
     vertices `u, v` with `c u = c v` that are either adjacent in the hypercube $Q_n$ or antipodal
     (`v = u + cubeAntipode n`).

## Source & Attribution

- **Title**: *An alternate proof of Payan's theorem on cubelike graphs*
- **Author(s)**: Jonathan Cervantes, Mike Krebs
- **Copyright**: Copyright © 2023 Jonathan Cervantes, Mike Krebs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06267 (`arXiv:2303.06267v1`, submitted `2023-03-10`;
  arXiv math.CO (2023); LaTeX source in `chromatic-numbers-Cayley-graphs-Payan.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2303_06267/`,
  `Papers/arxiv_2303_06267/*.lean`) and companion `README.md` are an AI-generated
  mathematical formalization adapted from the source preprint. No endorsement by or affiliation with
  the original authors or copyright holders is implied.

## Mathematical Scope

- **Scope**: Formalizes every compiled mathematical definition, theorem, remark, and proof argument
  in Sections 1 and 2 of `chromatic-numbers-Cayley-graphs-Payan.tex`
  (stopping strictly at `\end{document}` and excluding `\begin{comment}...\end{comment}` blocks and
  `%`-commented lines), together with the general method of Heuberger matrices and standardized
  abelian Cayley graphs cited from Cervantes and Krebs's companion paper. All paper declarations
  live inside `namespace Papers.arxiv_2303_06267`.
- **Standing conventions & formalization notes**:
  - In Section 2 (`line 290`), the $n$-dimensional cube-with-diagonals graph $Q_n^d$ is defined for
    a positive integer $n$; since `n : ℕ` includes `0`, positivity is stated explicitly as `0 < n`
    on `Papers.arxiv_2303_06267.chromaticNumber_cubeWithDiagonals_of_even` (with $\chi(Q_0^d) = 1$
    and $\chi(Q_n^d) = 2$ for odd $n$ proved alongside as boundary benchmarks).
  - One informal restatement in Remark 2.3 (`lines 298–299`) omits properness on the hypercube
    edges; see `## Formalization Notes` for a surjective antipode-distinct $3$-coloring
    counterexample and sharp repaired equivalences.

## Section-to-Module Mapping

| Source section | Mathematical content | Lean module |
|:--- |:--- |:--- |
| Cited Heuberger matrix method (Cervantes and Krebs companion paper) | Standardized abelian Cayley graphs $M^{\mathrm{SACG}}$, column/row operations, modulo-$2$ reduction, column-sum bipartiteness criterion, zero-row insertion & column-appending homomorphisms, coloring pullback | [`PaperLib/Combinatorics/SimpleGraph/HeubergerMatrix.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/HeubergerMatrix.lean) |
| Section 2 (`lines 288–295`) | Hypercube $Q_n$ (bridged to `SimpleGraph.hypercubeGraph`), cube-with-diagonals $Q_n^d$, base case $Q_2^d \cong K_4$, projection $Q_n^d \to Q_2^d$, upper bound $\chi(Q_n^d) \le 4$ | [`CubeWithDiagonals.lean`](Papers/arxiv_2303_06267/CubeWithDiagonals.lean) |
| Section 2 (`lines 292–299`) | Sokolová's inductive reduction, Theorem 2.2 ($\chi(Q_n^d) = 4$ for positive even $n$), $n = 0$ & odd-$n$ sharpness, Remark 2.3 counterexample & repaired equivalences | [`SokolovaTheorem.lean`](Papers/arxiv_2303_06267/SokolovaTheorem.lean) |
| Sections 1–2 (`lines 268–277, 303`) | Power-set symmetric difference group $\mathcal{P}(A) \simeq_+ (\mathbb{Z}/2\mathbb{Z})^n$, `IsCubelike`, Heuberger realization $(w_z^t \mid 2I_z)^{\mathrm{SACG}} \cong Q_{z-1}^d$, $z = 1$ loop obstruction | [`CubelikeGraphs.lean`](Papers/arxiv_2303_06267/CubelikeGraphs.lean) |
| Section 2 (`lines 270, 276, 284, 301–303`) | Homomorphism $Q_m^d \to X$ ($m > 0$ even) into nonbipartite cubelike graphs, Theorem 2.1 (Payan's theorem), $(\mathbb{Z}/2\mathbb{Z})^4$ and $\mathbb{Z}/5\mathbb{Z}$ witnesses | [`PayanTheorem.lean`](Papers/arxiv_2303_06267/PayanTheorem.lean) |
| Umbrella | Public re-export of all paper modules | [`Papers/arxiv_2303_06267/`](Papers/arxiv_2303_06267/) |

## Item-by-Item Correspondence Table

All declarations below reside in `namespace Papers.arxiv_2303_06267`:

| Source item (`chromatic-numbers-Cayley-graphs-Payan.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Section 1 (`line 268`) | `ofBoolRing_add_eq_diff_union_diff`, `powersetSymmDiffAddEquiv`, `powersetAddCayleyIsoZModTwo`, `IsCubelike`, `isCubelike_addCayley_powerset`, `isCubelike_iff_exists_powerset` | Power-set symmetric difference $X \triangle Y = (X \setminus Y) \cup (Y \setminus X)$ on `AsBoolRing (Set A)`, explicit isomorphism with $(\mathbb{Z}/2\mathbb{Z})^n$, and equivalence of cubelike graph definitions. |
| Section 1 (`line 270`) & Section 2, Theorem 2.1 (Payan's theorem, `lines 284, 303`) | `four_le_chromaticNumber_addCayley_zmod_two_of_not_isBipartite`, `chromaticNumber_addCayley_zmod_two_ne_three`, `toNat_chromaticNumber_addCayley_zmod_two_ne_three`, `four_le_chromaticNumber_addCayley_powerset_of_not_isBipartite`, `chromaticNumber_addCayley_powerset_ne_three`, `IsCubelike.four_le_chromaticNumber_of_not_isBipartite`, `IsCubelike.chromaticNumber_ne_three` | Every nonbipartite cubelike graph has chromatic number at least $4$; no cubelike graph has chromatic number $3$. |
| Section 2 (`line 290`) | `cubeBasisVec`, `cubeAntipode`, `hypercubeCayleyGraph`, `hypercubeCayleyIsoHypercube`, `cubeWithDiagonalsGenSet`, `cubeWithDiagonals` | $n$-dimensional hypercube $Q_n$ (with isomorphism to `SimpleGraph.hypercubeGraph n`) and cube-with-diagonals $Q_n^d = \mathrm{Cay}((\mathbb{Z}/2\mathbb{Z})^n, \{e_1, \dots, e_n, w_n\})$. |
| Section 2, Theorem 2.2 (Sokolová's theorem, `lines 292–296`) | `cubeWithDiagonalsTwoIsoComplete`, `sokolovaProjAddHom`, `sokolovaProjAddHom_image_cubeWithDiagonalsGenSet`, `sokolovaProjGraphHom`, `sokolovaPairColor`, `sokolovaReducedColoring`, `not_colorable_three_cubeWithDiagonals_of_even`, `chromaticNumber_cubeWithDiagonals_of_even`, `chromaticNumber_cubeWithDiagonals_zero`, `chromaticNumber_cubeWithDiagonals_of_odd` | Complete proof of Sokolová's theorem $\chi(Q_n^d) = 4$ for positive even $n$, plus $n = 0$ and odd-$n$ sharpness evaluations. |
| Section 2, Remark 2.3 (`lines 298–299`) | `exists_surjective_three_coloring_antipode_ne`, `not_forall_unrestricted_three_coloring_exists_antipode_eq`, `not_colorable_three_cubeWithDiagonals_iff_hypercubeCayley_antipode_eq`, `exists_antipode_color_eq_of_hypercubeCayley_coloring`, `exists_antipode_color_eq_of_hypercubeGraph_coloring`, `exists_hypercube_adj_or_antipode_color_eq` | Counterexample to the unrestricted-coloring phrasing and sharp repaired equivalences (see `## Formalization Notes`). |
| Section 2, Heuberger matrix proof of Theorem 2.1 (`lines 276, 301–303`) | `heubergerAllOnesMatrix`, `sacgHeubergerAllOnesIsoCubeWithDiagonals`, `hasHeubergerLoop_of_col_support_card_eq_one`, `exists_sacg_hom_heubergerAllOnesMatrix_of_not_isBipartite`, `exists_even_cubeWithDiagonals_hom_addCayley_zmod_two`, `IsCubelike.exists_even_cubeWithDiagonals_hom` | Explicit Heuberger presentation $(A \mid 2I_m) \cong (A' \mid 2I_m)$, odd-weight column selection, zero-row insertion $\tau_1$ and column appending $\tau_2$, $z = 1$ loop case, $Y \cong Q_{z-1}^d$, and homomorphism $Q_m^d \to X$ for positive even $m$. |

## Verification

From the repository root:

```bash
lake build --no-ansi -q PaperLib.Combinatorics.SimpleGraph.HeubergerMatrix Papers.arxiv_2303_06267
lake exe runLinter --no-build PaperLib.Combinatorics.SimpleGraph.HeubergerMatrix Papers.arxiv_2303_06267
lake exe module-system PaperLib.Combinatorics.SimpleGraph.HeubergerMatrix Papers.arxiv_2303_06267
lake exe axioms --module Papers.arxiv_2303_06267
```
