# Formalization of `arXiv:2305.09902v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Chris Budd and Rachel Kuske, *Dynamic tipping and cyclic folds, in a
one-dimensional non-smooth dynamical system linked to climate models* (`arXiv:2305.09902v1`).

## Source & Attribution

- **Title**: *Dynamic tipping and cyclic folds, in a one-dimensional non-smooth dynamical system linked to climate models*
- **Author(s)**: Chris Budd, Rachel Kuske
- **Copyright**: Copyright © 2023 Chris Budd, Rachel Kuske (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09902 (`arXiv:2305.09902v1`); arXiv math.DS
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Compiled Source

The formalization tracks the compiled arXiv LaTeX entry point
`final1D.tex` together with its active `\input{forcing+phase}`
section (`forcing+phase.tex`, lines 39–193; lines 202–476 lie
inside `\begin{comment}...\end{comment}`, and `algebraic.tex` is an uncompiled draft excluded from
the compiled paper).

All 10 numbered lemmas (Lemmas A, B, C and Lemmas 1–7), the exact piecewise and Poincaré-map
constructions, the large- and small-frequency asymptotic analyses, the Section 4.1–4.4 phase and
tipping-surface analyses, the Section 5.1–5.3 smoothing and Airy–Bairy SNB comparison, and the
Appendix A–C calculations and numerical table enclosures are formalized inside
`namespace Papers.arxiv_2305_09902` and re-exported by `Papers/arxiv_2305_09902/`. Purely
illustrative numerical plots (MATLAB/numerical curves in Figures 1–15) are not formalized as
plotting code; analytical claims and tabulated values attached to those figures (including Appendix
C table brackets and Figure 5(b) branch counts) are proved rigorously. Eleven minor, locally
repairable source discrepancies in `arXiv:2305.09902v1`—each with a formal counterexample and
sharp repaired theorem under standard Lean axioms—are documented under `## Formalization Notes`
below.

## Module Structure

| Module | Source correspondence | Key declarations (`Papers.arxiv_2305_09902.*`) |
| --- | --- | --- |
| `Defs.lean` | §1.2–1.3 (`\label{c10}`–`\label{Kcond}`), §3.1 | `smoothedSol`, `nonSmoothSol` (via `ODE.nonautFlowGlobal`), `static_equilibria_iff`, `static_neg_mu_exp_divergence`, `IsTippingAt`, `tippingTime`, `tippingMu`, `grazingMu`, `cyclicFoldMu`, `smoothedCyclicFoldMu`, `airyFirstZero`, `one_lt_airyFirstZero` |
| `SlowDrift.lean` | §1.4 Lemma A, §2 Lemma 1, Appendix A, §4.3 | `negSlowDriftSol`, `posSlowDriftSol`, `slowDriftCrossTime`, `ca6_initial_value_counterexample`, `lemma1_slowDrift_asymptotic`, `lemmaA_slowDrift_leading`, `nonSmoothTippingMu_zero_freq`, `nonSmoothTippingMu_zero_freq_asymptotic` |
| `CyclicFolds.lean` | §3.1–3.2 (`\label{o1}`–`\label{10}`) | `nonSmoothSol_rescale`, `negPeriodicOrbit`, `grazing_tangency`, `piecePos`, `pieceNeg`, `v1_positive_exponent_counterexample`, `compatibility_iff_algebraic_system`, `symmetric_periodic_sol_at_cf` |
| `CyclicFoldBifurcation.lean` | §1.4 Lemma B(i), §3.1–3.2 | `poincareMap`, `convexOn_poincareMap`, `poincareMap_involution`, `cyclicFoldMu_eq`, `cyclicFoldMu_lt_grazingMu`, `tendsto_nonSmoothSol_atTop_of_lt_cyclicFoldMu`, `exists_stable_periodic_orbit_of_gt_cyclicFoldMu`, `semi_stable_periodic_orbit_at_cyclicFoldMu`, `lemmaB_i` |
| `CyclicFoldCrossings.lean` | §3.2 (`\label{4}`, `\label{7}`–`\label{10}`) | `IsPhysicalSignChangingOrbit`, `isPhysicalSignChangingOrbit_algebraic_system`, `exists_physicalSignChangingOrbit_of_mem_Ico`, `physicalSignChangingOrbit_unique_on_Ico`, `grazing_limit_Cm_eq_zero` |
| `CyclicFoldAsymptotics.lean` | §1.4 Lemma B(ii), §3.1 Lemma 2(i)–(ii) | `cyclicFoldLargeOmegaCoeff` ($L = 4 - \pi^2/3$), `cyclicFoldLargeOmegaCoeff_bounds`, `cyclicFoldMu_large_omega_isBigO`, `cyclicFoldMu_isEquivalent_atTop`, `cyclicFoldMu_small_omega_isBigO_exp`, `cyclicFoldMu_small_omega_isEquivalent` |
| `CyclicFoldLargeOmega.lean` | §3.3 Lemma 4, Appendix B (`\label{31}`–`\label{36}`) | `orbitMean`, `orbitMean_eq_of_isPhysicalSignChangingOrbit`, `large_omega_crossing_sum_bound`, `large_omega_rescaled_sum_bound`, `large_omega_rescaled_diff_bound`, `appendixB_eq35_repaired`, `lemma4_large_omega_crossing_relation` |
| `CyclicFoldLemma3.lean` | §3.3 Lemma 3(i)–(iii), Appendix B (`\label{35}` counterexample, vertex slip) | `lemma3_i_crossing_angle_order`, `lemma3_ii_crossing_angle_at_cf`, `lemma3_iii_amplitudes_and_mean`, `lemma3_iii_sum_counterexample_at_cf`, `appendixB_eq35_missing_A_counterexample`, `appendixB_quadratic_vertex_identity`, `appendixB_quadratic_vertex_counterexample`, `lemma3_physical_orbit_nonvacuous` |
| `CyclicFoldSmallOmega.lean` | §3.4 (`\label{nov2}`–`\label{nov9}`), Appendix C table | `phaseShift`, `crossing_angle_lt_phaseShift`, `nov5_plus_branch_counterexample`, `nov5_minus_branch_exact`, `nov5_Cp_identities`, `smallOmegaCoeff`, `smallOmega_residual_isBigO_pow_three`, `appendixC_omega_20`–`appendixC_omega_tenth` |
| `ForcedTipping.lean` | §1.4 Lemma C, §4.1, §4.3 Lemma 5 | `lemmaC_tipping_bounds`, `tendsto_nonSmoothTippingMu_cyclicFoldMu`, `largeOmegaTippingApprox`, `largeOmegaTippingLeading`, `driftNegSol`, `particularPosSol`, `driftPosSol`, `continuousAt_nonSmoothTippingMu_omega_eps`, `lemma5_particularPosSol_neg`, `lemma5_crossing_coeff_pos` |
| `PhaseSensitivity.lean` | §4.4 (`forcing+phase.tex:39-118`, `\label{gns_def}`–`\label{sgndmurdc}`) | `gNS`, `hasDerivAt_nonSmoothSol_mu`, `gNS_eq_zero_iff`, `deriv_gNS_lt_zero_iff`, `deriv_root_gNS_eq`, `exists_local_C1_root_branch_gNS`, `exists_rising_root_branch_gNS`, `deriv_root_gNS_pos_iff`, `deriv_root_gNS_sign_counterexample` |
| `PhaseEnvelope.lean` | §4.4 (`forcing+phase.tex:119-139`) | `muTPbound_literal_disproof`, `nonSmoothTippingMu_lt_zero_freq`, `muTPbound_fig5b_disproof_and_upper`, `consecutive_sin_neg_branch_spacing`, `exists_root_gNS_in_reversed_envelope`, `nonSmoothTippingMu_unforced_neg` |
| `PhaseBranchCounting.lean` | §4.4 (`forcing+phase.tex:128-193`, `\label{ceqmur}`–`\label{fsnb_def}`) | `ceqmur_pos_branch_iff`, `ceqmur_neg_branch_iff`, `QBranch`, `QBranchNeg`, `QLiteral_independent_of_n`, `murneg_literal_counterexample`, `tendsto_QBranch_atBot_and_no_unconstrained_min`, `existsUnique_pos_min_QBranch`, `nmax_fig5b_eq_three`, `nmax_fig5b_eps002_eq_six`, `fSNB`, `hasDerivAt_snbSol_mu` |
| `Smoothing.lean` | §5.1 Lemma 6, §5.3 | `dist_smoothedSol_alpha_le`, `smoothedSol_lt_of_lt`, `smoothedSolAlphaDeriv`, `hasDerivAt_smoothedSol_alpha`, `smoothedSolAlphaDeriv_neg`, `lemma6_variational_ode_counterexample`, `tippingTime_lt_of_lt`, `tippingMu_lt_of_lt`, `hasDerivAt_tippingTime_alpha`, `lemma6_tipping_alpha_nonvacuous`, `smoothedCyclicFoldMu_anti` |
| `SmoothingLimits.lean` | §5.2 Lemma 7, §1.3, `\label{SNBS2}` | `tendsto_tippingMu_zero_unforced`, `apr1_limit_counterexample`, `tendsto_tippingMu_atTop`, `tippingMu_mem_Ioo`, `snb_lt_apr1_iff`, `alpha0_threshold_counterexample`, `snb_lt_K_iff`, `snbAirySol`, `snbExactSol`, `smoothedSol_lt_snbExactSol`, `exists_snbExact_tipping_lt_tippingTime` |

## Formalization Notes

All eleven discrepancies below are minor, locally repairable slips in the compiled source of
`arXiv:2305.09902v1` (`final1D.tex` and
`forcing+phase.tex:39-193`). For each item, we prove a concrete
counterexample/disproof under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
alongside the sharp repaired theorem and all downstream results.

1. **Initial-value transient term in Appendix A, Eq. `\label{ca6}` (`final1D.tex:1170-1171`, `arXiv:2305.09902v1`)**
   - **Printed claim:** For initial condition $x(0) = x_0 < 0$ (Lemma 1, `final1D.tex:236`),
     `final1D.tex:1170-1171` prints
     $$x(t) = \left(\frac{\mu_0}{2} + \frac{\epsilon}{4}\right) e^{-2t} - \frac{\mu_0}{2} + \frac{\epsilon t}{2} - \frac{\epsilon}{4}.$$
   - **Discrepancy:** Evaluating at $t = 0$ yields $x(0) = 0 \neq x_0$ whenever $x_0 < 0$; the
     transient coefficient omits $+x_0$.
   - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.ca6_initial_value_counterexample`
     (`SlowDrift.lean`) refutes the literal formula at $t = 0$. The repaired exact trajectory
     `Papers.arxiv_2305_09902.negSlowDriftSol` uses $(x_0 + \mu_0 / 2 + \epsilon / 4) e^{-2t}$
     and yields exact piecewise agreement (`Papers.arxiv_2305_09902.nonSmoothSol_eq_negSlowDriftSol_on`)
     and the full 3-term Lemma 1 expansion (`Papers.arxiv_2305_09902.lemma1_slowDrift_asymptotic`).

2. **Exponential sign in Section 3.2, Eq. `\label{v1}` (`final1D.tex:380`, `arXiv:2305.09902v1`)**
   - **Printed claim:** On the negative region $x < 0$ ($\dot{x} = -2x - \mu + A\cos(\omega t)$),
     Eq. `\label{v1}` prints $x^-(t) = -\mu/2 + C^- e^{2(t - b/\omega)} + Q^-(t)$ with a positive
     exponent $+2(t - b/\omega)$ (while Eq. `\label{10}` at `final1D.tex:417` uses the negative
     exponent $e^{-2(2\pi + a - b)/\omega}$). Additionally, `\label{7}`–`\label{10}`
     (`final1D.tex:402-417`) write $Q^{\pm}(a), Q^{\pm}(b)$ for $Q^{\pm}(a/\omega), Q^{\pm}(b/\omega)$.
   - **Discrepancy:** With $+2(t - b/\omega)$, $x^-(t)$ fails the ODE $\dot{x} = -2x - \mu + A\cos(\omega t)$
     whenever $C^- \neq 0$.
   - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.deriv_pieceNegV1_eq_iff` and
     `Papers.arxiv_2305_09902.v1_positive_exponent_counterexample` (`CyclicFolds.lean`). The
     repaired solution `Papers.arxiv_2305_09902.pieceNeg` with $e^{-2(t - b/\omega)}$ satisfies
     the ODE (`Papers.arxiv_2305_09902.isNonautODESolOn_pieceNeg`) and yields the compatibility
     system `Papers.arxiv_2305_09902.compatibility_iff_algebraic_system`.

3. **Amplitude sum order in Section 3.3, Lemma 3(iii) (`final1D.tex:459`, `arXiv:2305.09902v1`)**
   - **Printed claim:** For all $\mu_{CF} \le \mu \le \mu_G$, Lemma 3(iii) prints
     $C^- + C^+ = \mathcal{O}(a/\omega)$.
   - **Discrepancy:** At $\mu = \mu_{CF}$, the symmetric periodic orbit has exact crossing angle
     $a = 0$ while $C^- + C^+ = 4A / (4 + \omega^2) > 0$, so $|C^- + C^+| \le C(a/\omega)$ fails
     for every constant $C$.
   - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.lemma3_iii_sum_counterexample_at_cf`
     (`CyclicFoldLemma3.lean`). The sharp uniform bound $C^- + C^+ = \mathcal{O}(a/\omega + 1/\omega^2)$
     (together with $C^- - C^+ = \mu + \mathcal{O}(a/\omega^2)$ and $\langle x \rangle = \mathcal{O}(a/\omega)$)
     is proved in `Papers.arxiv_2305_09902.lemma3_iii_amplitudes_and_mean`.

4. **Missing amplitude factor `A` in Appendix B, Eq. `\label{35}` (`final1D.tex:1293`) and quadratic vertex slip (`final1D.tex:1313-1317`, `arXiv:2305.09902v1`)**
   - **Printed claims:**
     - Eq. `\label{35}` (`final1D.tex:1293`) prints $D^- - D^+ = \nu + \frac{2}{\omega}[-\pi\sin(a) + a\nu] + \mathcal{O}(1/\omega^2)$, omitting the factor $A$ in $-\pi A \sin(a)$.
     - Lines `final1D.tex:1313-1317` omit $1/\omega$ in $\pi\mu/4$, replace $A$ by $\lambda$, drop $1/2$ on $a_1^2$, and report the minimum of $a_1^2 + P a_1 + Q$ at $a_1 = -P/2$ as $-P^2/2 + Q$ rather than $Q - P^2/4$.
   - **Formal counterexamples & repairs:**
     - `Papers.arxiv_2305_09902.appendixB_eq35_missing_A_counterexample` (`CyclicFoldLemma3.lean`)
       refutes the literal `\label{35}` asymptotic for every $A > 0$ with $A \neq 1$;
       `Papers.arxiv_2305_09902.appendixB_eq35_repaired` (`CyclicFoldLargeOmega.lean`) proves the
       sharp identity with $-\pi A \sin(a)$.
     - `Papers.arxiv_2305_09902.appendixB_quadratic_vertex_counterexample` and
       `Papers.arxiv_2305_09902.appendixB_quadratic_vertex_identity` (`CyclicFoldLemma3.lean`)
       record the exact vertex $Q - P^2/4 > -P^2/2 + Q$ for $P \neq 0$.
     - Using the exact closed-form cyclic-fold value `cyclicFoldMu`,
       `Papers.arxiv_2305_09902.cyclicFoldMu_large_omega_isBigO` (`CyclicFoldAsymptotics.lean`)
       proves Lemma 2(i) directly with the exact constant $L = 4 - \pi^2/3 \in (0.70, 0.72)$
       (`Papers.arxiv_2305_09902.cyclicFoldLargeOmegaCoeff_bounds`).

5. **Branch sign in Section 3.4, Eq. `\label{nov5}` #1 (`final1D.tex:552`, `arXiv:2305.09902v1`)**
   - **Printed claim:** Eq. `\label{nov5}` #1 (`final1D.tex:552`) prints
     $a = \phi + \arccos\!\bigl(\mu \sqrt{1 + \omega^2/4} / A\bigr)$ with $\tan\phi = \omega/2$.
   - **Discrepancy:** Every physical sign-changing periodic orbit with $0 \le a < b \le \pi$
     satisfies $a < \phi < b$, so the $+\arccos$ branch never holds on physical orbits.
   - **Formal counterexamples & repair:** `Papers.arxiv_2305_09902.crossing_angle_lt_phaseShift`,
     `Papers.arxiv_2305_09902.nov5_plus_branch_counterexample`, and
     `Papers.arxiv_2305_09902.nov5_plus_branch_counterexample_at_cf` (`CyclicFoldSmallOmega.lean`).
     The sharp repaired minus branch is proved in `Papers.arxiv_2305_09902.nov5_minus_branch_exact`
     and `Papers.arxiv_2305_09902.nov5_cos_sub_phaseShift_approx`.

6. **Implicit derivative symbol and branch-phase condition in Section 4.4, Eq. `\label{sgndmurdc}` (`forcing+phase.tex:110, 115`, `arXiv:2305.09902v1`)**
   - **Printed claims:** Line 110 prints $\sin(c(\mu_0 - \mu_r))$ with a stray symbol $c$ in place
     of $\Omega$; line 115 asserts $\partial\mu_r/\partial\Omega > 0$ from $g_{\mathrm{NS}}'(\mu_r) < 0$
     without stating the required branch phase condition $\sin(\Omega(\mu_0 - \mu_r)) < 0$.
   - **Discrepancy:** At a root with $g_{\mathrm{NS}}'(\mu_r) < 0$ and $\mu_r < \mu_0$, the sign of
     $\partial\mu_r/\partial\Omega$ is opposite to the sign of $\sin(\Omega(\mu_0 - \mu_r))$; when
     $\sin(\Omega(\mu_0 - \mu_r)) > 0$, one gets $\partial\mu_r/\partial\Omega < 0$.
   - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.deriv_root_gNS_sign_counterexample`
     (`PhaseSensitivity.lean`, at $\mu_0 = 2, A = 1, \Omega = 1/2$). The exact formula, local $C^1$
     branch existence, positive witness, and sharp equivalence
     $\partial\mu_r/\partial\Omega > 0 \iff \sin(\Omega(\mu_0 - \mu_r)) < 0$ are proved in
     `Papers.arxiv_2305_09902.deriv_root_gNS_eq`,
     `Papers.arxiv_2305_09902.exists_local_C1_root_branch_gNS`,
     `Papers.arxiv_2305_09902.exists_rising_root_branch_gNS`, and
     `Papers.arxiv_2305_09902.deriv_root_gNS_pos_iff`.

7. **Reversed envelope inequality in Section 4.4, Eq. `\label{muTPbound}` (`forcing+phase.tex:121`, `arXiv:2305.09902v1`)**
   - **Printed claim:** Eq. `\label{muTPbound}` (`forcing+phase.tex:121`) prints
     $$A + \mu_\epsilon < \mu_{TP} < A + \mu_\epsilon - \frac{2\pi\epsilon}{\omega}.$$
   - **Discrepancy:** Since $2\pi\epsilon/\omega > 0$ for $\epsilon, \omega > 0$, the printed
     double inequality is unsatisfiable; the two inequality signs are reversed relative to the
     intended envelope $[A + \mu_\epsilon - 2\pi\epsilon/\omega, A + \mu_\epsilon]$.
   - **Formal disproofs & repairs:** `Papers.arxiv_2305_09902.muTPbound_literal_disproof` and
     `Papers.arxiv_2305_09902.muTPbound_fig5b_disproof_and_upper` (`PhaseEnvelope.lean`). The
     repaired unconditional strict upper bound $\mu_{TP} < A + \mu_\epsilon$ is proved in
     `Papers.arxiv_2305_09902.nonSmoothTippingMu_lt_zero_freq`, and root existence inside the
     repaired envelope $[A + \mu_\epsilon - 2\pi\epsilon/\omega, A + \mu_\epsilon]$ is proved in
     `Papers.arxiv_2305_09902.exists_root_gNS_in_reversed_envelope`.

8. **Branch-counting formulas `\label{murneg}`, and Figure 5(b) `n_max` value (`forcing+phase.tex:138, 142-155`, `arXiv:2305.09902v1`)**
   - **Printed claims:**
     - Eq. `\label{murneg}` (`forcing+phase.tex:138`) omits the factor $\epsilon$ on the right-hand
       side and writes $\mathcal{O}(\sqrt{\mu_\epsilon})$ even though $\mu_\epsilon < 0$.
     - Eq. `\label{nmax}` (`forcing+phase.tex:143-145`) drops the $2n\pi$ branch index in its first
       expression for $Q(n; \omega)$, and writes unconstrained $\arg\min_n Q(n; \omega)$ while
       stating $Q(n; \omega) > 0$ inline.
     - Line `forcing+phase.tex:154` states that `\label{nmax}` gives $n_{\max} = 8$ and $n_{\max} = 3$
       for $\omega = 1$, $\mu_0 = 2\mu_G$ with $\epsilon = 0.02$ and $\epsilon = 0.05$, respectively.
   - **Formal counterexamples & repairs (`PhaseBranchCounting.lean`, `PhaseEnvelope.lean`):**
     - `Papers.arxiv_2305_09902.nonSmoothTippingMu_unforced_neg` ($\mu_\epsilon < 0$) and
       `Papers.arxiv_2305_09902.murneg_literal_counterexample` (establishing $\mu_\epsilon < 0$,
       $\sqrt{-\mu_\epsilon} > 0$, and that the omitted factor $\epsilon$ alters the scaled term
       for all $\epsilon \neq 1, n \ge 1$).
     - `Papers.arxiv_2305_09902.QLiteral_independent_of_n` (the first formula in `\label{nmax}`
       is independent of $n$) and `Papers.arxiv_2305_09902.tendsto_QBranch_atBot_and_no_unconstrained_min` /
       `Papers.arxiv_2305_09902.tendsto_QBranchNeg_atBot_and_no_unconstrained_min` ($Q(n; \omega) \to -\infty$,
       so unconstrained $\arg\min_n$ does not exist).
     - Constrained to $Q(n; \omega) > 0$, `Papers.arxiv_2305_09902.existsUnique_pos_min_QBranch`
       and `Papers.arxiv_2305_09902.existsUnique_pos_min_QBranchNeg` establish existence and
       uniqueness of $n_{\max}$. For Figure 5(b) with $A = 1, \omega = 1, K = 10, \mu_0 = 2\mu_G$,
       $\epsilon = 0.05$ indeed gives $n_{\max} = 3$ (`Papers.arxiv_2305_09902.nmax_fig5b_eq_three`),
       whereas $\epsilon = 0.02$ gives $n_{\max} = 6 \neq 8$ on both branch conventions
       (`Papers.arxiv_2305_09902.nmax_fig5b_eps002_eq_six`).

9. **Omitted derivative term in Section 5.1, Lemma 6 proof variational ODE (`final1D.tex:957-958`, `arXiv:2305.09902v1`)**
   - **Printed claim:** Differentiating `\label{dec2}` with respect to $\alpha$, the proof writes
     $\frac{dx_\alpha}{dt} = \frac{2 x x_\alpha}{\sqrt{x^2 + \alpha^2}} - 2$ with $x_\alpha'(0) = -2$.
   - **Discrepancy:** Differentiating $2\sqrt{x^2 + \alpha^2} - 2\alpha$ with respect to $\alpha$
     produces an additional positive term $+2\alpha/\sqrt{x^2 + \alpha^2}$, so at $t = 0$ with
     $x_0 = 0$ one has $x_\alpha'(0) = 0 \neq -2$. Nevertheless, Lemma 6 itself remains true.
   - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.lemma6_variational_ode_counterexample`
     (`Smoothing.lean`). Using the exact variational ODE (`Papers.arxiv_2305_09902.hasDerivAt_smoothedSolAlphaDeriv`,
     `Papers.arxiv_2305_09902.hasDerivAt_smoothedSol_alpha`), we prove $x_\alpha(t) < 0$ for all
     $t > 0$ (`Papers.arxiv_2305_09902.smoothedSolAlphaDeriv_neg`) and all monotonicity and
     implicit-derivative conclusions of Lemma 6 (`Papers.arxiv_2305_09902.tippingTime_lt_of_lt`,
     `Papers.arxiv_2305_09902.tippingMu_lt_of_lt`, `Papers.arxiv_2305_09902.hasDerivAt_tippingTime_alpha`,
     with positive witness `Papers.arxiv_2305_09902.lemma6_tipping_alpha_nonvacuous`).

10. **Exact vs. asymptotic limit in Section 5.2, Lemma 7(i), Eq. `\label{apr1}` (`final1D.tex:991`, `arXiv:2305.09902v1`)**
    - **Printed claim:** Lemma 7(i) writes $\mu_{TP}(\alpha) \to -\epsilon\log(2K/\epsilon)/2 \equiv \mu_{TP}(0)$
      as $\alpha \to 0$.
    - **Discrepancy:** As $\alpha \to 0^+$, $\mu_{TP}(\alpha)$ converges to the exact non-smooth
      tipping value `nonSmoothTippingMu 1 ε 0 0 0 K`, which is strictly less than
      $-(\epsilon/2)\log(2K/\epsilon)$ for every $\epsilon > 0, K > 0$ (missing the $-\epsilon/2$
      and higher-order terms of Lemma 1).
    - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.nonSmoothTippingMu_lt_apr1_bound`
      and `Papers.arxiv_2305_09902.apr1_limit_counterexample` (`SmoothingLimits.lean`). The exact
      continuity limits and strict sandwich $\mu_{TP}(\infty) < \mu_{TP}(\alpha) < \mu_{TP}(0)$ are
      proved in `Papers.arxiv_2305_09902.tendsto_tippingMu_zero_unforced` and
      `Papers.arxiv_2305_09902.tippingMu_mem_Ioo`.

11. **Missing $1/c_0^3$ factor in Section 5.2 crossover threshold $\alpha_0$ (`final1D.tex:1041`, `arXiv:2305.09902v1`)**
    - **Printed claim:** `final1D.tex:1041` states
      $c_0 \alpha^{1/3} \epsilon^{2/3} < \epsilon\log(2K/\epsilon)/2$ when
      $\alpha < \epsilon(\log(2K/\epsilon)/2)^3 \equiv \alpha_0$, noting $c_0 > 1$.
    - **Discrepancy:** Because $c_0 > 1$ (`Papers.arxiv_2305_09902.one_lt_airyFirstZero`), the
      exact equivalence requires dividing by $c_0^3$; for every $\alpha \in (\alpha_0/c_0^3, \alpha_0)$,
      the printed inequality reverses.
    - **Formal counterexample & repair:** `Papers.arxiv_2305_09902.alpha0_threshold_counterexample`
      and `Papers.arxiv_2305_09902.snb_lt_apr1_iff` (`SmoothingLimits.lean`).
