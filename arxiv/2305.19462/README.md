# Optimized Constellation Design for Two User Binary Sensor Networks Using NOMA

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical model, planar error upper bound, closed-form constellation rotation optimization, and high-SNR asymptotic optimality results from `arXiv:2305.19462v1`.

## Formalization Notes

The notes below record two minor algebraic/boundary discrepancies identified in `TwoUserConstellations.tex` (`arXiv:2305.19462v1`) during formalization, together with the corresponding compiling counterexamples and exact amended statements in `Papers.arxiv_2305_19462`. Neither discrepancy affects the paper's main optimization theorem (Section III-E, Eqs. (14)–(15)) or its overall high-SNR asymptotic optimality conclusion (Section V).

---

### 1. Exponential Sign and Normalization Factor in the Derivative Factorization (Section III-D)

#### Compiled Location
- `TwoUserConstellations.tex`, Section III-D (`Optimizing the Planar Error Bound`), unnumbered displayed equations immediately following Eq. (13) (lines 240–244).

#### Discrepancy Description
To establish $\frac{d}{d\theta} P_e^{\mathrm{ub}}(\theta) < 0$ for $\theta \in (0, \cos^{-1}(\mathrm{pcf}))$ from Eq. (11), the text writes:
$$\begin{aligned}
\frac{d}{d\theta} P_e^{\mathrm{ub}}(\theta)
&= \frac{\sin\theta\sqrt{P_2}}{\sigma}\left((1 - \epsilon_1 - \epsilon_2)e^{-\frac{(\sqrt{P_1} + \sqrt{P_2}\cos(\theta))^2}{N_0}} - (\epsilon_2 - \epsilon_1)e^{-\frac{(\sqrt{P_1} - \sqrt{P_2}\cos(\theta))^2}{N_0}}\right) \\
&= \frac{\sin\theta\sqrt{P_2}}{\sigma} e^{\frac{P_1 + \cos^2(\theta)P_2}{N_0}} \left((1 - \epsilon_1 - \epsilon_2)e^{-\frac{2\cos(\theta)\sqrt{P_1P_2}}{N_0}} - (\epsilon_2 - \epsilon_1)e^{\frac{2\cos(\theta)\sqrt{P_1P_2}}{N_0}}\right).
\end{aligned}$$
Two typographical discrepancies appear in these intermediate expressions:
1. Substituting $f_{\mathcal{N}}(x) = \frac{1}{\sqrt{2\pi}} e^{-x^2/2}$ and $\sigma = \sqrt{N_0/2}$ into Eq. (11) retains the standard normal normalization factor $(2\pi)^{-1/2}$, which is omitted on the right-hand side.
2. Expanding $-\frac{(\sqrt{P_1} \pm \sqrt{P_2}\cos\theta)^2}{N_0} = -\frac{P_1 + P_2\cos^2\theta}{N_0} \mp \frac{2\cos\theta\sqrt{P_1 P_2}}{N_0}$ factors out $\exp\!\left(-\frac{P_1 + \cos^2(\theta)P_2}{N_0}\right)$ with a **negative** exponent rather than $\exp\!\left(+\frac{P_1 + \cos^2(\theta)P_2}{N_0}\right)$.

Because both $(2\pi)^{-1/2} > 0$ and $\exp(-(P_1 + \cos^2(\theta)P_2)/N_0) > 0$, the strict sign conclusion $\frac{d}{d\theta} P_e^{\mathrm{ub}}(\theta) < 0$ on $(0, \cos^{-1}(\mathrm{pcf}))$ and the resulting minimizer $\theta_{\mathrm{ub}}^* = \cos^{-1}(\min\{\mathrm{pcf}, 1\})$ hold unchanged.

#### Lean Counterexample and Repair (`Papers/arxiv_2305_19462/Optimization.lean`)
- **Counterexample**: `erratum_deriv_factor_counterexample` proves that at $\epsilon_1 = 1/10$, $\epsilon_2 = 1/5$, $P_1 = P_2 = N_0 = 1$, and $\theta = \pi/3$, `deriv (planarErrorBound ε₁ ε₂ P₁ P₂ N₀) θ` differs strictly from the printed factored expression.
- **Exact Formula**: `deriv_planarErrorBound_factor` establishes the exact identity
  $$\frac{d}{d\theta} P_e^{\mathrm{ub}}(\theta) = \frac{\sin\theta\sqrt{P_2}}{\sigma\sqrt{2\pi}} \exp\!\left(-\frac{P_1 + P_2\cos^2\theta}{N_0}\right) \left((1 - \epsilon_1 - \epsilon_2)e^{-\frac{2\cos\theta\sqrt{P_1 P_2}}{N_0}} - (\epsilon_2 - \epsilon_1)e^{\frac{2\cos\theta\sqrt{P_1 P_2}}{N_0}}\right).$$

---

### 2. Boundary Behavior at $\theta = 0$ and $P_1 = P_2$ in High-SNR Asymptotic Optimality (Section V-B)

#### Compiled Location
- `TwoUserConstellations.tex`, Section V-B (`Asymptotic Optimality`, lines 348–351).

#### Discrepancy Description
1. **Number of vertical boundary lines at $\theta = 0$ (line 348)**: The text states that at $\theta = 0$, the limiting Voronoi decision boundary consists of three vertical lines $x = -\sqrt{P_2}, 0, +\sqrt{P_2}$. This holds when $P_1 < P_2$ (as in Fig. 3, where $P_1 = 1, P_2 = 2$), since $a_{00}(0) < a_{10}(0) < 0 < a_{01}(0) < a_{11}(0)$. When $P_1 > P_2$, however, $a_{00}(0) < a_{01}(0) < 0 < a_{10}(0) < a_{11}(0)$, so the limiting Voronoi boundary is the single vertical line $x = 0$.
2. **Equal-power collision at $\theta = 0$ and $P_1 = P_2$ (line 350)**: The text states that *"the error probability at any $\theta$ approaches $P(X_1 \neq X) = \epsilon_1$"* as $N_0 \to 0$. When $P_1 = P_2 = P > 0$ and $\theta = 0$, the superimposed constellation points $a_{10}(0) = \sqrt{P} - \sqrt{P} = 0$ and $a_{01}(0) = -\sqrt{P} + \sqrt{P} = 0$ collide at the origin. Whenever $(X_1, X_2) \in \{(1, 0), (0, 1)\}$, the received signal is pure noise $R = Z$ regardless of $X$, forcing every measurable decision region $D_1 \subseteq \mathbb{C}$ and every $N_0 > 0$ to satisfy
   $$P_e(D_1; 0) \ge \frac{\epsilon_1 + \epsilon_2}{2} > \epsilon_1, \qquad \lim_{N_0 \to 0^+} P_e(0) = \frac{\epsilon_1 + \epsilon_2}{2} > \epsilon_1.$$
   For all other parameter regimes — namely every $\theta \in (0, \pi/2]$ (for any $P_1, P_2 > 0$) and also $\theta = 0$ whenever $P_1 \neq P_2$ — the four constellation symbols $a_{lm}(\theta)$ are pairwise distinct and $\lim_{N_0 \to 0^+} P_e(\theta) = \epsilon_1$ holds as stated. Moreover, the headline asymptotic optimality conclusion
   $$\lim_{N_0 \to 0^+} \inf_{\theta \in [0, \pi/2]} P_e(\theta) = \epsilon_1 = \lim_{N_0 \to 0^+} P_e^{\mathrm{ub}}(\theta_{\mathrm{ub}}^*)$$
   holds unconditionally for all $P_1, P_2 > 0$.

#### Lean Counterexamples and Repairs (`Papers/arxiv_2305_19462/HighSNR.lean`)
- **Boundary Case Classification**: `mem_highSNRDecisionRegion1_zero_iff_of_lt` ($P_1 < P_2$: boundaries at $x = -\sqrt{P_2}, 0, \sqrt{P_2}$), `mem_highSNRDecisionRegion1_zero_iff_of_gt` ($P_2 < P_1$: single boundary at $x = 0$), and `mem_highSNRDecisionRegion1_zero_iff_of_eq` ($P_1 = P_2$: half-plane $\mathrm{Re}(r) > \sqrt{P_1}$).
- **Equal-Power Zero-Angle Counterexample**: `erratum_equalPower_zeroAngle_lowerBound` and `erratum_equalPower_zeroAngle_tendsto` prove $P_e(D_1; 0) \ge (\epsilon_1 + \epsilon_2)/2 > \epsilon_1$ for all $N_0 > 0$ and $\lim_{N_0 \to 0^+} P_e(0) = (\epsilon_1 + \epsilon_2)/2$ when $P_1 = P_2 = P > 0$ and $\theta = 0$.
- **Amended High-SNR Limit and Unconditional Asymptotic Optimality**: `tendsto_mlErrorProb_nhdsGT_zero_of_ne` proves $\lim_{N_0 \to 0^+} P_e(\theta) = \epsilon_1$ whenever $\theta \in (0, \pi/2]$ or $P_1 \neq P_2$, and `tendsto_iInf_mlErrorProb_nhdsGT_zero` proves $\lim_{N_0 \to 0^+} \inf_{\theta \in [0, \pi/2]} P_e(\theta) = \epsilon_1$ unconditionally for all $P_1, P_2 > 0$.

## Source & Attribution

- **Title**: *Optimized Constellation Design for Two User Binary Sensor Networks Using NOMA*
- **Author(s)**: Luca Sardellitti, Glen Takahara, Fady Alajaji
- **Copyright**: Copyright © 2023 Luca Sardellitti, Glen Takahara, Fady Alajaji (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19462 (`arXiv:2305.19462v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized Scope**: Covers all analytical definitions, equations, and mathematical claims across Sections II, III, IV (analytical SNR definitions), and V of `arXiv:2305.19462v1`, including two minor statement clarifications documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.
- **Non-Theorem Scope Boundary**: Empirical Monte Carlo simulation runs and numerical table/plot evaluations in Section IV (`Table I` and `Fig. 2`) are experimental simulations rather than mathematical theorems and are not formalized.

## Module Map

| Module | Source Sections | Key Formalized Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2305_19462/`](Papers/arxiv_2305_19462/) | All | Root module exporting all declarations in `Papers.arxiv_2305_19462`. |
| [`SystemModel.lean`](Papers/arxiv_2305_19462/SystemModel.lean) | Sec. II, Sec. III-A (Eqs. 1–3) | Gaussian $Q$-function (`qFunction`), BSC sensor channels (`condSymbolProb`), constellations $\mathcal{C}_1, \mathcal{C}_2(\theta), \mathcal{C}(\theta)$, bivariate Gaussian noise $\mathcal{CN}(0, N_0)$ (`complexGaussianNoise`), ML decoder (`mlDecode`), and hyperbolic-tangent region characterization (`mem_decisionRegion1_iff_tanh`). |
| [`ErrorProbability.lean`](Papers/arxiv_2305_19462/ErrorProbability.lean) | Sec. II, Sec. III-B (Eqs. 2, 4–5) | Constellation sets (`combinedConstellation`), error probability (`decisionErrorProb`, `mlErrorProb`), decision boundary (`decisionBoundary`), symmetry $P_e(\theta) = \Pr(R \in \mathcal{D}_0(\theta) \mid X = 1)$ (`mlErrorProb_eq_cond_true`), ML optimality (`mlErrorProb_le_decisionErrorProb`), and lower bound $\epsilon_1 \le P_e(\theta)$ (`eps1_le_mlErrorProb`). |
| [`PlanarBound.lean`](Papers/arxiv_2305_19462/PlanarBound.lean) | Sec. III-B, Sec. III-C (Eqs. 6–10) | Half-plane regions (`planarDecisionRegion0`, `planarDecisionRegion1`), planar upper bound $P_e(\theta) \le P_e^{\mathrm{ub}}(\theta)$ (`mlErrorProb_le_planarErrorBound`), power-correlation-factor (`pcf`), and existence of planar ML regions at $\theta = \arccos(\min(\mathrm{pcf}, 1))$ (`exists_planar_decisionRegion`). |
| [`Optimization.lean`](Papers/arxiv_2305_19462/Optimization.lean) | Sec. III-D, Sec. III-E (Eqs. 11–15) | Periodicity and evenness of $P_e^{\mathrm{ub}}(\theta)$, derivative formula (`hasDerivAt_planarErrorBound`, `deriv_planarErrorBound_factor`), critical points (`deriv_planarErrorBound_eq_zero_iff`), endpoint inequality $P_e^{\mathrm{ub}}(0) < P_e^{\mathrm{ub}}(\pi)$ (`planarErrorBound_zero_lt_pi`), piecewise monotonicity, global minimizer $\theta_{\mathrm{ub}}^* = \arccos(\min(\mathrm{pcf}, 1))$ (`planarErrorBound_optimalPlanarAngle_le`), and least planar upper bound $P_e^{\mathrm{ub}}(\theta_{\mathrm{ub}}^*) = P_e(\theta_{\mathrm{ub}}^*)$ (`mlErrorProb_optimalPlanarAngle_eq`). |
| [`HighSNR.lean`](Papers/arxiv_2305_19462/HighSNR.lean) | Sec. IV, Sec. V (Eqs. 16–17, Fig. 3) | Geometric SNR (`geometricSNR`, `geometricSNRdB`), high-SNR limits $\lim_{N_0 \to 0^+} \mathrm{pcf} = 0$, $\lim_{N_0 \to 0^+} \theta_{\mathrm{ub}}^* = \pi/2$, and $\lim_{N_0 \to 0^+} P_e^{\mathrm{ub}}(\theta_{\mathrm{ub}}^*) = \epsilon_1$, limiting Voronoi regions (`highSNRDecisionRegion1`), pointwise region convergence, equal-power zero-angle boundary analysis, and unconditional asymptotic optimality $\lim_{N_0 \to 0^+} \inf_{\theta \in [0, \pi/2]} P_e(\theta) = \epsilon_1$ (`tendsto_iInf_mlErrorProb_nhdsGT_zero`). |
