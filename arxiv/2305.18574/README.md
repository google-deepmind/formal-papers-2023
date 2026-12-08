# Formalization of arXiv:2305.18574v2 — *On the number of primitive and quasi-primitive irreducible characters in finite groups*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None. (See `## Formalization Notes`. Note a minor internal cross-reference typo in line 157 of the preprint, where the proof of Theorem 2.5 refers to Lemma 2.4 as "Lemma 2.6".)

## Source & Attribution

- **Title**: *On the number of primitive and quasi-primitive irreducible characters in finite groups*
- **Authors**: Riad Youmbai and Gang Chen
- **Copyright**: Copyright © 2023 Riad Youmbai, Gang Chen (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2305.18574](https://arxiv.org/abs/2305.18574) (`arXiv:2305.18574v2`, submitted 2023-05-29;On_number_of_primitive_and_quasi-primitive_characters.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind as set forth in Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_18574/` and `Papers/arxiv_2305_18574/` together with this `README.md` constitute an AI-generated Lean 4 formalization adapted from the source preprint. Mathematical definitions, lemmas, propositions, theorems, corollaries, and proofs have been translated into machine-checked Lean 4 code. No endorsement by or affiliation with Riad Youmbai, Gang Chen, or any copyright holder is implied.

## Scope

- **Package modules**: `Papers/arxiv_2305_18574/` (`Papers.arxiv_2305_18574`)
- **Formalization scope**: Complete, unconditional formalization of all definitions, lemmas, theorems, corollaries, and Section 3 counterexample and inclusion remarks in `arXiv:2305.18574v2`.

## Mathematical Overview

For a finite group $G$ with derived subgroup $G' = [G, G]$ and complex irreducible characters $\mathrm{Irr}(G)$:

1. **Primitive, Quasi-Primitive & Vanishing-Off Foundations (`PaperLib/RepresentationTheory/Induction/QuasiPrimitive.lean`)**:
   - Develops homogeneous and quasi-primitive finite-dimensional representations (`FDRep.IsHomogeneous`, `FDRep.IsQuasiPrimitiveRep`), character-level primitivity, quasi-primitivity, and monomiality (`TauCeti.primitiveCharacters`, `TauCeti.quasiPrimitiveCharacters`, `TauCeti.monomialCharacters`), Isaacs's theorem that every primitive character is quasi-primitive (`TauCeti.primitiveCharacters_subset_quasiPrimitiveCharacters`), cyclic-quotient character extension, and the vanishing-off subgroup $\mathbf{V}(\chi) = \langle x \in G \mid \chi(x) \neq 0 \rangle$ (`TauCeti.vanishingOffSubgroup`).
2. **Abelian-Quotient Character Groups & Actions (`QuotientAction.lean`)**:
   - When $G' \le H \le G$, equips $\mathrm{Irr}(G / H)$ (`Papers.arxiv_2305_18574.quotientIrr ℂ hH`) with its commutative group structure of order $|G : H|$ and proves that inflation-twist multiplication induces actions on $\mathrm{Irr}(G)$, $\mathrm{Irr}_{\mathrm{pri}}(G)$, and $\mathrm{Irr}_{\mathrm{qua}}(G)$, with trivial orbit when $\mathbf{V}(\chi) \le H$.
3. **Orbit-Sum Induction, Induced Constituent Orbits & Vanishing-Off Criterion (`OrbitVanishing.lean`)**:
   - Proves Lemma 2.1 in both coordinate-free `finsum` form (`Papers.arxiv_2305_18574.exists_pos_nsmul_finsum_orbit_eq_indClassFun`) and indexed orbit-enumeration form (`Papers.arxiv_2305_18574.exists_pos_nsmul_sum_orbit_eq_indClassFun`), Corollary 2.2 (`Papers.arxiv_2305_18574.exists_orbit_eq_constituents_indClassFun`), and Theorem 2.3 (`Papers.arxiv_2305_18574.mul_coe_vanishingOffSubgroup_eq_univ_iff_res_mem_irreducibleCharacters`, `Papers.arxiv_2305_18574.sup_vanishingOffSubgroup_eq_top_iff_res_mem_irreducibleCharacters`, `Papers.arxiv_2305_18574.stabilizer_eq_bot_of_sup_vanishingOffSubgroup_eq_top`).
4. **Cyclic-Quotient Extendibility & Derived Restrictions (`DerivedRestriction.lean`)**:
   - Proves Lemma 2.4 (`Papers.arxiv_2305_18574.isExtendibleCharacter_of_isCyclic`), Theorem 2.5 (`Papers.arxiv_2305_18574.res_commutator_mem_irreducibleCharacters_of_mem_quasiPrimitiveCharacters`: $\chi \in \mathrm{Irr}_{\mathrm{qua}}(G) \implies \chi_{G'} \in \mathrm{Irr}(G')$), and Corollary 2.6 (`Papers.arxiv_2305_18574.res_commutator_mem_irreducibleCharacters_of_mem_primitiveCharacters`).
5. **Metabelian $M$-Groups, Divisibility by $|G : G'|$ & Final Remarks (`MainResults.lean`, `SymmetricWitnesses.lean`)**:
   - Proves Corollary 2.7 (`Papers.arxiv_2305_18574.isMGroup_complex_of_isMetabelian`, `Papers.arxiv_2305_18574.isMonomialCharacter_of_isMetabelian`: finite metabelian groups are $M$-groups) and Theorem 2.8 (`Papers.arxiv_2305_18574.index_commutator_dvd_gcd_card_primitiveCharacters_quasiPrimitiveCharacters`: $|G : G'| \mid \gcd(|\mathrm{Irr}_{\mathrm{pri}}(G)|, |\mathrm{Irr}_{\mathrm{qua}}(G)|)$).
   - Formalizes $\mathrm{Irr}_{G'}(G)$ (`Papers.arxiv_2305_18574.derivedVanishingOffCharacters`) and the chain $\mathrm{Irr}_{\mathrm{pri}}(G) \subseteq \mathrm{Irr}_{\mathrm{qua}}(G) \subseteq \mathrm{Irr}_{G'}(G)$, and proves strictness $\mathrm{Irr}_{\mathrm{qua}}(S_4) \subsetneq \mathrm{Irr}_{S_4'}(S_4)$ via the standard degree-$3$ character of $S_4$ (`Papers.arxiv_2305_18574.symFourStandardChar`), showing that the converse of Theorem 2.5 fails.
   - Verifies joint intended-domain non-vacuity on the non-solvable group $S_5$ via its nonlinear degree-$4$ primitive standard character (`Papers.arxiv_2305_18574.symFive_joint_witness`) and on the non-abelian, non-nilpotent metabelian group $D_3$ (`Papers.arxiv_2305_18574.dihedralThree_metabelian_mGroup_witness`).

## Source-to-Lean Correspondence

| Paper Item (`On_number_of_primitive_and_quasi-primitive_characters.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, Definitions of $\mathrm{Irr}_{\mathrm{pri}}(G)$, $\mathrm{Irr}_{\mathrm{qua}}(G)$, $\mathbf{V}(\chi)$ (lines 64–70) | `PaperLib/.../QuasiPrimitive.lean` | `TauCeti.IsPrimitiveCharacter`, `TauCeti.primitiveCharacters`, `TauCeti.IsQuasiPrimitiveCharacter`, `TauCeti.quasiPrimitiveCharacters`, `TauCeti.IsVanishingOffElement`, `TauCeti.vanishingOffSubgroup` |
| Sec. 1, Action of $\mathrm{Irr}(G / H)$ on $\mathrm{Irr}(G)$, $\mathrm{Irr}_{\mathrm{pri}}(G)$, $\mathrm{Irr}_{\mathrm{qua}}(G)$ (line 69) | `QuotientAction.lean` | `Papers.arxiv_2305_18574.quotientIrr`, `Papers.arxiv_2305_18574.card_quotientIrr`, `Papers.arxiv_2305_18574.instMulActionQuotientIrrIrreducibleCharacters`, `Papers.arxiv_2305_18574.instMulActionQuotientIrrPrimitiveCharacters`, `Papers.arxiv_2305_18574.instMulActionQuotientIrrQuasiPrimitiveCharacters` |
| Sec. 2, Lemma 2.1 (lines 81–87) | `OrbitVanishing.lean` | `Papers.arxiv_2305_18574.nsmul_finsum_orbit_eq_indClassFun`, `Papers.arxiv_2305_18574.exists_pos_nsmul_finsum_orbit_eq_indClassFun`, `Papers.arxiv_2305_18574.finsum_orbit_eq_zero_of_notMem`, `Papers.arxiv_2305_18574.exists_pos_nsmul_sum_orbit_eq_indClassFun`, `Papers.arxiv_2305_18574.sum_orbit_eq_zero_of_notMem` |
| Sec. 2, Corollary 2.2 (lines 91–95) | `OrbitVanishing.lean` | `Papers.arxiv_2305_18574.exists_orbit_eq_constituents_indClassFun`, `Papers.arxiv_2305_18574.exists_orbit_eq_irreducibleConstituents_indClassFun`, `Papers.arxiv_2305_18574.exists_orbit_eq_irreducibleCharacters_constituents_indClassFun` |
| Sec. 2, Theorem 2.3 (`\label{1150c}`, lines 99–106) | `OrbitVanishing.lean` | `Papers.arxiv_2305_18574.mul_coe_vanishingOffSubgroup_eq_univ_iff`, `Papers.arxiv_2305_18574.sup_vanishingOffSubgroup_eq_top_iff_res_mem_irreducibleCharacters`, `Papers.arxiv_2305_18574.mul_coe_vanishingOffSubgroup_eq_univ_iff_res_mem_irreducibleCharacters`, `Papers.arxiv_2305_18574.stabilizer_eq_bot_of_sup_vanishingOffSubgroup_eq_top`, `Papers.arxiv_2305_18574.stabilizer_eq_bot_of_res_mem_irreducibleCharacters`, `Papers.arxiv_2305_18574.mul_coe_vanishingOffSubgroup_eq_univ_iff_and_stabilizer_eq_bot` |
| Sec. 2, Lemma 2.4 (lines 134–136) | `DerivedRestriction.lean` | `Papers.arxiv_2305_18574.IsExtendibleCharacter`, `Papers.arxiv_2305_18574.isExtendibleCharacter_of_isCyclic`, `Papers.arxiv_2305_18574.isExtendibleCharacter_of_isCyclic_of_isAlgClosed` |
| Sec. 2, Theorem 2.5 (`\label{1149b}`, lines 143–145) | `DerivedRestriction.lean` | `Papers.arxiv_2305_18574.vanishingOffSubgroup_sup_commutator_eq_top_of_mem_quasiPrimitiveCharacters`, `Papers.arxiv_2305_18574.coe_vanishingOffSubgroup_mul_commutator_eq_univ_of_mem_quasiPrimitiveCharacters`, `Papers.arxiv_2305_18574.res_commutator_mem_irreducibleCharacters_of_mem_quasiPrimitiveCharacters` |
| Sec. 2, Primitivity implies quasi-primitivity (line 164) & Corollary 2.6 (`\label{1148a}`, lines 167–169) | `PaperLib/.../QuasiPrimitive.lean`, `DerivedRestriction.lean` | `TauCeti.primitiveCharacters_subset_quasiPrimitiveCharacters`, `Papers.arxiv_2305_18574.res_commutator_mem_irreducibleCharacters_of_mem_primitiveCharacters` |
| Sec. 2, Corollary 2.7 (lines 171–172) | `MainResults.lean` | `Papers.arxiv_2305_18574.isMGroup_complex_of_isMetabelian`, `Papers.arxiv_2305_18574.isMGroup_of_isMetabelian`, `Papers.arxiv_2305_18574.isMonomialCharacter_of_isMetabelian` |
| Sec. 2, Theorem 2.8 (lines 185–186) | `MainResults.lean` | `Papers.arxiv_2305_18574.index_commutator_dvd_gcd_card_primitiveCharacters_quasiPrimitiveCharacters`, `Papers.arxiv_2305_18574.index_commutator_dvd_card_primitiveCharacters`, `Papers.arxiv_2305_18574.index_commutator_dvd_card_quasiPrimitiveCharacters` |
| Sec. 3, Final Remarks: $\mathrm{Irr}_{G'}(G)$, inclusions & $S_4$ counterexample (lines 196–199) | `SymmetricWitnesses.lean`, `MainResults.lean` | `Papers.arxiv_2305_18574.derivedVanishingOffCharacters`, `Papers.arxiv_2305_18574.primitive_subset_quasiPrimitive_subset_derivedVanishingOffCharacters`, `Papers.arxiv_2305_18574.symFourStandardChar`, `Papers.arxiv_2305_18574.quasiPrimitiveCharacters_ssubset_derivedVanishingOffCharacters_perm_fin_four` |

## Module Breakdown

| Module | Role |
|:--- |:--- |
| `PaperLib/RepresentationTheory/Induction/QuasiPrimitive.lean` | Reusable foundations: homogeneous/quasi-primitive representations, character primitivity/quasi-primitivity/monomiality, module bridges, and vanishing-off subgroups |
| `Papers/arxiv_2305_18574/QuotientAction.lean` | Abelian-quotient character group $\mathrm{Irr}(G / H)$ and actions on $\mathrm{Irr}(G)$, $\mathrm{Irr}_{\mathrm{pri}}(G)$, and $\mathrm{Irr}_{\mathrm{qua}}(G)$ |
| `Papers/arxiv_2305_18574/OrbitVanishing.lean` | Orbit-sum induction formula (Lemma 2.1), induced constituent orbits (Corollary 2.2), and vanishing-off criterion (Theorem 2.3) |
| `Papers/arxiv_2305_18574/DerivedRestriction.lean` | Cyclic-quotient character extension (Lemma 2.4) and derived-subgroup irreducibility for quasi-primitive and primitive characters (Theorem 2.5, Corollary 2.6) |
| `Papers/arxiv_2305_18574/SymmetricWitnesses.lean` | Degree-$3$ $S_4$ counterexample, degree-$4$ nonlinear primitive $S_5$ witness, and non-nilpotent metabelian $D_3$ witness |
| `Papers/arxiv_2305_18574/MainResults.lean` | Metabelian $M$-group theorem (Corollary 2.7), divisibility by $|G : G'|$ (Theorem 2.8), $\mathrm{Irr}_{G'}(G)$ inclusion chain, and joint witnesses |
| `Papers/arxiv_2305_18574/` | Paper root umbrella |
