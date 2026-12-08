# A Risk-Aware Control: Integrating Worst-Case CVaR with Control Barrier Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theorems, controller formulations, and inverted pendulum benchmarks in **Masako Kishida**, *A Risk-Aware Control: Integrating Worst-Case CVaR with Control Barrier Function* (`arXiv:2308.14265v1`).

## Formalization Notes

Masako Kishida, *A Risk-Aware Control: Integrating Worst-Case CVaR with Control Barrier Function* (`arXiv:2308.14265v1`, 2023-08-27).

None.

## Source & Attribution

- **Title**: *A Risk-Aware Control: Integrating Worst-Case CVaR with Control Barrier Function*
- **Author(s)**: Masako Kishida (National Institute of Informatics, Tokyo, Japan)
- **Copyright**: Copyright © 2023 Masako Kishida (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2308.14265](https://arxiv.org/abs/2308.14265) (`arXiv:2308.14265v1`, submitted 2023-08-27; arXiv `math.OC`)
- **Source Paper License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); full legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_14265/` and `Papers/arxiv_2308_14265/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from `arXiv:2308.14265v1`.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

All definitions and theorems are formalized and proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven conjecture assumptions.

- **Formalized mathematical content**:
  - Conditional Value-at-Risk ($\mathrm{CVaR}$), worst-case $\mathrm{CVaR}$ over mean–covariance ambiguity sets, Rockafellar–Uryasev variational characterization, and stochastic saddle-point minimax interchange via Sion's minimax theorem (Section II-B, Definitions II.1–II.2).
  - Coherent risk-measure axioms (sub-additivity, positive homogeneity, monotonicity, translation invariance) and element-wise vector extensions (Section II-B, Proposition II.3 and Remark II.8).
  - Second-order moment matrices, i.i.d. Kronecker-delta moment identities, quadratic loss homogenization, Zymler–Kuhn–Rustem moment–semidefinite strong duality, zero-mean sign conjugation, Cantelli closed-form evaluation, and componentwise linear upper bounds (Section II-B, Lemmas II.4, II.5, II.7, Corollary II.6; Section III).
  - Discrete-time control-affine stochastic dynamics, closed-loop state rollouts, discrete-time risk-aware control barrier functions ($\mathrm{CBFs}$), distributionally robust chance-constraint sufficiency (and necessity/sufficiency for concave and quadratic losses), and comparison against the alternative worst-case $\mathrm{CVaR}$ inequality (Section III; Section IV, Definition IV.1 and Remarks IV.2–IV.3).
  - Exact affine/polytopic risk-aware $\mathrm{CBF}$ equivalences, sufficient ellipsoidal QCQP constraints, second-order Lagrange Taylor upper bounds for concave barrier functions with lower-bounded Hessian, SDP evaluation, and risk-neutral $\varepsilon \to 1^-$ limits (Section IV-A–IV-D, Theorems IV.4, IV.6, IV.9, Lemma IV.11, Corollary IV.13).
  - Minimal-modification optimization-based controllers (half-space closed-form projection QP, polytopic hard and slack-relaxed QPs, ellipsoidal hard and slack-relaxed QCQPs, and Schur-complement arrowhead LMI / SDP reformulations; Section V).
  - Nonlinear discrete-time inverted pendulum benchmark: feedback-linearized nominal exponential Lyapunov stability, exact Cantelli safety margins for half-space and polytopic safe sets, global feasibility of the polytopic QP, local feasibility vs. large-state infeasibility of the unrelaxed ellipsoidal QCQP, positive zero-disturbance boundary safety buffers, and exact $1/2$ one-step Gaussian violation probability for boundary risk-neutral standard $\mathrm{CBF}$ controls (Section VI).
- **Empirical simulation plots outside formal theorem scope**:
  - Visual trajectory plots in Figures 1–2 (`figures/fig1.pdf`, `figures/fig2.pdf`, `figures/fig3.pdf`, `figures/fig2b.pdf`, omitted from the arXiv source tarball) are numerical simulation illustrations; all underlying mathematical properties discussed in Section VI (feasibility, safety margins, boundary behavior, and standard-controller violation risk) are proved formally in `InvertedPendulum.lean`.

## Section-to-Module Mapping

| Paper Section (`arXiv:2308.14265v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2308_14265/` | Re-exports all eight modules below |
| §II-B Definitions II.1–II.2 (CVaR, worst-case CVaR, stochastic minimax) | `Papers/arxiv_2308_14265/WorstCaseCVaR.lean` | `erealCvarObj`, `erealCVaR`, `cvar`, `erealWcCVaR`, `wcCVaR`, `HasQuadGrowth`, `erealWcCVaR_eq_iInf_iSup`, `wcCVaR_eq_sInf_sSup` |
| §II-B & §III Moment matrices & quadratic moment–SDP duality (`\eqref{eq:Ome}`, `\eqref{eq:omega_w}`, Lemma II.4) | `Papers/arxiv_2308_14265/MomentMatrixDuality.lean` | `homogVec`, `secondMomentMatrix`, `mem_meanCovAmbiguitySet_iff_secondMomentMatrix`, `integral_homogVec_mul_iid_eq`, `quadLoss`, `IsQuadCVaRSDPFeasible`, `sSup_integral_max_quadLoss_eq_sInf_sdp`, `sSup_integral_max_inner_sub_eq` |
| §II-B Proposition II.3, Remark II.8, §III `\eqref{eq:sys}`, §IV Definition IV.1 | `Papers/arxiv_2308_14265/RiskCBFCore.lean` | `wcCVaR_add_le`, `wcCVaR_const_mul`, `wcCVaR_mono`, `wcCVaR_add_const`, `isCoherentRiskMeasure_quadGrowthWcCVaR`, `vecWcCVaR`, `controlAffineStep`, `IsRiskCBFAdmissible`, `IsRiskAwareCBF`, `IsPolyRiskCBFAdmissible` |
| §II-B Lemmas II.4–II.7, Corollary II.6 & §IV-A–IV-C (Theorems IV.4, IV.6, IV.9) | `Papers/arxiv_2308_14265/SafeSetConstraints.lean` | `wcCVaR_quadLoss_eq_sInf_sdp`, `wcCVaR_quadLoss_neg_eq`, `wcCVaR_inner_zero_eq`, `wcCVaR_inner_le_sum_abs_mul`, `halfspacePhi`, `isRiskCBFAdmissible_halfspace_iff`, `polytopePhi`, `isPolyRiskCBFAdmissible_polytope_iff`, `ellipsoidHBar`, `ellipsoidQBar`, `ellipsoidRBar`, `ellipsoidABar`, `isRiskCBFAdmissible_ellipsoid_of_qcqp` |
| §IV Remarks IV.2–IV.3 (distributionally robust chance constraints & alternative CVaR comparison) | `Papers/arxiv_2308_14265/ChanceConstraintEquiv.lean` | `erealWcCVaR_le_zero_imp_probReal_ge`, `isRiskCBFAdmissible_imp_sInf_probReal_ge`, `isRiskCBFAdmissible_iff_probReal_ge_of_concave`, `isRiskCBFAdmissible_iff_probReal_ge_of_quad`, `isRiskCBFAdmissible_imp_wcCVaR_ge`, `exists_wcCVaR_ge_and_not_isRiskCBFAdmissible` |
| §IV-D General concave safe sets (Lemma IV.11, Remark IV.12, Corollary IV.13, Remark IV.14) | `Papers/arxiv_2308_14265/GeneralSafeSet.lean` | `wBar`, `xPlusBar`, `zDev`, `exists_mem_segment_taylor_second_order`, `generalQuadDev`, `wcCVaR_neg_general_le`, `isRiskCBFAdmissible_of_general_bound`, `wcCVaR_neg_inner_add_norm_zDev_sq_eq_sInf_sdp`, `tendsto_generalBound_nhdsWithin_one` |
| §V Controller design (QP, slack-relaxed QP, QCQP, and Schur-complement SDP) | `Papers/arxiv_2308_14265/ControllerDesign.lean` | `IsRiskAwareOptimalControl`, `isRiskCBFAdmissible_of_isRiskAwareOptimalControl`, `eq_of_isRiskAwareOptimalControl_of_convex`, `halfspaceOptimalControl`, `isRiskAwareOptimalControl_halfspaceOptimalControl`, `polytopeSlackFeasibleSet`, `ellipsoidSlackFeasibleSet`, `arrowLMI`, `arrowLMI_posSemidef_iff`, `ellipsoidSlackQCQP_sdp_iff` |
| §VI Numerical example (nonlinear inverted pendulum benchmark) | `Papers/arxiv_2308_14265/InvertedPendulum.lean` | `pendulumStep`, `pendulumSigmaW`, `pendulumNominalCtrl`, `tendsto_pendulumNominalRollout_zero`, `wcCVaR_pendulumHalfspace_eq`, `forall_exists_isPolyRiskCBFAdmissible_pendulumPolytope`, `exists_ellipsoidQCQP_feasible_at_init`, `not_exists_ellipsoidQCQP_feasible_at_large_state`, `pendulumHalfspace_proposed_zero_disturbance_margin`, `pendulumPolytope_standard_boundary_unsafe_prob` |

See `## Formalization Notes` for formalization notes status.
