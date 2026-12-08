# Uniqueness of Steady States of Gorini–Kossakowski–Sudarshan–Lindblad Equations (`arXiv:2309.00335v4`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A Lean 4 formalization of Hironobu Yoshida, *Uniqueness of steady states of Gorini-Kossakowski-Sudarshan-Lindblad equations: a simple proof* (`arXiv:2309.00335v4`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Uniqueness of steady states of Gorini-Kossakowski-Sudarshan-Lindblad equations: a simple proof*
- **Author(s)**: Hironobu Yoshida
- **Copyright**: Copyright © 2023 Hironobu Yoshida (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00335 (`arXiv:2309.00335v4`); DOI: https://doi.org/10.1103/PhysRevA.109.022218; Phys. Rev. A 109, 022218 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes every definition, lemma, theorem, corollary, remark, and physical model example in `arXiv:2309.00335v4` (`uniqueness_Lindblad.tex`):
  - **Section 1**: Density operators (`IsDensityMatrix`), the GKSL superoperator (`lindbladian`, Eq. `eq:Lindblad_matrix`), non-equilibrium steady states (`IsNESS`), and unconditional existence of at least one NESS in finite dimensions (`exists_isNESS`).
  - **Section 2**: Kernel invariance (`posDef_or_eq_zero_of_lindbladian_eq_zero`, Lemma 2), uniqueness and strict positive definiteness of the NESS (`unique_isNESS_and_posDef`, Theorem 1), invariance of the maximally mixed state under unitary jump relations (Footnote 2, `isNESS_one_div_card_of_unitary_conj`), and uniqueness of $\rho_\infty = \mathbb{I}_d / d$ for Hermitian jump operators (`unique_isNESS_eq_one_div_card_of_isHermitian`, Corollary 3).
  - **Section 3**: Strong symmetry (`IsStrongSymmetry`, Eq. `eq:strong_symmetry`), unitary eigenbasis decomposition and commutant characterization (Footnote 3), Buča–Prosen's theorem on invariant operator blocks $\mathcal{B}_{\alpha,\beta}$ and NESS existence in every diagonal sector $\mathcal{B}_{\alpha,\alpha}$ (`lindbladian_mapsTo_sectorSubmodule`, `exists_isNESS_mem_sectorSubmodule`), and sector-wise uniqueness (`unique_isNESS_in_sector_and_posDef`, Corollary 6; `unique_isNESS_in_sector_eq_projector_div_dim`, Corollary 7).
  - **Section 4**: Two-level system with gain and loss (`twoLevelGainLoss_unique_isNESS_and_posDef`), spin-1/2 transverse-field Ising chain with boundary dephasing (`tfim_unique_isNESS`, Subsection 4.2), spin-1/2 XYZ model with bulk dephasing on general connected graphs and periodic 1D chains plus the 1D quantum compass model (`generalXYZ_unique_isNESS_in_sector`, `xyzChain_unique_isNESS_in_sector`, `quantumCompass_unique_isNESS_in_sector`, Subsection 4.3 and Remark 8), and fermionic tight-binding model with bulk dephasing on general connected graphs and periodic 1D chains (`generalTightBinding_unique_isNESS_in_sector`, `tightBindingChain_unique_isNESS_in_sector`, Subsection 4.4 and Remark 9).
  - **Appendix A**: Equivalence between trivial commutant and full matrix-algebra generation for adjoint-closed operator sets (`centralizer_eq_scalars_iff_adjoin_eq_top`) and Frigerio's necessity direction (`centralizer_eq_scalars_of_unique_posDef_isNESS`).

## Module Map

| Source section / label | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (`eq:Lindblad_matrix`), Section 2 Footnote 2 | `Papers/arxiv_2309_00335/Basic.lean` | `IsDensityMatrix`, `lindbladian`, `IsNESS`, `trace_lindbladian`, `conjTranspose_lindbladian`, `isNESS_one_div_card_of_unitary_conj`, `dotProduct_lindbladian_mulVec_of_mulVec_eq_zero`, `lindbladian_mulVec_of_mulVec_eq_zero` |
| Section 1 (NESS existence), Section 2 (`lem:main2`, `thm:main1`, `cor:main3`), Appendix A (`sec:frigerio`) | `Papers/arxiv_2309_00335/MainTheorem.lean` | `adjoin_effectiveHamiltonian_ad_eq_top_iff`, `posDef_or_eq_zero_of_lindbladian_eq_zero`, `unique_isNESS_and_posDef`, `unique_isNESS_eq_one_div_card_of_isHermitian`, `exists_isNESS`, `centralizer_eq_scalars_iff_adjoin_eq_top`, `centralizer_eq_scalars_of_unique_posDef_isNESS` |
| Section 3 (`eq:strong_symmetry`, Buča–Prosen, `cor:sym_1`, `cor:sym_2`) | `Papers/arxiv_2309_00335/StrongSymmetry.lean` | `IsStrongSymmetry`, `sectorSubmodule`, `commutantSubalgebra`, `sectorProjector`, `lindbladian_mapsTo_sectorSubmodule`, `exists_isNESS_mem_sectorSubmodule`, `unique_isNESS_in_sector_and_posDef`, `unique_isNESS_in_sector_eq_projector_div_dim` |
| Section 4 (Pauli spin-1/2 & Jordan–Wigner CAR algebra) | `Papers/arxiv_2309_00335/PauliAlgebra.lean` | `pauliX`, `pauliY`, `pauliZ`, `siteOp`, `sigmaX`, `sigmaY`, `sigmaZ`, `adjoin_sigmaY_sigmaZ_eq_top`, `jwString`, `fermionCreate`, `fermionAnnihilate`, `fermionNumber`, `comm_hop_hop_of_ne` |
| Subsections 4.1–4.3 (`sec:TFIM`, `sec:XYZ`), Remark 8 (`eq:xyz_general`) | `Papers/arxiv_2309_00335/SpinModels.lean` | `twoLevelGainLoss_unique_isNESS_and_posDef`, `tfim_unique_isNESS`, `paritySymmetry`, `parityPlusNESS`, `parityMinusNESS`, `generalXYZ_adjoin_eq_commutant`, `xyzChain_adjoin_eq_commutant`, `quantumCompass_adjoin_eq_commutant` |
| Subsection 4.4 (`sec:tb`, `eq:spinless_dephasing`), Remark 9 (`eq:tb_general`) | `Papers/arxiv_2309_00335/TightBinding.lean` | `totalFermionNumber`, `u1ParticleSymmetry`, `adjoin_hopping_eq_commutant`, `generalTightBinding_adjoin_eq_commutant`, `tightBindingChain_adjoin_eq_commutant` |
| Subsections 4.3–4.4, Remarks 8–9 (sector-wise NESS uniqueness) | `Papers/arxiv_2309_00335/ExamplesUniqueness.lean` | `sectorProjector_paritySymmetry_one`, `sectorProjector_paritySymmetry_neg_one`, `generalXYZ_unique_isNESS_in_sector`, `xyzChain_unique_isNESS_in_sector`, `quantumCompass_unique_isNESS_in_sector`, `generalTightBinding_unique_isNESS_in_sector`, `tightBindingChain_unique_isNESS_in_sector` |
| Root umbrella | `Papers/arxiv_2309_00335/` | Re-exports all modules in `Papers.arxiv_2309_00335` |
