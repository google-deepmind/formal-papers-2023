# Lean 4 Formalization of `arXiv:2305.01254v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of *Time-Domain Moment Matching for Second-Order Systems [Extended Version]* (`arXiv:2305.01254v3`, `main_V05arXiv_ExtendedVersion.tex`).

## Source & Attribution

- **Title**: *Time-Domain Moment Matching for Second-Order Systems [Extended Version]*
- **Author(s)**: Xiaodong Cheng, Tudor C. Ionescu
- **Copyright**: Copyright © 2026 Xiaodong Cheng, Tudor C. Ionescu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01254 (`arXiv:2305.01254v3`); arXiv math.OC
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: `Papers.arxiv_2305_01254` (re-exported via [`Papers/arxiv_2305_01254/`](Papers/arxiv_2305_01254/)).
- **Completeness**: Every numbered definition, lemma, proposition, theorem, corollary, remark, and the $n = 200$ mass-spring-damper benchmark model of `arXiv:2305.01254v3` (`main_V05arXiv_ExtendedVersion.tex`) is formalized inside `namespace Papers.arxiv_2305_01254`.
- **Statement clarifications and counterexamples**: Where the manuscript omits a hypothesis needed for validity or contains a strengthened uniqueness/equality over-claim (notably non-uniqueness in Theorem 2, pole-set equality in Remark 3, $(S, L^\top)$ controllability and resolvent terms in Theorem 5, and pole-set disjointness in Theorem 6), we prove both sharp amended theorems and explicit genuine-carrier counterexamples; all clarifications and typographical notes are documented in [Formalization Notes](#formalization-notes).
- **Numerical simulations and plots**: Section III-C mentions LMI solvers (`YALMIP`, `CVX`), and Section VI compares simulated relative $H_\infty$ errors, timings (Table I), and Bode plots (Fig. 4, `fig/bode_compare.pdf`) for $n = 200$ reduced models of order $r = 10$. The algebraic LMI feasibility theorems, the positive-definite tridiagonal structure of the $n = 200$ mass-spring-damper benchmark (`benchmarkMSD200`), and its asymptotic stability (`isAsymptoticallyStable_benchmarkMSD200`) are proved in Lean, while external numeric solver invocations and plot generation are outside deductive formal proof.

## Module Architecture

1. [`Preliminaries.lean`](Papers/arxiv_2305_01254/Preliminaries.lean) — Matrix spectra (`matrixSpectrum`, `realMatrixSpectrum`), characteristic polynomial coprimality, first-order transfer functions via `Matrix.pencilTransfer`, SISO moments (`firstOrderSISOMoment`, `firstOrderComplexSISOMoment`), resolvent-power identities, unique solvability of first-order Sylvester equations, de Souza–Bhattacharyya full-column-rank property, first-order moment matching (Propositions 1–2), reduced family $\Sigma_G$, and MIMO right tangential interpolation (Section II).
2. [`SecondOrder.lean`](Papers/arxiv_2305_01254/SecondOrder.lean) — Core `SecondOrderSystem` carrier, scalar extension (`toComplex`), quadratic pencil (`Matrix.quadPencilEval`, `IsRegularPencil`, `poleSet`), companion linearization (`companionMatrix`, `det_sub_companionMatrix`, `inv_sub_companionMatrix`), asymptotic stability (`IsAsymptoticallyStable`, Hurwitz equivalence), transfer functions and moments (`transferFun`, `moment`, `complexMoment`, `matrixMoment`), second-order Sylvester predicates (`IsRightSecondOrderSylvester`, `IsLeftSecondOrderSylvester`), and reduced families `reducedFamilyG` ($\bm{\widehat{\Sigma}}_G$) and `reducedFamilyH` ($\bm{\widehat{\Sigma}}_H$) (Sections I, III-A, III-B).
3. [`QuadResolvent.lean`](Papers/arxiv_2305_01254/QuadResolvent.lean) — Quadratic resolvent higher-derivative calculus (`quadResolventDeriv`, left/right recursions, `iteratedDeriv_linear_mul_quadResolvent`), entrywise smoothness and first derivative (`SecondOrderSystem.deriv_transferFun_apply`), unique solvability of right and left second-order Sylvester equations without assuming `IsUnit M` (`existsUnique_rightSecondOrderSylvester`, `existsUnique_leftSecondOrderSylvester`), and companion Sylvester equivalence (Section III-A & Appendices B–C).
4. [`Moments.lean`](Papers/arxiv_2305_01254/Moments.lean) — Lemma 1 distinct-point diagonal characterizations (`existsUnique_rightSylvester_diagonal`, `existsUnique_leftSylvester_diagonal`), Lemma 2 single-point higher-derivative Jordan-chain identities (`Matrix.upperJordanBlock`, `col_output_upperJordanBlock_mul_alternatingSignDiag`, `row_alternatingSignDiag_mul_output_lowerJordanBlock`, `isNonderogatory_of_isObservable_siso`), Theorem 1 moment characterization (`secondOrderMomentsEqAtSpectrum_iff_right_eq`, `secondOrderMomentsEqAtSpectrum_iff_left_eq`), and Proposition 3 reduced-order matching criteria for `reducedFamilyG` and `reducedFamilyH` (Sections III-A & III-B).
5. [`Stability.lean`](Papers/arxiv_2305_01254/Stability.lean) — Bernstein–Bhat positive-definite stability criterion and exponential/asymptotic ODE decay, stability LMIs (19)–(20) and unconditional feasibility, Proposition 4 diagonal-factor stability preservation (`isAsymptoticallyStable_reducedFamilyG_of_diag_factor`, `isAsymptoticallyStable_reducedFamilyH_of_diag_factor`), and `Fin 2` sharpness counterexamples showing that relaxing the diagonal-factor or transpose hypotheses fails (Section III-C).
6. [`Passivity.lean`](Papers/arxiv_2305_01254/Passivity.lean) — Structural, time-domain storage-energy, and positive-real passivity (`SecondOrderSystem.SatisfiesPassivityCondition`, `storageEnergy_sub_le_integral_supply`, `posSemidef_transferFun_add_conjTranspose`), Proposition 5 LMI passivity preservation, Proposition 6 & Remark 2 full-rank Galerkin congruence theorems (`isAsymptoticallyStable_and_passive_galerkinG`, `isAsymptoticallyStable_and_passive_galerkinH`), and `Fin 2` rank-drop sharpness counterexamples (Section III-C).
7. [`TwoSided.lean`](Papers/arxiv_2305_01254/TwoSided.lean) — Proposition 7 two-sided interconnection dynamics (`twoSidedInterconnection_hasDerivAt`), coordinate equivalence (`IsCoordinateEquivalent`), Theorem 2 two-sided models `twoSidedReducedG` and `twoSidedReducedH` with simultaneous SISO/MIMO matching and non-uniqueness counterexample (`erratum_twoSided_nonUniqueness_counterexample`), and Theorem 3 pole placement (`polePlacement_pencil_factorization`, `matrixSpectrum_subset_poleSet_reducedFamilyG`) (Section IV & Appendices D–F).
8. [`ZeroPlacement.lean`](Papers/arxiv_2305_01254/ZeroPlacement.lean) — Second-order Rosenbrock system matrix (`SecondOrderSystem.rosenbrockMatrix`, `SecondOrderSystem.zeroSet`, Schur-complement equivalence `mem_zeroSet_iff_transferFun_eq_zero`), zero-moment vanishing (`upsZ_mul_B_eq_zero_of_zero_moments`), Theorem 4 zero placement (`matrixSpectrum_subset_zeroSet_reducedFamilyG`, `matrixSpectrum_subset_zeroSet_reducedFamilyG_of_rank`), Corollary 1 simultaneous pole-zero placement (`poleZeroPlacement_reducedFamilyG`, `poleZeroPlacement_reducedFamilyG_of_isUnit`), Remark 3 sharpness counterexample (`remark3_poleSet_strict_superset_counterexample`), and a `Fin 3 → Fin 2` joint witness (Section IV-A & Appendix G).
9. [`FirstOrderDeriv.lean`](Papers/arxiv_2305_01254/FirstOrderDeriv.lean) — Cascade factorization of $W'(s)$ (`derivFactorL`, `derivFactorR`, `deriv_transferFun_eq_factorL_mul_factorR`), derivative moments (`derivComplexMoment`, `derivMatrixMoment`), cascade ODE interconnection (`derivInterconnection_hasDerivAt`), cascade Sylvester equations (`IsCascadeSylvester`, `existsUnique_isCascadeSylvester`), exact Laplace factorization with retained resolvents (`laplace_cascade_exact_factorization`), Theorem 5 derivative-moment recovery (`derivComplexMomentsEqAtSpectrum_iff_cp_piZ_eq`, `cascade_steadyState_recovery`), and the Jordan-block controllability counterexample (`erratum_thm4_jordan_counterexample`) (Section IV-B & Appendix H).
10. [`FirstOrderDerivMatching.lean`](Papers/arxiv_2305_01254/FirstOrderDerivMatching.lean) — Automatic `(S, L)` observability and `(S, L^*)` controllability (`isObservable_of_sylvester_isUnit`, `isControllable_of_sylvester_isUnit`), reduced-model derivative Sylvester identities (`twoSidedReducedG_deriv_sylvester_identities`, `twoSidedReducedH_deriv_sylvester_identities`), two-sided error factorization (`twoSidedReducedG_transferFun_error_factorization`), Theorem 6 simultaneous Hermite SISO and MIMO diagonal matching of $W$ and $W'$ (`twoSidedReduced_matches_W_and_deriv_siso`, `twoSidedReduced_matches_W_and_deriv_mimo_diagonal`), pole-overlap counterexample (`erratum_thm5_pole_overlap_counterexample`), and a joint `Fin 2 → Fin 1` witness (Section IV-B & Appendix I).
11. [`MIMOTangential.lean`](Papers/arxiv_2305_01254/MIMOTangential.lean) — Definition 3 tangential MIMO moments (`rightTangentialMoment`, `leftTangentialMoment`), Lemma 3 eigenvector tangential identities (`rightTangentialMoment_zero_of_eigenvector`, `leftTangentialMoment_zero_of_leftEigenvector`), Remark 4 similarity invariance and real `2 × 2` conjugate-block realization, Theorem 7 MIMO Sylvester unique solvability and moment characterization (`mimo_sylvester_existsUnique_and_tangential`), Proposition 8 one-sided MIMO matching criteria (`matchesRightTangentialData_iff_output_eq_of_diagonalizable`, `matchesLeftTangentialData_iff_input_eq_of_diagonalizable`), two-sided MIMO projections (`twoSidedReduced_matches_mimo_tangential`), Proposition 9 MIMO interconnection (`mimo_twoSidedInterconnection_hasDerivAt`), Theorem 8 bitangential Hermite interpolation for general $(C_p, C_v)$ (`mimo_bitangential_hermite_twoSidedReducedG`, `mimo_bitangential_hermite_twoSidedReducedH`), and a `Fin 3 → Fin 2` MIMO witness (Section V).
12. [`MassSpringDamper.lean`](Papers/arxiv_2305_01254/MassSpringDamper.lean) — Symmetric tridiagonal chain matrices (`tridiagChainMatrix`, `tridiagChainMatrix_posDef`), $N$-mass benchmark system (`massSpringDamperSystem`, `isAsymptoticallyStable_massSpringDamperSystem`), and the Section VI $n = 200$ mass-spring-damper benchmark (`benchmarkMSD200`, `isAsymptoticallyStable_benchmarkMSD200`) (Section VI).

## Paper-to-Lean Correspondence

| Paper Item (`main_V05arXiv_ExtendedVersion.tex`) | Lean Declaration(s) | Module |
| --- | --- | --- |
| Sec. II Definition 1, Propositions 1–2, Eqs. (3)–(8) | `Matrix.pencilTransfer`, `firstOrderSISOMoment_eq_resolvent_pow`, `firstOrderMomentsEqAtSpectrum_iff_mul_eq`, `firstOrderMomentsEqAtSpectrum_reduced_iff`, `firstOrderMomentsEqAtSpectrum_redMod` | `Preliminaries.lean` |
| Sec. I & III-A Definition 2, Eqs. (1)–(2), (9), (13)–(15) | `SecondOrderSystem`, `IsRegularPencil`, `poleSet`, `transferFun`, `moment`, `complexMoment`, `matrixMoment` | `SecondOrder.lean` |
| Sec. III-A Lemma 1, Eqs. (10a)–(10b) | `existsUnique_rightSylvester_diagonal`, `col_output_rightSylvester_diagonal`, `existsUnique_leftSylvester_diagonal`, `row_output_leftSylvester_diagonal` | `Moments.lean` |
| Sec. III-A Lemma 2, Eqs. (11)–(12), (59)–(61) | `quadResolventDeriv`, `quadResolventDeriv_left_rec`, `quadResolventDeriv_right_rec`, `col_output_upperJordanBlock_mul_alternatingSignDiag`, `row_alternatingSignDiag_mul_output_lowerJordanBlock`, `momentsEq_singlePoint_iff_right_eq`, `momentsEq_singlePoint_iff_left_eq` | `QuadResolvent.lean`, `Moments.lean` |
| Sec. III-A Theorem 1, Remark 1, Eqs. (13)–(14), (62)–(63) | `existsUnique_rightSecondOrderSylvester`, `existsUnique_leftSecondOrderSylvester`, `companionMatrix_sylvester_right_iff`, `secondOrderMomentsEqAtSpectrum_iff_right_eq`, `secondOrderMomentsEqAtSpectrum_iff_left_eq` | `QuadResolvent.lean`, `Moments.lean` |
| Sec. III-B Proposition 3, Eqs. (15)–(18) | `secondOrderMomentsEqAtSpectrum_reduced_right_iff`, `secondOrderMomentsEqAtSpectrum_reduced_left_iff`, `reducedFamilyG`, `reducedFamilyH`, `secondOrderMomentsEqAtSpectrum_reducedFamilyG`, `secondOrderMomentsEqAtSpectrum_reducedFamilyH` | `SecondOrder.lean`, `Moments.lean` |
| Sec. III-C Stability LMIs (19)–(20) & Proposition 4 | `SecondOrderSystem.isAsymptoticallyStable_of_posDef_complex`, `SecondOrderSystem.isAsymptoticallyStable_reducedFamilyG`, `SecondOrderSystem.isAsymptoticallyStable_reducedFamilyH`, `SecondOrderSystem.exists_stabcond1_of_surjective_vecMul`, `SecondOrderSystem.exists_stabcond2_of_surjective_mulVec`, `SecondOrderSystem.isAsymptoticallyStable_reducedFamilyG_of_diag_factor`, `SecondOrderSystem.isAsymptoticallyStable_reducedFamilyH_of_diag_factor` | `Stability.lean` |
| Sec. III-C Proposition 5, Eqs. (21)–(22) | `SecondOrderSystem.SatisfiesPassivityCondition`, `SecondOrderSystem.storageEnergy_sub_le_integral_supply`, `SecondOrderSystem.SatisfiesPassivityCondition.posSemidef_transferFun_add_conjTranspose`, `SecondOrderSystem.satisfiesPassivityCondition_reducedFamilyG`, `SecondOrderSystem.satisfiesPassivityCondition_reducedFamilyH` | `Passivity.lean` |
| Sec. III-C Proposition 6 & Remark 2 | `SecondOrderSystem.isAsymptoticallyStable_and_passive_galerkinG`, `SecondOrderSystem.isAsymptoticallyStable_and_passive_galerkinH`, `erratum_prop7_rank_drop_counterexample`, `erratum_prop7_part2_rank_drop_counterexample` | `Passivity.lean` |
| Sec. IV Proposition 7, Eqs. (23)–(24), (64)–(65) | `twoSidedInterconnection_rhs_eq`, `twoSidedInterconnection_hasDerivAt` | `TwoSided.lean` |
| Sec. IV Theorem 2 (repaired), Eqs. (26)–(27) | `twoSidedReducedG`, `twoSidedReducedH`, `twoSidedReduced_matches_siso`, `twoSidedReduced_matches_mimo_diagonal`, `twoSidedReducedG_isCoordinateEquivalent_twoSidedReducedH`, `erratum_twoSided_nonUniqueness_counterexample` | `TwoSided.lean` |
| Sec. IV-A Theorem 3 & Remark 3, Eqs. (28), (71)–(72) | `polePlacement_pencil_factorization`, `matrixSpectrum_subset_poleSet_reducedFamilyG`, `matrixSpectrum_subset_poleSet_reducedFamilyG_of_vecMul_inj`, `remark3_poleSet_strict_superset_counterexample` | `TwoSided.lean`, `ZeroPlacement.lean` |
| Sec. IV-A Theorem 4, Eqs. (31), (33)–(35d), (74) | `SecondOrderSystem.rosenbrockMatrix`, `SecondOrderSystem.zeroSet`, `SecondOrderSystem.mem_zeroSet_iff_transferFun_eq_zero`, `upsZ_mul_B_eq_zero_of_zero_moments`, `zeroPlacement_rosenbrock_left_annihilator`, `matrixSpectrum_subset_zeroSet_reducedFamilyG`, `matrixSpectrum_subset_zeroSet_reducedFamilyG_of_rank` | `ZeroPlacement.lean` |
| Sec. IV-A Corollary 1, Eqs. (36a)–(37e) | `poleZeroPlacement_reducedFamilyG`, `poleZeroPlacement_reducedFamilyG_of_isUnit`, `exists_poleZeroPlacement_fin3_to_fin2_witness` | `ZeroPlacement.lean` |
| Sec. IV-B Theorem 5 (repaired), Eqs. (38a)–(41) | `deriv_transferFun_eq_factorL_mul_factorR`, `derivInterconnection_hasDerivAt`, `existsUnique_isCascadeSylvester`, `laplace_cascade_exact_factorization`, `derivComplexMomentsEqAtSpectrum_iff_cp_piZ_eq`, `cascade_steadyState_recovery`, `erratum_thm4_jordan_counterexample` | `FirstOrderDeriv.lean` |
| Sec. IV-B Theorem 6 (repaired), Eqs. (42), (75)–(76) | `isObservable_of_sylvester_isUnit`, `isControllable_of_sylvester_isUnit`, `twoSidedReducedG_deriv_sylvester_identities`, `twoSidedReducedG_transferFun_error_factorization`, `twoSidedReduced_matches_W_and_deriv_siso`, `twoSidedReduced_matches_W_and_deriv_mimo_diagonal`, `erratum_thm5_pole_overlap_counterexample` | `FirstOrderDerivMatching.lean` |
| Sec. V Definition 3, Lemma 3, Remark 4, Eqs. (43a)–(45) | `SecondOrderSystem.rightTangentialMoment`, `SecondOrderSystem.leftTangentialMoment`, `rightTangentialMoment_zero_of_eigenvector`, `leftTangentialMoment_zero_of_leftEigenvector`, `isRightSecondOrderSylvester_conj`, `isLeftSecondOrderSylvester_conj`, `realConjugateBlock_conj_diagonal` | `MIMOTangential.lean` |
| Sec. V Theorem 7, Eqs. (43a)–(45) | `mimo_sylvester_existsUnique_and_tangential` | `MIMOTangential.lean` |
| Sec. V Proposition 8, Eqs. (46)–(54) | `MatchesRightTangentialData`, `MatchesLeftTangentialData`, `matchesRightTangentialData_iff_output_eq_of_diagonalizable`, `matchesLeftTangentialData_iff_input_eq_of_diagonalizable`, `matchesRightTangentialData_reducedFamilyG`, `matchesLeftTangentialData_reducedFamilyH`, `twoSidedReduced_matches_mimo_tangential` | `MIMOTangential.lean` |
| Sec. V Proposition 9, Eqs. (55)–(56) | `mimo_twoSidedInterconnection_hasDerivAt` | `MIMOTangential.lean` |
| Sec. V Theorem 8, Eqs. (57)–(58) | `SecondOrderSystem.derivTransferFun`, `mimo_bitangential_hermite_twoSidedReducedG`, `mimo_bitangential_hermite_twoSidedReducedH`, `mimo_bitangential_hermite_star`, `exists_mimo_hermite_fin3_to_fin2_witness` | `MIMOTangential.lean` |
| Sec. VI Numerical Example (`n = 200`, Fig. 3) | `tridiagChainMatrix`, `massSpringDamperSystem`, `isAsymptoticallyStable_massSpringDamperSystem`, `benchmarkMSD200`, `isAsymptoticallyStable_benchmarkMSD200` | `MassSpringDamper.lean` |

## Upstream Dependencies

Imports `Mathlib` along with reusable upstream foundations from:
- `PaperLib.Analysis.ODE.Observability`
- `PaperLib.Optimization.Control.Controllability.Hautus`
- `PaperLib.LinearAlgebra.Matrix.Kronecker`
- `PaperLib.LinearAlgebra.Matrix.PencilPoleResidue.Basic`
- `PaperLib.LinearAlgebra.Matrix.QuadraticPencil`
- `PaperLib.LinearAlgebra.Submodule.EndomorphismOrder.InvariantFactors`
- `PaperLib.LinearAlgebra.JordanNormalForm.Basic`
- `PaperLib.LinearAlgebra.Matrix.BlockEigenvalue`
- `TauCeti.LinearAlgebra.Matrix.Rank`

## Formalization Notes

This section records mathematical clarifications, hypothesis refinements, counterexamples, and typographical discrepancies identified while formalizing *Time-Domain Moment Matching for Second-Order Systems [Extended Version]* (`arXiv:2305.01254v3`, `main_V05arXiv_ExtendedVersion.tex`) in `namespace Papers.arxiv_2305_01254`.

---

### 1. Section III — Moments, Stability, and Passivity

#### 1.1 Lemma 1: Repeated Subscripts and Index Order
- **Location**: `main_V05arXiv_ExtendedVersion.tex:391, 1672, 1678`.
- **Note**:
  - Line 391 prints $Q = \mathrm{diag}(s_{\nu+1}, s_{\nu+1}, \dots, s_{2\nu})$ instead of $\mathrm{diag}(s_{\nu+1}, s_{\nu+2}, \dots, s_{2\nu})$.
  - Line 1672 prints $\Upsilon^\top := [\Upsilon_1^\top, \Upsilon_1^\top, \dots, \Upsilon_\nu^\top]$ instead of $[\Upsilon_1^\top, \Upsilon_2^\top, \dots, \Upsilon_\nu^\top]$.
  - Line 1678 writes $s_{i+\nu}$ alongside $s_{\nu+i}$.
- **Formalization**: Formalized with uniform indexing in `existsUnique_leftSylvester_diagonal`, `row_leftSylvester_diagonal`, and `row_output_leftSylvester_diagonal` (`Moments.lean`).

#### 1.2 Lemma 2 and Theorem 1: Real vs. Complex Coefficient Domains
- **Location**: `main_V05arXiv_ExtendedVersion.tex:420–421, 445–446`.
- **Note**: Both statements type $S, L, Q, R$ over $\mathbb{R}$ while allowing complex interpolation points $s_\star, z_\star \in \mathbb{C} \setminus \Omega$ (complex conjugate pairs are realized over $\mathbb{R}$ via Remark 4, whereas single complex points require $\mathbb{C}$).
- **Formalization**: Formalized over $\mathbb{C}$ throughout in `QuadResolvent.lean` and `Moments.lean`, with real Sylvester solvers `existsUnique_rightSecondOrderSylvester_real` and `existsUnique_leftSecondOrderSylvester_real` alongside `realConjugateBlock_conj_diagonal` (`MIMOTangential.lean`).

#### 1.3 Proposition 4: Cross-Reference Numbering and Sharpness of Diagonal-Factor Hypotheses
- **Location**: `main_V05arXiv_ExtendedVersion.tex:548–602`.
- **Note**: The proof of Proposition 4 (line 592) cites "Proposition 4" when referring to the preceding unnumbered stability inequalities (19)–(20) at lines 548–559, whereas Proposition 4 itself is the diagonal-factor theorem at lines 562–582. Both the LMI conditions (19)–(20) and Proposition 4 are proved in `Stability.lean`; moreover, `erratum_prop5_part1_counterexample` and `erratum_prop5_part2_counterexample` document that neither the diagonal-factor restriction $F_2 = T^\top E_S T$ nor the transpose in $H_1 = R^\top Q^\top$ can be relaxed in general.

#### 1.4 Proposition 5 and Proposition 6: Proof Transpose Typo and Standing Full-Rank Hypothesis
- **Location**: `main_V05arXiv_ExtendedVersion.tex:473, 627, 632–647`.
- **Note**:
  - In the proof of Proposition 5 (line 627), the manuscript prints $B = C_1$ where Eq. (21) specifies $C_1 = B^\top$ (or $C_1 = B^*$ over $\mathbb{C}$).
  - Proposition 6 applies Galerkin congruence using the manuscript's standing full-rank assumption on $\Pi$ and $\Upsilon$ (line 473, reiterated in Remark 2 at line 646). Lean states this explicitly as `Function.Injective PiMat.mulVec` and `Function.Injective UpsMatᴴ.mulVec` in `isAsymptoticallyStable_and_passive_galerkinG` and `isAsymptoticallyStable_and_passive_galerkinH` (`Passivity.lean`), and `erratum_prop7_rank_drop_counterexample` / `erratum_prop7_part2_rank_drop_counterexample` confirm that rank drop destroys positive definiteness and stability.

---

### 2. Section IV — Two-Sided Moment Matching, Pole-Zero Placement, and First-Order Derivatives

#### 2.1 Proposition 7: Proof Typo
- **Location**: `main_V05arXiv_ExtendedVersion.tex:2154`.
- **Note**: Appendix D prints $-Q R_1 \Pi$ instead of $-Q R C_1 \Pi$. Proved with exact factors in `twoSidedInterconnection_rhs_eq` and `twoSidedInterconnection_hasDerivAt` (`TwoSided.lean`).

#### 2.2 Theorem 2: Non-Uniqueness in Parts 1–2 and Formula Typos
- **Location**: `main_V05arXiv_ExtendedVersion.tex:750–760, 2169, 2199`.
- **Note**:
  - Parts 1 and 2 (lines 750, 755, and Appendix E line 2199) claim that Eq. (26) gives the *unique* model in Eq. (17) (and Eq. (27) gives the *unique* model in Eq. (18)) matching the moments of $\bm{\Sigma}$ at $\sigma(S)$ and $\sigma(Q)$ simultaneously. Even for $\nu = 1$, the left matching constraint Eq. (16) leaves free degrees of freedom among $(F_2, F_1, G)$, yielding infinitely many matching models in Eq. (17).
  - Minor formula typos: Eq. (27) (lines 757–758) does not repeat $G = \Upsilon B$ (fixed by Eq. (18)), and Appendix E line 2169 prints $F_0 = \Pi^\dagger K$ missing the right factor $\Pi$ (should be $F_0 = \Pi^\dagger K \Pi$).
- **Counterexample (`TwoSided.lean`)**: `erratum_twoSided_nonUniqueness_counterexample` exhibits an asymptotically stable `Fin 2` system (`IsUnit sys.M`) and two distinct asymptotically stable reduced models `red₁ ≠ red₂` in `sys.reducedFamilyG S L PiMat` with identical $(S = 0, L = 1, Q = 1, R = 1)$ and invertible $\Upsilon \Pi$ that both match all moments at $\sigma(S) = \{0\}$ and $\sigma(Q) = \{1\}$ while having distinct transfer functions at $s = 2$ (`red₁.transferFun 2 ≠ red₂.transferFun 2`).
- **Formalization**: Existence, simultaneous two-sided moment matching, and coordinate equivalence between Eqs. (26) and (27) are proved in `twoSidedReduced_matches_siso`, `twoSidedReduced_matches_mimo_diagonal`, and `twoSidedReducedG_isCoordinateEquivalent_twoSidedReducedH` (`TwoSided.lean`).

#### 2.3 Theorem 3 and Remark 3: Setup/Proof Typos and Pole-Set Equality when $m_{\mathbf{P}} = \nu$
- **Location**: `main_V05arXiv_ExtendedVersion.tex:783, 800–806, 2261`.
- **Note**:
  - Line 783 prints $C_{\mathbf{P}0}^\top, C_{\mathbf{P}1}^\top \in \ker(\Pi)$ instead of $\ker(\Pi^\top)$ (immediately after writing $C_{\mathbf{P}0}\Pi = C_{\mathbf{P}1}\Pi = 0$); Appendix F line 2261 omits the eigenvector on $F_2^{-1}\rho(\lambda)$ and assumes $F_2^{-1}$ unnecessarily (`matrixSpectrum_subset_poleSet_reducedFamilyG` proves $\sigma(Q_{\mathbf{P}}) \subseteq \widehat{\Omega}$ without `IsUnit F₂`).
  - Remark 3 (lines 800–806) states that if $m_{\mathbf{P}} = \nu$ and $\Upsilon_{\mathbf{P}} \Pi$ is invertible, then $\widehat{\Omega} = \sigma(Q_{\mathbf{P}})$ if and only if $F_2 = (\Upsilon_{\mathbf{P}}\Pi)^{-1}\Upsilon_{\mathbf{P}} M \Pi$, $F_1 = (\Upsilon_{\mathbf{P}}\Pi)^{-1}\Upsilon_{\mathbf{P}} D \Pi$, $G = (\Upsilon_{\mathbf{P}}\Pi)^{-1}\Upsilon_{\mathbf{P}} B$. Because a regular $\nu$-dimensional quadratic pencil has $2\nu$ poles (counted with multiplicity) while $\sigma(Q_{\mathbf{P}})$ has at most $\nu$ eigenvalues, the formula guarantees $\sigma(Q_{\mathbf{P}}) \subseteq \widehat{\Omega}$ rather than equality in general.
- **Counterexample (`ZeroPlacement.lean`)**: `remark3_poleSet_strict_superset_counterexample` exhibits a `Fin 2 → Fin 1` system with $m_{\mathbf{P}} = \nu = 1$, invertible $\Upsilon_{\mathbf{P}} \Pi$, and $(F_2, F_1, G)$ given by Remark 3, where $\sigma(Q_{\mathbf{P}}) = \{-3\} \subseteq \widehat{\Omega}$ while $-5/7 \in \widehat{\Omega} \setminus \sigma(Q_{\mathbf{P}})$.

#### 2.4 Theorem 4 and Corollary 1: Standing Zero-Moment Hypothesis and Notation Typos
- **Location**: `main_V05arXiv_ExtendedVersion.tex:837, 855, 860, 2322–2331`.
- **Note**:
  - Theorem 4 relies on the standing assumption $\Upsilon_{\mathbf{Z}} B = 0$ stated immediately before the theorem (line 855, from $W(z_i) = 0$) and invoked in Appendix G (line 2334). Lean makes `UpsZ * sys.B = 0` explicit in `matrixSpectrum_subset_zeroSet_reducedFamilyG` and `poleZeroPlacement_reducedFamilyG` (`ZeroPlacement.lean`) and derives it from vanishing moments in `upsZ_mul_B_eq_zero_of_zero_moments` and `upsZ_mul_B_eq_zero_of_diagonal_zero_transferFun`.
  - Notation typos: Eq. (31) (line 837) prints $-F$ instead of $-B$; line 860 prints $\mathrm{rank}(\Upsilon_{\mathbf{Z}}\Pi) = \ell$ instead of $m_{\mathbf{Z}}$; Appendix G lines 2322–2331 print $-z w^\top(\Upsilon_{\mathbf{Z}}\Pi F_1 + R C_1 \Pi)$ (sign $+$), $W^\top$ ($w^\top$), and $F S^2$ ($F_2 S^2$).

#### 2.5 Theorem 5: Controllability Hypothesis and Dropped Resolvents in Appendix H
- **Location**: `main_V05arXiv_ExtendedVersion.tex:1028–1033, 2379, 2433–2462`.
- **Note**:
  - Line 2379 prints $+2\Upsilon D x$ instead of $+\Upsilon D x$ (corrected at line 2382).
  - Lines 2433–2450 drop the matrix resolvent factors $(sI - S)^{-1}$ on $-L^\top C$ and $BL$ when expanding $(sI - S)^{-1}\Upsilon \mathscr{F}^{-1}$ and $\mathscr{F}^{-1}\Pi(sI - S)^{-1}$ (propagated to lines 2457–2462). Retaining these factors shows that the steady-state cascade response equals $(sI - S)^{-1} D_{ss} - (sI - S)^{-1}(L^\top C \Pi_z)(sI - S)^{-1}$ (with $D_{ss} := (S\Upsilon M + \Upsilon D)\Pi_z + \Upsilon M \Pi_z S$), differing from $(sI - S)^{-1} X (sI - S)^{-1}$ ($X := 2\Upsilon M \Pi S + \Upsilon D \Pi$) by the Sylvester commutator $D_{ss}(sI - S)^{-1} - (sI - S)^{-1} D_{ss}$.
  - Theorem 5 assumes only $(L, S, \omega(0))$ minimal (so $(L, S)$ is observable), omitting $(S, L^\top)$ controllability. When $S$ has a Jordan block and $(S, L^\top)$ is not controllable, $X$ and the printed Laplace term $(sI - S)^{-1} X (sI - S)^{-1}\omega_0$ do not uniquely determine $-(C\Pi_z)$ or higher derivative moments $W''(0)$.
- **Counterexample (`FirstOrderDeriv.lean`)**: `erratum_thm4_jordan_counterexample` constructs two Hurwitz-stable `Fin 1` systems sharing $S = \begin{bmatrix} 0 & 1 \\ 0 & 0 \end{bmatrix}$, observable $L = [1, 0]$, uncontrollable $L^\top = [1, 0]^\top$, identical $X = \begin{bmatrix} -2 & 2 \\ 0 & 0 \end{bmatrix}$, and identical printed Laplace expressions $(sI - S)^{-1} X (sI - S)^{-1}\omega_0$ for all $s \ne 0$, yet unequal second derivatives (`derivComplexMoment sysA 1 0 = -6 ≠ -10 = derivComplexMoment sysB 1 0`).
- **Formalization**: Exact resolvent factorization (`laplace_cascade_exact_factorization`), direct Sylvester characterization under $(S, L)$ observability (`derivComplexMomentsEqAtSpectrum_iff_cp_piZ_eq`), and steady-state recovery from $X$ alone under both $(S, L)$ observable and $(S, L^\top)$ controllable (`cascade_steadyState_recovery`) are proved in `FirstOrderDeriv.lean`.

#### 2.6 Theorem 6: Omitted Pole Disjointness and Appendix I Misprints
- **Location**: `main_V05arXiv_ExtendedVersion.tex:1036–1061, 2473–2490`.
- **Note**:
  - Line 1037 omits the pole-disjointness guards $\sigma(S) \cap \Omega = \emptyset$ and $\sigma(S) \cap \widehat{\Omega}_G = \emptyset$. Even when $\sigma(S) \cap \Omega = \emptyset$ and $\Upsilon \Pi$ is invertible, $\sigma(S)$ can intersect $\widehat{\Omega}_G$, breaking derivative matching.
  - Appendix I lines 2473–2490 print $F_0 = \Pi^\dagger K$ (missing right $\Pi$), write $B$ in place of $G = \Pi^\dagger B$, state unprojected resolvent equalities (75)–(76) without tangential multipliers, cite Eq. (14) instead of Eq. (41), and flip the sign on $-L^\top C \Pi$ to $+L^\top C \Pi$ (line 2487).
- **Counterexample (`FirstOrderDerivMatching.lean`)**: `erratum_thm5_pole_overlap_counterexample` constructs an asymptotically stable `Fin 2 → Fin 1` system with `IsUnit sys.M`, $C_v = 0$, observable $(S, L)$, controllable $(S, L^\top)$, $\sigma(S) \cap \Omega = \emptyset$, and nonsingular $\Upsilon \Pi = [3/4]$, for which $0 \in \sigma(S) \cap \widehat{\Omega}_G$ and `derivComplexMoment redG 0 0 = 0 ≠ 3/4 = derivComplexMoment sys 0 0`.
- **Formalization**: Proved under `Disjoint (matrixSpectrum S) sys.poleSet` and `Disjoint (matrixSpectrum S) redG.poleSet` (deriving observability and controllability automatically from `IsUnit (UpsMat * PiMat)`) in `twoSidedReduced_matches_W_and_deriv_siso` and `twoSidedReduced_matches_W_and_deriv_mimo_diagonal` (`FirstOrderDerivMatching.lean`).

---

### 3. Section V — MIMO Second-Order Tangential Extension

#### 3.1 Theorem 7 and Proposition 8: Nonsingular $M$ Relaxation and Standing Diagonalizability
- **Location**: `main_V05arXiv_ExtendedVersion.tex:1104, 1150, 1223–1266`.
- **Note**:
  - Theorem 7 (line 1150) assumes $M$ is nonsingular; `mimo_sylvester_existsUnique_and_tangential` (`MIMOTangential.lean`, via `QuadResolvent.lean`) establishes unique solvability of Eqs. (43a)–(43b) and the tangential moment formulas Eqs. (44)–(45) without requiring `IsUnit M`.
  - Proposition 8 (lines 1223–1266) states equivalence between matching the zeroth-order tangential moments encoded by $(S, L)$ / $(Q, R)$ and Eqs. (47)–(50) under the section's standing disjointness ($\sigma(S) \cap \Omega = \emptyset$, $\sigma(Q) \cap \Omega = \emptyset$) and diagonalizability of $S, Q$ from Lemma 3 (line 1104). Lean makes these explicit in `matchesRightTangentialData_iff_output_eq_of_diagonalizable` and `matchesLeftTangentialData_iff_input_eq_of_diagonalizable`, while proving the sufficiency direction unconditionally for arbitrary $S$ and $Q$ (`matchesRightTangentialData_of_output_eq`, `matchesLeftTangentialData_of_input_eq`).
