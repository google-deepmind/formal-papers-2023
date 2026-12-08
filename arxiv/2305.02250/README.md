# Formalization of `arXiv:2305.02250v1`: On linear intervals in the alt $\nu$-Tamari lattices

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On linear intervals in the alt $\nu$-Tamari lattices*
- **Author(s)**: Cesar Ceballos, Clément Chenevière
- **Copyright**: Copyright © 2024 Cesar Ceballos, Clément Chenevière (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02250 (`arXiv:2305.02250v1`); DOI: https://doi.org/10.5070/c64264254; *Combinatorial Theory* 4 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of all definitions, constructions,
lemmas, propositions, theorems, and corollaries in `arXiv:2305.02250v1`
(`alt-nu-tamari.tex`), establishing that for any fixed lattice path
$\nu$ and any increment vector $\delta$, the alt $\nu$-Tamari lattice $\mathrm{Tam}_\nu(\delta)$
is a lattice isomorphic to the rotation lattice of $(\delta, \nu)$-trees
$\mathrm{Tam}^{\mathrm{tr}}_\nu(\delta)$ and has the same number of linear intervals of every
length $\ell$ (Theorem 6.1), proved via explicit horizontal and reduced vertical flushing
bijections on left and right intervals.

- **Errata**: Two minor source discrepancies in `arXiv:2305.02250v1` (a typographical choice of
  $\nu = (1, 2, 0)$ for $\nu = (1, 1, 1)$ in Remark 6.2 and a swapped interval-endpoint notation
  $[T, T - L]$ in Proposition 6.6 Item 2) are formally documented with counterexample and repair
  theorems in [Formalization Notes](#formalization-notes).
- **Unproved remarks**: Remark 3.7 (, `alt-nu-tamari.tex:642-647`,
  informal commentary on left-flushing linear intervals from $\mathrm{Tam}^{\mathrm{tr}}_\nu$ to
  $\mathrm{Dyck}_\nu$) and Remark 6.3 (`alt-nu-tamari.tex:1499-1507`, mentioning without proof an
  adapted formula for right intervals in the $m$-Tamari case $\nu = (NE^m)^n$ and computational
  counts for $n = 5, m = 2$) are informal commentary remarks rather than numbered theorems of the
  paper.

## Shared `PaperLib` Foundations

Paper-independent carriers and background theorems from Sections 2–3 are formalized in reusable
`PaperLib` leaves (imported directly by the paper modules):

- `PaperLib.Order.Interval.LinearInterval`: `Order.IsLinearInterval`,
  `Order.linearIntervalsFinset`, and order-isomorphism invariance
  (`OrderIso.card_linearIntervals_eq`).
- `PaperLib.Combinatorics.NuTamari.Path`: $\nu$-paths (`Combinatorics.NuPath`), the
  $\nu$-Dyck lattice (`Combinatorics.NuDyck`), and path reversal (`Combinatorics.reverseNuPath`,
  `NuDyck.reverseIso`).
- `PaperLib.Combinatorics.NuTamari.Tree`: Ferrers diagrams (`IsFerrersPoint`,
  `ferrersFinset`), $\nu$-trees (`Combinatorics.NuTree`), tree rotations
  (`NuTree.RotationStep`), and the $\nu$-tree rotation poset (`Combinatorics.NuTreeTamari`).
- `PaperLib.Combinatorics.NuTamari.TreeReversal`: geometric reversal of $\nu$-trees
  (`NuTree.reverseEquiv`, `NuTreeTamari.reverseOrderIso`).
- `PaperLib.Combinatorics.NuTamari.HeightVector`: height-vector bijection
  (`NuTree.heightEquiv`) and the lattice structure on `NuTreeTamari`
  (`NuTreeTamari.instLattice`).
- `PaperLib.Combinatorics.NuTamari.TamariPoset`: $\nu$-altitude, $\nu$-rotations, and the
  $\nu$-Tamari poset (`Combinatorics.NuTamari`).
- `PaperLib.Combinatorics.NuTamari.RightFlushing`: the right-flushing order isomorphism
  $\mathrm{Tam}_\nu \cong \mathrm{Tam}^{\mathrm{tr}}_\nu$ (`NuTamari.rightFlushOrderIso`,
  Theorem 3.4 / Ceballos–Padrol–Sarmiento) and cover characterization
  (`NuTreeTamari.covBy_iff`, `NuTamari.covBy_iff`, Theorem 3.2 / Préville-Ratelle–Viennot).

## Paper Module Map (`namespace Papers.arxiv_2305_02250`)

Entry point: [`Papers/arxiv_2305_02250/`](Papers/arxiv_2305_02250/)

| Module | Paper Section(s) | Main Formalized Results |
|---|---|---|
| `DyckLinear.lean` | §2.1 | Left/right intervals in $\mathrm{Dyck}_\nu$; Lemma 2.5, Proposition 2.6, Corollary 2.7 |
| `NuDyckIntervals.lean` | §1, §2 | Staircase $(NE)^n$ correspondence; linear-interval distributions for $\nu = ENEEN$ `(7,8,4,1)` and $\nu = ENEENN$ `(16,24,16,3)` |
| `AltNuPaths.lean` | §4.1 | Increment vectors (`IsIncrementVec`), $\delta$-altitude, $\delta$-rotations, alt $\nu$-Tamari poset `WeightTamari` |
| `AltNuShift.lean` | §4.1 | Extremes $\delta^{\min}, \delta^{\max}$; $\check{\nu}$ shift reduction (Proposition 4.4); lattice structure (Corollary 4.5); order extension (Proposition 4.7); sharpness witness for $\check{\nu}_i \le \nu_i$ |
| `DeltaNuTrees.lean` | §4.2, §5.1 | $(\delta,\nu)$-trees (`WeightNuTree`), Lemma 4.8, Proposition 4.9, Theorem 4.11 (`WeightNuTreeTamari.rightFlushOrderIso`), Proposition 5.3 (row vectors) |
| `FlushBlockShift.lean` | §5.2–5.3 | Block-shift commutation lemmas for column-preserving and reduced-column-preserving transformations |
| `ColumnOrder.lean` | §5.2–5.3 | Column ordering and reduced-column ordering $\prec_\delta$ |
| `DownFlushing.lean` | §5.2–5.3 | Down-flushing and reduced down-flushing reconstruction (Lemmas 5.7 and 5.11) |
| `ColumnVectors.lean` | §5.2 | Column vectors, small-change lemma, full vertical flushing (Proposition 5.6, Lemmas 5.8 and 5.9) |
| `VerticalFlushing.lean` | §5.3 | Reduced column vectors, small-change lemma, reduced vertical flushing bijection $f^v_{\delta,\delta'}$ (Proposition 5.10, Lemmas 5.12 and 5.13) |
| `NuTreeShapes.lean` | §3.3 | Horizontal and vertical $L$-configurations on $\nu$-trees; left/right interval definitions |
| `NuTamariIntervals.lean` | §3.3 | Classification of linear intervals in $\mathrm{Tam}^{\mathrm{tr}}_\nu$ (Proposition 3.6); pentagon/square witnesses |
| `AltNuTreeIntervals.lean` | §5.0, §5.1, §5.4 | Classification of linear intervals in $\mathrm{Tam}^{\mathrm{tr}}_\nu(\delta)$ (Proposition 5.2); horizontal $L$'s and left-interval counting (Lemma 5.4, Proposition 5.5); vertical $L$'s and right-interval counting (Lemma 5.14, Proposition 5.15) |
| `LinearIntervalBijections.lean` | §6, §6.1, §6.2 | Horizontal flushing bijection on left intervals (Proposition 6.4, Corollary 6.5); reduced vertical flushing bijection on right intervals (Proposition 6.6, Corollary 6.7); Theorem 6.1 (`card_linearIntervals_weightTamari_eq`, `linearIntervalsEquivWeightTamari`); concrete $\mathrm{Tam}_\nu(\delta)$ distributions; Remark 6.2 counterexample and repair |

## Formalization Notes

This file records factual discrepancies identified in the compiled LaTeX source
`alt-nu-tamari.tex` (`arXiv:2305.02250v1`, Cesar Ceballos &
Clément Chenevière, *"On linear intervals in the alt $\nu$-Tamari lattices"*), together with
machine-checked counterexamples and sharp repairs verified under standard Lean axioms.

### 1. Remark 6.2 (`alt-nu-tamari.tex:1496`, , `arXiv:2305.02250v1`)

- **Source statement**: In illustrating that restricting $\mathrm{Tam}_{\check{\nu}}$ to
  $\nu$-paths fails linear-interval invariance when $\check{\nu}$ lies weakly below $\nu$ but
  violates $\check{\nu}_i \le \nu_i$ for some $i > 0$, Remark 6.2 states:
  *"For instance, for $\nu = (1,2,0)$ and $\check{\nu} = (1,2,0)$, the distribution of linear
  intervals in the resulting poset is $(5, 5, 1)$ but the distribution of linear intervals in
  $\mathrm{Tam}_\nu$ is $(5, 5, 2)$."*
- **Discrepancy**: Because $\nu = \check{\nu} = (1, 2, 0)$ are identical, the literal pair
  trivially satisfies $\check{\nu}_i \le \nu_i$ for every $i > 0$, the restricted poset coincides
  with $\mathrm{Tam}_{(1,2,0)}$ itself (which is a $7$-element lattice), and its linear-interval
  distribution is $(7, 8, 4, 1)$ rather than $(5, 5, 2)$ or $(5, 5, 1)$.
- **Formal counterexample (literal statement)**:
  `Papers.arxiv_2305_02250.rem_wrongcase_literal_typo_counterexample` in
  `Papers/arxiv_2305_02250/LinearIntervalBijections.lean` proves under standard Lean axioms that
  for $\nu = \check{\nu} = (1, 2, 0)$, the condition $\check{\nu}_i \le \nu_i$ holds for all
  $i > 0$ and the number of linear intervals of lengths $0, 1, 2, 3$ in $\mathrm{Tam}_{(1,2,0)}$
  is $(7, 8, 4, 1)$.
- **Sharp repair**: Replacing $\nu = (1, 2, 0)$ by the $5$-element staircase path
  $\nu = (1, 1, 1)$ while keeping $\check{\nu} = (1, 2, 0)$ gives a path $\check{\nu}$ lying
  weakly below $\nu$ with $\check{\nu}_1 = 2 > 1 = \nu_1$ where $\mathrm{Tam}_{(1,1,1)}$ has
  linear-interval distribution $(5, 5, 2)$ and the restriction of $\mathrm{Tam}_{(1,2,0)}$ to
  $(1,1,1)$-paths has linear-interval distribution $(5, 5, 1)$ (and two distinct minimal elements,
  $(1,1,1)$ and $(0,2,1)$). This repaired witness is formally proved in
  `Papers.arxiv_2305_02250.rem_wrongcase_repaired_witness`
  (`Papers/arxiv_2305_02250/LinearIntervalBijections.lean`). A smaller $3$-element witness
  $\nu = (1, 0, 1)$, $\check{\nu} = (1, 1, 0)$ demonstrating failure of both the lattice property
  and linear-interval invariance is also proved in
  `Papers.arxiv_2305_02250.wrongCheckNu_nonLattice_and_linearIntervals_witness`
  (`Papers/arxiv_2305_02250/AltNuShift.lean`).

### 2. Proposition 6.6 Item 2 (`alt-nu-tamari.tex:1605`, , `arXiv:2305.02250v1`)

- **Source statement**: Item 2 of Proposition 6.6 writes the bijection between right intervals as
  $[T, T - L] \to [T', T' - L']$.
- **Discrepancy**: In the rotation order on $(\delta, \nu)$-trees, subtracting a vertical $L$
  moves *downward* ($T - L \le T$), as correctly written in Lemma 5.14
  (`alt-nu-tamari.tex:1462`: *"$[T - L, T]$ is a right interval of length $\ell$"*) and in the
  proof of Proposition 5.15 (`alt-nu-tamari.tex:1480`). For $\ell \ge 1$, the reversed interval
  $[T, T - L]$ would be empty.
- **Formal counterexample**:
  `Papers.arxiv_2305_02250.prop_rightintervals_reversed_endpoints_counterexample` in
  `Papers/arxiv_2305_02250/LinearIntervalBijections.lean` proves under standard Lean axioms that
  for every $(\delta, \nu)$-tree $T$ and every vertical $L$ of length $\ell \ge 1$ in $T$,
  $T \not\le T - L$, the reversed interval $[T, T - L]$ is empty, and $[T, T - L]$ is not a right
  interval of length $\ell$, together with a concrete inhabited witness on $\nu = (1, 1)$,
  $\delta = (1)$, $\ell = 1$ where $[T - L, T]$ is a genuine right interval of length $1$ while
  $[T, T - L] = \emptyset$.
- **Repair**: Formalized with the intended interval order $[T - L, T] \mapsto [T' - L', T']$ in
  `Papers.arxiv_2305_02250.rightIntervalEquivVerticalFlush`,
  `Papers.arxiv_2305_02250.rightIntervalEquivVerticalFlush_apply`, and
  `Papers.arxiv_2305_02250.allRightIntervalsEquivVerticalFlush`
  (`Papers/arxiv_2305_02250/LinearIntervalBijections.lean`).
