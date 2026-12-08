# On receding-horizon approximation in time-varying optimal control (`arXiv:2305.06010v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, assumptions, lemmas, propositions, theorems, remarks, and
corollaries from Jintao Sun and Michael Cantoni, *On receding-horizon approximation in
time-varying optimal control* (`arXiv:2305.06010v2`).

## Source & Attribution

- **Title**: *On receding-horizon approximation in time-varying optimal control*
- **Author(s)**: Jintao Sun, Michael Cantoni
- **Copyright**: Copyright © 2023 Jintao Sun, Michael Cantoni (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.06010 (`arXiv:2305.06010v2`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live inside `namespace Papers.arxiv_2305_06010` and are
  re-exported by [Papers/arxiv_2305_06010/](Papers/arxiv_2305_06010/).
- **Source Discrepancies**: Two minor, repairable discrepancies in the source preprint (Lemma 9
  and part 3 of Remark 1) are documented in [Formalization Notes](#formalization-notes) with formal
  counterexamples and sharp repairs in `Papers/arxiv_2305_06010/Errata.lean`. Every downstream
  main result (`Theorem 1`–`Theorem 4`, `Corollary 1`) holds verbatim.
- **Non-Vacuity**: Both the standing assumptions (`tvTwoByTwoSystem_standingAssumptions` on a
  nontrivial $2 \times 2$ time-varying system in `Errata.lean`) and the horizon lower-bound
  hypothesis of Corollary 1 (`exists_horizon_satisfying_corollary` in `Synthesis.lean`) are
  constructively witnessed.

## Module Map

| Module | Paper Section | Key Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_06010/Prelims.lean` | Section 1 | Matrix logarithm (`matLog`), Förstner/Riemannian distance identities (`forstnerDist_eq_frobenius_norm_matLog`), spectral norm bounds (`l2_opNorm_matLog_eq_log`, `l2_opNorm_sub_le_mul_exp_forstnerDist`). |
| `Papers/arxiv_2305_06010/LiftedLQR.lean` | Section 2 | `LtvSystemData`, Assumptions 1–4 (`HasBoundedData`, `HasInvertibleStateMatrices`, `IsUniformlyCtrlObs`, `HasUniformLiftedCtrlObs`, `StandingAssumptions`), lifted matrices (`liftedA`, `liftedB`, `liftedQ`, `liftedR`), completion of squares, and trajectory/cost equivalence. |
| `Papers/arxiv_2305_06010/LiftedBounds.lean` | Section 2 | Remark 1 parts 1–2 (`isUnit_liftedA`, `surjective_liftedB_mulVecLin`) and uniform operator-norm / inverse-norm bounds on lifted data (`l2_opNorm_liftedA_le`, `liftedQ_posDef_and_inv_l2_opNorm_le`, `liftedBBt_posDef_and_inv_l2_opNorm_le`, `liftedA_isUnit_and_inv_l2_opNorm_le`). |
| `Papers/arxiv_2305_06010/ForstnerContraction.lean` | Section 2 & 6 | Förstner metric triangle inequality (`forstnerDist_triangle`), positive-definite additive shift contraction (`forstnerDist_add_posDef_le`), Woodbury Riccati inversion, and general Riccati contraction (`riccatiStep_forstnerDist_le`). |
| `Papers/arxiv_2305_06010/InfiniteHorizonRiccati.lean` | Section 2 | Lifted Riccati recursion (`liftedRiccati`, `liftedRiccatiIter`), Remark 3 (`liftedD_eq_sqrt_woodbury`), uniform upper bound (`liftedRiccati_le_riccatiUpperBound`), contraction (`exists_uniform_riccati_contraction`), infinite-horizon solution `liftedInfRiccati`, existence (`liftedInfRiccati_eq_riccati`), and uniqueness (`liftedInfRiccati_unique`). |
| `Papers/arxiv_2305_06010/RecedingHorizon.lean` | Section 2 & 3 | Infinite-horizon value equivalence (`unliftedInfValue_eq_quad`, Remark 2 `unliftedInfCost_unliftedOptControl`), finite-horizon value `W_T` (`liftedValue_eq_quad`, `liftedValue_liftedInfRiccati`), receding-horizon and one-step policy equivalence (`rhPolicy0_eq_oneStepPolicy`), sampled-data correspondence (`unliftedInfCost_rhUnliftedControl`), and performance loss (`perfLoss`, `perfLossReal`). |
| `Papers/arxiv_2305_06010/Stability.lean` | Section 4 & 5 | Closed-loop exponential stability for receding-horizon and one-step policies (`mpc_exponential_stable`, `mpc_1step_exponential_stable`), Riccati monotonicity (`riccati_monotone`), repaired Lipschitz bound (`liftedValue_one_sub_le`), and one-step performance-loss bound (`oneStep_regret_bound`). |
| `Papers/arxiv_2305_06010/Synthesis.lean` | Section 6 | Synthesized terminal penalty (`terminalPenalty`, `bddAbove_l2_opNorm_terminalPenalty`), one-step sequence (`synthHatX_properties`), Riccati contraction (`riccati_forstner_contraction`), uniform Riemannian distance bound (`synthDeltaBar_spec`), performance-loss bound in horizon `T` (`rh_synthesis_regret_bound`, `rh_synthesis_regret_bound_of_bounds`), horizon lower bound (`rh_horizon_lower_bound`), and joint non-vacuity (`exists_horizon_satisfying_corollary`). |
| `Papers/arxiv_2305_06010/Errata.lean` | Errata & Witnesses | Formal counterexamples to literal Lemma 9 (`not_literal_lemma_tilde_v_lipschitz`) and Remark 1 part 3 (`not_literal_rem_lifted_props_posDef_Q`), sharp repair (`posDef_liftedQ_iff_injective_liftedXi`), and nontrivial $2 \times 2$ time-varying witness (`tvTwoByTwoSystem_standingAssumptions`). |

## Source-to-Lean Index

| Source Item (`root.tex`) | Lean Declaration(s) in `Papers.arxiv_2305_06010` | Notes |
| :--- | :--- | :--- |
| Definition 1 (`def:Riemannian`, L197) | `Matrix.forstnerDist`, `forstnerDist_eq_sqrt_sum_sq_log_eigenvalues` | Canonical `PaperLib.Analysis.Matrix.ForstnerDistance` carrier |
| Definition 2 (`def:log`, L207) | `matLog`, `exp_matLog`, `eq_matLog_of_exp_eq_of_isSymm` | Functional calculus `cfc Real.log` |
| Lemma 1 (`lemma:logm`, L221) | `exp_inv_mul_diagonal_log_mul`, `matLog_unitary_conj_diagonal` | Similarity & unitary diagonalization |
| Lemma 2 (`lemma:log_symmetric`, L238) | `matLog_isSymm` | Symmetric matrix logarithm |
| Lemma 3 (`lemma:delta_invariant`, L242) | `forstnerDist_eq_frobenius_norm_matLog`, `Matrix.forstnerDist_inv`, `Matrix.forstnerDist_conj_of_isUnit` | Frobenius log formula & invariances |
| Lemma 4 (`lemma:log_norm`, L249) | `l2_opNorm_matLog_eq_log` | $\Vert \log(M) \Vert_2 = \log \Vert M \Vert_2$ for $\lambda_{\min}(M) \ge 1$ |
| Lemma 5 (`lemma:u-v_bound`, L256) | `l2_opNorm_sub_le_mul_exp_forstnerDist` | $\Vert Y - Z \Vert_2 \le \Vert Z \Vert_2 (e^{\delta(Y, Z)} - 1)$ |
| Assumptions 1–4 (L294–411) | `HasBoundedData`, `HasInvertibleStateMatrices`, `IsUniformlyCtrlObs`, `HasUniformLiftedCtrlObs`, `StandingAssumptions` | Verified jointly on `tvTwoByTwoSystem` |
| Remark 1 (`rem:lifted_props`, L405) | `isUnit_liftedA`, `surjective_liftedB_mulVecLin`, `not_literal_rem_lifted_props_posDef_Q`, `posDef_liftedQ_iff_injective_liftedXi` | Parts 1–2 verbatim; part 3 repaired (see [Formalization Notes](#formalization-notes)) |
| Lemma 6 (`lemma:equivalence`, L476) | `unliftedInfValue_eq_liftedInfValue`, `unliftedInfValue_eq_quad` | Equivalence of original and lifted optimal costs |
| Remark 2 (L480) | `unliftedOptControl`, `unliftedOptControl_block`, `unliftedInfCost_unliftedOptControl` | Optimal unlifted feedback realization |
| Remark 3 (`rem:PDricc`, L500) | `liftedD`, `liftedD_eq_sqrt_woodbury`, `posSemidef_liftedD` | Positive-definiteness of Riccati recursion |
| Remark 4 (`eq:rh_unlifted`, L568) | `rhUnliftedControl`, `rhUnliftedControl_block`, `unliftedInfCost_rhUnliftedControl` | Sampled-data unlifted receding-horizon policy |
| Lemma 7 (`lemma:p_opt`, L652) | `liftedValue_eq_quad`, `liftedValue_liftedInfRiccati`, `rhOptimalPlan_unique` | Quadratic form of $W_T$ and optimality of $P_{t+T}$ |
| Theorem 1 (`theorem:mpc_stable`, L845) | `mpc_exponential_stable`, `rh_lyapunov_decrease` | Exponential stability for receding-horizon policy |
| Theorem 2 (`theorem:mpc_1step_stable`, L1147) | `mpc_1step_exponential_stable`, `oneStep_lyapunov_decrease` | Exponential stability for one-step policy |
| Lemma 8 (`lemma:ric_monotone`, L1256) | `riccati_monotone` | Monotonicity of $\mathcal{R}_t$ in Loewner order |
| Lemma 9 (`lemma:tilde_v_lipschitz`, L1268) | `liftedValue_one_sub_le`, `not_literal_lemma_tilde_v_lipschitz` | Repaired with $\Vert \mathcal{R}_t(P) \Vert_2$ (see [Formalization Notes](#formalization-notes)) |
| Theorem 3 (`theorem:regret_bound`, L1354) | `oneStep_regret_bound` | One-step performance-loss bound |
| Remark 5 (`rem:X_tT_finite`, L1541) | `terminalPenalty`, `bddAbove_l2_opNorm_terminalPenalty` | Uniform boundedness of $X_{t+T}$ |
| Lemma 10 (`lemma:x_hat_combined`, L1545) | `synthHatX`, `synthHatX_properties` | Properties of synthesized sequence $\hat{X}_t$ |
| Lemma 11 (`lemma:contraction`, L1581) | `riccati_forstner_contraction`, `riccatiStep_forstnerDist_le` | Contraction of $\mathcal{R}_t$ in Förstner metric |
| Lemma 12 (`lemma:delta_ub`, L1641) | `synthDeltaBar`, `synthDeltaBarQ`, `synthDeltaBar_spec` | Uniform Riemannian distance bound $\overline{\delta} > 0$ |
| Theorem 4 (`theorem:regret_T`, L1683) | `rh_synthesis_regret_bound` | Receding-horizon performance-loss bound as function of $T$ |
| Remark 6 (L1780) | `rh_synthesis_regret_bound_of_bounds` | Monotonicity under parameter bounds |
| Corollary 1 (`corollary:bound_horizon`, L1803) | `rh_horizon_lower_bound`, `exists_horizon_satisfying_corollary` | Explicit horizon lower bound for target loss $\overline{\beta}$ |

## Formalization Notes

This document records two minor, repairable discrepancies encountered in the compiled LaTeX source
(`root.tex`) of Jintao Sun and Michael Cantoni, *On receding-horizon approximation in time-varying
optimal control*, `arXiv:2305.06010v2`. Both discrepancies are repaired cleanly without affecting
any downstream main theorem (`Theorem 1`–`Theorem 4`, `Corollary 1`), all of which hold verbatim.

---

### 1. Norm Factor in Lemma 9 (`lemma:tilde_v_lipschitz`, `root.tex:1268-1278`)

### Source Statement
In `root.tex:1268-1278` (Lemma 9), the paper states that for any
$X, P \in \mathbb{S}^n_{++}$ with $X \succeq P$,
$$W_1(t, \chi, X) - W_1(t, \chi, P) \le \|P\|_2 \|\chi\|_2^2 \left(e^{\delta(X, P)} - 1\right).$$

### Discrepancy
In the proof (`root.tex:1303-1308`), the chain of inequalities writes
$$W_1(t,\chi,X) - W_1(t,\chi,P) = \chi' (\mathcal{R}_t(X) - \mathcal{R}_t(P)) \chi
  \le \|\mathcal{R}_t(X) - \mathcal{R}_t(P)\|_2 \|\chi\|_2^2$$
and then applies Lemma 5 (`lemma:u-v_bound`) to $\mathcal{R}_t(X) \succeq \mathcal{R}_t(P)$,
which yields a leading factor of $\|\mathcal{R}_t(P)\|_2$ rather than $\|P\|_2$. When $P$ is not a
fixed point of $\mathcal{R}_t$, $\|\mathcal{R}_t(P)\|_2$ can exceed $\|P\|_2$, and the stated
inequality with $\|P\|_2$ fails.

### Formal Counterexample
In `Papers/arxiv_2305_06010/Errata.lean`, under all four standing assumptions
(`Papers.arxiv_2305_06010.scalarCounterexampleSystem_standingAssumptions`), the scalar
time-invariant system $A_k = 2$, $B_k = 1$, $Q_k = 1$, $R_k = 10$ with $d = 1$, $X = 2$, $P = 1$,
$t = 0$, and $\chi = 1$ satisfies
$$W_1(0, 1, 2) - W_1(0, 1, 1) = \frac{100}{33} > 1 = \|P\|_2 \|\chi\|_2^2 \left(e^{\delta(X, P)} - 1\right).$$
- Concrete witness: `Papers.arxiv_2305_06010.literal_lemma_tilde_v_lipschitz_counterexample`
- Universal refutation: `Papers.arxiv_2305_06010.not_literal_lemma_tilde_v_lipschitz`

### Sharp Repair and Downstream Impact
Replacing $\|P\|_2$ by $\|\mathcal{R}_t(P)\|_2$ yields the sharp, valid inequality
$$W_1(t, \chi, X) - W_1(t, \chi, P) \le \|\mathcal{R}_t(P)\|_2 \|\chi\|_2^2 \left(e^{\delta(X, P)} - 1\right),$$
proved in `Papers.arxiv_2305_06010.liftedValue_one_sub_le`
(`Papers/arxiv_2305_06010/Stability.lean`).

In the sole downstream application—the proof of Theorem 3 (`theorem:regret_bound`,
`root.tex:1414-1420`)—the lemma is invoked at $P = P_{t+1}$, where the infinite-horizon Riccati
recursion gives $\mathcal{R}_t(P_{t+1}) = P_t$, so $\|\mathcal{R}_t(P_{t+1})\|_2 = \|P_t\|_2 \le
\overline{\lambda}$. Consequently, Theorem 3 (`oneStep_regret_bound`), Theorem 4
(`rh_synthesis_regret_bound`), and Corollary 1 (`rh_horizon_lower_bound`) all hold verbatim.

---

### 2. Observability Horizon Index in Remark 1 (`rem:lifted_props`, `root.tex:405-407`)

### Source Statement
In `root.tex:405-407` (Remark 1), the paper remarks that under Assumption 2
(`asm:a_invertible`) and Assumption 3 (`asm:uni_ctr_obs`) with lifting step $d \in \mathbb{N}$, the
lifted state weight satisfies $\tilde{Q}_t \in \mathbb{S}^n_{++}$ for all $t \in \mathbb{N}_0$.

### Discrepancy
In `root.tex:280-286`, the observability matrix $\mathcal{O}_{k, d}$ stacks $d + 1$ block rows
($Q_k^{1/2}, Q_{k+1}^{1/2}\Theta_{k+1,k}, \dots, Q_{k+d}^{1/2}\Theta_{k+d,k}$), whereas the lifted
output matrix $\hat{C}_t$ (`root.tex:366`) and $\Xi_t$ (`root.tex:374`) stack only $d$ block rows
($Q_{td}^{1/2}, \dots, Q_{(t+1)d-1}^{1/2}\Theta_{(t+1)d-1,td}$). Because of this one-step indexing
offset between $d + 1$ and $d$ steps, full column rank of $\mathcal{O}_{k, d}$ for all $k$ does
not imply full column rank of $\Xi_t$, and $\tilde{Q}_t$ can vanish.

### Formal Counterexample
In `Papers/arxiv_2305_06010/Errata.lean`, the 2-periodic scalar system $A_k = B_k = R_k = 1$ with
$Q_k = 0$ for even $k$ and $Q_k = 1$ for odd $k$, and $d = 1$, satisfies Assumptions 1, 2, and 3
(`Papers.arxiv_2305_06010.alternatingQSystem_assumptions_1_2_3`), yet has $\tilde{Q}_0 = 0$:
- Concrete witness: `Papers.arxiv_2305_06010.liftedQ_alternatingQSystem_zero` and
  `Papers.arxiv_2305_06010.not_posDef_liftedQ_alternatingQSystem`
- Universal refutation: `Papers.arxiv_2305_06010.not_literal_rem_lifted_props_posDef_Q`

### Sharp Repair and Downstream Impact
In `Papers/arxiv_2305_06010/Errata.lean`, `Papers.arxiv_2305_06010.posDef_liftedQ_iff_injective_liftedXi`
proves the exact characterization: $\tilde{Q}_t \in \mathbb{S}^n_{++}$ if and only if $\Xi_t$ has
full column rank (equivalently, $\mathcal{O}_{td, d - 1}$ has full column rank). Parts 1 and 2 of
Remark 1 ($\tilde{A}_t$ invertible and $\tilde{B}_t$ surjective) hold verbatim under Assumptions 2
and 3 (`isUnit_liftedA`, `surjective_liftedB_mulVecLin` in `LiftedBounds.lean`), and Assumption 4
(`asm:ctr_obs_uniform`, `root.tex:409-411`) directly enforces $\inf_{t} \lambda_{\min}(\tilde{Q}_t)
> 0$, so every downstream theorem holds verbatim under the standing assumptions.
