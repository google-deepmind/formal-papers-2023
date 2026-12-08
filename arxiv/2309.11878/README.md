# The image of the Veronese mapping is a determinantal variety; an elementary proof (`arXiv:2309.11878v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Rahim Zaare-Nahandi's paper *"The image of the Veronese mapping is a determinantal variety; an elementary proof"* (`arXiv:2309.11878v2`). All definitions, constructions, the worked example, the main theorem (Steps 1–3, Zariski homeomorphism, and chartwise algebraic regularity), and Remark 1 are verified with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

*The image of the Veronese mapping is a determinantal variety; an elementary proof* — Rahim Zaare-Nahandi (`arXiv:2309.11878v2`).

None.

## Source & Attribution

- **Title**: *The image of the Veronese mapping is a determinantal variety; an elementary proof*
- **Author(s)**: Rahim Zaare-Nahandi
- **Copyright**: Copyright © 2023 Rahim Zaare-Nahandi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11878 (`arXiv:2309.11878v2`, updated 2023-11-06); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Standing Conventions

- Formalized from `main.tex` (`arXiv:2309.11878v2`) over an arbitrary field `K` (and over an arbitrary commutative ring/semiring `R` where applicable).
- All declarations live inside `namespace Papers.arxiv_2309_11878` and depend exclusively on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Following the standard algebraic-geometry convention of the paper (where $N = \binom{n+d}{n} - 1$ and the matrices $L, M$ have size $(n + 1) \times \binom{n+d-1}{n}$), the degree $d$ of the Veronese mapping $\nu_d : \mathbb{P}^n \to \mathbb{P}^N$ is assumed positive (`[NeZero d]`) for the catalecticant matrix $M$, ideal $I_2(M)$, and inverse construction; $n \ge 0$ is unrestricted.

## Module Map

| File | Contents | Key declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_11878/` | Root re-export module | Public imports of all four paper modules |
| `Papers/arxiv_2309_11878/CatalecticantMatrix.lean` | Lexicographic monomial ordering, $\nu_d$, matrices $L$ and $M$, example $(n, d) = (2, 3)$ | `veroneseAmbientDim_eq_choose`, `veroneseCatalecticantCols_eq_choose`, `veroneseDescExponent_strictAnti`, `veroneseMap`, `veroneseMonomialMatrix`, `veroneseCoordMatrix`, `veroneseDescMonomials_two_three`, `veroneseMonomialMatrix_two_three`, `veroneseCoordMatrix_two_three` |
| `Papers/arxiv_2309_11878/DeterminantalVariety.lean` | Determinantal ideal $I_2(M)$, variety $W = \mathbb{V}(I_2(M))$, Steps 1–3, $W = \mathrm{Im}(\nu_d)$ | `veroneseTwoMinor`, `veroneseDeterminantalIdeal_eq_map_determinantalIdeal`, `veroneseDeterminantalVariety`, `iUnion_veroneseChartOpen_eq`, `veroneseLocalInverseProj_eq_on_inter`, `veroneseInverseMap`, `veroneseInverseMap_comp_veroneseMap`, `prod_col_pow_eq_purePower_mul`, `veroneseMap_comp_veroneseInverseMap`, `range_veroneseMap_eq_veroneseDeterminantalVariety`, `bijOn_veroneseMap` |
| `Papers/arxiv_2309_11878/ProjectiveEmbedding.lean` | Projective Zariski topology, closedness of $W$, Zariski homeomorphism $\mathbb{P}^n \simeq_t W$ | `projZariskiTopology`, `isClosed_projZariski_veroneseDeterminantalVariety`, `affineChartHomeomorphZariski`, `continuous_veroneseMap_projZariski`, `continuous_veroneseInverseRestrict_projZariski`, `veroneseHomeomorphZariski`, `isClosedMap_veroneseMap_projZariski`, `isClosed_projZariski_range_veroneseMap` |
| `Papers/arxiv_2309_11878/AlgebraicIsomorphism.lean` | Chartwise polynomial morphisms, `TauCeti` / `Scheme` bridges, Remark 1, non-vacuity witnesses | `affineChart_comp_veroneseMap_eq_eval`, `affineChart_comp_veroneseInverse_eq_eval`, `map_veroneseDeterminantalIdeal_le_ker_veronesePolyHom`, `map_descToAsc_veroneseDeterminantalVariety_eq_zeroLocus_veroneseRelation`, `isClosedMap_of_over_proper`, `isClosedMap_coordProjectiveSpace`, `isClosed_range_veroneseEmbedding`, `not_isClosed_affineZariski_image_proj_hyperbola`, `affineHyperbola_witness_rat`, `veroneseDeterminantalVariety_two_three_witness` |

## Build & Verification

```bash
lake build
```
