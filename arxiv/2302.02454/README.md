# On low-depth algorithms for quantum phase estimation (`arXiv:2302.02454`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all theoretical results (Algorithms 1–2, Lemma 1, Theorem 2, Lemma 3, Remark 4, Theorem 5, and Remarks 6–7) from *On low-depth algorithms for quantum phase estimation* by Hongkang Ni, Haoya Li, and Lexing Ying, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 4's empirical numerical simulations on the 8-site transverse field Ising model (Figures 5–6) are computational experiments and are not formalized as theorems.

## Source & Attribution

- **Title**: *On low-depth algorithms for quantum phase estimation*
- **Author(s)**: Hongkang Ni, Haoya Li, Lexing Ying
- **Copyright**: Copyright © 2023 Hongkang Ni, Haoya Li, Lexing Ying (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02454 (`arXiv:2302.02454v4`); DOI: https://doi.org/10.22331/q-2023-11-06-1165
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

For a unitary operator $U \in \mathbb{C}^{M \times M}$ with target eigenstate $|\psi_0\rangle$ of eigenvalue $e^{i\lambda_0}$ and an inexact initial state $|\psi\rangle$ having squared overlap $p_0 = |\langle\psi_0|\psi\rangle|^2 > 1 - \delta$, the paper proves two main results using only a single ancilla qubit via Hadamard test circuits for $U^{2^j}$:

1. **Robust Phase Estimation (Algorithm 1, Lemma 1, Theorem 2):** Whenever $\delta < 2\sqrt{3} - 3$ (so $p_0 > 4 - 2\sqrt{3} \approx 0.536$), iterative phase pruning outputs $\theta_J$ satisfying $|\theta_J - \lambda_0|_{2\pi} < \frac{\pi}{3}\varepsilon$ with probability strictly greater than $1 - \eta$, using maximal circuit runtime $T_{\mathrm{max}} = \mathcal{O}(\varepsilon^{-1})$ and total runtime $T_{\mathrm{total}} = \mathcal{O}(\varepsilon^{-1}(\log(\eta^{-1}) + \log\log(\varepsilon^{-1})))$.
2. **Large-Overlap Low-Depth Algorithm (Algorithm 2, Lemma 3, Remark 4, Theorem 5, Remarks 6–7):** Introducing an additional prefactor $\xi \in \bigl(\frac{3}{\pi}\arcsin((1-\delta)^{-1}\delta),\, 1\bigr)$ shrinks the maximum dyadic level to $J = \lceil\log_2(\xi/\varepsilon)\rceil$, achieving the same strict probability guarantee $> 1 - \eta$ with $T_{\mathrm{max}} = \mathcal{O}(\xi\varepsilon^{-1})$ and $T_{\mathrm{total}} = \mathcal{O}\bigl(\frac{\xi\varepsilon^{-1}}{\beta(\delta,\xi)^2}(\log(\eta^{-1}) + \log\log(\varepsilon^{-1}))\bigr)$. As $\delta \to 0^+$, the lower threshold satisfies $\frac{3}{\pi}\arcsin((1-\delta)^{-1}\delta) = \Theta(\delta)$ (Remark 4), so choosing $\xi = \Theta(\delta)$ reduces $T_{\mathrm{max}}$ to $\mathcal{O}(\delta\varepsilon^{-1})$ at total cost $\mathcal{O}(\delta^{-1}\varepsilon^{-1}(\log(\eta^{-1}) + \log\log(\varepsilon^{-1})))$ (Remark 6).

## Modules

- [`Papers/arxiv_2302_02454/`](Papers/arxiv_2302_02454/): package entry point re-exporting all submodules.
- [`Papers/arxiv_2302_02454/Angle.lean`](Papers/arxiv_2302_02454/Angle.lean): modulo-$2\pi$ angular distance `angleNorm` (via `Real.Angle` / `AddCircle (2 * π)`), equivalence with $\pi - |(\theta \bmod 2\pi) - \pi|$, the geometric disk-to-angle lemma `ne_zero_and_angleNorm_sub_arg_lt`, candidate sets `candidate`, unique-minimizer pruning step `pruningStep_unique_min`, and inductive loop accuracy `pruningLoop_accuracy`.
- [`Papers/arxiv_2302_02454/HadamardTest.lean`](Papers/arxiv_2302_02454/HadamardTest.lean): squared overlap `overlap`, spectral perturbation bound `inner_unitaryPow_sub_overlap_le` and eigenbasis expansion `inner_unitaryPow_eq_sum_eigenbasis`, explicit 1-ancilla Hadamard test unitaries (`hadamardTestRealUnitary`, `hadamardTestImagUnitary`) built on `Cslib.Quantum`, Born-rule unbiasedness (`hadamardTestRealPMF_expect`, `hadamardTestImagPMF_expect`), strict Bernoulli Hoeffding concentration (`pi_bernoulli_abs_sub_ge_lt`), and complex level estimator tail bound (`hadamardLevelPMF_prob_ge_lt`).
- [`Papers/arxiv_2302_02454/RPE.lean`](Papers/arxiv_2302_02454/RPE.lean): shared RPE distribution `rpePMF` and concentration/runtime infrastructure, tolerance `alpha`, **Lemma 1** (`lemma_1`, `lemma_1_mem_Ioo_mod`, `lemma_1_eigenbasis`), **Algorithm 1** (`alg1Levels`, `alg1Samples`, `alg1PMF`, `alg1MaxRuntime`, `alg1TotalRuntime`), and **Theorem 2** (`theorem_1_prob`, `theorem_1_maxRuntime`, `theorem_1_totalRuntime`, `theorem_1_maxRuntime_isBigO`, `theorem_1_totalRuntime_isBigO`, `theorem_1`).
- [`Papers/arxiv_2302_02454/LargeOverlap.lean`](Papers/arxiv_2302_02454/LargeOverlap.lean): threshold `xiLowerBound`, tolerance `beta`, **Lemma 3** (`lemma_2`, `lemma_2_mem_Ioo_mod`), **Remark 4** (`remark_1_bounds`, `remark_1_isTheta`), **Algorithm 2** (`alg2Levels`, `alg2Samples`, `alg2PMF`, `alg2MaxRuntime`, `alg2TotalRuntime`), **Theorem 5** (`theorem_2_prob`, `theorem_2_maxRuntime`, `theorem_2_totalRuntime`, `theorem_2_maxRuntime_isBigO`, `theorem_2_totalRuntime_isBigO`, `theorem_2`), **Remark 6** (`remark_2_tradeoff`), **Remark 7** (`remark_3_relative_overlap`), and a concrete 2-state inexact-overlap non-vacuity witness (`witness_nonvacuous`, $p_0 = 99/100$).

## Source Correspondence

| Source item | Lean declaration(s) in `Papers.arxiv_2302_02454` |
| :--- | :--- |
| Section 2 angular norm $\|\theta\|_{2\pi}$ | `angleNorm`, `angleNorm_eq_pi_sub_abs_mod` |
| Figure 1 Hadamard test circuits (Section 1) | `hadamardTestRealUnitary`, `hadamardTestImagUnitary`, `hadamardTestRealPMF_toReal`, `hadamardTestImagPMF_toReal` |
| Algorithm 1 (Section 2) | `alg1Levels`, `alg1Samples`, `alg1PMF`, `alg1MaxRuntime`, `alg1TotalRuntime` |
| Lemma 1 (Section 2) | `alpha`, `alpha_pos_iff`, `lemma_1`, `lemma_1_mem_Ioo_mod`, `lemma_1_eigenbasis` |
| Theorem 2 (Section 2) | `theorem_1_prob`, `theorem_1_maxRuntime`, `theorem_1_totalRuntime`, `theorem_1_maxRuntime_isBigO`, `theorem_1_totalRuntime_isBigO`, `theorem_1` |
| Algorithm 2 (Section 3) | `alg2Levels`, `alg2Samples`, `alg2PMF`, `alg2MaxRuntime`, `alg2TotalRuntime` |
| Lemma 3 (Section 3) | `xiLowerBound`, `beta`, `beta_pos`, `lemma_2`, `lemma_2_mem_Ioo_mod` |
| Remark 4 (Section 3) | `remark_1_bounds`, `remark_1_isTheta` |
| Theorem 5 (Section 3) | `theorem_2_prob`, `theorem_2_maxRuntime`, `theorem_2_totalRuntime`, `theorem_2_maxRuntime_isBigO`, `theorem_2_totalRuntime_isBigO`, `theorem_2` |
| Remark 6 (Section 3) | `remark_2_tradeoff` |
| Remark 7 (Section 3) | `remark_3_relative_overlap` |

*Note:* In the compiled paper, lemmas, theorems, and remarks share a single sequential counter (Lemma 1, Theorem 2, Lemma 3, Remark 4, Theorem 5, Remark 6, Remark 7), whereas the Lean declaration names (`theorem_1`, `lemma_2`, `theorem_2`, `remark_1_*`, `remark_2_*`, `remark_3_*`) follow per-environment numbering.

## Upstream Libraries Used

- **Mathlib**: `Real.Angle` / `AddCircle`, `Complex.arg`, `Matrix.unitaryGroup`, `EuclideanSpace`, `OrthonormalBasis`, `Real.logb`, `Real.arcsin`, `Asymptotics.IsBigO` / `Asymptotics.IsTheta`, and `PMF`.
- **CslibFrontier**: `Cslib.Quantum.unitaryEquiv`, `Cslib.Quantum.ket`, `Cslib.Quantum.measure`, `Cslib.Quantum.Gate.hadamardMatrix`, `Cslib.Probability.PMF.pi`, and `Cslib.Probability.PMF` event/product lemmas.
