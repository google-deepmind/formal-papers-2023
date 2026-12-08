# Formalization of `arXiv:2301.13006v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
*Fast Computation of Optimal Transport via Entropy-Regularized Extragradient Methods*
(`arXiv:2301.13006v2`, revised June 2024; the source archive).

## Formalization Notes

Statement discrepancies identified while formalizing the source archive (`arXiv:2301.13006v2`, revised June 2024; Gen Li, Yanxi Chen, Yu Huang, Yuejie Chi, H. Vincent Poor, and Yuxin Chen, *Fast Computation of Optimal Transport via Entropy-Regularized Extragradient Methods*), together with compiling Lean 4 counterexamples and amended theorems under standard Lean axioms.

---

### 1. Suggested constant tuple `(C₁, C₂, C₃, C₄) = (124, 0.024, 1, 2)` in Remark 1 (`main_result.tex:32–35`)

- **Source location**: `main_result.tex`, lines 32–35 (Remark 1); `analysis.tex`, line 204; `analysis_part2.tex`, line 192 (`arXiv:2301.13006v2`).
- **Statement discrepancy & counterexample**:
  Remark 1 suggests the explicit constants $C_1 = 124$, $C_2 = 0.024$, $C_3 = 1$, $C_4 = 2$:
  - At $n = 2$ and $\varepsilon = 1/2$, we have $B = 124 \log 4 \approx 171.9$, $\eta = (3/125)^2 \cdot \frac{1}{2} / (\sqrt{B} \log 2) \approx 3.17 \times 10^{-5}$, and $t_{\max} = \lceil \frac{2}{\eta} \log 4 \rceil$. Because $C_4 = 2$ gives $(1 - \eta)^{t_{\max}} \approx (\varepsilon / n)^2 = 1/16$, the initialization contraction term $(1 - \eta)^{t_{\max}} \frac{2\sqrt{B}\log 2}{C_2} \approx 47.33 > 1/4 = \varepsilon^2$ exceeds the bound required in `analysis.tex:204` (`(1 - η)^{t_max} * (2 √B log n / C₂) ≤ ε²`).
  - At $n = 2$ and $\varepsilon = 99/100$, the truncation constant satisfies $2(1 + C_3) / (15 C_2 \sqrt{B}) \approx 1.19 > 1$, and the $\tau_0$ step-ratio satisfies $(30 C_2 \sqrt{B} - \eta B) / (12 C_2 / \sqrt{B} + 4 \eta B) \approx 109.1 < 174.4 \approx 2 B$, which does not meet `analysis.tex:136` or `analysis_part2.tex:192`.
- **Compiling Lean counterexamples** (`Papers/arxiv_2301_13006/ParamVerify.lean`):
  - `Papers.arxiv_2301_13006.exists_remark_one_first_term_gt_sq_eps`
  - `Papers.arxiv_2301_13006.exists_remark_one_tau0_ratio_lt_two_mul_B`
- **Amended theorems**:
  `Papers.arxiv_2301_13006.explicitParams_valid_of_ge_two` (`ParamVerify.lean`) verifies all parameter inequalities for $(C_1, C_2, C_3, C_4) = (60, 1/200, 1, 12)$ across all $n \ge 2$ and $0 < \varepsilon < 1$, yielding `Papers.arxiv_2301_13006.theory_OT_explicit` and `Papers.arxiv_2301_13006.theory_OT_rect_explicit` (`Convergence.lean`).

---

### 2. Joint incompatibility of `K_trunc ≤ 1` (`analysis.tex:136`) and the `τ₀` step-ratio bound `> 2 B` (`analysis_part2.tex:192`) under `analysis.tex:486`

- **Source location**: `analysis.tex`, lines 135–143 and line 486; `analysis_part2.tex`, lines 135 and 185–194 (`arXiv:2301.13006v2`).
- **Statement discrepancy & counterexample**:
  `analysis.tex:135–143` bounds $\frac{1+C_3}{15 C_2 \sqrt{B}} \log(1 + 2 e^{-B}) \le \frac{2(1+C_3)}{15 C_2 \sqrt{B}} e^{-B}$ by $e^{-B}$ for sufficiently large $C_2 \sqrt{C_1}$, while `analysis.tex:486` requires $15 C_2^2 / C_3 \le 1/(40 e)$ with $0 < C_3 \le 1$ (so $C_2 < 1/40$). At $n = 2, \varepsilon = 99/100$, even $2 / (15 C_2 \sqrt{B}) \le 1$ requires $B C_2 > 32/45$, whereas `analysis_part2.tex:192` (`(30 C₂ √B - η B) / (12 C₂ / √B + 4 η B) > 2 B`) requires $8 (B C_2) (99/100) / \log 2 < 6$, giving $B C_2 < 27/44 < 32/45$. In addition, `analysis_part2.tex:135` writes $\tau_0 = 1 / (12 \max_i \eta_{p,i} r_i + 4 \eta B)$ without $\lfloor \cdot \rfloor$, and lines 186 and 215–227 start the Case 1 ratio bound from $1$ whereas Case 2 can start at $e^{-B}$.
- **Compiling Lean counterexample** (`Papers/arxiv_2301_13006/ParamVerify.lean`):
  - `Papers.arxiv_2301_13006.not_exists_params_trunc_and_tau0_ratio`
- **Amended theorems**:
  `Papers.arxiv_2301_13006.genKL_trunc_le_otParam` (`Identities.lean`) retains the exact factor $K_{\mathrm{trunc}} := 2(1 + C_3)/(15 C_2 \sqrt{B})$ without requiring $K_{\mathrm{trunc}} \le 1$, `Papers.arxiv_2301_13006.genKL_step_le_self` and `Papers.arxiv_2301_13006.genKL_le_geom` (`Contraction.lean`) carry $(8n + K_{\mathrm{trunc}}) e^{-B} / \eta$, and `Papers.arxiv_2301_13006.explicit_second_term_le` + `Papers.arxiv_2301_13006.explicit_tau0_mul_Delta_ge` (`ParamVerify.lean`) verify both bounds for $\tau_0 = \lfloor 1/(4S) \rfloor$ starting uniformly from $\mu_{j,+}^{t-\tau_0,\mathrm{adjust}} / \mu_{j,-}^{t-\tau_0,\mathrm{adjust}} \ge e^{-B}$.

---

### 3. Rescaled iteration threshold `C₄ (‖W‖_∞ / η) log(n ‖W‖_∞ / ε)` in Theorem 1 (`main_result.tex:25`)

- **Source location**: `main_result.tex`, lines 11–29; `algorithm.tex`, lines 445, 567, 577, 579 (`arXiv:2301.13006v2`).
- **Statement discrepancy & counterexample**:
  `algorithm.tex:445` rescales $\bm{W} \leftarrow \bm{W} / \|\bm{W}\|_\infty$ and $\varepsilon \leftarrow \varepsilon / \|\bm{W}\|_\infty$ before setting parameters `(26)`. Theorem 1 (`main_result.tex:25`) writes $t_{\max} \ge C_4 \frac{\|\bm{W}\|_\infty}{\eta} \log(\frac{n \|\bm{W}\|_\infty}{\varepsilon})$:
  - If $\eta$ is evaluated at unnormalized $\varepsilon$, then $B = C_1 \log(n / \varepsilon) < 0$ whenever $\varepsilon > n$ (for instance, entrywise nonnegative $W$ with $\|\bm{W}\|_\infty = 100$ and $\varepsilon = 50 < \|\bm{W}\|_\infty$ at $n = 2$).
  - If $\eta$ is evaluated at normalized $\varepsilon_0 = \varepsilon / \|\bm{W}\|_\infty$, the extra factor $\|\bm{W}\|_\infty$ in the numerator makes the threshold shrink linearly with $\|\bm{W}\|_\infty$: for every choice of universal constants $C_1 > 0, C_2 > 0, C_3 \in (0, 1], C_4 > 0$, setting $\varepsilon_0 = \min\{1/10, e^{-C_2^2/C_1}\}$ and $W_{ij} = a \mathbf{1}_{i \ne j}$ with $a = \|\bm{W}\|_\infty > 0$ sufficiently small makes $C_4 (\|\bm{W}\|_\infty / \eta) \log(2 \|\bm{W}\|_\infty / \varepsilon) \le 1$, while at $t_{\max} = 1$ both `otPHat` and the rounded plan `otExtragradPlan` have cost $\ge a / 4 > a \varepsilon_0 = \mathrm{otMinCost} + \varepsilon$.
- **Compiling Lean counterexamples** (`ParamVerify.lean`, `Convergence.lean`):
  - `Papers.arxiv_2301_13006.exists_main_result_tMax_threshold_counterexample`
  - `Papers.arxiv_2301_13006.exists_main_result_tMax_threshold_counterexample_plan`
- **Amended theorems**:
  - `Papers.arxiv_2301_13006.theory_OT_normalized` (`Convergence.lean`): matches `main_result.tex:25` under $\|\bm{W}\|_\infty = 1$ and $n \ge 2$.
  - `Papers.arxiv_2301_13006.theory_OT_explicit`, `Papers.arxiv_2301_13006.theory_OT`, and `Papers.arxiv_2301_13006.theory_OT_rect` (`Convergence.lean`): use the scale-invariant threshold $(C_4 / \eta(\varepsilon / \|\bm{W}\|_\infty)) \log(n \|\bm{W}\|_\infty / \varepsilon)$ for $n \ge 2$, paired with `Papers.arxiv_2301_13006.theory_OT_subsingleton` for $n = 1$.

---

### 4. Row-marginal vs. column-marginal residual in `analysis.tex:261–270`

- **Source location**: `analysis.tex`, lines 251, 256–271; `algorithm.tex`, lines 75, 80, 83 (`arXiv:2301.13006v2`).
- **Statement discrepancy & counterexample**:
  `analysis.tex:261` writes $\frac{1}{2}\langle \bm{W}, \bm{P}^{\star,\mathsf{reg}} \rangle + \|\bm{P}^{\star,\mathsf{reg}} \bm{1} - \bm{c}\|_1 = f(\{\bm{p}_i^{\star,\mathsf{reg}}\}, \{\overline{\bm{\mu}}_j^\star\}) \le \frac{1}{2}\langle \bm{W}, \bm{P}^\star \rangle + \frac{\varepsilon}{4}$ using the row-marginal residual $\|\bm{P}^{\star,\mathsf{reg}} \bm{1} - \bm{c}\|_1$ in place of the column-marginal residual $\|(\bm{P}^{\star,\mathsf{reg}})^\top \bm{1} - \bm{c}\|_1 = \|\sum_i r_i \bm{p}_i^{\star,\mathsf{reg}} - \bm{c}\|_1$. Because the row sums of $\bm{P}^{\star,\mathsf{reg}}$ equal $\bm{r}$, on `Fin 2 × Fin 2` with all-ones cost $W = \mathbf{1}\mathbf{1}^\top$ ($\bm{W} \ge 0$, $\|\bm{W}\|_\infty = 1$), strictly positive probability marginals $r = (3/4, 1/4)$ and $c = (1/4, 3/4)$, $\varepsilon = 1/2 \in (0, 1)$, and the algorithmic regularization weights $\tau_{p,i} = \mathrm{otParamTauP}(1/200, 2, \varepsilon, r)_i$ and $\tau_{\mu,j} = \mathrm{otParamTauMu}(60, 1/200, 1, 2, \varepsilon, c)_j$ satisfying $\sum_j \tau_{\mu,j}\log 2 + \sum_i \tau_{p,i}\log 2 \le \varepsilon / 4$, the row-marginal expression equals $1/2 + 1 = 3/2$, strictly exceeding both $\sup_{\bm{\mu}} f(\bm{p}^{\star,\mathsf{reg}}, \bm{\mu}) = f_{\ell_1}(\bm{p}^{\star,\mathsf{reg}}) \le 5/8$ and $\frac{1}{2}\langle \bm{W}, \bm{P}^\star \rangle + \frac{\varepsilon}{4} = 5/8$ for every $\bm{P}^\star \in \Pi(\bm{r}, \bm{c})$. (Similarly, `analysis.tex:251, 263–269` index $\{\bm{\mu}_j\}_{i=1}^n$ for $\{\bm{\mu}_j\}_{j=1}^n$, `algorithm.tex:75` omits $+\,\varepsilon$, and `algorithm.tex:80, 83` write $r_i \sum_{i=1}^n \widehat{\bm{p}}_i$ for $\sum_{i=1}^n r_i \widehat{\bm{p}}_i$.)
- **Compiling Lean counterexample** (`Papers/arxiv_2301_13006/ParamVerify.lean`):
  - `Papers.arxiv_2301_13006.exists_regGame_saddle_rowSum_l1_ne_penalizedObj`
- **Amended theorems**:
  `Papers.arxiv_2301_13006.sSup_bilinearGame_eq_penalizedObj`, `Papers.arxiv_2301_13006.regGame_saddle_sub_penalizedObj_le`, and `Papers.arxiv_2301_13006.otCost_add_two_mul_l1_le_of_penalizedObj_le` (`Formulation.lean`).

---

### 5. Variational mirror-descent objective `(12)` vs. multiplicative update `(13)` when `grad ≠ current` (`algorithm.tex:269–302`)

- **Source location**: `algorithm.tex`, lines 182 and 269–302 ( and , `arXiv:2301.13006v2`).
- **Statement discrepancy & counterexample**:
  `algorithm.tex:270–279` formulates the mirror-descent subproblem using the full gradient $\nabla F(\bm{p}^{\mathsf{grad}}, \bm{\mu}^{\mathsf{grad}})$ with KL penalty $\frac{1}{\eta}\mathsf{KL}(\cdot \parallel \text{current})$ and states (`algorithm.tex:282, 300–302`) that its optimizer coincides with  (`otMuUpdateStep` and `otPUpdateStep`), including in the correction step (`algorithm.tex:380–381`) where $(\bm{p}^{\mathsf{grad}}, \bm{\mu}^{\mathsf{grad}}) \ne (\bm{p}^{\mathsf{current}}, \bm{\mu}^{\mathsf{current}})$. Because $\nabla_{\bm{\mu}_j} F(\bm{p}^{\mathsf{grad}}, \bm{\mu}^{\mathsf{grad}})$ contains $-\tau_{\mu,j}(\log \mu_{j,s}^{\mathsf{grad}} + 1)$, maximizing `(12a)` yields weights proportional to $\mu_{j,s}^{\mathsf{current}} (\mu_{j,s}^{\mathsf{grad}})^{-\eta} \exp(\dots)$ rather than $(\mu_{j,s}^{\mathsf{current}})^{1-\eta} \exp(\dots)$ whenever $\eta > 0$ and $\bm{\mu}_j^{\mathsf{grad}} \ne \bm{\mu}_j^{\mathsf{current}}$ (and analogously for `(12b)` when $\bm{p}_i^{\mathsf{grad}} \ne \bm{p}_i^{\mathsf{current}}$). On `Fin 2 × Fin 2` with all-ones cost $W = \mathbf{1}\mathbf{1}^\top$ ($\bm{W} \ge 0$, $\|\bm{W}\|_\infty = 1$), uniform marginals $r, c$ and uniform current iterates, $\eta = 1/2$, and $\bm{\mu}^{\mathsf{grad}} = \bm{p}^{\mathsf{grad}} = (1/4, 3/4)$, the unique optimizers of `(12a)` and `(12b)` differ from `otMuUpdateStep` and `otPUpdateStep`.
- **Compiling Lean counterexample** (`Papers/arxiv_2301_13006/Algorithm.lean`):
  - `Papers.arxiv_2301_13006.exists_otMirror_ne_otUpdateStep_of_grad_ne`
- **Amended theorems** (`Papers/arxiv_2301_13006/Algorithm.lean`):
  - Equivalence when `grad = current`: `Papers.arxiv_2301_13006.isMaxOn_otMuMirrorObj_iff_of_eq`, `Papers.arxiv_2301_13006.isMinOn_otPMirrorObj_iff_of_eq`.
  - General variational characterization for all `grad` (evaluating the entropy gradient at `current` and the bilinear gradient at `grad`): `Papers.arxiv_2301_13006.isMaxOn_otMuMirrorObj_repaired`, `Papers.arxiv_2301_13006.isMinOn_otPMirrorObj_repaired`.

## Source & Attribution

- **Title**: *Fast Computation of Optimal Transport via Entropy-Regularized Extragradient Methods*
- **Author(s)**: Gen Li, Yanxi Chen, Yu Huang, Yuejie Chi, H. Vincent Poor, Yuxin Chen
- **Copyright**: Copyright © 2025 Gen Li, Yanxi Chen, Yu Huang, Yuejie Chi, H. Vincent Poor, Yuxin Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13006 (`arXiv:2301.13006v2`, `arXiv:2301.13006v2`, revised June 2024); DOI: https://doi.org/10.1137/23m1581443; *SIAM Journal on Optimization*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: Formalizes all mathematical definitions, formulations, algorithms,
  identities, iterate bounds, parameter verifications, and convergence theorems across `intro.tex`,
  `algorithm.tex` (Lemma 1, Algorithms 1–2), `main_result.tex` (Theorem 1, Remark 1),
  `analysis.tex`, `analysis_part2.tex`, `algorithm_convert_P.tex` (Algorithm 3), and `proofs.tex`.
  `experiments.tex` contains empirical numerical plots and contains no mathematical claims.
- **Generality**: Cost matrices `W : Matrix ι κ ℝ` require no entrywise nonnegativity assumption,
  and convergence guarantees hold on arbitrary finite rectangular index types `ι × κ`
  (`2 ≤ Fintype.card κ`) as well as subsingleton target columns (`theory_OT_subsingleton`) and
  vanishing row marginals `r i = 0`.
- **Formalization notes**: Statement discrepancies in the source text, together with compiling Lean
  counterexamples and amended theorems, are documented in `## Formalization Notes`.

## Module Architecture & Correspondence

### Shared `PaperLib` Infrastructure

- **`PaperLib.MeasureTheory.OptimalTransport.Rounding`**
  (`PaperLib/MeasureTheory/OptimalTransport/Rounding.lean`)
  - Altschuler–Weed–Rigollet transport-polytope rounding (`Matrix.altschulerRowScale`,
    `Matrix.altschulerFirstScale`, `Matrix.altschulerColScale`, `Matrix.altschulerSecondScale`,
    `Matrix.altschulerRound`) for general finite index types `ι, κ`.
  - Polytope membership (`Matrix.altschulerRound_mem_transportPolytope`), idempotence on feasible
    plans (`Matrix.altschulerRound_eq_of_hasMarginals`), sharp asymmetric and symmetric `ℓ¹`
    perturbation bounds (`Matrix.sum_abs_sub_altschulerRound_le_row_add_two_col`,
    `Matrix.sum_abs_sub_altschulerRound_le`), linear-pairing Lipschitz control
    (`Matrix.abs_sum_mul_sub_altschulerRound_le`), and `Fin 2 × Fin 2` witnesses.

### Paper Modules (`Papers/arxiv_2301_13006/`, `namespace Papers.arxiv_2301_13006`)

| Module | Source Sections / Labels | Key Declarations (`Papers.arxiv_2301_13006`) |
|:--- |:--- |:--- |
| `Formulation.lean` | `intro.tex`, `algorithm.tex` (–), `analysis.tex`, `proofs.tex` | `otCost`, `otMinCost`, `rowScaledMatrix`, `penalizedObj`, `bilinearGame`, `regGame`, `exists_isMinOn_otCost`, `regGame_saddle_sub_penalizedObj_le`, `exists_isSaddlePointOn_regGame_pos_softmax` |
| `Algorithm.lean` | `algorithm.tex`, `analysis.tex` | `normalizeProb`, `adjustVec`, `otParamB`, `otParamEta`, `otParamEtaMu`, `otParamEtaPR`, `otParamInvEtaP`, `otMuMirrorObj`, `otPMirrorObj`, `isMaxOn_otMuMirrorObj_repaired`, `isMinOn_otPMirrorObj_repaired`, `otState`, `otP`, `otMu`, `otMuAdj`, `otPMid`, `otMuMid`, `otPHat`, `exists_otMirror_ne_otUpdateStep_of_grad_ne` |
| `Identities.lean` | `analysis.tex`, `proofs.tex` | `genKL`, `genKL_trunc_le_otParam`, `genKL_init_le_otParam`, `mirrorDescent_orthogonality_identity`, `predictionError`, `predictionError_eq`, `genKL_succ_eq` |
| `IterBounds.lean` | `analysis.tex`, `analysis_part2.tex` (–) | `l1NormVec_sq_le_two_mul_sum_mul_log_div`, `three_mul_sq_sub_one_le`, `sum_mul_sq_sum_sub_le`, `activeColSet`, `otP_le`, `otPMid_ge_otP_of_log_card_le`, `otPMid_ge_otP`, `eq_activeColSet_of_mul_le_one`, `otMuAdj_neg_le_exp_neg`, `otMuMid_neg_le_exp_neg`, `otMu_neg_le_exp_neg` |
| `StepBounds.lean` | `analysis.tex`, `analysis_part2.tex` | `predictionError_activeColSet_le`, `predictionError_off_activeColSet_le`, `exists_nontrivial_iterBounds_fin_two` |
| `Contraction.lean` | `algorithm.tex`, `algorithm_convert_P.tex`, `analysis.tex`, `analysis_part2.tex` (lines 308–329) | `genKL_step_le`, `genKL_le_geom`, `genKL_tmax_le_two_mul_sq_eps`, `sum_abs_otPHat_sub_reg_le`, `altschulerRound_projection`, `otExtragradPlan`, `sum_otExtragradPlan_eq_one`, `otExtragradPlan_mem_and_otCost_le_of_params` |
| `ParamVerify.lean` | `algorithm.tex`, `analysis.tex`, `analysis_part2.tex`, `main_result.tex` parameter inequalities & counterexamples | `explicitParams_valid_of_ge_two`, `exists_remark_one_first_term_gt_sq_eps`, `exists_remark_one_tau0_ratio_lt_two_mul_B`, `not_exists_params_trunc_and_tau0_ratio`, `exists_main_result_tMax_threshold_counterexample`, `exists_regGame_saddle_rowSum_l1_ne_penalizedObj` |
| `Convergence.lean` | `main_result.tex` | `otExtragradPlan_eq_of_subsingleton`, `theory_OT_subsingleton`, `theory_OT_rect_explicit`, `theory_OT_rect_explicit_otMinCost`, `theory_OT_explicit`, `theory_OT_rect`, `theory_OT`, `theory_OT_normalized`, `exists_main_result_tMax_threshold_counterexample_plan`, `exists_nontrivial_theory_OT_witness_fin_two`, `exists_theory_OT_witness_fin_one` |

Umbrella entrypoint: `Papers/arxiv_2301_13006/`.
