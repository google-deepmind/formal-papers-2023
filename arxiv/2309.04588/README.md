# Distributed Optimization via Gradient Descent with Event-Triggered Zooming over Quantized Communication (`arXiv:2309.04588v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All items below refer to `arXiv:2309.04588v1`. Every discrepancy is accompanied by a compiling counterexample theorem in `Papers.arxiv_2309_04588` (`ErrataAndWitnesses.lean`) proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with the sharp repaired and full-range theorems in `Convergence.lean`.

### 1. Assumption 2: Global Cost Constants `F` vs. Normalized Average Cost (Section IV)

- **Literal statement**: After introducing $L_i$-smoothness (Eq. (3)) and $\mu_i$-strong convexity (Eq. (4)) for each local cost $f_i$, Assumption 2 states that the global cost function $F(x) = \sum_{i=1}^n f_i(x)$ (Eq. (2a)) has Lipschitz-smoothness and strong-convexity constants $L = \max_i L_i$ and $\mu = \min_i \mu_i$.
- **Note**: For $n \ge 2$, the sum $F = \sum_{i=1}^n f_i$ scales both constants by $n$ in general (specifically, $n \mu$ for strong convexity and $n L$ for gradient Lipschitz continuity), whereas the normalized empirical average $\bar{f}(x) = \frac{1}{n} \sum_{i=1}^n f_i(x)$ has constants $(\mu, L)$.
- **Counterexample (`Papers.arxiv_2309_04588.erratum_assumption2_global_lipschitz`)**: On `Digraph.directedThreeCycle` ($n = 3$) with $f_i(x) = \frac{1}{2}\lVert x \rVert^2$ ($L_i = \mu_i = 1$), `globalSmoothConst L = 1`, yet `globalCost f` fails `HasLipschitzGrad 1` (its sharp smoothness constant is $3$, matching `globalCost_hasLipschitzGrad`, while `avgCost f` satisfies `HasLipschitzGrad 1` by `avgCost_hasLipschitzGrad`).
- **Formalization**: Formalize `avgCost_strongConvexOn` and `avgCost_hasLipschitzGrad` with constants $(\mu, L)$, and `globalCost_strongConvexOn` and `globalCost_hasLipschitzGrad` with constants $(n\mu, nL)$.

### 2. Theorem 1: Missing `n` Scaling in the Step-Size Interval (Eqs. (7)–(8b))

- **Literal statement**: Theorem 1 assumes $\alpha \in \bigl(\frac{n(\mu+L)}{4\mu L}, \frac{2n}{\mu+L}\bigr)$ while Algorithm 1 (Iteration Step 1) updates $x_i^{[k+1/2]} = x_i^{[k]} - \alpha \nabla f_i(x_i^{[k]})$ without dividing $\alpha$ by $n$ (unlike the $\frac{\alpha}{n}$ scaling that matches $\bar{f}$).
- **Note**: Because the consensus step computes the average $\frac{1}{n}\sum_{i=1}^n x_i^{[k+1/2]} = x^{[k]} - \alpha \nabla \bar{f}(x^{[k]})$ on a consensus iterate and $\bar{f}$ has constants $(\mu, L)$, step sizes $\alpha \ge \frac{2}{\mu + L}$ inside $\bigl(\frac{n(\mu+L)}{4\mu L}, \frac{2n}{\mu+L}\bigr)$ can diverge.
- **Counterexample (`Papers.arxiv_2309_04588.erratum_theorem1_factor_n_divergence`)**: On `Digraph.directedThreeCycle` ($n = 3$, $p = 1$) with $f_i(x) = \frac{1}{2}(x - 10000)^2$ ($\mu = L = 1$), $\alpha = 21/10 \in (3/2, 3)$, $\delta = 1/2$, $\Delta_0 = 1$, and consensus nonnegative rational initialization $x_i^{[0]} = 11000$, we have $\vartheta = 81/100 \in (0, 1)$, yet $\lvert \hat{x}^{[1]} - x^* \rvert = 1100$ and $\lvert \hat{x}^{[2]} - x^* \rvert = 1210$, violating Eq. (7) at both $k = 0$ and $k = 1$ (for both $\hat{\alpha} = \alpha$ and $\hat{\alpha} = \alpha / n$).
- **Repairs**: `theorem1_repaired_run` uses the rescaled step-size interval `IsRepairedValidStepSize` ($\alpha \in \bigl(\frac{\mu+L}{4\mu L}, \frac{2}{\mu+L}\bigr)$) and `repairedTheta`; `theorem1_normalized_step_exact_theta` retains the literal `IsValidStepSize` and `theta` when each node uses normalized step size $\alpha / n$.

### 3. Theorem 1: Step `k = 0` under Non-Consensus Initial Estimates (Eq. (7))

- **Literal statement**: Eq. (7) is stated for every iteration step $k$, while Problem P1 (Eq. (2c)) and Algorithm 1 do not assume initial consensus $x_i^{[0]} = x_j^{[0]}$.
- **Note**: For $k \ge 1$, Algorithm 2 (FiTQuAC) enforces consensus $x_i^{[k]} = x_j^{[k]}$, so $\frac{1}{n}\sum_i x_i^{[k+1/2]} = \hat{x}^{[k]} - \alpha \nabla \bar{f}(\hat{x}^{[k]})$. At $k = 0$ with heterogeneous costs and non-consensus $x^{[0]}$, local gradients are evaluated at distinct $x_i^{[0]}$ rather than $\hat{x}^{[0]}$, adding a deviation term proportional to `nodeMeanDev x₀`.
- **Counterexample (`Papers.arxiv_2309_04588.erratum_theorem1_step_zero_nonconsensus`)**: On `Digraph.directedThreeCycle` with $f_i(x) = \frac{c_i}{2}(x - 1400)^2$, $c = [1, 1, 3]$, $x^{[0]} = [2100, 2100, 0]$ ($\hat{x}^{[0]} = x^* = 1400$), and repaired valid step size $\alpha = 3/7$, $\delta = 1/10$, $\Delta_0 = 1$, one iteration yields $x^{[1]} = 1800$, violating both $8\Delta_0^2$ and `quantErrorBound` at $k = 0$.
- **Repairs**: `theorem1_repaired_run` and `theorem1_full_range_run` hold for all $k \ge 1$ (and for $k = 0$ under initial consensus), while `theorem1_step_zero_nonconsensus` proves an exact step-`0` bound for arbitrary non-consensus $x$ via `nodeMeanDev x`.

### 4. Eq. (8b): Missing Dimension Factor `p` and Undefined $\hat{\alpha}$

- **Literal statement**: Eq. (8b) in Theorem 1 writes $\mathcal{O}(\Delta^2) = (8 + 32 n^2 \hat{\alpha}^2 L^2 + \frac{32 n^2 \hat{\alpha} L^2}{\delta})\Delta^2$, using a constant $8 \Delta^2$ independent of the ambient dimension $p$ ($\mathbb{R}^p$, Section III) and referencing an undefined symbol $\hat{\alpha}$.
- **Note**: In $\mathbb{R}^p$, coordinatewise floor/rounding error in FiTQuAC has squared Euclidean norm bounded by $4 p \Delta^2$ (not $4 \Delta^2$), giving leading quantization term $8 p \Delta^2$ via $\lVert u + v \rVert^2 \le 2\lVert u \rVert^2 + 2\lVert v \rVert^2$. Thus `8 Δ²` fails when $p > 1$.
- **Counterexample (`Papers.arxiv_2309_04588.erratum_theorem1_missing_dimension_p`)**: On `Digraph.directedThreeCycle` in $\mathbb{R}^{1000}$ ($p = 1000$) with $f_i(x) = \frac{1}{2}\lVert x - x^* \rVert^2$, $x^* = (\frac{99}{100}, \dots, \frac{99}{100})$, optimal rational consensus start $x_i^{[0]} = x^*$, $\alpha = 3/4$, $\delta = 1/2$, $\Delta_0 = 1$, one iteration gives $x^{[1]} = 0$ with $\lVert \hat{x}^{[1]} - x^* \rVert^2 = 980.1$, exceeding both $8\Delta_0^2$ and literal `quantErrorBound` (for $\hat{\alpha} = \alpha$ and $\hat{\alpha} = \alpha / 3$).
- **Repairs**: `quantErrorBoundDim` scales the leading term to $8 p \Delta^2$; `theorem1_repaired_scalar` recovers the exact literal `8 * Δ²` floor when $p = 1$; `theorem1_repaired_consensus_step` and `theorem1_normalized_step_exact_theta` prove both the sharp `8 * p * Δ²` bound and `quantErrorBoundDim`. (Also note the unreferenced $\hat{\alpha}$ in Eq. (8b) corresponds to $\alpha / n$ in the normalized convention and is dominated by $8 p \Delta^2$ in `theorem1_repaired_consensus_step` and `theorem1_normalized_step_exact_theta`.)

### 5. Empty Step-Size Interval for `L / μ ≥ 3 + 2√2` and Section V `α = 0.12` (Theorem 1 & Section V)

- **Literal statement**: Theorem 1 restricts $\alpha$ to $\bigl(\frac{n(\mu+L)}{4\mu L}, \frac{2n}{\mu+L}\bigr)$, and Section V runs numerical simulations with $\beta_i \in \{1, \dots, 5\}$ ($\mu \le L$) and $\alpha = 0.12$.
- **Note**: As proved in `alphaInterval_nonempty_iff`, the open interval $\bigl(\frac{n(\mu+L)}{4\mu L}, \frac{2n}{\mu+L}\bigr)$ (and its amended version $\bigl(\frac{\mu+L}{4\mu L}, \frac{2}{\mu+L}\bigr)$) is nonempty if and only if $L^2 - 6\mu L + \mu^2 < 0$, i.e., $L/\mu < 3 + 2\sqrt{2} \approx 5.828$. Moreover, even when $\mu = 1, L = 5$, $\alpha = 0.12$ lies below $\frac{\mu+L}{4\mu L} = 0.3$ (and below $\frac{n(\mu+L)}{4\mu L} = 6$).
- **Counterexample (`Papers.arxiv_2309_04588.erratum_empty_alpha_interval_high_cond`) and Section V Witnesses (`secV_quadratic_witness`, `secV_twentyNode_parameter_witness`)**: Proves that both `IsValidStepSize` and `IsRepairedValidStepSize` are empty whenever $L^2 - 6\mu L + \mu^2 \ge 0$ (and explicitly for $\mu = [1, 1, 6]$ on `Digraph.directedThreeCycle`), and verifies that Section V's $\alpha = 0.12$ violates `IsValidStepSize` and `IsRepairedValidStepSize` while satisfying $0 < \alpha < \frac{2}{\mu + L}$.
- **Repair / Generalization**: Choosing optimal Young balancing yields `theorem1_full_range_step`, `theorem1_full_range_run`, and `theorem1_full_range_phase_unroll`, proving geometric neighborhood convergence with rate `fullRangeRate μ L α = 1 - α μ L / (μ + L) ∈ (0, 1)` for every $\alpha \in (0, \frac{2}{\mu + L})$ without any condition-number restriction.

### 6. Remark 2 (`ε_s = 0` Exact Convergence) vs. Non-Strict `≤ ε_s` in Algorithm 1, Step 3c

- **Literal statement**: Remark 2 states that setting $\varepsilon_s = 0$ causes Algorithm 1 to refine $\Delta$ infinitely often and converge to the exact optimum $x^*$, whereas Algorithm 1, Step 3c sets $\mathrm{vot}_i = 0$ whenever $\lvert f_i(x_i^{[\gamma_{\beta-1}]}) - f_i(x_i^{[\gamma_\beta]}) \rvert \le \varepsilon_s$.
- **Note**: With a non-strict inequality $\le \varepsilon_s$ and $\varepsilon_s = 0$, if two consecutive convergence points happen to quantize to the exact same grid point $x_i^{[\gamma_{\beta-1}]} = x_i^{[\gamma_\beta]} \neq x^*$, then $\lvert f_i(x') - f_i(x') \rvert = 0 \le 0$ triggers termination (`flag_i = 0`) permanently away from $x^*$.
- **Counterexample (`Papers.arxiv_2309_04588.erratum_remark2_zero_eps_early_termination`)**: On `Digraph.directedThreeCycle` with $f_i(x) = \frac{1}{2}(x - 1)^2$, $\alpha = 1/2$, $\Delta_0 = 10$, $c_r = 2$, $\varepsilon_s = 0$, and $x_i^{[0]} = 3$, Algorithm 1 reaches $x^{[1]} = x^{[2]} = x^{[3]} = 0$, sets `vot_i = 0` and `flag_i = 0` at $k = 2$, and remains terminated at $0$ ($\lVert x - x^* \rVert = 1$) for all $k \ge 3$.
- **Positive formalization**: `zoomedQuantLevel_tendsto_zero` and `remark2_exact_convergence_of_infinite_zooming` formalize exact asymptotic convergence to $x^*$ across active zooming phases whenever Step 3c is bypassed (or replaced by a strict `< ε_s` test) for $\varepsilon_s = 0$ and $c_r \ge 2$.

## Source & Attribution

- **Title**: *Distributed Optimization via Gradient Descent with Event-Triggered Zooming over Quantized Communication*
- **Author(s)**: Apostolos I. Rikos, Wei Jiang, Themistoklis Charalambous, Karl H. Johansson
- **Copyright**: Copyright © 2023 Apostolos I. Rikos, Wei Jiang, Themistoklis Charalambous, Karl H. Johansson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04588 (`arXiv:2309.04588v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Faithful scope and formalization repairs**: Formalizes every mathematical definition, standing assumption, algorithm transition system, theorem, and convergence precision remark from `arXiv:2309.04588v1` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers. Six literal statement discrepancies in Assumption 2, Theorem 1 (Eqs. (7)–(8b)), and Remark 2 are documented in [Formalization Notes](#formalization-notes), proved via explicit counterexamples in `ErrataAndWitnesses.lean`, and paired with sharp repaired and full-range convergence theorems in `Convergence.lean`.
- **Empirical simulations and commentary notes**: Section V (Figures 1–2, normalized plot metric Eq. (9), random 20-node graph draws, and empirical communication bit counts in Section V.B-B), Remark 1 (neighborhood convergence commentary), Remark 3 (commentary on bit savings and future-work quantization basis shifting), and Section VI (Conclusions) contain simulation plots and informal commentary rather than formal theorem claims; `secV_quadratic_witness` and `secV_twentyNode_parameter_witness` verify that Section V's quadratic cost family (`β_i ∈ [1, 5]`) and step-size/network parameters (`α = 0.12`, `n = 20`) satisfy all hypotheses of the full-range convergence theorems.

## Module Map

| File | Role |
|:--- |:--- |
| [`Papers/arxiv_2309_04588/`](Papers/arxiv_2309_04588/) | Top-level barrel module importing the paper formalization |
| [`Defs.lean`](Papers/arxiv_2309_04588/Defs.lean) | Digraph assumptions, FiTQuAC transition weights and asymmetric quantizer, Problem P1, Algorithm 1 (`GraDeZoQuC`) and Algorithm 2 (`FiTQuAC`) state transitions, and Theorem 1 parameter definitions |
| [`Assumptions.lean`](Papers/arxiv_2309_04588/Assumptions.lean) | Consequences of Assumptions 1–3, FiTQuAC consensus and `< 2 √p Δ` accuracy, GraDeZoQuC synchronization invariants and trajectory existence, unique Problem P1 minimizer, and step-size interval algebra |
| [`Convergence.lean`](Papers/arxiv_2309_04588/Convergence.lean) | Amended Theorem 1, normalized step-size variant recovering `theta`, full-range convergence (`α ∈ (0, 2 / (μ + L))`), `k = 0` non-consensus bound, geometric phase unrolling, and Remark 2 (`ε_s = 0`) asymptotic convergence |
| [`ErrataAndWitnesses.lean`](Papers/arxiv_2309_04588/ErrataAndWitnesses.lean) | Explicit counterexamples for all six discrepancies in `## Formalization Notes`, joint-hypothesis non-vacuity check on `Digraph.directedThreeCycle`, and Section V parameter witnesses |
| [Formalization Notes](#formalization-notes) | Statement discrepancies between literal `arXiv:2309.04588v1` text and proved repairs |

## Canonical Shared Foundations Reused

- `PaperLib.Combinatorics.Digraph.MaxMinFlooding`: strongly connected bounded-diameter digraphs (`Digraph.IsStronglyConnectedWithin`), closed out-neighborhoods, synchronous max/min flooding (`maxFloodStep`, `minFloodStep`), and `Digraph.directedThreeCycle`.
- `PaperLib.Optimization.Compression.MidTreadQuantizer`: mid-tread asymmetric quantizer (`Optimization.midTreadQuant`, `midTreadQuantVec`) and Euclidean perturbation bounds.
- `PaperLib.Optimization.FirstOrder.QuantizedConsensus` and `QuantizedConsensusTermination`: FiTQuAC splitting/flooding dynamics (`Optimization.ftqacGraphRun`), consensus termination, and finite-time existence.
- `PaperLib.Optimization.FirstOrder.{Smoothness,StrongSmooth,QuadraticLyapunov,ConvexGradient,DistributedGradient}`: `TauCeti.HasLipschitzGrad`, `StrongConvexOn`, Nesterov gradient-step contraction, finset-average cost properties, unique strong-convexity minimizers, and geometric recurrence unrolling.

## Source Mapping

| Source item (`arXiv:2309.04588v1`) | Formalization |
|:--- |:--- |
| Section II, asymmetric quantizer Eq. (1), max-consensus | `IsNetworkDigraph`, `IsLooplessStronglyConnectedNetwork`, `asymQuantCode`, `exists_isLooplessStronglyConnectedNetwork_of_stronglyConnected` |
| Section III, Problem P1 (Eqs. (2a)–(2e)) | `globalCost`, `avgCost`, `IsRationalNonnegVec`, `IsProblemP1Minimizer`, `existsUnique_problemP1_minimizer`, `graDeZoQuCRun_termination_voting` |
| Section IV, Assumptions 1–3 (Eqs. (3)–(4)) | `IsNetworkDigraph`, `HasSmoothStronglyConvexCosts`, `globalSmoothConst`, `globalConvexConst`, `avgCost_strongConvexOn`, `avgCost_hasLipschitzGrad`, `globalCost_strongConvexOn`, `globalCost_hasLipschitzGrad` |
| Section IV, Algorithm 1 (GraDeZoQuC) | `GraDeZoQuCState`, `graDeZoQuCInit`, `gradHalfStep`, `IsGraDeZoQuCStep`, `IsGraDeZoQuCRun`, `graDeZoQuCRun_invariant`, `exists_graDeZoQuCRun` |
| Section IV, Algorithm 2 (FiTQuAC, Eqs. (5)–(6)) | `fitquacTransitionProb`, `fitquacTransitionProb_nonneg`, `sum_fitquacTransitionProb_eq_one`, `IsFtqacConsensusOutput`, `isFtqacConsensusOutput_consensus_and_accuracy`, `exists_ftqacConsensusOutput` |
| Section IV.A, Theorem 1 (Eqs. (7)–(8b)) | `theta`, `deltaUpperBound`, `IsValidStepSize`, `quantErrorBound`, `repairedTheta`, `IsRepairedValidStepSize`, `quantErrorBoundDim`, `theorem1_repaired_run`, `theorem1_repaired_scalar`, `theorem1_normalized_step_exact_theta`, `theorem1_step_zero_nonconsensus`, `theorem1_full_range_run`, `theorem1_full_range_phase_unroll` |
| Section IV.A, Remark 2 (Convergence Precision, `ε_s = 0`) | `zoomedQuantLevel_tendsto_zero`, `remark2_exact_convergence_of_infinite_zooming`, `erratum_remark2_zero_eps_early_termination` |
| Section V, quadratic family and 20-node parameters | `secV_quadratic_witness`, `secV_twentyNode_parameter_witness` |
