# Partial-Dual Genus Polynomial as a Weight System (`arXiv:2307.15211`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sergei Chmutov, *Partial-dual genus polynomial as a weight system*, [`arXiv:2307.15211`](https://arxiv.org/abs/2307.15211), published in *Communications in Mathematics*, Volume 31 (2023), Issue 3 (Special issue: in memory of Sergei Duzhin), pp. 113–129, DOI [`10.46298/cm.11709`](https://doi.org/10.46298/cm.11709).

All theorems, examples, basis/dimension computations, surface-classification proofs, and table-typo disproofs in `Papers/arxiv_2307_15211/` are proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical shared carriers from `Mathlib`, `TauCeti`, and `PaperLib`. Four printed typos in the order-4 polynomial table (`4(2+z)` for `4(2+2z)` at `commat.tex:362, 366, 385, 400`) are formally disproved and repaired; see [Formalization Notes](#formalization-notes). Section 5 (`commat.tex:482-505`) lists open research problems in prose and introduces no theorems or assumed conjectures.

## Source & Attribution

- **Title**: *Partial-dual genus polynomial as a weight system*
- **Author(s)**: Sergei Chmutov
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2307.15211 (`arXiv:2307.15211v3`); DOI: https://doi.org/10.46298/cm.11709; Communications in Mathematics, Volume 31 (2023), Issue 3 (Special issue: in memory of Sergei Duzhin) (January 22, 2024) cm:11709
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

Package modules: [`Papers/arxiv_2307_15211/`](Papers/arxiv_2307_15211/) (`Papers.arxiv_2307_15211`).

| Module | Paper Coverage | Key Formalized Declarations |
| :--- | :--- | :--- |
| [`RibbonExamples.lean`](Papers/arxiv_2307_15211/RibbonExamples.lean) | Sec. 2 (`commat.tex:76-173`, `242-260`, `274-287`) | `euler_formula_connected`, `euler_formula_surfaceGenus`, `sliding_lemma`, `partialDual_step_by_step`, `sum_coeffs_partialDualGenusPoly`, `exampleA`–`exampleD`, `exampleDFlipped`, `exampleCPartialDual`, `exampleCSlidedIsoCrossing`, `exists_spanningTree_partialDual_bouquet` |
| [`SmallOrders.lean`](Papers/arxiv_2307_15211/SmallOrders.lean) | Sec. 3 (`commat.tex:185-237`, `294-303`) | `cd1`, `cd21`, `cd22`, `cd31`–`cd35`, `card_chordDiagram_{one,two,three}`, `partialDualGenusPoly_cd*`, `vassilievBasis{1,2,3}`, `finrank_vassilievModule_{one,two,three}`, `vassiliev_cd31_eq_cd32`, `vassiliev_cd35_relation`, `vassilievMul`, `vassilievMul_of` |
| [`Caravan.lean`](Papers/arxiv_2307_15211/Caravan.lean) | Sec. 3.2 (`commat.tex:261-267`, one-vertex & chord-diagram caravan theorem) | `caravanMatching`, `caravanDiagram`, `caravanDiagram_partialDualGenusPoly`, `caravan_invariants`, `SlideEquiv`, `SlideIsoEquiv`, `oneVertex_slideIsoEquiv_caravan`, `chordDiagram_slideIsoEquiv_caravan` |
| [`SurfaceClassification.lean`](Papers/arxiv_2307_15211/SurfaceClassification.lean) | Sec. 3.2 (`commat.tex:262-267`, general connected ribbon graphs) | `SurfaceStep`, `SurfaceEquiv`, `ribbonDisk`, `connectedRibbonGraph_surfaceEquiv_caravan`, `connectedRibbonGraph_surfaceEquiv_ribbonDisk`, `connectedRibbonGraph_classification` |
| [`OrderFourTable.lean`](Papers/arxiv_2307_15211/OrderFourTable.lean) | Sec. 3 (`commat.tex:191-200`, `306-410`) | `d4_1`–`d4_18`, `card_chordDiagram_four`, `interlaceSorted_d4_table`, `partialDualGenusPoly_d4_1`–`partialDualGenusPoly_d4_18`, `d4_{9,10,14,17}_partialDualGenusPoly_ne_paper_typo`, all 12 `(4T)` relations, `d4WeightSystem`, `vassilievBasis4`, `finrank_vassilievModule_four` |
| [`MainResult.lean`](Papers/arxiv_2307_15211/MainResult.lean) | Sec. 4 (`commat.tex:413-480`) | `slideEdge_partialDual`, `partialDualGenusPoly_fourTerm`, `satisfiesFourTerm_partialDualGenusPoly`, `partialDualGenusPolyWeightSystem`, `partialDualGenusPolyVassilievMap`, `exists_fourTermConfig_ne`, `partialDualGenusPolyVassilievMap_{two,three}_ne_zero` |

## Upstream Dependencies

The paper formalization builds directly on canonical shared definitions and lemmas in `TauCeti` and `PaperLib`, including:
- `PaperLib.Combinatorics.RibbonGraph.{PartialDual,Surgery,GenusPolynomial,ComputableGenus,EdgeDeletion,Contraction}` (`TauCeti.RibbonGraph`, `partialDual`, `slideEdge`, `ribbonJoin`, `partialDualGenusPoly`, `computableGenusList`)
- `PaperLib.Combinatorics.ChordDiagram.{ConnectedSum,WeightSystem}` (`Combinatorics.ChordDiagram`, `connectedSum`, `Combinatorics.FourTermConfig`, `SatisfiesFourTerm`, `WeightSystem`, `VassilievModule`)
- `TauCeti.Combinatorics.PolygonalComplex.SurfaceModel` (`TauCeti.SurfaceModel`, `IsOrientable`, `eulerChar`, `boundaryDarts`)

## Verification

Verified on frozen `HEAD` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):
- `lake build`
- `lake exe runLinter --no-build 'Papers.arxiv_2307_15211.OrderFourTable'`
- `lake env .lake/build/bin/module-system 'Papers.arxiv_2307_15211.OrderFourTable'`

## Formalization Notes

Verified against `commat.tex` (Sergei Chmutov, *Partial-dual genus polynomial as a weight system*, `arXiv:2307.15211`, *Communications in Mathematics* 31(3), 2023, DOI `10.46298/cm.11709`). All counterexamples, disproofs, and corrected formulas are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2307_15211/OrderFourTable.lean`.

### Order-4 Table Polynomial Discrepancies (Repaired)

In the order-4 chord diagram table of Section 3.3 (`commat.tex:306-410`), four entries whose connected-sum decomposition is a disjoint product of two isolated chords and one crossing pair—namely $d^4_9$, $d^4_{10}$, $d^4_{14}$, and $d^4_{17}$, each having interlace sequence $(0)\vee(0)\vee(1,1)$—print the partial-dual genus polynomial as $4(2+z)$ (`commat.tex:362, 366, 385, 400`).

Since each isolated chord contributes factor $2$ and the crossing pair $d^2_2$ contributes $2 + 2z$, multiplicativity of the partial-dual genus polynomial gives:

$$
{}^{\partial}\Gamma_{d}(z) = 2 \cdot 2 \cdot (2 + 2z) = 4(2 + 2z) = 8 + 8z,
$$

whose coefficient sum is ${}^{\partial}\Gamma_d(1) = 16 = 2^4$, whereas the printed $4(2+z)$ evaluates at $z = 1$ to $12 \neq 2^4$ (contradicting Section 2.2, `commat.tex:167`, and also contradicting invariance under the `(4T)` relation, since $d^4_5 = 2d^4_6 - d^4_7$ and $d^4_{13} = 2d^4_{15} - d^4_{17}$ imply ${}^{\partial}\Gamma_{d^4_{17}}(z) = 2 \cdot 2(2 + 6z) - 16z = 8 + 8z = 4(2+2z)$).

| Diagram | Source location | Printed formula | Formal disproof (Lean 4) | Repaired formula & theorem |
| :--- | :--- | :--- | :--- | :--- |
| $d^4_9$ | `commat.tex:362` | $4(2+z)$ | `Papers.arxiv_2307_15211.d4_9_partialDualGenusPoly_ne_paper_typo`, `d4_9_eval_one_ne_twelve` | $4(2+2z)$ (`partialDualGenusPoly_d4_9`) |
| $d^4_{10}$ | `commat.tex:366` | $4(2+z)$ | `Papers.arxiv_2307_15211.d4_10_partialDualGenusPoly_ne_paper_typo`, `d4_10_eval_one_ne_twelve` | $4(2+2z)$ (`partialDualGenusPoly_d4_10`) |
| $d^4_{14}$ | `commat.tex:385` | $4(2+z)$ | `Papers.arxiv_2307_15211.d4_14_partialDualGenusPoly_ne_paper_typo`, `d4_14_eval_one_ne_twelve` | $4(2+2z)$ (`partialDualGenusPoly_d4_14`) |
| $d^4_{17}$ | `commat.tex:400` | $4(2+z)$ | `Papers.arxiv_2307_15211.d4_17_partialDualGenusPoly_ne_paper_typo`, `d4_17_eval_one_ne_twelve` | $4(2+2z)$ (`partialDualGenusPoly_d4_17`) |

### Minor Typographical Notes in `commat.tex`

1. **Table row $d^4_8$ (`commat.tex:356`)**: The polynomial entry reads ${}^\partial\Gamma_{d^4_2}(z) = 16$, where the subscript $d^4_2$ is a typographical slip for $d^4_8$ (since row $d^4_2$ at `commat.tex:325` gives ${}^\partial\Gamma_{d^4_2}(z) = 2 + 10z + 4z^2$). Formalized for $d^4_8$ as `Papers.arxiv_2307_15211.partialDualGenusPoly_d4_8` ($= 16$).
2. **Table row $d^4_{15}$ (`commat.tex:390`)**: The polynomial entry reads ${}^\partial\Gamma_{d^4_{11}}(z) = 2(2+6z)$, where the subscript $d^4_{11}$ is a typographical slip for $d^4_{15}$ (row $d^4_{11}$ already appears at `commat.tex:371`; both $d^4_{11}$ and $d^4_{15}$ equal $2(2+6z)$). Formalized for $d^4_{15}$ as `Papers.arxiv_2307_15211.partialDualGenusPoly_d4_15` ($= 2(2 + 6X)$).
