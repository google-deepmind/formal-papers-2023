# Robust Secure Transmission for Active RIS Enabled Symbiotic Radio Multicast Communications (`arXiv:2304.02398v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, optimization problems, analytical derivations, algorithm convergence properties, CSI calibration identities, and formalization note counterexamples of `arXiv:2304.02398v2` inside `namespace Papers.arxiv_2304_02398`.

## Formalization Notes

- **Paper**: Bin Lyu, Chao Zhou, Shimin Gong, Dinh Thai Hoang, and Ying-chang Liang, *Robust Secure Transmission for Active RIS Enabled Symbiotic Radio Multicast Communications*, `arXiv:2304.02398v2` (`FINAL_VERSION.tex`), https://arxiv.org/abs/2304.02398.

The notes below record mathematical discrepancies encountered in the compiled LaTeX source `FINAL_VERSION.tex` of `arXiv:2304.02398v2` under the paper's standing assumptions, together with the Lean 4 counterexample theorems and amended formulations in `namespace Papers.arxiv_2304_02398`.

---

### 1. Product vs. Combined Euclidean CSI Ball in Equation `(14)` and Constraint `C9`

- **Source location**: Section 2.3.1 ("Bounded CSI Error Model", `FINAL_VERSION.tex` lines 234–248, equations `(11)`–`(12)`), Problem **P1** (`C2`, lines 273–282), vs. Section 3.1, Equation `(14)` (lines 332–335), Equation `(15)` (lines 356–364), and Constraint `C9` (lines 369–373).
- **Statement in `arXiv:2304.02398v2`**: Section 2.3.1 defines the bounded eavesdropper CSI uncertainty region as the Cartesian product of separate Euclidean balls $\mathcal{E}_{h,q} = \{\Delta \bm{h}_{e,q} : \|\Delta \bm{h}_{e,q}\|_2 \le \xi_{h,q}\}$ and $\mathcal{E}_{g,q} = \{\Delta \bm{g}_{e,q} : \|\Delta \bm{g}_{e,q}\|_2 \le \xi_{g,q}\}$, and states Problem **P1**'s secrecy constraint `C2` over $\Delta \bm{h}_{e,q} \in \mathcal{E}_{h,q}$, $\Delta \bm{g}_{e,q} \in \mathcal{E}_{g,q}$. Section 3.1 (lines 330–335, 368–373) states that `C2` is equivalently reformulated as `(14)` over the combined ball $\|\Delta \bm{x}_q\|_2^2 = \|\Delta \bm{g}_{e,q}\|_2^2 + \|\Delta \bm{h}_{e,q}\|_2^2 \le \xi_{h,q}^2 + \xi_{g,q}^2$, and thence as the single-multiplier S-procedure LMI `C9`.
- **Analysis and formalization**: Because the product ball $\mathcal{E}_{h,q} \times \mathcal{E}_{g,q}$ is strictly contained in the combined Euclidean ball of squared radius $\xi_{h,q}^2 + \xi_{g,q}^2$, `C9` is equivalent to worst-case secrecy on the larger combined ball (`ConstraintC2JointBall`, `constraintC2JointBall_iff_constraintC9` in `BoundedTransmit.lean`) and is a sound conservative sufficient condition for `C2` (`constraintC9_implies_constraintC2`). The converse implication does not hold: `exists_constraintC2_not_constraintC9` (`BoundedTransmit.lean`) constructs a non-degenerate system ($N = 2, M = 2, K = 1, Q = 1$, $\xi_h = \xi_g = 1$, $\eta = 2$, $\sigma_I^2 = 1$) satisfying `ConstraintC2` on the product ball `BoundedCsiBall` for which no multiplier $\varpi$ satisfies `ConstraintC9`.

---

### 2. Multicast Nullspace Multiplicity in Theorem 1 and `P8` SDR

- **Source location**: Section 3.1, Theorem 1 (`FINAL_VERSION.tex` lines 398–401), Appendix A (`FINAL_VERSION.tex` lines 973–991, equations `(36)`–`(37)`), and Section 4.1 (`FINAL_VERSION.tex` line 627).
- **Statement in `arXiv:2304.02398v2`**: Theorem 1 asserts unconditionally that Problem **P3** (the semidefinite relaxation of **P2** dropping $\mathrm{Rank}(\bm{W}) = 1$) admits a rank-one optimal transmit covariance matrix $\bm{W}^*$, and Section 4.1 (line 627) makes the analogous claim for the semidefinite relaxation of Problem **P8**. In Appendix A (lines 973–990), the Lagrangian subtracts $\sum_{q=1}^Q \mathrm{Tr}(\bm{M}_q \hat{\bm{W}}_q)$ and defines $\hat{\bm{M}}_q = \partial \mathrm{Tr}(\bm{M}_q \hat{\bm{W}}_q)/\partial \bm{W} = -(\bm{L}_{1,q}^H \bm{M}_q \bm{L}_{1,q} + \bm{L}_{2,q}^H \bm{M}_q \bm{L}_{2,q}) \preceq \bm{0}$, so $-\sum_{q=1}^Q \mathrm{Tr}(\bm{M}_q \hat{\bm{W}}_q)$ contributes $-\sum_{q=1}^Q \hat{\bm{M}}_q$ to $\partial\mathcal{L}/\partial\bm{W} = \bm{I}_N - \bm{B} - \bm{\Omega}^* = \bm{0}$ (entering $\bm{B}$ with a $+$ sign, `+ wHatDerivPaper`). Appendix A rules out $\vartheta_{\max}(\bm{B}) > 1$ and $\vartheta_{\max}(\bm{B}) < 1$ for $\bm{\Omega}^* = \bm{I}_N - \bm{B}$, and concludes from $\vartheta_{\max}(\bm{B}) = 1$ that $\ker \bm{\Omega}^*$ is spanned by a single unit eigenvector $\bm{\omega}_{\max}$.
- **Analysis and formalization**: `trace_mul_wHatMat_derivative_sign` and `lagrangianP3_eq_const_add_hermTraceInner` (`BoundedRankOne.lean`) verify the exact $\bm{W}$-derivative of `lagrangianP3`. When the optimal dual slack $\bm{\Omega}^* = \bm{I}_N - \bm{B} \succeq \bm{0}$ has a simple zero eigenvalue ($\dim_{\mathbb{C}} \ker \bm{\Omega}^* = 1$), complementary slackness $\mathrm{Tr}(\bm{\Omega}^* \bm{W}^*) = 0$ and $\bm{W}^* \neq \bm{0}$ force $\mathrm{Rank}(\bm{W}^*) = 1$; this sharp statement is proved in `theoremOne_rank_one_of_kkt_nullity_one` (`BoundedRankOne.lean`) and `p8Relaxed_rank_one_of_nullity_one` (`StatisticalTransmit.lean`). In multicast scenarios ($K \ge 2$), however, $\vartheta_{\max}(\bm{B}) = 1$ can have geometric multiplicity $\ge 2$: `exists_p3_unique_optimal_rank_two` (`BoundedRankOne.lean`) and `exists_p8Relaxed_unique_optimal_rank_two` (`StatisticalTransmit.lean`) exhibit non-degenerate multicast instances ($N = 2, M = 2, K = 6, Q = 1$, $\eta = 2$, $\sigma_I^2 = 1$) where **P2** and **P8** are feasible, yet $\bm{W}^* = \bm{I}_2$ of rank $2$ is the unique optimal matrix of **P3** and `P8Relaxed` (so no rank-one optimal solution exists).

---

### 3. Omission of $\mathrm{diag}(\mathrm{diag}(\bm{V}))$ in Active-RIS Thermal-Noise Quadratic Terms (`P4` and `P9`)

- **Source location**: Section 3.2, Constraints `C12`–`C15` and Problem **P4** (`FINAL_VERSION.tex` lines 413–440), and Section 4.2, Equations `(29)`–`(32)` and Problem **P9** (`FINAL_VERSION.tex` lines 634–664).
- **Statement in `arXiv:2304.02398v2`**: For $\bm{\Phi} = \mathrm{diag}(\bm{v})$ and $\bm{V} = \bm{v}\bm{v}^H$, Section 3.2 writes $\tilde{\kappa}_{p,k} = \sigma_I^2 \bm{g}_{p,k}^H \bm{V} \bm{g}_{p,k}$, $\tilde{\kappa}_s = \sigma_I^2 \bm{g}_s^H \bm{V} \bm{g}_s$, and $\bm{J}_v = \mathrm{diag}(\bm{G}\bm{w}) \bm{V} \mathrm{diag}(\bm{G}\bm{w})^H - \sigma_I^2 \gamma_e \bm{V}$, and Section 4.2 reuses the same $\tilde{\kappa}$ and $\bm{J}_v$ in `(29)`–`(32)` and **P9**.
- **Analysis and formalization**: In the physical SNR formulas `(2)`, `(4)`, `(6)`, `(7)` of Section 2.1, the amplified RIS thermal-noise power at a receiver with RIS-to-receiver channel $\bm{g}$ is $\sigma_I^2 \|\bm{g}^H \bm{\Phi}\|_2^2 = \sigma_I^2 \sum_{m=1}^M |g_m|^2 |v_m|^2 = \sigma_I^2 \bm{g}^H \mathrm{diag}(\mathrm{diag}(\bm{V})) \bm{g}$, whereas $\sigma_I^2 \bm{g}^H \bm{V} \bm{g} = \sigma_I^2 |\bm{g}^H \bm{v}|^2$ includes cross-element terms $g_m^* g_\ell v_m v_\ell^*$ ($m \neq \ell$) that can cancel destructively. Both the literal (`*Paper`) and diagonal-corrected (`*Corr`, replacing $\bm{V}$ by $\mathrm{diag}(\mathrm{diag}(\bm{V}))$ in $\tilde{\kappa}$ and the $-\sigma_I^2 \gamma_e$ term of $\bm{J}_v$) formulations are formalized:
  - `exists_kappaTildePaper_ne_kappaTildeCorr` (`SystemModel.lean`), `exists_feasibleP4Paper_not_feasibleP1` (`BoundedAlgorithm.lean`), and `exists_c21Paper_not_constraintC20` (`StatisticalAlgorithm.lean`) show on non-degenerate active-RIS configurations ($N = 2, M = 2, K = 1, Q = 1$, $\sigma_I^2 > 0$, $\eta > 1$) that `FeasibleP4Paper` and `ConstraintC21*Paper` at $\bm{V} = \bm{v}\bm{v}^H$ can violate `ConstraintC1`, `FeasibleP1`, and `ConstraintC20`.
  - `feasibleP1_of_feasibleP4Corr` (`BoundedReflection.lean`) and `feasibleP7_of_feasibleP9Corr` (`StatisticalReflection.lean`) prove that the diagonal-corrected formulations `FeasibleP4Corr` and `FeasibleP9Corr` recover **P1** and **P7** feasibility.

---

### 4. Missing Nonnegativity Constraints $\alpha_k \ge 0$ and $\varsigma_q \ge 0$ in `P5`, `P6`, and `P10`

- **Source location**: Section 3.2, Problems **P5** and **P6** (`FINAL_VERSION.tex` lines 442–484), and Section 4.2, Equation `(33)` and Problem **P10** (`FINAL_VERSION.tex` lines 665–680).
- **Statement in `arXiv:2304.02398v2`**: Problem **P5** (and its SROCR relaxation **P6**) introduces SNR residual variables $\bm{\alpha} = [\alpha_1, \ldots, \alpha_{K+2}]$ on the right-hand sides $(\gamma_s + \alpha_k)\sigma_{p,k}^2$, $(\gamma_s + \alpha_{K+1})\sigma_s^2$, and $(\gamma_c + \alpha_{K+2})\sigma_s^2$ of $\bar{\mathrm{C12}}$–$\bar{\mathrm{C14}}$, and Problem **P10** additionally introduces BTI residual variables $\bm{\varsigma} = [\varsigma_1, \ldots, \varsigma_Q]$ in `(33)`, without listing $\alpha_k \ge 0$ or $\varsigma_q \ge 0$ among the constraints.
- **Analysis and formalization**: Without $\alpha_k \ge 0$ and $\varsigma_q \ge 0$, negative residual values weaken the required SNR and BTI thresholds below `C12`–`C14` and `(30)`: `exists_feasibleP5Paper_not_feasibleP4Paper` (`BoundedAlgorithm.lean`) and `exists_feasibleP10Paper_not_feasibleP9Paper` (`StatisticalReflection.lean`) construct non-degenerate configurations where `FeasibleP5Paper` and `FeasibleP10Paper` hold at $\bm{V} = \bm{v}\bm{v}^H$ with negative slacks while **P4**, **P1**, and **P9** are infeasible. Enforcing $\alpha_k \ge 0$ and $\varsigma_q \ge 0$ in `FeasibleP5Corr`, `FeasibleP6Corr`, and `FeasibleP10Corr` restores exact feasibility recovery (`feasibleP4Corr_of_feasibleP5Corr`, `feasibleP5Corr_of_feasibleP6Corr_one` in `BoundedReflection.lean`; `feasibleP9Corr_of_feasibleP10Corr_one` in `StatisticalReflection.lean`).

---

### 5. Reversed Implication Arrows in Lemma 2

- **Source location**: Section 4, Lemma 2 (`FINAL_VERSION.tex` lines 540–565, equations `(20)`–`(22)`).
- **Statement in `arXiv:2304.02398v2`**: Lemma 2 writes `(20) ⇒ (21) ⇒ (22)` from the chance constraint $\Pr\{\bm{x}^H \bm{B} \bm{x} + 2\,\mathrm{Re}\{\bm{b}^H \bm{x}\} + b \ge 0\} \ge 1 - \rho$ in `(20)` to the closed-form Bernstein-type inequality `(21)` and its slack-variable SOC/LMI reformulation `(22)` for $\rho \in [0, 1]$.
- **Analysis and formalization**: In the cited Bernstein-type inequality of Bechar (2009) and Wang et al. (2014, Lemma 1), `(21)` and `(22)` are deterministic *sufficient* conditions ("safe approximations") for `(20)` when $\rho \in (0, 1]$ (at $\rho = 0$, $\ln(1/\rho)$ and $\ln(\rho)$ are singular): `(22) ⇔ (21) ⇒ (20)` is proved in `btiSqrtCondition_iff_btiSocLmiCondition`, `lemma2_bti_sound`, and `lemma2_bti_sqrt_sound` (`StatisticalBti.lean`). Conversely, `lemma2_converse_counterexample` (`StatisticalBti.lean`) exhibits a non-degenerate instance ($\bm{B} = -\bm{I}_1$, $\bm{b} = 0$, $b = 2$, $\rho = 1/2$) satisfying `(20)` while violating `(21)` and admitting no $(e, f)$ satisfying `(22)`.

---

### 6. Missing Hermitian Conjugation on Channel Estimates in Equation `(24)`

- **Source location**: Section 4.1, Equation `(24)` (`FINAL_VERSION.tex` lines 579–587).
- **Statement in `arXiv:2304.02398v2`**: Line 586 defines the row vector $\bm{b}_q^H = [-\epsilon_{g,q} \hat{\bm{g}}_{e,q} \bm{J}_w,\; -\epsilon_{h,q} \hat{\bm{h}}_{e,q} \bm{W}]$ without Hermitian-transposing the column vectors $\hat{\bm{g}}_{e,q} \in \mathbb{C}^{M \times 1}$ and $\hat{\bm{h}}_{e,q} \in \mathbb{C}^{N \times 1}$, whereas Equation `(28)` (lines 610–618) uses the Hermitian-consistent blocks $\sqrt{2}\epsilon_{g,q}\bm{J}_w \hat{\bm{g}}_{e,q}$ and $\sqrt{2}\epsilon_{h,q}\bm{W} \hat{\bm{h}}_{e,q}$ corresponding to $\bm{b}_q^H = [-\epsilon_{g,q} \hat{\bm{g}}_{e,q}^H \bm{J}_w,\; -\epsilon_{h,q} \hat{\bm{h}}_{e,q}^H \bm{W}]$.
- **Analysis and formalization**: Interpreting $\hat{\bm{g}}_{e,q} \bm{J}_w$ as vector-matrix multiplication (`vecMul`, i.e., $\hat{\bm{g}}_{e,q}^T \bm{J}_w$ without conjugation), `StatisticalTransmit.lean` defines both `bVecWPaper` and `bVecWCorr`. Theorem `exists_bVecWPaper_ne_bVecWCorr` proves that on non-real channel estimates, `bVecWPaper` and `bVecWCorr` differ in vector value, Euclidean norm, and linear BTI inner product, while `quadratic_inequaw_eq_statBtiForm` (`StatisticalBti.lean`) and `constraintC2Bw2_iff_new` (`StatisticalTransmit.lean`) establish the exact quadratic-form and stacked-SOC identities for `bVecWCorr`.

---

### 7. Non-Descent of Total Active Power under Slack-Augmented Updates `P5`, `P6`, and `P10`

- **Source location**: Section 3.2–3.3, Problems **P5**–**P6** and Algorithm 1 (`FINAL_VERSION.tex` lines 442–520), and Section 4.2, Problem **P10** and convergence claim (`FINAL_VERSION.tex` lines 665–686).
- **Statement in `arXiv:2304.02398v2`**: Algorithm 1 updates the reflection matrix $\bm{V}$ by iteratively solving **P6** (an SROCR relaxation of **P5**, maximizing $-\mathrm{Tr}(\bar{\bm{\Upsilon}}\bm{V}) - \sigma_I^2 \mathrm{Tr}(\bm{V}) + \sum_{k=1}^{K+2} \alpha_k$), and Section 3.3 (line 496) asserts that the objective function of **P1** is non-increasing after each outer iteration, ensuring convergence. Section 4.2 similarly updates $\bm{V}$ by solving **P10** (maximizing $-\mathrm{Tr}(\bar{\bm{\Upsilon}}\bm{V}) - \sigma_I^2 \mathrm{Tr}(\bm{V}) + \sum_{k=1}^{K+2} \alpha_k + \sum_{q=1}^Q \varsigma_q$) and asserts at line 684 that solving **P7** converges analogously.
- **Analysis and formalization**: Because **P5**, **P6**, and **P10** maximize the sum of residual slacks minus the active-RIS power terms, increasing $|\bm{v}|$ raises the SNR and BTI margins faster than the reflection-power penalty, so an optimal solution of **P5**, **P6**, or **P10** can strictly increase `objectiveP4` and `totalPowerActive` even relative to a feasible (or optimal **P4**/**P9**) prior iterate $\bm{v}_0$:
  - `exists_isOptimalP6Corr_strictly_increases_power` and `exists_isOptimalP4P5P6Paper_strictly_increases_power` (`BoundedAlgorithm.lean`) exhibit non-degenerate $N=M=K=Q=1$ instances ($\eta = 2 > 1$, $\sigma_I^2 > 0$, all parameters strictly positive) where `v₀` is feasible for `FeasibleP4Corr` (or optimal for `IsOptimalP4Paper`), yet the unique optimal solution `v₁` of **P5** and **P6** (under both `*Corr` and `*Paper`) strictly increases `objectiveP4` and `totalPowerActive`.
  - `exists_isOptimalP10Corr_strictly_increases_power` and `exists_isOptimalP9P10Paper_strictly_increases_power` (`StatisticalAlgorithm.lean`) exhibit analogous $N=M=K=Q=1$ instances where `v₀` satisfies `FeasibleP9Corr` (or `IsOptimalP9Paper`), yet optimal **P10** updates strictly increase `objectiveP4` and `totalPowerActive`.
  - Monotone descent and convergence are restored when the reflection step minimizes `objectiveP4` over the reflection sub-problem (`IsOptimalP4Corr` via `objectiveP4_le_of_isOptimalP4Corr` in `aoStepBounded_monotone_descent`, and `IsOptimalP9Corr` via `objectiveP4_le_of_isOptimalP9Corr` in `aoStepStat_monotone_descent`).

## Source & Attribution

- **Title**: *Robust Secure Transmission for Active RIS Enabled Symbiotic Radio Multicast Communications*
- **Author(s)**: Bin Lyu, Chao Zhou, Shimin Gong, Dinh Thai Hoang, Ying-chang Liang
- **Copyright**: Copyright © 2023 Bin Lyu, Chao Zhou, Shimin Gong, Dinh Thai Hoang, Ying-chang Liang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02398 (`arXiv:2304.02398v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

- **Scope**:
  - Sections 2–4 (commensal active-RIS symbiotic radio signal/SNR/power model `(1)`–`(13)`, bounded-CSI Problem **P1**, complex inhomogeneous S-procedure Lemma 1, transmit SDR sub-problems `(14)`–`(15)` and **P2**–**P3**, KKT rank-one analysis Theorem 1 and Appendix A `(36)`–`(37)`, reflection SROCR sub-problems `(16)`–`(18)` and **P4**–**P6**, bounded-CSI alternating optimization Algorithm 1, statistical-CSI Problem **P7** and `(19)`, Bernstein-type inequality Lemma 2 `(20)`–`(22)`, statistical transmit sub-problem `(23)`–`(28)` and **P8**, statistical reflection sub-problems `(29)`–`(33)` and **P9**–**P10**, and statistical alternating optimization) are formalized with both literal (`*Paper`) and mathematically repaired (`*Corr` / nullity-one) statements where compiled discrepancies arise; see `## Formalization Notes`.
  - Section 5 analytical definitions and claims — 2D Cartesian node geometry (`Fig. 2`), distance-dependent path loss, uniform linear array Rician channel matrices, chi-squared / inverse-regularized-gamma CSI calibration `(34)` (together with an exact half-split union-bound bridge from **P1** to **P7**), passive-RIS power model `(35)`, passive/hybrid/non-robust RIS benchmarks, and parameter monotonicity in $\gamma_c$, $\gamma_s$, and $\eta$ — are formalized in `BenchmarkSchemes.lean`. Asymptotic interior-point big-$\mathcal{O}$ operation-count prose in Section 3.3 (line 496) and Section 4.2 (line 685) and empirical Monte-Carlo plot curves in Figures 3–12 lie outside theorem scope.

## Module Map

All paper declarations reside in `namespace Papers.arxiv_2304_02398` under [`Papers/arxiv_2304_02398/`](Papers/arxiv_2304_02398/):

| Module | Source Coverage | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_02398/Defs.lean` | Section 2.1–2.2 `(1)`–`(10)`, Section 5.2 `(35)` | Channel/noise/power structures, active-RIS reflection matrices, post-SIC signal identity, BPSK/Gaussian SNR expectations, active vs. passive RIS power model |
| `Papers/arxiv_2304_02398/SystemModel.lean` | Section 2.3 `(11)`–`(13)`, Section 3 (`P1`), Section 4 (`P7`, `(19)`) | Bounded CSI product ball (`C1`–`C5`, `FeasibleP1`), statistical CSI proper complex Gaussian law (`C20`, `FeasibleP7`), lifted matrices `hMat`, `gMat`, `jwMat`, `gTildeMat`, `jvPaper`, `jvCorr`, non-vacuity and thermal-noise formalization note witness |
| `Papers/arxiv_2304_02398/BoundedTransmit.lean` | Section 3 (Lemma 1), Section 3.1 (`(14)`–`(15)`, `C6`–`C11`, `P2`, `P3`) | Complex inhomogeneous S-procedure (`sProcedure_complex_iff`), Eve LMI block equivalence, `FeasibleP2`/`FeasibleP3`, product-ball vs. combined-ball counterexample `exists_constraintC2_not_constraintC9` |
| `Papers/arxiv_2304_02398/BoundedRankOne.lean` | Section 3.1 (Theorem 1), Appendix A (`(36)`–`(37)`) | Lagrangian and KKT stationarity of **P3**, spectral analysis of $\bm{I}_N - \bm{B}$, rank-one optimality under simple dual-slack nullity (`theoremOne_rank_one_of_kkt_nullity_one`), joint KKT witness, and multicast rank-two counterexample `exists_p3_unique_optimal_rank_two` |
| `Papers/arxiv_2304_02398/BoundedReflection.lean` | Section 3.2 (`C12`–`C19`, `(16)`–`(18)`, `P4`–`P6`) | Literal and diagonal-corrected bounded-CSI reflection sub-problems **P4**–**P6**, `IsOptimalP4Corr` descent lemma, Rayleigh-quotient trace characterization of rank one, SROCR relaxation at $\omega = 1$, step-size update `(18)` |
| `Papers/arxiv_2304_02398/BoundedAlgorithm.lean` | Section 3.2 formalization notes, Section 3.3 (`Algorithm 1`) | Counterexamples separating literal **P4** and **P5** from **P1**, **P5**/**P6** power non-descent counterexamples, bounded-CSI alternating optimization monotone descent via `IsOptimalP4Corr`, antitone power invariance, convergence, $\varepsilon$-stopping, single-step and trajectory witnesses |
| `Papers/arxiv_2304_02398/StatisticalBti.lean` | Section 4 (Lemma 2, `(20)`–`(22)`), Section 4.1 | Bernstein-type inequality SOC/LMI equivalence and chance-constraint soundness (`lemma2_bti_sound`), converse counterexample `lemma2_converse_counterexample`, isotropic CSCG stacked quadratic-form bridge |
| `Papers/arxiv_2304_02398/StatisticalTransmit.lean` | Section 4.1 (`(23)`–`(28)`, `P8`) | Statistical-CSI transmit BTI constraints, conjugation formalization note witness `exists_bVecWPaper_ne_bVecWCorr`, Problem **P8** and `P8Relaxed`, rank-one tightness under nullity one, multicast rank-two counterexample |
| `Papers/arxiv_2304_02398/StatisticalReflection.lean` | Section 4.2 (`(29)`–`(33)`, `P9`, `P10`) | Literal and diagonal-corrected statistical-CSI reflection BTI constraints, Problems **P9** and **P10**, `IsOptimalP9Corr` descent lemma, SROCR recovery at $\omega = 1$, negative-slack counterexample `exists_feasibleP10Paper_not_feasibleP9Paper` |
| `Papers/arxiv_2304_02398/BenchmarkSchemes.lean` | Section 5.1–5.3 (`Fig. 2`, `(34)`–`(35)`) | 2D deployment geometry, path loss, ULA Rician fading, chi-squared quantile CSI calibration and union-bound bridge from **P1** to **P7**, passive/hybrid/non-robust benchmarks, parameter monotonicity |
| `Papers/arxiv_2304_02398/StatisticalAlgorithm.lean` | Section 4.1–4.2 statistical AO & formalization notes | Joint statistical BTI non-vacuity witness, literal `(30)`–`(32)` infeasibility and **P10** power non-descent counterexamples, statistical AO monotone descent via `IsOptimalP9Corr`, convergence, $\varepsilon$-stopping, single-step and trajectory witnesses |

### Shared `PaperLib` Prerequisites Used

- `PaperLib.Optimization.Conic.HermitianSemidefinite`: Hermitian Frobenius trace inner product and positive-semidefinite complementary-slackness zero-product characterization.
- `PaperLib.Optimization.Conic.ComplexSLemma`: complex inhomogeneous Yakubovich S-lemma and strict-feasibility LMI equivalence on Hermitian quadratic forms.
- `PaperLib.Probability.Concentration.ComplexGaussianQuadratic`: Bechar–Ma Bernstein-type tail bound for inhomogeneous Hermitian quadratic-plus-linear forms in isotropic proper complex Gaussian vectors.
