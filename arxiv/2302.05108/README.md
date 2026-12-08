# Multiphase Solutions and Their Reductions for a Nonlocal Nonlinear Schrödinger Equation with Focusing Nonlinearity

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yoshimasa Matsuno, *"Multiphase solutions and their reductions for a nonlocal nonlinear Schr\"odinger equation with focusing nonlinearity"*, [`arXiv:2302.05108v2`](https://arxiv.org/abs/2302.05108) (published in *Stud. Appl. Math.* **151** (2023), 883–922; compiled source `preprintR.tex`).

## Source & Attribution

- **Title**: *Multiphase solutions and their reductions for a nonlocal nonlinear Schr\"odinger equation with focusing nonlinearity*
- **Author(s)**: Yoshimasa Matsuno
- **Copyright**: Copyright © 2023 Yoshimasa Matsuno (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05108 (`arXiv:2302.05108v2`); Stud. Appl. Math. 151(2023) 883-922
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations are placed inside `namespace Papers.arxiv_2302_05108` and re-exported by [`Papers/arxiv_2302_05108/`](Papers/arxiv_2302_05108/).
- **Canonical shared carriers**: Built on `Mathlib` matrices, polynomials, complex analysis, `HasDerivAt`/`deriv`, Bochner integrals, and `CompactlySupportedContinuousMap ℝ ℝ`, together with `PaperLib` Cauchy determinant identities (`PaperLib.LinearAlgebra.Determinant.{Condensation,Cauchy,CauchyInverse}`) and the Cauchy principal-value Hilbert transform (`PaperLib.Analysis.Complex.HilbertTransform.Basic`).
- **Source discrepancies**: Fourteen localized typographical discrepancies in `preprintR.tex` (`arXiv:2302.05108v2`) are explicitly refuted by standard-Lean-axioms counterexample theorems in `ErrataCounterexamples.lean` and `PoleHilbertBridge.lean`; their corrected statements and all downstream results are proved in full. See [Formalization Notes](#formalization-notes).
- **Figures and concluding remarks**: Figures 1–6 in `preprintR.tex` are numerical plots illustrating modulus profiles (`|u|`) of `(3.10b)`, `(3.11b)`, `(3.12b)`, `(3.14b)`, `(4.15a)`, `(4.16a)`, `(4.7)`, and `(4.13)`; Section 5 (*Concluding remarks*) states prose research directions rather than numbered theorems.

## Module Inventory & Source Correspondence

| Module | Source Coverage | Key Lean Declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2302_05108/`](Papers/arxiv_2302_05108/) | Root export | Public import of all 23 leaf modules |
| [`DeterminantIdentities.lean`](Papers/arxiv_2302_05108/DeterminantIdentities.lean) | Sec. 1.4 (`(1.8)`–`(1.10)`), App. B (`(B.1)`–`(B.5)`) | `hirotaDt_def`, `hirotaDx_def`, `hirotaDxx_def`, `borderedMatrix`, `doubleBorderedMatrix_def`, `hasDerivAt_det`, `det_borderedMatrix`, `det_doubleBorderedMatrix_mul_det` |
| [`Integrability.lean`](Papers/arxiv_2302_05108/Integrability.lean) | Sec. 1.1–1.2 (`(1.1a)`, `(1.2)`, `(1.3)`–`(1.6)`), App. A (`(A.1)`–`(A.30)`) | `hilbertTransform`, `hardyProjPlus`, `fnnlsResidual`, `IsFnnlsSolution`, `compatibility_fnnls_of_linearSystem`, `compatibility_conj_fnnls_of_linearSystem`, `conservedIntegral_zero_eq_A16`–`A18`, `linLaxL_eq_glLaxL`, `linLaxB_eq_glLaxB`, `conservedIntegral_eq_pow_glLaxL` |
| [`TauFunctions.lean`](Papers/arxiv_2302_05108/TauFunctions.lean) | Sec. 2 (`(2.1)`–`(2.4)`), Lemma 2.1 first derivatives (`(2.8a)`–`(2.8b)`) | `NPhaseParams`, `IsAdmissibleNPhaseParams`, `matrixF`, `matrixG`, `tauF`, `tauG`, `nPhaseSol`, `hasDerivAt_tauF_x`, `hasDerivAt_tauF_t` |
| [`ConjugateDeterminants.lean`](Papers/arxiv_2302_05108/ConjugateDeterminants.lean) | Lemma 2.2 (`(2.10)`–`(2.12)`), App. C (`(C.1)`–`(C.6)`) | `conjMatrixF_def`, `conjMatrixG_def`, `det_conjMatrixF_eq`, `det_conjMatrixG_eq` |
| [`TauIdentities.lean`](Papers/arxiv_2302_05108/TauIdentities.lean) | Lemma 2.1 (`(2.8c)`, `(2.9a)`–`(2.9c)`), App. B | `hasDerivAt_det_borderedMatrix_F_x`, `hasDerivAt_tauF_xx`, `hasDerivAt_det_borderedMatrix_F_t`, `hasDerivAt_det_matrixG_x`, `hasDerivAt_det_matrixG_t`, `hasDerivAt_det_matrixG_xx` |
| [`Multiphase.lean`](Papers/arxiv_2302_05108/Multiphase.lean) | Prop. 2.1 (`(2.6)`–`(2.7)`), Sec. 2.2 (`(2.13)`–`(2.16)`) | `prop2_1_bilinear_eq1`, `prop2_1_bilinear_eq2`, `hirota_tauG_tauF_eq_zero`, `hirota_star_tauF_tauF_eq` |
| [`MultiphaseSpectral.lean`](Papers/arxiv_2302_05108/MultiphaseSpectral.lean) | Sec. 2.3, Prop. 2.2 (`(2.17)`–`(2.22)`) | `tauFComplex`, `tauFComplex_ne_zero_of_im_nonneg`, `tauF_ne_zero` |
| [`MultiphaseDubrovin.lean`](Papers/arxiv_2302_05108/MultiphaseDubrovin.lean) | Remark 2.1 (`(2.5)`), Prop. 2.3 (`(2.23)`–`(2.31)`) | `nPhaseSol_normSq_eq`, `dubrovinAuxPhi`, `IsDubrovinRoots`, `exists_isDubrovinRoots`, `prop2_3_algebraic_eq`, `prop2_3_normSq_eq`, `prop2_3_pde_eq` |
| [`MultiphaseRepresentations.lean`](Papers/arxiv_2302_05108/MultiphaseRepresentations.lean) | Prop. 2.4 (`(2.32)`–`(2.35)`), App. D (`(D.1)`–`(D.19)`) | `nPhaseEigenPhi`, `nPhaseEigenPsiPlus`, `prop2_4_eq_2_33`, `prop2_4_eq_2_34`, `prop2_4_eq_2_35_of_hilbert`, `nPhaseSol_solves_fNNLS_of_hilbert` |
| [`MultiphaseTheorem.lean`](Papers/arxiv_2302_05108/MultiphaseTheorem.lean) | Sec. 1.1 (`(1.1b)`), Theorem 2.1, unconditional Prop. 2.4 (`(2.35)`) | `matsunoHilbertPV`, `HasMatsunoHilbertPVAt`, `matsunoHilbertPV_normSq_deriv_eq`, `nPhaseSol_solves_fNNLS`, `prop2_4_eq_2_35`, `prop2_4_eigenvalue_system`, `matsunoHilbertPV_eq_hilbertTransform_of_integrable` |
| [`HilbertTransform.lean`](Papers/arxiv_2302_05108/HilbertTransform.lean) | Sec. 1.1 (`(1.1c)`, periodic `(1.1b)`=`(1.1c)`), Remark 2.1 | `periodicHilbertPV`, `periodicHilbertPVCentered`, `sin_sum_dirichlet_identity`, `matsunoHilbertPV_eq_periodicHilbertPV_of_trigPoly`, `periodicHilbertPV_normSq_deriv_periodicPoleAnsatz`, `nPhaseSol_periodic_of_commensurable` |
| [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean) | Sec. 3.1 (`(3.1)`–`(3.5)`), Remark 3.1 (`(3.6)`–`(3.9)`), Sec. 3.2 (`(3.10)`–`(3.15)`), Remark 2.2 | `WaveParams`, `IsAdmissibleWaveParams`, `IsAdmissibleDefocusingWaveParams`, `onePhaseSol_eq`, `onePhaseSol_normSq_eq`, `onePhaseTauF_eq_zero_iff`, `defocOnePhaseSol_eq`, `defocOnePhaseSol_normSq_eq`, `twoPhaseTauF_eq`, `twoPhaseTauG_eq`, `twoPhaseRecurrenceTime_def`, `nPhaseSol_twoPhase_recurrence`, `defocNPhaseSol_twoPhase_recurrence` |
| [`PoleReduction.lean`](Papers/arxiv_2302_05108/PoleReduction.lean) | Sec. 4.1 (`(4.1)`), Remark 2.2, `(4.2)` kernel identities | `EqualWavenumberParams`, `IsAdmissibleEqualWavenumberParams`, `equalWavenumber_tauFComplex_eq_eval_poly`, `equalWavenumber_exists_lowerHalfPlane_roots`, `cotKernel`, `cotKernelDeriv`, `periodicPoleAnsatz`, `normSq_periodicPoleAnsatz_eq` |
| [`PoleDynamics.lean`](Papers/arxiv_2302_05108/PoleDynamics.lean) | Prop. 4.1 (`(4.2)`–`(4.5)`), Remark 4.1 (`(4.6)`) | `prop4_1_pole_dynamics`, `remark4_1_trig_calogero_moser`, `remark4_1_constraint_preserved` |
| [`Solitons.lean`](Papers/arxiv_2302_05108/Solitons.lean) | Sec. 4.2, Prop. 4.2 (`(4.7a)`–`(4.7d)`) long-wave limit | `SolitonParams`, `IsAdmissibleSolitonParams`, `nSolitonSol`, `solitonTauF_ne_zero_of_im_nonneg`, `tendsto_longWave_nPhaseSol` |
| [`SolitonBilinear.lean`](Papers/arxiv_2302_05108/SolitonBilinear.lean) | Prop. 4.2 (`(4.8a)`–`(4.8b)`), Remark 4.2 (`(4.9)`–`(4.12)`), Remark 4.3 (`(4.13)`–`(4.14)`) | `soliton_hirota_bilinear_eq1`, `soliton_hirota_bilinear_eq2`, `rationalPoleAnsatz`, `remark4_2_rational_pole_dynamics`, `remark4_2_rational_calogero_moser`, `DefocSolitonParams`, `IsAdmissibleDefocSolitonParams`, `defocNSolitonSol` |
| [`SolitonAsymptotics.lean`](Papers/arxiv_2302_05108/SolitonAsymptotics.lean) | Sec. 4.3 (`(4.15)`–`(4.18)`), Remark 4.4 (`(4.19)`–`(4.21)`) | `oneSolitonSol_eq`, `defocOneSolitonSol_eq`, `galileanTransform`, `fnnlsResidual_galileanTransform_eq_zero`, `defocNSolitonSol_uniform_asymptotic`, `nSolitonSol_stationary_asymptotic`, `nSolitonSol_moving_delta_asymptotic`, `nSolitonSol_global_delta_asymptotic`, `sineHilbert_asymptotic_distribution` |
| [`SolitonSpectral.lean`](Papers/arxiv_2302_05108/SolitonSpectral.lean) | Prop. 4.3 (`(4.22)`–`(4.24)`), Prop. 4.4 (`(4.25)`–`(4.28)`) | `IsSolitonDubrovinRoots`, `exists_isSolitonDubrovinRoots`, `prop4_3_normSq_eq`, `prop4_3_algebraic_eq`, `prop4_3_pde_eq`, `nSolitonEigenPhi`, `nSolitonEigenPsiPlus`, `prop4_4_eq_4_26`, `prop4_4_eq_4_27` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) | Non-vacuity witnesses and 14 source discrepancy disproofs | `exists_admissibleWaveParams_one`, `oneSoliton_isFnnlsSolution`, `erratum_3_4a_neg_sign` through `erratum_A27_second_deriv` |
| [`ReductionHilbertBridge.lean`](Papers/arxiv_2302_05108/ReductionHilbertBridge.lean) | General analytic PV-Hilbert equivalence & UHP decay | `integrableOn_div_sub_of_decay`, `matsunoHilbertPV_eq_hilbertTransform_of_differentiableAt_of_integrableOn`, `matsunoHilbertPV_eq_I_mul_of_decay_upperHalfPlane` |
| [`SolitonHilbertBridge.lean`](Papers/arxiv_2302_05108/SolitonHilbertBridge.lean) | Unconditional Prop. 4.2 and Prop. 4.4 (`(1.1b)` & canonical PV) | `nSolitonSol_solves_fNNLS`, `nSolitonSol_solves_fNNLS_hilbertTransform`, `prop4_4_eq_4_28`, `prop4_4_eq_4_28_hilbertTransform`, `prop4_4_eigenvalue_system`, `prop4_4_eigenvalue_system_hilbertTransform` |
| [`SolitonEigenBridge.lean`](Papers/arxiv_2302_05108/SolitonEigenBridge.lean) | Unconditional Remark 4.5 (`v_1 = 0`, `\lambda_1 = 0`, `\phi_1`, `P_+(u^*\phi_1)`) | `nSolitonEigenPhi_zero_eq`, `remark4_5_phi1_eq_iff_bilinear`, `remark4_5_eigenPhi_zero_solves_matsuno`, `remark4_5_eigenPhi_zero_solves_hilbertTransform` |
| [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean) | Unconditional Prop. 4.1 (`(1.1b)` & `(1.1c)`) and Remark 4.2, plus non-vacuity | `prop4_1_pole_dynamics_matsunoHilbertPV`, `prop4_1_pole_dynamics_periodicHilbertPV`, `remark4_2_rational_pole_dynamics_matsunoHilbertPV`, `remark4_2_rational_pole_dynamics_hilbertTransform`, `prop4_1_pole_dynamics_nonvacuous`, `erratum_4_3_ode_kernel_typo_matsuno`, `erratum_4_4_residue_ode_typo_matsuno`, `remark4_2_rational_pole_dynamics_nonvacuous` |

## Formalization Notes

All 14 localized typographical discrepancies identified in `preprintR.tex` (`arXiv:2302.05108v2`) are repairable (signs, indices, or missing factors) and are formally disproved and repaired under standard Lean axioms in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) and [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean). Full details, source line citations, counterexample theorems, and repaired downstream declarations are documented in [Formalization Notes](#formalization-notes).

All notes below concern compiled expressions in `preprintR.tex` (`arXiv:2302.05108v2`: Yoshimasa Matsuno, *"Multiphase solutions and their reductions for a nonlocal nonlinear Schr\"odinger equation with focusing nonlinearity"*, Stud. Appl. Math. 151 (2023) 883–922). Each item is a localized typographical discrepancy (sign, index, or missing factor) for which the literal printed identity fails under the paper's standing hypotheses, while the sharp intended formula and all downstream theorems hold unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 3 Discrepancies

1. **`(3.4a)` (`preprintR.tex:419`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `|g_0|^2 = \frac{1 - e^{-2 k_1 \rho}}{k_1} \prod_{j=2}^N \frac{v_j + k_j}{v_j - k_j}`.
   - **Discrepancy & repair**: Since $q_1 = (v_1 - k_1)/2$ and $v_1 = -k_1$ (from $p_1 = 0$), we have $-2 q_1 \rho = 2 k_1 \rho$ and $\frac{1}{q_1}(1 - e^{-2 q_1 \rho}) = \frac{e^{2 k_1 \rho} - 1}{k_1} > 0$, whereas $\frac{1 - e^{-2 k_1 \rho}}{k_1}$ uses the opposite sign in the exponent.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_3_4a_neg_sign` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `N = 1`, `k_1 = 1, v_1 = -1, \rho = 1`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.g0NormSq_toNPhaseParams` and `Papers.arxiv_2302_05108.twoPhaseG0NormSq_eq` in [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean).

2. **`(3.10a)` (`preprintR.tex:447`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `u = \frac{g_0}{e^{-{\rm i} k_1 \xi_i + k_1 \rho} + 1}` (also prints `\xi_i` instead of `\xi_1`).
   - **Discrepancy & repair**: Because $\zeta_1 = e^{-{\rm i} k_1 \xi_1 + k_1 \rho} / k_1$ in `(3.4b)` and $|F| = \zeta_1 + 1 / k_1$ for $N = 1$, $u = g_0 / (\zeta_1 + 1 / k_1) = \frac{k_1 g_0}{e^{-{\rm i} k_1 \xi_1 + k_1 \rho} + 1}$, omitting the numerator factor $k_1$ in `(3.10a)`.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_3_10a_missing_k1` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `N = 1`, `k_1 = 2, v_1 = -2, \rho = 1`).
   - **Repaired declaration**: `Papers.arxiv_2302_05108.onePhaseSol_eq` in [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean).

3. **`(3.11c)` (`preprintR.tex:458`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `|g_0|^2 = \frac{v_1 - k_1}{v_2 - k_2}` for the defocusing 1-phase solution.
   - **Discrepancy & repair**: By `(3.8a)` with $N = 1$, $|g_0|^2 = \frac{v_1 - k_1}{v_1 + k_1}$ (`v_2 - k_2` is an index/sign typo for `v_1 + k_1`).
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_3_11c_index_typo` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `k = [1/2, 1/4], v = [-1, -3/2]`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.defocG0NormSq_def` and `Papers.arxiv_2302_05108.defocOnePhaseSol_normSq_eq` in [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean).

4. **`(3.11d)` (`preprintR.tex:459`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `e^{\tilde\psi_1} = \frac{v_1 + k_1}{v_1 - k_1} \tilde\phi_1`.
   - **Discrepancy & repair**: By `(3.8c)`, the right-hand factor is $e^{\tilde\phi_1}$ rather than $\tilde\phi_1$.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_3_11d_missing_exp` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `k_1 = 1/2, v_1 = -1`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.exp_defocPsiParam` and `Papers.arxiv_2302_05108.defocOnePhaseSol_normSq_eq` in [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean).

5. **`(3.13b)` (`preprintR.tex:480`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `|G| = \zeta_2 + \frac{1}{k_2} \frac{v_1 - v_2 + k_1 - k_2}{v_2 - v_1 + k_1 + k_2}`.
   - **Discrepancy & repair**: Expanding the $2 \times 2$ determinant from `(3.3a)`–`(3.3b)` gives $\frac{2}{v_2 - v_1 + k_2 + k_1} - \frac{2}{v_1 - v_2 + k_1 + k_2}$, whose numerator is `v_2 - v_1 + k_1 - k_2` rather than `v_1 - v_2 + k_1 - k_2`.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_3_13b_numerator_sign` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `k = [1, 2], v = [-1, 3]`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.twoPhaseMatrixG_det_eq` and `Papers.arxiv_2302_05108.twoPhaseTauG_eq` in [`Examples.lean`](Papers/arxiv_2302_05108/Examples.lean).

### 2. Section 4 Discrepancies

6. **`(4.3)` (`preprintR.tex:568`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `\dot x_j = \frac{2\beta}{c_j} + \frac{2{\rm i}}{c_j} \sum_{k \ne j} c_k \Phi'(x_j - x_k)`.
   - **Discrepancy & repair**: Balancing the second-order pole $\Phi'(x - x_j)$ in `(1.1a)` yields $\Phi(x_j - x_k)$ rather than $\Phi'(x_j - x_k)$ inside the interaction sum.
   - **Disproof theorems**: `Papers.arxiv_2302_05108.erratum_4_3_ode_kernel_typo` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) and `Papers.arxiv_2302_05108.erratum_4_3_ode_kernel_typo_matsuno` (for `matsunoHilbertPV`) in [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean), on an explicit 2-pole periodic solution (`k = 1`, `β = -2/15`, `c_j = 1`, `x_0 = -i\log 2 - \frac{4}{15}t`, `x_1 = \pi - i\log 2 - \frac{4}{15}t`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.prop4_1_pole_dynamics` in [`PoleDynamics.lean`](Papers/arxiv_2302_05108/PoleDynamics.lean) and `Papers.arxiv_2302_05108.prop4_1_pole_dynamics_matsunoHilbertPV`, `prop4_1_pole_dynamics_periodicHilbertPVCentered`, `prop4_1_pole_dynamics_periodicHilbertPV` in [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean).

7. **`(4.4)` (`preprintR.tex:569`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `\dot c_j = -2{\rm i} \sum_{k \ne j} c_k^* \Phi'(x_j - x_k)`.
   - **Discrepancy & repair**: Balancing the first-order pole $\Phi(x - x_j)$ (and compatibility with `(4.6)` and Remark 4.1 constraint preservation) requires $(c_j - c_k) \Phi'(x_j - x_k)$ in place of $c_k^* \Phi'(x_j - x_k)$.
   - **Disproof theorems**: `Papers.arxiv_2302_05108.erratum_4_4_residue_ode_typo` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) and `Papers.arxiv_2302_05108.erratum_4_4_residue_ode_typo_matsuno` in [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean) on the same 2-pole periodic solution.
   - **Repaired declarations**: `Papers.arxiv_2302_05108.prop4_1_pole_dynamics`, `remark4_1_trig_calogero_moser`, and `remark4_1_constraint_preserved` in [`PoleDynamics.lean`](Papers/arxiv_2302_05108/PoleDynamics.lean), plus the unconditional Hilbert bridges in [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean).

8. **`(4.11)` (`preprintR.tex:624`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `1 + {\rm i} c_j \sum_{j=1}^N \frac{c_k^*}{x_j - x_k^*} = 0`.
   - **Discrepancy & repair**: The summation index should be `k = 1` (`\sum_{k=1}^N`), matching the $k \to 0$ limit of `(4.5)`.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_4_11_sum_index` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `N = 2`, `c = [3, -2]`, `x_pole = [-i \cdot 9/26, -i \cdot 2/13]`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.remark4_2_rational_pole_dynamics` in [`SolitonBilinear.lean`](Papers/arxiv_2302_05108/SolitonBilinear.lean) and `remark4_2_rational_pole_dynamics_matsunoHilbertPV`, `remark4_2_rational_pole_dynamics_hilbertTransform` in [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean).

9. **`(4.16a)` (`preprintR.tex:649`, `arXiv:2302.05108v2`)**
   - **Printed formula**: `u = \frac{e^{{\rm i}\chi}}{x - v_1 t - x_{10} + {\rm i}/a_1}` for the defocusing 1-soliton solution.
   - **Discrepancy & repair**: Evaluating `(4.13a)`–`(4.13c)` at $N = 1$ retains the numerator factor `x - v_1 t - x_{10} + {\rm i}(1/a_1 + 2/v_1)`, which is needed for `(4.16b)` ($|u| \to 1$ as $|x| \to \infty$) to hold.
   - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_4_16a_missing_numerator` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample witness `v_1 = -1/2, a_1 = 3/8, x = t = x_{10} = \chi = 0`).
   - **Repaired declarations**: `Papers.arxiv_2302_05108.defocOneSolitonSol_eq` and `Papers.arxiv_2302_05108.defocOneSolitonSol_normSq_eq` in [`SolitonAsymptotics.lean`](Papers/arxiv_2302_05108/SolitonAsymptotics.lean).

10. **Section 4.3.1 Galilean transformation (`preprintR.tex:664`, `arXiv:2302.05108v2`)**
    - **Printed formula**: `u(x, t) \mapsto e^{{\rm i} v x - {\rm i} v^2 t} u(x - 2 v t, t)`.
    - **Discrepancy & repair**: Because `(1.1a)` is ${\rm i} u_t = u_{xx} - {\rm i} u (1 - {\rm i} H)(|u|^2)_x$ (with $+u_{xx}$, i.e. $u_t + {\rm i} u_{xx} + \dots = 0$), the Galilean boost preserving solutions is `u(x, t) \mapsto e^{{\rm i} v x + {\rm i} v^2 t} u(x + 2 v t, t)`.
    - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_galilean_sign` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean) (counterexample using the canonical `hilbertTransform`, `v = 1`, and the focusing 1-soliton `oneSoliton_isFnnlsSolution`).
    - **Repaired declarations**: `Papers.arxiv_2302_05108.galileanTransform` and `Papers.arxiv_2302_05108.fnnlsResidual_galileanTransform_eq_zero` in [`SolitonAsymptotics.lean`](Papers/arxiv_2302_05108/SolitonAsymptotics.lean).

### 3. Appendix A Discrepancies

11. **`(A.3)` (`preprintR.tex:839`, `arXiv:2302.05108v2`)**
    - **Printed formula**: `... + (1 - {\rm i} H)(|u|^2)_x \psi^+ + 2 \sigma (1 + {\rm i} H)(|u|^2)_x \psi^- - u^*({\rm i}\phi_{xx} + \dots) - u_t^* \phi = 0`.
    - **Discrepancy & repair**: Eliminating $\psi_t^+$ and $-\sigma \psi_t^-$ via `(1.6)` produces $+\sigma(1 + {\rm i} H)(|u|^2)_x \psi^-$ without the leading factor `2`.
    - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_A3_two_sigma` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean).
    - **Repaired declarations**: `Papers.arxiv_2302_05108.compatibility_conj_fnnls_jet` and `Papers.arxiv_2302_05108.compatibility_conj_fnnls_of_linearSystem` in [`Integrability.lean`](Papers/arxiv_2302_05108/Integrability.lean).

12. **`(A.4)` (`preprintR.tex:841`, `arXiv:2302.05108v2`)**
    - **Printed formula**: `... + (1 - {\rm i} H)(|u|^2)_x \psi^+ + \sigma (1 - {\rm i} H)(|u|^2)_x \psi^- - \dots`.
    - **Discrepancy & repair**: The $\psi^-$ potential term carries `(1 + {\rm i} H)(|u|^2)_x` from `(1.6)` with the lower sign, so that subtracting $u^* (1 - {\rm i} H)(|u|^2)_x \psi^+ = u^* (1 - {\rm i} H)(|u|^2)_x (\sigma \psi^- + u^* \phi)$ cancels to $-u^* (1 + {\rm i} H)(|u|^2)_x \phi$.
    - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_A4_hardy_sign` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean).
    - **Repaired declarations**: `Papers.arxiv_2302_05108.compatibility_conj_fnnls_jet` and `Papers.arxiv_2302_05108.compatibility_conj_fnnls_of_linearSystem` in [`Integrability.lean`](Papers/arxiv_2302_05108/Integrability.lean).

13. **`(A.26)` (`preprintR.tex:900`, `arXiv:2302.05108v2`)**
    - **Printed formula**: `(T_u T_{u^*})^2 \phi = u P_+\{u^* u P_+(u^* u \phi)\}`.
    - **Discrepancy & repair**: Iterating $T_u T_{u^*} \phi = u P_+(u^* \phi)$ gives `u P_+\{u^* u P_+(u^* \phi)\}`, without the extra factor `u` inside the innermost `P_+`.
    - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_A26_toeplitz_square` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean).
    - **Repaired declaration**: `Papers.arxiv_2302_05108.toeplitzOp_mul_conj_sq_eq` in [`Integrability.lean`](Papers/arxiv_2302_05108/Integrability.lean).

14. **`(A.27)` (`preprintR.tex:902`, `arXiv:2302.05108v2`)**
    - **Printed formula**: `\phi_{xx} = {\rm i} u_x P_+(u^* \phi) + {\rm i} u P_+(u_x^* \phi) - u P_+\{u^* u P_+(u^* u \phi)\} - 2\lambda u P_+(u \phi) - \lambda^2 \phi`.
    - **Discrepancy & repair**: Differentiating $L \phi = -{\rm i} \phi_x - u P_+(u^* \phi) = \lambda \phi$ yields `u P_+\{u^* u P_+(u^* \phi)\}` (no inner `u`) and `-2\lambda u P_+(u^* \phi)` (with `u^*` rather than `u`).
    - **Disproof theorem**: `Papers.arxiv_2302_05108.erratum_A27_second_deriv` in [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean).
    - **Repaired declarations**: `Papers.arxiv_2302_05108.second_deriv_of_linLaxL_eigen` and `Papers.arxiv_2302_05108.linLaxB_eq_glLaxB` in [`Integrability.lean`](Papers/arxiv_2302_05108/Integrability.lean).

### 4. Non-Vacuity Witnesses

Every admissibility predicate and PDE/pole reduction hypothesis is verified inhabited on concrete parameters and solutions under standard Lean axioms:

- [`ErrataCounterexamples.lean`](Papers/arxiv_2302_05108/ErrataCounterexamples.lean): `exists_admissibleWaveParams_one`, `exists_admissibleWaveParams_two`, `exists_admissibleDefocusingWaveParams_one`, `exists_admissibleDefocusingWaveParams_two`, `exists_admissibleNPhaseParams_two`, `oneSolitonExample_admissible`, `equalWavenumberExample_admissible`, `oneSoliton_isFnnlsSolution`.
- [`PoleHilbertBridge.lean`](Papers/arxiv_2302_05108/PoleHilbertBridge.lean): `prop4_1_pole_dynamics_nonvacuous`, `remark4_2_rational_pole_dynamics_nonvacuous`, `exists_admissibleSolitonParams_two`, `exists_admissibleDefocSolitonParams_two`, `exists_admissibleEqualWavenumberParams_two`.
