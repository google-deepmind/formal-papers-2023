# The First Example of a Simple 2-(81, 6, 2) Design

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Anamari Nakic, *The first example of a simple 2-(81, 6, 2) design*
(`arXiv:2307.08784v1`, submitted 2023-07-17; *Examples and Counterexamples* 1 (2021), 100005).

All theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry`s and zero external-theorem or oracle hypotheses. In particular, rather than
assuming the existence of a prior non-simple `2-(81, 6, 2)` design from Greig–Mullin as an axiom,
this formalization explicitly constructs and verifies Greig–Mullin's non-simple `2-(81, 6, 2)` design
alongside Nakic's simple strictly additive design.

## Formalization Notes

Source: Anamari Nakic, *The first example of a simple $2-(81,6,2)$ design*, `arXiv:2307.08784v1`
(submitted 2023-07-17; *Examples and Counterexamples* 1 (2021), 100005; LaTeX source `main.tex`).

The main construction and theorem of the paper (Section 2, lines 185–255) hold verbatim. The
items below document three statement discrepancies in the introductory affine-geometry remarks in
Section 1 (lines 171–178), where the field-size condition `q > 2` (or multiset vs. set convention at
`q = 2`) is left unstated.

---

### 1. Point–Line `2-(q^n, q, 1)` Designs of `AG(n, q)` at `q = 2`

- **Source location**: Section 1, lines 171–172 of `main.tex`
  ("Among the strictly additive 2-designs with $\lambda = 1$ we obviously have the point-line
  $2-(q^n, q, 1)$ designs associated with $\mathrm{AG}(n, q)$, the $n$-dimensional affine geometry
  over the field of order $q$.").
- **Note**: The statement omits the restriction `q > 2`. In `AG(n, 2)` (`q = 2`), every
  affine line `{a, a + v}` sums to `v ≠ 0` in `𝔽₂ⁿ`. For `n = 1`, the unique abelian group of
  order `2` has nonzero sum, and for `n ≥ 2` every `2`-subset is a line, so any three points yield
  two blocks `{x, y}` and `{x, z}` differing by one element, preventing additivity altogether.
- **Lean counterexample**: `Papers.arxiv_2307_08784.ag_two_two_pointLine_not_additive` in
  `Papers/arxiv_2307_08784/Introduction.lean` (via
  `Finset.not_isAdditiveDesign_affineLines_of_card_eq_two` and
  `Finset.not_isStrictlyAdditiveDesign_affineLines_of_card_eq_two` in
  `PaperLib/Combinatorics/BlockDesign/AffineLines.lean`) proves on the genuine affine plane
  `AG(2, 2)` (`Fin 2 → ZMod 2`) that `Finset.affineLines (ZMod 2) (Fin 2 → ZMod 2)` is a
  `(4, 2, 1)`-BIBD that is neither additive nor strictly additive.
- **Sharp amended statement**: `Papers.arxiv_2307_08784.ag_pointLine_isBIBD_and_strictlyAdditive` in
  `Papers/arxiv_2307_08784/Introduction.lean` proves that whenever `1 ≤ Module.finrank F V` and
  `2 < Fintype.card F`, `Finset.affineLines F V` is a zero-sum, strictly additive
  `(q^n, q, 1)`-BIBD.

---

### 2. Unions of Pairwise Disjoint Lines in `AG(n, q)` at `q = 2`

- **Source location**: Section 1, lines 173–176 of `main.tex`
  ("... it is natural to look for $2-(q^n, mq, \lambda)$ designs whose points are those of
  $\mathrm{AG}(n, q)$ and whose blocks are union of $m$ pairwise disjoint lines. Indeed such a
  design would be strictly additive automatically.").
- **Note**: The claim that any such design is automatically strictly additive requires `q > 2`
  (so that individual lines sum to zero). Over `𝔽₂` (`q = 2`), disjoint skew lines in `AG(3, 2)`
  need not sum to zero, and the `(8, 4, 15)`-BIBD of all `4`-element subsets of `𝔽₂³`—every block
  of which is a union of two disjoint affine lines—is not additive.
- **Lean counterexample**: `Papers.arxiv_2307_08784.ag_three_two_disjointLineUnions_not_additive` in
  `Papers/arxiv_2307_08784/Introduction.lean` constructs two disjoint skew lines in
  `AG(3, 2)` (`Fin 3 → ZMod 2`) with nonzero sum, proves that every `4`-element subset of `𝔽₂³` is a
  union of two disjoint affine lines in `Finset.affineLines (ZMod 2) (Fin 3 → ZMod 2)`, and shows
  that the resulting `(8, 4, 15)`-BIBD is neither additive nor strictly additive.
- **Sharp amended statement**: `Papers.arxiv_2307_08784.ag_disjointLineUnions_strictlyAdditive` and
  `Papers.arxiv_2307_08784.ag_disjointLineUnions_strictlyAdditive_indexed` in
  `Papers/arxiv_2307_08784/Introduction.lean` prove that whenever `2 < Fintype.card F`, every
  block family whose blocks are unions of pairwise disjoint lines in `Finset.affineLines F V` has
  zero-sum blocks in `V` and is strictly additive.

---

### 3. Set of Two-Parallel-Line Unions in `AG(2, q)` at `q = 2`

- **Source location**: Section 1, lines 176–178 of `main.tex` ("It is
  quite evident that the set of all possible unions of two parallel lines of an affine plane
  $\mathrm{AG}(2, q)$ is a $2-(q^2, 2q, 2q - 1)$ design.").
- **Note**: When `q = 2`, each of the three parallel classes of `AG(2, 2)` partitions the
  four points of `𝔽₂²` into two parallel lines of size `2`, so every pair of distinct parallel lines
  has union equal to all of `𝔽₂²`. Thus, as a *set* of blocks (without multiplicity), there is only
  `1` block (`{𝔽₂²}`), forming a `2-(4, 4, 1)` design rather than a `2-(4, 4, 3)` design (`2q - 1 = 3`).
  Only the *indexed multiset* over unordered pairs of distinct parallel lines yields a (non-simple)
  `2-(4, 4, 3)` design.
- **Lean counterexample**: `Papers.arxiv_2307_08784.ag_two_two_parallelLinePairUnions_collapse` in
  `Papers/arxiv_2307_08784/Introduction.lean` proves on `AG(2, 2)` (`Fin 2 → ZMod 2`) that
  `Finset.parallelLinePairUnions (ZMod 2) (Fin 2 → ZMod 2)` has cardinality `1` and is a
  `(4, 4, 1)`-BIBD rather than a `(4, 4, 3)`-BIBD, whereas the indexed family
  `BlockIncidence.parallelLinePairs (ZMod 2) (Fin 2 → ZMod 2)` is a non-simple strictly additive
  `(4, 4, 3)`-BIBD.
- **Sharp amended statement**: `Papers.arxiv_2307_08784.ag2_parallelLinePairUnions_isBIBD_and_inter`
  in `Papers/arxiv_2307_08784/Introduction.lean` proves that whenever `Module.finrank F V = 2` and
  `2 < Fintype.card F`, the set `Finset.parallelLinePairUnions F V` is a zero-sum, strictly
  additive `(q^2, 2q, 2q - 1)`-BIBD whose canonical indexing is simple and whose distinct blocks
  intersect in `0`, `4`, or `q` points.

## Source & Attribution

- **Title**: *The first example of a simple $2-(81,6,2)$ design*
- **Author(s)**: Anamari Nakic
- **Copyright**: Copyright © 2023 Anamari Nakic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08784v1 (`arXiv:2307.08784v1`, submitted 2023-07-17); DOI: https://doi.org/10.1016/j.exco.2021.100005; Examples and Counterexamples, 1, 2021, 100005
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Divisibility & isomorphism invariance**: point replication number `r = (v - 1) * λ / (k - 1)`,
  total block count `b = λ * v * (v - 1) / (k * (k - 1))`, divisibility conditions, specialization
  to `(81, 6, 2)` (`r = 32`, `b = 432 = 27 * 16`), isomorphism invariance of BIBD parameters,
  simplicity, additivity, and strict additivity, and non-isomorphism between simple and non-simple
  designs.
- **Affine geometry & strictly additive designs**: `AG(n, q)` point–line `(q^n, q, 1)`-BIBDs,
  strict additivity of arbitrary disjoint-line union families for `q > 2`, and `AG(2, q)`
  parallel line-pair union `(q^2, 2q, 2q - 1)`-BIBDs with intersection sizes in `{0, 4, q}` for
  `q > 2`, plus sharpness counterexamples at `q = 2`.
- **Nakic's simple strictly additive `2-(81, 6, 2)` design**: explicit construction of the `16`
  orbit representatives on `Fin 4 → ZMod 3` (`AG(4, 3)`), verification against the `16` literal
  blocks in Section 2, stabilizer size `3`, orbit size `27`, pairwise disjointness of the `16`
  orbits, block count `432`, uniform pair-coverage count `2`, simplicity, parallel-line-pair
  decomposition, and strict additivity.
- **Greig–Mullin's non-simple `2-(81, 6, 2)` design & lower bound**: explicit inflation of a
  symmetric `(16, 6, 2)` biplane difference set in `Fin 4 → ZMod 2` via `TD(6, 5)` over `ZMod 5`
  plus `16` duplicated `6`-blocks, yielding `400` simple blocks and `16` pairs of repeated blocks,
  and proving that the number of isomorphism classes of `2-(81, 6, 2)` designs is at least `2`.
- **Literature survey remarks omitted**: Section 1–2 historical remarks on Hanani's general
  existence spectrum for `2-(v, 6, λ)` (`λ > 1`), the `29` open values for `2-(v, 6, 1)`, the
  Mathon–Rosa design tables, and the Caggegi–Falcone uniqueness characterization of `AG(2, q)`
  parallel line-pair unions (`q` odd) are background citations not used in the proof and are not
  formalized.

## Module Map

| Source section | Lean module | Main results |
|:--- |:--- |:--- |
| Section 1 (lines 147–184) & Section 2 (line 200) | `Papers/arxiv_2307_08784/Introduction.lean` | `Papers.arxiv_2307_08784.bibd_point_degree_and_block_count`, `Papers.arxiv_2307_08784.bibd_81_6_2_params`, `Papers.arxiv_2307_08784.iso_preserves_bibd_simplicity_additivity`, `Papers.arxiv_2307_08784.ag_pointLine_isBIBD_and_strictlyAdditive`, `Papers.arxiv_2307_08784.ag_disjointLineUnions_strictlyAdditive`, `Papers.arxiv_2307_08784.ag_disjointLineUnions_strictlyAdditive_indexed`, `Papers.arxiv_2307_08784.ag2_parallelLinePairUnions_isBIBD_and_inter`, and `q = 2` counterexamples |
| Section 2 (lines 195–248) | `Papers/arxiv_2307_08784/NakicDesign.lean` | `Papers.arxiv_2307_08784.nakicBaseBlock_eq_literal`, `Papers.arxiv_2307_08784.pairwiseDisjoint_nakicOrbits`, `Papers.arxiv_2307_08784.sum_addDiffCount_nakicBaseBlock`, `Papers.arxiv_2307_08784.card_nakicDesignBlocks`, `Papers.arxiv_2307_08784.isBIBD_nakicDesignBlocks`, `Papers.arxiv_2307_08784.isSimple_nakicIndexedBlocks`, `Papers.arxiv_2307_08784.exists_parallel_affineLines_of_mem_nakicDesignBlocks`, `Papers.arxiv_2307_08784.isStrictlyAdditiveDesign_nakicDesignBlocks` |
| Section 2 (lines 190–194) | `Papers/arxiv_2307_08784/GreigMullinDesign.lean` | `Papers.arxiv_2307_08784.gmBlocks`, `Papers.arxiv_2307_08784.isBIBD_gmBlocks`, `Papers.arxiv_2307_08784.not_isSimple_gmBlocks`, `Papers.arxiv_2307_08784.card_repeated_blocks_gmBlocks`, `Papers.arxiv_2307_08784.isEmpty_iso_gmBlocks_of_isSimple` |
| Section 2 (lines 250–252) | `Papers/arxiv_2307_08784/NonIsomorphicDesigns.lean` | `Papers.arxiv_2307_08784.isEmpty_iso_nakic_gm`, `Papers.arxiv_2307_08784.exists_two_non_isomorphic_bibd_81_6_2`, `Papers.arxiv_2307_08784.two_le_card_iso_classes_bibd_81_6_2` |
| Root export | `Papers/arxiv_2307_08784/` | Re-exports all four modules |
