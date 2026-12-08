# Formalization of `arXiv:2302.11620`: *Secondary Hochschild cohomology and derivations*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Secondary Hochschild cohomology and derivations*
- **Author(s)**: Kylie Bennett, Elizabeth Heil, Jacob Laubacher
- **Copyright**: Copyright © 2023 Kylie Bennett, Elizabeth Heil, Jacob Laubacher (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11620 (`arXiv:2302.11620v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, propositions, theorems, corollaries, examples, and
remarks from the compiled source `main.tex` (`arXiv:2302.11620`).
All declarations in `Papers.arxiv_2302_11620` and its supporting `PaperLib` modules are
proved with zero `sorry`s and depend solely on **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with no custom or external axioms.

## Module Map

### Paper Modules (`Papers/arxiv_2302_11620/`)

* [`Papers/arxiv_2302_11620/`](Papers/arxiv_2302_11620/) (`Papers.arxiv_2302_11620`):
  Root module re-exporting all formalization submodules.
* [`Derivations.lean`](Papers/arxiv_2302_11620/Derivations.lean) (`Papers.arxiv_2302_11620.Derivations`):
  Universal ordinary derivations (`Section 2.4`), secondary derivations (`Definition 3.1`), tensor
  identities and `B = k` reduction (`Remarks 3.2–3.3`), and the explicit nontrivial polynomial
  example on `(k[X], k[X^2], ι)` (`Example 3.4`).
* [`LowDimCohomology.lean`](Papers/arxiv_2302_11620/LowDimCohomology.lean) (`Papers.arxiv_2302_11620.LowDimCohomology`):
  Algebra triples, secondary Hochschild and cyclic cohomology (`Definitions 2.1, 2.2, 2.4`), low-degree
  coboundary and cyclic operator formulas (`Sections 2.1–2.2`), Connes' long exact sequence
  (`Theorem 2.5`), degree-`0` trace computations (`Example 3.5`), `HH^1(A, B, ε) ≃ Der_k(T, A^*)`
  (`Theorem 3.6`), `HC^1(A, B, ε) ≃ Der_k^1(T, A^*)` (`Corollary 3.7`), and `B = k` reductions
  (`Remarks 2.3, 3.8`).
* [`UniversalProperty.lean`](Papers/arxiv_2302_11620/UniversalProperty.lean) (`Papers.arxiv_2302_11620.UniversalProperty`):
  Universal secondary derivations (`Definition 4.1`), universality of secondary Kähler
  differentials (`Proposition 4.2`), the `A`-linear isomorphism
  `Hom_A(Ω^1_{T|k}, M) ≃ Der_k(T, M)` (`Proposition 4.3`), `B = k` reductions (`Remark 4.4`), and
  nontriviality of secondary Kähler differentials on `(k[X], k[X^2], ι)` (`Remark 4.5`).

### Supporting Reusable Modules (`PaperLib`)

* `PaperLib.Algebra.Homology.CocyclicComplex`: cocyclic cochain complexes, Hochschild and cyclic
  complexes, and Connes' operators `I`, `B`, `S`.
* `PaperLib.Algebra.Homology.CocyclicBicomplex`: Connes' double complex and periodicity map.
* `PaperLib.Algebra.Homology.CocyclicExactSequence`: Connes' `SBI` long exact sequence via the
  double-complex spectral-type zig-zag and `ModuleCat` exactness.
* `PaperLib.RingTheory.CyclicCohomology.SecondaryCochains`: `RingTheory.AlgebraTriple`,
  `RingTheory.SecondaryCochain`, secondary cocyclic complex, extra degeneracy, and `B = R`
  isomorphism to `TauCeti`.
* `PaperLib.RingTheory.CyclicCohomology.SecondaryCohomology`: secondary Hochschild/cyclic
  cohomology, trace descriptions in degrees `0` and `1`, full `SBI` sequence, and `B = R`
  comparison with `TauCeti`.
* `PaperLib.RingTheory.Kaehler.Secondary`: `RingTheory.SecondaryKaehlerDifferential`, universal
  lift, `B = R` isomorphism to `KaehlerDifferential`, and polynomial non-vanishing.

## Paper-to-Lean Correspondence

| Paper Reference | Formalization Declaration(s) |
|:--- |:--- |
| Section 2, Definition 2.1 | `RingTheory.AlgebraTriple`, `RingTheory.AlgebraTriple.ofComm`, `RingTheory.AlgebraTriple.ofBase` |
| Section 2.1, Definition 2.2 & Remark 2.3 | `Papers.arxiv_2302_11620.SecondaryHochschildCohomology`, `hhBaseEquivTauCeti`, `hhOfCommEquivTauCeti`, `partialZero_apply`, `partialOne_apply` |
| Section 2.2, Definition 2.4 | `Papers.arxiv_2302_11620.SecondaryCyclicCohomology`, `cyclicOp_one_apply` |
| Section 2.2, Theorem 2.5 | `Papers.arxiv_2302_11620.connesI`, `connesB`, `connesS`, `connesLES_I_comp_B`, `connesLES_B_comp_S`, `connesLES_S_comp_I`, `connesLES_exact_I_B`, `connesLES_exact_B_S`, `connesLES_exact_S_I` |
| Section 2.3, Definition 2.6 | `RingTheory.SecondaryKaehlerDifferential`, `RingTheory.SecondaryKaehlerDifferential.d`, `d_tmul_mul`, `d_two_tmul_one` |
| Section 2.4, Definition 2.7, Propositions 2.8–2.9 | `Papers.arxiv_2302_11620.IsUniversalDerivationIn`, `kaehlerD_isUniversalDerivation`, `kaehlerHomEquivDerivation` |
| Section 3, Definition 3.1 & Remarks 3.2–3.3 | `Papers.arxiv_2302_11620.SecondaryDerivation`, `SecondaryDerivation.toDerivation`, `SecondaryDerivation.baseEquivDerivation` |
| Section 3, Example 3.4 | `Papers.arxiv_2302_11620.polyEvenSubalgebra`, `polyEvenInclusion`, `polySecondaryDerivation`, `polySecondaryDerivation_ne_zero` |
| Section 3, Example 3.5 | `Papers.arxiv_2302_11620.hhZeroEquivTrace`, `hhZeroEquivTauCeti`, `hcZeroEquivHHZero`, `coboundary_zero_eq_zero_of_comm`, `hochschildCoboundaries_one_eq_bot_of_comm` |
| Section 3, Theorem 3.6 | `Papers.arxiv_2302_11620.DualModule`, `hhOneEquivSecondaryDerivation` |
| Section 3, Corollary 3.7 | `Papers.arxiv_2302_11620.cyclicSecondaryDerivations`, `hcOneEquivCyclicSecondaryDerivation`, `hhOneEquivSecondaryDerivation_toHochschild`, `hhOneEquivSecondaryDerivation_connesI` |
| Section 3, Remark 3.8 | `Papers.arxiv_2302_11620.tauCetiHHOneEquivDerivation`, `baseEquivDerivation_hhOneEquivSecondaryDerivation`, `tauCetiHCOneEquivCyclicDerivation`, `baseCyclicEquiv_hcOneEquivCyclicSecondaryDerivation` |
| Section 4, Definition 4.1 | `Papers.arxiv_2302_11620.IsUniversalSecondaryDerivationIn`, `SecondaryDerivation.IsSecondaryKaehlerDifferential` |
| Section 4, Proposition 4.2 | `Papers.arxiv_2302_11620.secondaryKaehlerDerivation`, `secondaryKaehlerDerivation_existsUnique`, `secondaryKaehlerDerivation_isUniversal` |
| Section 4, Proposition 4.3 | `Papers.arxiv_2302_11620.secondaryKaehlerHomEquivSecondaryDerivation` |
| Section 4, Remark 4.4 | `Papers.arxiv_2302_11620.secondaryKaehlerDerivation_baseEquivKaehler`, `baseEquivKaehler_comp_secondaryKaehlerHomEquiv`, `baseEquivKaehler_arrowCongr_trans_kaehlerHomEquivDerivation`, `isSecondaryKaehlerDifferential_base_iff`, `isUniversalSecondaryDerivationIn_base_iff` |
| Section 4, Remark 4.5 | `Papers.arxiv_2302_11620.polySecondaryKaehlerDifferential_d_X_sq_tmul_one_ne_zero`, `nontrivial_polySecondaryKaehlerDifferential` |
