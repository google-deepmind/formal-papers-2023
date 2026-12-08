# Formalization of `arXiv:2307.13195v1`: *Ensembles of Hyperbolic PDEs: Stabilization by Backstepping*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Ensembles of Hyperbolic PDEs: Stabilization by Backstepping*
- **Author(s)**: Valentin Alleaume, Miroslav Krstic
- **Copyright**: Copyright © 2023 Valentin Alleaume, Miroslav Krstic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.13195 (`arXiv:2307.13195v1`); DOI: https://doi.org/10.1109/TAC.2024.3446723; arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, theorems, corollaries, analytical example verifications, non-vacuity witnesses, and errata counterexamples in this formalization are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms, inside `namespace Papers.arxiv_2307_13195`.

Mathematical scope notes:
- **Core results formalized**: Every compiled numbered theorem, proposition, lemma, and corollary in `JOURNAL-paper-ensemble-backstepping.tex` (`arXiv:2307.13195v1`, lines 1–1488 up to `\end{document}`), together with Appendices A.1–A.3 and the analytical kernel example of Section 7, is formalized on canonical `Mathlib` and `PaperLib` carriers (`MeasureTheory.unitIccMeasure`, `EnsembleL2`, `WithLp 2 (E × ℝ)`, `MeasureTheory.hilbertSchmidtIntegralCLM`, `MeasureTheory.volterraResolventKernel`, `IsPicardLindelof`, `gronwallBound`).
- **Well-posedness regularity boundary (Theorem 3 vs Theorem 1)**: As documented with compiling counterexamples in [Formalization Notes](#formalization-notes), $C^0$ boundary data in Theorem 3 produces a non-differentiable characteristic integral solution and need not admit a $C^1$ classical PDE solution, and $L^2([0, 1])$ operator continuity of $\boldsymbol{B}$ does not control pointwise-$y$ diagonal evaluation along $\hat{\xi}(y, \cdot)$. Accordingly, Theorem 3 (`exists_continuous_genericKernelSolution`) proves existence and joint continuity of the characteristic integral solution under Lipschitz speeds $\lambda, \mu$ and $C([0, 1], \mathbb{R})$ sup-norm continuity of $\boldsymbol{B}$, while Theorem 1 (`ensembleBackstepping_expStable`, `ensembleL2Backstepping_expStable`, `ensembleL2ScalarBackstepping_expStable`) explicitly takes $C^1$ open-neighborhood regularity of $(u, v)$ and $(k, \tilde{k})$ solving `IsKernelPDESolution` alongside the coercivity/boundedness hypotheses of Theorem 2.
- **Numerical simulations**: Section 7's explicit finite-difference discretization plots (200 spatial intervals $\times$ 120 ensemble grid points, time step $\delta t = 0.004$, the Section 7 simulation figures) are numerical visualizations and are not formalized as numerical simulations; the exact analytical PDE system of Section 7, separation-of-variables kernels $(k, \tilde{k})$, feedback control law (line 1123), closed-loop stabilization specialization, and concrete $C^1$ joint non-vacuity witnesses (`sec7_nonvacuous_witness`, `full_nonzero_parameters_nonvacuous_witness`) are completely verified in `Section7Example.lean`.

## Module Map

| Module | Source Coverage | Main Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_13195/` | Root umbrella | Re-exports all 15 leaf modules |
| `Papers/arxiv_2307_13195/Defs.lean` | Sections 2–3 (eqs. (2)–(38)) | `unitIcc`, `triDomain`, `EnsembleL2`, `ensembleIntegralOp`, `ensembleIntegralOpTranspose`, `ensembleMultOp`, `ensembleMultOpInv`, `AugmentedState`, `jointSpatialNorm`, `IsOriginalEnsembleSystem`, `backsteppingBeta`, `backsteppingFeedback`, `IsTargetCascadeSystem`, `IsKernelPDESolution`, `IsScalarKernelPDESolution` |
| `Papers/arxiv_2307_13195/CascadeVolterra.lean` | Section 3 (eqs. (36)–(38)), Section 5 (Lemma 1, Prop. 2, eqs. (61)–(83)) | `exists_cascadeKernel_and_resolvent`, `exists_cascadeKernel_and_cascadeOp`, `scalarCascadeKernel`, `integral_scalarCascadeKernel_eq` |
| `Papers/arxiv_2307_13195/InverseKernel.lean` | Section 4 (Prop. 1), Appendix A.3 | `exists_unique_inverseBacksteppingKernel` |
| `Papers/arxiv_2307_13195/TargetStability.lean` | Section 4 (Theorem 2), Appendix A.1 | `targetLyapunov`, `le_targetLyapunov`, `targetSystem_expStable` |
| `Papers/arxiv_2307_13195/BacksteppingTransform.lean` | Section 5 (eqs. (60)–(62)), Appendix A.2 | `backstepping_transforms_to_target`, `exists_cascade_target_of_backstepping`, `exists_open_contDiffOn_backsteppingBeta` |
| `Papers/arxiv_2307_13195/Characteristics.lean` | Section 6.1 (Lemmas 2–3) | `unitProj`, `globExt`, `exists_char_hit_zero`, `exists_char_meet`, `posExt`, `antiderivPos`, `invAntiderivPos` |
| `Papers/arxiv_2307_13195/CounterCharacteristics.lean` | Section 6.1–6.3 (Lemma 5, Cor. 2, eqs. (141), (143)) | `charTimeF`, `charCurveZeta`, `charCurveChi`, `charStartChi0`, `contDiffOn_charTimeF`, `continuousOn_charStartChi0`, `integral_charCurveChi_pow_le`, `charStartChi0_le` |
| `Papers/arxiv_2307_13195/ForwardCharacteristics.lean` | Section 6.1–6.2 (Lemma 4, Cor. 1) | `fwdZ`, `fwdW`, `charGap`, `charTimef`, `charStartXHat0`, `charCurveXHat`, `charCurveXiHat`, `lipschitzOn_charTimef`, `continuousOn_charStartXHat0`, `continuousOn_charCurveXHat` |
| `Papers/arxiv_2307_13195/ForwardCharContinuity.lean` | Section 6.2–6.3 (eq. (140)) | `antiderivPos_param_diff_le`, `continuousOn_charCurveXiHat`, `integral_charCurveXHat_pow_le` |
| `Papers/arxiv_2307_13195/KernelPicard.lean` | Section 6.1 (eqs. (109)–(110)), Section 6.3 (eqs. (128)–(129)) | `toContinuousUnitIcc`, `evalUnitIcc`, `IsGenericKernelIntegralSolution`, `picardIter`, `continuousOn_picardIter` |
| `Papers/arxiv_2307_13195/PicardBounds.lean` | Section 6.3 (eqs. (130)–(156)) | `integral_F_integrable`, `integral_G_integrable`, `picard_norm_bounds` |
| `Papers/arxiv_2307_13195/KernelWellPosedness.lean` | Section 4 (line 524), Section 6 (Theorem 3) | `exists_continuous_genericKernelSolution`, `exists_continuous_genericKernelSolution_of_contDiffOn`, `backsteppingB`, `backsteppingB_cont`, `exists_continuous_backsteppingKernel`, `exists_continuous_backsteppingKernel_of_contDiffOn` |
| `Papers/arxiv_2307_13195/MainTheorem.lean` | Section 3 (Theorem 1), Section 4 | `jointSpatialNorm_backsteppingBeta_le`, `jointSpatialNorm_inverse_le`, `ensembleBackstepping_expStable`, `isKernelPDESolution_of_isScalarKernelPDESolution`, `ensembleL2Backstepping_expStable`, `ensembleL2ScalarBackstepping_expStable` |
| `Papers/arxiv_2307_13195/Section7Example.lean` | Section 7 (analytical PDE system and eq. (162), line 1123) | `sec7_isScalarKernelPDESolution`, `sec7_isKernelPDESolution`, `sec7_feedback_eq`, `sec7_closedLoop_expStable`, `sec7_nonvacuous_witness`, `full_nonzero_parameters_nonvacuous_witness` |
| `Papers/arxiv_2307_13195/ErrataCounterexamples.lean` | Compiled errata witnesses | `erratum_lemma2_strict_pos_fails`, `erratum_lemma3_strict_pos_fails`, `erratum_ineqxhat_Mlam_fails`, `erratum_B_L2_op_diagonal_unbounded`, `erratum_wellposedness_not_C1`, `erratum_mkeq1_W_arg`, `erratum_kappa_eq_line449`, `erratum_appendix_pq_bound`, `erratum_equivalent_norm_left_fails`, `erratum_equivalent_norm_right_fails` |

## Upstream PaperLib Carriers Reused

- `PaperLib.Analysis.IntegralEquation.HilbertSchmidt`: `MeasureTheory.unitIccMeasure`, `MeasureTheory.hilbertSchmidtIntegralCLM`, `adjointKernelL2`, `adjoint_hilbertSchmidtIntegralCLM`
- `PaperLib.Analysis.IntegralEquation.Volterra.Resolvent`: `MeasureTheory.volterraOp`, `volterraResolventKernel`, `exists_isVolterraSecondKindSolutionOn_and_eqOn`, `continuousOn_volterraResolventKernel`
- `Mathlib.Analysis.InnerProductSpace.ProdL2`: `WithLp 2 (E × ℝ)`
- `Mathlib.Analysis.ODE.PicardLindelof` & `Mathlib.Analysis.ODE.Gronwall`: `IsPicardLindelof`, `ODE.picard`, `gronwallBound`, `dist_le_of_trajectories_ODE`

## Formalization Notes

All references below cite compiled active lines up to `\end{document}` (line 1488) in `JOURNAL-paper-ensemble-backstepping.tex` (`arXiv:2307.13195v1`, Valentin Alleaume and Miroslav Krstic, *Ensembles of Hyperbolic PDEs: Stabilization by Backstepping*). Every mathematical discrepancy flagged below has a compiling counterexample under all standing paper assumptions in `Papers/arxiv_2307_13195/ErrataCounterexamples.lean` under standard Lean axioms.

### 1. Strict Positivity $T > 0$ in Lemmas 2 and 3 (Section 6.1)

- **Source location**: Section 6.1, Lemma 2 (lines 737–747) and Lemma 3 (lines 748–758).
- **Discrepancy**: Both lemmas assume $0 \le w_0 \le z_0 \le 1$ and conclude `there exists T > 0` such that $w(T) = 0$ (Lemma 2) or $w(T) = z(T)$ (Lemma 3). When $w_0 = z_0 = 0$ in Lemma 2 with $h < 0$ (e.g., $h \equiv -1$), $w(s) = -s < 0$ for all $s > 0$; when $w_0 = z_0 \in [0, 1]$ in Lemma 3 with $h < 0 < g$ (e.g., $h \equiv -1$, $g \equiv 1$, $w_0 = z_0 = 1/2$), $w(s) - z(s) = 2s > 0$ for all $s > 0$. In both boundary cases the unique hitting/meeting time is $T = 0$.
- **Counterexamples**: `erratum_lemma2_strict_pos_fails` and `erratum_lemma3_strict_pos_fails` (`ErrataCounterexamples.lean`).
- **Repair**: Formalized with $T \ge 0$ in `exists_char_hit_zero` and `exists_char_meet` (`Characteristics.lean`), preserving $T > 0$ whenever $w_0 > 0$ (Lemma 2) or $w_0 < z_0$ (Lemma 3).

### 2. $M_\lambda$ vs $M_\mu$ Factor in Characteristic Power Bound Eq. (140) (Section 6.3)

- **Source location**: Section 6.3, eq. (140) (line 991), substitution argument (eqs. (142), lines 995–1000), and inductive bound (eq. (150), line 1024).
- **Discrepancy**: Eq. (140) states $\int_0^{s_f(y,x,\xi)} \hat{x}(y, s)^m\,ds \le M_\lambda \frac{x^{m+1}}{m+1}$ by substituting $\varsigma = \hat{x}(y, s)$ and claiming $d\varsigma = \lambda(y, x)\,ds$. By eq. (105) (line 789), the exact ODE along $\hat{x}$ is $\frac{d\hat{x}}{ds}(y, s) = \mu(\hat{x}(y, s))$, so $d\varsigma = \mu(\hat{x}(y, s))\,ds$, yielding the bound $M_\mu \frac{x^{m+1}}{m+1}$ with $M_\mu \ge \sup_{u \in [0, 1]} \mu(u)^{-1}$. Whenever $\lambda \equiv 2$, $\mu \equiv 1$, $M_\lambda = 1/2$, $x = 1$, $\xi = 0$, $m = 1$, one obtains $s_f = 1/3$ and $\int_0^{1/3} \hat{x}(s)\,ds = 5/18 > 1/4 = M_\lambda \frac{1^2}{2}$.
- **Counterexample**: `erratum_ineqxhat_Mlam_fails` (`ErrataCounterexamples.lean`).
- **Repair**: Proved with the exact $M_\mu$ bound in `integral_charCurveXHat_pow_le` (`ForwardCharContinuity.lean`) and propagated into the Picard contraction constant $K$ in `picard_norm_bounds` (`PicardBounds.lean`).

### 3. $L^2([0, 1])$ Operator Norm vs Pointwise-$y$ Evaluation in Theorem 3 (Section 6)

- **Source location**: Section 6, Theorem 3 (line 729), characteristic integral form (eq. (109), line 799), Picard iterates (eq. (128), line 955), and successive-approximation estimates (eqs. (146)–(147), lines 1017, 1020).
- **Discrepancy**: Theorem 3 assumes $\boldsymbol{B} \in C^0(\mathcal{T}, \mathcal{L}(E))$ for $E = L^2([0, 1]; \mathbb{R})$, whereas line 799 evaluates $\boldsymbol{B}(\hat{x}(y, s), \hat{\xi}(y, s))\{F[\hat{x}(y, s), \hat{\xi}(y, s)]\}(y)$ and lines 955, 1017, 1020 apply $\boldsymbol{B}(\hat{x}(y, s), \hat{\xi}(y, s))$ to $F_n[\hat{x}(y, s), \hat{\xi}(y, s)]$ / $\Delta F_n[\hat{x}(y, s), \hat{\xi}(y, s)]$ pointwise in $y$ along the $y$-dependent characteristic $(\hat{x}(y, s), \hat{\xi}(y, s))$. An operator family continuous and uniformly bounded ($\|\boldsymbol{B}(x, \xi)\|_{\mathcal{L}(E)} \le 1$) on $L^2([0, 1])$ can concentrate mass along the curve $\xi = (1 + y)(1 - x)$ so that the $L^2_y$-norm of the diagonal trace exceeds $M_\mu \|u_0\|_E x$ (exceeding $2 > 1$ in the counterexample).
- **Counterexample**: `erratum_B_L2_op_diagonal_unbounded` (`ErrataCounterexamples.lean`).
- **Repair**: Formalized Theorem 3 (`exists_continuous_genericKernelSolution` and `exists_continuous_genericKernelSolution_of_contDiffOn` in `KernelWellPosedness.lean`) using sup-norm continuous-slice operators $\boldsymbol{B} \in C^0(\mathcal{T}, \mathcal{L}(C([0, 1], \mathbb{R})))$, which holds directly for $\boldsymbol{B}(x, \xi) = \boldsymbol{L}'(\xi) + \boldsymbol{\Theta}^t(\xi)$ (`backsteppingB_cont`).

### 4. Classical $C^1$ PDE Differentiability vs Characteristic Integral Solutions in Theorem 3 (Section 6)

- **Source location**: Section 6, Theorem 3 (line 729) in relation to PDE system eqs. (84)–(87) (lines 713–723).
- **Discrepancy**: Theorem 3 states existence of a continuous solution to the PDE system eqs. (84)–(87) assuming only $C^0$ boundary and coefficient data ($f \in C^0([0, 1], E)$, etc.). However, even for constant $\lambda \equiv 1$, $\mu \equiv 1$, $a = e = d = g = \boldsymbol{B} = 0$ and continuous non-differentiable $f(x, y) = |x - 1/2|$, the unique characteristic integral solution $F(x, \xi, y) = |(x + \xi)/2 - 1/2|$ fails to be differentiable at $(3/4, 1/4) \in \mathcal{T}$, and no $C^1$ PDE solution on any open neighborhood of $\mathcal{T}$ exists.
- **Counterexample**: `erratum_wellposedness_not_C1` (`ErrataCounterexamples.lean`).
- **Repair**: Theorem 3 (`exists_continuous_genericKernelSolution`) proves existence and joint continuity of the characteristic integral solution `IsGenericKernelIntegralSolution` (`KernelPicard.lean`, `KernelWellPosedness.lean`), while Theorem 1 (`ensembleBackstepping_expStable` in `MainTheorem.lean`) explicitly assumes $C^1$ open-neighborhood regularity of $(k, \tilde{k})$ solving `IsKernelPDESolution`.

### 5. Argument Typo $W(x, y)$ vs $W(\xi, y)$ in Eq. (29) (Section 3)

- **Source location**: Section 3, eq. (29) (lines 365–370).
- **Discrepancy**: Eq. (29) writes $\int_0^1 W(x, y) k(x, \xi, y)\,dy$ instead of $\int_0^1 W(\xi, y) k(x, \xi, y)\,dy$ matching the Hilbert-space form eq. (26) (line 353) and Appendix A.2 (line 1383).
- **Counterexample**: `erratum_mkeq1_W_arg` (`ErrataCounterexamples.lean`).
- **Repair**: `IsScalarKernelPDESolution` (`Defs.lean`) uses the corrected $W(\xi, y)$ term, matching `IsKernelPDESolution` under `isKernelPDESolution_of_isScalarKernelPDESolution`.

### 6. Kernel Argument Typo $\tilde{k}(x, \xi)$ vs $\tilde{k}(s, \xi)$ in Cascade Volterra Equation (Section 3 & Section 5)

- **Source location**: Section 3, eq. (38) (lines 448–450: `\kappa(x,\xi,y) = W(x,y)\tilde{k}(x,\xi) + \int_\xi^x \tilde{k}(x,\xi)\kappa(x,s,y)\,ds`); minor related typos occur in eq. (64) (line 625) and eq. (65) (line 645), writing $\kappa_0[x, \xi] = W[x] \tilde{k}(x, s)$ instead of $W[x] \tilde{k}(x, \xi)$.
- **Discrepancy**: Eq. (38) integrates $\tilde{k}(x, \xi)\kappa(x, s, y)$ instead of $\tilde{k}(s, \xi)\kappa(x, s, y)$ as stated in eq. (61) (line 609).
- **Counterexample**: `erratum_kappa_eq_line449` (`ErrataCounterexamples.lean`).
- **Repair**: `exists_cascadeKernel_and_resolvent` (`CascadeVolterra.lean`) solves the exact eq. (61) kernel equation with $\tilde{k}(s, \xi)$ and $\kappa_0(x, \xi) = \tilde{k}(x, \xi) W(x)$.

### 7. Appendix A.1 Lyapunov Prefactor, Boundary Exponent, and Quadratic Equivalence Typos

- **Source location**: Appendix A.1, eqs. (164)–(183) (lines 1244–1356, especially eqs. (168), (173), (175) at lines 1272, 1301, 1306; eqs. (179)–(183) at lines 1334, 1339, 1354–1356; also operator Cauchy–Schwarz estimates on lines 1279, 1290, 1295).
- **Discrepancy**:
  1. Integrating $\alpha[t, 0] = q v(t, 0) = q \beta(t, 0)$ in $\langle q, \boldsymbol{L}(0)^{-1} \boldsymbol{L}(0) q \rangle_E$ produces the boundary coefficient $p \|q\|_E^2 - 1$, whereas eq. (168) (line 1272) and eq. (175) (line 1306) write $(p e^{-\delta} \|q\|_E - 1)\beta(t, 0)^2$ and eq. (173) (line 1301) omits the square on $\|q\|_E$ in $p < e^\delta / \|q\|_E$. For $\|q\|_E = 4$, $\delta = 2$, $p = 1/2$, we have $p < e^\delta / \|q\|_E$ and $p e^{-\delta} \|q\|_E - 1 < 0$, yet $p \|q\|_E^2 - 1 = 7 > 0$.
  2. In eqs. (179)–(183) (lines 1334, 1339, 1354–1356), $m_\mu = \min_x \mu(x)$ and $M_\mu = \max_x \mu(x)$ are swapped in the lower and upper bounds $\frac{1}{m_\mu}$ vs $\frac{1}{M_\mu}$, and the lower bound uses $\frac{p e^{-\delta}}{M_{\boldsymbol{L}^{-1}}}$ instead of $p e^{-\delta} c_{\boldsymbol{L}^{-1}}$ where $c_{\boldsymbol{L}^{-1}} > 0$ is the coercivity constant $\langle a, \boldsymbol{L}(x)^{-1} a \rangle_E \ge c_{\boldsymbol{L}^{-1}} \|a\|_E^2$.
  3. Additional minor algebraic typos appear in Appendix A.1 and Section 7 / Appendix A.3: line 1246 inside eq. (164) omits the $\delta$ prefactor in $p \delta e^{-\delta x} \|\alpha[t, x]\|_E^2$; lines 1247, 1254, and 1262 write $\kappa[t, \xi]$ in place of $\kappa[x, \xi]$; eqs. (169)–(171) (lines 1279, 1290, 1295) apply Young's inequality with $\boldsymbol{L}^{-1}$ rather than $3\boldsymbol{L}^{-2}$; eq. (190) (line 1412, Appendix A.3) writes $v(t, x, \xi)$ for $v(t, \xi)$; and the Section 7 visualization figure caption (line 1145) shifts the kernel symbols $\tilde{k} \to k \to \kappa$ (writing $k(1, x)v(x) + \int_0^1 \kappa(1, x, \iota) u(\xi, \iota)\,d\iota$) and mis-indexes $u(\xi, \iota)$ for $u(x, \iota)$.
- **Counterexamples**: `erratum_appendix_pq_bound`, `erratum_equivalent_norm_left_fails`, and `erratum_equivalent_norm_right_fails` (`ErrataCounterexamples.lean`).
- **Repair**: Formalized with corrected bounds $p \|q\|_E^2 \le 1$, $\delta = 2 + M_{\boldsymbol{C}}^2 + 2 M_{\boldsymbol{L}^{-1}} M_{\boldsymbol{\Theta}} + 3 M_{\boldsymbol{L}^{-1}}^2$, $\min(p e^{-\delta} c_{\boldsymbol{L}^{-1}}, M_\mu^{-1})$, and $p M_{\boldsymbol{L}^{-1}} + 2 m_\mu^{-1}$ in `le_targetLyapunov`, `targetLyapunov_le`, and `targetSystem_expStable` (`TargetStability.lean`).
