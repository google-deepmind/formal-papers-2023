# Discrete Bessel Functions and Discrete Wave Equation (`arXiv:2306.14656`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Discrete Bessel functions and discrete wave equation* by Amar Bašić, Lejla Smajlović, and Zenan Šabanac (`arXiv:2306.14656`).

## Formalization Notes

This note records the statement discrepancies identified while formalizing `main.tex` of *Discrete Bessel functions and discrete wave equation* by Amar Bašić, Lejla Smajlović, and Zenan Šabanac (`arXiv:2306.14656`), together with the corresponding Lean 4 theorems and counterexample witnesses in `namespace Papers.arxiv_2306_14656`.

### 1. Time Domain $t \ge 1$ in the Backward Discrete Wave Equation ((5.1), Proposition 5.2, Theorem 5.3)

- **Source location**: `main.tex`, display (5.1) (line 1088), Proposition 5.2 (lines 1187–1195), and Theorem 5.3 (lines 1213–1231).
- **Discrepancy**: The backward discrete wave equation
  $$\overline{\partial}_t^2 u(n; t) = c^2 (u(n+1; t) - 2 u(n; t) + u(n-1; t))$$
  is written for $t \in \mathbb{N}_0$. While $u_1(n; t) = \overline{J}_{2|n|}^{2c}(t)$ satisfies (5.1) for all $t \in \mathbb{N}_0$, the second backward difference $\overline{\partial}_t^2 u_2(n; 0) = u_2(n; 0) - 2 u_2(n; -1) + u_2(n; -2)$ evaluates $u_2(n; -2)$ outside its domain $t \in \mathbb{Z}_{\ge -1}$ (`main.tex`, line 1194), and at $(n, t) = (0, 0)$ yields $\overline{\partial}_t^2 u_2(0; 0) = 1 \neq 0 = c^2 \Delta_{\mathbb{Z}} u_2(0; 0)$.
- **Formalized statement & Lean witnesses**: Theorem 5.1 (`Papers.arxiv_2306_14656.waveFundSol1_backWaveEq_all`) is proved for all $n \in \mathbb{Z}$ and $t \in \mathbb{N}_0$, whereas `Papers.arxiv_2306_14656.IsBackWaveSol`, Proposition 5.2 (`Papers.arxiv_2306_14656.waveFundSol2_isBackWaveSol`), and Theorem 5.3 (`Papers.arxiv_2306_14656.waveGenSol_isBackWaveSol`) hold for all $n \in \mathbb{Z}$ and integers $t \ge 1$ (matching the proof in Section 5.1). The $t = 0$ discrepancy is witnessed in `Papers.arxiv_2306_14656.backWaveEq_at_zero_counterexample`.

### 2. Phase Sign $-n\pi/2$ in the Large-Time Asymptotics of $J_n^c(t)$ and $\overline{J}_n^c(t)$ (Theorem 1.2, (1.11) and (1.12))

- **Source location**: `main.tex`, Theorem 1.2, equations (1.11) (lines 260–263) and (1.12) (lines 267–270), and Section 4.2 (lines 914, 926, 965).
- **Discrepancy**: Equations (1.11) and (1.12) display $+\frac{n\pi}{2}$ inside $\cos((t \pm \frac{1}{2})\theta - \frac{\pi}{4} + \frac{n\pi}{2})$. Stationary-phase evaluation of the trigonometric integral representations of $J_n^c(t)$ and $\overline{J}_n^c(t)$ at $\varphi = 0, \pi$ gives $-\frac{n\pi}{2}$:
  $$\cos\!\left(\left(t \pm \frac{1}{2}\right)\theta - \frac{\pi}{4} - \frac{n\pi}{2}\right).$$
  For odd orders $n$ (such as $n = 1$), $+\frac{n\pi}{2}$ differs from $-\frac{n\pi}{2}$ by $\pi \pmod{2\pi}$ and negates the leading oscillatory term.
- **Formalized statement & Lean witnesses**: Proved with $-\frac{n\pi}{2}$ in `Papers.arxiv_2306_14656.tendsto_discreteJ_atTop_time` and `Papers.arxiv_2306_14656.tendsto_backDiscreteJ_atTop_time`. Direct refutations of the literal $+\frac{n\pi}{2}$ asymptotic limits on `discreteJ 1 1 t` and `backDiscreteJ 1 1 t` are proved in `Papers.arxiv_2306_14656.tendsto_discreteJ_atTop_time_phase_counterexample` and `Papers.arxiv_2306_14656.tendsto_backDiscreteJ_atTop_time_phase_counterexample`.

### 3. $t = 0$ Term at Order $n = 0$ in Backward Generating Functions and Discrete Laplace Transforms (Theorem 1.3 and Section 4.3)

- **Source location**: `main.tex`, Theorem 1.3 ((1.14) and (1.15), lines 291–305) and Section 4.3 (lines 1051–1072).
- **Discrepancy**: Theorem 1.3 states $\mathcal{L}_{\partial_t}\{J_n^c\}(z) = \mathcal{L}_{\overline{\partial}_t}\{\overline{J}_n^c\}(z) = \frac{c^{-n}(\sqrt{z^2+c^2}-z)^n}{\sqrt{z^2+c^2}}$ and $\mathcal{L}_{\partial_t}\{I_n^c\}(z) = \mathcal{L}_{\overline{\partial}_t}\{\overline{I}_n^c\}(z) = \frac{c^{-n}(z-\sqrt{z^2-c^2})^n}{\sqrt{z^2-c^2}}$ for all $n \in \mathbb{N}_0$, and Section 4.3 omits the $t = 0$ term in $\overline{g}_0^c(w)$ and $\overline{f}_0^c(w)$. While $\overline{J}_n^c(0) = \overline{I}_n^c(0) = 0$ for $n \ge 1$, at $n = 0$ one has $\overline{J}_0^c(0) = \overline{I}_0^c(0) = {}_2F_1(0, 1/2; 1; \mp c^2) = 1$. Consequently, $\overline{f}_0^c(w)$ and $\overline{g}_0^c(w)$ carry an additional constant term $+1$, and $\mathcal{L}_{\overline{\partial}_t}\{\overline{J}_0^c\}(z)$ and $\mathcal{L}_{\overline{\partial}_t}\{\overline{I}_0^c\}(z)$ carry an additional pole $(1 - z)^{-1}$.
- **Formalized statement & Lean witnesses**: For $n \ge 1$, the stated identities are proved in `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteJ`, `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteI`, `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_genFunc_of_one_le`, and `Papers.arxiv_2306_14656.hasSum_backDiscreteI_genFunc_of_one_le`. At $n = 0$, the exact formulas with $+1$ and $(1 - z)^{-1}$ are proved in `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_zero_genFunc`, `Papers.arxiv_2306_14656.hasSum_backDiscreteI_zero_genFunc`, `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteJ_zero`, and `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteI_zero`, and the $n = 0$ discrepancies are witnessed at $c = 1/2, z = 3/4$ (and $w = 1/4$) in `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteJ_zero_counterexample`, `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteI_zero_counterexample`, `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_zero_genFunc_counterexample`, and `Papers.arxiv_2306_14656.hasSum_backDiscreteI_zero_genFunc_counterexample`.

### 4. Exact Convergence Disks for Non-Real $c \in \mathbb{C} \setminus \{0\}$ in Section 4.3 and Theorem 1.3

- **Source location**: `main.tex`, Section 4.3 (lines 1016, 1023–1025, 1040, 1072).
- **Discrepancy**: For $c \in \mathbb{C} \setminus \{0\}$, Section 4.3 writes $|J_n^c(t)| \le J_n^{|c|}(t)$ (line 1016) and deduces convergence of $f_n^c(w) = \sum_{t=0}^\infty J_n^c(t) w^t$ on $|w| < (1 + |c|^2)^{-1/2}$ and of $\mathcal{L}_{\partial_t}\{J_n^c\}(z)$ on $|1 + z| > \sqrt{1 + |c|^2}$ (line 1040). For real $c \neq 0$, the singularities $(1 \pm ic)^{-1}$ both have modulus $(1 + c^2)^{-1/2}$, so those bounds are exact (`Papers.arxiv_2306_14656.hasSum_discreteJ_genFunc_unexpanded_of_im_zero`, `Papers.arxiv_2306_14656.laplaceForward_discreteJ_of_im_zero`, `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_genFunc_of_im_zero`, `Papers.arxiv_2306_14656.laplaceBackward_backDiscreteJ_of_im_zero`). For non-real $c$, however, $(w - 1)^2 + c^2 w^2 = (1 - (1 - ic)w)(1 - (1 + ic)w)$ has nearest singularity at distance $1 / \max(|1 - ic|, |1 + ic|) < (1 + |c|^2)^{-1/2}$: for example, at $c = i$ one has $J_0^i(2) = 3/2 > 1/2 = J_0^1(2)$ and radius $1/2 < 1/\sqrt{2}$, and at $c = 1 + 2i, z = 21/10$ both $|\mathrm{Im}(c)| < \mathrm{Re}(z)$ and $|1 + z| = 31/10 > \sqrt{6} = \sqrt{1 + |c|^2}$ hold while $|1 + z| < \sqrt{10} = |1 - ic|$, so the forward Laplace series diverges.
- **Formalized statement & Lean witnesses**: Generating functions and discrete Laplace transforms are proved on their exact maximal convergence domains (`‖w‖ < 1 / max ‖1 - c‖ ‖1 + c‖`, `‖w‖ < 1 / max ‖1 - Complex.I * c‖ ‖1 + Complex.I * c‖`, `‖w‖ < min ‖1 - c‖ ‖1 + c‖`, `‖w‖ < min ‖1 - Complex.I * c‖ ‖1 + Complex.I * c‖`, and the corresponding exterior/punctured-disk `z`-domains) in `Papers.arxiv_2306_14656.GeneratingFunctions` and `Papers.arxiv_2306_14656.LaplaceTransform`. Divergence outside the exact disk and the non-real $c$ counterexamples are proved in `Papers.arxiv_2306_14656.not_summable_discreteJ_zero_genFunc_of_gt_radius`, `Papers.arxiv_2306_14656.discreteJ_abs_bound_counterexample`, `Papers.arxiv_2306_14656.not_summable_discreteJ_genFunc_at_I`, and `Papers.arxiv_2306_14656.laplaceForward_discreteJ_complex_radius_counterexample`.

### 5. Principal-Branch Conditions in Theorem 1.3 and Split-Root Generating Functions ((4.6) and $\overline{f}_n^c$)

- **Source location**: `main.tex`, Theorem 1.3 (lines 291–305) and Section 4.3 ((4.6), line 1032; $\overline{g}_n^c$, line 1053; $\overline{f}_n^c$, line 1068).
- **Discrepancy**: Evaluating $\mathcal{L}_{\partial_t}\{J_n^c\}(z)$ and $\mathcal{L}_{\partial_t}\{I_n^c\}(z)$ with the principal complex square root requires $\mathrm{Re}(z) > |\mathrm{Im}(c)|$ and $\mathrm{Re}(z) > |\mathrm{Re}(c)|$ (matching Remark 1.4, lines 310–311); in the left half-plane (e.g. $c = 1, n = 0, z = -5$), the series converges to $-1/\sqrt{26}$ while the principal-branch expression gives $+1/\sqrt{26}$. Similarly, rewriting $(w - 1 + \sqrt{X})/(cw)$ as $(w - 1)/(cw) + \sqrt{X/(c^2 w^2)}$ in (4.6) (and analogously dividing by $c$ in $\overline{g}_n^c$ and $\overline{f}_n^c$) requires $\mathrm{Re}(\sqrt{X}/(cw)) > 0$ (respectively $\mathrm{Re}(\sqrt{X}/c) > 0$) and flips sign when $cw < 0$ or $c < 0$ for $n \ge 1$.
- **Formalized statement & Lean witnesses**: Both the unexpanded algebraic forms (valid across the full convergence disks without sign restriction) and the split-root forms on their exact principal-branch domains (`Papers.arxiv_2306_14656.hasSum_discreteJ_genFunc`, `Papers.arxiv_2306_14656.hasSum_backDiscreteI_genFunc`, `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_genFunc`, plus coordinate half-plane specializations) are formalized in `Papers.arxiv_2306_14656.GeneratingFunctions`. The branch-cut sign reversals are witnessed in `Papers.arxiv_2306_14656.laplaceForward_discreteJ_neg_halfPlane_counterexample`, `Papers.arxiv_2306_14656.hasSum_discreteJ_genFunc_neg_re_counterexample`, `Papers.arxiv_2306_14656.hasSum_backDiscreteI_genFunc_neg_re_counterexample`, and `Papers.arxiv_2306_14656.hasSum_backDiscreteJ_genFunc_neg_re_counterexample`.

### 6. Parameter and Order Constants in Wave Fundamental-Solution Asymptotics (Corollaries 5.4 and 5.5)

- **Source location**: `main.tex`, Corollary 5.4 (lines 1280–1288) and Corollary 5.5 (lines 1295–1306).
- **Discrepancy**: Substituting parameter $2c$ and order $2|n|$ into Theorem 1.2 gives leading amplitude
  $$\frac{\sqrt{2}}{\sqrt{\pi t (2c)}} (1 + (2c)^2)^{\pm t/2 + 1/4} = \frac{1}{\sqrt{\pi t c}} (1 + 4c^2)^{\pm t/2 + 1/4}$$
  and phase shift $-\frac{\pi}{4} - |n|\pi$, whereas lines 1283–1286 and 1301–1305 display $\frac{2}{\sqrt{\pi t c}}(1 + c^2/4)^{\pm t/2 + 1/4}$ and $+\frac{|n| - 1}{4}\pi$.
- **Formalized statement & Lean witnesses**: Proved with the exact constants in `Papers.arxiv_2306_14656.tendsto_fwdWaveFundSol_atTop_time` and `Papers.arxiv_2306_14656.tendsto_backWaveFundSol_atTop_time`. Direct refutations of the literal Corollary 5.4 and 5.5 asymptotic limits on `(discreteJ 0 2 t).re` and `waveFundSol1 1 0 t` for all angles $\vartheta \in \mathbb{R}$ are proved in `Papers.arxiv_2306_14656.tendsto_fwdWaveFundSol_literal_counterexample` and `Papers.arxiv_2306_14656.tendsto_backWaveFundSol_literal_counterexample`.

## Source & Attribution

- **Title**: *Discrete Bessel functions and discrete wave equation*
- **Author(s)**: Amar Bašić, Lejla Smajlović, Zenan Šabanac
- **Copyright**: Copyright © 2023 Amar Bašić, Lejla Smajlović, Zenan Šabanac (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14656v1 (`arXiv:2306.14656v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every definition, lemma, proposition, theorem, and corollary from Sections 1–5 of `main.tex` (`arXiv:2306.14656`) is formalized inside `namespace Papers.arxiv_2306_14656`.
- Statement discrepancies identified during formalization (time domain $t \ge 1$ in (5.1), phase sign $-n\pi/2$ in (1.11)–(1.12), the $t = 0$ pole $(1 - z)^{-1}$ and constant term $+1$ at $n = 0$ in Theorem 1.3 and Section 4.3, exact convergence disks for non-real $c \in \mathbb{C} \setminus \{0\}$, principal-branch half-plane conditions, and amplitude/phase constants in Corollaries 5.4–5.5) are documented alongside compiling formal counterexamples in [Formalization Notes](#formalization-notes).

## Module Overview

| Module | Paper Section(s) | Main Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_14656/` | All | Public entry point re-exporting all formalization submodules. |
| `Papers/arxiv_2306_14656/QuadraticHypergeom.lean` | §1.1, §2.1 | Principal-branch analytic continuation `quadraticHypergeom` and `hypergeomHalfShift` of ${}_2F_1(a, a + 1/2; c; z)$ to $\mathbb{C} \setminus [1, \infty)$ via Gauss's quadratic transformation. |
| `Papers/arxiv_2306_14656/Defs.lean` | §1.1–§1.2, §2.3, §5 | Forward and backward difference operators (`fwdDiffOp`, `backDiffOp`), discrete Bessel functions (`discreteJ`, `discreteI`, `backDiscreteJ`, `backDiscreteI`), discrete Laplace transforms (`laplaceForward`, `laplaceBackward`), and wave equation predicates (`IsFwdWaveSol`, `IsBackWaveSol`). |
| `Papers/arxiv_2306_14656/Properties.lean` | §2.1, §3, §4.1 | Gauss contiguous relations (Lemma 2.1), reflection and imaginary-parameter identities, finite polynomial sums (Proposition 3.1), backward difference recurrences (Lemma 3.2), and backward discrete Bessel difference equations (Theorem 1.1). |
| `Papers/arxiv_2306_14656/IntegralRepr.lean` | §4.2 | Trigonometric integral representations of $J_n^c(t)$, $\overline{J}_n^c(t)$ (including complex strip $|\mathrm{Im}(c)| < 1$), and $\overline{I}_n^c(t)$ for $n, t \in \mathbb{N}_0$. |
| `Papers/arxiv_2306_14656/LargeTimeJ.lean` | §1.1, §4.2 | Large-time ($t \to \infty$) oscillatory asymptotic formula for $J_n^c(t)$ (Theorem 1.2, (1.11)). |
| `Papers/arxiv_2306_14656/LargeTimeBackJ.lean` | §1.1, §4.2 | Large-time ($t \to \infty$) oscillatory asymptotic formula for $\overline{J}_n^c(t)$ (Theorem 1.2, (1.12)) via Cauchy contour deformation and steepest descent. |
| `Papers/arxiv_2306_14656/Asymptotics.lean` | §1.1, §3, §4.2 | Large-order ($n \to \infty$, fixed $t \ge 1$) asymptotics (Proposition 3.3, Corollary 3.4) and large-time ($t \to \infty$) Laplace asymptotic for $\overline{I}_n^c(t)$ (Theorem 1.2, (1.13)). |
| `Papers/arxiv_2306_14656/DoubleBinomial.lean` | §4.3 | Double-binomial series identities, principal-branch square-root lemmas, slit-plane geometry, and Cauchy power-series continuation. |
| `Papers/arxiv_2306_14656/GeneratingFunctions.lean` | §4.3 | Generating functions $g_n^c, f_n^c, \overline{g}_n^c, \overline{f}_n^c$ on their exact maximal convergence disks and principal-branch domains. |
| `Papers/arxiv_2306_14656/LaplaceTransform.lean` | §1.1, §2.3, §4.3 | Unilateral forward and backward discrete Laplace transforms (Theorem 1.3, (1.14)–(1.15)) and formal counterexamples for $n = 0$ poles, non-real $c$ convergence radii, and branch cuts. |
| `Papers/arxiv_2306_14656/WaveEquation.lean` | §1.2, §5 | First and second fundamental solutions (Theorem 5.1, Proposition 5.2), general Cauchy problem with uniqueness among spatially bounded solutions (Theorem 5.3), large-time wave asymptotics (Corollaries 5.4 and 5.5), and formal counterexamples. |
