# Formalization of *Phase Retrieval via Model-Free Power Flow Jacobian Recovery* (`arXiv:2305.09661v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations refer to `main_arxiv.tex` (`arXiv:2305.09661v1`, *Phase Retrieval via Model-Free Power Flow Jacobian Recovery*, Samuel Talkington and Santiago Grijalva). All counterexample theorems and repairs below are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s on genuine symmetric AC power networks (`G.IsSymm`, `B.IsSymm`) with strictly positive bus voltage magnitudes (`∀ i, 0 < v i`) and proper nonempty PQ bus subsets (`Bset.Nonempty ∧ Bset ≠ Finset.univ`). Joint inhabitation of these standing hypotheses is verified by `Papers.arxiv_2305_09661.standing_hypotheses_nonvacuity` in `Papers/arxiv_2305_09661/Counterexamples.lean`.

### Discrepancy 1: Left vs. Right Multiplication by $\mathrm{diag}(v)$ in Eq. (21a)–(21b)

- **Source location**: `main_arxiv.tex:436-442` (Eq. (21a)–(21b), `arXiv:2305.09661v1`).
- **Note**: Entrywise Lemma 1 (Eq. (12a)–(12b), `main_arxiv.tex:345-360`) states $(\partial p_i / \partial \theta_k) = v_k (\partial q_i / \partial v_k)$ for $i \neq k$ and $(\partial q_i / \partial \theta_k) = -v_k (\partial p_i / \partial v_k)$ for $i \neq k$, in which off-diagonal entry $(i, k)$ carries factor $v_k$ (column scaling). In Eq. (21a)–(21b), the matrix equations instead place $\mathrm{diag}(v)$ on the left: $\mathrm{diag}(v)\,\frac{\partial q}{\partial v} - 2\,\mathrm{diag}(q)$ and $-\mathrm{diag}(v)\,\frac{\partial p}{\partial v} + 2\,\mathrm{diag}(p)$, scaling row $i$ by $v_i$. Whenever $v_i \neq v_k$, these disagree with the exact Jacobian blocks.
- **Counterexamples**: `Papers.arxiv_2305_09661.erratum1_dpdth_leftDiag_false` and `Papers.arxiv_2305_09661.erratum1_dqdth_leftDiag_false` (using `Papers.arxiv_2305_09661.paperPhaselessDpdth` and `Papers.arxiv_2305_09661.paperPhaselessDqdth`) on a 2-bus network with $v = [1, 2]$.
- **Formalization**: Right-multiplying by $\mathrm{diag}(v)$ defines `Papers.arxiv_2305_09661.phaselessDpdth` ($\frac{\partial q}{\partial v}\,\mathrm{diag}(v) - 2\,\mathrm{diag}(q)$) and `Papers.arxiv_2305_09661.phaselessDqdth` ($-\frac{\partial p}{\partial v}\,\mathrm{diag}(v) + 2\,\mathrm{diag}(p)$), proved equal to the exact sensitivity blocks in `Papers.arxiv_2305_09661.phaselessDpdth_eq_dpdth`, `Papers.arxiv_2305_09661.phaselessDqdth_eq_dqdth`, `Papers.arxiv_2305_09661.phaselessDpdth_sub_eq_dpdthSub`, `Papers.arxiv_2305_09661.phaselessDqdth_sub_eq_dqdthSub`, and `Papers.arxiv_2305_09661.phaselessJacobian_eq_powerFlowJacobian`.

### Discrepancy 2a: Sign of Diagonal Sensitivity Term in Theorem 1

- **Source location**: `main_arxiv.tex:606-627` (Theorem 1, Eq. (29a)–(29b) and Eq. (30a)–(30b)) and Appendix A (`main_arxiv.tex:948-958`, `970-975`, `arXiv:2305.09661v1`).
- **Note**: In Appendix A (`main_arxiv.tex:945-950`), the strict diagonal dominance inequality
  $$|v_i| \sum_{k \in \mathcal{B} \setminus \{i\}} \left|\frac{\partial q_k}{\partial v_i}\right| < \left|v_i \frac{\partial q_i}{\partial v_i} - 2 q_i\right| \le v_i \left|\frac{\partial q_i}{\partial v_i}\right| + 2 |q_i|$$
  rearranges to $2|q_i| > v_i \sum_{k \neq i} |\partial q_k / \partial v_i| - v_i |\partial q_i / \partial v_i|$ only as a *necessary* consequence of the right-hand side exceeding the left-hand side; to *imply* $|v_i (\partial q_i / \partial v_i) - 2 q_i| > v_i \sum_{k \neq i} |\partial q_k / \partial v_i|$ via the reverse triangle inequality $2|q_i| - v_i |\partial q_i / \partial v_i| \le |v_i (\partial q_i / \partial v_i) - 2 q_i|$, the sign on the diagonal sensitivity term must be $+$ rather than $-$. With literal $-$ signs, both column and row inequalities can hold simultaneously while $\partial p / \partial \theta$ or $\partial q / \partial \theta$ vanishes. (Note also two minor typesetting typos tied to Theorem 1: `main_arxiv.tex:965` prints $+2q_i$ instead of $-2q_i$ inside $|\cdot|$ before applying the same upper bound at `main_arxiv.tex:966`, and `main_arxiv.tex:612, 614` swap the row- and column-off-diagonal labels between Eq. (29a) and Eq. (29b) relative to column-sum vs. row-sum indexing.)
- **Counterexamples**: `Papers.arxiv_2305_09661.erratum2a_thm1_q_minus_false` and `Papers.arxiv_2305_09661.erratum2a_thm1_p_minus_false` on 2-bus networks with $\mathcal{B} = \{1\}$.
- **Formalization**: The plus-sign conditions `Papers.arxiv_2305_09661.gershgorinActiveColCond`, `gershgorinActiveRowCond`, `gershgorinReactiveColCond`, and `gershgorinReactiveRowCond`.

### Discrepancy 2b: Inner vs. Outer Row/Column Disjunction in Theorem 1

- **Source location**: `main_arxiv.tex:608-626` (Theorem 1, Eq. (29a)–(30b)) and Appendix A (`main_arxiv.tex:977`, `arXiv:2305.09661v1`).
- **Note**: Theorem 1 quantifies "for all $i \in \mathcal{B}$, column condition$_i$ **or** row condition$_i$". Even after repairing the minus signs of Discrepancy 2a to plus signs, mixing row-sum dominance at one bus and column-sum dominance at another bus does not guarantee strict diagonal dominance or nonsingularity of $\partial p / \partial \theta$ or $\partial q / \partial \theta$.
- **Counterexamples**: `Papers.arxiv_2305_09661.erratum2b_thm1_q_innerOr_false` and `Papers.arxiv_2305_09661.erratum2b_thm1_p_innerOr_false` on 3-bus networks with $\mathcal{B} = \{0, 1\}$, where bus $0$ satisfies the plus-sign column bound and bus $1$ satisfies the plus-sign row bound, yet the $2 \times 2$ principal submatrix is singular.
- **Formalization**: Moving the disjunction outside $\forall i \in \mathcal{B}$ (`(∀ i, col_i) ∨ (∀ i, row_i)`) yields strict column or row diagonal dominance and unique recovery in `Papers.arxiv_2305_09661.thm1_active_recovery_on_busSubset`, `Papers.arxiv_2305_09661.thm1_reactive_recovery_on_busSubset`, and `Papers.arxiv_2305_09661.thm1_active_eq_reactive_recovery_on_busSubset`.

### Discrepancy 3a: Failure of Eq. (31a) under Literal Left-Multiplied Eq. (21a)–(21b)

- **Source location**: `main_arxiv.tex:645-656` (Theorem 2, Eq. (31a), `arXiv:2305.09661v1`).
- **Note**: Theorem 2 evaluates Eq. (31a) using the matrix functions defined in Eq. (21a)–(21b). Under the literal left-multiplied formulas (`paperPhaselessDpdthSub`, `paperPhaselessDqdthSub`), both diagonal blocks can be invertible and both spectral-norm bounds in Eq. (31a) can be strictly less than $1$ while `powerFlowJacobian` is singular.
- **Counterexample**: `Papers.arxiv_2305_09661.erratum3a_thm2_leftDiag_row_false` on a 3-bus network with $\mathcal{B} = \{0, 1\}$ and $v = [4, 1, 1]$.
- **Formalization**: Evaluating Theorem 2 with the right-multiplied matrices `phaselessDpdth` and `phaselessDqdth` matches the true Jacobian blocks and yields nonsingularity in `Papers.arxiv_2305_09661.isUnit_phaselessJacobian_of_blockGershgorin` and `Papers.arxiv_2305_09661.thm2_jacobian_nonsingular_and_unique_recovery`.

### Discrepancy 3b: Swapped Inverse Multiplication Side in Theorem 2, Eq. (31b)

- **Source location**: `main_arxiv.tex:654` (Theorem 2, Eq. (31b)) and Appendix B (`main_arxiv.tex:1100`, `arXiv:2305.09661v1`).
- **Note**: Appendix B applies Echeverría–Liesen–Nabben block Gershgorin localization to the transpose $J_{\#}^{\mathrm{T}}$ to derive Eq. (31b). However, transposing $J = \begin{bmatrix} A & B \\ C & D \end{bmatrix}$ exchanges the off-diagonal blocks ($J^{\mathrm{T}} = \begin{bmatrix} A^{\mathrm{T}} & C^{\mathrm{T}} \\ B^{\mathrm{T}} & D^{\mathrm{T}} \end{bmatrix}$), giving $\|(A^{\mathrm{T}})^{-1} C^{\mathrm{T}}\|_2 = \|C A^{-1}\|_2$ and $\|(D^{\mathrm{T}})^{-1} B^{\mathrm{T}}\|_2 = \|B D^{-1}\|_2$ (with inverses on the *right* of the complementary off-diagonal blocks). Eq. (31b) instead writes $\|(\partial p / \partial \theta)^{-1}(\partial q / \partial \theta)\|_2 < 1$ and $\|(\partial q / \partial v)^{-1}(\partial p / \partial v)\|_2 < 1$, placing inverses on the left, which does not imply nonsingularity even with the exact `dpdthSub` and `dqdthSub` blocks. (In addition, Appendix B `main_arxiv.tex:1098` contains a minor argument typo printing $\frac{\partial q}{\partial \theta}(v, q)$ instead of $\frac{\partial q}{\partial \theta}(v, p)$.)
- **Counterexamples**: `Papers.arxiv_2305_09661.erratum3b_thm2_swappedInv_false` on a 3-bus network with $\mathcal{B} = \{0, 1\}$, alongside the general block-matrix sharpness witness `Matrix.exists_not_isUnit_fromBlocks_l2_opNorm_inv_mul_swap_lt_one` in `PaperLib/Analysis/Matrix/SpectralBlockGershgorin.lean`.
- **Formalization**: `Papers.arxiv_2305_09661.l2_opNorm_transpose_inv_mul_transpose` proves `‖(Aᵀ)⁻¹ * Cᵀ‖ = ‖C * A⁻¹‖`, and `Papers.arxiv_2305_09661.isUnit_phaselessJacobian_of_blockGershgorin` and `Papers.arxiv_2305_09661.thm2_jacobian_nonsingular_and_unique_recovery` use the corrected right-inverse criteria $\|(\partial q / \partial \theta)(\partial p / \partial \theta)^{-1}\|_2 < 1$ and $\|(\partial p / \partial v)(\partial q / \partial v)^{-1}\|_2 < 1$ (via `Matrix.isUnit_fromBlocks_of_l2_opNorm_mul_inv_lt_one`).

### Discrepancy 4: Subset Heredity for Theorem 2 in Appendix B (Eq. (60))

- **Source location**: `main_arxiv.tex:1106-1111` (Appendix B, Eq. (60), `arXiv:2305.09661v1`).
- **Note**: Appendix B argues that if Theorem 2 holds on a PQ bus set $\mathcal{B}$, then removing $b < |\mathcal{B}|$ buses yields a principal submatrix $S_{\bullet}$ of one of the products in Eq. (60) (such as $(\partial p / \partial \theta)^{-1}(\partial p / \partial v)$) satisfying $\|S_{\bullet}\|_2 \le \|S\|_2 < 1$, so the conditions of Theorem 2 remain sufficient on the smaller subset. While $\|M_{\bullet}\|_2 \le \|M\|_2$ does hold for principal submatrices of any fixed matrix $M$, taking principal submatrices does not commute with matrix inversion and multiplication: $(A_{\bullet})^{-1} B_{\bullet}$ is generally not a principal submatrix of $A^{-1} B$. Consequently, the amended Theorem 2 conditions on $\mathcal{B}$ need not hold on a strict nonempty subset $\mathcal{B}' \subset \mathcal{B}$, and `powerFlowJacobian` on $\mathcal{B}'$ can even be singular.
- **Counterexample**: `Papers.arxiv_2305_09661.erratum4_thm2_subset_heredity_false` constructs a 3-bus network where the amended Theorem 2 bounds hold on $\mathcal{B} = \{0, 1\}$, yet on $\mathcal{B}' = \{0\} \subset \mathcal{B}$ we have $1 \le \|(A_{\bullet})^{-1} B_{\bullet}\|_2$ and `¬ IsUnit (powerFlowJacobian G B θ v {0})`.
- **Formalization**: `Papers.arxiv_2305_09661.l2_opNorm_submatrix_le` and `Papers.arxiv_2305_09661.l2_opNorm_principalSubmatrix_le` formalize the true submatrix spectral-norm monotonicity bound without asserting subset heredity for Theorem 2 (contrasting with Theorem 1, where subset heredity is valid and proved in `gershgorinActiveColCond_subset`, `gershgorinActiveRowCond_subset`, `gershgorinReactiveColCond_subset`, and `gershgorinReactiveRowCond_subset`).

## Source & Attribution

- **Title**: *Phase Retrieval via Model-Free Power Flow Jacobian Recovery*
- **Author(s)**: Samuel Talkington, Santiago Grijalva
- **Copyright**: Copyright © 2023 Samuel Talkington, Santiago Grijalva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09661 (`arXiv:2305.09661v1`); arXiv eess.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Verification Scope

This directory formalizes the mathematical definitions, Jacobian symmetries, phase-retrieval formulations, Newton–Raphson equivalence, Gershgorin recovery guarantees, and block-Gershgorin Jacobian nonsingularity theory of Samuel Talkington and Santiago Grijalva's *Phase Retrieval via Model-Free Power Flow Jacobian Recovery* (`arXiv:2305.09661v1`, `main_arxiv.tex`), inside `namespace Papers.arxiv_2305_09661`.

All Lean 4 theorems and counterexamples compile with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no imported megatheorems or conjecture axioms.

**Scope of formalization**:
- **Formalized mathematics**: All compiled definitions, lemmas, assumptions, theorems, and deterministic models across Sections 1–3 and Appendices A–C (classical least-squares phase retrieval and PhaseCut SDP lifting; polar AC power balance equations, Jacobian blocks, multivariable Fréchet linearization; Lemma 1 topology- and angle-free symmetry; Newton–Raphson iteration equivalence including the two-bus test circuit of Fig. 2; unit-circle and four-quadrant `atan2` recovery, linear phase retrieval and complex current recovery; amended Theorems 1 and 2, Assumption 1, submatrix spectral-norm monotonicity, and the three-phase unbalanced Jacobian identities of Appendix C.1), together with joint non-vacuity witnesses on concrete non-diagonal multi-bus networks.
- **Discrepancies and repairs**: Six literal statement discrepancies in `arXiv:2305.09661v1` are disproved on genuine symmetric AC networks in [Counterexamples.lean](Papers/arxiv_2305_09661/Counterexamples.lean) and repaired downstream in [SymmetryAndPhaseRetrieval.lean](Papers/arxiv_2305_09661/SymmetryAndPhaseRetrieval.lean) and [GershgorinRecovery.lean](Papers/arxiv_2305_09661/GershgorinRecovery.lean); see `## Formalization Notes` for exact equations, line numbers, counterexample names, and repairs.
- **Outside theorem-proving scope**: Section 4 numerical benchmarks on IEEE/synthetic `MATPOWER` test grids (Tables I–IV, Gaussian noise, asynchronous AMI delay simulations, Figs. 3–6) and Section 5 engineering commentary/future work are empirical/narrative material and are not modeled as Monte-Carlo simulations, while the deterministic mathematical formulations underlying them (the two-bus circuit, optimization objectives, complex sensitivities, and submatrix spectral-norm bounds) are formalized. Also note two routine domain details handled explicitly in the Lean definitions: `paperAtan2` matches `Complex.arg` away from `(0, 0)` (where Footnote 1 notes `atan2(0, 0)` is undefined), and `nrPhaseRetrievalObj` matches Eq. (26) (and Eq. (25)) directly without adding `0 ≤ Δv`.

## Module Map

| File | Mathematical Contents |
|:--- |:--- |
| [Papers/arxiv_2305_09661/](Papers/arxiv_2305_09661/) | Umbrella module exporting all five paper modules |
| [PowerFlow.lean](Papers/arxiv_2305_09661/PowerFlow.lean) | Polar AC power balance (`activePower`, `reactivePower`, `complexPower`), Jacobian blocks (`dpdv`, `dqdv`, `dpdth`, `dqdth`, principal submatrices, `powerFlowJacobian`), partial derivatives (`HasDerivAt`), and complex sensitivities (`dsdv`, `dsdth`) |
| [PhaseCut.lean](Papers/arxiv_2305_09661/PhaseCut.lean) | Least-squares phase retrieval (`phaseRetrievalLeastSquares`), unit-circle lifting, PhaseCut Hermitian PSD matrix (`phaseCutMatrix`), quadratic form identity, and rank-one SDP relaxation bound (`sInf_phaseCut_sdr_le_sInf_phaseRetrieval`) |
| [SymmetryAndPhaseRetrieval.lean](Papers/arxiv_2305_09661/SymmetryAndPhaseRetrieval.lean) | Multivariable Fréchet derivative (`hasFDerivAt_powerInjectionVec`) and Taylor remainder, Lemma 1 (`dpdth_eq_phaseless`, `dqdth_eq_phaseless`), repaired phaseless matrices (`phaselessDpdth`, `phaselessDqdth`, `phaselessJacobian`), NR iteration equivalence (`nrSeqPhaseless_eq_nrSeqStandard`, two-bus circuit `twoBus_nrStep_one`), unit-circle/`atan2` phase recovery (`paperAtan2_unitPhaseVec`), unique linear phase recovery (`deltaThetaFromActive`, `deltaThetaFromReactive`), and current recovery (`recoveredCurrent_eq_currentPhasor`) |
| [Counterexamples.lean](Papers/arxiv_2305_09661/Counterexamples.lean) | Counterexamples refuting six literal discrepancies in `arXiv:2305.09661v1` (`erratum1_*`, `erratum2a_*`, `erratum2b_*`, `erratum3a_*`, `erratum3b_*`, `erratum4_*`) plus joint standing-hypothesis witness `standing_hypotheses_nonvacuity` |
| [GershgorinRecovery.lean](Papers/arxiv_2305_09661/GershgorinRecovery.lean) | Repaired Gershgorin phase-angle recovery (`thm1_active_recovery_on_busSubset`, `thm1_reactive_recovery_on_busSubset`, `thm1_active_eq_reactive_recovery_on_busSubset`), `HasFullRankDiagonalBlocks`, repaired block-Gershgorin Jacobian invertibility (`isUnit_phaselessJacobian_of_blockGershgorin`, `thm2_jacobian_nonsingular_and_unique_recovery`), `l2_opNorm_submatrix_le`, `threePhase_unbalanced_phaselessJacobian`, and `gershgorin_recovery_nonvacuity` |

### Supporting Library Module

- [../../PaperLib/Analysis/Matrix/SpectralBlockGershgorin.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Matrix/SpectralBlockGershgorin.lean): Paper-independent Echeverría–Liesen–Nabben spectral block Gershgorin localization (`Matrix.spectralBlockGershgorinSet`, `Matrix.spectrum_subset_iUnion_spectralBlockGershgorinSet`), block diagonal-dominance nonsingularity, and `2 × 2` block Schur spectral-norm nonsingularity criteria (`Matrix.isUnit_fromBlocks_of_l2_opNorm_inv_mul_lt_one`, `Matrix.isUnit_fromBlocks_of_l2_opNorm_mul_inv_lt_one`), plus non-vacuity and off-diagonal sharpness counterexamples.

## Formalization Notes and Repairs Summary

1. **Note 1 (Eq. (21a)–(21b), left vs. right `diag(v)`)**: The matrix display equations write `diag(v) * ∂q/∂v - 2 diag(q)` and `-diag(v) * ∂p/∂v + 2 diag(p)`, which disagree with Lemma 1 off the diagonal whenever voltage magnitudes are non-uniform (`erratum1_dpdth_leftDiag_false`, `erratum1_dqdth_leftDiag_false`). Right-multiplying by `diag(v)` (`phaselessDpdth`, `phaselessDqdth`) agrees identically with `dpdth` and `dqdth`.
2. **Formalization note 2a (Theorem 1, Eq. (29a)–(30b), minus vs. plus sign)**: Subtracting the diagonal sensitivity term instead of adding it allows singular `dpdthSub` / `dqdthSub` (`erratum2a_thm1_q_minus_false`, `erratum2a_thm1_p_minus_false`). Replacing `-` with `+` yields strict diagonal dominance.
3. **Formalization note 2b (Theorem 1, inner vs. outer row/column disjunction)**: Quantifying `∀ i ∈ B, col_i ∨ row_i` allows mixing row and column Gershgorin bounds across buses, which can fail to ensure invertibility (`erratum2b_thm1_q_innerOr_false`, `erratum2b_thm1_p_innerOr_false`). Moving the disjunction outside (`(∀ i ∈ B, col_i) ∨ (∀ i ∈ B, row_i)`) restores Theorem 1 (`thm1_active_recovery_on_busSubset`, `thm1_reactive_recovery_on_busSubset`).
4. **Formalization note 3a (Theorem 2, Eq. (31a), literal left-multiplied `diag(v)`)**: Under the literal left-multiplied formulas, the first block spectral-norm criterion can hold while `powerFlowJacobian` is singular (`erratum3a_thm2_leftDiag_row_false`). Using the repaired right-multiplied `phaselessDpdth` and `phaselessDqdth` restores validity.
5. **Formalization note 3b (Theorem 2, Eq. (31b), swapped inverse side under transpose)**: Applying block Gershgorin to `Jᵀ` yields `‖(∂q/∂θ)(∂p/∂θ)⁻¹‖₂ < 1` and `‖(∂p/∂v)(∂q/∂v)⁻¹‖₂ < 1` (`l2_opNorm_transpose_inv_mul_transpose`), whereas the paper swaps the inverse side (`erratum3b_thm2_swappedInv_false`). Both left-inverse and corrected right-inverse criteria prove `IsUnit (powerFlowJacobian ...)` in `thm2_jacobian_nonsingular_and_unique_recovery`.
6. **Note 4 (Appendix B, Eq. (60), subset heredity for Theorem 2)**: While `‖M_•‖₂ ≤ ‖M‖₂` holds for principal submatrices (`l2_opNorm_submatrix_le`, `l2_opNorm_principalSubmatrix_le`), principal-submatrix restriction does not commute with matrix inversion and multiplication, so Theorem 2 on `Bset` does not carry over to strict nonempty subsets `Bsub ⊂ Bset` (`erratum4_thm2_subset_heredity_false`).

## Build and Verification

```bash
lake build
lake exe axioms --module Papers.arxiv_2305_09661
```
