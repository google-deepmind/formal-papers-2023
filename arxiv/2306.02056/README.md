# Hyperfiniteness and Borel Asymptotic Dimension of Boundary Actions of Hyperbolic Groups (`arXiv:2306.02056`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of every mathematical definition, lemma, proposition, claim, and theorem in Petr Naryshkin and Andrea Vaccaro, *Hyperfiniteness and Borel asymptotic dimension of boundary actions of hyperbolic groups* (`arXiv:2306.02056`), inside `namespace Papers.arxiv_2306_02056`.

## Formalization Notes

Compiled against `main.tex` (`arXiv:2306.02056`, *Mathematische Annalen* (2025), DOI `10.1007/s00208-024-03075-5`).

None.

## Source & Attribution

- **Title**: *Hyperfiniteness and Borel asymptotic dimension of boundary actions of hyperbolic groups*
- **Author(s)**: Petr Naryshkin, Andrea Vaccaro
- **Copyright**: Copyright © 2023 Petr Naryshkin, Andrea Vaccaro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02056 (`arXiv:2306.02056v1`); DOI: https://doi.org/10.1007/s00208-024-03075-5; Mathematische Annalen
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source Version Provenance**: Formalized from `main.tex` (`arXiv:2306.02056`; *Mathematische Annalen*, published `2025-01-29`, DOI `10.1007/s00208-024-03075-5`).
- **Coverage**: Formalizes Sections 1–4 of `main.tex`, including Theorem A, Theorem B, Section 2 tubular and substitution lemmas (Lemmas 2.1 and 2.2), Section 3 compactness, lexicographic uniformization, and Vietoris Borel injectivity (Proposition 3.1, Definition 3.2, Proposition 3.3), and Section 4 Borel asymptotic dimension preliminaries (Definition 4.1, generating-set invariance), Theorem 4.2 parts (1)–(2), the free group $\mathbb{F}_2$ shift embedding (Eq. (4.2)), Lemma 4.3, and Claim 4.4, together with explicit joint non-vacuity on `FreeGroup (Fin 2)`.
- **Canonical carriers & proved background**: Group word metrics and Gromov boundaries reuse `TauCeti.IsWordHyperbolicGroup`, `Group.IsFiniteSymmGenSet`, `SimpleGraph.mulCayley`, `@Metric.GromovBoundary`, and `PaperLib` Borel/Polish structures on Gromov boundaries; descriptive set-theoretic machinery (Vietoris measurability, Lusin–Novikov / compact section measurability, Dougherty–Jackson–Kechris hyperfiniteness of shift tail equivalence, finite-index hyperfiniteness, and Conley–Jackson–Marks–Seward–Tucker's $\mathrm{asdim}_B(S^\mathbb{N}, \rho_s) \le 1$) is proved directly from `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms.

## Module Architecture

| Module | Summary |
|:--- |:--- |
| [Papers/arxiv_2306_02056/](Papers/arxiv_2306_02056/) | Root export module importing all paper submodules |
| [Defs.lean](Papers/arxiv_2306_02056/Defs.lean) | Generating sets `IsFinSymmGen`, Cayley distance vs word metric, `IsGraphDeltaHyperbolic`, `VisualBoundary`, `rayType`/`rayOfType`, `schreierGraph`, `borelAsymptoticDim`, `actionBorelAsymptoticDim` |
| [HyperbolicGraphRays.lean](Papers/arxiv_2306_02056/HyperbolicGraphRays.lean) | Visual/Gromov boundary bijection (`visualToGromovEquiv`), Lemma 2.1 (`dist_le_two_mul_of_mem_cgrSet_delta`, `tubular_lemma_cgrSet`), and Lemma 2.2 (`substituteRayWalk`) |
| [CayleyBoundary.lean](Papers/arxiv_2306_02056/CayleyBoundary.lean) | `CayleyBoundary` Polish/StandardBorel instances, Proposition 3.1 (`isCompact_cayleyCGRSet_one`), and compactness of `cgrIncidenceSet` |
| [LexMinRay.lean](Papers/arxiv_2306_02056/LexMinRay.lean) | Lexicographically minimal edge-type rays (`boundaryTypeMap`, `minTypeRay`, Definition 3.2) and finite-segment uniqueness under endpoint constraints |
| [BorelUniformizer.lean](Papers/arxiv_2306_02056/BorelUniformizer.lean) | Proposition 3.3: Vietoris measurability of `cgrCompactsMap`, openness of basic cylinder preimages under `lexMinTypeOfCompacts`, and Borel injectivity of `boundaryTypeMap` |
| [TailBound.lean](Papers/arxiv_2306_02056/TailBound.lean) | Claim 4.4 (`pathEDist_schreierGraph_le_shiftFunctionalGraph`) and Lemma 4.3 (`exists_partition_boundaryTypeMap_rhoBall`, `meetsAtMostClasses_shiftTailEquiv_image_orbit`) |
| [FreeGroupShift.lean](Papers/arxiv_2306_02056/FreeGroupShift.lean) | Tree Cayley graph shift identity (Eq. (4.2)) and specialization to `FreeGroup (Fin 2)` with `freeGroupFin2ReducedGenSet` |
| [BoundaryHyperfiniteness.lean](Papers/arxiv_2306_02056/BoundaryHyperfiniteness.lean) | Theorem 4.2 (`theorem_main_part1`, `theorem_main_part2`), Theorems A and B (`theorem_A`, `theorem_B`), $\mathbb{F}_2$ results, and joint non-vacuity (`freeGroupFin2_boundary_nonvacuity`) |

## Paper-to-Lean Correspondence

| Source Reference (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Theorem A | `theorem_A`, `theorem_A_of_isWordHyperbolicGroup` |
| Theorem B | `theorem_B`, `theorem_B_of_isWordHyperbolicGroup` |
| Section 2 preliminaries (lines 213–247) | `IsFinSymmGen`, `IsGraphDeltaHyperbolic`, `IsAsymptoticRay`, `VisualBoundary`, `visualToGromovEquiv`, `tendsto_gromovBoundary_iff_subseq_cgrSet` |
| Lemma 2.1 (1) | `dist_le_two_mul_of_isAsymptoticRay`, `dist_le_two_mul_of_mem_cgrSet_delta` |
| Lemma 2.1 (2) | `tubular_lemma_cgrSet_strict`, `tubular_lemma_cgrSet`, `tubular_lemma_general` |
| Lemma 2.2 | `substituteRaySegment`, `substituteRayWalk`, `isCombGeodesicRay_substituteRayWalk`, `mem_cgrSet_substituteRayWalk` |
| Section 3 ray type `typ(Γ)` (lines 341–345) | `rayType`, `rayOfType`, `rayOfType_rayType`, `rayType_mul_left` |
| Proposition 3.1 | `isCompact_cayleyCGRSet`, `isCompact_cayleyCGRSet_one`, `nonempty_cayleyCGRSet` |
| Definition 3.2 | `boundaryTypeMap`, `minTypeRay`, `isLeast_toLex_boundaryTypeMap` |
| Proposition 3.3 | `cgrCompactsMap`, `measurable_cgrCompactsMap`, `lexMinTypeOfCompacts`, `measurable_boundaryTypeMap`, `injective_boundaryTypeMap`, `measurable_and_injective_boundaryTypeMap` |
| Definition 4.1 & Section 4 setup | `schreierGraph`, `borelAsymptoticDim`, `actionBorelAsymptoticDim`, `actionBorelAsymptoticDim_eq_of_isFinSymmGen`, `borelAsymptoticDim_le_iff_openBall` |
| Theorem 4.2 (1) | `theorem_main_part1` |
| Theorem 4.2 (2) | `theorem_main_part2` |
| Eq. (4.2) & $\mathbb{F}_2$ discussion | `freeGroupFin2ReducedGenSet`, `isTree_mulCayley_freeGroupFin2`, `boundaryTypeMap_freeGroupFin2_smul_eq_shift_or`, `pathEDist_schreierGraph_freeGroupFin2_eq`, `orbitRel_freeGroupFin2_iff_shiftTailEquiv`, `isHyperfiniteBorel_orbitRel_freeGroupFin2`, `actionBorelAsymptoticDim_le_one_freeGroupFin2` |
| Lemma 4.3 | `exists_partition_boundaryTypeMap_rhoBall`, `exists_partition_boundaryTypeMap_openBall`, `meetsAtMostClasses_shiftTailEquiv_image_rhoBall` |
| Claim 4.4 | `edist_schreierGraph_le_shiftFunctionalGraph`, `pathEDist_schreierGraph_le_shiftFunctionalGraph` |
| Joint non-vacuity on $\mathbb{F}_2$ | `nontrivial_cayleyBoundary_freeGroupFin2`, `freeGroupFin2_boundary_nonvacuity` |

## Verification

- Target build: `lake build`
- Linter: `lake exe runLinter --no-build`
- Module-system & axioms: `lake exe module-system 'Papers.arxiv_2306_02056'` and `lake exe axioms --module 'Papers.arxiv_2306_02056'` (standard Lean axioms only).
- Formalization notes: `None.` (see `## Formalization Notes`).
