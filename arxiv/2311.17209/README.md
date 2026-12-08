# A Note on the Converse Bricard Property of Projective Planes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Zoltán Szilasi, *"A note on the converse Bricard
property of projective planes"* (`arXiv:2311.17209`), constructed under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

## Formalization Notes

The notes below record intermediate computational discrepancies observed while formalizing
Zoltán Szilasi, *"A note on the converse Bricard property of projective planes"*
(`arXiv:2311.17209`, compiled source `bricard.tex`).

All main theorems in the paper—Theorem 3.1 (duality of the Bricard property and its converse) and
Theorem 4.1 (failure of the converse Bricard property in the octonion plane)—remain completely valid.
With the repaired intermediate coordinates below, the counterexample configuration in Section 4
still satisfies collinearity of $D, E, F$ and non-concurrency of $\overleftrightarrow{A'P}, \overleftrightarrow{B'Q}, \overleftrightarrow{C'R}$.

### Section 4 Coordinate Calculations (`bricard.tex`, lines 212–232)

All four items below are verified directly in Lean in
[`OctonionCounterexample.lean`](Papers/arxiv_2311_17209/OctonionCounterexample.lean) on the authentic octonion algebra
`TableOctonion` and projective plane `(ProjPoint TableOctonion, ProjLine TableOctonion)`:

1. **Line $\overleftrightarrow{A'C'}$ and intersection $Q$ (`bricard.tex`, lines 215–217)**
   - **Printed text**: writes $(i - k)^{-1} = -\frac{1}{2}i - \frac{1}{2}k$, leading to
     $$\overleftrightarrow{A'C'}\left\langle -\frac{1}{2}-\frac{1}{2}i-\frac{1}{2}k+\frac{1}{2}K, 1, \frac{1}{2}+\frac{1}{2}i+\frac{1}{2}k+\frac{1}{2}K \right\rangle, \quad Q\left[\frac{1}{2}+\frac{1}{2}i-\frac{1}{2}k+\frac{1}{2}K, 0, 1\right].$$
   - **Note**: $(i - k)(-\frac{1}{2}i - \frac{1}{2}k) = -K \neq 1$; the printed line
     $\overleftrightarrow{A'C'}$ is not incident with $C'[k, -k, 1]$ (the incidence sum evaluates
     to $1 + i - k + K \neq 0$), and the printed $Q$ does not lie on the true line
     $\overleftrightarrow{A'C'}$.
   - **Amended values**: $(i - k)^{-1} = -\frac{1}{2}i + \frac{1}{2}k$,
     $$\overleftrightarrow{A'C'}\left\langle \frac{1}{2}-\frac{1}{2}i+\frac{1}{2}k+\frac{1}{2}K, 1, \frac{1}{2}-\frac{1}{2}i+\frac{1}{2}k-\frac{1}{2}K \right\rangle, \quad Q\left[-\frac{1}{2}+\frac{1}{2}i+\frac{1}{2}k+\frac{1}{2}K, 0, 1\right].$$
   - **Lean verification**: `section4_line215_inv_discrepancy`.

2. **Intersection $R = \overleftrightarrow{AB} \cap \overleftrightarrow{A'B'}$ (`bricard.tex`, line 222)**
   - **Printed text**: correctly computes $e_1 = \frac{1}{2} - \frac{1}{2}i + \frac{1}{2}j - \frac{1}{2}l$
     and $e_2 = \frac{1}{2} - \frac{1}{2}i - \frac{1}{2}j - \frac{1}{2}l$ for $\overleftrightarrow{A'B'}$,
     then writes $R\left[1, -\frac{1}{2}+\frac{1}{2}i-\frac{1}{2}j-\frac{1}{2}l, 0\right]$.
   - **Note**: since $[1, s, 0] \in \langle e_1, 1, e_2 \rangle$ requires $e_1 + s = 0$,
     the sign of the $l$-coefficient in $s = -e_1$ is $+\frac{1}{2}l$ rather than $-\frac{1}{2}l$;
     the printed $R$ does not lie on $\overleftrightarrow{A'B'}$.
   - **Amended value**: $R\left[1, -\frac{1}{2}+\frac{1}{2}i-\frac{1}{2}j+\frac{1}{2}l, 0\right]$.
   - **Lean verification**: `section4_line222_pointR_discrepancy`.

3. **Joining lines $\overleftrightarrow{A'P}$, $\overleftrightarrow{B'Q}$, $\overleftrightarrow{C'R}$ (`bricard.tex`, line 224)**
   - **Printed text**:
     $$\overleftrightarrow{A'P}\left\langle \frac{1}{2}i+\frac{1}{2}l-\frac{1}{2}J-\frac{1}{2}K, 1, \frac{1}{2}-\frac{1}{2}j+\frac{1}{2}k+\frac{1}{2}I \right\rangle,$$
     $$\overleftrightarrow{B'Q}\left\langle \frac{1}{2}j-\frac{1}{6}l-\frac{1}{6}I-\frac{1}{6}J, 1, -\frac{1}{2}j-\frac{1}{6}l+\frac{1}{6}I-\frac{1}{6}J \right\rangle,$$
     $$\overleftrightarrow{C'R}\left\langle \frac{1}{2}-\frac{1}{2}i+\frac{1}{2}j+\frac{1}{2}l, 1, \frac{1}{2}k+\frac{1}{2}I-\frac{1}{2}J-\frac{1}{2}K \right\rangle.$$
   - **Note**: the printed $\overleftrightarrow{A'P}$ has negated first coordinate and does not
     pass through $A'[i, -1, 1]$; the printed $\overleftrightarrow{B'Q}$ has $\pm\frac{1}{6}$
     coefficients on $l, I, J$ (in addition to using the printed $Q$) and does not pass through
     $B'[-1, j, 1]$; the printed $\overleftrightarrow{C'R}$ corresponds to the sign-flipped $R$ from
     line 222 and does not pass through the true $R$.
   - **Amended lines**:
     $$\overleftrightarrow{A'P}\left\langle -\frac{1}{2}i-\frac{1}{2}l+\frac{1}{2}J+\frac{1}{2}K, 1, \frac{1}{2}-\frac{1}{2}j+\frac{1}{2}k+\frac{1}{2}I \right\rangle,$$
     $$\overleftrightarrow{B'Q}\left\langle \frac{1}{2}j-\frac{1}{2}l+\frac{1}{2}I-\frac{1}{2}J, 1, -\frac{1}{2}j-\frac{1}{2}l+\frac{1}{2}I-\frac{1}{2}J \right\rangle,$$
     $$\overleftrightarrow{C'R}\left\langle \frac{1}{2}-\frac{1}{2}i+\frac{1}{2}j-\frac{1}{2}l, 1, \frac{1}{2}k+\frac{1}{2}I+\frac{1}{2}J-\frac{1}{2}K \right\rangle.$$
   - **Lean verification**: `section4_line224_lines_discrepancy`.

4. **Inverse and intersection $\overleftrightarrow{A'P} \cap \overleftrightarrow{C'R}$ (`bricard.tex`, lines 227–232)**
   - **Printed text**: writes
     $$\left(\frac{1}{2}i+\frac{1}{2}j+\frac{1}{2}J+\frac{1}{2}K\right)^{-1} = \frac{1}{4}+\frac{1}{2}i-\frac{1}{4}j-\frac{1}{4}J-\frac{1}{4}K$$
     and computes an intersection point $X_{\text{paper}}$ which fails incidence with the printed
     $\overleftrightarrow{B'Q}$ (note also the parenthesization typo in the real-part formula on line
     232, where $-\frac{5}{8}$ appears inside $(\frac{1}{6}I - \frac{5}{8})$).
   - **Note**: since $\lVert \frac{1}{2}i+\frac{1}{2}j+\frac{1}{2}J+\frac{1}{2}K \rVert^2 = 1$,
     the true inverse is $-\frac{1}{2}i-\frac{1}{2}j-\frac{1}{2}J-\frac{1}{2}K$; moreover, the printed
     $X_{\text{paper}}$ lies on neither the true lines $\overleftrightarrow{A'P}, \overleftrightarrow{C'R}$
     nor the printed lines $\overleftrightarrow{A'P}, \overleftrightarrow{C'R}$.
   - **Amended intersection & non-concurrency check**: the true lines $\overleftrightarrow{A'P}$
     and $\overleftrightarrow{C'R}$ intersect at
     $$X = \left[-j,\; -\frac{1}{2}-\frac{1}{2}i+\frac{1}{2}j-\frac{1}{2}k+\frac{1}{2}l-\frac{1}{2}I-\frac{1}{2}J+\frac{1}{2}K,\; 1\right],$$
     and evaluating the incidence form of the true line $\overleftrightarrow{B'Q}$ at $X$ yields
     $-J + K \neq 0$, confirming non-concurrency of $\overleftrightarrow{A'P}$,
     $\overleftrightarrow{B'Q}$, and $\overleftrightarrow{C'R}$.
   - **Lean verification**: `section4_line227_inv_and_inter_discrepancy` and `counter_lines_not_concurrent`.

## Source & Attribution

- **Title**: *A note on the converse Bricard property of projective planes*
- **Author(s)**: Zoltán Szilasi
- **Copyright**: Copyright © 2023 Zoltán Szilasi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.17209 (`arXiv:2311.17209v1`); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

All definitions, constructions, intermediate implications, and main theorems (**Theorem 3.1** and
**Theorem 4.1**) from `bricard.tex` (under
`namespace Papers.arxiv_2311_17209`) are formalized unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`). Cited external background theorems from Sections 1–2
that are not needed to prove Theorems 3.1 or 4.1—namely `(D9) ∧ Fano → (D10)` (Heyting),
Desarguesianity implying the Bricard properties (Linehan), the Bruck–Kleinfeld–Skornyakov
classification (bypassed by proving the inverse property directly from the Moufang identities), the
converse coordinatization of abstract Moufang planes by alternative division rings (Hughes–Piper /
Stevenson), and the associativity characterization of Desarguesianness among $\mathbb{P}^2(R)$—are
not formalized here.

Formalized results:

1. **Incidence geometry & duality (Sections 1 & 3)** —
   [`IncidenceProperties.lean`](Papers/arxiv_2311_17209/IncidenceProperties.lean):
   - Classical projective plane axioms `(P1)`–`(P3)` (`IsProjectivePlaneAxioms`) proved equivalent
     to `Nonempty (Configuration.ProjectivePlane P L)`
     (`isProjectivePlaneAxioms_iff_nonempty_projectivePlane`).
   - `Collinear`, `Concurrent`, `IsTriangle` (with side lines `sideBC`, `sideAC`, `sideAB` and
     dual side triangle `dualSides`), `CentrallyPerspectiveFrom`, `AxiallyPerspectiveFrom`,
     `DesarguesProperty` `(D11)`, `LittleDesarguesProperty` `(D10)` / `IsMoufangPlane`,
     `D9Property` `(D9)`, and `FanoProperty`, plus incidence-isomorphism invariance (`Iso.*`).
   - Synthetic proofs of `(D11) → (D10)` (`littleDesarguesProperty_of_desarguesProperty`) and
     `(D10) → (D9)` (`d9Property_of_littleDesarguesProperty`).
   - `BricardProperty`, `ConverseBricardProperty`, and **Theorem 3.1**
     (`bricardProperty_dual_iff_converseBricardProperty`): `BricardProperty (Dual L) (Dual P) ↔ ConverseBricardProperty P L`.

2. **Alternative division rings & $\mathbb{P}^2(R)$ (Section 2)** —
   [`AlternativePlane.lean`](Papers/arxiv_2311_17209/AlternativePlane.lean):
   - Loop axioms (`IsLoopAxioms`) and the classical alternative division ring axioms
     (`IsAlternativeDivisionRingAxioms`), proved equivalent to
     `NonAssocRing.IsDivisionRing R ∧ IsAlternative R` (`isAlternativeDivisionRingAxioms_iff`).
   - Direct constructive proofs of two-sided inverses (`altInv`) and both inverse properties
     `altInv a * (a * b) = b`, `a * (altInv a * b) = b`, `b * a * altInv a = b`,
     `b * altInv a * a = b` directly from the Moufang identities and division-ring cancellation.
   - Coordinate construction of the projective plane `(ProjPoint R, ProjLine R)` over any
     alternative division ring `R` (`instProjectivePlaneProjPoint`), explicit collineations
     (`translation`, `shear`, `swapXZ`, `swapXY`) proving transitivity on incident point–line pairs
     (`exists_collineation_infVert_lineInf`), and complete proofs of `(D10)` and `(D9)`
     (`littleDesarguesProperty_projPlane`, `isMoufangPlane_projPlane`, `d9Property_projPlane`).

3. **Octonion plane counterexample (Sections 2 & 4)** —
   [`OctonionCounterexample.lean`](Papers/arxiv_2311_17209/OctonionCounterexample.lean):
   - The real octonions `TableOctonion` defined directly from the paper's 7×7 imaginary
     multiplication table, together with an explicit ring isomorphism
     `tableOctonionEquivDivisionOctonionReal : TableOctonion ≃+* TauCeti.DivisionOctonionReal`,
     non-associativity (`exists_mul_mul_ne_tableOctonion`), and the Moufang/(D9) instances on the
     octonion plane (`isMoufangPlane_octonionPlane`, `d9Property_octonionPlane`).
   - **Theorem 4.1** (`not_converseBricardProperty_octonionPlane`,
     `exists_moufangPlane_not_converseBricardProperty`, and
     `exists_d9Property_not_converseBricardProperty`): explicit pair of triangles in the octonion
     plane whose diagonal points `D`, `E`, `F` lie on `x₁ + x₂ + x₃ = 0` while `A'P`, `B'Q`, `C'R`
     fail to be concurrent, showing that neither `(D10)` nor `(D9)` implies the converse Bricard
     property.
   - Formal discrepancy and repair lemmas (`section4_line215_inv_discrepancy` through
     `section4_line227_inv_and_inter_discrepancy`) corresponding to the notes in
     `## Formalization Notes`.

## Source-to-Module Map

| Source section | Description | Lean module |
|:--- |:--- |:--- |
| Section 1 (`bricard.tex`, ll. 52–96) | `(P1)`–`(P3)`, perspectivity, `(D11)`/`(D10)`/`(D9)`/Fano, Bricard & converse | [`IncidenceProperties.lean`](Papers/arxiv_2311_17209/IncidenceProperties.lean) |
| Section 2 (`bricard.tex`, ll. 97–129) | Alternative division rings, inverse property, $\mathbb{P}^2(R)$ Moufang theorem | [`AlternativePlane.lean`](Papers/arxiv_2311_17209/AlternativePlane.lean) |
| Section 2 (`bricard.tex`, ll. 131–160) | Octonion multiplication table & equivalence with `DivisionOctonionReal` | [`OctonionCounterexample.lean`](Papers/arxiv_2311_17209/OctonionCounterexample.lean) |
| Section 3 (`bricard.tex`, ll. 161–184) | Theorem 3.1 (duality of Bricard and converse Bricard) | [`IncidenceProperties.lean`](Papers/arxiv_2311_17209/IncidenceProperties.lean) |
| Section 4 (`bricard.tex`, ll. 185–236) | Theorem 4.1 (octonion counterexample to converse Bricard) | [`OctonionCounterexample.lean`](Papers/arxiv_2311_17209/OctonionCounterexample.lean) |
| Umbrella re-export | Public entry point | [`Papers/arxiv_2311_17209/`](Papers/arxiv_2311_17209/) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2311_17209'
```
