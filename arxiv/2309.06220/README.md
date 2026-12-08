# Minimisation of 2-Coverings of Genus 2 Jacobians (`arXiv:2309.06220v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Tom Fisher and Mengzhen Liu, *Minimisation of 2-coverings of genus 2 Jacobians* (`arXiv:2309.06220v1`, *manuscripta mathematica*, 2025, DOI: `10.1007/s00229-024-01602-x`), built under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2309_06220`.

## Source & Attribution

- **Title**: *Minimisation of 2-coverings of genus 2 Jacobians*
- **Author(s)**: Tom Fisher, Mengzhen Liu
- **Copyright**: Copyright © 2025 Tom Fisher, Mengzhen Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06220 (`arXiv:2309.06220v1`); DOI: `10.1007/s00229-024-01602-x`; *manuscripta mathematica* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Carriers

- **Canonical carriers**: Built directly over Mathlib/TauCeti/PaperLib types (`QuadraticForm`, `Polynomial`, `MvPolynomial`, `Matrix.ProjGenLinGroup`, `Matrix.SpecialLinearGroup`, `IsDiscreteValuationRing`, `IsFractionRing`, `Localization.AtPrime`, `Submodule`, `Valuation`, Pfaffian and discriminant theory, and `exists_smith_normal_form_of_isDiscreteValuationRing`).
- **Non-vacuity & concrete verification**: Verified on rational models (`witness_rat_isModel`, `joint_nonvacuity_rational_and_algorithm`), Example 1.3 (`kEquiv_ex1`, `isModel_ex1H1`, `isModel_ex1H2`), the three Section 5 four-iteration chains over $\mathbb{Z}_{(p)}$ (`mainAlgAccepts_ex5Init1`, `mainAlgAccepts_ex5Init2`, `mainAlgAccepts_ex5Init3`), the Case 6 counterexample acceptance (`case6CounterH_accepted`), and automatic minimality outside `modelBadPrimes` (`isMinimalModel_ratLoc_outside_modelBadPrimes`).

## Formalization Notes

### Section 5, Case 6 (`main.tex:872–875`, `arXiv:2309.06220v1`)

- **Source statement**: For a minimal Case 6 form ($w = (0, 1, 1, 3)$, residue characteristic arbitrary), Section 5 (`main.tex:872–875`) writes: *"Applying a block diagonal element of $\mathrm{GL}_4(\mathcal{O}_K)$ with blocks of sizes $1$, $2$ and $1$, we may suppose that $H_{15} \equiv 0 \pmod{\pi^2}$."*
- **Mathematical note**: Over a general discrete valuation ring $\mathcal{O}_K$ whose residue field $k$ is not algebraically closed, a $(1, 2, 1)$ block-diagonal element of $\mathrm{GL}_4(\mathcal{O}_K)$ transforms $H_{15} \pmod{\pi^2}$ by a binary quadratic expression in the entries of the middle $2 \times 2$ block. When that binary quadratic form over $k$ does not represent $0$ nontrivially (for instance $x^2 + y^2$ over $\mathbb{F}_3$), no $(1, 2, 1)$ block-diagonal change of coordinates in $\mathrm{GL}_4(\mathcal{O}_K)$ eliminates $H_{15} \pmod{\pi^2}$.
- **Formalized counterexample (`Papers/arxiv-2309.06220/CaseSixCounterexample.lean`)**: Under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), at $K = \mathbb{Q}$ and $p = 3$ ($\mathcal{O}_K = \mathbb{Z}_{(3)}$), the smooth genus-$2$ curve $y^2 = f(x) = x^6 - 306 x^4 + 81 x^2 - 2916$ (`case6CounterPoly`) admits the integral quadratic form $H = 81 z_{12}^2 + 3 z_{12} z_{24} + 3 z_{13} z_{34} + z_{23} z_{24} + z_{14}^2 + z_{34}^2$ (`case6CounterH`, verified as a rational model by `isModel_case6CounterH`), which satisfies Case 6 (`caseTable 5`), fails every earlier case `c < 5`, and has $\mathrm{rank}\,\overline{H} = 4$ (`case6CounterH_caseTable_and_rank`). Yet for every $(1, 2, 1)$ block-diagonal matrix $P \in \mathrm{GL}_4(\mathbb{Z}_{(3)})$ (`IsBlockDiag121 P.1`), the transformed coefficient $H'_{15}$ satisfies $v_3(H'_{15}) = 1$ and hence $\pi_3^2 \nmid H'_{15}$ (`Papers.arxiv_2309_06220.case6CounterH_blockDiag121_not_dvd_pi_sq`, packaged jointly with all model and minimality-case checks in `Papers.arxiv_2309_06220.case6Counterexample_summary`).
- **Direct repair (`Papers/arxiv-2309.06220/CasesFiveToSix.lean`)**: Eliminating $H_{15} \pmod{\pi^2}$ is unnecessary for Case 6 itself and leaves Algorithm 2.4 and all downstream theorems completely intact. In `Papers.arxiv_2309_06220.case6_mainAlgIter`, Case 6 is proved directly from `caseTable 5` and `NotEarlierCase 𝒪 5 H`: one shows unconditionally that $\mathrm{rank}\,\overline{H} \in \{3, 4\}$, $\ker\overline{H}$ is never $3$-dimensional and totally $G$-isotropic, $\langle e_{12}, e_{13} \rangle$ always lies in `step5Subspaces`, and Operation 1 produces a valid Step-5 candidate lowering residue rank to $\le 2$, so every rank-minimizing Step-5 choice enters `mainAlgIter_two_of_isMinimisable_of_rank_le_two` and terminates within the Case 6 column budget of `3` iterations. Hence `Papers.arxiv_2309_06220.mainAlgAccepts_iff_isMinimisable` holds unconditionally in full generality.

## Module Map

Package modules: [`Papers/arxiv_2309_06220/`](Papers/arxiv_2309_06220/)

| Module | Paper Coverage (`main.tex`) | Key Declarations |
|---|---|---|
| `Weights.lean` | §4 (Weights & Dominance) | `pairIdx`, `pairWeight`, `weightBound`, `WeightDominates`, `WeightEquiv` |
| `WeightCases.lean` | §4 (Lemma 4.2, Remark 4.4), §5 tables | `minimalWeights12`, `caseWeights8`, `caseTable`, `caseColumn`, `caseTransition_column_lt` |
| `ExteriorWedge.lean` | §1.1, §3 (Remark 3.2) | `altMatrix`, `kleinG`, `bG`, `wedge2`, `wedge2GLHom`, `wedge2_adjugate_transpose` |
| `QuadraticForms.lean` | §1.1, §3 (Remark 3.2), §5 coordinates | `hessianMat`, `coeffUpper`, `quadOfUpper`, `quadToMvPoly`, `mapQuad`, `dualQuad` |
| `Models.lean` | §1.1 (Definitions 1.1–1.2), §1.2 (Remark 1.4) | `modelDetPoly`, `IsModel`, `quadPGLAct`, `modelAct`, `KEquiv`, `alphaPlane`, `betaPlane`, `witness_rat_isModel` |
| `Valuation.lean` | §2 (Definition 2.2), §4 admissibility, SNF reduction | `valK`, `valQuad`, `op1Mat`/`op2Mat`/`op3Mat`, `IsAdmissible`, `exists_caseTable_of_shrinks` |
| `CoordinateChange.lean` | §2 (`\ker\overline{H}`, $\mathrm{char}=2$), §3 (Lemma 3.1, `GL_4`/`SL_4` lifts) | `kerQuad`, `rankQuad`, `gl_map_residue_surjective`, `sl_map_zmod_surjective`, `lemma_cc_one`, `lemma_cc_two_three`, `lemma_cc_five` |
| `IsotropicNormalForms.lean` | §2–3 isotropic orbits, congruence stabilizers | `exists_gl_map_span_single_zero`, `exists_gl_map_span_012`, `exists_gl_map_span_013`, `exists_gl_redQuad_proj55` |
| `IsotropicSubspaces.lean` | §3 (Remarks 3.3–3.4, Segre rulings), §5 dim-`≤ 3` isotropy | `finrank_le_three_of_isTotallyIsotropic_kleinG`, `step2CommonIsotropicEquiv`, `ncard_codimOneIsotropicSet_le_two` |
| `Algorithm.lean` | §2 (Def. 2.1, finite bad primes), minimal models | `IsIntegralModel`, `IsMinimalModel`, `exists_kEquiv_minimalModel`, `valK_lam_nonneg_of_good_reduction`, `IsMinimisable` |
| `ToTryAlgorithm.lean` | §2 Algorithm 2.3, §3 duality, §5 (Lemma 5.1) | `IsToTryTrans`, `toTrySet`, `exists_isToTryTrans_of_dim_one`/`two`/`three`, `isToTryTrans_right_coset_unique` |
| `MainAlgorithm.lean` | §2 Algorithm 2.4, §3 Remark 3.4 bounds | `Step2Accepts`, `Step3Accepts`, `step4Candidates`, `step5Candidates`, `exists_coset_reps_step4Candidates`/`step5Candidates` |
| `AlgorithmInvariance.lean` | §2 Algorithm 2.4 iteration, §3 soundness & symmetries | `MainAlgIter`, `MainAlgAccepts`, `mainAlgAccepts_sound`, `mainAlgIter_quadGLOAct_iff`, `mainAlgIter_dualQuad_iff` |
| `CaseReduction.lean` | §5 weight-table invariance & transitions | `CaseTableHyp`, `liftIntegralAct_caseTableHyp_of_weightDominates`, `mainAlgIter_of_caseTableHyp_col_lt` |
| `BlockReduction.lean` | §5 block-diagonal `GL_4(𝒪)`, `NotEarlierCase`, Step 4/5 induction | `blockDiag31GL`, `blockDiag121GL`, `blockDiag211GL`, `NotEarlierCase`, `notEarlierCase_dualQuad` |
| `CasesOneToThree.lean` | §5 Cases 1–3 (`w = (0,0,0,0), (0,0,0,1), (0,0,1,1)`) | `case1_mainAlgIter`, `case2_mainAlgIter`, `case3_mainAlgIter` |
| `CaseFour.lean` | §5 Case 4 (`w = (0,1,1,2)`) | `case4_mainAlgIter` |
| `CasesFiveToSix.lean` | §5 Cases 5–6 (`w = (0,0,1,2), (0,1,1,3)`), direct Case 6 repair | `mainAlgIter_two_of_isMinimisable_of_rank_le_two`, `case5_mainAlgIter`, `case6_mainAlgIter` |
| `CasesSevenToEight.lean` | §5 Cases 7–8 (`w = (0,1,2,3), (0,1,2,4)`), Cases 1–6 dispatch | `casesOneToSix_mainAlgIter`, `case7_mainAlgIter`, `case8_mainAlgIter` |
| `ExampleOne.lean` | §1.1 Example 1.3 | `ex1Poly`, `ex1Lam1`, `ex1H1`, `ex1Lam2`, `ex1H2`, `kEquiv_ex1`, `isModel_ex1H1`, `isModel_ex1H2` |
| `SectionFiveExamples.lean` | §5 Example (4-iteration chains over `ℤ_{(p)}`, lines 932–981) | `RatLoc`, `piLoc`, `ex5Chain1`/`2`/`3`, `ex5Chain1Alt`/`2Alt`, step & valuation tracks |
| `CaseSixCounterexample.lean` | §5 Case 6 (`lines 872–875`) universal `p = 3` counterexample | `case6CounterPoly`, `case6CounterH`, `IsBlockDiag121`, `case6CounterH_blockDiag121_not_dvd_pi_sq`, `case6Counterexample_summary` |
| `MainTheorem.lean` | §2 (Algorithm 2.4, `ℚ` bad primes), §3 (`SL_4(ℤ)` lift), §5 main completeness | `mainAlgAccepts_iff_isMinimisable`, `isMinimalModel_iff_integral_not_mainAlgAccepts`, `isMinimalModel_ratLoc_outside_modelBadPrimes`, `exists_sl_int_lift_preserves_all_primes`, `joint_nonvacuity_rational_and_algorithm` |
