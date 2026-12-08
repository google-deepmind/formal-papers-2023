# Optimal approximation of spherical squares by tensor product quadratic Bézier patches

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record compiled-source statement, boundary-condition, and typographical observations identified in Aleš Vavpetič and Emil Žagar, *"Optimal approximation of spherical squares by tensor product quadratic Bézier patches"* (`arXiv:2303.04434v1`, `tensor_sphere.tex`), together with their formal resolutions.

### 1. Section 3, Theorem 3.9 (`tensor_sphere.tex:655`) — Omitted Parameter Hypotheses

- **Compiled source statement**: Theorem 3.9 states unconditionally:
  > The maximum and the minimum of $f(\cdot,\cdot,\alpha,\beta)$ are on the set $\angle$.
- **Note**: As stated without restrictions on $(\alpha, \beta) \in (0, \infty)^2$, the claim does not hold in general. The proof in lines 578–653 operates along the center-matching curve $\beta = \beta_0(\alpha) = 2(1 + 2\alpha)\sqrt{1 - a^2} - (1 + 4\alpha)\sqrt{1 - 2a^2}$ and within the parameter bracket $\alpha \in [\alpha_l, \alpha_r]$, where $\alpha_l = \frac{1 - a^4/5}{2(1 - a^2)}$ and $\alpha_r = \frac{1 + a^4/5}{2(1 - a^2)}$.
- **Counterexample (`Papers.arxiv_2303_04434.counterexample_extrema_of_f` in `Papers/arxiv_2303_04434/GlobalExtrema.lean`)**: Taking the admissible spherical square parameter $a = \frac{7}{10} \in (0, \frac{\sqrt{2}}{2}]$, $\alpha = \frac{4}{5} > 0$, and $\beta = 5 > 0$, at the interior point $(u, v) = (-\frac{9}{10}, 0) \in [-1, 1]^2$ we have
  $$f\!\left(-\frac{9}{10}, 0, \frac{4}{5}, 5\right) < -\frac{15}{100} < -\frac{14}{100} \le f(u', v', \frac{4}{5}, 5) \quad \text{for all } (u', v') \in \angle.$$
- **Formalized statement (`Papers.arxiv_2303_04434.extrema_of_f_on_bracket` in `Papers/arxiv_2303_04434/GlobalExtrema.lean`)**: For every $0 < a \le \frac{\sqrt{2}}{2}$, every $\alpha \in [\alpha_l, \alpha_r]$, and $\beta = \beta_0(\alpha)$, both $\min_{(u, v) \in [-1, 1]^2} f(u, v, \alpha, \beta)$ and $\max_{(u, v) \in [-1, 1]^2} f(u, v, \alpha, \beta)$ are attained on $\angle$ (which suffices for global minimax optimality since $(\alpha^*, \beta^*)$ satisfies $\beta^* = \beta_0(\alpha^*)$ and $\alpha^* \in (\alpha_l, \alpha_r)$).

### 2. Section 3, Lemma 3.1 (`tensor_sphere.tex:222–239`) — Boundary Point $(a, u) = (\sqrt{2}/2, 0)$ in Monotonicity of $f_d$

- **Compiled source statement**: Lemma 3.1 states:
  > For every $u \in [0, 1)$ and $\alpha, \beta > 0$ functions $f_s(u, \cdot)$, $f_d(u, \cdot, \beta)$, and $f_d(u, \alpha, \cdot)$ are strictly increasing.
- **Note**: Under the admissibility range $0 < a \le \frac{\sqrt{2}}{2}$ from Section 2, at the boundary point $(a, u) = \left(\frac{\sqrt{2}}{2}, 0\right)$ we have $1 - 2a^2 = 0$, so
  $$f_d(0, \alpha, \beta) = \left(\frac{\sqrt{1 - 2a^2}(1 + 4\alpha) + \beta}{4}\right)^2 - 1 = \left(\frac{\beta}{4}\right)^2 - 1$$
  and $\frac{\partial f_d}{\partial \alpha}(0, \alpha, \beta) = 0$. Consequently, at $a = \frac{\sqrt{2}}{2}$ and $u = 0$, the function $\alpha \mapsto f_d(0, \alpha, \beta)$ is constant in $\alpha$ rather than strictly increasing (for instance, for $a = \frac{\sqrt{2}}{2}$, $u = 0$, $\beta = 1$, and any $0 < \alpha_1 < \alpha_2$, $f_d(0, \alpha_1, 1) = f_d(0, \alpha_2, 1) = -\frac{15}{16}$). Whenever either $a < \frac{\sqrt{2}}{2}$ or $u \in (0, 1)$, we have $\frac{\partial f_d}{\partial \alpha}(u, \alpha, \beta) > 0$, so strict monotonicity in $\alpha$ holds.
- **Formalized statements (`Papers/arxiv_2303_04434/AngleMonotonicity.lean`)**: The formalization splits the $\alpha$-monotonicity claim for $f_d$ into two sharp lemmas while keeping the side and $\beta$-monotonicity claims unconditional on $[0, 1)$:
  - `Papers.arxiv_2303_04434.strictMonoOn_diagonalError_alpha` proves strict monotonicity of $\alpha \mapsto f_d(u, \alpha, \beta)$ on $(0, \infty)$ for all $u \in [0, 1)$ under the strict upper bound $a < \frac{\sqrt{2}}{2}$;
  - `Papers.arxiv_2303_04434.strictMonoOn_diagonalError_alpha_of_mem_Ioo` proves strict monotonicity of $\alpha \mapsto f_d(u, \alpha, \beta)$ on $(0, \infty)$ for all admissible $0 < a \le \frac{\sqrt{2}}{2}$ (including $a = \frac{\sqrt{2}}{2}$) on the open interval $u \in (0, 1)$;
  - `Papers.arxiv_2303_04434.strictMonoOn_sideError_alpha` and `Papers.arxiv_2303_04434.strictMonoOn_diagonalError_beta` hold on $u \in [0, 1)$ for all admissible $0 < a \le \frac{\sqrt{2}}{2}$.

### 3. Section 2, Eq. (1) (`tensor_sphere.tex:148`) — Extraneous Summation Symbol in Bernstein Basis Definition

- **Compiled source statement**: Line 148 prints
  $$B_i^2(u) = \sum_{i=0}^2 \binom{2}{i}\left(\frac{1+u}{2}\right)^i\left(\frac{1-u}{2}\right)^{2-i}, \quad i = 0, 1, 2.$$
- **Note**: The leading $\sum_{i=0}^2$ is a typographical duplication from Eq. (1) on line 144.
- **Formalized statement (`Papers.arxiv_2303_04434.bernsteinQuad` in `Papers/arxiv_2303_04434/Defs.lean`)**: Defined as $B_i^2(u) = \binom{2}{i}\left(\frac{1+u}{2}\right)^i\left(\frac{1-u}{2}\right)^{2-i}$ for $i \in \{0, 1, 2\}$, bridged to Mathlib's `bernstein 2` on $[0, 1]$ via `bernsteinQuad_eq_bernstein`.

### 4. Section 3, Proof of Lemma 3.6 (`tensor_sphere.tex:519`) — Factor of 2 in Intermediate Polynomial $n$

- **Compiled source statement**: In the decomposition $\frac{df_d}{d\alpha}(0, \alpha, \beta_0(\alpha)) - \frac{df_d}{d\alpha}(u, \alpha, \beta_0(\alpha)) = 2u^2\left(k(\alpha - \frac{1}{2}) + n\right)$, line 519 prints
  $$n = 2\left(\sqrt{1 - 2a^2} - \sqrt{1 - a^2}\right)^2\left(2 - 5u^2 + 5u^4 - \frac{3u^6}{2}\right) + \sqrt{1 - 2a^2}\sqrt{1 - a^2}u^2 + a^2\left(u^2 - u^4 + \frac{u^6}{2}\right).$$
- **Note**: The leading factor of $2$ on the first term is a typographical slip; the algebraic identity holds with leading coefficient $1$ on $\left(\sqrt{1 - 2a^2} - \sqrt{1 - a^2}\right)^2\left(2 - 5u^2 + 5u^4 - \frac{3u^6}{2}\right)$, which remains nonnegative for all $u \in [-1, 1]$.
- **Formalized statement (`Papers.arxiv_2303_04434.speedincreasing` in `Papers/arxiv_2303_04434/AngleMinimax.lean`)**: Proved with the corrected polynomial identity (`poly_id_lemma36`); the theorem statement of Lemma 3.6 holds unchanged.

### 5. Section 4 (`tensor_sphere.tex:697`) — Evaluation Point in Edge $G^1$ Symmetry Condition

- **Compiled source statement**: Line 694 considers the tangent plane along the shared edge $\mathbf{p}(1, v)$ for $v \in [0, 1]$, and line 697 writes that $\frac{\partial \mathbf{p}}{\partial u}(-1, v) \times \frac{\partial \mathbf{p}}{\partial v}(-1, v)$ must be perpendicular to $\mathbf{p}(1, -1) \times \mathbf{p}(1, 1)$.
- **Note**: The partial derivatives in line 697 are evaluated at $(1, v)$ rather than $(-1, v)$ (evaluating at $(-1, v)$ would instead give $\beta_G = -7\sqrt{3}/6 < 0$).
- **Formalized statement (`Papers.arxiv_2303_04434.optimalG1Beta_unique` in `Papers/arxiv_2303_04434/G1AndRectangle.lean`)**: Formalized with $\frac{\partial \mathbf{p}}{\partial u}(1, v) \times \frac{\partial \mathbf{p}}{\partial v}(1, v)$, uniquely determining $\beta_G = \frac{7\sqrt{3}}{6}$.

### 6. Section 5 (`tensor_sphere.tex:761–762, 770–773`) — Notation $f$ for $f_r$

- **Compiled source statement**: In lines 761–762 and 770–773, the rectangular simplified radial error $f_r(u, v, \alpha_1, \alpha_2, \beta)$ is written as $f(u, v, \alpha_1, \alpha_2, \beta)$.
- **Formalized statement (`IsRectBoundaryMinThreshold` and `IsRectBoundaryMinCandidate` in `Papers/arxiv_2303_04434/G1AndRectangle.lean`)**: Formalized consistently using `rectSimplifiedRadialError` ($f_r$).

## Source & Attribution

- **Title**: *Optimal approximation of spherical squares by tensor product quadratic Bézier patches*
- **Author(s)**: Aleš Vavpetič, Emil Žagar
- **Copyright**: Copyright © 2023 Aleš Vavpetič, Emil Žagar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04434 (`arXiv:2303.04434v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2303_04434/` and `Papers/arxiv_2303_04434/*.lean`) and companion documentation (`Papers/arxiv_2303_04434/README.md`) are an AI-generated mathematical formalization adapted from `arXiv:2303.04434v1` by translating and formalizing its mathematical definitions, analytical derivations, and theorem statements in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Mathematical Scope

This directory contains a Lean 4 formalization of `arXiv:2303.04434v1` proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms or unproved conjecture assumptions.

The paper characterizes the minimax optimal approximation of a spherical square $\mathcal{R} \subset \mathcal{S} \subset \mathbb{R}^3$ (projected half-side length $0 < a \le \sqrt{2}/2$) by a symmetric tensor-product quadratic Bézier patch $\mathbf{p}(u, v, \alpha, \beta)$ on $[-1, 1]^2$ with respect to the simplified radial error $f = \|\mathbf{p}\|_2^2 - 1$ and the true radial error $g = \|\mathbf{p}\|_2 - 1 = \sqrt{f + 1} - 1$. In particular, it refutes Eisele's (1994) claim that the side error $f_s$ equioscillates at the optimum, proves that the diagonal error $f_d$ equioscillates along the center-matching curve $\beta = \beta_0(\alpha)$ inside the bracket $\alpha \in (\alpha_l, \alpha_r)$, proves that all global extrema of $f(\cdot, \cdot, \alpha, \beta_0(\alpha))$ for $\alpha \in [\alpha_l, \alpha_r]$ lie on the angle set $\angle = \{(u, v) \in [-1, 1]^2 \mid u = v \text{ or } v = -1\}$, establishes uniqueness and global one-sidedness of the $G^1$ six-patch cubic spline approximant ($\alpha_G = 3/4$, $\beta_G = 7\sqrt{3}/6$, center error $(5\sqrt{3} - 8)/8$), and sets up the boundary-minimum system for spherical rectangles. Floating-point Newton–Raphson runs, numerical convergence tables (Table 1), and visualization plots (Figures 1–5) are numerical illustrations; all analytical definitions, lemmas, corollaries, theorems, and algebraic systems across Sections 2–6 are formalized.

## Section-to-Module Mapping

| Paper Section | Lean Module | Mathematical Content |
|:--- |:--- |:--- |
| Section 2: Preliminaries | `Papers/arxiv_2303_04434/Defs.lean` | Unit sphere `unitSphere`, admissibility `0 < a ≤ √2 / 2` (`IsAdmissibleSquareParam`), quadratic Bernstein polynomials `bernsteinQuad` on `[-1, 1]` bridged to Mathlib's `bernstein 2`, symmetric `3 × 3` control net `sphericalSquareControlPoint` (Eq. (3)), Bézier patch `bezierSquarePatch` (Eq. (1)) and corner interpolation, simplified radial error `simplifiedRadialError` (Eq. (2)), radial error `radialError`, dihedral symmetries, angle set `angleSet`, side and diagonal errors `sideError` and `diagonalError`, center-matching curve `equalCenterBeta` ($\beta_0(\alpha)$), and minimax optimality predicates `IsOptimalAnglePair` and `IsOptimalPatchPair`. |
| Section 3: Monotonicity, Domination & Side Equioscillation | `Papers/arxiv_2303_04434/AngleMonotonicity.lean` | Partial derivatives and strict monotonicity of $f_s$ and $f_d$ in $\alpha$ and $\beta$ (Lemma 3.1); strict domination $f_d(u, \alpha, \beta) < f_s(u, \alpha)$ on $(0, 1)$ (Lemma 3.2); boundary evaluations (Eq. (4)); existence and uniqueness of `equioscillationAlpha` ($\alpha_e$); strict suboptimality of $f_s$-equioscillation (Corollary 3.3). |
| Section 3: Minimax Reduction & Center-Matching | `Papers/arxiv_2303_04434/AngleMinimax.lean` | Reduction of minimax optimization on $\angle$ to equioscillating $f_d$ (Lemma 3.4); nonpositivity when $f_s(0, \alpha) = f_d(0, \alpha, \beta) = 0$ (Lemma 3.5); maximal $\alpha$-derivative at $u = 0$ along $\beta = \beta_0(\alpha)$ (Lemma 3.6); maximum at $u = 0$ when $f_s(0, \alpha) = f_d(0, \alpha, \beta) \ge 0$ (Corollary 3.7); domination of off-curve diagonal error by center-matched diagonal error (Lemma 3.8). |
| Section 3: Parameter Bracket & Angle Existence | `Papers/arxiv_2303_04434/AngleBracket.lean` | Bracket endpoints `alphaLeft` ($\alpha_l = \frac{1 - a^4/5}{2(1 - a^2)}$) and `alphaRight` ($\alpha_r = \frac{1 + a^4/5}{2(1 - a^2)}$), polynomial positivity certificates for equioscillation defect sign change across $(\alpha_l, \alpha_r)$, uniqueness, and existence of the optimal angle pair (`optimal_angle_bracket_classification`, `exists_optimal_angle_pair`, `optimal_angle_pair_mem_bracket`). |
| Section 3: Symmetric Reparameterization | `Papers/arxiv_2303_04434/SymmReparam.lean` | Bijective elementary symmetric map $(u, v) \mapsto (u^2 + v^2, u^2 v^2)$ from `openTriangleDomain` onto `symmImageDomain` (`bijOn_symmElemMap`), reduced polynomial $h(e_1, e_2, \alpha)$ (`symmReducedError`), unique stationary point `(symmCriticalX, symmCriticalY)`, proof that $y > 1$ on $[\alpha_l, \alpha_r]$ (`one_lt_symmCriticalY_of_mem_Icc`), and absence of interior local extrema (`no_isLocalExtrOn_openTriangleDomain`). |
| Section 3: Global Extrema & Counterexample | `Papers/arxiv_2303_04434/GlobalExtrema.lean` | Theorem 3.9 on $[\alpha_l, \alpha_r]$ along $\beta = \beta_0(\alpha)$ (`extrema_of_f_on_bracket`), equality of minimax errors on $\angle$ and $[-1, 1]^2$ (`patchMaxSimplifiedError_eq_angleMaxSimplifiedError_of_bracket`), global minimax optimality (`isOptimalPatchPair_of_isOptimalAnglePair_bracket`, `exists_optimal_patch_pair`), and compiling counterexample `counterexample_extrema_of_f` to the unqualified statement of Theorem 3.9. |
| Sections 2 & 3: Radial Error Transfer & Algorithm | `Papers/arxiv_2303_04434/RadialTransfer.lean` | True radial error extrema on $\angle$ (`extrema_of_radialError_on_bracket`), two-sided minimax transfer bounds between $f$ and $g = \sqrt{f + 1} - 1$ (`radialError_optimal_of_simplified_optimal`), and global optimality of the equioscillation system (`equioscillationSystem_characterization`). |
| Sections 4–6: $G^1$ Spline & Spherical Rectangles | `Papers/arxiv_2303_04434/G1AndRectangle.lean` | Six-patch parameter $a = \sqrt{3}/3$ (`sixPatchParam`), partial derivatives and corner normal cross product (`cornerCrossProduct_sixPatch`), uniqueness of $\alpha_G = 3/4$ (`optimalG1Alpha_unique`) and $\beta_G = 7\sqrt{3}/6$ (`optimalG1Beta_unique`), center radial error $(5\sqrt{3} - 8)/8 > 1/13$ (`g1CenterRadialError`, `g1CenterRadialError_gt`), global one-sidedness $f \ge 0$ and $g \ge 0$ (`g1OneSided`), and spherical rectangle control net `sphericalRectControlPoint` (Eq. (5)), patch `bezierRectPatch`, partial derivatives, boundary-minimum system (System (6)), and Figure 3 admissibility (`isAdmissibleRectParam_fig3`). |

## Verification

To build and verify the formalization from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2303_04434
```
