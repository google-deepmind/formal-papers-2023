# Formalization of `arXiv:2310.19363`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hangyue Zhang, *"Notes on any given number of non-hyperbolic physical
measures of some partially hyperbolic diffeomorphism"* (`arXiv:2310.19363`).

## Formalization Notes

No substantive mathematical divergences from the source preprint (`arXiv:2310.19363v2`, 2023-11-07); all proofs use standard Lean axioms only. The Morse–Smale circle diffeomorphism `msCircle` is instantiated explicitly via `θ ↦ θ + (1 / (4πl)) sin(2πlθ)` to construct the `C¹` diffeomorphism `h` with `2l` alternating hyperbolic fixed points.

## Source & Attribution

- **Title**: *Notes on any given number of non-hyperbolic physical measures of some partially hyperbolic diffeomorphism*
- **Author(s)**: Hangyue Zhang
- **Copyright**: Copyright © 2023 Hangyue Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19363v2 (`arXiv:2310.19363v2`); arXiv math.DS (2023-11-07)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization Code License**: Apache-2.0
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of every definition, construction, lemma, corollary, remark,
  and theorem in `main.tex`, including the explicit `C^∞`/`C¹`
  Morse–Smale circle diffeomorphism construction, the Fourier-coefficient proof of ergodicity and
  uniqueness of the physical measure for `A × τ_α`, its rational-independence `k`-rotation
  generalization, the topological transitivity corollary with positive hitting time, the product
  with the identity remark, the main finite non-hyperbolic physical-measure theorem (for both `ℕ`
  and `ℤ⁺`), exact basin decompositions, and the multiple-center generalization.

## Module Overview

| Source item | Module | Key declarations |
|:--- |:--- |:--- |
| Lemma 0.1, `A × τ_α` ergodicity & Fourier proof | [CatRotationErgodic.lean](Papers/arxiv_2310_19363/CatRotationErgodic.lean) | `catRotation`, `fourierCoeff_catRotation_invariant`, `ergodic_catRotation`, `unique_isPhysicalMeasure_catRotation` |
| Rational-independence remark (`A × τ_{α₁} × ... × τ_{α_ℓ}`) | [CatRotationErgodic.lean](Papers/arxiv_2310_19363/CatRotationErgodic.lean) | `IsRationallyIndependent`, `catMultiRotation`, `ergodic_catMultiRotation`, `unique_isPhysicalMeasure_catMultiRotation` |
| Topological transitivity corollary (`cor`) | [CatRotationErgodic.lean](Papers/arxiv_2310_19363/CatRotationErgodic.lean) | `isTopologicallyTransitive_catRotation`, `isTopologicallyTransitive_pos_catRotation`, `isTopologicallyTransitive_pos_catMultiRotation` |
| Product-with-identity remark (`main.tex:293`) | [NoPhysicalMeasureProdId.lean](Papers/arxiv_2310_19363/NoPhysicalMeasureProdId.lean) | `ergodicBasin_prod_id_subset`, `physicalMeasures_prod_id_eq_empty`, `exists_partiallyHyperbolic_physicalMeasures_eq_empty` |
| Explicit `C^∞`/`C¹` Morse–Smale circle diffeomorphism `h` | [MorseSmaleCircle.lean](Papers/arxiv_2310_19363/MorseSmaleCircle.lean) | `msCircle`, `contMDiff_msCircle`, `msSource`, `msSink`, `nonwanderingSet_msCircle`, `msSinkArc`, `volume_msSinkArc` |
| Theorem 0.3, exact basins, non-hyperbolicity & multiple-center remark | [NonHyperbolicPhysicalMeasures.lean](Papers/arxiv_2310_19363/NonHyperbolicPhysicalMeasures.lean) | `exampleDiffeo`, `exampleSinkMeasure`, `isPartiallyHyperbolic_exampleDiffeo`, `ergodicBasin_exampleDiffeo_sinkMeasure`, `main_exampleDiffeo_physicalMeasures`, `exists_partiallyHyperbolic_exact_physicalMeasures`, `exists_partiallyHyperbolic_exact_physicalMeasures_int`, `exists_partiallyHyperbolic_multiCenter_physicalMeasures` |
| Public root export | [Papers/arxiv_2310_19363/](Papers/arxiv_2310_19363/) | Re-exports all four formalization modules |
