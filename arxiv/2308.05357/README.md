# Quantum-inspired Hash Function Based on Parity-dependent Quantum Walks with Memory

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Quantum-inspired Hash Function Based on Parity-dependent Quantum Walks with Memory*
- **Author(s)**: Qing Zhou, Xueming Tang, Songfeng Lu, Hao Yang
- **Copyright**: Copyright © 2023 Qing Zhou, Xueming Tang, Songfeng Lu, Hao Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05357 (`arXiv:2308.05357v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a Lean 4 formalization of the mathematical constructions, dynamical recurrences, complexity theorems, and exact statistical properties of `arXiv:2308.05357` (*Quantum-inspired Hash Function Based on Parity-dependent Quantum Walks with Memory*, Qing Zhou, Xueming Tang, Songfeng Lu, and Hao Yang). All formalized theorems are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

Sections 4 and 5 of the paper also present empirical numerical experiments on hash outputs over the external Kaggle arXiv abstracts dataset (Tables 1–3 and Figs. 1–6); those dataset-dependent simulation measurements are empirical evaluations outside theorem formalization, whereas every analytical definition, algebraic identity, theoretical distribution, numerical table from Eq. (7), divergence property, and complexity bound in Sections 2–6 is proved in Lean 4.

## Modules

- [`Papers/arxiv_2308_05357/`](Papers/arxiv_2308_05357/): Top-level umbrella re-exporting all submodules.
- [`Papers/arxiv_2308_05357/Defs.lean`](Papers/arxiv_2308_05357/Defs.lean): Section 2–3 definitions (coin operator `C(θ)`, parity predicate `ifeven`, general `m`-step and embedded `(s₀, s₁)`-step direction-determine permutations and unitaries, shift operators on `ℤ` and `ZMod n`, controlled evolution unitaries `U_{msg}`, QHFM-P parameters and hash function `qhfmHash`, Section 6 basis encoding `basisToFin8`, and the concrete `QHFM-P-296` / `QHFM-P-264` instances).
- [`Papers/arxiv_2308_05357/Dynamics.lean`](Papers/arxiv_2308_05357/Dynamics.lean): Coin symmetry/determinant, exact `(1, 2)`-specialization of the general `(s₀, s₁)`-step model to the 1- and 2-step focus model, probability normalization laws, Section 6 basis expansion (Eq. (11)), all 8 rows × 3 columns of Table 4, the QW2M-P amplitude recurrence (Eq. (12)) and QW1M-P recurrence, full equivalence between fast classical simulation and the `8n × 8n` unitary evolution, and a concrete 1-step sensitivity witness on `QHFM-P-296`.
- [`Papers/arxiv_2308_05357/Complexity.lean`](Papers/arxiv_2308_05357/Complexity.lean): Instrumented `Cslib.Algorithms.Lean.TimeM` classical implementation proving exact 16-multiplication / 8-addition node updates, `24n` basic operations per walk step, exact correctness `(qhfmHashM P msg).ret = qhfmHash P msg`, and asymptotic `O(M · L)` time and `O(L)` working-space bounds (`Asymptotics.IsBigO`).
- [`Papers/arxiv_2308_05357/Statistics.lean`](Papers/arxiv_2308_05357/Statistics.lean): Section 4–5 diffusion/confusion and uniform-distribution indicators (`Mathlib.InformationTheory.Hamming.hammingDist`), exact double-counting identity `T̄ = N · P` and scaling `ΔP = ΔB / L`, theoretical binomial byte-collision model (`ProbabilityTheory.binomial`) with exact verification of the 296-bit (`{8652, 1255, 89, 4, 0, ...}`) and 264-bit (`{8788, 1137, 71, 3, 0, ...}`) count tables, base-2 Kullback–Leibler and Jensen–Shannon divergences (`InformationTheory.klDiv`, `TauCeti.klDiv_eq_ofReal_sum_log_singleton`), exact uniform expected byte difference `21845 / 256 ≈ 85.33` (`Cslib.Probability.PMF.uniformOfFintype`), and end-to-end witnesses on `QHFM-P-296`.

## Correspondence with `main.tex`

| Paper Reference (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2308_05357.*`) |
| :--- | :--- |
| §2, Eq. (1) (`main.tex:58–64`) | `coinMatrix`, `coinUnitary`, `coinMatrix_mem_unitaryGroup`, `coinMatrix_mul_self`, `coinMatrix_conjTranspose`, `coinMatrix_transpose`, `coinMatrix_det` |
| §2, Eq. (2) (`main.tex:66–72`) | `ifeven`, `ifeven_eq_sum`, `dirDeterminePerm` |
| §2, Eq. (3) (`main.tex:73–76`) | `lineShiftPerm`, `cycleShiftPerm`, `shiftPerm`, `shiftUnitary` |
| §2, Eq. (4) (`main.tex:80–86`) | `dirDetermineEmbeddedPerm`, `dirDetermineEmbeddedUnitary`, `generalStepUnitary`, `generalEvolutionUnitary` |
| §2, Eqs. (5)–(6) & `D^{(0)}, D^{(1)}` (`main.tex:88–97`) | `dirPermZero`, `dirPermOne`, `dirDetermineEmbedded_one_two`, `dirDetermineEmbedded_two_two`, `stepUnitary`, `evolutionUnitary`, `generalEvolutionUnitary_one_two_eq`, `evolutionUnitary_append` |
| §3, Steps 1–3 (`main.tex:104–109`) | `QHFMParams`, `initialState`, `norm_initialState`, `finalState`, `norm_finalState`, `posProb`, `sum_posProb_finalState`, `posPMF`, `posPMF_apply`, `blockVal`, `blockBits`, `qhfmHash` |
| §4, `QHFM-P-296` & `QHFM-P-264` (`main.tex:114`) | `qhfmP296Params`, `qhfmP264Params`, `qhfmP296_output_len`, `qhfmP264_output_len`, `qhfmP296_oneStep_sensitivity` |
| §4.2–4.3, `B̄, P, ΔB, ΔP, T̄, ΔT` (`main.tex:140–184, 282`) | `changedBitCount`, `meanChangedBits`, `meanChangedProb`, `stdChangedBits`, `stdChangedProb`, `compositeDC`, `flippedExpCount`, `meanFlippedExps`, `stdFlippedExps`, `sum_changedBitCount_eq_sum_flippedExpCount`, `meanFlippedExps_eq_mul_meanChangedProb`, `stdChangedProb_eq_div` |
| §4.4, Eq. (7) & count tables (`main.tex:220–229`) | `byteCount`, `hitBinomialPMF`, `hitBinomialPMF_toReal_eq_binomial`, `theoreticalHitCount`, `theoreticalHitCount_296_le_three`, `theoreticalHitCount_296_ge_four`, `theoreticalHitCount_264_le_three`, `theoreticalHitCount_264_ge_four` |
| §4.4, Eq. (8) & KL asymmetry (`main.tex:231–235`) | `klDivBits`, `klDivBits_eq_ofReal_sum_logb`, `klDivBits_ne_top_of_pos`, `klDivBits_eq_top_of_zero_right`, `klDivBits_eq_zero_iff`, `hitBinomial_klDiv_asymmetry_296` |
| §4.4, Eq. (9) & `d̄_{byte}^t = 85.33` (`main.tex:237–241`) | `meanAbsByteDiff`, `expected_abs_diff_uniform_fin`, `expected_abs_diff_uniform_byte` |
| §5, Eq. (10), `D_{JS}` (`main.tex:277–280`) | `midpointPMF`, `jsDivBits`, `jsDivBits_comm`, `jsDivBits_self`, `jsDivBits_eq_zero_iff`, `jsDivBits_le_one`, `jsDivBits_ne_top`, `qhfmP296_oneStep_jsDiv_pos_le_one` |
| §6, Eq. (11) & Table 4 (`main.tex:316–338`) | `basisToFin8`, `amp`, `ketXJ`, `state_eq_sum_amp_ketXJ`, `table4_col2`, `table4_col3`, `table4_col4` |
| §6, Eq. (12) & recurrences (`main.tex:340–354`) | `qw2mAmpStep`, `qw1mAmpStep`, `qw2m_amplitude_recurrence`, `qw1m_amplitude_recurrence`, `classicalAmpRun_eq_amp_finalState`, `posProb_finalState_eq_classical` |
| §6, `O(ML)` time & `O(L)` space (`main.tex:354–356`) | `ArithCost`, `qw2mNodeStepM_time`, `qw1mNodeStepM_time`, `classicalStepM_time`, `qhfmHashM`, `qhfmHashM_ret`, `qhfmHashM_time`, `qhfmHashM_totalOps`, `oneStep_totalOps_isBigO`, `qhfm_time_isBigO`, `qhfm_space_isBigO` |

## Upstream Libraries Used

- **`Mathlib`**: `EuclideanSpace`, `Matrix.unitaryGroup`, `Matrix.kronecker`, `Equiv.Perm.permMatrix`, `ZMod`, `hammingDist`, `InformationTheory.klDiv`, `ProbabilityTheory.binomial`, `Asymptotics.IsBigO`.
- **`TauCeti`**: `TauCeti.klDiv_eq_ofReal_sum_log_singleton`.
- **`Cslib`**: `Cslib.Algorithms.Lean.TimeM`, `Cslib.Probability.PMF.uniformOfFintype`.
- **`CslibFrontier`**: `Cslib.Quantum.ket`, `Cslib.Quantum.measureProb`, `Cslib.Quantum.measure`, `Cslib.Quantum.unitaryEquiv`.
