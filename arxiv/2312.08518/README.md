# A Rigorous Mathematical Theory for Topological Phases and Edge Modes in Spring-Mass Mechanical Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2312.08518` by Ridvan Ozdemir and Junshan Lin.

## Overview

This formalization establishes the mathematical theory of topological phases and interface edge modes for one-dimensional dimer and two-dimensional honeycomb spring-mass mechanical systems under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **1D Bloch Dispersion, Argument Bounds, and Zak Phase** ([`ArgAndZak.lean`](Papers/arxiv_2312_08518/ArgAndZak.lean)):
   - Dispersion relation, normalized Bloch eigenvectors $v_\pm(\mu)$, and band gap $I(\gamma) = (\sqrt{2(1 - |\gamma|)}, \sqrt{2(1 + |\gamma|)})$.
   - Sharp argument bounds for $r e^{i\theta} + 1$ split by the sign of $\theta \in (-\pi, \pi)$ (`lemma1_pos_lt`, `lemma1_eq`, `lemma1_pos_gt`, `lemma1_neg_gt`, `lemma1_neg_lt`) together with `lemma1_counterexample` documenting the boundary failures on $[-\pi, \pi]$.
   - Exact evaluation of the continuous Zak phase $\theta^{\mathrm{Zak}} = 0$ for $\gamma > 0$ (`zakPhase_pos_eq_zero`) and $\theta^{\mathrm{Zak}} = \pi$ for $\gamma < 0$ (`zakPhase_neg_eq_pi`), discrete Zak phase evaluations (`discreteZakPhase_pos_eq_zero`, `discreteZakPhase_neg_eq_pi`), the $N = 1$ failure for $\gamma < 0$ (`discreteZakPhase_neg_N1_counterexample`), and convergence $\lim_{N \to \infty} \theta_N^{\mathrm{Zak}} = \theta^{\mathrm{Zak}}$ (`discreteZakPhase_tendsto`).
2. **1D Transfer Matrices and Interface Edge Modes** ([`OneDEdgeModes.lean`](Papers/arxiv_2312_08518/OneDEdgeModes.lean)):
   - Time-harmonic reduction (`periodic1D_harmonic_reduction`, `isJoint1DSolution_of_harmonic`), nonemptiness of the common band gap (`commonBandGap1D_nonempty`), transfer-matrix eigenpair analysis (`transferMatrix1DR_eigen`, `transferMatrix1DL_eigen`), and decay-branch selection (`transferEig1DRPlus_mem_Ioo`, `transferEig1DLPlus_mem_Ioo`).
   - Existence of exponentially decaying interface edge modes whenever $\gamma_L \gamma_R < 0$ (`one_d_main_thm`, `one_d_main_thm_closed`), accompanied by `paperTransferMatrix1DL_counterexample` and `omega_eq_sqrt2_pos_neg_counterexample` addressing the literal $T_L$ sign typo and the $\Omega = 0$ branch for $\gamma_L > 0 > \gamma_R$.
3. **2D Honeycomb Lattice, Dirac Points, and Valley Chern Numbers** ([`HoneycombAndDirac.lean`](Papers/arxiv_2312_08518/HoneycombAndDirac.lean), [`ValleyChern.lean`](Papers/arxiv_2312_08518/ValleyChern.lean)):
   - Direct/reciprocal lattice duality (`latticeVec_inner_recipVec`), 2D Bloch eigenpairs (`honeycombMatrix_eigen`, `honeycombMatrix_eigen_d_eq_zero_pos`, `honeycombMatrix_eigen_d_eq_zero_neg`), Brillouin-zone corner symmetries (`remark_valley_d`), conical Dirac points at $K_1, \dots, K_6$ for $\beta = 0$ (`diracPoint_at_vertices`, `band2DPlus_directional_deriv_K1`, `band2DMinus_directional_deriv_K1`), and band-gap opening for $\beta \neq 0$ (`remark_bandgap`).
   - Gauge invariance of the continuous Berry phase (`remark_gauge_transform`), vanishing total Brillouin-zone Berry phase (`chern_lemma_part1_discrete`, `chern_lemma_part1_continuous`), valley equalities and $C^N_{K_1} = -C^N_{K_4}$ (`chern_lemma_part2_periodicity`, `chern_lemma_part2_of_ne_pi`, `chern_lemma_part2`), exact eigenvector overlap formulas (`weightedInner2D_eigvecPlus_overlap`, `weightedInner2D_eigvecMinus_overlap`), sign determination for $N = 2n \ge 4$ (`chern_lemma_part3`), the $N = 2$ vanishing counterexample (`chern_lemma_N2_counterexample`), and opposite-sign valley Chern numbers across an interface (`remark_opposite_valley_chern`).
4. **2D Projected Band Gap, Transfer Matrices, and Interface Edge Modes** ([`TwoDBandsAndGap.lean`](Papers/arxiv_2312_08518/TwoDBandsAndGap.lean), [`TwoDTransfer.lean`](Papers/arxiv_2312_08518/TwoDTransfer.lean), [`TwoDEdgeModes.lean`](Papers/arxiv_2312_08518/TwoDEdgeModes.lean)):
   - Interface coupling identities (`remark_z_d_rel`), exact projected band edges $\lambda_\pm(k_\parallel)$ (`bandGap2DMinus_eq`, `bandGap2DPlus_eq`, `remark_opp_sign_beta`), and spectral inclusions $\omega_1^2, \omega_2^2 \in (\lambda_-, \lambda_+)$ and $\omega_3^2 < \lambda_- < \lambda_+ < \omega_4^2$ (`omegaSq1_mem_gap`, `omegaSq2_mem_gap`, `omegaSq3_lt_gap`, `omegaSq4_gt_gap`).
   - 2D transfer-matrix eigenpairs (`transferMatrix2DR_eigen`, `transferMatrix2DL_eigen`) and decay-branch classification (`remark_evec_xi`).
   - Unconditional existence of exponentially decaying 2D interface edge modes (`two_d_main_thm`), together with counterexamples `left_bulk_literal_counterexample`, `l1070_counterexample`, and `l1075_counterexample`.

## Modules

- `Papers/arxiv_2312_08518/` — Top-level public umbrella module.
- [`Papers/arxiv_2312_08518/Defs.lean`](Papers/arxiv_2312_08518/Defs.lean) — Shared definitions for the 1D and 2D periodic and interface spring-mass systems.
- [`Papers/arxiv_2312_08518/ArgAndZak.lean`](Papers/arxiv_2312_08518/ArgAndZak.lean) — 1D Bloch eigenpairs, Lemma 1 (`arg`), and Lemma 2 (`Zak_lemma`).
- [`Papers/arxiv_2312_08518/OneDEdgeModes.lean`](Papers/arxiv_2312_08518/OneDEdgeModes.lean) — 1D transfer matrices and Theorem 1 (`one_d_main_thm`).
- [`Papers/arxiv_2312_08518/HoneycombAndDirac.lean`](Papers/arxiv_2312_08518/HoneycombAndDirac.lean) — 2D honeycomb Bloch eigenpairs, Dirac points, and band gap.
- [`Papers/arxiv_2312_08518/ValleyChern.lean`](Papers/arxiv_2312_08518/ValleyChern.lean) — Berry phase gauge transformation and Lemma 3 (`chern_lemma`).
- [`Papers/arxiv_2312_08518/TwoDBandsAndGap.lean`](Papers/arxiv_2312_08518/TwoDBandsAndGap.lean) — 2D projected band edges and gap inclusions for $\omega_1^2, \dots, \omega_4^2$.
- [`Papers/arxiv_2312_08518/TwoDTransfer.lean`](Papers/arxiv_2312_08518/TwoDTransfer.lean) — 2D transfer matrices and decay-branch classification.
- [`Papers/arxiv_2312_08518/TwoDEdgeModes.lean`](Papers/arxiv_2312_08518/TwoDEdgeModes.lean) — Theorem 2 (`two_d_main_thm`) and Section 2.2 counterexamples.

## Formalization Notes

1. **Lemma 1 (`arg`, `paper.tex:181-190`)**: The strict inequalities $\beta < \theta/2$ (for $r < 1$) and $\beta > \theta/2$ (for $r > 1$) do not hold across the full closed interval $\theta \in [-\pi, \pi]$: at $\theta = 0$ both sides equal $0$, on $\theta \in (-\pi, 0)$ the inequalities reverse, and at $(r, \theta) = (1, \pm\pi)$ one has $z + 1 = 0$ (`lemma1_counterexample`). The sharp sign-split statements are formalized in `lemma1_pos_lt`, `lemma1_eq`, `lemma1_pos_gt`, `lemma1_neg_gt`, and `lemma1_neg_lt`.
2. **Lemma 2 (`Zak_lemma`, `paper.tex:215-253`)**: For $\gamma < 0$ and $N = 1$, the adjacent Bloch eigenvector overlaps at $\mu_{-1} = -\pi, \mu_0 = 0, \mu_1 = \pi$ vanish identically (`discreteZakPhase_neg_N1_counterexample`), whereas `discreteZakPhase_neg_eq_pi` holds for all $N \ge 2$ (and `discreteZakPhase_pos_eq_zero` holds for all $N \ge 1$ when $\gamma > 0$).
3. **1D Transfer Matrix $T_L$ and $\Omega = 0$ Branch (`paper.tex:365, 467-475`)**: Entry $(2,2)$ of $T_L$ at `paper.tex:365` is printed as $+(1+\gamma_L)/(1-\gamma_L)$ instead of $-(1+\gamma_L)/(1-\gamma_L)$ (`paperTransferMatrix1DL_counterexample`). Moreover, the $\Omega = 0$ ($\omega = \sqrt{2}$) branch yields a nontrivial decaying mode only when $\gamma_L < 0 < \gamma_R$; for $\gamma_L > 0 > \gamma_R$, $\mathbf{e}_R = \mathbf{0}$ and any decaying $\omega = \sqrt{2}$ ansatz forces $c_1 = c_2 = 0$ (`omega_eq_sqrt2_pos_neg_counterexample`), while an intermediate-value root $\Omega^* \in (0, 2\min(\gamma_L, -\gamma_R))$ furnishes the genuine edge mode in `one_d_main_thm`.
4. **2D Eigenvectors at $d(\kappa) = 0$ (`paper.tex:549`) and Lemma 3 (`chern_lemma`, `paper.tex:658-748`)**: At Dirac corners $d(\kappa) = 0$ with $\beta \neq 0$, one denominator $3 - \lambda_\pm(\kappa)(1 + \beta)$ vanishes; `honeycombMatrix_eigen_d_eq_zero_pos` and `honeycombMatrix_eigen_d_eq_zero_neg` record the complementary eigenvector $[1/\sqrt{1+\beta}, 0]^T$. In `chern_lemma`:
   - The inner product is the mass-weighted Hermitian form $\langle u, v \rangle_{W_\beta} = u^H \mathrm{diag}(1+\beta, 1-\beta) v$ (`weightedInner2D`) from `paper.tex:555-559`.
   - `paper.tex:716` omits the normalization factor $1/(\chi_j \chi_{j+1})$ and multiplies instead of dividing by $|d_j||d_{j+1}|f_j(\beta)$ (`weightedInner2D_eigvecPlus_overlap`, `weightedInner2D_eigvecMinus_overlap`).
   - `paper.tex:725` reverses the inequality direction (`chernRadiusR_lt_one_of_pos`).
   - `paper.tex:745` states $(\pi, 3\pi)$ instead of $(\pi, 2\pi)$, and item (iii) fails for $N = 2$ since $C^2_{K_1} = 0$ identically (`chern_lemma_N2_counterexample`); `chern_lemma_part3` and `chern_lemma_part2` hold for all $N = 2n \ge 4$ and $0 < a r \le 1/10$ under the centered residue `Real.Angle.toReal` $\in (-\pi, \pi]$.
5. **2D Interface Equations and Gap Estimates (`paper.tex:759-783, 975-976, 1057, 1070-1075`)**:
   - `paper.tex:762-763` prints negative Hooke signs $-k(\cdots)$ and $p \ge 1$ indexing instead of $+k(\cdots)$ on bulk $p \ge 2$ (`left_bulk_literal_counterexample`).
   - `paper.tex:783` writes $e^{ik_\parallel q}$ instead of $e^{ik_\parallel a^2 q}$, `paper.tex:975-976` omits $+$ in $\lambda_R + z$ and $\lambda_L + \bar{z}$, and `paper.tex:1057` swaps $1+\beta$ for $1-\beta$ in $\sigma$.
   - The intermediate inequalities in `paper.tex:1070` and `paper.tex:1075` fail on concrete parameter choices (`l1070_counterexample`, `l1075_counterexample`), though $\omega_1^2, \omega_2^2 \in (\lambda_-, \lambda_+)$ holds unconditionally (`omegaSq1_mem_gap`, `omegaSq2_mem_gap`), with $\omega_2^2$ giving the decaying edge mode for $\beta > 0$ and $\omega_1^2$ for $\beta < 0$ (`two_d_main_thm`).

## Source & Attribution

- **Title**: *A rigorous mathematical theory for topological phases and edge modes in spring-mass mechanical systems*
- **Author(s)**: Ridvan Ozdemir, Junshan Lin
- **Copyright**: Copyright © 2023 Ridvan Ozdemir, Junshan Lin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08518 (`arXiv:2312.08518v1`); DOI: https://doi.org/10.1098/rspa.2023.0910; Proceedings of the Royal Society A (Rank #224)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
