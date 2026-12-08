# Multiple-Inheritance Hazards in Dependently-Typed Algebraic Hierarchies (`arXiv:2306.00617`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Eric Wieser, *"Multiple-inheritance hazards in
dependently-typed algebraic hierarchies"* (`arXiv:2306.00617`), proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Multiple-inheritance hazards in dependently-typed algebraic hierarchies*
- **Author(s)**: Eric Wieser
- **Copyright**: Copyright © 2023 Eric Wieser (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00617 (`arXiv:2306.00617v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

In dependently-typed proof assistants, algebraic hierarchies form directed acyclic graphs (DAGs)
encoded into single-constructor record types. When a dependent typeclass such as `Module R M`
takes earlier typeclasses (`[Semiring R] [AddCommMonoid M]`) as parameters, different inheritance
paths must produce judgmentally (definitionally) equal instances. Because Lean 4's kernel enables
structure $\eta$-reduction globally, proving both the positive resolutions *and* the negative
non-convertibility results of `arXiv:2306.00617` requires two complementary components:

1. **Formal record-inheritance calculus (`RecordCalculus.lean`, `CoercionCoherence.lean`)**:
   An explicit operational semantics of single-constructor records with $\iota$-reduction
   (projection of constructor, without structure $\eta$) and structure $\eta$-reduction. Using
   `Cslib.Foundations.Relation.Confluence` and `Cslib.Foundations.Relation.Termination`, we prove
   that $\iota$-reduction is terminating, locally confluent, confluent, and Church–Rosser,
   allowing machine-checked non-convertibility proofs (`¬ IotaEqv`) alongside universal
   $\iota\eta$-coherence (`IotaEtaEqv`).
2. **Concrete Lean 4 hierarchies (`AlgebraicHierarchies.lean`, `PackedStructures.lean`)**:
   Direct executable realizations of Listings 1, 2a, 2b, the §3.4 Mathlib dependent typeclasses
   (`Module`, `Algebra`, `StarRing`, `CStarRing`), §4.1 kernel structure $\eta$ examples, §4.2
   `flat_hack`, §4.4 atomic root `Module`, and §5 packed/partially packed modules. Whereas
   `arXiv:2306.00617` omits equational proof fields from Listings 1–2 for brevity and leaves
   `neg_smul` as `sorry`, our concrete hierarchies include the standard `Prop`-valued algebraic
   axioms so that `neg_smul` is proved genuinely (`0` `sorry`) and instantiated on `ℤ` without
   affecting definitional equality of the diamonds.

## Module Structure & Paper Correspondence

All declarations live inside `namespace Papers.arxiv_2306_00617` and are exported via
`Papers/arxiv_2306_00617/`.

| Paper section / figure | Module | Key declarations |
| :--- | :--- | :--- |
| §§2–4 General calculus | `RecordCalculus.lean` | `InheritanceDAG`, `RecordLayout`, `RecordTerm`, `IotaStep`, `EtaStep`, `terminating_iotaStep`, `confluent_iotaStep`, `churchRosser_iotaStep`, `iotaEqv_normal_eq` |
| §§2.1, 4.1, 4.2, 4.4 Meta-theorems | `CoercionCoherence.lean` | `RecordLayout.coerce`, `RecordLayout.evalPath`, `RecordLayout.evalPath_flat_iotaEqv`, `RecordLayout.evalPath_iotaEtaEqv`, `RecordLayout.iotaCoherent_iff_subtreeConvex`, `RecordLayout.evalPath_root_iotaEqv`, `flatHack_iotaCoherent`, `exists_subtreeConvex_spanningTree` |
| Listings 1, 2a, 2b; §§3.1–3.4, 4.1, 4.2, 4.4 | `AlgebraicHierarchies.lean` | `Flat.neg_smul`, `Flat.ring_diamond_rfl`, `Nested.neg_smul`, `Nested.ring_diamond_rfl`, `Extends.ring_diamond_rfl`, `MathlibExamples.*`, `StructEta.point_eq_mk_iff`, `StructEta.equiv_symm_symm_rfl`, `FlatHack.ring_diamond_rfl`, `Root.ring_neg_smul` |
| Fig. 1, Figs. 2a–2c, Figs. 3a–3b; §§2–4 | `HazardAnalysis.lean` | `algDAG`, `listing2bLayout`, `algFlat_ring_to_addCommMonoid_iotaEqv`, `listing2b_ring_to_addCommMonoid_not_iotaEqv`, `listing2b_concrete_ring_iotaEqv`, `listing2b_ring_to_addCommMonoid_iotaEtaEqv`, `fig3a_flatHack_ring_to_addCommMonoid_iotaEqv`, `fig3b_iotaCoherent`, `listing2b_ring_to_addMonoid_iotaEqv` |
| §4.3, Fig. 4 (8-node 3-cube) | `CubeImpossibility.lean` | `cubeDAG`, `LastSegmentCoherent`, `ExtensionStableFace`, `cube_no_lastSegmentCoherent_spanningTree`, `cube_no_extensionStable_spanningTree`, `cubeBadLayout_not_iotaCoherent`, `cube_flatHack_iotaCoherent`, `cube_exists_betaIota_coherent_spanningTree`, `lastSegment_not_necessary_for_iotaCoherence`, `lastSegment_not_sufficient_for_iotaCoherence` |
| §5 Packed & partially packed modules | `PackedStructures.lean` | `Packed.FullyPackedModule`, `Packed.PartiallyPackedModule`, `Packed.PackedModuleHom`, `Packed.nested_commRing_packedSemiring_rfl`, `Packed.flat_commRing_packedSemiring_rfl`, `commAlgNested_commRing_to_semiring_not_iotaEqv`, `commAlgFlat_commRing_to_semiring_iotaEqv`, `commAlgNested_commRing_to_semiring_iotaEtaEqv` |

## Formalization Notes

- **Clarification of the §4.3 last-segment rule and standalone 3-cube coherence
  (`CubeImpossibility.lean`, `CoercionCoherence.lean`)**:
  In Section 4.3, `arXiv:2306.00617` states the rule that two diamond paths commute *"only if
  their last segments are either both 'preferred' ... or both 'non-preferred'"*, and concludes
  that no spanning tree on the 8-class 3-cube (`NonUnitalNonAssocSemiring` through `Ring`) makes
  all squares commute. Our formalization proves both the paper's parity obstruction and the
  sharper exact characterization under $\iota$-reduction without structure $\eta$:
  - **Parity obstruction confirmed**: Under the paper's last-segment criterion
    (`LastSegmentCoherent`), and more generally under extension-stable face coherence
    (`ExtensionStableFace`, requiring each face to remain $\iota$-coherent regardless of which
    middle class an arbitrary future derived class prefers), **no** spanning in-arborescence of
    the 8-node cube succeeds (`Papers.arxiv_2306_00617.cube_no_lastSegmentCoherent_spanningTree`
    and `Papers.arxiv_2306_00617.cube_no_extensionStable_spanningTree`).
  - **Sharpness counterexamples to the literal rule**: Under standalone $\iota$-reduction without
    $\eta$, coherence of a record layout `L` is characterized exactly by order-convexity of
    preferred subtrees (`Papers.arxiv_2306_00617.RecordLayout.iotaCoherent_iff_subtreeConvex`).
    On the isolated 8-node cube, the explicit spanning tree `cubeWitnessLayout` violates
    `LastSegmentCoherent` on `faceNaSemiring` (`semiring → naSemiring` non-preferred,
    `naRing → naSemiring` preferred), yet both paths around `faceNaSemiring` (and every pair of
    paths in `cubeDAG`) $\iota$-reduce to the exact same constructor term without $\eta$
    (`Papers.arxiv_2306_00617.cube_exists_betaIota_coherent_spanningTree`,
    `Papers.arxiv_2306_00617.lastSegment_not_necessary_for_iotaCoherence`; in fact every
    finite single-sink DAG admits an $\iota$-coherent spanning tree by
    `Papers.arxiv_2306_00617.exists_subtreeConvex_spanningTree`). Conversely, on the 7-class
    DAG `nonSuffDAG`, both last edges into `bot` are non-preferred while the two paths still
    fail to $\iota$-commute (`Papers.arxiv_2306_00617.lastSegment_not_sufficient_for_iotaCoherence`)
    because `bot`'s preferred parent lies on one branch's preferred chain and not the other's.
    Thus the §4.3 parity obstruction is precisely an obstruction to **last-segment /
    extension-stable** coherence (the relevant property for an extensible library like Mathlib),
    rather than standalone $\iota$-coherence of an isolated 8-node cube.
