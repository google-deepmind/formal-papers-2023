/-
Copyright (c) 2026 Jeffrey Arnold. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeffrey Arnold
-/

module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Davide Viviano, Lihua Lei, Guido Imbens,
   Brian Karrer, Okke Schrijvers, Liang Shi, "Causal clustering: design of cluster experiments
   under network interference", arXiv:2310.14983 (v4), https://arxiv.org/abs/2310.14983. Public
   domain dedication under CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/), provided
   without warranties (see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Papers.arxiv_2310_14983.CILength
public import Papers.arxiv_2310_14983.Chi
public import Papers.arxiv_2310_14983.Covariance
public import Papers.arxiv_2310_14983.Coverage
public import Papers.arxiv_2310_14983.Heterogeneous
public import Papers.arxiv_2310_14983.RandomOutcomes
public import Papers.arxiv_2310_14983.Regret
public import Papers.arxiv_2310_14983.RuleOfThumb
public import Papers.arxiv_2310_14983.SDPCertificate
public import Papers.arxiv_2310_14983.SDPIdentities
public import Papers.arxiv_2310_14983.Witness
public import Papers.arxiv_2310_14983.WitnessAsymptotic
public import Papers.arxiv_2310_14983.WitnessCI
public import Papers.arxiv_2310_14983.WitnessEdges
public import Papers.arxiv_2310_14983.WitnessHet
public import Papers.arxiv_2310_14983.WitnessRandom
public import Papers.arxiv_2310_14983.WitnessRegret
public import Papers.arxiv_2310_14983.WorstCaseBias
public import Papers.arxiv_2310_14983.WorstCaseVariance

/-!
# Causal clustering: index of results by the paper's numbering

Viviano, Lei, Imbens, Karrer, Schrijvers and Shi, "Causal clustering: design of cluster experiments
under network interference" (arXiv:2310.14983v4). Line numbers refer to the v4 LaTeX source. Where
the paper states an asymptotic result, both an explicit finite-sample form and the asymptotic form
are given. A `witness` alias shows that the hypotheses of a result have a model. `README.md` lists
every difference between the printed and the formal statements.

Not formalized: Algorithm 1; Lemma B.3 for general dependent variables (Theorem 5.1 uses the finite
bounds below instead); Lemmas B.6 and C.6; Theorems C.3, C.4 and C.5; and the variance estimator of
the appendix. Theorem C.1 is proved for outcome laws with finite support only.
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

namespace Viviano
namespace Paper

/-! ### Lemma 3.1: worst-case bias -/

/-- The bias of the difference-in-means estimator is at most `φ̄ b_n` for every outcome in the
class. -/
alias lemma_3_1 := abs_bias_le

/-- The bound `φ̄ b_n` is attained by some outcome in the class. -/
alias lemma_3_1_attained := exists_abs_bias_eq

/-- The class of Lemma 3.1 has a model (the single edge, any clustering). -/
alias lemma_3_1_witness := _root_.Papers.arxiv_2310_14983.Witness.Viviano.abs_bias_le_witness

/-! ### Lemmas B.1, B.2 and 3.2, Theorem 3.3: covariance structure, worst-case variance and MSE -/

/-- Summands of two non-neighboring units are independent. This is pairwise; the joint
dependency-graph condition of line 2162 is proved inside `thm_5_1_kolmogorov`. -/
alias lemma_B_1_indep := indepFun_summand

/-- Summands of non-neighboring units are uncorrelated. -/
alias lemma_B_1 := cov_summand_eq_zero

/-- Lemma B.1 has a model (two isolated units). -/
alias lemma_B_1_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.cov_summand_eq_zero_witness

/-- The covariance of two summands is within `2Ψφ̄ + φ̄²` of the covariance of their base terms. -/
alias lemma_B_2 := abs_cov_summand_sub_le

/-- Lemma B.2 has a model. -/
alias lemma_B_2_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.abs_cov_summand_sub_le_witness

/-- Worst-case variance, finite-sample form with the explicit relative error
`17 φ̄ min(n, N_max²)/Ψ`. -/
alias lemma_3_2_finite := worstVar_bounds

/-- Worst-case variance in the paper's asymptotic form, with the remainder `O(ε + o(1))` because
Assumption 3 is a limsup. -/
alias lemma_3_2 := worstVar_asymptotic

/-- Line 1792's equality fails for a unit with no neighbors; the proof needs only `≥`. -/
alias lemma_3_2_line_1792_false := line1792_eq_false

/-- The finite-sample Lemma 3.2 has a model. -/
alias lemma_3_2_witness := _root_.Papers.arxiv_2310_14983.Witness.Viviano.worstVar_bounds_witness

/-- The asymptotic Lemma 3.2 has a model. -/
alias lemma_3_2_asymptotic_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.ViviAsymptotic.worstVar_asymptotic_witness

/-- Worst-case MSE, finite-sample form with the explicit relative error. -/
alias thm_3_3_finite := worstMSE_bounds

/-- Worst-case MSE in the paper's asymptotic form, with the remainder `O(ε + o(1))`. -/
alias thm_3_3 := worstMSE_asymptotic

/-- One outcome attains the bias bound and has leading variance term at least `(2Ψ − φ̄)² S`; when
`|ψ_L| > ψ_R` the proof uses the mirror `−μ*` of the paper's first branch. -/
alias thm_3_3_attainer := exists_attainer

/-- For `|ψ_L| > ψ_R` the paper's own second branch attains the bias bound and has leading variance
term at least `(2Ψ − φ̄)² S`. -/
alias thm_3_3_attainer_left := worstOutcomeL_attains

/-- The finite-sample Theorem 3.3 has a model. -/
alias thm_3_3_witness := _root_.Papers.arxiv_2310_14983.Witness.Viviano.worstMSE_bounds_witness

/-- The asymptotic Theorem 3.3 has a model. -/
alias thm_3_3_asymptotic_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.ViviAsymptotic.worstMSE_asymptotic_witness

/-! ### Theorem 3.4: the rule of thumb -/

/-- The exact comparison behind the rule of thumb, keeping the `−ψ̄/n` term; the printed rule is
sufficient, not necessary. -/
alias thm_3_4_iff := rule_of_thumb_iff

/-- The rule of thumb as printed. -/
alias thm_3_4 := rule_of_thumb_paper

/-- The exact rule of thumb has a model. -/
alias thm_3_4_iff_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.rule_of_thumb_iff_witness

/-- The printed rule of thumb has a model. -/
alias thm_3_4_witness := _root_.Papers.arxiv_2310_14983.Witness.Viviano.rule_of_thumb_paper_witness

/-- The rule-of-thumb band has a model. -/
alias thm_3_4_band_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.rule_of_thumb_band_witness

/-! ### Theorem 4.1 and the SDP -/

/-- Over any set of clusterings, a clustering minimizes `B*` if and only if it solves the trace
program. -/
alias thm_4_1 := trace_program_argmin_iff

/-- Trace reformulation: the quadratic form of the member Gram matrix is the squared cluster sizes.
-/
alias thm_4_1_trace_ones := trace_ones_member

/-- Trace reformulation: the normalized-adjacency trace is the cut share. -/
alias thm_4_1_trace_cut := trace_normAdj_cut

/-- For a fixed clustering, the minimum of the trace program over `(z, t)` is `R_n`. -/
alias thm_4_1_program_value := sdp_program_value

/-- The Gram matrix of a clustering with sizes at most `γ̄ n/K` is feasible for the SDP relaxation,
meets the optional entry and trace constraints, and has objective `R_n`. -/
alias sdp_relaxation := memberGram_feasible_optional

/-- Theorem 4.2 as printed, with the minimum of the relaxation values over `K` in the denominator.
It is relative to the surrogate `B*`, not the true worst-case MSE. -/
alias thm_4_2_min_K := sdp_certificate_min

/-- The SDP certificate for any single constraint set; it is relative to the surrogate `B*`, not the
true worst-case MSE. -/
alias thm_4_2 := sdp_certificate

/-- The certificate stated against the worst-case MSE surrogate `B*`. -/
alias thm_4_2_worstMSE := sdp_certificate_worstMSE

/-- Under Assumption 4 every member Gram meets `n²/K ≤ Tr ≤ γ̄n²/K`. -/
alias thm_4_2_trace_bounds := memberGram_trace_bounds

/-- The certificate has a model (single edge). -/
alias thm_4_2_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.sdp_certificate_witness

/-- The worst-MSE certificate has a model. -/
alias thm_4_2_worstMSE_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.sdp_certificate_worstMSE_witness

/-- The certificate with a minimum over `K` has a model with `n + 1` disjoint edges. -/
alias thm_4_2_min_K_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.sdp_certificate_min_witness

/-- The trace bounds have a model with `n + 1` disjoint edges. -/
alias thm_4_2_trace_bounds_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.memberGram_trace_bounds_witness

/-! ### Lemmas B.4 and B.5: the critical value -/

/-- `b + q_{1−α}ν ≤ χ(b, ν) ≤ b + q_{1−α/2}ν` for `α ≤ 1/2`. -/
alias lemma_B_4 := chi_mem_Icc

/-- `χ` is strictly increasing in the bias, for every `α`. -/
alias lemma_B_5_bias := chi_strictMono_bias

/-- `χ` is strictly increasing in the standard deviation for `α ≤ 1/2`, a range the lemma omits. -/
alias lemma_B_5_scale := chi_strictMono_scale

/-- For `1/2 < α < 1` and any `b > 0`, `χ(b, ·)` is not increasing. -/
alias lemma_B_5_scale_false := chi_not_mono_scale

/-! ### Theorems 5.1 to 5.3: inference and regret -/

/-- Kolmogorov bound for the standardized estimator via Rinott's bound on the cluster dependency
graph. -/
alias thm_5_1_kolmogorov := kolmogorov_tauHat

/-- The miss probability of the bias-aware interval is at most the larger of the Chebyshev and
normal branches. -/
alias thm_5_1_miss := miss_le_max

/-- Bias-aware CI coverage for `α < 1/2`. The paper states no range for `α`; the case
`1/2 ≤ α < 1` is not covered here (see `README.md`). -/
alias thm_5_1 := coverage_liminf

/-- The Kolmogorov bound has a model (isolated units). -/
alias thm_5_1_kolmogorov_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessCI.kolmogorov_tauHat_witness

/-- The coverage statement has a model (isolated units). -/
alias thm_5_1_coverage_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessCI.coverage_liminf_witness

/-- The Kolmogorov bound has a model with spillovers that matter. -/
alias thm_5_1_kolmogorov_edges_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.kolmogorov_tauHat_witness

/-- The coverage statement has a model with spillovers that matter. -/
alias thm_5_1_coverage_edges_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.coverage_liminf_witness

/-- Positive homogeneity `χ(cb, cν) = c·χ(b, ν)`, which repairs the additive step. -/
alias thm_5_2_homogeneous := chi_smul

/-- A relative error on the standard deviation gives a multiplicative error on the CI length. -/
alias thm_5_2_bounds := ciLength_bounds

/-- CI length of `τ̂`, in multiplicative form. -/
alias thm_5_2_tauHat := ciLength_tauHat

/-- Worst-case CI length, asymptotic form, for `α ≤ 1/2` and any `ε`. The paper states no range for
`α`; the case `1/2 < α < 1` is not covered here (see `README.md`). -/
alias thm_5_2 := ciLength_tauHat_asymptotic

/-- Scaling the bias and the standard deviation by a small enough constant makes the interval
shorter than any `e > 0`. This is the scaling fact behind the objection to the paper's additive
step, not a refutation of the theorem. -/
alias thm_5_2_additive_vacuous := additive_error_vacuous

/-- The CI-length bounds have a model. -/
alias thm_5_2_bounds_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessCI.ciLength_bounds_witness

/-- The CI length of `τ̂` has a model. -/
alias thm_5_2_tauHat_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessCI.ciLength_tauHat_witness

/-- The asymptotic CI length has a model. -/
alias thm_5_2_tauHat_asymptotic_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessCI.ciLength_tauHat_asymptotic_witness

/-- The CI length of `τ̂` has a model with spillovers that matter. -/
alias thm_5_2_tauHat_edges_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.ciLength_tauHat_witness

/-- The asymptotic CI length has a model with spillovers that matter. -/
alias thm_5_2_asymptotic_edges_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessEdges.ciLength_tauHat_asymptotic_witness

/-- The regret ratio on an interval of `ξ` is at most its larger endpoint value. -/
alias thm_5_3_ratio_le_max := regretRatio_le_max

/-- The same bound under line 1082's inverted `ξ`: the endpoints swap. -/
alias thm_5_3_ratio_le_max_literal := regretRatio_le_max_literal

/-- The worst-case regret is attained at an endpoint. -/
alias thm_5_3_worst_regret := worstRegret_eq

/-- The regret-minimizing choice is characterized by the endpoint comparison. -/
alias thm_5_3_argmin_iff := regret_argmin_iff

/-- The calibration `B* = λφ̄² R_n(C; ψ̄/(λφ̄²))`, giving `ξ = (λφ̄²/ψ̄)⁻¹`. -/
alias thm_5_3_calibration := worstMSE_eq_mul_sdpR

/-- Regret endpoints, for finite `ξ̄`. -/
alias thm_5_3 := sdpR_regret_argmin_iff

/-- The case `ξ̄ = ∞` (`φ̄ = 0`), with no argmin-iff statement. -/
alias thm_5_3_infinite := worstRegret_Ici_eq

/-- Line 1082's inverted `ξ` would misrank clusterings on a single edge. -/
alias thm_5_3_literal_xi_misranks :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.literal_xi_misranks

/-- The endpoint theorem has a model. -/
alias thm_5_3_worst_regret_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.worstRegret_eq_witness

/-- The argmin characterization has a model. -/
alias thm_5_3_argmin_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.regret_argmin_iff_witness

/-- The literal-`ξ` bound has a model. -/
alias thm_5_3_literal_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.regretRatio_le_max_literal_witness

/-- The regret ratio has the stated limit on a model. -/
alias thm_5_3_tendsto_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.regretRatio_tendsto_atTop_witness

/-- The `ξ̄ = ∞` case has a model. -/
alias thm_5_3_infinite_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.worstRegret_Ici_eq_witness

/-- Theorem 5.3 has a model (single edge, `[ξ_lo, ξ_hi] = [1, 2]`). -/
alias thm_5_3_witness :=
    _root_.Papers.arxiv_2310_14983.Witness.Viviano.sdpR_regret_argmin_iff_witness

/-! ### Theorems C.1 and C.2: random outcomes and heterogeneous ranges -/

/-- Random outcomes: the bias of `τ̂` is the bias of the mean outcomes. -/
alias thm_C_1_bias := bias_tauRand

/-- Random outcomes: variance bounds, for finite-support outcome laws and with `g` used only as
`max g = g(ψ_R)` plus a local Lipschitz bound. The lower bound is for every law whose means are the
attaining `μ*`. -/
alias thm_C_1_var := randVar_bounds

/-- Random outcomes: MSE bounds with the explicit relative error, which assume `g(ψ_R) ≥ ψ_R²`. -/
alias thm_C_1_mse_finite := randMSE_bounds

/-- Random outcomes: the asymptotic MSE, with `ε = 0`. -/
alias thm_C_1 := randMSE_asymptotic

/-- Theorem C.1 has a model (Bernoulli outcomes with means `μ*`). -/
alias thm_C_1_witness := _root_.Papers.arxiv_2310_14983.Viviano.WitnessRandom.random_witness

/-- The asymptotic Theorem C.1 has a model. -/
alias thm_C_1_asymptotic_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessRandom.random_asymptotic_witness

/-- Heterogeneous ranges: the per-unit bias bound. -/
alias thm_C_2_bias_le := abs_biasHalf_het_le

/-- Heterogeneous ranges: the paper's construction has bias exactly `−φ̄ b_{n,α}`; it is in the
class by `hetOutcome_inClassHet`. -/
alias thm_C_2_bias_attained := biasHalf_hetOutcome

/-- Heterogeneous ranges: worst-case bias and variance at finite `n`, with an error in the sum of
the `ψ̄ᵢ` and no uniform bound on the ranges. -/
alias thm_C_2_var := hetVar_bounds

/-- Heterogeneous ranges: bias, variance and MSE in relative form at finite `n`, with
`κ = 40γ̄ φ̄ min(n, N_max²)/ψ̲`. -/
alias thm_C_2_mse_rel := het_rel

/-- Heterogeneous ranges: the theorem in the paper's asymptotic form, for bias, variance and MSE. -/
alias thm_C_2_mse_asymptotic := het_asymptotic

/-- Without the sign hypothesis the leading term is not attained: two units with ranges `[0, 1]` and
`[−1, 0]`. -/
alias thm_C_2_mixed_sign := mixed_sign_counterexample

/-- The heterogeneous theorem has a model. -/
alias thm_C_2_witness := _root_.Papers.arxiv_2310_14983.Viviano.WitnessHet.het_witness

/-- The asymptotic heterogeneous theorem has a model. -/
alias thm_C_2_asymptotic_witness :=
    _root_.Papers.arxiv_2310_14983.Viviano.WitnessHet.het_asymptotic_witness

end Paper
end Viviano

end Papers.arxiv_2310_14983
