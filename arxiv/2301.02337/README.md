# Formalization of `arXiv:2301.02337v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhenya Liu and Wenbin Guo, *"The permutability of $\sigma_i$-sylowizers of some $\sigma_i$-subgroups in finite groups"* (`arXiv:2301.02337v1`), in `namespace Papers.arxiv_2301_02337`.

## Formalization Notes

- **Title**: *The permutability of $\sigma_i$-sylowizers of some $\sigma_i$-subgroups in finite groups*
- **Authors**: Zhenya Liu, Wenbin Guo
- **Source**: `arXiv:2301.02337v1` (https://arxiv.org/abs/2301.02337)

None.

## Source & Attribution

- **Title**: *The permutability of $\sigma_i$-sylowizers of some $\sigma_i$-subgroups in finite groups*
- **Author(s)**: Zhenya Liu, Wenbin Guo
- **Copyright**: Copyright © 2023 Zhenya Liu, Wenbin Guo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02337 (`arXiv:2301.02337v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary lemmas (**Lemmas 2.1–2.4** in `Papers/arxiv_2301_02337/Preliminaries.lean`, together with shared group-theoretic prerequisites in `PaperLib/GroupTheory/Finite/Sylowizer.lean`, `PaperLib/GroupTheory/Finite/TateCriterion.lean`, `PaperLib/GroupTheory/Formation/Saturated.lean`, and `PaperLib/GroupTheory/Nilpotent/SylowTower.lean`), and main results (**Theorems 2.5 and 2.6** in `Papers/arxiv_2301_02337/Supersolubility.lean` and `Papers/arxiv_2301_02337/SaturatedFormation.lean`, with intended-domain witnesses in `Papers/arxiv_2301_02337/DihedralProduct.lean`) of `arXiv:2301.02337v1`.

## Module Map

### Paper Modules (`Papers/arxiv_2301_02337/`)

- `Papers/arxiv_2301_02337/`: Top-level umbrella module re-exporting all modules of the formalization.
- `Papers/arxiv_2301_02337/Preliminaries.lean`: Formalizes Section 2 (*Preliminaries*, Lemmas 2.1–2.4):
  - **Lemma 2.1**: `exists_isPiSylowizer_inf_eq`, `exists_isPiSylowizer_inf_eq_of_le`, plus subgroup/normal-subgroup sylowizer restriction lemmas (`isPiSylowizer_of_isHallPiSubgroup_of_isPiNumber_index`, `isPiSylowizer_inf_subgroupOf_of_isPiNumber_relIndex`, `isPiSylowizer_inf_normal_of_isPiNumber_index`).
  - **Lemma 2.2**: `isPiSylowizer_iff_le_and_map_quotient`, `isPiSylowizer_iff_le_and_sup_map_quotient`, `isPiSylowizer_comap_quotient_iff`, and `isPiSylowizer_comap_quotient_iff_map`.
  - **Lemma 2.3**: `piResidual_le_of_isSigmaPermutable`, `eq_sup_piResidual_and_unique_of_piResidual_le`, and `eq_sup_piResidual_and_unique_of_isSigmaPermutable`.
  - **Lemma 2.4**: `forall_areCPermutable_iff_isPiNumber_index` and `forall_mem_areCPermutable_iff_isPiNumber_index`.
  - Concrete sanity witness `isPiSylowizer_preliminaries_perm_fin_three` on $\mathrm{Sym}(3)$.
- `Papers/arxiv_2301_02337/Supersolubility.lean`: Formalizes **Theorem 2.5** (`isSupersolvable_of_isCoatom_exists_isPiSylowizer_areCPermutable` and finite-tuple formulation `isSupersolvable_of_isCompleteHallSigmaSet_range`), proving that a finite $\sigma$-full group $G$ of Sylow type with nilpotent Hall $\sigma_i$-subgroups is supersolvable whenever every maximal subgroup of every non-cyclic Hall $\sigma_i$-subgroup ($i \in \sigma(G)$) admits a $\sigma_i$-sylowizer $c$-permutable with all members of $\mathcal{H}$.
- `Papers/arxiv_2301_02337/SaturatedFormation.lean`: Formalizes **Theorem 2.6** (`mem_finiteSaturatedFormation_of_isPiSylowizer_areCPermutable` and finite-tuple formulation `mem_finiteSaturatedFormation_of_isCompleteHallSigmaSet_range` on `Group.IsFiniteSaturatedFormation`, plus bundled `Group.SaturatedFormation` specializations `mem_saturatedFormation_of_isCoatom_exists_isPiSylowizer_areCPermutable` and `mem_saturatedFormation_of_isCompleteHallSigmaSet_range`), extending the criterion to any solvable saturated formation $\mathfrak{F}$ of finite groups containing all finite supersolvable groups relative to a normal subgroup $E \unlhd G$ with $G / E \in \mathfrak{F}$.
- `Papers/arxiv_2301_02337/DihedralProduct.lean`: Concrete intended-domain group witnesses verifying joint satisfiability of all hypotheses of Theorem 2.5 on $D_6 \cong \mathrm{Sym}(3) \times C_2$ (`isSupersolvable_sylowizer_perm_fin_three_prod_zmod_two`) and of Theorem 2.6 on the non-supersolvable group $(\mathrm{Sym}(3) \times C_2) \times A_4$ of order $144$ with normal subgroup $D_6 \times 1$ (`sylowizer_hypotheses_dihedral_prod_alternating_four`, `mem_solvableSaturatedFormation_dihedral_prod_alternating_four`).

### Shared Group-Theoretic Prerequisites (`PaperLib/GroupTheory/`)

- `PaperLib/GroupTheory/Finite/Sylowizer.lean`: Prime partitions (`Group.IsPrimePartition`, `Group.sigmaIndices`), $\pi$-sylowizers (`Subgroup.IsPiSylowizer`), Hall $\sigma$-sets and $\sigma$-full groups of Sylow type (`Subgroup.IsCompleteHallSigmaSet`, `Group.IsSigmaFull`, `Group.IsSigmaFullOfSylowType`), conditional permutability (`Subgroup.AreCPermutable`), and $\sigma$-permutability (`Subgroup.IsSigmaPermutable`).
- `PaperLib/GroupTheory/Finite/TateCriterion.lean`: Tate's $p$-nilpotency theorem (`Group.isPNilpotent_of_normal_subgroupOf_le_frattini`) proved via the homological five-term exact sequence and Sylow corestriction over $\mathbb{Z} / p\mathbb{Z}$ along the lower $p$-central series.
- `PaperLib/GroupTheory/Formation/Saturated.lean`: Saturated formations (`Group.IsSaturated`, `Group.SaturatedFormation`, `Group.solvableSaturatedFormation`, `Group.supersolvableSaturatedFormation`), Huppert's Frattini supersolvability theorem (`Group.isSupersolvable_of_isSupersolvable_quotient_frattini`), and Ballester-Bolinches–Pedraza-Aguilera's prime-order normal extension criterion (`Group.SaturatedFormation.mem_of_normal_prime_card_of_supersolvable_le`).
- `PaperLib/GroupTheory/Nilpotent/SylowTower.lean`: Normal Sylow $p$-subgroup for the largest prime divisor $p$ of a finite supersolvable group (`Group.IsSupersolvable.isHallPiSubgroup_pCore_of_max_prime`, `Group.IsSupersolvable.normal_sylow_of_max_prime`).
