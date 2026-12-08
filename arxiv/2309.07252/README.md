# Towards Solid Abelian Groups: A Formal Proof of Nöbeling's Theorem

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

No substantive mathematical divergences from the source paper. The formalization exposes the Mathlib proofs (`Profinite.NobelingProof.*` and `LocallyConstant.freeOfProfinite`) in `LocallyConstant S ℤ` and pairs them with the explicit `ℤ`-linear equivalence `continuousMapIntLinearEquiv : C(S, ℤ) ≃ₗ[ℤ] LocallyConstant S ℤ` to obtain the `C(S, ℤ)` continuous-map statements.

## Source & Attribution

- **Title**: *Towards solid abelian groups: A formal proof of Nöbeling's theorem*
- **Author**: Dagur Asgeirsson
- **Copyright**: Copyright © 2023 Dagur Asgeirsson (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2309.07252](https://arxiv.org/abs/2309.07252) (`arXiv:2309.07252v2`; published in *15th International Conference on Interactive Theorem Proving (ITP 2024)*, DOI: [10.4230/LIPIcs.ITP.2024.6](https://doi.org/10.4230/LIPIcs.ITP.2024.6), compiled source `nobeling.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided under CC BY 4.0 without warranties of any kind (see Section 5 of the [CC BY 4.0 Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_07252/`, `Papers/arxiv_2309_07252/*.lean`, and `README.md`) is an AI-generated adaptation of the source paper translating its mathematical statements and proofs into Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Overview & Scope

This directory contains a `sorry`-free Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of the mathematical results in Dagur Asgeirsson's paper *Towards solid abelian groups: A formal proof of Nöbeling's theorem* (`arXiv:2309.07252`).

All declarations are built directly on Mathlib's canonical carriers (`Profinite`, `LocallyConstant`, `ContinuousMap`, `CondensedSet`, `CondensedMod`, `CondensedMod.IsSolid`, `Profinite.NobelingProof.*`, `LocallyConstant.freeOfProfinite`), with no custom axioms, no megatheorems, and no open-conjecture assumptions. In addition to linking every result of Sections 2–6 directly to its canonical Mathlib counterpart, the formalization provides:

- the explicit $\mathbb{Z}$-linear equivalence $C(S, \mathbb{Z}) \simeq_{\mathbb{Z}} \mathrm{LocallyConstant}\; S\; \mathbb{Z}$ and the $C(S, \mathbb{Z})$ continuous-map formulations of Nöbeling's theorem and its closed-subset reduction;
- the unique-extension characterization of `CondensedMod.IsSolid` (Definition 2.1);
- the biconditional characterization of profinite spaces as cofiltered limits of finite discrete spaces (Theorem 6.1); and
- concrete non-vacuity witnesses on the infinite Cantor space $\prod_{n \in \mathbb{N}} \{0, 1\}$, exhibiting an infinite $\mathbb{Z}$-linearly independent family inside the free abelian group $C(\{0, 1\}^{\mathbb{N}}, \mathbb{Z})$.

**Scope boundary**: Section 2 briefly cites (without proof, as motivation for future work in Section 7) the downstream condensed-mathematics structural isomorphism $\mathbb{Z}[S]^{\blacksquare} \cong \prod_{i \in I} \mathbb{Z}$ from Clausen and Scholze's theory of solid abelian groups; that unproved motivational remark is not part of the results proved in the paper and is not formalized here.

## Section-to-Module Mapping

| Paper section (`nobeling.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 2, Section 3, Section 5.3 | `Papers/arxiv_2309_07252/Preliminaries.lean` | `continuousMapIntLinearEquiv`, `condensedSet_isDiscrete_iff_colimit`, `condensedMod_isDiscrete_iff_colimit`, `isSolid_iff_unique_extension`, `directed_of_monotone_sup`, `isFiltered_preorder_iff_nonempty_directed`, `isFiltered_finset`, `linearIndepOn_iUnion_of_directed_subsets`, `linearIndependent_leftExact_diagram`, `cantor_intersection_directed`, `profinite_hasBasis_clopen`, `profinite_totallySeparated`, `continuous_map_from_cofiltered_limit_factors`, `locallyConstant_piecewise_covered` |
| Section 4.1, Section 4.2 | `Papers/arxiv_2309_07252/Span.lean` | `products_eval_eq`, `products_eval_fac_prop`, `mem_of_isGood_proj`, `goodProducts_mono_ord`, `products_wellOrdered`, `goodProducts_span_of_products_span`, `closedSubsetHomeomorphLimit`, `goodProducts_span_fin`, `products_span_closed`, `goodProducts_span_closed`, `goodProducts_span_continuousMap_closed` |
| Section 4.3, Section 5.2 | `Papers/arxiv_2309_07252/Induction.lean` | `ordinalPredicate_zero`, `eval_image_lt_ord`, `goodProducts_limit_eq_iUnion`, `eval_goodProducts_limit_eq_iUnion`, `ordinalPredicate_limit`, `isClosed_succSubset`, `contained_succSubset`, `succDiffMap_apply`, `succ_leftExact`, `succDiffMap_eval_of_head`, `tail_mem_goodProducts_succSubset`, `goodProducts_succ_disjoint_union`, `ordinalPredicate_succ`, `ordinalPredicate_all`, `goodProducts_linearIndependent_closed`, `goodProducts_linearIndependent_continuousMap_closed` |
| Section 4 (Theorem 4.1, Lemma 4.2), Section 5 (Listing 1) | `Papers/arxiv_2309_07252/Nobeling.lean` | `clopenIndicator_isClosedEmbedding`, `goodProductsBasis`, `goodProductsContinuousMapBasis`, `free_locallyConstant_of_closed_subset`, `free_continuousMap_of_closed_subset`, `nobeling_locallyConstant`, `nobeling_continuousMap`, `cantorProfinite`, `infinite_cantorProfinite`, `free_continuousMap_cantor`, `linearIndependent_cantorCoordIndicators` |
| Section 6 (Theorem 6.1) | `Papers/arxiv_2309_07252/ProfiniteChar.lean` | `IsCofilteredLimitOfFiniteDiscrete`, `isCofilteredLimitOfFiniteDiscrete_of_profinite`, `profinite_of_isCofilteredLimitOfFiniteDiscrete`, `profinite_iff_isCofilteredLimitOfFiniteDiscrete`, `profiniteAsLimitStructuredArrow` |
| Paper umbrella | `Papers/arxiv_2309_07252/` | Re-exports all modules above |
