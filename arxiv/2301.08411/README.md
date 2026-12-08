# Formalization of *Can Continuous Aperture MIMO Achieve Much Better Performance than Discrete MIMO?* (`arXiv:2301.08411v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhongzhichao Wan, Jieao Zhu, and Linglong Dai, *"Can Continuous Aperture MIMO Achieve Much Better Performance than Discrete MIMO?"* (`arXiv:2301.08411v3`, submitted 2023-01-19, revised 2023-01-31).

## Formalization Notes

All entries below refer to the compiled LaTeX source `continuous_and_discrete.tex` (`arXiv:2301.08411v3`). Each discrepancy is verified by a compiling counterexample on genuine domain carriers in [`WitnessesAndErrata.lean`](Papers/arxiv_2301_08411/WitnessesAndErrata.lean) under standard Lean axioms.

### 1. Sign Reversal in Determinant Series Comparisons (Lemma 2 & Lemma 5 Proof)

- **Compiled location**: `continuous_and_discrete.tex`, Eq. (19) within Lemma 2 (lines 592 and 599) and Lemma 5 proof (lines 994–995 and 1001–1002).
- **Note**: The manuscript writes
  $$d(z) - d_Q(z) = \sum_{n=1}^{\infty} \frac{z^n}{n!} \left( Q_m^n(K_n) - \int_{[a,b]^n} K_n(x_1, \dots, x_n)\,\mathrm{d}x_1 \cdots \mathrm{d}x_n \right),$$
  and similarly writes $V_m^n(g_n) - \int_{[0,l]^{2n}} g_n$ for $d(z) - d_V(z)$ in the proof of Lemma 5. Since $d(z) = 1 + \sum_{n=1}^{\infty} \frac{z^n}{n!} \int K_n$ and $d_Q(z) = 1 + \sum_{n=1}^{\infty} \frac{z^n}{n!} Q_m^n(K_n)$, the difference $d(z) - d_Q(z)$ has the opposite sign $\int K_n - Q_m^n(K_n)$ (and analogously $\int g_n - V_m^n(g_n)$ for $d(z) - d_V(z)$). Subsequent norm and absolute-value estimates in Lemma 3 and Lemma 5 are unaffected.
- **Counterexample (`erratum_lemma2_sign_counterexample`)**: On $X = [0, 1]$ with $K(x, y) = xy$, $m = 1$, $r_0 = 1/2$, $w_0 = 1$, and $z = 1$, the integral operator is rank-one $\langle u, \cdot \rangle u$ with $\|u\|_{L^2}^2 = 1/3$, so $d(1) = 4/3$, $d_Q(1) = 5/4$, and $d(1) - d_Q(1) = 1/12$. All principal minors of order $n \ge 2$ vanish, while for $n = 1$ we have $\int_0^1 K(x, x)\,\mathrm{d}x = 1/3$ and $Q_1^1(K_1) = 1/4$, so the paper's $Q - \int$ series evaluates to $-1/12 \neq 1/12$.
- **Amended formalization**: `MeasureTheory.fredholmDet_sub_nystromDet_eq_tsum`, `lemma2_fredholmDet_sub_rxNystromDet`, `fredholmDet_sub_txRxNystromDet_eq_tsum`, and `appendixA_fredholmDet_sub_nystrom2DDet_eq_tsum` state the signed difference $\int - Q$.

### 2. Omitted Source Power Factor $P$ in Eq. (18)

- **Compiled location**: `continuous_and_discrete.tex`, Section 2.4, Eq. (18) (lines 553 and 560).
- **Note**: Line 542 defines the source covariance $\mathbf{K}_J'' = P \mathbf{I}_{m_1}$ and received correlation $\mathbf{K}_E'' = \mathbf{H} \mathbf{K}_J'' \mathbf{H}^{\mathrm{H}} = P \mathbf{H}\mathbf{H}^{\mathrm{H}}$. In Eq. (18), the first equality $\log(\det(\mathbf{K}_N'' + \mathbf{K}_E'') / \det(\mathbf{K}_N''))$ retains $P$, whereas the second equality omits $P$ in writing
  $$\log\det\!\left(\mathbbm{1}_{i=j} + \frac{\sum_{k=1}^{m_1} G(r_i, s_k) G^*(r_j, s_k)}{n_2 / 2}\right)_{i,j=1}^{m_2}.$$
  Without the factor $P$ in the numerator, $I_2$ does not agree with $\log(\det(\mathbf{K}_N'' + \mathbf{K}_E'')/\det(\mathbf{K}_N''))$ or converge to $I_0$ in Theorem 2 when $P \neq 1$.
- **Counterexample (`erratum_eq18_omitted_power_counterexample`)**: At the physical parameters $l = 2$, $d = 1$, $\lambda = 0.04$, $Z_0 = 120\pi$, $n_0 = 1$, $m_1 = m_2 = 1$, and $P = 2$, the matrix-determinant ratio $I_2 = \log(1 + \frac{2P}{n_2}|G(r_0, s_0)|^2)$ strictly exceeds the formula with $P$ omitted.
- **Amended formalization**: `txRxDiscreteMutualInfo` follows the matrix definition $\log(\det(\mathbf{K}_N'' + \mathbf{K}_E'') / \det(\mathbf{K}_N''))$, and `txRxDiscreteMutualInfo_eq_mimoInstCapacityNats` proves equality with $\log\det(\mathbf{I}_{m_2} + \frac{2P}{n_2}\mathbf{H}\mathbf{H}^{\mathrm{H}})$.

### 3. Off-Diagonal Pointwise Nonnegativity Assertion in Appendix A

- **Compiled location**: `continuous_and_discrete.tex`, Appendix A, line 1304.
- **Note**: While showing that the $n$-th compound kernel $K_n(\mathbf{x}, \mathbf{y}) = \det(K(x_{1i}, x_{2i}, y_{1j}, y_{2j}))_{i,j=1}^n$ is $L^2$-positive definite (`L²PD`), the proof states that $K_n(\mathbf{x}, \mathbf{y}) \ge 0$ for arbitrary $\mathbf{x}, \mathbf{y} \in ((a, b) \times (c, d))^n$, reasoning that $K_n(\mathbf{x}, \mathbf{y})$ is a principal minor determinant of a positive semidefinite correlation matrix. That reasoning only applies on the diagonal $\mathbf{x} = \mathbf{y}$; when $\mathbf{x} \neq \mathbf{y}$, the matrix $(K(x_i, y_j))$ is an off-diagonal submatrix whose determinant need not be nonnegative (nor real-valued in the complex case).
- **Counterexample (`erratum_appendixA_off_diag_nonneg_counterexample`)**: Both continuous Hermitian positive semidefinite autocorrelation kernels $K_{\cos}(p, q) = \cos(p_1)\cos(q_1)$ ($n = 1$, $\mathbf{x} = ((0, 0))$, $\mathbf{y} = ((\pi, 0))$, giving $K_1(\mathbf{x}, \mathbf{y}) = -1 < 0$) and $K_{\mathrm{poly}}(p, q) = 1 + p_1 q_1$ ($n = 2$, $\mathbf{x} = ((1, 0), (0, 0))$, $\mathbf{y} = ((0, 0), (1, 0))$, giving $K_2(\mathbf{x}, \mathbf{y}) = -1 < 0$) satisfy all standing hypotheses of Appendix A while taking negative off-diagonal values.
- **Amended formalization**: `compoundKernel_posSemidef_matrix`, `compoundKernel_L2PD`, and `rectCompoundKernel_L2PD` in [`AppendixA.lean`](Papers/arxiv_2301_08411/AppendixA.lean) directly establish positive semidefiniteness of the compound kernel and $L^2$ positive definiteness via finite-rank PSD Gram factorization and the permutation determinant identity, without using any pointwise off-diagonal sign assumption.

## Source & Attribution

- **Title**: *Can Continuous Aperture MIMO Achieve Much Better Performance than Discrete MIMO?*
- **Author(s)**: Zhongzhichao Wan, Jieao Zhu, Linglong Dai
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.08411 (`arXiv:2301.08411v3`); arXiv cs.IT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every mathematical definition, intermediate lemma, proposition, corollary, and theorem across Sections 2–4 and Appendix A of `continuous_and_discrete.tex` is formalized in Lean 4.

Scope notes:
- Numerical simulation figures (Figs. 3–6 in Sections 3.2 and 4.2) are plotting illustrations rather than formal theorems; their concrete physical parameter configuration (`l = 2`, `d = 1`, `λ = 0.04`, `Z₀ = 120π`, `P = 1`, `n₀ = 1`) is formally verified in `WitnessesAndErrata.lean` to satisfy all theorem hypotheses simultaneously with strictly positive mutual informations and nonzero channel operator.
- Three statement discrepancies discovered in the compiled source (sign reversal in Lemma 2 and the Lemma 5 proof, omitted source power `P` in the second equality of eq. (18), and a pointwise off-diagonal nonnegativity assertion in Appendix A) are documented with compiling counterexamples and verified repairs in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Coverage |
|:--- |:--- |
| [`Papers/arxiv_2301_08411/`](Papers/arxiv_2301_08411/) | Root re-export module for all formalized results |
| [`GreenFunction.lean`](Papers/arxiv_2301_08411/GreenFunction.lean) | Section 2.1: dyadic Green's matrix (eq. (3)), scalar Green's function (eq. (5)), analyticity, bounds |
| [`ChannelModel.lean`](Papers/arxiv_2301_08411/ChannelModel.lean) | Sections 2.2–2.4: autocorrelation operator $T_E$, trace formula (eq. (9)), Corollary 1, $n_1, I_1, n_2, I_2$, Lemma 1 |
| [`DiscreteReceiver.lean`](Papers/arxiv_2301_08411/DiscreteReceiver.lean) | Section 3: Bornemann Nyström series (Lemma 2), $C^2$ Hadamard quadrature bound, Lemma 3, Theorem 1 |
| [`DiscreteTransceiver.lean`](Papers/arxiv_2301_08411/DiscreteTransceiver.lean) | Section 4: 2D noise-power convergence (Lemma 4), $2n$-variable minor expansion (Lemma 5), Theorem 2 |
| [`AppendixA.lean`](Papers/arxiv_2301_08411/AppendixA.lean) | Appendix A: 4D discrete exterior trace (eq. (52)), $L^2$ antisymmetrizer trace (eq. (56)), compound `L²PD`, 2D Lemma 2 |
| [`WitnessesAndErrata.lean`](Papers/arxiv_2301_08411/WitnessesAndErrata.lean) | Concrete physical non-vacuity witnesses (`witness_theorem1_theorem2`) and compiling formalization notes disproofs |

Reusable paper-independent infrastructure added in support of this formalization lives in `PaperLib.NumericalAnalysis.Quadrature.ProductMidpoint`, `PaperLib.Analysis.FredholmDeterminant.FiniteMinorSeries`, and `PaperLib.Analysis.FredholmDeterminant.KernelSeries` (all proved under standard Lean axioms).

## Result Correspondence

All Lean declarations reside strictly in `namespace Papers.arxiv_2301_08411`.

| Paper item (`continuous_and_discrete.tex`) | Lean declaration(s) |
|:--- |:--- |
| Eq. (3) (dyadic Green's function) | `dyadicGreen`, `dyadicGreen_eq_hessian` |
| Eq. (5) (scalar Green's function $G(r, s)$) | `greenScalar`, `greenScalar_eq_dyadicGreen_22`, `contDiff_greenScalar`, `norm_greenScalar_ge` |
| Eqs. (6)–(9) (autocorrelation kernel $K_E$ and trace formula $\mathrm{tr}(T_E)$ in Eq. (9)) | `kernelE`, `transceiverOp`, `transceiverOp_operatorTrace_eq_integral_diag`, `transceiverOp_operatorTrace_eq_double_integral` |
| Corollary 1 (Mercer mutual information in Eq. (10)) & Eq. (11) (Fredholm determinant form) | `continuousMutualInfo`, `continuousMutualInfo_eq_tsum_log_of_hilbertBasis`, `exists_mercer_mutual_information` |
| Eqs. (12)–(13) (discrete receiver noise power $n_1$ in Eq. (12) and mutual information $I_1$ in Eq. (13)) | `rxNoisePower`, `rx_snr_conservation`, `rxDiscreteMutualInfo`, `rxDiscreteMutualInfo_eq_mimoInstCapacityNats` |
| Lemma 1 (Eq. (16), lines 515–536) | `abs_div_rxNoisePower_sub_le`, `abs_half_rxNoisePower_sub_le`, `exists_rxNoisePower_convergence` |
| Eqs. (17)–(18) (discrete transceiver noise power $n_2$ in Eq. (17) and mutual information $I_2$ in Eq. (18)) | `txRxNoisePower`, `txRx_snr_conservation`, `txRxDiscreteMutualInfo`, `txRxDiscreteMutualInfo_eq_mimoInstCapacityNats` |
| Lemma 2 (Fredholm–Nyström determinant difference in Eq. (19), lines 586–605) | `lemma2_fredholmDet_sub_rxNystromDet` (amended sign; see `## Formalization Notes`) |
| Eqs. (25)–(26) (multivariate quadrature bound in Eq. (25) and Hadamard derivative bound $|K_n|_k$ in Eq. (26)) | `norm_integral_kernelEDetIntegrand_sub_productMidpointSum_le`, `exists_kernelEDetIntegrand_quadrature_bound` |
| Lemma 3 (lines 701–740) | `abs_rxDiscreteMutualInfo_sub_rxIntermediateMutualInfo_le`, `tendsto_rxDiscreteMutualInfo_sub_rxIntermediateMutualInfo` |
| Theorem 1 (lines 744–788) | `abs_rxDiscreteMutualInfo_sub_continuousMutualInfo_le`, `tendsto_rxDiscreteMutualInfo` |
| Lemma 4 (convergence of $I_0''$ to $I_0$, lines 842–861; using noise-power bound Eq. (36)) | `abs_div_txRxNoisePower_sub_le`, `abs_txRxIntermediateMutualInfo_sub_continuousMutualInfo_le` |
| Lemma 5 (lines 864–1113) | `txDiscretizedMinor_eq_sum`, `txRxQuadMinor_eq_productMidpointSum`, `fredholmDet_sub_txRxNystromDet_eq_tsum`, `norm_integral_bivarDetBoxIntegrand_sub_txRxQuadMinor_le`, `abs_txRxDiscreteMutualInfo_sub_txRxIntermediateMutualInfo_le` |
| Theorem 2 (lines 1115–1117) | `abs_txRxDiscreteMutualInfo_sub_continuousMutualInfo_le`, `tendsto_txRxDiscreteMutualInfo` |
| Appendix A (eqs. (50)–(56), `L²PD`, 2D Lemma 2) | `orderedDiscreteExteriorTrace_eq_discreteExteriorTrace`, `discreteExteriorTrace_tensor4D_eq_sum_ij`, `operatorTrace_antisymmetrizer_tensorPowerOp_eq`, `compoundKernel_L2PD`, `appendixA_fredholmDet_sub_nystrom2DDet_eq_tsum` |

## Verification

Built and audited with:
- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2301_08411`
- `lake exe axioms --module Papers.arxiv_2301_08411` (standard Lean axioms `[propext, Classical.choice, Quot.sound]` only)
