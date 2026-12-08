# Constrained Global Optimization by Smoothing (`arXiv:2308.08422`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Vladimir Norkin, Alois Pichler, and Anton Kozyriev, *Constrained Global Optimization by Smoothing* (`arXiv:2308.08422`), verified completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external `megatheorem` axioms.

## Formalization Notes

The following discrepancies in Vladimir Norkin, Alois Pichler, and Anton Kozyriev, *Constrained Global Optimization by Smoothing* (`arXiv:2308.08422`, `paper.tex`), were identified during formalization, verified via compiling counterexamples under all standing assumptions, and proved in amended form in `Papers/arxiv_2308_08422/` under standard Lean axioms.

### 1. Gaussian Two-Point Second-Moment Constant (`paper.tex:206`, Equation (14))

- **Source statement**: For an $L$-Lipschitz function $F : \mathbb{R}^n \to \mathbb{R}$, Equation (14) states
  $$\mathbb{E}_{\tilde{y}} \left\| \frac{1}{2h}(F(x + h\tilde{y}) - F(x - h\tilde{y}))\tilde{y} \right\|^2 \le n L^2,$$
  where $\tilde{y} \sim \mathcal{N}(0, I_n)$ (notation $\eta$ in the display immediately above).
- **Note**: For $F(x) = x_1$ ($L = 1$) on $\mathbb{R}^n$, $\frac{1}{2h}(F(x + h\eta) - F(x - h\eta)) = \eta_1$, so the expectation is $\mathbb{E}[\eta_1^2 \|\eta\|^2] = n + 2 > n = n L^2$. (In Nesterov and Spokoiny 2017, Theorem 4 bounds $\mathbb{E}\|F'(x)\|^2 \le 4(n+4)L^2$ with an additional constant factor.)
- **Counterexample (`Counterexamples.lean`)**: `Papers.arxiv_2308_08422.nesterovSpokoiny_secondMoment_counterexample` proves on `EuclideanSpace ℝ (Fin 1)` ($n = 1$, $L = 1$) for $F(x) = x_0$ that the second moment equals $3 > 1 = n L^2$.
- **Amended theorem (`Smoothing.lean`)**: `Papers.arxiv_2308_08422.integral_norm_gaussTwoPointEstimator_sq_le` proves the sharp constant-factor bound $9(n + 2)L^2$ for all $L$-Lipschitz $F$ and $h > 0$.

### 2. Theorem 2 Domain Diameter, Horizon $t \ge 2$, and Exterior Regularity (`paper.tex:212-235`)

- **Source statement**: Theorem 2 assumes that $F$ is convex and $L$-Lipschitz on a convex compact set $X \subseteq \mathbb{R}^n$ satisfying $\|X\| = \sup_{x \in X} \|x\| \le D$, states rates in Parts 2–3 with factor $(2 + \ln t) / (\sqrt{t} - 1)$, and evaluates $F(x_t \pm h_t \tilde{y}_t^k)$ in Equation (16) for $\tilde{y}_t^k \in S_1$.
- **Discrepancies**:
  1. The radius condition $\sup_{x \in X} \|x\| \le D$ only bounds $\|x^* - x_1\| \le 2D$, not $D$. With $X = [-1, 1] \subseteq \mathbb{R}$ ($D = 1$), $F(x) = x$ ($L = 1$), $x_1 = 1$, $x^* = -1$, $K = 1$, $T = 1$, the suboptimality equals $2$, exceeding $(L D / \sqrt{T})\sqrt{2n/K}\sqrt{C + K/n} = \sqrt{2(C+1)}$ for every $0 \le C < 1$ (the text notes experiments suggesting $C \le 1$, e.g. $C = 1/2$).
  2. At $t = 1$, the denominator $\sqrt{t} - 1$ in Parts 2 and 3 vanishes, whereas for $x_1 = 1$, $x^* = -1$ the suboptimality at $t = 1$ is $2 > 0$.
  3. Because $x_t \pm h_t \tilde{y}_t^k$ can leave $X$, convexity and Lipschitz continuity of $F$ are needed on $\mathbb{R}^n$ (or on $X + \overline{B}(0, h)$). Additionally, Part 3's final step in `paper.tex:332` holds as an upper bound rather than equality unless $C \ge 2$ gives equality; with our explicit proved Shamir constant $C = 9$ from `Smoothing.lean`, both $C \ge 2$ and the bound $(9 + K/n) \le 2(11 + K/n)$ hold.
- **Counterexamples (`Counterexamples.lean`)**: `theorem2_radius_counterexample` and `theorem2_horizon_one_counterexample`.
- **Amended theorems (`BallSGD.lean`)**: `ballSGD_constant_step_rate`, `ballSGD_diminishing_step_rate`, and `ballSGD_diminishing_step_smoothing_rate` under `Metric.diam X ≤ D`, `2 ≤ t`, global `LipschitzWith L F` and `ConvexOn ℝ Set.univ F`, and explicit proved Shamir constant `C = 9`.

### 3. Theorem 3 Bias Term $\sqrt{n}$, Diameter Bound, and Second-Moment Constant (`paper.tex:336-360`)

- **Source statement**: Theorem 3 applies the argument of Theorem 2 to Gaussian finite-difference estimates $\tilde{y}_t^k \sim \mathcal{N}(0, I_n)$, claiming variance factor $1 + (n - 1)/K$ (Parts 1–2) and $1 + (n + 3)/K$ (Part 3), alongside $\sup_{x \in X} \|x\| \le D$ and $(2 + \ln t) / (\sqrt{t} - 1)$.
- **Discrepancies**:
  1. Theorem 3 inherits the radius bound $\sup_{x \in X}\|x\| \le D$ (instead of $\mathrm{diam}(X) \le D$), the $t = 1$ singularity in $\sqrt{t} - 1$, and global Lipschitz/convexity requirements.
  2. Its proof relies on Equation (14), whose bound $n L^2$ is false (see Formalization Notes item 1); replacing that bound with our proved $9(n+2)L^2$ yields the repaired variance factor $1 + (9n + 17)/K$ in Parts 1–2 (since $\bar{\eta}_t = \nabla F_h(x_t)$ genuinely satisfies $\|\bar{\eta}_t\|^2 \le L^2$).
  3. Part 3 substitutes the ball-smoothing bias $|F(x) - F_h(x)| \le L h$ (`paper.tex:315, 358`), whereas for standard Gaussian smoothing $F_h(x) = \mathbb{E}_{\eta \sim \mathcal{N}(0, I_n)}[F(x + h\eta)]$ the tight bound is $|F_h(x) - F(x)| \le L h \mathbb{E}[\|\eta\|] \le L h \sqrt{n}$. On $\mathbb{R}^4$ with $F(x) = \|x\|$ ($L = 1$) at $x = 0$, $h = 1$, $F_1(0) - F(0) = 3\sqrt{2\pi}/4 \approx 1.880 > 1 = L h$.
- **Counterexamples (`Counterexamples.lean`)**: `gaussianSmoothing_bias_counterexample`, `theorem3_radius_counterexample`, and `theorem3_horizon_one_counterexample`.
- **Amended theorems (`GaussianSGD.lean`)**: `theorem3_constStep_le`, `theorem3_diminishingStep_constSmooth_le`, and `theorem3_diminishingStep_diminishingSmooth_le` under `Metric.diam X ≤ D`, `2 ≤ t`, global `LipschitzWith L F` and `ConvexOn ℝ Set.univ F`, proved variance factor $1 + (9n + 17)/K$ in Parts 1–2, and $1 + (9n + 4\sqrt{n} + 17)/K$ in Part 3.

### 4. Example 1 Penalty Signs and Sum-vs-Max Order (`paper.tex:406-411`)

- **Source statement**: Example 1 seeks to **maximize** $F_3(r, \varphi)$ constructed from $F_1$, $F_2$, and $F_3$ via:
  1. $F_1(r, \varphi) = f(r, \lambda\varphi) + p_1(\sum_i \varphi_i - \pi)$ when $\sum_i \varphi_i > \pi$ ($p_1 = 1$);
  2. $F_2(r, \varphi) = F_1(r, \varphi) + p_2 \max\{0, \sum_{i < j} (\sqrt{r_{\mathrm{diag}}} - 1)\}$ ($p_2 = 1$);
  3. $F_3(r, \varphi) = F_2(\hat{r}, \hat{\varphi}) + p_3(\|r - \hat{r}\| + \|\varphi - \hat{\varphi}\|)$ ($p_3 = 10$).
- **Note**: For a maximization problem, adding positive penalty terms $+ p_1$, $+ p_2$, $+ p_3$ rewards constraint violations; in particular, increasing $\|r - \hat{r}\|$ sends $F_3(r, \varphi) \to +\infty$, so $\max F_3$ has no finite upper bound. Moreover, taking $\max\{0, \sum_{i<j}(\sqrt{r_{\mathrm{diag}}}-1)\}$ rather than $\sum_{i<j} \max\{0, \sqrt{r_{\mathrm{diag}}}-1\}$ lets negative terms cancel positive diagonal violations.
- **Counterexamples (`PolygonExample.lean`)**: `forall_lt_polygonPenaltyF3` and `not_bddAbove_polygonPenaltyF3` prove on $n = 3$ that literal `polygonPenaltyF3 3` is unbounded above.
- **Amended formulation (`PolygonExample.lean`)**: `polygonPenaltyF3Repaired` subtracts all three penalty terms with per-pair $\max(0, \sqrt{r_{\mathrm{diag}}} - 1)$, agreeing with `polygonArea` on feasible polygons (`polygonPenaltyF3Repaired_eq_of_isFeasible`), being nondecreasing under projection onto $[0, 1]^n \times [0, 2\pi/n]^n$ (`polygonPenaltyF3Repaired_le_proj`), and being globally bounded above (`bddAbove_polygonPenaltyF3Repaired`).

## Source & Attribution

- **Title**: *Constrained Global Optimization by Smoothing*
- **Author(s)**: Vladimir Norkin, Alois Pichler, Anton Kozyriev
- **Copyright**: Copyright © 2023 Vladimir Norkin, Alois Pichler, Anton Kozyriev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08422 (`arXiv:2308.08422v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formal mathematical definition, lemma, proposition, theorem, and example in `paper.tex` is formalized in `namespace Papers.arxiv_2308_08422` under **standard Lean axioms**:

- **Section 2 (`Penalty.lean`)**: Exact penalty reductions `penaltyF1`, `penaltyF2`, and ray-projection `penaltyF3`, proving Lemma 1 (`isMinOn_univ_penaltyF1_iff`, `isLocalMin_penaltyF1_iff`, `isMinOn_univ_penaltyF2_iff`, `isLocalMin_penaltyF2_iff`, `sInf_range_penaltyF1_eq`, `sInf_range_penaltyF2_eq`), the continuity/lower-semicontinuity remark (`continuous_infDist`, `continuous_metricProj`, `continuous_penaltyF2`, `lowerSemicontinuous_penaltyF2`), Lemma 2 (`lipschitzWith_penaltyF2_add`, `lipschitzWith_penaltyF2`), and Lemma 3 (`lemma3_globalMin`, `lemma3_localMin_to_constrained`, `lemma3_constrained_localMin_to_F3`, `lemma3_localMin_iff`, `sInf_range_penaltyF3_eq`).
- **Section 3 (`Smoothing.lean`, `EpiConvergence.lean`)**: Steklov–Schwartz smoothing (`steklovSmooth`), `C^1` regularity (`contDiff_steklovSmooth`), and Clarke subdifferential integral gradient representation via Rademacher's theorem (`hasGradientAt_steklovSmooth`, `gradient_steklovSmooth`); ball smoothing closed-ball bridge (`ballSmoothedFun_eq_closedBall`), spherical gradient formulas (`gradient_ballSmoothedFun_eq_surface`, `gradient_ballSmoothedFun_eq_onePoint_sub`, `gradient_ballSmoothedFun_eq_twoPoint`), and Shamir's inequality with explicit constant `C = 9` (`shamir_inequality`); Definition 1 (`StronglyLowerSemicontinuousAt`, `StronglyLowerSemicontinuous`), Definition 2 (`EpiConverges`, `epiConverges_iff_tendstoGamma`), Theorem 1 (`epiConverges_steklovSmooth`, `epiConverges_ballSmoothedFun`, `epiConverges_gaussSmoothedFun`), and convergence of global infima and minimizers (`EpiConverges.tendsto_iInf`, `EpiConverges.isMinOn_of_tendsto`); Gaussian smoothing (`gaussSmoothedFun`), `C^1` regularity, kernel/expectation gradient formulas (`gradient_gaussSmoothedFun_eq_kernel`, `gradient_gaussSmoothedFun_eq_onePoint`, `gradient_gaussSmoothedFun_eq_neg`, `gradient_gaussSmoothedFun_eq_twoPoint`), `L h √n` bias (`abs_gaussSmoothedFun_sub_le`), and the repaired Nesterov–Spokoiny second-moment bound `9 (n + 2) L²` (`integral_norm_gaussTwoPointEstimator_sq_le`).
- **Section 4 (`StochasticRates.lean`, `BallSGD.lean`, `GaussianSGD.lean`)**: Infinite i.i.d. trajectory conditioning (`integral_prefix_step_iidSeqMeasure`), projected SGD convergence infrastructure (`projSGDIterate_telescope_le_of_unbiased`), Theorem 2 repaired convergence rates (`ballSGD_constant_step_rate`, `ballSGD_diminishing_step_rate`, `ballSGD_diminishing_step_smoothing_rate`), and Theorem 3 repaired convergence rates (`theorem3_constStep_le`, `theorem3_diminishingStep_constSmooth_le`, `theorem3_diminishingStep_diminishingSmooth_le`).
- **Sections 5–6 (`PolygonExample.lean`)**: Largest Small Polygon exact values (`polygonOptimalValue_three` `= √3/4`, `polygonOptimalValue_four` `= 1/2`), isodiametric upper bound (`polygonArea_le_pi_div_four`), asymptotic limit (`tendsto_polygonOptimalValue` `→ π/4`), literal penalty formulation (`polygonPenaltyF1`–`polygonPenaltyF3`, `not_bddAbove_polygonPenaltyF3`), and sign-repaired penalty (`polygonPenaltyF3Repaired`).
- **Non-theorem prose/tables**: Heuristic discussion (Section 5), the algorithmic outline (Section 6 items 1–3), and the empirical numerical experiment table (Table 1) are outside mathematical theorem statements.
- **Discrepancy repairs**: Source statement discrepancies in Equation (14), Theorem 2, Theorem 3, and Example 1 are documented in `## Formalization Notes`, disproved on canonical Euclidean spaces in `Counterexamples.lean` and `PolygonExample.lean`, and proved in sharp amended form.

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2308_08422/` | Root export importing all modules of `Papers.arxiv_2308_08422` |
| `Papers/arxiv_2308_08422/Penalty.lean` | Section 2 exact penalty reductions (`F₁`, `F₂`, `F₃`, Lemmas 1–3, Remark) |
| `Papers/arxiv_2308_08422/Smoothing.lean` | Section 3 Steklov–Schwartz, ball, and Gaussian smoothing and gradient bounds |
| `Papers/arxiv_2308_08422/EpiConvergence.lean` | Definitions 1–2, Theorem 1 epi-convergence, and coercive minimizer convergence |
| `Papers/arxiv_2308_08422/StochasticRates.lean` | Infinite product conditioning, projected SGD telescoping, and harmonic sum bounds |
| `Papers/arxiv_2308_08422/BallSGD.lean` | Theorem 2 batch ball-smoothed SGD convergence rates (repaired) |
| `Papers/arxiv_2308_08422/GaussianSGD.lean` | Theorem 3 batch Gaussian-smoothed SGD convergence rates (repaired) |
| `Papers/arxiv_2308_08422/PolygonExample.lean` | Example 1 Largest Small Polygon (`f₃*`, `f₄*`, `lim fₙ* = π/4`) and penalty analysis |
| `Papers/arxiv_2308_08422/Counterexamples.lean` | Compiling counterexamples for `## Formalization Notes` items 1–3 |
| `## Formalization Notes` | Formalization notes and verified repairs for source statement discrepancies |

## Build and Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_08422
lake exe axioms --module Papers.arxiv_2308_08422
```
