# Ultraposet, Distributive Lattice, and Coherent Locale

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lingyuan Ye, *Ultraposet, Distributive Lattice, and Coherent Locale*,
`arXiv:2304.10956v1` (https://arxiv.org/abs/2304.10956).

## Scope

Every definition, construction, lemma, proposition, theorem, corollary, and commuting diagram in
Sections 2–8 and Appendix A of `arXiv:2304.10956v1`, together with Łoś's first-order ultraproduct
theorem in Section 1 (`\label{thm:los}`, `los_ultraproduct_model`), is formalized inside
`namespace Papers.arxiv_2304_10956` under **standard Lean axioms** (`propext`,
`Classical.choice`, and `Quot.sound`), with zero custom axioms or external megatheorems.

Section 1 also quotes Makkai's 1987 2-categorical conceptual completeness theorem for small
pretoposes and general ultracategories (`\label{thm:conceptual}`, `ultrposet.tex:27–30`) purely as
historical motivation before introducing the paper's decategorified theory of ultraposets; neither
the 2-category $\mathbf{Pretopos}$ nor the 2-category $\mathbf{Ult}$ is defined or used anywhere in
`arXiv:2304.10956v1`, so that motivational quotation lies outside the scope of this formalization.

## Module Map

All declarations live in `namespace Papers.arxiv_2304_10956` and are re-exported by
`Papers/arxiv_2304_10956/`:

| Module | Paper Section(s) | Main Formalized Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_10956/Appendix.lean` | Sec. 2 prelims & Appendix A | Kleisli pairing `kleisliPair` on `Ultrafilter`, two-element chain `TwoPoset`, prime ideal/filter separation, finite-intersection ultrafilter extension, prime-ideal classification of $\mathbf{2}$-models, prime-ideal intersection, and propositional completeness. |
| `Papers/arxiv_2304_10956/Categories.lean` | Secs. 2–4, 6–8 prelims | Bundled categories `CompOrd`, `PriestleyCat`, `CPos` (`ScottHom`), `CompTop`, `CompTopClosed`, ideal-frame functoriality `idealMapFrameHom`, and coherent locales `CoherentLocale` with `idlFunctor : BddDistLatᵒᵖ ⥤ CoherentLocale`. |
| `Papers/arxiv_2304_10956/Basic.lean` | Sec. 2 (`2.1`–`2.2`) | `Ultraposet`, `LeftUltrafunctor`, `RightUltrafunctor`, `Ultrafunctor`, `UltraposetIso`, poset-enriched categories `UltLPos`, `UltRPos`, `UltPos`, discrete ultrasets `UltSet`, and Stone–Čech ultrasets `BetaUltraset`. |
| `Papers/arxiv_2304_10956/Constructions.lean` | Secs. 2–3 | Topological ultraposets `CompactOrdUltra` and `CompactHausUltra`, complete-lattice canonical ultrastructure `CanonicalUltra`, hom-poset completeness, presheaf ultraposets `Q →o P`, and closed subposets `UltraClosedSet`. |
| `Papers/arxiv_2304_10956/Examples.lean` | Secs. 1–2 | First-order Łoś theorem `los_ultraproduct_model`, Scott-continuity characterization and full-and-faithful embedding `cposToUltLPos : CPos ⥤ UltLPos`, and products, terminal/initial objects, and binary coproducts in `UltLPos`, `UltRPos`, `UltPos`. |
| `Papers/arxiv_2304_10956/Topology.lean` | Sec. 3 | Closed-set topology `UltraClTop`, `ultSetEquivCompHaus : UltSet ≌ CompHaus`, full-and-faithful `compOrdToUltPos : CompOrd ⥤ UltPos`, `ultraClFunctor : UltPos ⥤ CompTopClosed`, lower/upper closed sets and topologies, classifications into `TwoPoset`, and patch topology `UltraPatchTop`. |
| `Papers/arxiv_2304_10956/Models.lean` | Sec. 4 | Primitive subsets $C_p, D_p$, `presheafTwoFunctor : PartOrdᵒᵖ ⥤ UltPos`, propositional Łoś theorem `isUltraClosed_propModelSet`, `modFunctor : BddDistLatᵒᵖ ⥤ UltPos`, and coherent-locale points `ptFunctor : CoherentLocale ⥤ UltLPos`. |
| `Papers/arxiv_2304_10956/Reconstruction.lean` | Sec. 5 | Ideal-closed sets $K_I$, primitive clopen pairs $(B_p, O_p)$, primitive separation, ideal and dual filter reconstruction (`\label{thm:recidl}` and Remark 5.10), compactness of clopen pairs, and distributive-lattice reconstruction `modUltrafunctorTwoOrderIso`. |
| `Papers/arxiv_2304_10956/ZeroDimensional.lean` | Sec. 7 (topological) | `IsZeroDimUltraposet`, strict Kleisli associativity, Priestley structure and convergence agreement on `UltraClTop`, `priestleyCatEquivZeroDimUltPos : PriestleyCat ≌ ZeroDimUltPos`, spectral/downset topologies (`Remark 7.9`), and `profiniteEquivZeroDimUltSet : Profinite ≌ ZeroDimUltSet`. |
| `Papers/arxiv_2304_10956/Duality.lean` | Sec. 6 | Frame structure on `LeftUltrafunctor P TwoPoset`, `omegaFunctor : UltLPos ⥤ Locale`, natural hom-poset isomorphism, `coherentLocaleEquivCUltLPos : CoherentLocale ≌ CUltLPos` and full-faithfulness of `ptFunctor`, `omegaUltFunctor : UltPos ⥤ BddDistLatᵒᵖ` and commuting square, and `bddDistLatOpEquivCUltPos : BddDistLatᵒᵖ ≌ CUltPos`. |
| `Papers/arxiv_2304_10956/Separation.lean` | Secs. 7–8 | Evaluation unit, reflective adjunction `omegaUltFunctor ⊣ modFunctor`, zero-dimensionality of `CUltPos`, unit isomorphism on zero-dimensional ultraposets, intrinsic equivalences `CUltPos ≌ ZeroDimUltPos` and `CUltLPos ≌ ZeroDimUltLPos`, Boolean characterization and Stone duality `Profinite ≌ BoolAlgᵒᵖ`, and the Section 8 master $3 \times 3$ diagram (`masterTopLeftIso`, `masterTopRightIso`, `masterBotLeftIso`, `masterBotRightIso`, `masterOuterIso`). |

## Source & Attribution

- **Title**: *Ultraposet, Distributive Lattice, and Coherent Locale*
- **Author(s)**: Lingyuan Ye
- **Copyright**: Copyright © 2023 Lingyuan Ye (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10956 (`arXiv:2304.10956v1`); arXiv math.CT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2304.10956v1`). No endorsement by or affiliation with the original author or copyright holder is implied.
