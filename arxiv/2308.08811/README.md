# Secrecy Outage Probability Analysis for Downlink NOMA with Imperfect SIC at Untrusted Users

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Sapna Thapar, Insha Amin, Deepak Mishra, and Ravikant Saini, *"Secrecy Outage Probability Analysis for Downlink NOMA with Imperfect SIC at Untrusted Users"*, `arXiv:2308.08811v1`.

All mathematical results in this formalization are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: Secrecy Outage Probability Analysis for Downlink NOMA with Imperfect SIC at Untrusted Users
- **Authors**: Sapna Thapar, Insha Amin, Deepak Mishra, and Ravikant Saini
- **Copyright**: Copyright © 2023 Sapna Thapar, Insha Amin, Deepak Mishra, and Ravikant Saini (retained under the Creative Commons Attribution 4.0 International License)
- **Source Preprint**: [https://arxiv.org/abs/2308.08811](https://arxiv.org/abs/2308.08811) (`arXiv:2308.08811v1`, submitted 2023-08-17)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical license URL `https://creativecommons.org/licenses/by/4.0/`, full legal code `https://creativecommons.org/licenses/by/4.0/legalcode`
- **Disclaimer of Warranties**: Provided without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International License (`https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2308_08811/`, the modules under `Papers/arxiv_2308_08811/`, and `README.md`) is an AI-generated adaptation of the source preprint, translating and formalizing its mathematical definitions, analytical expressions, and proofs. No endorsement by, sponsorship from, or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

The formalization covers Sections II–V of `arXiv:2308.08811v1`:

1. **System Model, Decoding Orders, and Power Allocation Bounds** (Sections II–III):
   - Path-loss mean model $\lambda_n = L_p d_n^{-e}$, transmit/received SNR ($\rho_t = P_t / \sigma^2$, $\rho_r = \rho_t \lambda_n$), and Rayleigh fading power gains $|h_n|^2 \sim \mathrm{Exp}(\lambda_n^{-1})$ derived from centered proper complex Gaussian channel vectors.
   - Classification of the four $2 \times 2$ successive interference cancellation (SIC) decoding order matrices ($\mathbf{D}_1, \mathbf{D}_2, \mathbf{D}_3, \mathbf{D}_4$), linear residual interference (RI) SINRs $\Gamma_{nm}$ with RI factor $\beta \in [0, 1]$, Shannon rates $R_{nm} = \log_2(1 + \Gamma_{nm})$, secrecy rates $R_{s1}, R_{s2}$, and proof that $\mathbf{D}_2$ maximizes achievable secrecy rates at both users.
   - Exact necessary and sufficient power allocation (PA) bounds for strictly positive secrecy rates at $U_1$, $U_2$, and simultaneously at both users, together with linear-threshold equivalence reductions for secrecy outage events under $\mathbf{D}_2$ and $\mathbf{D}_1$.
2. **Exact Secrecy Outage Probability Analysis** (Section IV.A):
   - Measure-theoretic secrecy outage probabilities $s_n = \Pr\{R_{sn} < R_{sn}^{th}\}$ and proof that $\mathbf{D}_2$ minimizes SOP among all decoding order matrices.
   - Exact closed-form analytical and two-integral probability density expressions for near-user SOP $s_1$ and far-user SOP $s_2$ under $\mathbf{D}_2$ across all three PA regimes ($\alpha_{1a} < \alpha < \alpha_{1b}$, $\alpha \ge \alpha_{1b}$, and $\alpha \le \alpha_{1a}$; symmetrically $\alpha_{2a} < \alpha < \alpha_{2b}$, $\alpha \le \alpha_{2a}$, and $\alpha \ge \alpha_{2b}$), as well as conventional decoding order $\mathbf{D}_1$ expressions $s_{1[C]}$ and $s_{2[C]}$.
3. **Asymptotic High-SNR Secrecy Outage Analysis** (Section IV.B):
   - Closed-form high-SNR approximations $\widehat{s}_1, \widehat{s}_2$ (under $\mathbf{D}_2$) and $\widehat{s}_{1[C]}, \widehat{s}_{2[C]}$ (under $\mathbf{D}_1$), together with proportional-numerator integral derivations.
   - Rigorous $\rho_t \to \infty$ convergence ($\lim_{\rho_t \to \infty} (s_n - \widehat{s}_n) = 0$ and $\lim_{\rho_t \to \infty} s_n / \widehat{s}_n = 1$), unit diversity order scaling limits ($\lim_{\rho_t \to \infty} \rho_t s_n(\rho_t) = \lim_{\rho_t \to \infty} \rho_t \widehat{s}_n(\rho_t)$), and boundary ceiling convergence at $\alpha = \alpha_{1b}$ and $\alpha = \alpha_{2a}$.
4. **Performance Trends, Decoding-Order Optimality, and Optimal Power Allocation** (Section V):
   - Monotonicity of SOPs in target secrecy rates $R_{s1}^{th}, R_{s2}^{th}$ and antitonicity in transmit SNR $\rho_t$ and received SNR $\rho_r$.
   - Optimality of $\mathbf{D}_2$ over all four decoding orders and explicit inequalities $s_1 \le s_{1[C]}$ and $s_2 \le s_{2[C]}$.
   - Contradictory effect of increasing far-user distance $d_2$ (strictly decreasing $s_1$ while strictly increasing $s_2$), continuity of SOPs with respect to $\alpha$, existence of global and interior minimizing power allocations $\alpha^*$, and explicit Rayleigh fading witnesses on canonical proper complex Gaussian spaces.

*(Note: Monte Carlo empirical averages over $10^6$ channel samples shown in the numerical plots of Section V are simulation illustrations in the source paper rather than formal theorems; all analytical, asymptotic, and qualitative performance properties in Section V are formalized and proved.)*

## Module Map

| Source Section | Lean 4 Module | Key Declarations |
| :--- | :--- | :--- |
| Reusable probability prerequisites | `PaperLib.Probability.Distributions.ExponentialThreshold` | `hasLaw_normSq_properComplexGaussian`, `measureReal_mul_lt_of_indepFun`, `measureReal_mul_sub_lt_of_pos_of_pos`, `measureReal_mul_sub_lt_of_pos_of_nonpos`, `measureReal_mul_sub_lt_of_nonpos_of_nonneg` |
| Sections II & III | `Papers.arxiv_2308_08811.ChannelModel` | `pathLossMean`, `IsRayleighFading`, `isRayleighFading_of_properComplexGaussian`, `DecodingOrder`, `decodingOrderEquiv`, `nomaSinr`, `secrecyRate₁`, `secrecyRate₂`, `secrecyRate₁_le_D₂`, `secrecyRate₂_le_D₂`, `paLowerBound`, `paUpperBound`, `both_secrecyRates_pos_iff`, `secrecyRate₁_D₂_lt_iff`, `secrecyRate₂_D₂_lt_iff` |
| Section IV.A | `Papers.arxiv_2308_08811.ExactOutage` | `secrecyOutageProb₁`, `secrecyOutageProb₂`, `secrecyOutageProb₁_D₂_le`, `secrecyOutageProb₂_D₂_le`, `alpha1a`, `alpha1b`, `alpha2a`, `alpha2b`, `thresholdT₁`, `thresholdT₂`, `exactSop₁`, `exactSop₂`, `exactSop₁C`, `exactSop₂C`, `secrecyOutageProb₁_D₂_eq`, `secrecyOutageProb₂_D₂_eq`, `secrecyOutageProb₁_D₁_eq`, `secrecyOutageProb₂_D₁_eq`, `exactSop₂_eq_exactSop₁` |
| Section IV.B | `Papers.arxiv_2308_08811.AsymptoticOutage` | `asympSop₁`, `asympSop₂`, `asympSop₁C`, `asympSop₂C`, `asympSop₁_eq_integral`, `asympSop₂_eq_integral`, `asympCoeff₁`, `asympCoeff₂`, `tendsto_mul_exactSop₁_atTop`, `tendsto_mul_exactSop₂_atTop`, `tendsto_exactSop₁_sub_asympSop₁_atTop`, `tendsto_exactSop₁_div_asympSop₁_atTop`, `tendsto_exactSop₂_sub_asympSop₂_atTop`, `tendsto_exactSop₂_div_asympSop₂_atTop`, `tendsto_exactSop₁_at_alpha1b_atTop`, `tendsto_exactSop₂_at_alpha2a_atTop` |
| Section V | `Papers.arxiv_2308_08811.PerformanceAnalysis` | `exists_rayleigh_fading_pair`, `monotoneOn_exactSop₁_rth`, `strictMonoOn_exactSop₁_rth`, `strictAntiOn_exactSop₁_rho`, `strictAntiOn_exactSop₂_rho`, `strictAnti_exactSop₁_receivedSnr`, `exactSop₁_le_exactSop₁C`, `exactSop₂_le_exactSop₂C`, `contradictory_distance_effect_on_sop`, `continuousOn_exactSop₁_Icc`, `continuousOn_exactSop₂_Icc`, `exists_interior_isMinOn_exactSop₁`, `exists_interior_isMinOn_exactSop₂`, `exists_intended_noma_pa_witness`, `exists_intended_noma_rayleigh_witness` |
| Root umbrella | `Papers.arxiv_2308_08811` | Re-exports `ChannelModel`, `ExactOutage`, `AsymptoticOutage`, and `PerformanceAnalysis` |

## Formalization Notes

None.
