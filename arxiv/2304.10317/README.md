# Formalization of `arXiv:2304.10317v1`: Adaptive Consensus Optimization Method for GANs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record places where compiled statements in `paper_arxiv.tex` (`arXiv:2304.10317v1`) require minor refinements under their stated hypotheses, together with compiling Lean counterexamples and amended theorem statements in `Papers.arxiv_2304_10317`.

1. **Proposition 2.3 (`\label{prop:fixedpoint}`, `paper_arxiv.tex:99-107`) — Unperturbed $\mathcal{O}(|\lambda_{\max}|^k)$ Error Bound**
   - *Source statement*: For any $C^1$ self-map $F : \Omega \to \Omega$ with fixed point $\bar{p} \in \Omega$ whose Jacobian eigenvalues satisfy $|\lambda| < 1$, Proposition 2.3 concludes that $|F^{(k)}(p_0) - \bar{p}| \in \mathcal{O}(|\lambda_{\max}|^k)$ as $k \to \infty$ on a neighborhood $U$ of $\bar{p}$.
   - *Discrepancy*: Under only $C^1$ regularity and $\rho(F'(\bar{p})) < 1$, exact $\mathcal{O}(|\lambda_{\max}|^k)$ decay can fail in two ways:
     1. *Defective Jordan blocks*: On $\Omega = \mathbb{R}^2$, the linear map $F(x_1, x_2) = (\frac{1}{2}x_1 + x_2, \frac{1}{2}x_2)$ has unique eigenvalue $\lambda_{\max} = 1/2$, while $F^{[k]}(x_1, x_2) = (2^{-k} x_1 + k \cdot 2^{1-k} x_2, 2^{-k} x_2)$, so $|F^{[k]}(p_0) - 0| / (1/2)^k \to \infty$ whenever $x_{0,2} \neq 0$.
     2. *Zero spectral radius ($\lambda_{\max} = 0$)*: On $\Omega = (-1, 1) \subset \mathbb{R}$, $F(x) = x^2$ satisfies $F(0) = 0$ and $F'(0) = 0$ ($\lambda_{\max} = 0$), whereas $0^k = 0$ for all $k \ge 1$ while $F^{[k]}(x_0) = x_0^{2^k} \neq 0$ for $x_0 \neq 0$.
   - *Lean counterexamples & repairs (`Papers/arxiv_2304_10317/GameFoundations.lean`)*:
     - Disproofs: `proposition_2_3_counterexample_jordan` and `proposition_2_3_counterexample_superlinear` (backed by `Dynamics.not_isBigO_half_pow_jordanHalfMap` and `Dynamics.not_isBigO_zero_pow_quadSqMap`).
     - Repairs: `proposition_2_3_fixedPoint_isBigO` proves local $\mathcal{O}(r^k)$ decay for every $r \in (\rho(F'(\bar{p})), 1)$ under the exact $C^1$ hypotheses; `proposition_2_3_fixedPoint_diagonalizable` recovers exact $\mathcal{O}(\rho^k)$ decay under $C^2$ regularity at $\bar{p}$ when $F'(\bar{p})$ is diagonalizable over $\mathbb{C}$ with $0 < \rho < 1$ and $\rho(F'(\bar{p})) \le \rho$.

2. **Section 3.1.1 Off-Stationary Jacobian Block $Q$ (`paper_arxiv.tex:184-188`)**
   - *Source statement*: The upper-right $(m+n) \times (m+n)$ Jacobian block $Q = \partial_{v_x, v_y} F_{1,2}$ of the ACOM-RMSProp map is written with diagonal entries $-\frac{3h(D_x f + D_{xx}^2 f \Delta x)}{2(v_x+\epsilon)^{3/2}}$ and $-\frac{3h(D_y g + D_{yy}^2 g \Delta y)}{2(v_y+\epsilon)^{3/2}}$.
   - *Discrepancy*: Differentiating $v \mapsto h G (v + \epsilon)^{-1/2}$ with respect to $v$ yields the factor $-\frac{1}{2}$ rather than $-\frac{3}{2}$.
   - *Lean counterexample & invariant (`Papers/arxiv_2304_10317/RmspropConvergence.lean`)*:
     - `acomRmsBlockQ_discrepancy_counterexample` exhibits `GameTheory.dampedBilinearPayoff` at $(x, y, v_x, v_y) = ((1), (0), 0, 0)$ with $(h, \beta_1, \beta_2, \epsilon) = (1, 1/2, 1/2, 1)$: the exact derivative with respect to $v_{x,0}$ is $1/2$ (`acomRmsBlockQTrue`), whereas the printed formula gives $3/2$ (`acomRmsBlockQPaper`).
     - `acomRmsBlockQ_eq_zero_at_stationary` proves that both matrices vanish identically at any stationary point with $\Delta x = 0, \Delta y = 0$, leaving the stationary linearization $I + h A_{\mathrm{RMS}}$ (`hasFDerivAt_acomRmsMap_at_stationary`) unaffected.

3. **Section 3.1.1 Parameter Range & Remark 3.1 (`paper_arxiv.tex:163, 238-240`)**
   - *Source statement*: Line 163 allows $0 \le \beta_1, \beta_2 \le 1$, and Remark 3.1 states that with $V'$ merely negative semi-definite, $A_{\mathrm{RMS}}$ is negative semi-definite and Lemma `\ref{eqn:boundh}` places all eigenvalues of $F' = I + h A_{\mathrm{RMS}}$ inside the unit ball, yielding local linear convergence via Proposition `\ref{prop:fixedpoint}`.
   - *Discrepancy*: Two strengthening hypotheses from line 237 ($V'$ negative definite and $\beta_1, \beta_2 > 0$) cannot be dropped:
     1. *Negative semi-definiteness alone*: On the pure bilinear zero-sum game $f(x, y) = x y$, $(0, 0)$ is a local Nash equilibrium with quadratic negative semi-definite $V'(0, 0)$ and $A_{\mathrm{RMS}}$, yet $1 + i h / \sqrt{\epsilon} \in \sigma_{\mathbb{C}}(F'(0))$ has modulus strictly greater than $1$ for every $h > 0, \epsilon > 0$.
     2. *Boundary $\beta_1 = 0$ (or $\beta_2 = 0$)*: Even when $V'(0, 0)$ is quadratic negative definite (e.g., `GameTheory.dampedBilinearPayoff`), setting $\beta_1 = 0$ produces eigenvalue $1 \in \sigma_{\mathbb{C}}(F'(0))$, so $F'(0)$ is not discretely attracting.
   - *Lean counterexamples & repair (`Papers/arxiv_2304_10317/RmspropConvergence.lean`)*:
     - Disproofs: `remark_3_1_counterexample_bilinear` and `remark_3_1_counterexample_beta_zero`.
     - Repair: `acomRmsMap_frozenZero_local_linear_convergence` establishes Hurwitz stability of $A_{\mathrm{RMS}}$, local R-linear convergence of `acomRmsMap ... 0 0` on an open neighborhood inside `rmsDomain`, and strict local Nash equilibrium assuming quadratic negative definiteness of $V'(\bar{x}, \bar{y})$, $0 < \beta_1, \beta_2 < 2$, $0 < \epsilon$, and Lemma 2.4's step-size bound on $\epsilon^{-1/2} V'(\bar{x}, \bar{y})$, instantiated on `GameTheory.dampedBilinearPayoff` in `acomRmsMap_frozenZero_dampedBilinear_witness`.

4. **Section 3.1.1 & 3.1.2 Off-Diagonal $(2, 1)$ Mixed-Partial Notation (`paper_arxiv.tex:179, 205, 232, 290, 324, 364`)**
   - *Source statement*: In the Jacobian blocks $P, R$ (Section 3.1.1) and $Q_1, R_1$ (Section 3.1.2) as well as the limiting matrices $A_{\mathrm{RMS}}$ and $A_{\mathrm{ADAM}}$, differentiating the $y$-player gradient $\nabla_y g(x, y)$ (and its Hessian correction) with respect to $x$ writes $D_{xy}^2 g$ (and $D_{xyy} g \Delta y$ in lines 290, 324).
   - *Discrepancy*: Differentiating $\nabla_y g : \mathbb{R}^m \times \mathbb{R}^n \to \mathbb{R}^n$ with respect to $x \in \mathbb{R}^m$ produces the $n \times m$ Jacobian block $D_{yx}^2 g = (D_{xy}^2 g)^\top$ (with $(j, i)$-entry $\partial_{x_i} \partial_{y_j} g$). Writing $D_{xy}^2 g$ mismatches block dimensions when $m \neq n$ and disagrees numerically when $D_{xy}^2 g$ is asymmetric.
   - *Lean counterexample & consistent blocks (`Papers/arxiv_2304_10317/TaylorAndSpectrum.lean`)*:
     - `hessianYX_ne_hessianXY_counterexample` constructs $g(x, y) = x_0 y_1$ on $\mathbb{R}^2 \times \mathbb{R}^2$ and verifies `hessianYX g 0 0 1 0 = 1` whereas `GameTheory.hessianXY g 0 0 1 0 = 0`, so `hessianYX g 0 0 ≠ GameTheory.hessianXY g 0 0`.
     - `hasFDerivAt_acomRmsMap`, `hasFDerivAt_acomAdamMap`, `hasFDerivAt_acomLaggedRmsMap_at_stationary`, and `hasFDerivAt_acomLaggedAdamMap_at_stationary` all use the dimensionally and transpositionally exact block `hessianYX g`.

5. **Section 3.1.1 Eigenvalue-Sign Necessity Claim (`paper_arxiv.tex:237-238`)**
   - *Source statement*: Section 3.1.1 states (citing Lemma `\ref{lem:ifandonlyif}`) that for the iterative method defined by $I + h A_{\mathrm{RMS}}$ to converge, the eigenvalues of $D_{xx}^2 f$ must be $\le 0$ and the eigenvalues of $D_{yy}^2 f$ must be $\ge 0$.
   - *Discrepancy*: Lemma `\ref{lem:ifandonlyif}` characterizes quadratic negative semi-definiteness of $V'$, not its complexified eigenvalues. In the presence of off-diagonal coupling ($D_{xy}^2 f \neq 0$), $V'$ can be Hurwitz — and $I + h A_{\mathrm{RMS}}$ discretely attracting — even when $D_{xx}^2 f$ has a strictly positive eigenvalue and the stationary point is not a local Nash equilibrium.
   - *Lean counterexample (`Papers/arxiv_2304_10317/RmspropConvergence.lean`)*:
     - `acomRms_convergence_without_hessianXX_negSemidef` establishes on $f(x, y) = \frac{1}{2} x_0^2 + 2 x_0 y_0 + \frac{3}{2} y_0^2$ ($g = -f$) that `1 ∈ complexifiedSpectrum (toLin' (hessianXX f 0 0))`, `¬ IsQuadNegSemidef (hessianXX f 0 0)`, and `¬ IsLocalNashEq f 0 0`, while every eigenvalue of `zeroSumJacobian f 0 0` equals `-1`, `acomRmsLimitingA` is Hurwitz, and `acomRmsMap f (-f) h β₁ β₂ ε 0 0` is locally R-linearly convergent for all $0 < h, 0 < \beta_1, \beta_2 < 2, 0 < \epsilon$, and $h/\sqrt{\epsilon} < 2$.

6. **Section 3.1.1 & 3.1.2 Frozen-Increment Linearization vs. State-Lagged $\Delta x_t = x_t - x_{t-1}$ (`paper_arxiv.tex:140-146, 153-369, 428-447`)**
   - *Source statement*: Sections 3.1.1 and 3.1.2 treat $\Delta x, \Delta y$ as static terms independent of the state, obtaining stationary Jacobian $I + h A_{\mathrm{RMS}}$ (or $I + h A_{\mathrm{ADAM}}$) and applying Lemma `\ref{eqn:boundh}` to $V'(\bar{x}, \bar{y})$.
   - *Discrepancy*: By Eqs. `\eqref{updatex}`–`\eqref{updatey}` and Algorithm `\ref{acom}`, ACOM sets $\Delta x_t = x_t - x_{t-1}$ and $\Delta y_t = y_t - y_{t-1}$, so the autonomous fixed-point state must include $(x_{t-1}, y_{t-1})$. Differentiating $D_x f(x_t, y_t) + D_{xx}^2 f(x_t, y_t)(x_t - x_{t-1})$ at $(x_t, y_t) = (x_{t-1}, y_{t-1}) = (\bar{x}, \bar{y})$ yields $2 D_{xx}^2 f$ with respect to $x_t$ and $-D_{xx}^2 f$ with respect to $x_{t-1}$ (and symmetrically $2 D_{yy}^2 g, -D_{yy}^2 g$). Consequently, the true state-lagged Jacobian differs from $I + h A$, and Lemma `\ref{eqn:boundh}` applied to $V'$ does not guarantee stability of the lagged iteration.
   - *Lean counterexample & repairs (`Papers/arxiv_2304_10317/LaggedAcom.lean`, `Papers/arxiv_2304_10317/LaggedAdam.lean`)*:
     - Disproof: `acomLaggedRms_lemma_2_4_counterexample` constructs $f(x, y) = -\frac{1}{2} x_0^2 + \frac{1}{2} y_0^2$ ($g = -f$) with $(h, \beta_1, \beta_2, \epsilon) = (1, 1/2, 1/2, 1)$, where `V'(0, 0) = -I` is quadratic negative definite and $h/\sqrt{\epsilon} = 1 < 2$ satisfies Lemma 2.4's bound, yet the state-lagged map `acomLaggedRmsMap` has eigenvalue $(-1 - \sqrt{5})/2 < -1$ and satisfies `¬ IsDiscreteAttractingPt`.
     - Repairs: `hasFDerivAt_acomLaggedRmsMap_at_stationary` and `hasFDerivAt_acomLaggedAdamMap_at_stationary` prove the exact state-lagged stationary Jacobians (`acomLaggedRmsJacobian`, `acomLaggedAdamJacobian`). Using `isDiscreteAttracting_of_quadratic_lyapunov`, `acomLaggedRms_local_convergence_of_lyapunov` and `acomLaggedAdam_local_convergence_of_lyapunov` prove local R-linear convergence of the true state-lagged dynamics, witnessed on coupled `GameTheory.dampedBilinearPayoff` in `acomLaggedRms_dampedBilinear_witness` and `acomLaggedAdam_dampedBilinear_witness`.

## Source & Attribution

- **Title**: *Adaptive Consensus Optimization Method for GANs*
- **Author(s)**: Sachin Kumar Danisetty, Santhosh Reddy Mylaram, Pawan Kumar
- **Copyright**: Copyright © 2023 Sachin Kumar Danisetty, Santhosh Reddy Mylaram, Pawan Kumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10317 (`arXiv:2304.10317v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers **every mathematical definition, fixed-point map, Jacobian block decomposition, algorithm invariant, lemma, corollary, proposition, and local convergence theorem** in `arXiv:2304.10317v1` (`paper_arxiv.tex`), verified strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms or `sorry`s.

- **Formalized mathematical content**:
  - Min-max saddle-point formulation (`\eqref{minmax}`) and two-player smooth game vector field/Jacobian (Section 1–2).
  - Table 1 update steps (`GDA`, `SGA`, `ConOpt`, `OGDA`, `CGD`, `ACOM`), unconditional positive definiteness and invertibility of the CGD resolvent, and uniqueness of the implicit ACOM step.
  - Zero-sum Jacobian characterization (`\label{lem:ifandonlyif}`, Lemma 2.1) and second-order local Nash equilibrium criteria (`\label{cor:negdef}`, Corollary 2.2).
  - Discrete fixed-point stability (`\label{prop:fixedpoint}`, Proposition 2.3), Euler step-size characterization (`\label{eqn:boundh}`, Lemma 2.4), and counterexamples/repairs for defective Jordan blocks and $\lambda_{\max} = 0$.
  - First-order Taylor gradient expansions (`\eqref{deriv}`, `\eqref{updatex}`, `\eqref{updatey}`), mixed-Hessian independence of ACOM updates, mixed-partial transpose discrepancy witness (`hessianYX_ne_hessianXY_counterexample`), and Algorithm 1 well-posedness and stationarity invariants.
  - Section 3.1.1 ACOM-RMSProp fixed-point characterization, full $C^3$ non-stationary Fréchet derivative (`hasFDerivAt_acomRmsMap`) and exact stationary linearization $I + h A_{\mathrm{RMS}}$, eigenvalue decomposition, Hurwitz stability, frozen-increment local R-linear convergence (`acomRmsMap_frozenZero_local_linear_convergence`), off-stationary $Q$-block discrepancy, eigenvalue-sign necessity disproof (`acomRms_convergence_without_hessianXX_negSemidef`), Remark 3.1 counterexamples, and coupled `dampedBilinearPayoff` witness.
  - Section 3.1.2 ACOM-ADAM fixed-point characterization, full $C^3$ non-stationary Fréchet derivative (`hasFDerivAt_acomAdamMap`, including third-derivative `Q1` terms and `R1`) and exact stationary linearization $I + h A_{\mathrm{ADAM}}$ (`\eqref{eqn:matrixA}`), quadratic spectral pencil reduction, strong-coupling non-Hurwitz theorem (`acomAdamLimitingA_not_hurwitz_of_strong_coupling`), frozen-increment conditional convergence, and coupled `dampedBilinearPayoff` witness.
  - Full state-lagged ($\Delta x_t = x_t - x_{t-1}$, $\Delta y_t = y_t - y_{t-1}$) ACOM-RMSProp and ACOM-ADAM fixed-point maps (`acomLaggedRmsMap`, `acomLaggedAdamMap`), exact stationary Jacobians, Lemma 2.4 breakdown counterexample (`acomLaggedRms_lemma_2_4_counterexample`), discrete quadratic Lyapunov stability criterion (`isDiscreteAttracting_of_quadratic_lyapunov`), repaired local convergence theorems, and coupled `dampedBilinearPayoff` witnesses.
- **Outside mathematical theorem scope**: Section 4 (lines 401–766) reports DC-GAN network architectures and empirical PyTorch runtime / Inception-score evaluations on image datasets (MNIST, Fashion-MNIST, CIFAR-10, LSUN, FFHQ), which contain no mathematical theorems.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2304_10317/` | Root umbrella importing all seven modules of `Papers.arxiv_2304_10317`. |
| `Papers/arxiv_2304_10317/Defs.lean` | Core game predicates, Table 1 update maps, Section 3 Taylor gradient updates, and Algorithm 1 (`acomStep`, `acomTrajectory`). |
| `Papers/arxiv_2304_10317/GameFoundations.lean` | Section 2 zero-sum theorems (`lem:ifandonlyif`, `cor:negdef`), Proposition 2.3 local convergence and counterexamples, Lemma 2.4 (`eqn:boundh`), and Table 1 operator properties. |
| `Papers/arxiv_2304_10317/TaylorAndSpectrum.lean` | Section 3 `=o[𝓝 0]` Taylor gradient expansions, partial-gradient/Hessian Fréchet lemmas, mixed-partial transpose witness, and block-triangular spectral lemmas. |
| `Papers/arxiv_2304_10317/RmspropConvergence.lean` | Algorithm 1 trajectory invariants, mixed-Hessian invariance, Section 3.1.1 $C^3$ non-stationary & stationary ACOM-RMSProp linearizations, frozen-increment convergence, Formalization notes 2–3 and eigenvalue-sign counterexamples, and coupled witness. |
| `Papers/arxiv_2304_10317/AdamAnalysis.lean` | Section 3.1.2 ACOM-ADAM fixed points, $C^3$ non-stationary & stationary linearizations (`\eqref{eqn:matrixA}`), quadratic spectral pencil, strong-coupling non-Hurwitz theorem, frozen-increment convergence, and coupled witness. |
| `Papers/arxiv_2304_10317/LaggedAcom.lean` | Quadratic Lyapunov stability criterion and state-lagged ($\Delta x = x - x_{\mathrm{prev}}$) ACOM-RMSProp map, stationary Jacobian, Lemma 2.4 breakdown witness, Lyapunov convergence, and coupled `dampedBilinearPayoff` witness. |
| `Papers/arxiv_2304_10317/LaggedAdam.lean` | State-lagged ($\Delta x = x - x_{\mathrm{prev}}$) 8-component ACOM-ADAM map, stationary Jacobian, Lyapunov convergence, and coupled `dampedBilinearPayoff` witness. |
| `## Formalization Notes` | Source statement discrepancies, Lean counterexample pointers, and amended formulations. |

Supporting general theories promoted to `PaperLib`:
- `PaperLib/Dynamics/DiscreteStability/Ostrowski.lean`: Ostrowski local R-linear convergence, Hurwitz-to-Schur step-size equivalence, $C^2$ diagonalizable exact spectral-radius rate, and planar Jordan / superlinear sharpness witnesses.
- `PaperLib/Optimization/GameTheory/SmoothZeroSum.lean`: smooth zero-sum game vector fields, block Jacobians, quadratic definiteness characterizations, second-order local Nash criteria, and planar bilinear / damped-bilinear witnesses.

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2304_10317'
```
