# Sharp Bounds for Integral Operators in Weighted-Type Spaces on the Heisenberg Group (`arXiv:2304.08755v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2304.08755v1` (*Sharp bounds for a class of integral operators in
weighted-type spaces on Heisenberg group*, Xiang Li, Zhanpeng Gu, Dunyan Yan, and Zhongci Hang,
2023), organized under `namespace Papers.arxiv_2304_08755` and exported via
[Papers/arxiv_2304_08755/](Papers/arxiv_2304_08755/).

All definitions and theorems are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with zero external megatheorems and zero open-conjecture assumptions. Three
mathematical discrepancies in the compiled source are documented with compiling counterexamples and
repaired in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Sharp bounds for a class of integral operators in weighted-type spaces on Heisenberg group*
- **Author(s)**: Xiang Li, Zhanpeng Gu, Dunyan Yan, Zhongci Hang
- **Copyright**: Copyright © 2023 Xiang Li, Zhanpeng Gu, Dunyan Yan, Zhongci Hang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08755 (`arXiv:2304.08755v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Conventions

- **Heisenberg group carrier**: The formalization builds directly on the shared `HeisenbergGroupN n`
  carrier (`PaperLib.Analysis.HeisenbergHeat.Group`), with homogeneous dimension
  `homDim n = 2 * n + 2`, Korányi norm `HeisenbergGroupN.koranyiNorm`, Carnot dilation
  `HeisenbergGroupN.dilation`, and Haar volume `volume`. Note that `HeisenbergGroupN.mul_τ` uses the
  sign convention $\eta.\tau + \zeta.\tau + 2 (\langle \eta.x, \zeta.y \rangle - \langle \zeta.x, \eta.y \rangle)$,
  which is isomorphic to line 72 of `main.tex` via `HeisenbergGroupN.swapXY`; every norm,
  dilation, and integral operator in the paper depends only on Haar volume, `koranyiNorm`, and
  `dilation`.
- **Euclidean $SO(n)$ carrier**: Theorem 1 is formalized on
  `EuclideanSpace ℝ (Fin n)` with `Matrix.specialOrthogonalGroup (Fin n) ℝ` and `TauCeti` sphere
  rotation / `NormRpow` / `Lp` duality tools.
- **Minor typographical variations in `main.tex`**: In addition to the three mathematical
  discrepancies verified in [Formalization Notes](#formalization-notes), the formalization follows the intended
  mathematical notation where `main.tex` contains typographical slips (`H_{a_1}^\infty` vs
  `H_{\alpha_1}^\infty` at lines 160/262/398/408; `\max(1 + |y_1|_h^Q + \cdots + |y_m|_h^Q)` vs
  `1 + |y_1|_h^Q + \cdots + |y_m|_h^Q` at line 406; `P^h_m` vs `P^{h*}_m` in prose at line 408;
  `|y_2|_h^{\alpha_2}` vs `|y_2|_h^{-\alpha_2}` in Case 1 at lines 421/426/453; `K_m` vs
  `\sum_{j=0}^m K_j` at line 495; `m` vs `\alpha` and `\sum_{i=1}^m \beta_i` vs
  `\prod_{i=1}^m \beta_i` at lines 505/529; and `(0, \infty)` vs `(0, 1)` at line 515).

## Module Map

| File | Source sections & labels | Key declarations |
| :--- | :--- | :--- |
| [Papers/arxiv_2304_08755/](Papers/arxiv_2304_08755/) | Top-level public export | Imports and exports all 12 submodules |
| [WeightedSpace.lean](Papers/arxiv_2304_08755/WeightedSpace.lean) | §1 setup (`lines 70–127`, Def. 1), §2 Eqs. (8)–(9) | `homDim`, `unitBallVolFormula`, `unitKoranyiBallVol_real_eq`, `integral_comp_koranyiNorm`, `HeisenbergWeightedInfty` (`toLpEquiv`), `extremalPowerFun` |
| [SteinWeissKernel.lean](Papers/arxiv_2304_08755/SteinWeissKernel.lean) | §1 Thm. 1 setup & $n = 1$ counterexample | `steinWeissOp`, `steinWeissConst`, `IsSteinWeissKernel`, `steinWeissConst_finite`, `so1CounterexampleKernel`, `not_steinWeiss_bound_one`, `steinWeissRadialKernel_nonvacuous_n2` |
| [SteinWeissBeckner.lean](Papers/arxiv_2304_08755/SteinWeissBeckner.lean) | §1 Thm. 1 for $2 \le n$ | `steinWeiss_beckner_bound`, `steinWeiss_beckner_norm_bound`, `steinWeiss_beckner_sharp` |
| [MultilinearKernel.lean](Papers/arxiv_2304_08755/MultilinearKernel.lean) | §1 Def. 2 (Eqs. (3)–(4)), §2 Thm. 2 (Eqs. (5)–(6)) | `multilinearIntegralOp`, `HasDilationReduction`, `IsHomogeneousSphericalKernel`, `koranyiRadialKernel`, `not_hasDilationReduction_of_euclidean_homogeneity`, `multilinearSharpConst`, `multilinearIntegralOp_norm_le`, `multilinearIntegralOp_extremal_norm`, `multilinearIntegralOp_sharp_bound` |
| [HorizontalKernels.lean](Papers/arxiv_2304_08755/HorizontalKernels.lean) | §1–§2 horizontal $O(n) \times O(n)$ kernel helpers | `horizIsomMap`, `soInvariantVerticalKernel`, `soInvariantUnboundedKernel`, `soInvariantVerticalKernel_bounded_one`, `koranyiRadial_sharpConst_pos` |
| [KernelCounterexamples.lean](Papers/arxiv_2304_08755/KernelCounterexamples.lean) | §1 Def. 2 & §2 Thm. 2 symmetry counterexamples | `soInvariantVerticalKernel_unbounded_four`, `soInvariantVerticalKernel_counterexample`, `soInvariantUnboundedKernel_counterexample` |
| [HardyOperator.lean](Papers/arxiv_2304_08755/HardyOperator.lean) | §3 Def. 3 (Eq. (14)), Thm. 3 (Eqs. (15)–(17)) | `prodKoranyiNorm`, `heisenbergMultilinearHardyOp`, `hardyKernel`, `hardySharpConst`, `heisenbergMultilinearHardyOp_norm_le`, `heisenbergMultilinearHardyOp_extremal_norm`, `heisenbergMultilinearHardyOp_sharp_bound` |
| [RadialBallIntegral.lean](Papers/arxiv_2304_08755/RadialBallIntegral.lean) | §3 Cases 1–3 product polar reduction & Beta/Gamma integral | `radialBallLintegral`, `lintegral_hardyIntegrand_eq_radialBallLintegral`, `radialBallLintegral_eq`, `radialBallLintegral_lt_top_imp_pos` |
| [HardyBoundedness.lean](Papers/arxiv_2304_08755/HardyBoundedness.lean) | §3 Cor. 1, Cases 1–3 (Eqs. (18)–(20)), §1 $\Omega_Q$ check | `integrableOn_hardySharpConst_iff`, `hardySharpConst_eq_gamma`, `hardySharpConst_one`, `hardySharpConst_two`, `heisenbergMultilinearHardyOp_bounded_iff`, `unitKoranyiBallVol_real_one_ne_paperUnitBallVolFormula_one` |
| [HilbertOperators.lean](Papers/arxiv_2304_08755/HilbertOperators.lean) | §4 Defs. 4–5 & radial measure utilities | `heisenbergHardyLittlewoodPolyaOp`, `hlpKernel`, `hlpSharpConst`, `heisenbergHilbertOp`, `hilbertKernel`, `hilbertSharpConst`, `lintegral_koranyi_ball_rpow`, `lintegral_koranyi_exterior_rpow` |
| [HardyLittlewoodPolya.lean](Papers/arxiv_2304_08755/HardyLittlewoodPolya.lean) | §4 Thm. 4 (`I_0`–`I_2`, `K_0`–`K_m`) | `hlpSharpConst_eq`, `hlpSharpConst_two`, `integrable_hlpIntegrand_iff`, `heisenbergHardyLittlewoodPolyaOp_norm_le`, `heisenbergHardyLittlewoodPolyaOp_sharp_bound` |
| [HilbertSharpBound.lean](Papers/arxiv_2304_08755/HilbertSharpBound.lean) | §4 Thm. 5, Bényi–Oh recursion, joint non-vacuity | `benyiOhIntegral_eq`, `hilbertSharpConst_eq`, `integrable_hilbertIntegrand_iff`, `heisenbergHilbertOp_norm_le`, `heisenbergHilbertOp_sharp_bound`, `paperHilbertConst_eq_two_pow_mul`, `heisenbergHilbertOp_sharp_bound_ne_paperFormula`, `joint_nonvacuity_example` |

## Verification

Verified on the frozen `HEAD` commit with scoped `lake build`,
`lake exe runLinter --no-build`,
`lake exe module-system 'Papers.arxiv_2304_08755'`,
and `lake exe axioms --module 'Papers.arxiv_2304_08755'`.

## Formalization Notes

This note documents three mathematical discrepancies in the compiled LaTeX source of
`arXiv:2304.08755v1` (*Sharp bounds for a class of integral operators in weighted-type spaces on
Heisenberg group*, Xiang Li, Zhanpeng Gu, Dunyan Yan, and Zhongci Hang, 2023) located at
`main.tex`, together with the compiling counterexamples and sharp
repaired statements formalized in `Papers/arxiv_2304_08755/`.

---

### 1. Dimension Condition $n \ge 2$ in Theorem 1 (Stein–Weiss–Beckner Theorem)

- **Compiled source location**: `main.tex`, Section 1, Theorem 1 (lines 51–65).
- **Discrepancy**: Theorem 1 states that any nonnegative kernel $K : \mathbb{R}^n \times
  \mathbb{R}^n \to [0, \infty)$ continuous away from $(0, 0)$, homogeneous of degree $-n$, and
  $SO(n)$-invariant induces a bounded operator $T : L^p(\mathbb{R}^n) \to L^p(\mathbb{R}^n)$
  ($1 < p < \infty$) with sharp constant $A = \int_{\mathbb{R}^n} K(x, \hat{e}_1) |x|^{-n/p'} \, dx$,
  without requiring $n \ge 2$.
- **Why it fails for $n = 1$**: Since $SO(1) = \{I\}$, $SO(1)$-invariance holds automatically for
  every kernel on $\mathbb{R} \times \mathbb{R}$. Because $\hat{e}_1 = 1$ has the same sign as
  positive scalars, $K(x, \hat{e}_1)$ can vanish identically while $K(x, y)$ remains positive for
  $x > 0$ and $y < 0$.
- **Compiling counterexample**: `Papers/arxiv_2304_08755/SteinWeissKernel.lean`:
  - `so1CounterexampleKernel` defines
    $K(u, v) = \max(u_0, 0) \max(-v_0, 0) (u_0^2 + v_0^2)^{-3/2}$ on
    `EuclideanSpace ℝ (Fin 1)`.
  - `isSteinWeissKernel_so1Counterexample` proves that `so1CounterexampleKernel` satisfies all
    stated $n = 1$ hypotheses of `IsSteinWeissKernel`.
  - `steinWeissConst_so1Counterexample` shows `steinWeissConst 1 2 so1CounterexampleKernel = 0`.
  - `so1_counterexample_violates_bound` and `not_steinWeiss_bound_one` prove that for
    $f = \mathbf{1}_{[-2, -1]} \in L^2(\mathbb{R}^1)$, $\|T f\|_{L^2(\mathbb{R}^1)} > 0$, refuting
    `‖T f‖_{L^2} ≤ A ‖f‖_{L^2}`.
- **Repaired formalization**: `steinWeiss_beckner_bound`, `steinWeiss_beckner_norm_bound`, and
  `steinWeiss_beckner_sharp` (`Papers/arxiv_2304_08755/SteinWeissBeckner.lean`) prove Theorem 1
  for all `2 ≤ n` and `1 < p`.

---

### 2. Factor of $2$ in $\Omega_Q$ and $2^m$ in Theorem 5 (Hilbert Operator Sharp Constant)

- **Compiled source location**: `main.tex`, Section 1 (line 111),
  and Section 4, Theorem 5 (line 410 and lines 534–535).
- **Discrepancy**: Line 111 prints the unit Korányi ball volume on $\mathbb{H}^n$ as
  $$\Omega_Q = \frac{2 \pi^{n + 1/2} \Gamma(n/2)}{(n + 1) \Gamma(n) \Gamma((n + 1)/2)},$$
  which is twice the true Lebesgue volume $|B(0, 1)|$ of $\{ \eta \in \mathbb{H}^n : |\eta|_h \le 1 \}$.
  In Section 4, substituting $\omega_Q / Q = \Omega_Q$ propagates this extra factor into Theorem 5
  (line 410), inflating $\|P_m^{h*}\|_{\prod_{i=1}^m H^\infty_{\alpha_i}(\mathbb{H}^n) \to
  H^\infty_\alpha(\mathbb{H}^n)}$ by $2^m$.
  *(Remark on Section 3: Corollary 1 at line 271 and Case 3 at line 350 print
  $\frac{2 Q^m}{2^m (m Q - \alpha)} \frac{\prod_{i=1}^m \Gamma((Q - \alpha_i)/2)}{\Gamma((m Q - \alpha)/2)}
  = \frac{Q^m}{2^{m - 1} (m Q - \alpha)} \cdots$, which equals the true sharp constant because
  $\omega_Q / \Omega_Q = Q$ cancels $\Omega_Q$, even though an intermediate factor cancels in lines
  348–349.)*
- **Exact computation**: Integrating $|z|^4 + \tau^2 \le 1$ over $\mathbb{R}^{2n} \times \mathbb{R}$
  via $u = |z|^4$ introduces a factor of $1/4$ (partially canceling $2$ from $\pm\tau$), yielding
  $$|B(0, 1)| = \frac{\pi^{n + 1/2} \Gamma(n/2)}{(n + 1) \Gamma(n) \Gamma((n + 1)/2)}.$$
  For $n = 1$, $|B(0, 1)| = \int_{|z| \le 1} 2 \sqrt{1 - |z|^4}\, dz = \pi^2 / 2$, whereas the
  printed formula gives $\pi^2$.
- **Compiling counterexamples**:
  - `unitKoranyiBallVol_real_eq` (`Papers/arxiv_2304_08755/WeightedSpace.lean`) establishes the exact
    unit ball volume for all `1 ≤ n`, `unitKoranyiBallVol_real_one` evaluates it to `π^2 / 2` for
    `n = 1`, and `unitKoranyiBallVol_real_one_ne_paperUnitBallVolFormula_one`
    (`Papers/arxiv_2304_08755/HardyBoundedness.lean`) proves `|B(0, 1)| ≠ paperUnitBallVolFormula 1`.
  - `paperHilbertConst_eq_two_pow_mul` and `heisenbergHilbertOp_sharp_bound_ne_paperFormula`
    (`Papers/arxiv_2304_08755/HilbertSharpBound.lean`) prove that for all `1 ≤ n`, `1 ≤ m`, and
    `0 < α_i < Q`, the constant printed at `main.tex:410` equals `2^m` times the true sharp operator
    norm of $P_m^{h*}$ and strictly exceeds it.
- **Repaired formalization**: `hilbertSharpConst_eq` and `heisenbergHilbertOp_sharp_bound`
  (`Papers/arxiv_2304_08755/HilbertSharpBound.lean`) prove Theorem 5 with `unitBallVolFormula n ^ m`.

---

### 3. Homogeneity Degree and Symmetry Hypotheses in Definition 2 and Theorem 2

- **Compiled source location**: `main.tex`, Section 1, Definition 2
  (lines 130–145, including Eq. (4)), and Section 2, Theorem 2 (lines 155–166, including Eq. (6)).
- **Discrepancies**:
  1. Line 132 writes Euclidean homogeneity degree $-m n$ with scalar multiplication instead of Carnot
     dilation homogeneity degree $-m Q = -m (2 n + 2)$ under $\delta_r$.
  2. Lines 136–137 impose horizontal $SO(n)$ invariance $K(R x, R y_1, \dots, R y_m) = K(x, y_1, \dots, y_m)$
     and immediately deduce the dilation-reduction identity Eq. (4) at line 144 for a unit
     vector $e_1$ in the first horizontal coordinate.
  3. Theorem 2 (`main.tex:156–160`) asserts boundedness of $T_m$ solely from $H_m < \infty$ before
     adding condition Eq. (4) for the sharp norm identity Eq. (6) at line 162.
- **Why these hypotheses are insufficient**:
  1. Under $(\delta_r, \dots, \delta_r)$ on $(\mathbb{H}^n)^m$, the Haar Jacobian is $r^{m Q}$, so a
     spherically symmetric kernel of degree $-m n \ne -m Q$ cannot satisfy Eq. (4).
  2. Horizontal $SO(n)$ (and even $O(n) \times O(n)$) does not act transitively on the Korányi unit
     sphere $S(0, 1) \subset \mathbb{H}^n$ because it preserves the vertical coordinate $\tau$. Thus
     a kernel can be nonnegative, continuous away from $(0, \dots, 0)$, Carnot $-m Q$-homogeneous,
     and horizontally $O(n) \times O(n)$-invariant while vanishing on $x = e_1$ (making $H_m = 0 < \infty$),
     yet fail Eq. (4), fail $\|T_m\| = H_m$, or fail to be bounded on
     $H^\infty_{\alpha_1}(\mathbb{H}^n) \times \cdots \times H^\infty_{\alpha_m}(\mathbb{H}^n)$.
- **Compiling counterexamples**:
  - `not_hasDilationReduction_of_euclidean_homogeneity` (`Papers/arxiv_2304_08755/MultilinearKernel.lean`)
    proves that for any `1 ≤ n` and `1 ≤ m`, any spherically symmetric kernel with
    `∫ y, K e₁ y ≠ 0` and Carnot dilation homogeneity degree `-m n` violates `HasDilationReduction`
    (Eq. (4)) on the constant function $1$.
  - `soInvariantVerticalKernel_counterexample` (`Papers/arxiv_2304_08755/KernelCounterexamples.lean`)
    exhibits $K_{\mathrm{vert}}(x, y) = x.\tau^2 (|x|_h^4 + |y|_h^4)^{-Q/4 - 1}$ in $n = m = 1$,
    which is nonnegative, continuous away from the origin (`(1, fun _ ↦ 1)`), Carnot
    $-Q$-homogeneous, and horizontally $O(1) \times O(1)$-invariant (hence diagonal
    $SO(1)$-invariant) with $H_1(e_1) = 0$:
    - for $\alpha = 1$, $T_1$ is bounded on $H^\infty_1$, yet fails `HasDilationReduction` and
      satisfies $\|T_1\| \ne H_1 = 0$;
    - for $\alpha = 4$, $H_1(e_1) = 0 < \infty$ with everywhere-integrable kernel product, yet $T_1$
      maps $\mathbf{1}_{|y|_h > 1}(y) |y|_h^{-4} \in H^\infty_4$ outside $H^\infty_4$.
  - `soInvariantUnboundedKernel_counterexample` (`Papers/arxiv_2304_08755/KernelCounterexamples.lean`)
    exhibits $K_{\mathrm{unb}}(x, y) = x.\tau^2 |x|_h^{-3} (\|x_x\|^2 + \|x_y\|^2)^{-1/2} (|x|_h^4 + |y|_h^4)^{-Q/4}$
    (set to $0$ when $x_x = x_y = 0$) in $n = m = 1$, which is nonnegative, Carnot
    $-Q$-homogeneous, and horizontally $O(1) \times O(1)$-invariant with $H_1(e_1) = 0 < \infty$ for
    $\alpha = 1$ ($0 < 1 < Q$), yet maps `extremalPowerFun 1 1` $\in H^\infty_1$ outside $H^\infty_1$.
- **Repaired formalization**: `MultilinearKernel.lean` proves boundedness (`multilinearIntegralOp_norm_le`)
  and sharp operator norm equality (`multilinearIntegralOp_sharp_bound`) directly under
  `HasDilationReduction` (Eq. (4)), and introduces `IsHomogeneousSphericalKernel`
  (Carnot $-m Q$ homogeneity under $\delta_r$ plus Korányi spherical symmetry
  `K x y = K (δ_{|x|_h} e₁) y`), proving `IsHomogeneousSphericalKernel.hasDilationReduction` and
  `multilinearIntegralOp_sharp_bound_of_isHomogeneousSphericalKernel`. All multilinear operators in
  Sections 3–4 satisfy `IsHomogeneousSphericalKernel`.
