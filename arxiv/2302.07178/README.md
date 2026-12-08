# Deformations and Abelian Extensions of Compatible Pre-Lie Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Deformations and abelian extensions of compatible pre-Lie algebras* (`arXiv:2302.07178v1`), exported through [`Papers/arxiv_2302_07178/`](Papers/arxiv_2302_07178/) under `namespace Papers.arxiv_2302_07178`.

## Source & Attribution

- **Title**: *Deformations and abelian extensions of compatible pre-Lie algebras*
- **Author(s)**: Shanshan Liu, Liangyun Chen
- **Copyright**: Copyright © 2023 Shanshan Liu, Liangyun Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07178 (`arXiv:2302.07178v1`); DOI: https://doi.org/10.1016/j.geomphys.2024.105335; Journal of Geometry and Physics (Rank #204)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, propositions, and theorems in Sections 2–4 of `main.tex` (`arXiv:2302.07178v1`) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`, no custom axioms, and no external conjecture hypotheses.

Where the paper works over a ground field $\mathbb{K}$ implicitly of characteristic $0$, the Lean theorems are stated over an arbitrary commutative ring $R$ whenever possible, and isolate exact algebraic hypotheses where required:

- **Arbitrary commutative ring `R`**: compatible pre-Lie pairs, linear pencils, representations, semidirect products, sub-adjacent compatible Lie algebras and representations, Nijenhuis operators and deformed pairs, formal power series deformations and rigidity from vanishing 2-cocycles, horizontal lifts, bidegree calculus, semidirect Maurer–Cartan characterizations, representation coboundary $\partial_{\pi+\rho+\mu}^2 = 0$, compatible representation cohomology $\mathcal{H}^n(\mathfrak{g}; V)$, and classification of split abelian extensions by $\mathcal{H}^2(\mathfrak{g}; V)$.
- **2-torsion-free or invertible `2` (`[IsAddTorsionFree g]` or `(h2 : IsUnit (2 : R))`)**: Maurer–Cartan equivalence $[P, P]^{MN} = 2 (P \circ P) = 0 \iff P \circ P = 0$, bidifferential DGLA structure $(C^*(\mathfrak{g}; \mathfrak{g}), [\cdot, \cdot]^{MN}, d_{\pi_1}, d_{\pi_2})$, and $\delta^2 = 0$ on self-cochains $\mathfrak{C}^*(\mathfrak{g}; \mathfrak{g})$.
- **Infinite field `𝕂` (`[Field 𝕂] [Infinite 𝕂]`)**: extraction of polynomial-parameter equations for infinitesimal deformations, equivalence, and triviality over $\mathbb{K}$, and linear-section splitting of arbitrary abelian extensions of $\mathbb{K}$-vector spaces (alongside a `[Module.Projective R g]` splitting version over commutative rings).

## Module Map

### Paper Modules (`Papers/arxiv_2302_07178/`)

- [`CompatiblePreLie.lean`](Papers/arxiv_2302_07178/CompatiblePreLie.lean): compatible pre-Lie algebras (`IsCompatiblePreLie`, `CompatiblePreLieAlgebra`), linear-pencil criterion, homomorphisms, representations (`IsCompatiblePreLieRep`), semidirect products, compatible Lie algebras, sub-adjacent functors, and bidifferential DGLAs / Maurer–Cartan pairs (Section 2).
- [`Nijenhuis.lean`](Papers/arxiv_2302_07178/Nijenhuis.lean): Nijenhuis operators (`IsPreLieNijenhuis`, `IsCompatibleNijenhuis`), deformed products, infinitesimal deformations, equivalence, triviality, and compatible pre-Lie 2-cocycles and 2-coboundaries (Section 3.2).
- [`FormalPowerSeries.lean`](Papers/arxiv_2302_07178/FormalPowerSeries.lean): formal power series module `PowerSeries g`, formal bilinear products `formalBilinMul`, `1`-parameter formal deformations, and lower-order cocycle obstruction identities (Section 3.3).
- [`FormalDeformation.lean`](Papers/arxiv_2302_07178/FormalDeformation.lean): formal endomorphism power series, recursive inverses, formal isomorphisms, equivalence, triviality, and cohomological rigidity `isRigid_of_trivial_second_cohomology` (Section 3.3).
- [`HorizontalLift.lean`](Papers/arxiv_2302_07178/HorizontalLift.lean): horizontal lifts to $\mathfrak{g} \oplus V$, bidegree calculus (`HasBidegree`, bracket bidegree additivity), and semidirect Maurer–Cartan characterizations (Section 4.1).
- [`Bidegree.lean`](Papers/arxiv_2302_07178/Bidegree.lean): homogeneous bidegree submodules and structural linear isomorphisms for $C^{p+1|-1}$, $C^{0|0}$, and $C^{k'+1|0}$ (Section 4.1).
- [`RepCoboundary.lean`](Papers/arxiv_2302_07178/RepCoboundary.lean): pre-Lie representation coboundary $\partial_{\pi+\rho+\mu}$, Chevalley–Eilenberg alternating-sum formula, and low-degree evaluations (Section 4.1).
- [`FinTripleSum.lean`](Papers/arxiv_2302_07178/FinTripleSum.lean): alternating triple-deletion cancellation identity for $\partial_{\pi+\rho+\mu}^2 = 0$ (Section 4.1).
- [`RepCoboundarySq.lean`](Papers/arxiv_2302_07178/RepCoboundarySq.lean): square-zero theorem `preLieRepCoboundary_comp_self` (Section 4.1).
- [`RepCohomology.lean`](Papers/arxiv_2302_07178/RepCohomology.lean): compatible pre-Lie representation cochain complex `compatPreLieRepCoboundary`, nilpotency, and cohomology `CompatPreLieRepCohomology` (Section 4.1).
- [`AbelianExtension.lean`](Papers/arxiv_2302_07178/AbelianExtension.lean): abelian extensions, linear sections, twisted semidirect products, induced representations and their section-independence, and section 2-cocycles (Section 4.2).
- [`ExtensionClassification.lean`](Papers/arxiv_2302_07178/ExtensionClassification.lean): extension isomorphisms, representation and cohomology invariance, reconstruction from 2-cocycles, and classification bijections with $\mathcal{H}^2(\mathfrak{g}; V)$ (Section 4.2).
- [`MaurerCartan.lean`](Papers/arxiv_2302_07178/MaurerCartan.lean): Maurer–Cartan characterization of compatible pre-Lie structures, the deformation-controlling bidifferential DGLA, self-coboundary $\delta$, $\delta^2 = 0$, self-cohomology $\mathfrak{H}^n(\mathfrak{g}; \mathfrak{g})$, rigidity via $\mathfrak{H}^2(\mathfrak{g}; \mathfrak{g}) = 0$, and invariance of infinitesimal deformation classes (Sections 2 and 3.1–3.2).

### Shared Library Foundations (`PaperLib/`)

Reused upstream foundations in [`PaperLib/Algebra/NonAssociative/PreLie/`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Algebra/NonAssociative/PreLie) and `PaperLib.Algebra.DifferentialGraded.Lie`:

- `PaperLib.Algebra.NonAssociative.PreLie.Representation`: left-symmetric bilinear maps, pre-Lie representations, and regular/sub-adjacent Lie representations.
- `PaperLib.Algebra.NonAssociative.PreLie.MatsushimaNijenhuis`, `BlockUnshuffle`, `UnshuffleSplit`, `CircleNested`, `CircleFirstSlot`, `CircleInsertion`, `CircleRightSymm`, `GradedLie`, `ChevalleyEilenberg`: Matsushima–Nijenhuis pre-Lie cochains, partial compositions, Koszul graded right-symmetry, graded Lie and differential graded Lie algebra structures, and degree-1 Chevalley–Eilenberg coboundary formulas.
