# The photography method: solving pentagon equation (`arXiv:2305.11945`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The photography method: solving pentagon equation*
- **Author(s)**: Vassily Olegovich Manturov, Zheyan Wan
- **Copyright**: Copyright © 2023 Vassily Olegovich Manturov, Zheyan Wan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.11945 (`arXiv:2305.11945v3`); DOI: https://doi.org/10.1142/S0218216523500748; *Journal of Knot Theory and Its Ramifications* Vol. 32, No. 11, 2350074 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all formal definitions, constructions, identities, and theorems in Sections 2 and 3 of Manturov and Wan (`arXiv:2305.11945`), proved completely under standard Lean axioms inside `namespace Papers.arxiv_2305_11945`. (Section 1 is introductory motivation and Section 4 outlines general heuristic directions and open problems rather than formal theorem statements.)

## Formalization Notes

None.

## Module Structure

| Module | Paper Section | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_11945/` | Sections 1–3 | Top-level entry point importing all twelve paper modules. |
| `Papers/arxiv_2305_11945/Defs.lean` | Sections 2–3 | Shared definitions: Ptolemy flip map `ptolemyTransform`, five-step pentagon composition `pentagonFiveFlips`, `IdealBoundary`, `Horocycle`, `memHorocycle`, `PolygonChord`, `LabelledTriangulation`, `areaFlipMatrix`, `korepanovMatrix`, and `BigonEdge`. |
| `Papers/arxiv_2305_11945/PtolemyPentagon.lean` | Section 2 (`\eqref{eq:Ptolemy}`, Lemma `\ref{lm1}`) | Ptolemy diagonal-flip map `(a * c + b * d) / x`, dihedral symmetries and involutivity, Euclidean cospherical Ptolemy identity, closed forms for the five pentagon flip steps, algebraic five-flip periodicity (`pentagonFiveFlips_eq_self`), ordered-field and rational-function specializations, and Laurent polynomial membership. |
| `Papers/arxiv_2305_11945/HyperbolicHorocycle.lean` | Section 2 | Upper half-plane $\mathbb{H}^2$, Cayley transform to the Poincaré unit disk, horocycle membership, ideal geodesics, signed horocycle distance $l_{AB}$ tied directly to hyperbolic distance (`abs_signedHorocycleDist_eq_dist`), and $\mathrm{SL}(2, \mathbb{R})$ action and invariance (`signedHorocycleDist_smul`). |
| `Papers/arxiv_2305_11945/HyperbolicLambda.lean` | Section 2 (`\eqref{eq:hyperbolic-Ptolemy}`) | Penner $\lambda$-lengths $\lambda_{AB} = e^{l_{AB}/2}$, $\mathrm{SL}(2, \mathbb{R})$ invariance of $\lambda$-lengths and cyclic order, hyperbolic Ptolemy identity (`hyperbolic_ptolemy`), ideal hyperbolic $n$-gons (`IdealPolygon`), and existence and uniqueness up to $\mathrm{SL}(2, \mathbb{R})$ isometry of ideal triangles (`idealTriangleOfLengths`, `idealTriangle_unique_up_to_isometry`). |
| `Papers/arxiv_2305_11945/HyperbolicRealization.lean` | Section 2 (Lemma `\ref{lm1}`) | Gluing ideal triangles along edges of equal $\lambda$-length, realization of arbitrary triangulated convex $m$-gons (`exists_idealPolygon_of_triangulation`) and Ptolemy quadrilaterals (`idealQuadOfPtolemy`), explicit ideal pentagon realization (`idealPentagonOfLengths`), and the geometric realization proof of Lemma `\ref{lm1}` (`pentagonFiveFlips_hyperbolic_realization`, `pentagonFiveFlips_eq_self_of_pos_via_hyperbolic`). |
| `Papers/arxiv_2305_11945/TriangulationFlip.lean` | Section 2 | Convex $m$-gon chords and boundary edges on canonical `PaperLib` carriers `PolygonTriangulation m` and `PolygonDiagonal m`, cyclic quadrilaterals (`FlippableQuad`), Whitehead diagonal flips (`flipQuadTriangulation`, `flipQuadLabelled`), and involutivity (`flipQuadLabelled_involutive`). |
| `Papers/arxiv_2305_11945/TriangulationBraid.lean` | Section 2 (Lemma `\ref{lm1}`) | Cyclic pentagons (`FlippablePent`), five-step Whitehead flip sequences (`pentagonFlipSeq`), five-step pentagon flip coherence (`flipQuadLabelled_pentagon_eq_on_active`, `flipQuadLabelled_pentagon`), and non-vacuity witnesses (`flippableQuad_fan4`, `flippablePent_fan5`). |
| `Papers/arxiv_2305_11945/GammaGroup.lean` | Section 3 (Definition `\ref{def-n-4}`) | Presentation of $\Gamma_n^4$ via `PresentedGroup` on ordered quadruples of distinct vertices modulo involution, far commutativity, pentagon relation, and dihedral $D_4$ symmetry; universal property `Gamma4.lift`; triviality for $n < 4$. |
| `Papers/arxiv_2305_11945/GammaRepresentation.lean` | Section 3 (Definition `\ref{def-n-4}`) | Mod-2 simplicial coboundary representation (`coboundaryRep`), non-triviality of $\Gamma_n^4$ for all $n \ge 4$ (`dQuad_ne_one`, `nontrivial_gamma4_iff`), and non-existence of $\Gamma_n^4$ homomorphisms mapping any generator to a non-involutive element. |
| `Papers/arxiv_2305_11945/KorepanovMatrix.lean` | Section 3 (`\eqref{eq:matrix}`) | Korepanov's $2 \times 2$ area-splitting flip matrices (`areaFlipMatrix`, `korepanovMatrix`), inverses, non-involution and non-representation of $\Gamma_n^4$ (`not_exists_gamma4_hom_korepanov`), lifted $3 \times 3$ flip matrices, Korepanov's matrix pentagon identity (`korepanov_pentagon_eq_one`), step-by-step transport of 1D projected and 2D planar signed triangle areas (`korepanov_pentagon_mulVec_signedArea2D`), and non-vacuity (`exists_planar_pentagon_pos_areas`). |
| `Papers/arxiv_2305_11945/BraidAction.lean` | Sections 2–3 | Genuine 4-Ptolemy-flip birational actions of `TauCeti.BraidGroup n` and `TauCeti.BraidGroup.pureSubgroup n` on rational functions (`ptolemyBraidAction`, `ptolemyPureBraidAction`), Laurent polynomial membership (`bigonGenSubst_mem_laurent`), non-triviality on pure braids (`ptolemyPureBraidAction_sigma_sq_ne_one`), and equivariant action on labelled bigon triangulations. |
| `Papers/arxiv_2305_11945/KorepanovBraidAction.lean` | Section 3 | Genuine 4-Korepanov-flip area-matrix cocycle braid action (`korepanovBraidCocycle`, `korepanovBraidAction`) and non-trivial $2n \times 2n$ linear pure braid representation (`korepanovPureBraidRep`) preserving column sums and total triangle area. |
