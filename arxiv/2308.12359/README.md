# Moving Anchor Extragradient Methods for Smooth Structured Minimax Problems

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the analytical results in **James K. Alcala, Yat Tin Chow, and Mahesh Sunkula**, *Moving Anchor Extragradient Methods For Smooth Structured Minimax Problems* (`arXiv:2308.12359v3`, `math.OC`, submitted 2025-06-01, updated 2025-06-03).

## Formalization Notes

The following statement discrepancies and formalization notes apply to the LaTeX source (`main.tex`) of James K. Alcala, Yat Tin Chow, and Mahesh Sunkula, *Moving Anchor Extragradient Methods For Smooth Structured Minimax Problems* (`arXiv:2308.12359v3`). In items 1 and 3, the asymptotic $O(1/k^2)$ convergence rates established in the source remain valid via the shifted Lyapunov functional used in the repaired proofs.

### 1. Unshifted Lyapunov Monotonicity under `-γ_k` for Moving-Anchor EAG-V (Lemma 4.3)

- **Source location**: `arXiv:2308.12359v3`, Section 4.1, Lemma 4.3 (`main.tex`, lines 405–447).
- **Note**: Lemma 4.3 claims that replacing $\gamma_k$ by $-\gamma_k$ with $\gamma_{k+1} = \min\!\big(\frac{B_{k+1}}{c_{k+1}(1 + 1/\delta_k)}, \frac{e_{k+1}}{2 B_{k+1}\|G(z^{k+1})\|^2}\big)$ and $\sum e_k < \infty$ leaves the unshifted Lyapunov functional $V_k$ nonincreasing (and line 444 writes $V_0 + \sum e_j = C V_0$). As shown in the source proof itself (line 428), the one-step estimate only yields the quasi-monotonicity bound
  $$V_{k+1} \le V_k + 2\gamma_{k+1} B_{k+1} \|G(z^{k+1})\|^2 \le V_k + e_{k+1},$$
  and the unshifted sequence $V_k$ can strictly increase under all standing assumptions of Theorem 4.2 and Lemma 4.3 (note also that in lines 441–444 the finite sum of error bounds up to $V_k$ spans $1 \le j \le k$, while using $V_0 + \sum_{j=1}^\infty e_j$ avoids dividing by $V_0 = 0$ when $z^0 = z^*$).
- **Lean witness**: `not_antitone_maEagvLyapunov_negGamma` (`Papers/arxiv_2308_12359/MovingAnchorEAGV.lean`) constructs an explicit rational trajectory on the $1$-smooth convex-concave bilinear objective `almostBilinear 0` ($R = 1$, $\alpha_0 = 1/2$, $c_0 = 810$, positive summable $\delta$ with $c_\infty \alpha_\infty \ge 1$, summable $e_k = 1000 \cdot 2^{-k}$, unique saddle point $z^* = 0$, $z^0 = (1, 0)$) where $V_3 \le 2.820 < 2.821 \le V_4$.
- **Amended statements**: `maEagvNeg_lyapunov_step_bound` ($V_{k+1} \le V_k + 2\gamma_{k+1}B_{k+1}\|G(z^{k+1})\|^2 \le V_k + e_{k+1}$), `maEagvNeg_shiftedLyapunov_antitone` (monotonicity of the shifted functional $W_k = V_k - \sum_{j=0}^{k-1} e_{j+1}$), and `maEagvNeg_convergence_rate` (explicit $O(1/k^2)$ rate).

### 2. Step-Parameter Index, Closed Step-Size Endpoint, and Initial Coefficient in Moving-Anchor FEG (Lemma 5.4)

- **Source location**: `arXiv:2308.12359v3`, Section 5, Lemma 5.4 (`main.tex`, lines 484–502; displayed inequality at line 488, $\alpha_k \in (0, 1/R_k)$ at line 485, and $A_0$ at line 494).
- **Note**:
  1. Line 488 prints the step-parameter recurrence condition with $-\rho_k$ on the left-hand side:
     $$\frac{1 - \beta_{k+1}}{2\beta_{k+1}}(\alpha_{k+1} + 2\rho_{k+1}) - \rho_k \le \frac{1}{2\beta_k}(\alpha_k + 2\rho_k) - \rho_k,$$
     whereas matching $A_{k+1}/B_{k+1} \le \frac{1}{2\beta_k}(\alpha_k + 2\rho_k) - \rho_k$ requires $-\rho_{k+1}$ on the left-hand side:
     $$\frac{1 - \beta_{k+1}}{2\beta_{k+1}}(\alpha_{k+1} + 2\rho_{k+1}) - \rho_{k+1} \le \frac{1}{2\beta_k}(\alpha_k + 2\rho_k) - \rho_k.$$
     Whenever $\rho_k$ is constant (as in Theorem 5.5), both inequalities agree; when $\rho_k$ varies with $k$, the literal $-\rho_k$ condition allows $V_k$ to increase.
  2. Line 485 states the strict open interval $\alpha_k \in (0, 1/R_k)$, whereas the proof of Theorem 5.5 (line 567) applies Lemma 5.4 with $\alpha_k = 1/R$ and $R_k = R$ at the upper endpoint.
  3. Line 494 writes $A_0 = \alpha_0(L_0^2 \alpha_0^2 - 1)/2$ using $L_0$ instead of the initial Lipschitz constant $R_0$; `fegGenA` normalizes this to $R_0^2$.
- **Lean witness**: `not_antitone_maFegLyapunov_literal_rho` (`Papers/arxiv_2308_12359/MovingAnchorFEG.lean`) exhibits an exact rational sequence on `saddleOp (almostBilinear 0)` ($R_k = 1$, $-1/2 < \rho_k \le 0$, $\alpha_k \in (0, 1)$, $\beta_0 = 1$, $\beta_k \in (0, 1)$ for $k \ge 1$) satisfying the literal $-\rho_k$ inequality for all $k \ge 0$ with $V_1 = 617/440 < 22820552356879/13305600000000 = V_2$.
- **Amended statements**: `maFegLyapunov_succ_le` and `antitone_maFegLyapunov` (`Papers/arxiv_2308_12359/MovingAnchorFEG.lean`), using $-\rho_{k+1}$ on the left-hand side, the closed upper endpoint $0 < \alpha_k \le 1/R_k$, and $R_0^2$ in $A_0$.

### 3. Unshifted Lyapunov Monotonicity under `-γ_k` for Moving-Anchor FEG (Lemma 5.6)

- **Source location**: `arXiv:2308.12359v3`, Section 5, Lemma 5.6 (`main.tex`, lines 596–603).
- **Note**: By analogy with Lemma 4.3, Lemma 5.6 states that replacing $\gamma_k$ by $-\gamma_k$ with $\gamma_{k+1} = \min\!\big(\frac{B_{k+1}}{c_{k+1}(1 + 1/\delta_k)}, \frac{e_{k+1}}{2 B_{k+1}\|G(z^{k+1})\|^2}\big)$ leaves the unshifted Moving Anchor FEG Lyapunov functional $V_k$ nonincreasing. As in Lemma 4.3, the proof gives the quasi-monotonicity bound $V_{k+1} \le V_k + e_{k+1}$, and $V_k$ itself need not be nonincreasing.
- **Lean witness**: `not_antitone_maFegLyapunov_negGamma` (`Papers/arxiv_2308_12359/MovingAnchorFEGNeg.lean`) verifies an exact rational counterexample on the standard monotone schedule ($R = 1$, $\rho = 0$, $G = \mathrm{saddleOp}(\mathrm{almostBilinear}\, 0)$, $c_0 = 45/16$, $c_\infty > 1$, summable $e$) with $V_2 = 9043/6075 < 7533776/4428675 = V_3$.
- **Amended statements**: `maFegNegLyapunov_succ_le`, `antitone_maFegNegLyapunov_sub_sum` (monotonicity of $k \mapsto V_k - \sum_{j=0}^{k-1} e(j+1)$), and `maFegNeg_convergence_rate` (`Papers/arxiv_2308_12359/MovingAnchorFEGNeg.lean`).

### 4. Typographical Gradient Notation in Fixed-Anchor EAG-V (Theorem 3.1)

- **Source location**: `arXiv:2308.12359v3`, Section 3, Theorem 3.1 (`main.tex`, line 177).
- **Note**: The displayed inequality in Theorem 3.1 writes $\|\nabla G(z^k)\|^2 \le \frac{4(1 + \alpha_0\alpha_\infty R^2)}{\alpha_\infty^2}\frac{\|z^0 - z^*\|^2}{(k+1)(k+2)}$ instead of the squared operator norm $\|G(z^k)\|^2 = \|\nabla L(z^k)\|^2$. Taken literally as the squared operator norm of the Fréchet derivative of $G$, the left-hand side need not vanish at a saddle point $z^*$.
- **Lean witness**: `not_norm_fderiv_saddleOp_sq_le_eagv_bound` (`Papers/arxiv_2308_12359/FixedAnchorEAG.lean`) shows that on the $1$-smooth convex-concave bilinear objective $L = \mathrm{almostBilinear}\, 0$ on `WithLp 2 (ℝ × ℝ)` ($R = 1$, unique saddle point $z^* = 0$, $z^0 = 0$, $\alpha_0 = 1/2 \in (0, 3/4)$), every EAG-V iterate satisfies $z^k = 0$ and `fderiv ℝ (saddleOp L) 0` maps $(0, 1)$ to $(1, 0)$ so $1 \le \|\mathrm{fderiv}\,\mathbb{R}\,(\mathrm{saddleOp}\,L)\,(z^k)\|^2$, whereas the right-hand side is $0$.
- **Amended statements**: `eagvFixedIter_convergence_rate` and `hamiltonian_eagvFixedIter_le` (`Papers/arxiv_2308_12359/FixedAnchorEAG.lean`) bound $\|G(z^k)\|^2$ and $\mathrm{hamiltonian}\,L(z^k) = \|\nabla L(z^k)\|^2$ respectively.

### 5. Stray Factors in Displayed Convergence Bound for Moving-Anchor EAG-V (Theorem 4.2)

- **Source location**: `arXiv:2308.12359v3`, Section 4, Theorem 4.2 (`main.tex`, displayed inequality eq. (4.23)).
- **Note**: In `main.tex`, the displayed bound in Theorem 4.2 prints
  $$\|G(z^{k})\|^{2} \le \frac{4(\alpha_{0}R^{2} + c_{0})\|z^{0}-z^{*}\|^{2}2V_{0}}{\frac{\alpha_{\infty}}{4}(k+1)(k+2)},$$
  which contains a stray factor $2V_0$ in the numerator and $\alpha_\infty / 4$ instead of $\alpha_\infty$ in the denominator (causing the literal inequality to fail when $\|z^0 - z^*\|$ is small, since $V_0 \le (\alpha_0 R^2 + c_0)\|z^0 - z^*\|^2$). As derived directly in the proof of Theorem 4.2 in `main.tex` (bounding $V_0 \le (\alpha_0 R^2 + c_0)\|z^0 - z^*\|^2$ and dividing by $\frac{\alpha_\infty}{4}(k+1)(k+2)$), the intended bound is
  $$\|G(z^{k})\|^{2} \le \frac{4(\alpha_{0}R^{2} + c_{0})\|z^{0}-z^{*}\|^{2}}{\alpha_{\infty}(k+1)(k+2)}.$$
- **Amended statements**: `maEagv_convergence_rate` and `hamiltonian_maEagvIter_le` (`Papers/arxiv_2308_12359/MovingAnchorEAGV.lean`) prove this exact bound from the proof, and `maEagv_nonvacuity_almostBilinear` gives a concrete non-vacuous witness instantiating `maEagv_convergence_rate` on `almostBilinear 0`.

### 6. Commented-Out Proximal Extension: Implicit Proximal Relations vs. Single-Valued Global Resolvents (Section 6 in `main.tex`)

- **Source location**: `arXiv:2308.12359v3`, `main.tex`, lines 606–691 (commented out in `main.tex`).
- **Note**: Section 6 ("Introducing a proximal term", `main.tex`, lines 606–691, together with the corresponding sentence in the Conclusion) is commented out in `main.tex` and absent from the compiled PDF. References below to Section 6, Subsections 6.1–6.2, Remark 6.4, and equations `(6.1)`–`(6.3)` refer to this commented-out source section.
- In lines 619–691 of `main.tex`, the implicit proximal anchor equations `(6.1)` (line 619) and line 666,
  $$\bar{z}^k - \bar{z}^{k+1} = -\gamma_{k+1} G(z^{k+1}) - t_k (H(\bar{z}^k) - H(\bar{z}^{k+1})),$$
  and the resulting Lyapunov monotonicity and $O(1/k^2)$ convergence rates require only monotonicity of $H$ (`IsMonotoneOperator H`) on an arbitrary real inner product space, without completeness or continuity; these are formalized directly via `IsProxMaEagvTrajectory`, `proxMaEagvRel_lyapunov_antitone`, and `proxMaEagvRel_convergence_rate` (`Papers/arxiv_2308_12359/ProximalMovingAnchor.lean`) and `IsProxMaFegTrajectory`, `proxMaFegRel_lyapunov_antitone`, and `proxMaFegRel_convergence_rate` (`Papers/arxiv_2308_12359/ProximalMovingAnchorFEG.lean`).
- Passing from the implicit proximal equations to the globally defined single-valued resolvent updates `(6.2)` (line 624) and `(6.3)` (line 671), $\bar{z}^{k+1} = (I + t_k H)^{-1}(\bar{z}^k + \gamma_{k+1} G(z^{k+1}) + t_k H(\bar{z}^k))$ for $t_k > 0$, uses surjectivity of $I + t_k H$ on a Hilbert space (Minty's theorem), since a discontinuous monotone map on $\mathbb{R}$ need not have full range for $I + t_k H$. Accordingly, the explicit resolvent-step theorems (`proxMaEagvLyapunov_antitone`, `proxMaEagv_convergence_rate`, `proxMaFegLyapunov_antitone`, `proxMaFeg_convergence_rate`) take `MonotoneOperator.IsMaximalMonotone (MonotoneOperator.ofFun H)` on a complete inner product space, which holds automatically for every continuous monotone operator `H : Z → Z` (`MonotoneOperator.isMaximalMonotone_ofFun_of_continuous`), including the self-operator specialization $H = G$ in Remark 6.4 (`proxMaEagv_self_operator_convergence_rate`).

## Source & Attribution

- **Title**: *Moving Anchor Extragradient Methods For Smooth Structured Minimax Problems*
- **Authors / Creators**: James K. Alcala (Department of Mathematics, University of California, Riverside), Yat Tin Chow (Department of Mathematics, University of California, Riverside), and Mahesh Sunkula (Department of Mathematics, Purdue University)
- **Source**: [https://arxiv.org/abs/2308.12359](https://arxiv.org/abs/2308.12359) (`arXiv:2308.12359v3`, `math.OC`, submitted 2025-06-01, updated 2025-06-03)
- **Dedication / License**: Creative Commons Zero 1.0 Universal Public Domain Dedication ([CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/); full legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided on an "as-is" basis without warranties of any kind, as set forth in Section 4(b) of CC0 1.0.
- **Modification / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2308_12359/` and `Papers/arxiv_2308_12359/*.lean`, together with this `README.md`, constitute an AI-generated formalization adapted from `arXiv:2308.12359v3` (`math.OC`, updated 2025-06-03).
- **Non-Endorsement Notice**: Nothing in this formalization implies that the original authors endorse this adaptation or its use.

## Mathematical Scope

All formalized definitions, Lyapunov inequalities, convergence rates, and counterexamples are proved using only **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no unproven assumptions or custom axioms:

- **Formalized analytical content**:
  - Coordinate-free saddle-point optimization foundations on real inner product and Hilbert spaces `X`, `Y`, `Z` and Euclidean product spaces `WithLp 2 (X × Y)`: convex-concave functions (`IsConvexConcave`), global saddle points (`IsSaddlePoint` bridged to `IsSaddlePointOn`), saddle operator `saddleOp`, squared-gradient Hamiltonian `hamiltonian`, `R`-smoothness (`IsSmoothSaddle`), Rockafellar monotonicity of `saddleOp`, stationarity characterization of saddle points, single-valued `ρ`-comonotonicity (`IsComonotone` bridged to `IsCocoercive`, `IsMonotoneOperator`, and `MonotoneOperator.IsSetCohypomonotone`), Cauchy–Schwarz `(1 + δ)` squared-norm inequality, moving-anchor weights `cSeq` with positive limit `cInf`, and exact properties of the planar benchmark functions `almostBilinear` and `negComonotoneQuad` (Sections 1, 2.3, and the Numerical Experiments section).
  - General EAG parameter sequences, standard varying-step EAG-V step sizes `α_k → α_∞` for `α₀ ∈ (0, 3 / (4 R))`, the Yoon–Ryu sum-of-squares algebraic step inequality, fixed-anchor EAG-V Lyapunov monotonicity and explicit `O(1 / k^2)` rate, and a counterexample to the literal `‖∇ G(z^k)‖²` typography (Section 3).
  - Moving-anchor EAG-V iterates, fixed-anchor recovery at `γ = 0`, Lyapunov monotonicity, explicit `O(1 / k^2)` rate (`maEagv_convergence_rate`, `maEagv_nonvacuity_almostBilinear`), and Section 4.1 negative-`γ_k` quasi-monotonicity, shifted Lyapunov monotonicity, repaired `O(1 / k^2)` rate, and a rational refutation of literal unshifted Lyapunov monotonicity (Section 4).
  - Moving-anchor Fast ExtraGradient (FEG) iterates, fixed-anchor recovery at `γ = 0`, full Lyapunov monotonicity at `k = 0` and `k ≥ 1` (with `- ρ_{k+1}` index repair, closed endpoint `α_k ≤ 1 / R_k`, `R_0^2` in `A_0`, and counterexample to literal `- ρ_k`), explicit `O(1 / k^2)` rate for `-1 / (2 R) < ρ`, negative-`γ_k` quasi-monotonicity, repaired `O(1 / k^2)` rate, exact rational counterexample to unshifted monotonicity, and nonconvex-nonconcave negative-comonotone benchmark instantiation (Section 5 & Numerical Experiments).
  - Relational proximal moving-anchor EAG-V and FEG trajectories (`IsProxMaEagvTrajectory`, `IsProxMaFegTrajectory`) under arbitrary `IsMonotoneOperator H` on general inner product spaces, single-valued Hilbert-space proximal resolvent `proximalStepOp` realizing `(I + t H)⁻¹` via `MonotoneOperator.resolvent`, exact recovery of `maEagvIter` and `maFegIter` at `t = 0`, modified (proximal) EAG-V and modified FEG algorithms unified directly with `maEagvLyapunov` and `maFegLyapunov`, explicit `O(1 / k^2)` rates (including self-operator preconditioning `H = G`), and strictly positive proximal-parameter (`t_k = 1`) non-vacuity witnesses (commented-out Section 6 in `main.tex`, lines 606–691).
- **Numerical experiments outside formal theorem scope**:
  - Empirical plots in the Numerical Experiments section (compiled as Section 6 in the PDF, written as §7 in `main.tex`, Figures 1–6, running 2,000–20,000 numerical iterations on planar examples and the 2500×500 simplex game) lie outside formal theorem scope; all analytical properties of the explicit planar benchmark objectives `almostBilinear` and `negComonotoneQuad` are formally proved.

## Section-to-Module Mapping

| Paper Section (`arXiv:2308.12359v3`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2308_12359/` | Re-exports all seven modules below |
| §1, §2.3 Preliminaries & Numerical Benchmarks (compiled §6 / `main.tex` §7) | `Papers/arxiv_2308_12359/Preliminaries.lean` | `IsConvexConcave`, `IsSaddlePoint`, `saddleOp`, `hamiltonian`, `IsSmoothSaddle`, `IsComonotone`, `cSeq`, `cInf`, `anchorGamma`, `almostBilinear`, `negComonotoneQuad` |
| §3 Original Algorithm, EAG-V (Theorem 3.1, Lemma 3.2) | `Papers/arxiv_2308_12359/FixedAnchorEAG.lean` | `eagvAlpha`, `eagvAlphaInf`, `yoonRyu_sos_step_nonneg`, `eagvFixedIter`, `eagFixedLyapunov_antitone`, `eagvFixedIter_convergence_rate`, `hamiltonian_eagvFixedIter_le`, `not_norm_fderiv_saddleOp_sq_le_eagv_bound` |
| §4 EAG-V with moving anchor & §4.1 `-γ_k` (Lemma 4.1, Theorem 4.2, Lemma 4.3) | `Papers/arxiv_2308_12359/MovingAnchorEAGV.lean` | `maEagvIter`, `maEagvAnchor`, `maEagvLyapunov_antitone`, `maEagv_convergence_rate`, `maEagv_nonvacuity_almostBilinear`, `maEagvNeg_lyapunov_step_bound`, `maEagvNeg_shiftedLyapunov_antitone`, `maEagvNeg_convergence_rate`, `not_antitone_maEagvLyapunov_negGamma` |
| §5 Moving anchor FEG (Remarks 5.1–5.3, Lemma 5.4, Theorem 5.5) | `Papers/arxiv_2308_12359/MovingAnchorFEG.lean` | `maFegIter`, `maFegAnchor`, `maFegLyapunov_succ_le`, `antitone_maFegLyapunov`, `not_antitone_maFegLyapunov_literal_rho`, `maFegStdIter`, `maFeg_convergence_rate`, `maFeg_saddle_convergence_rate` |
| §5 Lemma 5.6 (`-γ_k` FEG) & Nonconvex Benchmark (compiled §6 / `main.tex` §7) | `Papers/arxiv_2308_12359/MovingAnchorFEGNeg.lean` | `fegNegGamma`, `maFegNegIter`, `maFegNegLyapunov_succ_le`, `antitone_maFegNegLyapunov_sub_sum`, `maFegNeg_convergence_rate`, `not_antitone_maFegLyapunov_negGamma`, `maFeg_negComonotoneQuad_benchmark` |
| §6.1 Modified (proximal) EAG-V with moving anchor (commented out in `main.tex`) | `Papers/arxiv_2308_12359/ProximalMovingAnchor.lean` | `proximalStepOp`, `proximalStepOp_spec`, `proxAnchorStep`, `proxMaEagvIter`, `proxMaEagvIter_zero_t_eq_maEagvIter`, `IsProxMaEagvTrajectory`, `proxMaEagvRel_lyapunov_antitone`, `proxMaEagvRel_convergence_rate`, `proxMaEagvLyapunov_antitone`, `proxMaEagv_convergence_rate`, `proxMaEagv_self_operator_convergence_rate`, `proxMaEagv_witness_satisfies_hypotheses` |
| §6.2 Modified (proximal) FEG with moving anchor (commented out in `main.tex`) | `Papers/arxiv_2308_12359/ProximalMovingAnchorFEG.lean` | `proxMaFegIter`, `proxMaFegStdIter`, `proxMaFegIter_zero_t_eq_maFegIter`, `proxMaFegStdIter_zero_t_eq_maFegStdIter`, `IsProxMaFegTrajectory`, `proxMaFegRel_lyapunov_antitone`, `proxMaFegRel_convergence_rate`, `proxMaFegLyapunov_antitone`, `proxMaFeg_convergence_rate`, `proxMaFeg_saddle_convergence_rate`, `proxMaFeg_witness_satisfies_hypotheses` |

See `## Formalization Notes` for formalization notes and statement discrepancies documented during formalization of `arXiv:2308.12359v3` (`math.OC`, updated 2025-06-03).
