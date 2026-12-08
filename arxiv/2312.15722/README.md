# Frequency-Domain Identification of Discrete-Time Systems using Sum-of-Rational Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2312.15722v1` (*Frequency-Domain Identification of Discrete-Time Systems using Sum-of-Rational Optimization*, Mohamed Abdalmoaty, Jared Miller, Mingzhou Yin, and Roy S. Smith).

## Source & Attribution

- **Title**: *Frequency-Domain Identification of Discrete-Time Systems using Sum-of-Rational Optimization*
- **Author(s)**: Mohamed Abdalmoaty, Jared Miller, Mingzhou Yin, Roy S. Smith
- **Copyright**: Copyright © 2023 Mohamed Abdalmoaty, Jared Miller, Mingzhou Yin, Roy S. Smith (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15722 (`arXiv:2312.15722v1`); DOI: https://doi.org/10.3929/ethz-b-000646581; arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every theorem in [`Papers/arxiv_2312_15722/`](Papers/arxiv_2312_15722/) and its submodules is formalized with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and all declarations scoped inside `namespace Papers.arxiv_2312_15722`.

- **Errata and repaired statements**: The unguarded measure-LP lower-bound claim `thm:meas_lower_bound` over $\mathbb{K}_0$ (`sections/rational_sysid.tex:171-202`) fails when $\mathbb{K}_0$ includes a pole-zero cancellation point; its formal refutations (`err1_refutes_thm_meas_lower_bound`, `proof_step_dirac_zero_nu_infeasible`, and the nontrivial `n = 2` removable-singularity cancellation witness `err2_pole_zero_cancellation_witness`) and the Table 1 / Section 4.2 combinatorial notes are proved in [`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean) and documented in [Formalization Notes](#formalization-notes), while the regular-locus / pole-free-minimizer repairs are proved in [`MeasureLP.lean`](Papers/arxiv_2312_15722/MeasureLP.lean).
- **Numerical simulation sections (`sections/examples.tex`)**: For Section 5.1 (`eq:truth_3`, `eq:mse_3`), the exact plant transfer functions, root factorization $\{0.98, -0.4 \pm 0.7j\}$, $\delta = 10^{-4}$ Schur–Cohn stability margins (`aCirc3_mem_KsSet`, `aHat3_mem_KsSet`), box Archimedean properties, standing assumptions (`ex1_assumption1_assumption2`), and the exact global-optimality certification theorem (`ex1_global_optimality_certificate`) are formally proved. Empirical solver runs (`MATLAB`/`GloptiPoly`/`Mosek`/`CS-TSSOS` values in Table 2 and Figure 1) and the Monte-Carlo tests in Section 5.2 (Figure 2) depend on non-deterministic random noise samples not reproduced in the preprint.

## Module Inventory

| Module | Summary |
| :--- | :--- |
| [`Papers/arxiv_2312_15722/`](Papers/arxiv_2312_15722/) | Public umbrella exporting all four paper modules. |
| [`Defs.lean`](Papers/arxiv_2312_15722/Defs.lean) | Discrete-time rational transfer function `B(z⁻¹)/(1+A(z⁻¹))`, weighted frequency MSE `J_D`, real sum-of-squares decompositions `p_f, q_f`, Schur–Cohn PMI stability locus `S_δ` and `K_s`, standing assumptions (`Assumption1`, `Assumption2`), and optimization formulations (`sysidOpt`, `sysidRatOpt`, `sysidMeasLP`, `sysidSDP_K0`, `sysidSDP_Ks`). |
| [`MeasureLP.lean`](Papers/arxiv_2312_15722/MeasureLP.lean) | Denominator sign lemmas (`lem_qPoly_nonneg_K0`, `lem_qPoly_pos_Ks`), objective nonnegativity (`cor_sysidOpt_nonneg`), repaired `K_0` regular-locus lower bounds (`sysidMeasLP_K0_le_opt_regularLocus`), measure-LP equivalence over `K_s` (`sysidMeasLP_Ks_eq_opt`), and single-measure equivalence (`sysidSingleMeasLP_eq_sysidOpt_Ks`). |
| [`HierarchyAndExamples.lean`](Papers/arxiv_2312_15722/HierarchyAndExamples.lean) | SDP hierarchy monotonicity (`sysidSDP_K0_mono`, `sysidSDP_Ks_mono`), asymptotic convergence `p*_d → P*` over `K_s` (`tendsto_sysidSDP_Ks`), Table 1 / Section 4.2 block dimensions, flat-truncation global and `ε`-optimal plant recovery (`exists_global_optimal_plants_Ks`, `exists_eps_optimal_plant_Ks`), and the Section 5.1 fixed third-order system results. |
| [`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean) | Standard-Lean-axioms counterexamples (`n = 1` refutation and `n = 2` removable-singularity pole-zero cancellation witness), `ν_f = 0` proof-step refutation, and Table 1 / Section 4.2 binomial and block-dominance verifications. |
| [Formalization Notes](#formalization-notes) | Detailed documentation of source discrepancies, counterexamples, and repaired statements. |

## Formalization Notes

This document records statement and typographical discrepancies identified in the compiled LaTeX source of `arXiv:2312.15722v1` (*Frequency-Domain Identification of Discrete-Time Systems using Sum-of-Rational Optimization*, Mohamed Abdalmoaty, Jared Miller, Mingzhou Yin, Roy S. Smith) during formalization in Lean 4, together with the verified formalizations in [`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean), [`MeasureLP.lean`](Papers/arxiv_2312_15722/MeasureLP.lean), and [`HierarchyAndExamples.lean`](Papers/arxiv_2312_15722/HierarchyAndExamples.lean) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Measure-LP Lower Bound over $\mathbb{K}_0$ (`thm:meas_lower_bound`, `sections/rational_sysid.tex:171-202`)

### Statement discrepancy (`sections/rational_sysid.tex:171-174`)

Theorem `thm:meas_lower_bound` states that the measure linear program \eqref{eq:rational_meas_sparse} lower-bounds \eqref{eq:gain_base} with $p^* \le P^*$ over $\mathbb{K}_0$ under Assumptions 1 and 2 (`\label{assum1}`, `\label{assum2}` at `sections/rational_sysid.tex:8-21`), without requiring $(a, b) \in \mathbb{K}_0$ to avoid frequency-grid poles $1 + A(e^{-j\omega_f}) = 0$.

When $\mathbb{K}_0$ contains a point $(\bar{a}, \bar{b})$ exhibiting a pole-zero cancellation at a frequency $\omega_f$ (a removable singularity explicitly analyzed in lines 189–191 of the source proof), $\mathcal{J}_\mathcal{D}(\bar{a}, \bar{b})$ can remain finite and strictly smaller than the measure-LP infimum $p^*$, because the marginal equality constraints
\[
  \langle a^\alpha b^\beta q_f(a), \nu_f \rangle = \langle a^\alpha b^\beta, \mu \rangle
\]
force $\int_{\mathbb{K}_0} q_f(a)\, d\nu_f(a,b) = 1$ even when $q_f(\bar{a}) = 0$.

- **Formalized $n = 1, N_f = 1$ counterexample** ([`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean), `Papers.arxiv_2312_15722.err1_refutes_thm_meas_lower_bound`): Take $n = 1$, $N_f = 1$, $\omega_1 = 0$, $G_1 = 0$, $W_1 = 1$, and the compact finite BSA set
  \[
    \mathbb{K}_0 = \{(-1, 0)\} \cup \{(a, 2a + 2) : a \in [0, 1]\}
  \]
  cut out by `G_err1`. Here `err1_assumption1` holds with $(a^*, b^*) = (-1, 0) \in \mathbb{K}_0$ (a global minimizer over $\mathbb{K}_0$, `err1_minimizer`), `err1_assumption2` holds via $(0, 2) \in \mathbb{K}_0$, and at $(-1, 0)$ the numerator satisfies $B(z^{-1}) = 0$ identically (`numPolyVal_bStar_err1_eq_zero`). For every $z \ne 1$, $1 + A(z^{-1}) \ne 0$ (`err1_denPolyVal_ne_zero`) and $G(z; (-1, 0)) = 0$ (`err1_transferFunction_eq_zero`), giving removable-singularity transfer limit $0 = G_1$ and analytic MSE limit $0$ as $z \to 1$ (`err1_transferFunction_tendsto_zero`, `err1_freqMSE_tendsto_zero`); Lean's totalized `weightedFreqMSE` at $(-1, 0)$ also evaluates to $0$ (matching that removable-singularity limit only because $b^* = 0$ and $G_1 = 0$), yielding $P^* = 0$ (`err1_sysidOpt_eq_zero`), whereas on `K0Set G_err1 ∩ regularLocus 1 1 ω_err1` the MSE is identically $4$ (`err1_regularLocus_mse`). On the other hand, $p_1(a, b) = 4 q_1(a)$ everywhere on $\mathbb{K}_0$ (`err1_pPoly_eq_four_mul_qPoly`), so every feasible pair $(\mu, \nu_1)$ has measure-LP objective $4$ (`err1_measObj_eq_four_of_feasible`) and $p^* = 4$ (`err1_sysidMeasLP_eq_four`), refuting $p^* \le P^*$.
- **Nontrivial $n = 2, N_f = 1$ pole-zero cancellation witness** ([`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean), `Papers.arxiv_2312_15722.err2_pole_zero_cancellation_witness`): With $n = 2$, $N_f = 1$, $\omega_1 = 0$, $G_1 = 2$, $W_1 = 1$, and $\mathbb{K}_0 = \{0, (-3/2, 1/2, 1, -1)\}$ (`G_err2`), Assumptions 1 and 2 hold (`err2_assumption1`, `err2_assumption2`). At $\bar{x} = (-3/2, 1/2, 1, -1)$, $1 + A(z^{-1}) = (1 - z^{-1})(1 - \tfrac{1}{2}z^{-1})$ and $B(z^{-1}) = (1 - z^{-1})z^{-1} \not\equiv 0$ cancel away from $z = 1$ to give removable-singularity limit $2 = G_1$ and analytic MSE limit $0$ as $z \to 1$ (`err2_transferFunction_tendsto_two`, `err2_freqMSE_tendsto_zero`), while at $\bar{x}$ both polynomials vanish ($p_1(\bar{x}) = q_1(\bar{x}) = 0$, `err2_eval_xBar`), the regular-locus MSE at $0 \in \mathbb{K}_0 \cap \mathrm{regularLocus}$ is $4$ (`err2_regularLocus_mse`), and every feasible measure-LP pair gives `sysidMeasLP = 4` (`err2_sysidMeasLP_eq_four`), strictly above the analytic removable-singularity MSE limit $0$.

### Proof-step discrepancy (`sections/rational_sysid.tex:187-198`)

For a plant $(\bar{a}, \bar{b})$ with $q_f(\bar{a}) = 0$ at $f \in \mathcal{F}$, the proof sets $\mu = \delta_{(\bar{a}, \bar{b})}$ and $\nu_f = 0$ for $f \in \mathcal{F}$, arguing that $\nu_f$ is unrestricted by the marginal constraint \eqref{eq:rational_meas_sparse_mult}. However, evaluating \eqref{eq:rational_meas_sparse_mult} at $(\alpha, \beta) = (0, 0)$ yields $\langle q_f, 0 \rangle = 0 \ne 1 = \langle 1, \delta_{(\bar{a}, \bar{b})} \rangle$. More generally, any measure $\nu_f$ supported where $q_f = 0$ (including any scalar multiple $c\,\delta_{(\bar{a}, \bar{b})}$) violates the $(0, 0)$ constraint against every probability measure $\mu$.

- **Formalized refutations** ([`Errata.lean`](Papers/arxiv_2312_15722/Errata.lean)): `Papers.arxiv_2312_15722.proof_step_dirac_zero_nu_infeasible`, `proof_step_dirac_at_pole_infeasible`, and `proof_step_ae_qPoly_zero_infeasible`.

### Repaired statement (`MeasureLP.lean`)

Restricting the infimum $P^*$ to the regular locus $\{(a, b) \in \mathbb{K}_0 \mid \forall f,\, 1 + A(e^{-j\omega_f}) \ne 0\}$ (`regularLocus`), or assuming a minimizer $(a^*, b^*)$ on $\mathbb{K}_0$ lies in `regularLocus` (cf. the inline author note at `sections/rational_sysid.tex:146`), makes $p^* \le P^*$ valid:
- `Papers.arxiv_2312_15722.sysidMeasLPEReal_K0_le_optEReal_regularLocus`,
- `Papers.arxiv_2312_15722.sysidMeasLP_K0_le_opt_regularLocus`,
- `Papers.arxiv_2312_15722.sysidMeasLP_K0_le_opt_of_minimizer_regularLocus`.

Over $\mathbb{K}_s$ ($\delta > 0$), every point belongs to `regularLocus` (`lem_qPoly_pos_Ks`), so equality $p^* = P^*$ (`sysidMeasLP_Ks_eq_opt`) holds without further restriction.

### 2. SDP Hierarchy & Table 1 Typographical and Dimension Notes (`sections/rational_sdp.tex:31,58,63-65`)

1. **Corollary index typo (`sections/rational_sdp.tex:31`)**: The statement writes $p^*_k \le p^*_{d+1}$ for all $d$; the intended statement is $p^*_d \le p^*_{d+1}$ (formalized for all $d_1 \le d_2$ as `sysidSDP_K0_mono` and `sysidSDP_Ks_mono` in [`HierarchyAndExamples.lean`](Papers/arxiv_2312_15722/HierarchyAndExamples.lean)).
2. **Table 1 index typo (`sections/rational_sdp.tex:58`)**: Row 2, Column 4 prints $n\binom{2n+d}{k}$ for the size of $\mathbb{M}_{d+1}[\mathcal{S} y^f]$ ($\mathbb{K}_s$) instead of $n\binom{2n+d}{d}$ (verified as `card_sdp_Ks_nu_pmi` and `table1_card_nu_blocks`).
3. **Binomial complementary index (`sections/rational_sdp.tex:65`)**: The text writes $\binom{2n+d+1}{2n+1}$ for the size of $\mathbb{M}_{d+1}[1 y^f]$ ($\mathbb{K}_0$). The complementary identity for $\binom{2n+d+1}{d+1}$ is $\binom{2n+d+1}{2n}$, not $\binom{2n+d+1}{2n+1}$; at $n = d = 1$, $\binom{4}{3} = 4 \ne 6 = \binom{4}{2}$ (`Papers.arxiv_2312_15722.table1_binomial_index_mismatch_witness`).
4. **Stabilizing-PMI vs. moment block size (`sections/rational_sdp.tex:63-65`)**: The text states that the largest PSD block for $\mathbb{K}_s$ occurs in the stabilizing-PMI block $\mathbb{M}_{d+1}[\mathcal{S} y^f]$ of size $n\binom{2n+d}{d}$ rather than the moment block $\mathbb{M}_{d+1}[1 y^f]$ of size $\binom{2n+d+1}{d+1}$. In fact,
   \[
     \binom{2n+d+1}{d+1} \le n\binom{2n+d}{d} \iff 2n + d + 1 \le n(d + 1)
   \]
   (`Papers.arxiv_2312_15722.table1_pmi_dominance_iff`), which fails whenever $d = 1$ (since $2n + 2 > 2n$) and at all pairs with $n(d-1) < d+1$, such as the Section 5.1 benchmark setting $n = 3, d = 1$ where $21 < 28$ (`table1_pmi_dominance_iff_and_counterexample`). All SDP convergence and recovery theorems are unaffected.
