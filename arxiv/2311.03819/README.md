# Formalization of `arXiv:2311.03819`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Pasquale Cascarano, Alessandro Benfenati, Ulugbek S. Kamilov, and
Xiaojian Xu, *"Constrained Regularization by Denoising with Automatic Parameter Selection"*
(`arXiv:2311.03819`).

* **Umbrella module**: `Papers.arxiv_2311_03819` ([`Papers/arxiv_2311_03819/`](Papers/arxiv_2311_03819/))
* **Lean namespace**: `ConstrainedRED`
* **Axiom basis**: standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)

## Formalization Notes

**Paper**: Pasquale Cascarano, Alessandro Benfenati, Ulugbek S. Kamilov, and Xiaojian Xu,
*"Constrained Regularization by Denoising with Automatic Parameter Selection"* (`arXiv:2311.03819`,
2023-11-07; `SOURCE_LICENSE.txt` records `CC BY 4.0`,
`arxiv_metadata.json` is absent in the staged source, and no explicit `vN` version tag appears in the
compiled LaTeX files).

Each entry below documents a mathematical statement discrepancy in the compiled TeX source alongside
its compiling Lean counterexample on genuine Euclidean carriers satisfying the paper's standing
assumptions and the corresponding repaired Lean formulation.

---

### 1. Statement Discrepancy: Missing Nonexpansiveness Hypothesis for RED Convexity

1. **Source location**:
   `introduction.tex`, line 23 (`arXiv:2311.03819`).
2. **Note**:
   The text states: *"When the denoiser is differentiable, locally homogeneous, and has a symmetric
   Jacobian [citations], $\rho_{\mathrm{RED}}$ is convex and its gradient can be efficiently
   computed as $\nabla \rho_{\mathrm{RED}}(\mathbf{x}) = \mathbf{x} - f(\mathbf{x})$."*
   While differentiability, local homogeneity (`IsLocallyHomogeneousAt`), and symmetry of the
   Fréchet derivative `Df` imply the Euler identity `Df x = f x` and the gradient formula
   $\nabla \rho_{\mathrm{RED}}(\mathbf{x}) = \mathbf{x} - f(\mathbf{x})$ (`hasGradientAt_redFunctional`),
   they do not imply convexity of $\rho_{\mathrm{RED}}$: convexity additionally requires monotonicity
   of $\mathrm{id} - f$ (for example, nonexpansiveness `LipschitzWith 1 f`, matching Reehorst and
   Schniter [cited in `introduction.tex`, line 23]).
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_03819/RedFormulation.lean`):
   `ConstrainedRED.errata_redFunctional_not_convex_of_two_smul` shows that on
   `EuclideanSpace ℝ (Fin n)` with `[Nonempty (Fin n)]`, the linear denoiser `f x = 2 • x` is
   `ContDiff ℝ ⊤`, globally homogeneous, and has symmetric Fréchet derivative `2 • id` everywhere,
   yet `redFunctional f x = -(1 / 2) * ‖x‖ ^ 2` fails `ConvexOn ℝ Set.univ`.
4. **Amended formulation** (`Papers/arxiv_2311_03819/RedFormulation.lean`):
   `ConstrainedRED.convexOn_redFunctional_of_lipschitzWith_one` and
   `ConstrainedRED.convexOn_redUnconstrainedObj_of_lipschitzWith_one` prove convexity on `Set.univ`
   under the additional nonexpansiveness assumption `LipschitzWith 1 f`.

---

### 2. Statement Discrepancy: Missing Injectivity and Feasibility Hypotheses in Weierstrass Existence

1. **Source location**:
   `method.tex`, line 10 (`\label{eq:constrained}`, `arXiv:2311.03819`).
2. **Note**:
   Line 10 writes: *"Since $\rho_{\mathrm{RED}}(\cdot)$ is continuous and the constraint set is also
   bounded, the problem (4) has at least one solution by the Weierstrass theorem."* For a general
   linear operator $\mathbf{A} \in \mathbb{R}^{n \times n}$, the constraint set
   $\{\mathbf{x} \in \mathbb{R}^n \mid \lVert \mathbf{A}\mathbf{x} - \mathbf{b}\rVert_2^2 \le \delta\}$
   is unbounded whenever $\ker \mathbf{A} \neq \{0\}$, and is empty when $\delta < 0$ (or when
   $\mathbf{b}$ lies at squared distance strictly greater than $\delta$ from $\mathrm{ran}\,\mathbf{A}$).
3. **Compiling Lean counterexamples** (`Papers/arxiv_2311_03819/RedFormulation.lean`):
   * `ConstrainedRED.exists_not_isBounded_credFeasibleSet_singular_fin2` constructs
     `A = diag(1, 0)` and `b = 0` on `EuclideanSpace ℝ (Fin 2)` whose feasible set
     `credFeasibleSet A 0 δ` is unbounded for every `δ ≥ 0`.
   * `ConstrainedRED.exists_not_exists_isCredMin_singular_fin2` pairs `A = diag(1, 0)` and
     `b = 0` with the continuous `1`-Lipschitz denoiser `f x = x + e₁`, showing that
     `credFeasibleSet A 0 δ` admits no constrained RED minimizer for any `δ ≥ 0`.
4. **Amended formulation** (`Papers/arxiv_2311_03819/RedFormulation.lean`):
   `ConstrainedRED.isBounded_credFeasibleSet_of_injective`,
   `ConstrainedRED.isCompact_credFeasibleSet_of_injective`,
   `ConstrainedRED.nonempty_credFeasibleSet_of_injective`, and
   `ConstrainedRED.exists_isCredMin_of_continuous_of_injective` prove boundedness, compactness,
   nonemptiness, and Weierstrass minimizer existence under `Function.Injective (Matrix.toEuclideanLin A)`,
   `Continuous f`, and `0 ≤ δ`.

---

### 3. Statement Discrepancy: Dual Quadratic Subtraction Weights in Eq. (6)

1. **Source location**:
   `method.tex`, lines 16–22 (`\label{eq:augmented_Lagrangian_constrained}`,
   `arXiv:2311.03819`).
2. **Note**:
   The displayed Augmented Lagrangian reads
   $$L(\mathbf{x}, \mathbf{r}, \mathbf{t}; \boldsymbol{\lambda}_{\mathbf{t}}, \boldsymbol{\lambda}_{\mathbf{r}}) = \rho_{\mathrm{RED}}(\mathbf{t}) + i_{B_{\delta}}(\mathbf{r}) + \frac{\beta_{\mathbf{r}}}{2}\left\lVert \mathbf{A}\mathbf{x} - \mathbf{b} - \mathbf{r} + \frac{\boldsymbol{\lambda}_{\mathbf{r}}}{\beta_{\mathbf{r}}} \right\rVert_2^2 + \frac{\beta_{\mathbf{t}}}{2}\left\lVert \mathbf{x} - \mathbf{t} + \frac{\boldsymbol{\lambda}_{\mathbf{t}}}{\beta_{\mathbf{t}}} \right\rVert_2^2 - \frac{1}{2}\lVert \boldsymbol{\lambda}_{\mathbf{r}} \rVert_2^2 - \frac{1}{2}\lVert \boldsymbol{\lambda}_{\mathbf{t}} \rVert_2^2.$$
   Expanding the squares gives cross terms $\langle \boldsymbol{\lambda}_{\mathbf{r}}, \mathbf{A}\mathbf{x} - \mathbf{b} - \mathbf{r}\rangle + \langle \boldsymbol{\lambda}_{\mathbf{t}}, \mathbf{x} - \mathbf{t}\rangle$
   plus $+\frac{1}{2\beta_{\mathbf{r}}}\lVert \boldsymbol{\lambda}_{\mathbf{r}}\rVert_2^2 + \frac{1}{2\beta_{\mathbf{t}}}\lVert \boldsymbol{\lambda}_{\mathbf{t}}\rVert_2^2$.
   To cancel these quadratic dual terms and recover the standard primal-dual Augmented Lagrangian
   `credPrimalDualAugLag`, the subtracted terms must carry the penalty denominators:
   $-\frac{1}{2\beta_{\mathbf{r}}}\lVert \boldsymbol{\lambda}_{\mathbf{r}}\rVert_2^2 - \frac{1}{2\beta_{\mathbf{t}}}\lVert \boldsymbol{\lambda}_{\mathbf{t}}\rVert_2^2$.
   For fixed multipliers $(\boldsymbol{\lambda}_{\mathbf{t}}, \boldsymbol{\lambda}_{\mathbf{r}})$
   with $\beta_{\mathbf{r}}, \beta_{\mathbf{t}} > 0$, primal minimizers coincide (`isMin_credAugLag_iff_credPrimalDual`),
   because `credAugLag` differs from `credPrimalDualAugLag` only by a dual-only quadratic offset
   (`credAugLag_eq_credPrimalDualAugLag_add`). However, dual maximization in
   $(\boldsymbol{\lambda}_{\mathbf{t}}, \boldsymbol{\lambda}_{\mathbf{r}})$ changes whenever
   $\beta_{\mathbf{r}} \neq 1$ or $\beta_{\mathbf{t}} \neq 1$.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2311_03819/AugmentedLagrangian.lean`):
   * `ConstrainedRED.errata_credAugLag_unbounded_dual_of_beta_lt_one`: for any `0 < β_r < 1` on
     `EuclideanSpace ℝ (Fin n)` with `[Nonempty (Fin n)]`, `λ_r ↦ credAugLag ... λ_r` is unbounded
     above at every feasible point `r ∈ discrepancyBall δ`.
   * `ConstrainedRED.errata_credAugLag_not_saddle_at_kkt_fin2`: for `A = I`, `b = 2 • e₀`, `δ = 1`,
     `β_r = 2`, `β_t = 1`, and `f x = (1 / 2) • x` on `Fin 2`, `(e₀, -e₀, e₀; (1/2)•e₀, -(1/2)•e₀)`
     is a KKT saddle point of `credPrimalDualAugLag` (`IsCredAugLagSaddlePoint`), yet fails dual
     maximization in `credAugLag` because `λ_r = 0` yields a strictly greater value.
4. **Amended formulation** (`Papers/arxiv_2311_03819/AugmentedLagrangian.lean`, `AdmmConvergence.lean`):
   Saddle-point duality (`IsCredAugLagSaddlePoint`, `isCredAugLagSaddlePoint_iff_kkt`,
   `isCredSplitMin_of_isCredAugLagSaddlePoint`, `isCredMin_of_isCredAugLagSaddlePoint`) and Slater
   existence (`exists_isCredAugLagSaddlePoint_of_slater`) are formulated on `credPrimalDualAugLag`.

---

### 4. Statement Discrepancy: Dual-Update Signs in Algorithm 1 (and Notation / Convergence Notes)

1. **Source location**:
   `method.tex`, Lines 7–8 (lines 48 and 52) of Algorithm 1, with formalization notes on Line 1 (line 30) and the Remark (line 57)
   (`arXiv:2311.03819`).
2. **Note**:
   Consistent with Eq. (6) ($\mathbf{A}\mathbf{x} - \mathbf{b} - \mathbf{r} + \boldsymbol{\lambda}_{\mathbf{r}}/\beta_{\mathbf{r}}$
   and $\mathbf{x} - \mathbf{t} + \boldsymbol{\lambda}_{\mathbf{t}}/\beta_{\mathbf{t}}$) and the
   primal subproblems in Lines 3–6, ADMM dual ascent updates the multipliers by adding the positive
   penalized residuals:
   $$\boldsymbol{\lambda}_{\mathbf{r}}^{k+1} \leftarrow \boldsymbol{\lambda}_{\mathbf{r}}^{k} + \beta_{\mathbf{r}}(\mathbf{A}\mathbf{x}^{k+1} - \mathbf{b} - \mathbf{r}^{k+1}), \qquad \boldsymbol{\lambda}_{\mathbf{t}}^{k+1} \leftarrow \boldsymbol{\lambda}_{\mathbf{t}}^{k} + \beta_{\mathbf{t}}(\mathbf{x}^{k+1} - \mathbf{t}^{k+1}).$$
   Printed Lines 7–8 instead add the negated residuals
   $\mathbf{r}^{k+1} - \mathbf{A}\mathbf{x}^{k+1} + \mathbf{b}$ and $-\mathbf{x}^{k+1} + \mathbf{t}^{k+1}$,
   which correspond to dual descent (`credPrintedDualUpdateR_eq_sub`, `credPrintedDualUpdateT_eq_sub`).
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_03819/AdmmAlgorithm.lean`):
   `ConstrainedRED.errata_credPrintedStep_diverges_fin2` takes `A = I`, `b = 2 • e₀`, `δ = 1`,
   `β_r = β_t = 1`, and `f = 0` on `EuclideanSpace ℝ (Fin 2)` (where `f` is `ContDiff ℝ ⊤`,
   homogeneous, `0`-Lipschitz, has symmetric derivative, strongly convex `ρ_RED`, and where the
   one-step `t`-update coincides with exact minimization `credExactUpdateT`), together with exact
   KKT saddle point `(e₀, -e₀, e₀; e₀, -e₀)`. Starting from the exact Line 1 initialization
   `credInit A b 0 0`, the printed operator `credPrintedStep` diverges with `(x^k) 0 → +∞` and
   converges to no point.
4. **Amended formulation and formalization notes** (`AdmmAlgorithm.lean`, `AdmmConvergence.lean`):
   * `ConstrainedRED.credDualUpdateR`, `ConstrainedRED.credDualUpdateT`, and `ConstrainedRED.credExactStep`
     use the dual-ascent residual signs, giving exact equivalence between fixed points of
     `credExactStep` and KKT saddle points (`credExactStep_eq_self_iff_isCredAugLagSaddlePoint`) and
     full-sequence convergence (`exists_tendsto_credExactStep_of_isCredAugLagSaddlePoint`,
     `exists_tendsto_credExactStep_of_injective_of_slater`).
   * **Formalization note (`method.tex`, line 30)**: Line 1 of Algorithm 1 prints
     $\mathbf{r}^0 = \mathbf{b} - \mathbf{A}\mathbf{x}^0$ (opposite sign to Eq. (5) at general
     $\mathbf{x}^0$, matching at $\mathbf{x}^0 = 0$) and prints $\beta_{\mathbf{u}}$ in place of
     $\beta_{\mathbf{t}}$.
   * **Formalization note (`method.tex`, lines 40, 44, 57)**: Exact minimization of the
     `t`-subproblem ("zeroing the derivative") corresponds to the unique fixed point `credExactUpdateT`
     (`isMin_credAugLag_t_iff_fixedPt`, `contractingWith_credFixedPointMap`, requiring `K < 1 + β_t`
     and convex `redFunctional f` with RED gradient), while full-sequence convergence of `credExactStep`
     additionally uses constant positive penalties `0 < β_r, β_t`, feasibility `0 ≤ δ`, and existence
     of a KKT saddle point (guaranteed by Slater's condition `∃ x₀, ‖A x₀ - b‖ ^ 2 < δ`, whose
     necessity is exhibited in `exists_not_isCredAugLagSaddlePoint_slater_failure_fin2`).

---

### 5. Statement Discrepancy: Unsquared Discrepancy Threshold vs. Residual Noise Estimator

1. **Source location**:
   `method.tex`, lines 6 and 8 vs. `num_res.tex`,
   lines 16, 23, 24, and 31 (`arXiv:2311.03819`).
2. **Note**:
   Section 2 (`method.tex`, lines 6 and 8; repeated in `num_res.tex`, line 24) writes the constraint as
   $\lVert \mathbf{A}\mathbf{x} - \mathbf{b} \rVert_2^2 \le \delta$ with $\delta := \tau \sqrt{n}\, \sigma_{\boldsymbol{\eta}}$
   ($\tau \in [0, 1]$), whereas Section 3 (`num_res.tex`, lines 16, 23, 31) defines the unbiased noise
   estimator $\sigma_{\mathbf{x}} := \lVert \mathbf{A}\mathbf{x} - \mathbf{b}\rVert_2 / \sqrt{n - 1}$
   and reports that $\sigma_{\mathbf{x}^\ast}$ approximates $\sigma_{\boldsymbol{\eta}}$ at $\tau = 1$
   on Set5 ($\sigma_{\boldsymbol{\eta}} = 25$). Under the unsquared bound
   $\lVert \mathbf{A}\mathbf{x} - \mathbf{b}\rVert_2^2 \le \tau \sqrt{n}\, \sigma_{\boldsymbol{\eta}}$,
   dividing by $n - 1$ forces $\sigma_{\mathbf{x}} = O(n^{-1/4}\sqrt{\sigma_{\boldsymbol{\eta}}})$,
   which cannot approximate $\sigma_{\boldsymbol{\eta}}$ at typical image sizes. The dimensionally
   consistent Morozov discrepancy threshold is the squared threshold $\delta = (\tau \sqrt{n}\, \sigma_{\boldsymbol{\eta}})^2 = \tau^2 n \sigma_{\boldsymbol{\eta}}^2$
   (or equivalently $\lVert \mathbf{A}\mathbf{x} - \mathbf{b}\rVert_2 \le \tau \sqrt{n}\, \sigma_{\boldsymbol{\eta}}$).
3. **Compiling Lean counterexamples** (`Papers/arxiv_2311_03819/ImageMetrics.lean`):
   * `ConstrainedRED.errata_noiseStdEstimator_lt_one_of_set5`: for Set5 scale ($n = 65536$,
     $\tau = 1$, $\sigma_{\boldsymbol{\eta}} = 25$), every vector satisfying
     `‖A x - b‖ ^ 2 ≤ 1 * √65536 * 25` satisfies `noiseStdEstimator A b x < 1` and differs from `25`
     by strictly more than `24`.
   * `ConstrainedRED.errata_noiseStdEstimator_set5_witness`: exhibits a concrete matrix and residual
     on `Fin 65536` attaining equality `‖A x - b‖ ^ 2 = 1 * √65536 * 25` with `noiseStdEstimator < 1`.
4. **Amended formulation** (`Papers/arxiv_2311_03819/ImageMetrics.lean`, `RedFormulation.lean`):
   Under the squared threshold `credSqThreshold n τ σ_η = (τ * √n * σ_η) ^ 2`,
   `ConstrainedRED.noiseStdEstimator_eq_of_sq_norm_eq_sqThreshold` and
   `ConstrainedRED.noiseStdEstimator_eq_of_norm_eq_sqrt_sqThreshold` prove
   `noiseStdEstimator A b x = √(n / (n - 1)) * σ_η` when `2 ≤ n` and `‖A x - b‖ ^ 2 = n * σ_η ^ 2`,
   with `ConstrainedRED.tendsto_noiseStdEstimator_factor_one` proving `√(n / (n - 1)) → 1` as `n → ∞`.

## Source & Attribution

* **Title**: Constrained Regularization by Denoising with Automatic Parameter Selection
* **Authors / Creators**: Pasquale Cascarano, Alessandro Benfenati, Ulugbek S. Kamilov, and Xiaojian Xu
* **Source**: [`arXiv:2311.03819v2`](https://arxiv.org/abs/2311.03819) (2023-11-07; `SOURCE_LICENSE.txt` records `CC BY 4.0`; `arxiv_metadata.json` is absent in the staged source, and no explicit `vN` version tag appears in the compiled LaTeX files)
* **Retained Copyright Notice**: Copyright © 2023 Pasquale Cascarano, Alessandro Benfenati, Ulugbek S. Kamilov, and Xiaojian Xu, retained under CC BY 4.0
* **Source License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
* **Disclaimer of Warranties**: The original work is provided as-is without warranties of any kind (see Section 5 of the [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
* **Adaptation / Modification Notice**: These Lean 4 modules, and `README.md` constitute an AI-generated Lean 4 formalization adapted from the source preprint. Mathematical definitions, theorem statements, and proofs have been translated into Lean 4 (formalization code licensed under Apache-2.0), with explicit repaired hypotheses and compiling counterexamples documented in `## Formalization Notes`.
* **Non-Endorsement Notice**: Adaptation and formalization do not imply endorsement by the original authors or any affiliated institution.

## Scope

This formalization covers all mathematical definitions, optimization formulations, subproblem
derivations, periodic 2D FFT diagonalization, scaled-dual equivalences, Slater saddle-point duality,
full-sequence ADMM convergence, evaluation metrics, and hyperparameter parameterizations across the
compiled LaTeX source (`{main,introduction,method,num_res,conclusions}.tex`):

* Linear inverse problem formulation, AWGN data fidelity, RED functional and gradient theorem,
  repaired RED convexity, demicontractive fixed-point convexity (`RED-PRO`), CRED formulation,
  Weierstrass existence, and variable splitting.
* Closed-form quadratic `x`-subproblem, 2D-BCCB unitary FFT inversion, Banach contraction and exact
  fixed-point minimization for the `t`-subproblem, closed-ball Euclidean projection for the
  `r`-subproblem, corrected dual-ascent updates (`credExactStep`), and scaled-dual conjugacy
  (`credScaledStep`).
* Slater-qualified KKT saddle-point existence via Fenchel–Rockafellar duality, Lyapunov descent,
  summability of squared primal and step residuals, and full-sequence convergence to a constrained
  RED minimizer (`exists_tendsto_credExactStep_of_injective_of_slater`).
* Noise standard deviation estimator $\sigma_{\mathbf{x}}$, discrepancy threshold scaling analysis,
  relative error `RE`, `PSNR`, `SSIM`, geometric penalty continuation schedules, and stopping rules.

**Omitted empirical content**: Benchmark evaluations on the Set5 and Set24 image datasets using
learned DnCNN CNN denoisers ($\mathbf{D}_1$, $\mathbf{D}_2$) and Immerkaer noise estimation
(Figures 1–3 and the empirical measurement tables in Tables 1–3 of `num_res.tex`) are empirical
experiments and are not formalized.

## Module Overview

| Module | Lines | Source Coverage |
|:--- | ---: |:--- |
| [`RedFormulation.lean`](Papers/arxiv_2311_03819/RedFormulation.lean) | 995 | `introduction.tex` (`\label{inverse-problem}`, lines 4–27) and `method.tex` (`\label{eq:constrained}`, lines 1–15): problem formulation, RED gradient & repaired convexity, RED-PRO demicontractivity, Weierstrass existence, splitting equivalence, `Fin 2` witnesses. |
| [`ImageMetrics.lean`](Papers/arxiv_2311_03819/ImageMetrics.lean) | 794 | `num_res.tex` (lines 6–113) and `method.tex` (lines 6, 8): residual noise estimator $\sigma_{\mathbf{x}}$, squared vs. linear discrepancy scaling, `RE`, `PSNR`, `SSIM`, geometric penalty schedule, relative-difference stopping test, and hyperparameter grids. |
| [`AugmentedLagrangian.lean`](Papers/arxiv_2311_03819/AugmentedLagrangian.lean) | 1298 | `method.tex` (`\label{eq:augmented_Lagrangian_constrained}`, `\label{al:redpen}` Lines 3–6, Remark, lines 15–46, 56–58): printed vs. primal-dual Augmented Lagrangian, KKT saddle points, exact `x`/`t`/`r` subproblem minimizers, ball projection, and `Fin 2` witnesses. |
| [`AdmmAlgorithm.lean`](Papers/arxiv_2311_03819/AdmmAlgorithm.lean) | 1181 | `method.tex` (`\label{al:redpen}`, lines 23–58) and `num_res.tex` (line 9): `credInit`, printed vs. corrected ADMM steps, fixed-point / saddle-point equivalence, scaled-dual conjugacy, penalty rescaling, 2D-BCCB unitary FFT diagonalization, and printed dual-sign divergence witness. |
| [`AdmmConvergence.lean`](Papers/arxiv_2311_03819/AdmmConvergence.lean) | 1223 | `method.tex` (Remark, line 57): Slater saddle-point existence & necessity witness, Lyapunov energy `credLyapunov`, Fejér monotonicity, summable squared residuals, full-sequence ADMM convergence, and joint `Fin 2` convergence witness. |

## Library Reuse

The formalization uses canonical types and results from `Mathlib`, `TauCeti`, and `PaperLib`:

* `EuclideanSpace ℝ (Fin n)`, `Matrix`, `Matrix.PosDef`, `ContractingWith`, `ConvexOn`,
  `HasGradientAt`, `Metric.closedBall` (`Mathlib`), together with `Matrix.toEuclideanLin` and
  `Matrix.toEuclideanCLM` from `TauCeti.Analysis.Matrix.EuclideanLin`.
* `PaperLib.Analysis.FixedPoint.KrasnoselskiiAveraging` (`IsDemicontractiveOn`,
  `fixedPointsOn_krasnoselskiiAvg`) for RED-PRO fixed-point convexity.
* `PaperLib.Analysis.Optimization.ConvexGradient` (`convexOn_iff_inner_sub_nonneg_of_hasGradientAt`,
  `convexOn_iff_tangent_le_of_hasGradientAt`) for first-order convexity and tangent characterizations.
* `PaperLib.Optimization.VariationalAnalysis.InfimalConvolution` (`VariationalAnalysis.charIndicator`)
  for characteristic indicator functions.
* `PaperLib.Optimization.GameTheory.VariationalInequality` (`GameTheory.hilbertProjection`) for
  Hilbert closed-convex projection.
* `PaperLib.Analysis.Optimization.AdmmSplitting` (`Optimization.exists_isAugLagSaddlePoint_of_bounded_nhds`,
  alongside `TauCeti.mem_subdifferential_iff`) for Slater-qualified Fenchel–Rockafellar saddle-point existence.
* `PaperLib.Analysis.Fourier.CircularConvolution2D` (`Matrix.IsBCCB2D`,
  `Matrix.unitaryDFT2DFlat`) for 2D periodic FFT diagonalization of `credXMatrix`.
* `PaperLib.NumericalAnalysis.Approximation.RelativeL2Error` (`NumericalAnalysis.l2GridNorm`,
  `NumericalAnalysis.rootMeanSquareError`, `NumericalAnalysis.relativeL2Error`) and
  `PaperLib.Statistics.{Clustering.Standardization,Nonparametric.HigherMoments}`
  (`ProbabilityTheory.{sampleMean,sampleVariance,sampleCovariance}`, transitively re-exported via
  `RelativeL2Error`) for `noiseStdEstimator`, `relError`, `psnr`, and `ssim`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib
lake exe axioms --module 'Papers.arxiv_2311_03819'
```
