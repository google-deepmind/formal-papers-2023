# Network-Assisted Full-Duplex Cell-Free Massive MIMO: Spectral and Energy Efficiencies (`arXiv:2304.07161v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

> **Important Notice — Refuted Strong-Duality & Exact-Penalty Claims in Propositions 1–2**:
> In `arXiv:2304.07161v1`, the unregularized strong penalty duality and finite-`λ` exact-penalty
> optimality claims of **Proposition 1** (Section III-B, `ArXiv.tex:1050–1063`, strong-duality
> identity in Eq. (51)) and **Proposition 2** (Section IV-B, `ArXiv.tex:1430–1444`, strong-duality
> identity in Eq. (80)) are **not valid** as stated. Concrete standard-axiom counterexamples are
> formalized in `Papers.arxiv_2304_07161.exists_strong_duality_gap_se_unregularized`,
> `Papers.arxiv_2304_07161.exists_finite_lambda_gap_se_compact`,
> `Papers.arxiv_2304_07161.exists_strong_duality_gap_ee_unregularized`, and
> `Papers.arxiv_2304_07161.exists_finite_lambda_gap_ee_compact`. Both propositions are proved
> on compactified domains with asymptotic `λ → ∞` convergence in
> `Papers.arxiv_2304_07161.proposition1_compact_strong_duality` and
> `Papers.arxiv_2304_07161.proposition2_compact_strong_duality`; see
> [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Network-Assisted Full-Duplex Cell-Free Massive MIMO: Spectral and Energy Efficiencies*
- **Author(s)**: Mohammadali Mohammadi, Tung T. Vu, Hien Quoc Ngo, Michail Matthaiou
- **Copyright**: Copyright © 2023 Mohammadali Mohammadi, Tung T. Vu, Hien Quoc Ngo, Michail Matthaiou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.07161 (`arXiv:2304.07161v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and this `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical system model, stochastic use-and-then-forget spectral
efficiency derivations, power consumption identities, spectral-efficiency (SE) and energy-efficiency
(EE) optimization reformulations, successive convex approximation (SCA) algorithms, Fritz-John
stationarity guarantees, QoS-slack feasibility extensions (Remarks 1–2), baseline schemes
(`R-NAFD`, `G-NAFD` Algorithm 3, `HD`, `FD`), and concrete Section VI benchmark feasibility/positivity
witnesses from `arXiv:2304.07161v1` (`ArXiv.tex`).

All declarations in `Papers/arxiv_2304_07161/` reside strictly inside `namespace Papers.arxiv_2304_07161`
with zero `sorry`s and only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

During formalization of `arXiv:2304.07161v1` (`ArXiv.tex`), all
discrepancies between printed formulas/claims and exact mathematical behavior were isolated via
explicit standard-axiom Lean counterexamples and repaired formulations:

1. **Proposition 1 (Section III-B, `ArXiv.tex:1050–1063`; strong-duality identity in Eq. (51))**:
   Proposition 1 asserts strong duality (Eq. (51)) on `\widetilde{\mathcal{F}}` (`IsFeasibleSERelax`)
   and exact finite-`\lambda^*` equivalence. Without bounding the uplink surrogate denominator
   `\Phi_\ell` away from `0` and bounding the auxiliary variables, setting `b_0 = \varepsilon \to 0^+`
   and `a_0 = 1 - \varepsilon \to 1` with unbounded uplink auxiliaries keeps `\widetilde{S}_{ul,0}`
   positive and constant while capturing full DL rate, yielding a strict duality gap
   (`Papers.arxiv_2304_07161.exists_strong_duality_gap_se_unregularized`). Even on the
   compactified domain `\mathcal{F}_{\delta, R}` (`IsFeasibleSERelaxCompact`, `0 < \delta`, `0 \le R`),
   the quadratic penalty growth `C(\varepsilon) \le 2\varepsilon^2` is dominated by linear
   `\Omega(\varepsilon)` UL surrogate gains
   (`Papers.arxiv_2304_07161.exists_finite_lambda_gap_se_compact`), ruling out finite-`\lambda`
   exactness for every `\lambda \ge 0`. On `IsFeasibleSERelaxCompact`,
   `Papers.arxiv_2304_07161.proposition1_compact_strong_duality` establishes asymptotic zero
   violation (`C(p_\lambda) \to 0`), asymptotic strong duality as `\lambda \to \infty`,
   `\sup_{\lambda \ge 0} \inf = p^*`, and existence of minimizers, while
   `Papers.arxiv_2304_07161.optimalValue_seBinaryCompact_eq` establishes lossless binary
   equivalence whenever `∀ l, 0 < sUL l`. No formal theorem assumes the unregularized or
   finite-`\lambda` claim, and all downstream Algorithm 1 SCA descent, convergence, and Fritz-John
   stationarity results in `SpectralEfficiencySCA.lean` are proved unconditionally on the penalty
   relaxation and compactified asymptotic duality (zero dependent results depend on finite-`\lambda`
   exactness).

2. **Proposition 2 (Section IV-B, `ArXiv.tex:1430–1444`; strong-duality identity in Eq. (80))**:
   Proposition 2 asserts the analogous unregularized strong duality (Eq. (80)) and finite-`\lambda^*`
   claims for the energy-efficiency Lagrangian on `\widetilde{\mathcal{H}}` (`IsFeasibleEERelax`).
   The same degeneracy and quadratic penalty scaling (`C(\varepsilon) \le 2\varepsilon^2` vs. linear
   `-t(\varepsilon)` gain) persist even when `0 < effectiveCircuitPowerFloor d cp` and on the
   compactified domain `\mathcal{H}_{\delta, R, \delta_P, R_P}`, disproved by
   `Papers.arxiv_2304_07161.exists_strong_duality_gap_ee_unregularized` and
   `Papers.arxiv_2304_07161.exists_finite_lambda_gap_ee_compact`. The sharp compact-domain
   repair and lossless binary equivalence under `∀ l, 0 < sUL l` and
   `0 < effectiveCircuitPowerFloor d cp` are proved in
   `Papers.arxiv_2304_07161.proposition2_compact_strong_duality` and
   `Papers.arxiv_2304_07161.optimalValue_eeBinaryCompact_eq`. No formal theorem assumes the
   unregularized or finite-`\lambda` claim, and all downstream Algorithm 2 SCA descent, convergence,
   and Fritz-John stationarity results in `EnergyEfficiencySCA.lean` are proved unconditionally on
   the penalty relaxation and compactified asymptotic duality (zero dependent results depend on
   finite-`\lambda` exactness).

3. **Backhaul rate mode assignment swap (Section II-C: backhaul rate `R_m^{NAFD}(x)` at `ArXiv.tex:821–825` vs. total rate-dependent backhaul power `P_{bh}^{NAFD}` at `ArXiv.tex:854–858`)**:
   The backhaul-rate equation at `ArXiv.tex:821–825` defines
   `R_m^{NAFD}(x) = B(a_m \sum_\ell \mathcal{S}_{ul,\ell}^{NAFD} + b_m \sum_k \mathcal{S}_{dl,k}^{NAFD})`,
   pairing UL traffic with the DL indicator `a_m` and DL traffic with `b_m`, contradicting the
   total rate-dependent backhaul power equation `P_{bh}^{NAFD}` at `ArXiv.tex:854–858`.
   `Papers.arxiv_2304_07161.exists_backhaulPowerFromSx_ne_backhaulPower` separates the printed and
   repaired formulas on a feasible binary instance;
   `Papers.arxiv_2304_07161.backhaulRateSx_eq_repaired_iff` characterizes exact agreement; and
   `Papers.arxiv_2304_07161.backhaulPower_eq_sum_repaired` and
   `Papers.arxiv_2304_07161.totalPower_eq_sum_components` establish the total-power decomposition
   with `backhaulRateRepaired`.

4. **SE SCA surrogate index mismatch (Section III-B, convexified cross-link surrogate at `ArXiv.tex:1210–1215`)**:
   In `-2(\hat{\alpha}_{m\ell}^{(n)} - \bar{\eta}_{ik}^{(n)})(\hat{\alpha}_{mk} - \bar{\eta}_{ik})`,
   the printed convexified surrogate at `ArXiv.tex:1210–1215` writes `\hat{\alpha}_{mk}` (indexed
   by DL user `k`, which is ill-typed when `K_d > K_u`) instead of `\hat{\alpha}_{m\ell}`.
   `Papers.arxiv_2304_07161.exists_printedEtahatConvex_failure` exhibits an interior feasible anchor
   where `printedEtahatConvex` fails at the anchor itself, while `repairedEtahatConvex_self` and
   `repairedEtahatConvex_imp_etahat` verify the repaired surrogate.

5. **EE SCA surrogate omitted bandwidth factor (Section IV-B, convexified EE bilinear surrogate at `ArXiv.tex:1451–1455` vs. EE bilinear constraint at `ArXiv.tex:1400`)**:
   Relative to the EE bilinear constraint at `ArXiv.tex:1400`, its convexified surrogate at
   `ArXiv.tex:1451–1455` omits the bandwidth factor `B` before `\sum_{k \in \mathcal{K}_d} q_{dl,k}`.
   `Papers.arxiv_2304_07161.exists_printedTphatConvex_failure` exhibits a binary feasible EE point
   with `B = 2` where `printedTphatConvex` fails at the anchor, while `repairedTphatConvex_self`
   and `repairedTphatConvex_imp_tphat` establish the repaired bound.

6. **Algorithm 1 and Algorithm 2 variable/constraint counts (`ArXiv.tex:1230` and `ArXiv.tex:1485`)**:
   For `K_u = K_d = K`, counting `x = (a, b, \theta, \varsigma, \alpha)` (`2M + K + 2MK`),
   `(q_{ul}, q_{dl})` (`2K`), and the eight uplink auxiliary blocks (`6MK + MK^2 + M^2 K^2`) yields
   `8MK` rather than `9MK` in `A_v` (`card_ιUplinkAux`, `card_ιSE`,
   `algorithm1_constraint_counts`), while `A_l` and `A_q` match Algorithm 1's counts exactly.
   For Algorithm 2, adding `(t, \hat{p})` and the two constraints (the convexified EE bilinear
   surrogate at `ArXiv.tex:1451–1455` and the total-power epigraph constraint
   `\hat{p} \ge \widetilde{P}(x)`, quadratic in `\theta_{mk}`) yields
   `A_v = 2M + 3K + 8MK + MK^2 + M^2 K^2 + 2`, `A_l = A_l^{\mathrm{SE}}`, and
   `A_q = A_q^{\mathrm{SE}} + 2` (`algorithm2_constraint_counts`), whereas `ArXiv.tex:1485` prints
   `9MK + 2`, `A_l^{\mathrm{SE}} + 1`, and `A_q^{\mathrm{SE}} + 1`.

7. **HD and FD total power omitted bandwidth factor (Section V-C HD total power at `ArXiv.tex:1632–1647`; Section V-D FD total power at `ArXiv.tex:1726–1743`)**:
   Both the HD total power formula (`ArXiv.tex:1632–1647`) and the FD total power formula
   (`ArXiv.tex:1726–1743`) omit `B` on the traffic-dependent backhaul load term
   `\sum_m \mathcal{S}(x) P_{\mathtt{bt},m}` relative to the NAFD backhaul power formula
   (`ArXiv.tex:854–858`), and `ArXiv.tex:1609` mislabels the UL HD SINR equation as
   `\text{SINR}_{dl,k}^{HD}`.
   `Papers.arxiv_2304_07161.exists_totalPowerHDPrinted_ne_totalPowerHD` and
   `Papers.arxiv_2304_07161.exists_totalPowerFDPrinted_ne_totalPowerFD` exhibit feasible benchmark
   witnesses (`B = 50` MHz) separating the printed and repaired formulas, matching
   `totalPowerHD_sub_printed` and `totalPowerFD_sub_printed`.

8. **FD uplink SINR cross-link antenna factor and diagonal residual SI (Section V-D FD uplink SINR at `ArXiv.tex:1695–1715`)**:
   The FD uplink SINR formula (`ArXiv.tex:1695–1715`) prints `\rho_d N_r` instead of `\rho_d N_t`
   in the inter-AP cross-link interference term and omits the diagonal residual self-interference
   variance `\sigma_{SI}^2` on `m = i`.
   `Papers.arxiv_2304_07161.fd_cli_bilinear_normSq_expectation` and
   `Papers.arxiv_2304_07161.exists_fd_cli_gaussian_ensemble` derive the exact second moment
   `N_t \sigma_{\mathrm{eff}}^2` from the proper complex-Gaussian ensemble,
   `ulSINRFDPrinted_eq_ulSINRFD` characterizes agreement, and
   `Papers.arxiv_2304_07161.exists_ulSINRFDPrinted_ne_ulSINRFD` gives feasible witnesses separating
   the two formulas for both `N_t \ne N_r` and `\sigma_{SI}^2 > 0`.

9. **Appendix A downlink inter-user interference moment indices (Appendix A at `ArXiv.tex:2156–2161`)**:
   The downlink inter-user interference second-moment equation (`ArXiv.tex:2156–2161`) prints
   `\mathbb{E}\{|\mathbb{DI}_{kk'}|^2\} = \rho_d N \sum_m \eta_{mk}\gamma_{mk}^{dl}\beta_{mk}^{dl}`,
   writing `k` in place of `k'` on `\eta` and `\gamma^{dl}` (and `ArXiv.tex:2154` prints
   `\mathbb{UI}_\ell` twice). `Papers.arxiv_2304_07161.dl_interuser_interference_moment` proves
   the exact moment `\rho_d N \sum_m \eta_{mk'}\beta_{mk}^{dl}\gamma_{mk'}^{dl}`, and
   `Papers.arxiv_2304_07161.exists_appendixDIExpectationPrinted_ne_repaired` exhibits a feasible
   2-DL-user counterexample separating printed and repaired formulas.

## Empirical Simulation Figures & Scope Note

Section VI of `arXiv:2304.07161v1` reports Monte-Carlo numerical averages over 200 large-scale
fading channel realizations (Figures 2–8) and illustrates the NAFD topology in Figure 1; those
empirical simulation plots are not mathematical theorems. To verify non-vacuity and intended-domain
behavior on the paper's realistic regime, `Benchmark.lean` instantiates the concrete Section VI
parameters (`M = 4, K_d = K_u = 2, N = 2, τ_c = 200, τ_t = 4, B = 50` MHz, Table I power parameters)
and proves joint feasibility and strict metric positivity across NAFD, HD, and FD.

## Module Map

### Supporting Library Modules (`PaperLib`)

- `PaperLib.Probability.Distributions.ComplexGaussian` — second-moment, matrix-independence, and
  proper complex-Gaussian MMSE orthogonal decomposition lemmas.
- `PaperLib.Optimization.NonlinearProgramming.QuadraticRatio` — log-ratio concave minorant
  `\log(1 + x^2/y)` and bilinear quadratic majorants/minorants.
- `PaperLib.Optimization.NonlinearProgramming.SuccessiveConvex` — compact penalty duality
  convergence, quadratic-growth finite-`λ` gap criteria, SCA descent/convergence, and Fritz-John
  stationarity under tangent surrogates.

### Paper Formalization (`Papers/arxiv_2304_07161/` & `Papers/arxiv_2304_07161/`)

| Module | Sections & Main Formalized Results |
| :--- | :--- |
| [Defs.lean](Papers/arxiv_2304_07161/Defs.lean) | Core network dimensions, channel statistics, MMSE variances (`\gamma_{mk}^{dl}`, `\gamma_{m\ell}^{ul}`), DL/UL SINR and SE, power consumption terms, NAFD/EE/slack variable records, and printed vs. repaired power/expectation definitions. |
| [Feasibility.lean](Papers/arxiv_2304_07161/Feasibility.lean) | SCA concave minorants/majorants, penalized/SCA Lagrangians, and mode, power, QoS, auxiliary, compactified, SCA surrogate, and Remark 1–2 slack feasibility predicates (`IsFeasible*`) with characterization `_iff` lemmas. |
| [StochasticChannel.lean](Papers/arxiv_2304_07161/StochasticChannel.lean) | Section II & Appendix A: proper complex-Gaussian channel/pilot model (`DLCoherenceBlock`), MMSE decompositions, AP transmit power derivation, DL use-and-then-forget SINR, and Appendix A inter-user interference moment (`ArXiv.tex:2156–2161`) counterexample. |
| [StochasticUplink.lean](Papers/arxiv_2304_07161/StochasticUplink.lean) | Section II-B2 & II-C: UL use-and-then-forget SINR derivation (`ULCoherenceBlock`), piecewise/polynomial AP power equivalence, total power decomposition, and backhaul-rate mode-swap (`ArXiv.tex:821–825`) counterexample. |
| [Baselines.lean](Papers/arxiv_2304_07161/Baselines.lean) | Section V: `R-NAFD` dominance (`r_nafd_{se,eeFullBH}_le_nafd`), `G-NAFD` Algorithm 3 greedy recursion proofs, `NAFD`-to-`HD` reduction, FD CLI/SI stochastic expectation, residual SI monotonicity, and printed/repaired identities. |
| [Benchmark.lean](Papers/arxiv_2304_07161/Benchmark.lean) | Section VI network & Table I witness (`section6Benchmark*`), strict metric positivity and feasibility for NAFD/HD/FD, and counterexamples to printed HD/FD power and FD UL SINR formulas. |
| [SpectralEfficiency.lean](Papers/arxiv_2304_07161/SpectralEfficiency.lean) | Section III-A & III-B1: uplink auxiliary equivalence chain, Lagrangian lower bounds, binary vs. relaxed equivalence (`optimalValue_equivalence_SE`), Euclidean embedding `ιSE d`, smoothness, and variable count `card_ιSE`. |
| [SpectralEfficiencyDuality.lean](Papers/arxiv_2304_07161/SpectralEfficiencyDuality.lean) | Section III-B1 Proposition 1 repair: compactness of `IsFeasibleSERelaxCompact`, `proposition1_compact_strong_duality`, and `optimalValue_seBinaryCompact_eq`. |
| [SpectralEfficiencyGaps.lean](Papers/arxiv_2304_07161/SpectralEfficiencyGaps.lean) | Proposition 1 refutations: `exists_strong_duality_gap_se_unregularized` and `exists_finite_lambda_gap_se_compact`. |
| [SpectralEfficiencySCA.lean](Papers/arxiv_2304_07161/SpectralEfficiencySCA.lean) | Section III-B2: minorant/Lagrangian concavity/convexity, SE SCA surrogate index-mismatch (`ArXiv.tex:1210–1215`) counterexample & repair, Algorithm 1 descent/convergence & Fritz-John stationarity, Remark 1 QoS slack, and `algorithm1_constraint_counts`. |
| [EnergyEfficiency.lean](Papers/arxiv_2304_07161/EnergyEfficiency.lean) | Section IV-A & IV-B1: full-backhaul EE bounds, reciprocal decomposition, EE problem equivalences, compactness of `IsFeasibleEERelaxCompact`, `proposition2_compact_strong_duality`, and `optimalValue_eeBinaryCompact_eq`. |
| [EnergyEfficiencyGaps.lean](Papers/arxiv_2304_07161/EnergyEfficiencyGaps.lean) | Proposition 2 refutations: `exists_strong_duality_gap_ee_unregularized` and `exists_finite_lambda_gap_ee_compact`. |
| [EnergyEfficiencySCA.lean](Papers/arxiv_2304_07161/EnergyEfficiencySCA.lean) | Section IV-B2: EE SCA surrogate bandwidth-factor (`ArXiv.tex:1451–1455`) counterexample & repair, EE SCA convexity, Algorithm 2 descent/convergence & Fritz-John stationarity, Remark 2 QoS slack, and `algorithm2_constraint_counts`. |

## Verification

```bash
lake build
lake exe runLinter --no-build
```
