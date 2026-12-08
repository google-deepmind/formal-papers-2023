# Target-based Surrogates for Stochastic Optimization (`arXiv:2302.02607v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Target-based Surrogates for Stochastic Optimization* (`arXiv:2302.02607v2`), proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axiomatized theorems or unproven conjecture hypotheses.

## Formalization Notes

The notes below record compiled mathematical statement discrepancies found in `arXiv:2302.02607v2` (*Target-based Surrogates for Stochastic Optimization* by Jonathan Wilder Lavington, Sharan Vaswani, Reza Babanezhad, Mark Schmidt, and Nicolas Le Roux) during formalization. Each entry cites the exact compiled location in `arXiv:2302.02607v2`, pairs the observation with a Lean-verified counterexample on canonical carriers satisfying the standing assumptions, and identifies the repaired Lean theorem.

Standing domain/positivity conventions left implicit in prose (such as `1 ≤ T`, `0 < β < T` in the exponential step-size schedule so `ln(T / β) > 0`, `0 < α_t` and `c * α_t ≤ 1` as explicitly used in `Appendix/Proofs.tex:398`, and `0 < h_{ii}` / `0 < y_k` where division or logarithms appear) are incorporated into the Lean theorem hypotheses and are not listed below.

---

### 1. Reversed Inequality Sign in Deterministic Descent (`Appendix/Proofs.tex:6`, `lemma:deterministic-algo`)

- **Compiled statement (`arXiv:2302.02607v2`, `Appendix/Proofs.tex:6`)**: States that under `β`-smoothness of $g_t^z$, $\eta \le 1/L$, and $\alpha = 1/\beta$, each iteration of Algorithm 1 guarantees
  $$h(\theta_{t+1}) \ge h(\theta_t)$$
  (`h(\thtt) \geq h(\tht)`).
- **Note**: The paper's own proof (`Appendix/Proofs.tex:22`) establishes descent,
  $$h(\theta_{t+1}) \le h(\theta_t) - \left[\frac{1}{2\beta}\|\nabla g_t^z(\theta_t)\|^2 + \sum_{k=1}^{m-1}\|\nabla g_t^z(\omega_k)\|^2\right] \implies h(\theta_{t+1}) \le h(\theta_t),$$
  so the $\ge$ sign in line 6 is reversed whenever the step decreases the objective strictly.
- **Counterexample (`Deterministic.lean`)**: `Papers.arxiv_2302_02607.lemma_deterministic_algo_printed_sign_counterexample` exhibits `Θ = Z = EuclideanSpace ℝ (Fin 1)`, $\ell(z) = \frac{1}{2}\|z\|^2$, $f = \mathrm{id}$, $L = \eta = \beta = 1$, $m \equiv 1$, and $\theta_0 = e_0$, verifying all smoothness, step-size, chain-rule, and lower-bound hypotheses while yielding $h(\theta_1) = 0 < \frac{1}{2} = h(\theta_0)$.
- **Amended formalization (`Deterministic.lean`)**: `compObjective_innerGDLoop_le` and `compObjective_innerGDLoop_le_sub` prove the descent inequality $h(\theta_{t+1}) \le h(\theta_t)$ (and `exists_lt_norm_grad_compObjective_sq_le` / `min_norm_grad_compObjective_sq_le` prove the `O(1 / T)` stationarity guarantee).

---

### 2. Missing Square Root on Contraction Factors in General Step-Size Bound (`Sections/Stochastic.tex:42-44`, `prop:gd_sc_bnd`)

- **Compiled statement (`arXiv:2302.02607v2`, `Sections/Stochastic.tex:43`)**: Prints the projection-error term of the general step-size convergence bound as
  $$+ 2\epsilon \sum_{t=1}^T \prod_{i=t+1}^T \rho_i,$$
  where $\rho_i = 1 - \mu \eta'_i$.
- **Note**: The proof (`Appendix/Proofs.tex:196`) derives
  $$2\epsilon \sum_{t=1}^T \left(\prod_{i=1}^t \rho_i\right)^{-1/2}\left(\prod_{i=1}^T \rho_i\right)^{1/2} = 2\epsilon \sum_{t=1}^T \prod_{i=t+1}^T \sqrt{\rho_i},$$
  with $\sqrt{\rho_i}$ rather than $\rho_i$ (consistent with the denominator $1 - \sqrt{1 - \frac{1}{2\kappa}}$ in part (a) of `prop:gd_sc_bnd`). When $\rho_i \in (0, 1)$, $\rho_i < \sqrt{\rho_i}$, so the printed right-hand side underestimates the worst-case accumulated projection error.
- **Counterexample (`ConvergenceWitnesses.lean`)**: `Papers.arxiv_2302_02607.sso_general_printed_no_sqrt_counterexample` constructs an explicit trajectory on `EuclideanSpace ℝ (Fin 9)` (`n = 9`, $L = 9$, $\mu = 1$, $\mathcal{Z} = \mathbb{R}^9$, $z_1 = z^* = 0$, $\sigma^2 = 0$, $\epsilon = 1$) with positive step sizes $0 < \eta'_t \le \frac{1}{2L}$ and $\epsilon_t \le 1$ at every step for which $\mathbb{E}\|z_{T+1} - z^*\|$ strictly exceeds $2 \sum_{t=1}^T \prod_{i=t+1}^T (1 - \mu \eta'_i)$.
- **Amended formalization (`Convergence.lean`)**: `sso_general_convergence_bound` proves the bound with `∏ i ∈ Finset.Icc (t + 1) T, Real.sqrt (1 - μ * ηPrime i)`.

---

### 3. Constant `c_2` in `lemma:C-bound` and Exponential Step-Size Bound (`Appendix/Proofs.tex:509-528`, `Sections/Stochastic.tex:50-54`)

- **Compiled statement (`arXiv:2302.02607v2`, `Appendix/Proofs.tex:512, 527` & `Sections/Stochastic.tex:52-54`)**: In `Appendix/Proofs.tex:527` (`lemma:C-bound`), the $T$-term constant sum is rewritten as
  $$\sum_{t=1}^T \exp\left(\frac{2\beta}{\zeta \ln(T/\beta)}\right) = \exp\left(\frac{2\beta \ln(T)}{\zeta \ln(T/\beta)}\right),$$
  replacing $T \exp(X) = \exp(\ln(T) + X)$ by $\exp(X \ln(T))$. Applying `lemma:C-bound` at $\zeta = 4\kappa$ (`Appendix/Proofs.tex:285`) propagates this into $c_2 = \exp\bigl(\frac{\beta \ln(T)}{2\kappa \ln(T/\beta)}\bigr)$ in `prop:gd_sc_bnd`, part (b) (`Sections/Stochastic.tex:52-54`).
- **Note**: For sufficiently large $T$ and $\zeta$ (for instance $T = 4$, $\beta = 1$, $\zeta = 8$), $\exp\bigl(\frac{2\beta \ln(T)}{\zeta \ln(T/\beta)}\bigr) < T \exp\bigl(-\frac{T}{\zeta}\bigr)$ and violates both `lemma:C-bound` and the printed `2 \epsilon c_2` bound of `prop:gd_sc_bnd`(b).
- **Counterexamples**:
  - `Papers.arxiv_2302_02607.lemma_C_bound_printed_counterexample` (`HelperLemmas.lean`) at $T = 4$, $\beta = 1$, $\zeta = 8$ proves all hypotheses (`1 ≤ T`, `0 < β < T`, `0 < ζ`) hold while the printed RHS `exp(1 / 4)` is strictly smaller than the left-hand sum.
  - `Papers.arxiv_2302_02607.sso_exponential_printed_c2_counterexample` (`ConvergenceWitnesses.lean`) on `EuclideanSpace ℝ (Fin 1)` ($n = 1$, $L = \mu = \kappa = 1$, $T = 16$, $\beta = 1$, $z_1 = z^* = 0$, $\sigma^2 = 0$, $\epsilon = 1$) satisfies all assumptions of `prop:gd_sc_bnd`(b) while $\mathbb{E}\|z_{17} - z^*\| > 4 > 2 e^{1/2} = 2\epsilon c_2$.
- **Amended formalization**:
  - `HelperLemmas.lean`: `sum_exp_neg_tail_Icc_le_mul_exp` and `sum_exp_neg_strict_tail_le_mul_exp` establish the corrected $T \exp\bigl(\frac{2\beta}{\zeta \ln(T/\beta)}\bigr)$ bound, while `sum_exp_neg_tail_Icc_le_card` and `sum_exp_neg_strict_tail_le_card` establish the sharper bound $T$ using nonnegativity of $\sum \alpha^i$.
  - `Convergence.lean`: `sso_exponential_stepsize_bound` proves both the corrected factor $T \exp\bigl(\frac{\beta}{2\kappa \ln(T/\beta)}\bigr)$ and the sharper bound $T$ in the `2 * ε` term.

---

### 4. Stochastic Mirror Descent Display Typos (`Appendix/Algorithms.tex:31, 37`)

#### 4(a). Second argument of $D_{\phi_j}$ in `eq:fsmd-2` (`Appendix/Algorithms.tex:31`)

- **Compiled statement (`arXiv:2302.02607v2`, `Appendix/Algorithms.tex:31`)**: From `eq:fsmd-1`, writes `eq:fsmd-2` as
  $$\bar{z}_{t+1} = \argmin_{z \in \mathcal{Z}}\left[\langle \nabla_z \ell_t(z_t), z - z_t\rangle + \frac{1}{\eta_t}\sum_{j=1}^p \mathbb{I}(j = i_t) D_{\phi_j}(z^j, z_{t+1/2}^j)\right].$$
- **Note**: Substituting $\nabla \phi(z_{t+1/2}) = \nabla \phi(z_t) - \eta_t \nabla_z \ell_t(z_t)$ into $D_{\phi_{i_t}}(z^{i_t}, z_{t+1/2}^{i_t})$ already pulls out $\eta_t \langle \nabla_z \ell_t(z_t), z - z_t\rangle$, so the equivalent proximal objective uses $z_t^j$ (not $z_{t+1/2}^j$) as the second argument of $D_{\phi_j}$; keeping $z_{t+1/2}^j$ double-counts the gradient step.
- **Counterexample (`MirrorAndNewton.lean`)**: `Papers.arxiv_2302_02607.fsmd_printed_second_arg_counterexample` takes `EuclideanSpace ℝ (Fin 1)`, $\phi(u) = \frac{1}{2} u^2$, $z_t = 0$, $\ell'_0(0) = -1$, $\eta = 1$, and $\mathcal{Z} = \mathbb{R}^1$: `eq:fsmd-1` has unique minimizer `1`, whereas printed `eq:fsmd-2` has unique minimizer `2 ≠ 1`.
- **Amended formalization (`MirrorAndNewton.lean`)**: `fsmd_isMinOn_iff` proves equivalence between `eq:fsmd-1` and the proximal form using `scalarBregman (φ i) (dφ i) (w i) (zt i)`.

#### 4(b). Sign of linear mass terms in negative-entropy Bregman divergence (`Appendix/Algorithms.tex:37`)

- **Compiled statement (`arXiv:2302.02607v2`, `Appendix/Algorithms.tex:37`)**: For $\phi(x) = \sum_{k=1}^K x^k \log(x^k)$, prints
  $$D_\phi(x, y) = \sum_{k=1}^K x^k \log\left(\frac{x^k}{y^k}\right) + \sum_{k=1}^K x^k - \sum_{k=1}^K y^k.$$
- **Note**: Using the paper's definition $D_\phi(x, y) = \phi(x) - \phi(y) - \langle \nabla \phi(y), x - y\rangle$ with $[\nabla \phi(y)]_k = 1 + \log(y^k)$ (`Appendix/Algorithms.tex:28, 41`), the linear terms carry the opposite signs:
  $$D_\phi(x, y) = \sum_{k=1}^K x^k \log\left(\frac{x^k}{y^k}\right) - \sum_{k=1}^K x^k + \sum_{k=1}^K y^k.$$
  Both expressions agree on probability distributions ($\sum_k x^k = \sum_k y^k = 1$, `Appendix/Algorithms.tex:39`), but off the simplex the printed formula can even be negative.
- **Counterexample (`MirrorAndNewton.lean`)**: `Papers.arxiv_2302_02607.negEntropy_bregman_printed_sign_counterexample` evaluates $K = 1$, $x = (1)$, $y = (e)$, where the true Bregman divergence is $e - 2 > 0$ while the printed formula evaluates to $-e < 0$.
- **Amended formalization (`MirrorAndNewton.lean`)**: `negEntropyBregman_eq_sum_klDivergenceScalar` establishes the `- ∑ x + ∑ y` formula via `Optimization.klDivergenceScalar`, and `negEntropyBregman_stdSimplex_eq` shows agreement with the printed expression on `StdSimplex ℝ (Fin K)`.

## Source & Attribution

- **Title**: *Target-based Surrogates for Stochastic Optimization*
- **Author(s)**: Jonathan Wilder Lavington, Sharan Vaswani, Reza Babanezhad, Mark Schmidt, Nicolas Le Roux
- **Copyright**: Copyright © 2023 Jonathan Wilder Lavington, Sharan Vaswani, Reza Babanezhad, Mark Schmidt, Nicolas Le Roux (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02607 (`arXiv:2302.02607v2`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Covered compiled sections**:
  - **Problem Formulation (`Sections/Problem.tex`) & Appendix A (`Appendix/Setup.tex`)**: composite objectives `h(θ) = ℓ(f(θ))`, parametric smoothness surrogates and parametric GD equivalence, binary logistic regression (`L = 1 / 4` target-space smoothness and `‖X‖^2 / 4` composite smoothness), individual smoothness/convexity, strong convexity, and Bregman smoothness gradient bounds.
  - **Deterministic Setting (`Sections/Deterministic.tex`) & Appendix C (`Appendix/Proofs.tex`)**: target smoothness surrogates, inner-loop GD (`Algorithm 1`), `m = 1` equivalence to parametric GD, `O(1 / T)` stationarity convergence (`lemma:deterministic-algo`, with printed inequality sign repaired and shown not to hold as stated via counterexample), and linear regression normal equations / exact damped Newton recovery.
  - **Stochastic Setting (`Sections/Stochastic.tex`) & Appendix D (`Appendix/Proofs.tex`)**: separable finite-sum target surrogates, equivalence between exact minimization (`m = ∞`) of `stochTargetSurrogate` / `stochAuxSurrogate` and coordinate/Euclidean projected target-space SGD (`lemma:smd-surrogate`, `app:lemma:smdsurrogate2`), strongly convex recursion lemmas (`lem:itr_bnd_fth`, `lem:exc_itr_bnd2`), Appendix D.5 helper inequalities (`lem:ineq1`, `lem:ineq2`, `lemma:A-bound`, `lemma:B-bound`, repaired `lemma:C-bound`, `lem:sum-prod-eq`, `lem:slb_upperbound`), general / constant / exponential step-size convergence guarantees (`prop:gd_sc_bnd`, with the two compiled statement discrepancies repaired alongside genuine-carrier counterexamples), projection-error control (`prop:proj-err`) and interpolation-regime specialization, and the two-quadratic exact-SSO lower bound (`prop:sso-lb`), together with concrete multi-sample intended-domain witnesses.
  - **Algorithms (`Appendix/Algorithms.tex`)**: Online Newton Step (`app:newton`) for squared and logistic losses, and Stochastic Mirror Descent (`app:smd`) including Euclidean and negative-entropy simplex KL updates (with two compiled display discrepancies in `Appendix/Algorithms.tex` repaired and accompanied by counterexamples).
- **Outside theorem scope**: Purely empirical benchmark experiments and plots (`Sections/Experiments.tex`, `Appendix/Experiments.tex`), the informal asymptotic oracle-cost comparison (`Sections/Stochastic.tex`, `sec:theory-benefits`), and the uncompiled draft file `Sections/RelatedWork.tex`.

## Module Map

All declarations live in `namespace Papers.arxiv_2302_02607`, re-exported by [`Papers/arxiv_2302_02607/`](Papers/arxiv_2302_02607/):

| Module | Contents | Key Compiled Source Labels |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2302_02607/Defs.lean) | Parametric & target surrogates, inner GD, separable stochastic/auxiliary surrogates, projection error, gradient noise, smoothness & Bregman bridges | `sec:problem`, `sec:method-deterministic`, `sec:method-stochastic`, `app:definitions` |
| [`HelperLemmas.lean`](Papers/arxiv_2302_02607/HelperLemmas.lean) | Exponential step-size bounds, telescoping sum-product identity, quadratic recursion bound, `lemma:C-bound` counterexample | `lem:ineq1`, `lem:ineq2`, `lemma:A-bound`, `lemma:B-bound`, `lemma:C-bound`, `lem:sum-prod-eq`, `lem:slb_upperbound` |
| [`Deterministic.lean`](Papers/arxiv_2302_02607/Deterministic.lean) | Inner-GD descent, `m = 1` GD equivalence, `O(1 / T)` stationarity, sign counterexample, least-squares Newton | `alg:generic`, `lemma:deterministic-algo` |
| [`MirrorAndNewton.lean`](Papers/arxiv_2302_02607/MirrorAndNewton.lean) | Logistic target & composite smoothness, Online Newton Step, FSMD & negative-entropy simplex KL updates + two counterexamples | `sec:problem`, `app:newton`, `app:smd`, `eq:online-newton-1`, `eq:online-newton-2`, `eq:logistic-newton-surrogate`, `eq:fsmd-1`, `eq:fsmd-2`, `eq:exp-weights` |
| [`TargetEquivalence.lean`](Papers/arxiv_2302_02607/TargetEquivalence.lean) | Target-space coordinate/Euclidean projected SGD equivalences and strongly convex recursion lemmas | `lemma:smd-surrogate`, `app:lemma:smdsurrogate2`, `lem:itr_bnd_fth`, `lem:exc_itr_bnd2` |
| [`ProjectionError.lean`](Papers/arxiv_2302_02607/ProjectionError.lean) | Projection-error decomposition & upper bounds, interpolation-regime corollary, two-quadratic exact-SSO lower bound & two-sample witness | `prop:proj-err`, `prop:sso-lb` |
| [`Convergence.lean`](Papers/arxiv_2302_02607/Convergence.lean) | General, constant, and exponential step-size SSO convergence bounds | `prop:gd_sc_bnd` |
| [`ConvergenceWitnesses.lean`](Papers/arxiv_2302_02607/ConvergenceWitnesses.lean) | Counterexamples to the two compiled statement typos in `Sections/Stochastic.tex` and 2-sample `m = 1` witness | `prop:gd_sc_bnd` |

## Upstream Canonical Carriers Reused

- Parameter and target real Hilbert spaces: `[NormedAddCommGroup Θ] [InnerProductSpace ℝ Θ] [CompleteSpace Θ]` and `EuclideanSpace ℝ (Fin n)` (`Mathlib.Analysis.InnerProductSpace.PiL2`)
- Finite uniform expectation: `Finset.expect` (`Mathlib.Algebra.BigOperators.Expect`)
- Convexity, strong convexity, and Lipschitz gradients: `ConvexOn ℝ`, `StrongConvexOn` (`Mathlib.Analysis.Convex.Strong`), `TauCeti.HasLipschitzGrad` (`PaperLib.Optimization.FirstOrder.Smoothness`), and descent/smoothness lemmas (`PaperLib.Optimization.FirstOrder.StrongSmooth`)
- Euclidean metric projection onto closed convex sets: `Optimization.convexProj` (`PaperLib.Optimization.FirstOrder.ConvexProjection`)
- Scalar KL divergence and probability simplex: `Optimization.klDivergenceScalar` (`PaperLib.Optimization.FirstOrder.EntropicMirror`) and `StdSimplex ℝ (Fin K)` (`TauCeti.Analysis.Convex.StdSimplex`)
- Euclidean matrix linear operators: `Matrix.toEuclideanLin` / `toEuclideanCLE` (`TauCeti.Analysis.Matrix.EuclideanLin`)

## Building

```bash
lake build
```

See `## Formalization Notes` for four compiled statement discrepancies verified against `arXiv:2302.02607v2`.
