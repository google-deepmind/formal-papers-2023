# Virtual Quantum Markov Chains (`arXiv:2312.02031v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yu-Ao Chen, Chengkai Zhu, Keming He, Mingrui Jing, and Xin Wang, *Virtual Quantum Markov Chains* (`arXiv:2312.02031v2`, published DOI `10.1109/tit.2025.3568128`).

## Source & Attribution

- **Title**: *Virtual Quantum Markov Chains*
- **Author(s)**: Yu-Ao Chen, Chengkai Zhu, Keming He, Mingrui Jing, Xin Wang
- **Copyright**: Copyright © 2025 Yu-Ao Chen, Chengkai Zhu, Keming He, Mingrui Jing, Xin Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02031v2 (`arXiv:2312.02031v2`); DOI: https://doi.org/10.1109/tit.2025.3568128; IEEE Transactions on Information Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, theorems, structural examples, semidefinite-programming dualities, sharp repairs, and counterexample disproofs in `Papers.arxiv_2312_02031` (as well as the supporting reusable library modules `PaperLib.InformationTheory.QuantumChannel.HermitianPreserving` and `PaperLib.Analysis.Matrix.TraceNormDuality`) are formalized and machine-checked **strictly under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms and no `sorry`s.

**Important scope notice**: **Proposition 3** in `arXiv:2312.02031v2` (additivity of virtual non-Markovianity under tensor products) does not hold in full generality as stated and is formally **refuted** by public counterexample theorems under standard Lean axioms (alongside standing-hypothesis non-vacuity theorems, general subadditivity, and sharp repaired additivity conditions). In addition, local statement discrepancies in **Eq. (36)**, **Example 1** ($p = 1$ linear-independence remark), and **Eq. (66) / Appendix C (Eqs. (S12)–(S14))** are formally witnessed and repaired; see [Formalization Notes](#formalization-notes) for full mathematical details.

## Formalization Overview & Module Map

### Supporting Reusable Library Modules

- `PaperLib.InformationTheory.QuantumChannel.HermitianPreserving`: `QuantumInformation.IsHermitianPreserving`, `QuantumInformation.IsHPTP`, Choi–Jamiołkowski characterizations (`isHPTP_iff_choiMatrix`), left partial-trace action (`CStarMatrix.apply_eq_partialTraceLeft_transpose_mul_choi`), and CPTP difference decomposition (`exists_quantumChannel_sub_decomposition`).
- `PaperLib.Analysis.Matrix.TraceNormDuality`: Spectral positive/negative part decomposition, Schatten–Hölder inequality (`Matrix.norm_trace_mul_le_opNorm_mul_traceNorm`), and semidefinite variational duality for trace norm and half trace norm (`Matrix.IsHermitian.sInf_re_trace_eq_half_traceNorm_of_trace_zero`, `Matrix.IsHermitian.sSup_re_trace_mul_eq_half_traceNorm_of_trace_zero`).

### Paper Modules (`Papers/arxiv_2312_02031/`)

| Module | Contents & Source Correspondence |
| :--- | :--- |
| `Papers/arxiv_2312_02031/` | Root umbrella re-exporting all nine paper modules |
| `Defs.lean` | Subsystem contractions, `condBlockB` ($Q_B^{(ij)}$), `condBlockBC` ($Q_{BC}^{(ij)}$), `thetaB` ($\Theta_{B\mid A}$), `thetaBC` ($\Theta_{BC\mid A}$), `IsVQMC` (Def. 1), `IsQMC` (Eq. (1)), `HasHJPWDecomp` (Eq. (2)), `samplingOverhead` / `expSamplingOverhead` (Def. 2), `approxVQMCDist` (Def. 3) |
| `Characterization.lean` | Theorem 1 (`isVQMC_iff_ker_thetaB_le_ker_thetaBC`), linear-independence corollary (`isVQMC_of_linearIndependent_condBlockB`), Remark 1 (`isVQMC_tfae`), Proposition S1 (`isVQMC_of_isQMC`, `isVQMC_of_hasHJPWDecomp`), Proposition S2 (`isVQMC_of_isClassicalMarkovChain`), and classical-on-$C$ counterexample + sharp characterization (`prop3_disproof_classicalOnC_not_all_vqmc`, `prop3_nonvacuous_classicalOnC`, `isVQMC_iff_of_classicalOnC`, matching Remark 3) |
| `Examples.lean` | Maximally mixed QMC, Proposition 2 non-convexity (`not_convex_setOf_isVQMC`), generalized W state + repaired Choi matrix (Eq. (36)) + Eq. (36) erratum witness, GHZ non-VQMC, Example 1 (`isVQMC_depolarizedW`) + block/linear-independence witness (`depolarizedW_offDiag_erratum`), Example 2 (`not_isVQMC_depolarizedGHZ`), Example 3 (`not_isVQMC_ghzMixW_iff`) |
| `ExampleQCMI.lean` | Quantum conditional mutual information (`quantumCMI`, `quantumCMIBits`) and Example 4 (`psi1State`, `psi2State`, `not_isVQMC_psi1State`, `isVQMC_psi2State`, `quantumCMI_psi1State_eq_psi2State`, `quantumCMIBits_psi1State_bounds`) |
| `SamplingOverhead.lean` | Sampling-overhead primal/dual SDPs (Eq. (58) and Appendix B Eqs. (S8a)–(S8f), (S11)), exact equivalence with QPD overhead, equality-trace dual equivalence (`samplingDualEqObjectiveSet_eq`), and weak duality (`samplingSDP_weak_duality`) |
| `SamplingOverheadDuality.lean` | Slater strong duality (`samplingDualOpt_eq_expSamplingOverhead`), optimal QPD attainment (`exists_optimal_qpd_of_isVQMC`), and zero-overhead characterization (`samplingOverhead_eq_zero_iff_isQMC`) |
| `SamplingOverheadTensor.lean` | Tensor-product subadditivity (`samplingOverhead_tripartiteTensor_le`), sharp QMC/symmetric-dual additivity theorems, Proposition 3 strict subadditivity witness (`prop4_strict_subadditivity_exists`), disproof (`prop4_disproof_samplingOverhead_not_additive`), and non-vacuity (`prop4_nonvacuous_samplingOverhead`) |
| `ApproximateVQMC.lean` | Hölder observable bound Eq. (65) (`abs_trace_observable_sub_le`, `abs_trace_observable_sub_le_approxVQMCDist`), corrected approximate-VQMC primal/dual SDPs, `approxPrimalOpt_eq_half_approxVQMCDist`, weak duality, Slater strong duality (`approxDualOpt_eq_approxPrimalOpt`), and HPTP attainment (`exists_optimal_hptp_approxVQMCDist`) |
| `ApproximateVQMCErrata.lean` | Witnesses for Eq. (66) / Appendix C Eqs. (S12)–(S14): missing `S ≥ 0` collapse (`printedApproxPrimalOpt_eq_zero`), missing `R ≥ 0` dual unboundedness (`printedApproxDual_unbounded_above`), and 3-qubit GHZ factor-of-2 witness (`approxVQMCDist_approxGHZState`, `approxPrimalOpt_approxGHZState`, `approxPrimalOpt_ne_approxVQMCDist_approxGHZState`) |

## Formalization Notes

- **Sampling-complexity remark (Section 3, `arXiv:2312.02031v2`)**: The inequality $S \ge 2\gamma^2 \log(2/\delta)/\epsilon^2$ is an inline prose application of Hoeffding's inequality rather than a formal theorem in the paper.
- **Example 4 conditional mutual information (`arXiv:2312.02031v2`, Section 2)**: `Matrix.vonNeumannEntropy` uses natural logarithms, whereas `arXiv:2312.02031v2` writes $I(A:C|B)_{\psi_1} = I(A:C|B)_{\psi_2} = h_2(\frac{1}{2} + \frac{\sqrt{5}}{6})$. Both exact equality in arbitrary base (`quantumCMI_psi1State_eq_psi2State`) and the base-2 numerical bounds $0.55 < I_{\text{bits}}(A:C|B)_{\psi_1} < 0.5501$ (`quantumCMIBits_psi1State_bounds`) are proved.
- **Minor notation slips (`arXiv:2312.02031v2`)**: In the GHZ state, Example 2, and Example 4 discussions, $\mathbf{c} \in \mathbb{C}^{1 \times 4}$ is written instead of the column vector space $\mathbb{C}^{4 \times 1}$ from Eq. (7). In Proposition S1 (Appendix A), the identity factor on $\mathcal{H}_{b^L}$ is occasionally printed as $I_{b^R}$.
- **Classical-on-$C$ states (Remark 3 in `arXiv:2312.02031v2`)**: In `arXiv:2312.02031v2`, the authors removed the earlier v1 proposition on classical-on-$C$ states and replaced it with Remark 3 (noting that classicality does not imply VQMC, exemplified by $\rho = \frac{1}{2}(|000\rangle\langle 000| + |101\rangle\langle 101|)$). The Lean formalization in `Characterization.lean` includes the explicit counterexample (`Papers.arxiv_2312_02031.prop3_disproof_classicalOnC_not_all_vqmc`), non-vacuity (`Papers.arxiv_2312_02031.prop3_nonvacuous_classicalOnC`), and the sharp necessary-and-sufficient condition for classical-on-$C$ states (`Papers.arxiv_2312_02031.isVQMC_iff_of_classicalOnC`).
- **Figures (`figure/`)**: `recovery_frame.pdf` (`fig:setting`) illustrates the Definition 1 QPD recovery setup; `MixingW.pdf` (`fig:mixing_w_and_other_states`), `hptp_vs_cptp_depghz.pdf` (`fig:hptp_vs_cptp_depghz`), and `LvsHPTP.pdf` (`fig:LvsHPTP`) display numerical SDP plots matching Examples 1–3 and Section 4.

This document records mathematical statement discrepancies and local equation typos found while formalizing Yu-Ao Chen, Chengkai Zhu, Keming He, Mingrui Jing, and Xin Wang, *Virtual Quantum Markov Chains* (`arXiv:2312.02031v2`, published DOI `10.1109/tit.2025.3568128`). Every item below targets compiled `main.tex` (`arXiv:2312.02031v2`) and is backed by public, `sorry`-free Lean 4 theorems proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Proposition 3: Sampling overhead is subadditive, not generally additive (`main.tex:655-705`, `arXiv:2312.02031v2`)

- **Compiled source claim (Proposition 3, `main.tex:655-705`)**: Proposition 3 states that for any two VQMCs $\rho_{ABC}$ and $\sigma_{\hat{A}\hat{B}\hat{C}}$, the optimal sampling overhead is additive: $\nu(\rho_{ABC} \otimes \sigma_{\hat{A}\hat{B}\hat{C}}) = \nu(\rho_{ABC}) + \nu(\sigma_{\hat{A}\hat{B}\hat{C}})$.
- **Discrepancy**: In the dual proof, the tensor construction $\widetilde{K} = K_1 \otimes K_2$ with $\widetilde{M}, \widetilde{N}$ computes $\operatorname{Tr}(\widetilde{M}) = \frac{1}{2}(\operatorname{Tr} N_1 \operatorname{Tr} N_2 + \operatorname{Tr} M_1 \operatorname{Tr} M_2) = 1$, omitting the cross terms $\frac{1}{2}\operatorname{Tr}(\operatorname{Tr}_A(K_1 \rho_{AB}^{T_B}))\operatorname{Tr}(N_2 - M_2)$ and $\frac{1}{2}\operatorname{Tr}(\operatorname{Tr}_{\hat{A}}(K_2 \sigma_{\hat{A}\hat{B}}^{T_{\hat{B}}}))\operatorname{Tr}(N_1 - M_1)$. When the dual-optimal witnesses violate $M_i = N_i$ or have non-traceless contractions, $(\widetilde{K}, \widetilde{M}, \widetilde{N})$ fails the trace constraints, and strict subadditivity $\nu(\rho \otimes \rho) < 2\nu(\rho)$ can occur even for diagonal VQMCs.
- **Counterexample (`Papers.arxiv_2312_02031.prop4_strict_subadditivity_exists`, `Papers.arxiv_2312_02031.prop4_disproof_samplingOverhead_not_additive`)**: For the classical (diagonal) tripartite VQMC state $\rho$ on `Fin 2 × (Fin 3 × Fin 2)` defined by `diagScaled (8⁻¹) pNum` (`pNum` summing to `8` over `(a, (b, c))` in `SamplingOverheadTensor.lean`), explicit primal and dual SDP certificates establish:
  - $2^{\nu(\rho)} \ge \frac{15}{7}$ (via dual feasible `(kNum / 7, m2Num / 56, n2Num / 56)`), so $2^{\nu(\rho)} \cdot 2^{\nu(\rho)} \ge \frac{225}{49} \approx 4.5918$;
  - $2^{\nu(\rho \otimes \rho)} \le \frac{13}{3} \approx 4.3333 < \frac{225}{49}$ (via primal feasible `(l1Num / 9, l2Num / 9)`).
  Hence $\nu(\rho \otimes \rho) < 2 \nu(\rho)$, refuting general additivity.
- **Non-vacuity and sharp repairs**:
  - `Papers.arxiv_2312_02031.prop4_nonvacuous_samplingOverhead`: exhibits genuine VQMCs on `Fin 2 × (Fin 3 × Fin 2)` satisfying $\nu(\rho \otimes \sigma) = \nu(\rho) + \nu(\sigma)$.
  - `Papers.arxiv_2312_02031.samplingOverhead_tripartiteTensor_le`: proves universal subadditivity $\nu(\rho \otimes \sigma) \le \nu(\rho) + \nu(\sigma)$ for all VQMCs.
  - `Papers.arxiv_2312_02031.samplingOverhead_tripartiteTensor_eq_of_symmetric_dual`, `Papers.arxiv_2312_02031.samplingOverhead_tripartiteTensor_eq_of_isQMC_right`, and `Papers.arxiv_2312_02031.samplingOverhead_tripartiteTensor_eq_of_isQMC_left`: prove exact additivity when both factors admit symmetric dual optimizers ($M_i = N_i \ge 0$) or when either factor is a QMC.
- **Downstream results not formalized (depend on Proposition 3)**: None (Section 4 and the remaining results do not depend on Proposition 3).

---

### 2. Local Equation and Example Discrepancies (Witnessed and Repaired)

### 2.1 Eq. (36): Typo in the third term of the generalized W-state Choi matrix (Section 2, `arXiv:2312.02031v2`)

- **Compiled source expression (Eq. (36))**: The third term of $J_{\mathscr{R}}$ is printed as
  $$\frac{|1\rangle\langle 0| \otimes Q_{BC}^{(01)}}{\sqrt{\alpha_0(1 - \alpha_0 - \alpha_1)}},$$
  with $\alpha_0$ in the square-root denominator instead of $\alpha_1$.
- **Counterexample (`Papers.arxiv_2312_02031.printedGeneralizedWChoi_not_isSelfAdjoint`, `Papers.arxiv_2312_02031.printedGeneralizedWChoi_quarter_half_not_isSelfAdjoint`)**: Because $Q_{BC}^{(01)} = \sqrt{\alpha_1(1 - \alpha_0 - \alpha_1)} |01\rangle\langle 00| + \cdots$ (from Eq. (32) `Eq:Wstate`), the printed Choi matrix fails to be Hermitian whenever $\alpha_0, \alpha_1, 1 - \alpha_0 - \alpha_1 > 0$ and $\alpha_0 \neq \alpha_1$ (explicitly witnessed at $\alpha_0 = \frac{1}{4}$, $\alpha_1 = \frac{1}{2}$).
- **Repair**: Replacing $\alpha_0$ by $\alpha_1$ in the denominator (`generalizedWChoi` in `Examples.lean`) yields a self-adjoint, partial-trace-identity Choi matrix (`isHPTP_generalizedWRecoveryMap`) whose HPTP map recovers $\rho_{ABC}$ (`generalizedWRecoveryMap_recovers`).

### 2.2 Example 1 (`exm:W_I`): Linear-independence remark at $p = 1$ (Section 2, `arXiv:2312.02031v2`)

- **Compiled source prose (`exm:W_I`)**: In `arXiv:2312.02031v2`, the displayed off-diagonal blocks $Q_{BC}^{(01)}, Q_{BC}^{(10)}, Q_B^{(01)}, Q_B^{(10)}$ of $W(p) = (1-p)|W\rangle\langle W| + \frac{p}{8} I_8$ are already printed with $(1-p)/3$; however, the concluding prose remark asserts that $\{Q_B^{(ij)}\}$ is linearly independent for all $p \in [0, 1]$, omitting the $p < 1$ caveat (at $p = 1$, $Q_B^{(01)} = Q_B^{(10)} = 0$).
- **Counterexample and repair**: `Papers.arxiv_2312_02031.depolarizedW_offDiag_erratum` establishes the exact $(1-p)/3$ off-diagonal entries and the linear dependence at $p = 1$; `Papers.arxiv_2312_02031.isVQMC_depolarizedW` proves that the statement of Example 1 itself holds for all $p \in [0, 1]$ (via linear independence for $p < 1$ and via $W(1) = \frac{1}{8}I_8$ being a QMC at $p = 1$).

### 2.3 Eq. (66) and Appendix C (Eqs. (S12)–(S14)): Approximate-VQMC SDP constraints and factor-of-2 normalization (`arXiv:2312.02031v2`)

- **Missing positivity constraint $R_{ABC} \ge 0$ in Eq. (66) dual**: Whereas Appendix C Eq. (S14) explicitly displays $\max_{R_{ABC} \ge 0, P_B}$ in the subscript, the main-text Eq. (66) dual omits $R_{ABC} \ge 0$. Without $R_{ABC} \ge 0$, the dual objective is unbounded above, witnessed explicitly on `approxDiagNonVQMC` $= \frac{1}{2}|000\rangle\langle 000| + \frac{1}{2}|101\rangle\langle 101|$ (`Papers.arxiv_2312_02031.printedApproxDual_unbounded_above`). Note that `arXiv:2312.02031v2` already includes $S_{ABC} \ge 0$ in both the main-text primal (Eq. (66)) and Appendix C (Eq. (S12)); `Papers.arxiv_2312_02031.printedApproxPrimalOpt_eq_zero` additionally witnesses that omitting $S_{ABC} \ge 0$ would collapse the primal infimum to $0$ for every tripartite density matrix.
- **Factor-of-2 discrepancy in both Eq. (66) and Appendix C Eqs. (S12)–(S14)**: Even with both $S_{ABC} \ge 0$ and $R_{ABC} \ge 0$ present, the SDP $\min\{\operatorname{Tr}(S) : S \ge 0,\, S \ge \rho - \sigma,\, \operatorname{Tr}_{B'C}(J) = I_B\}$ computes $\frac{1}{2}\varepsilon = \frac{1}{2}\min_{\mathscr{M} \in \mathrm{HPTP}}\|\mathscr{M}(\rho_{AB}) - \rho_{ABC}\|_1$, rather than $\varepsilon$ (`Papers.arxiv_2312_02031.approxPrimalOpt_eq_half_approxVQMCDist` and `Papers.arxiv_2312_02031.approxDualOpt_eq_approxPrimalOpt`), because $\operatorname{Tr}(\Delta_+) = \frac{1}{2}\|\Delta\|_1$ for traceless Hermitian $\Delta$. On the 3-qubit GHZ state `approxGHZState`, `approxVQMCDist_approxGHZState` proves $\varepsilon = 1$ while `approxPrimalOpt_approxGHZState` proves the corrected SDP optimum is $\frac{1}{2}$ (`approxPrimalOpt_ne_approxVQMCDist_approxGHZState`, `printedApproxPrimalOpt_ne_approxPrimalOpt_approxGHZState`, `approxVQMCDist_factor_two_nonvacuous`). To recover $\varepsilon$ directly, either multiply the SDP objective by $2$, or formulate the primal with $S_\pm \ge 0$, $S_+ - S_- = \rho_{ABC} - \sigma_{ABC}$ and objective $\operatorname{Tr}(S_+ + S_-)$ (`Matrix.IsHermitian.sInf_sum_re_trace_eq_traceNorm` in `TraceNormDuality.lean`).

## Verification

```bash
lake build \
  'PaperLib.Analysis.Matrix.TraceNormDuality' \
  'PaperLib.InformationTheory.QuantumChannel.HermitianPreserving'
lake exe runLinter --no-build \
  'PaperLib.Analysis.Matrix.TraceNormDuality' \
  'PaperLib.InformationTheory.QuantumChannel.HermitianPreserving'
lake exe module-system 'Papers.arxiv_2312_02031' \
  'PaperLib.Analysis.Matrix.TraceNormDuality' \
  'PaperLib.InformationTheory.QuantumChannel.HermitianPreserving'
lake exe axioms --module 'Papers.arxiv_2312_02031'
```
