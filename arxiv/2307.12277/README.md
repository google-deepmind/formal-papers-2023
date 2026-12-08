# Resilient Scheduling of Control Software Updates in Radial Power Distribution Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All discrepancies below refer to the compiled LaTeX source `main.tex` of Kin Cheong Sou and Henrik Sandberg, *Resilient Scheduling of Control Software Updates in Radial Power Distribution Systems* (`arXiv:2307.12277v1`). Every counterexample and amended theorem is proved strictly under **standard Lean axioms**.

### 1. Proposition 1 (`\label{thm:fixed_point}`, `main.tex:317–319`) and Appendix B (`main.tex:907–947`): Positive Voltage Iterates and Operating-Regime Floor

- **Compiled statement**: Proposition 1 states unconditionally for Algorithm 1 that if $v^0 \le (\nu^L)^{1/2}$ and $i^0 \ge (\ell^U)^{1/2}$, then $v^k \le (\nu^L)^{1/2}$ and $i^k \ge (\ell^U)^{1/2}$ for all $k \ge 0$, where $\nu^L$ and $\ell^U$ (`\label{opt:vi_bounds}`, `main.tex:264–269`) range over all solutions of the DistFlow equations `\eqref{eqn:DF}` and inverter constraints `\eqref{eqn:inverter_constraints}`.
- **Formalization note**:
  1. Appendix B (`main.tex:939`) divides by $v_n^k$, which tacitly requires strictly positive voltage iterates $0 < v^k$. Initializing with negative $v^0 < 0$ still satisfies $v^0 \le (\nu^L)^{1/2}$ yet reverses the reciprocal and produces negative $i^1 < 0 < (\ell^U)^{1/2}$.
  2. Without restricting DistFlow solutions in `\eqref{opt:vi_bounds}` to the high-voltage operating regime (`νFloor ≤ ν`, or initializing `vInit, iInit` on a post-fixed pair where `fpRadicand` remains nonnegative), low-voltage DistFlow branch solutions with high branch current can drive `fpRadicand` negative even when `i^0 ≥ (ℓ^U)^{1/2}`.
- **Formalized counterexamples (`Papers/arxiv_2307_12277/FixedPointBounds.lean`)**:
  - `Papers.arxiv_2307_12277.fpIter_neg_vInit_counterexample_on`: concrete 2-bus radial line (`N = 1`, `v₀ = 1`, `r = x = C = ![1/20]`, `pL = qL = 0`) with `vInit = ![-1]` and `iInit = ![15]` yielding `(fpIter ... 1).2 0 < 0 ≤ Real.sqrt (ellUpperOn ...)`.
  - `Papers.arxiv_2307_12277.unconstrained_voltage_collapse_radicand_neg_on`: concrete 2-bus radial line (`N = 1`, `v₀ = 1`, `r = ![3/100]`, `x = ![4/100]`, `pL = qL = 0`, `C = ![1/20]`) admitting an unconstrained DistFlow solution (`ν = ![10⁻⁶]`, `l = ![1002001/2500]`) whose `ellUpperOn` bound forces `fpRadicand ... (iInit^2) 0 < 0` for any `iInit 0 ≥ √(ellUpperOn ... 0 0)`.
- **Formalized statement**: `fpIter_bounds_on` (`FixedPointBounds.lean`) and `fpIter_bounds` (`RolloutProcedure.lean`) assume `∀ j < k, ∀ n, 0 < (fpIter ... j).1 n` and operating-regime floor `νFloor ≤ ν` (specialized to `νFloor = 0` in `fpIter_bounds`); moreover, under post-fixed initialization `IsPostFixedVI` (`exists_tendsto_isFixedPointVI_of_isPostFixedVI`), `0 < (fpIter ... j).1` holds automatically for every `j ≥ 0`.

### 2. Section IV (`\label{sec:solution}`, `main.tex:595`) and Algorithm 2 Line 1 (`main.tex:604–605`): Feasibility vs. Singleton Feasibility

- **Compiled statement**: Section IV asserts without a sign condition on ${\bf H}$ that "the instance is feasible if and only if" each time slot can hold a single update (`IsSingletonFeasible H b`), and Algorithm 2 line 1 rejects whenever `b ≱ H(:, i)` for some bus `i`.
- **Formalization note**: Although the voltage blocks `vubMat` (under `IsInverterFeasible`) and `vlbMat` are entrywise nonnegative (`vubMat_nonneg`, `vlbMat_nonneg`), the polygonal current block `iub2Mat` combines trigonometric weights (`polyCosVec`, `polySinVec`) with nominal generation `(pGNom, qGNom)` and capacity `C`. Because `pGNom + qGNom` can reach $\sqrt{2}\, C > C$ on the closed right half-disk, entries of `hbMat` can be strictly negative even for valid inverter-feasible parameters. Consequently, `(hbMat, hbVec)` can be feasible in 1 time slot (and makespan `0` in continuous time) while failing `IsSingletonFeasible`.
- **Formalized counterexample (`Papers/arxiv_2307_12277/SectionIVCounterexamples.lean`)**:
  - `Papers.arxiv_2307_12277.hbMat_non_singleton_feasible_counterexample`: concrete 3-bus radial feeder (`N = 2`, `0 → 1 → 2`) satisfying `0 < r`, `0 < x`, `0 ≤ pL, qL`, `0 < C = ![1/10, 1/10]`, `IsInverterFeasible C pGNom qGNom`, nominal `IsRadialDistFlow` grid-code safety, `IsPostFixedVI`, and certified operating-regime bounds, where `hbMat 4 4` has a strictly negative entry, 1-slot `IsVectorBinPackingFeasible` and makespan-`0` `IsContinuousRolloutFeasible` both hold, yet `¬ IsSingletonFeasible hbMat hbVec`.
- **Formalized statement**: `isVectorBinPackingFeasible_singletons_of_isSingletonFeasible` (`RolloutFormulation.lean`) establishes sufficiency unconditionally, and `exists_vectorBinPackingFeasible_iff_isSingletonFeasible` proves the full equivalence under the hypothesis `∀ k i, 0 ≤ H k i`.

### 3. Algorithm 2 Lines 12–18 (`\label{alg:BFD}`, `main.tex:616–622`): Unopened-Slot Check Order at Zero Capacity

- **Compiled statement**: In Algorithm 2, the inner loop over `j = 1, ..., N` tests `C(:, s_j) ≥ H(:, u_i)` (line 12) before testing `j > N_y` (line 15), starting from `N_y = 0`, `C = 0_{K × N}`, and `y = 0_N`.
- **Formalization note**: When a column of `H` is nonpositive (in particular, when every bus has inverter capacity `C = 0` and nominal generation `pGNom = qGNom = 0`, forcing `hbMat = 0` by `hbMat_col_eq_zero_of_capacity_zero`), iteration `j = 1` satisfies `0 = C(:, s_1) ≥ H(:, u_i)` at line 12 and breaks out of the loop before reaching line 15. Thus the literal loop assigns every update to slot 1 (`x(u_i, 1) = 1`) while leaving `N_y = 0` and `y = 0`.
- **Formalized counterexamples (`Papers/arxiv_2307_12277/BestFitDecreasing.lean`, `Papers/arxiv_2307_12277/SectionIVCounterexamples.lean`)**:
  - `Papers.arxiv_2307_12277.bfdRawRun_zero_defect`: proves at `H = 0` and `0 ≤ b` (`0 < N`) that literal `bfdRawRun` produces `numUsed = 0`, `y = 0`, and `x i 0 = 1`.
  - `Papers.arxiv_2307_12277.hbMat_zero_capacity_bfdRawRun_defect`: realizes this behavior on a genuine 2-bus (`N = 1`) zero-capacity (`C = ![0]`) radial distribution network with `hbMat = 0`.
- **Formalized statement**: `bfdRun` (`BestFitDecreasing.lean`) checks `m < st.numUsed` before testing residual capacity `H k u ≤ st.cap k (st.slotOrder m)`, yielding `bfdRun_isVectorBinPackingFeasible` for all singleton-feasible `(H, b)`. Whenever every column of `H` has at least one strictly positive entry (`bfdRawRun_eq_bfdRun_of_exists_pos`), and in particular when `∀ i, 0 < C i` (`bfdRawRun_hbMat_eq_bfdRun` via `exists_pos_hbMat_col_of_capacity_pos`), `bfdRawRun` and `bfdRun` coincide identically.

### 4. Section III-F (`\label{eqn:It}`, `main.tex:557, 579–582`): Closed vs. Half-Open Fault Windows at Slot Boundaries

- **Compiled statement**: Equation `\eqref{eqn:It}` defines $\mathcal{I}(t) := \{i \in \mathcal{N} \mid t \in [t_i, t_i + \Delta\tau]\}$ as a closed interval, and `main.tex:579–582` restricts update times to multiples $(j - 1)\Delta\tau$ claiming discrete slot constraints `\eqref{opt:bin_packing}` enforce `\eqref{opt:rollout}` for all $t$.
- **Formalization note**: Under closed intervals `[t_i, t_i + Δτ]` and adjacent slot starts `(j - 1)Δτ`, consecutive slots `j₁` and `j₂ = j₁ + 1` overlap at the boundary instant `t = (j₁ + 1)Δτ`, activating `bins j₁ ∪ bins j₂` simultaneously.
- **Formalized witness and amended formulations (`Papers/arxiv_2307_12277/RolloutFormulation.lean`)**:
  - `Papers.arxiv_2307_12277.activeUpdatesClosed_slotted_boundary`: proves `activeUpdatesClosed Δτ (slottedSchedule Δτ h) (((j₁ : ℕ) + 1) * Δτ) = bins j₁ ∪ bins j₂` for consecutive slots.
  - `slottedSchedule_isContinuousRolloutFeasible` and `exists_vectorBinPacking_of_continuousRollout`: prove the exact discrete-to-continuous equivalence for half-open active windows `[t_i, t_i + Δτ)` (`activeUpdates`).
  - `slottedScheduleGap_isContinuousRolloutFeasibleClosed`: proves feasibility for closed windows `[t_i, t_i + Δτ]` (`activeUpdatesClosed`) under `slottedScheduleGap Δτ δ` for any positive guard gap `δ > 0`.

## Source & Attribution

- **Title**: *Resilient Scheduling of Control Software Updates in Radial Power Distribution Systems*
- **Author(s)**: Kin Cheong Sou, Henrik Sandberg
- **Copyright**: Copyright © 2023 Kin Cheong Sou, Henrik Sandberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12277 (`arXiv:2307.12277v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This Lean 4 development formalizes the mathematical model, fixed-point bounding theory, linear safety constraints, vector bin packing rollout reformulation, best-fit-decreasing scheduling algorithm, and analytical comparison results from `main.tex` (`arXiv:2307.12277v1`; compiled text ending at line 962, excluding the uncompiled file `submit_v0/submit_v0.tex`).

## Scope and Formalization Notes

- **Mathematical results covered**: All definitions, equations, auxiliary lemmas, Algorithm 1 and Proposition 1 (`\label{thm:fixed_point}` / Appendix B), Sections III-C–III-F linear current and voltage constraints and continuous-to-discrete rollout equivalence, Algorithm 2, Algorithm 3, Section V-B online bound-quality sandwich, Section V-C worst-case slot safety margins, and the Section V-C linearized vs. nonlinear DistFlow comparison are formally proved, together with a joint non-vacuity witness on a 4-bus Y-tree (`fourBusYTree_joint_safety_witness`).
- **Empirical benchmarks and figures**: Section V numerical timings, MATLAB/Matpower/REDS execution tables (`tab:quality`, `tab:statistics`), and plots (`fig:CIGRE_bounds`, `fig:CIGRE_HL`, `fig:CIGRE_HL_LDF`, `fig:CIGRE_HDG`, `fig:CIGRE_HDG_LDF`, `fig:10k`) report empirical runtime experiments and are not reproduced as numerical tables; the mathematical claims illustrated by those case studies (bound sandwiching, per-slot margins, and linearized-model grid-code violations) are proved generally and witnessed concretely.
- **Documented statement discrepancies (`## Formalization Notes`)**: Four formalization notes and repairs are recorded with verified counterexamples in [Formalization Notes](#formalization-notes), covering positive voltage iterates and operating-regime voltage floors in Proposition 1, matrix nonnegativity in Section IV singleton feasibility equivalence, the unopened-slot check order in Algorithm 2 at zero inverter capacity, and boundary overlaps under closed vs. half-open fault windows.

## Canonical Upstream Carriers

- `PaperLib.Optimization.BranchFlow.Basic`: `Optimization.nodalNetBranchFlow`, `Optimization.IsDistFlowOhm`, `Optimization.IsVoltageBounded`.
- `PaperLib.Optimization.BranchFlow.RadialTree`: `Optimization.RadialTreeTopology`, descendant/incidence matrices (`descendantMatrix`, `incidenceSubmatrix`, `referenceIncidenceCol`, `fullIncidenceMatrix`), sensitivity matrices (`resistanceMatrix`, `reactanceMatrix`, `lossVoltageMatrix`), and graph-tree equivalence (`toSimpleGraph`, `isTree_toSimpleGraph`).
- `PaperLib.Optimization.BranchFlow.EliminatedDistFlow`: `Optimization.IsRadialDistFlow`, `Optimization.IsEliminatedDistFlow`, algebraic elimination equivalence (`isRadialDistFlow_iff_isEliminatedDistFlow`), complex phasor realization (`exists_complexPhasors_of_isRadialDistFlow`), KCL subtree current bound (`isRadialDistFlow_sqrt_current_le_sum_descendants`), and a 4-bus Y-tree witness (`fourBusYTree_radialDistFlow_witness`).

## Module Map

Root import: `Papers.arxiv_2307_12277` (`Papers/arxiv_2307_12277/`).

| Module | Contents | Source Anchor |
|:--- |:--- |:--- |
| `PlanarHalfDisk.lean` | Closed right half-disk Minkowski sum, Appendix A Lemma 1 (`thm:abr_max`), linear extrema, polygonal norm bounds, and Kronecker vectorization | `\label{eqn:inverter_constraints}`, `\label{eqn:polygonal_approximation}` |
| `RolloutFormulation.lean` | Indicator vectors, continuous-time rollout (`activeUpdates`, `activeUpdatesClosed`), vector bin packing reformulation, closed-window guard-gap schedule, and singleton feasibility | `\label{eqn:It}`, `\label{sec:solution}` |
| `BestFitDecreasing.lean` | Algorithm 2 (`bfdRun`, `bfdBins`), loop invariants, bin-packing feasibility, and comparison with the un-guarded loop `bfdRawRun` | `\label{alg:BFD}` |
| `Defs.lean` | `IsInverterFeasible`, `IsGridCodeSafe`, `failureInjectionSet`, Appendix A Lemma 2 (`thm:Ds_max`), slot/universal DistFlow bounds, and Algorithm 1 operators | `\label{eqn:SI}`, `\label{alg:fixed_point}` |
| `SafetyMatrices.lean` | Affine safety sensitivity vectors and matrices (`iub1`, `iub2`, `vub`, `vlb`), stacked `(hbMat, hbVec)`, and linearized `(ldfHbMat, ldfHbVec)` | `\label{eqn:iub_lin}`, `\label{opt:bin_packing_LDF}` |
| `FixedPointBounds.lean` | Variational fixed-point identities, Proposition 1 (`thm:fixed_point` / Appendix B) with positive iterates and voltage floor, monotone convergence (`IsPostFixedVI`), bound-quality sandwich, and Proposition 1 counterexamples | `\label{thm:fixed_point}`, Appendix B |
| `SafetyConstraints.lean` | KCL and polygonal current bounds, lossless upper and loss-compensated lower voltage constraints, `hbMat` per-slot grid-code safety, column positivity, and linearized relaxation | `\label{sec:l_UB}`, `\label{eqn:Hb}` |
| `LinDistFlowComparison.lean` | Section V-C linearized vs. nonlinear DistFlow violation witness and concrete 4-bus Y-tree joint non-vacuity witness | `\label{opt:bin_packing_LDF}`, `\label{fig:CIGRE_HL_violation_LDF}` |
| `SectionIVCounterexamples.lean` | 3-bus negative-entry non-singleton-feasible instance and 2-bus zero-capacity `bfdRawRun` counterexample | `\label{sec:solution}`, `\label{alg:BFD}` |
| `RolloutProcedure.lean` | Zero-floor bridges, Section V-C worst-case slot safety margins (`opt:vi_bounds_I`), and Algorithm 3 end-to-end safety theorems | `\label{opt:vi_bounds_I}`, `\label{alg:procedure_summary}` |
