# Nash equilibria for relative investors with (non)linear price impact

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Lean Umbrella**: `Papers.arxiv_2303_18161` (`Papers/arxiv_2303_18161/`)

## Formalization Notes

The notes below record the statement discrepancies observed while formalizing Nicole Bäuerle and Tamara Göll, *"Nash equilibria for relative investors with (non)linear price impact"* (`arXiv:2303.18161v2`, source file `revision.tex`, published in *Mathematics and Financial Economics*, 2024). Throughout, all theorem labels follow the compiled numbering induced by `\newtheorem` sharing the `theorem` counter within each section.

---

### 1. Admissibility Class in Lemma 3.2 and Theorem 3.3 (Section 3.1)

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), lines 207–210 ($\mathcal{A}$), lines 306–311 (`Lemma 3.2`), and lines 354–360 (`Theorem 3.3`).
- **Note**: In Section 2, the admissible strategy class $\mathcal{A}$ (`IsAdmissibleStrategy`) is defined solely by progressive measurability (predictability) and $\mathbb{P}$-a.s. square integrability $\int_0^T \pi_t^2\,\mathrm{d}t < \infty$. Over unrestricted $\mathcal{A}$, `Lemma 3.2` and `Theorem 3.3` hold when $\alpha < 0$, because the negative quadratic drift term $(\alpha/n)\varphi_t^2$ stabilizes unbounded strategies. However, whenever $\alpha \ge 0$, the stochastic integral $\int_0^T \varphi_t\,\mathrm{d}W_t$ can achieve arbitrarily large positive values $\mathbb{P}$-a.s. via dyadic doubling strategies in $\mathcal{A}$ while $(\alpha/n)\int_0^T \varphi_t^2\,\mathrm{d}t$ provides a quadratic drift floor, yielding strictly higher CARA expected utility than any constant strategy (and in particular exceeding the candidate equilibrium `caraOptimalProfile`).
- **Lean counterexample**:
  - `Papers.arxiv_2303_18161.caraAux_not_optimal_of_impact_nonneg` (`CaraLinear.lean`) constructs an explicit strategy $\varphi \in \mathrm{IsAdmissibleStrategy}\ M$ strictly beating any constant strategy whenever `0 ≤ M.impact`.
  - `Papers.arxiv_2303_18161.caraOptimalProfile_not_isNashEquilibrium_of_impact_nonneg` (`CaraLinear.lean`) and the concrete $12$-investor glued Wiener market witness `Papers.arxiv_2303_18161.gluedWiener_cara_nash_pos_impact` (`CaraLinear.lean`, $\alpha = 0.002 \in (0, 0.06)$) show that `caraOptimalProfile M Prm` fails to be a Nash equilibrium over unrestricted `IsAdmissibleStrategy M` even when all conditions of `Theorem 3.3` are satisfied.
- **Formalized statement**:
  - For $\alpha < 0$, `Papers.arxiv_2303_18161.caraAux_optimal_of_impact_neg`, `Papers.arxiv_2303_18161.caraAux_unique_of_impact_neg`, and `Papers.arxiv_2303_18161.caraOptimalProfile_isNashEquilibrium_of_impact_neg` prove `Lemma 3.2` and `Theorem 3.3` unconditionally over all `IsAdmissibleStrategy M`.
  - Across the full parameter range $0 < n\sigma^2 - 2\delta_i\alpha$ (including $\alpha \ge 0$), restricting admissibility to strategies with finite exponential quadratic-variation moments `IsExpQuadVarAdmissible M` (which includes all bounded strategies `IsBoundedStrategy` and `IsGlobalBoundedStrategy`) restores `Lemma 3.2` and `Theorem 3.3` via Novikov's condition: `Papers.arxiv_2303_18161.caraAux_optimal_of_expQuadVarAdmissible`, `Papers.arxiv_2303_18161.caraAux_unique_of_expQuadVarAdmissible`, `Papers.arxiv_2303_18161.caraOptimalProfile_isNashEquilibrium_of_expQuadVarAdmissible`, and `Papers.arxiv_2303_18161.caraOptimalProfile_isNashEquilibrium_of_bounded`.

---

### 2. Equilibrium Stock Drift Formula in Section 3.2

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), Section 3.2, lines 414–417 (unnumbered display equation following the equilibrium mean display at lines 411–413).
- **Note**: Line 416 prints
  $$\mu + \frac{\alpha}{n}\sum_{j=1}^n \pi^{j,*} = \mu \cdot \frac{\hat{s}(\alpha) - \hat{\theta}}{1 - \hat{s}(\alpha)}.$$
  By lines 410–413, the right-hand side equals only the excess drift $\frac{\alpha}{n}\sum_{j=1}^n \pi^{j,*}$. Adding the baseline drift $\mu$ produces
  $$\mu + \frac{\alpha}{n}\sum_{j=1}^n \pi^{j,*} = \mu \cdot \frac{1 - \hat{\theta}}{1 - \hat{s}(\alpha)}.$$
  The comparison with $\mu$ in lines 418–419 holds for the full equilibrium drift (whose excess over $\mu$ is $\mu \cdot \frac{\hat{s}(\alpha) - \hat{\theta}}{1 - \hat{s}(\alpha)}$), and the four-point stock-price monotonicity ordering in lines 419–422 also holds verbatim.
- **Lean counterexample**: `Papers.arxiv_2303_18161.caraEquilibriumDrift_ne_printed_excess` (`CaraStockPrice.lean`) proves on a $12$-investor glued Wiener market with $\mu = 0.03 > 0$ and $\alpha = 0$ that `caraEquilibriumDrift M Prm = 0.03 ≠ 0`, whereas the printed formula evaluates to $0$.
- **Formalized statement**: `Papers.arxiv_2303_18161.caraEquilibriumDrift_eq` and `Papers.arxiv_2303_18161.caraEquilibriumDrift_sub_drift` (`CaraStockPrice.lean`) establish both the exact full equilibrium drift $\mu \cdot (1 - \hat{\theta}) / (1 - \hat{s}(\alpha))$ and the excess-drift identity $\mathrm{caraEquilibriumDrift}\ M\ \mathrm{Prm} - \mu = \mu \cdot (\hat{s}(\alpha) - \hat{\theta}) / (1 - \hat{s}(\alpha))$, yielding `Papers.arxiv_2303_18161.caraEquilibriumDrift_gt_drift_iff`, `Papers.arxiv_2303_18161.caraEquilibriumDrift_lt_drift_iff`, and `Papers.arxiv_2303_18161.stockPrice_caraOptimal_ordering`.

---

### 3. Multi-Agent Condition $n \ge 2$ for $1 < \hat{s}(\alpha_{\max})$ in Section 3.2

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), Section 3.2, line 401.
- **Note**: Line 401 asserts $\hat{s}(\alpha_{\max}) > 1$ to deduce the existence of a unique critical value $\alpha_0 \in (0, \alpha_{\max})$ with $\hat{s}(\alpha_0) = 1$. In the single-investor boundary case $n = 1$ (where the sum over $j \neq i$ is empty), $\alpha_{\max} = \sigma^2 / (2\delta_1)$ gives
  $$\hat{s}(\alpha_{\max}) = \frac{\alpha_{\max}\delta_1}{(1+\theta_1)(\sigma^2 - \delta_1\alpha_{\max})} + \frac{\theta_1}{1+\theta_1} = \frac{1}{1+\theta_1} + \frac{\theta_1}{1+\theta_1} = 1,$$
  so strict monotonicity gives $\hat{s}(\alpha) < 1$ on $(-\infty, \alpha_{\max})$ and there is no root $\alpha_0 \in (0, \alpha_{\max})$. The strict inequality $1 < \hat{s}(\alpha_{\max})$ holds whenever $n \ge 2$.
- **Lean counterexample**: `Papers.arxiv_2303_18161.caraHatS_alphaMax_of_one` (`CaraSensitivity.lean`), `Papers.arxiv_2303_18161.caraHatS_lt_one_of_one` (`CaraSensitivity.lean`), and the glued Wiener market witness `Papers.arxiv_2303_18161.gluedWiener_cara_oneAgent_hatS_le_one` (`CaraStockPrice.lean`, $n = 1$, $\mu = 0.03$, $\sigma = 0.2$, $\delta_1 = 1$, $\theta_1 = 1/2$) prove $\hat{s}(\alpha_{\max}) = 1$, $\hat{s}(\alpha) < 1$ for all $\alpha < \alpha_{\max}$, and nonexistence of $\alpha_0 \in (0, \alpha_{\max})$ with $\hat{s}(\alpha_0) = 1$.
- **Formalized statement**: `Papers.arxiv_2303_18161.one_lt_caraHatS_alphaMax` and `Papers.arxiv_2303_18161.existsUnique_caraCriticalAlpha` (`CaraSensitivity.lean`) establish $1 < \hat{s}(\alpha_{\max})$ and the existence and uniqueness of $\alpha_0 \in (0, \alpha_{\max})$ under `2 ≤ n` (for arbitrary `Prm : RelativeInvestorParams n` and `σ ≠ 0`), while `Papers.arxiv_2303_18161.caraOptimalStrategy_strictMonoOn_Iio_of_one` covers the $n = 1$ case on $(-\infty, \alpha_{\max})$.

---

### 4. Admissibility Class in Proposition 4.2 (Section 4)

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), lines 515–541 (`Proposition 4.2`).
- **Note**: `Proposition 4.2` states that for continuous sublinear $g$, the constant strategy $\pi_t^i \equiv a^*$ is optimal in problem (4.1) over unrestricted $\mathcal{A}$ (`IsAdmissibleStrategy`). In the proof (lines 520–541), a Girsanov change of measure is first applied under an explicit boundedness restriction $|\pi_t^i| \le K$, and line 540 concludes: *"Since the maximizing point is not at the boundary, the assumption of bounded policies is no restriction."* However, boundedness is required for the Radon–Nikodym exponential to be a true $\mathbb{P}$-martingale; for every continuous monotone price-impact function $g$ (including every sublinear continuous increasing $g$ satisfying $g(0) = 0$), an unbounded sign-adapted dyadic doubling strategy in $\mathcal{A}$ achieves strictly higher CARA expected utility than every constant strategy.
- **Lean counterexample**: `Papers.arxiv_2303_18161.nonlinearCara_not_optimal_of_sublinear_admissible` (`CaraNonlinear.lean`) and the concrete two-agent signed-power witness `Papers.arxiv_2303_18161.gluedWiener_example44_sublinear_half` (`CaraNonlinearExamples.lean`, $\gamma = 1/2$) construct a process $\pi_i \in \mathrm{IsAdmissibleStrategy}\ M$ strictly outperforming every constant strategy (including $a^*$) over unrestricted $\mathcal{A}$.
- **Formalized statement**: `Papers.arxiv_2303_18161.nonlinearCara_optimal_of_sublinear_expQuadVarAdmissible` and `Papers.arxiv_2303_18161.nonlinearCara_optimal_of_sublinear_bounded` (`CaraNonlinear.lean`) prove optimality of `fun _ _ ↦ aStar` across all strategies in `IsExpQuadVarAdmissible M`, `IsBoundedStrategy M` (matching the first step of the proof), and `IsGlobalBoundedStrategy M`.

---

### 5. Multiplicity of Global Maxima in Remark 4.3 (Section 4)

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), Section 4, lines 545–547 (`Remark 4.3`).
- **Note**: `Remark 4.3` states that the structure of the pointwise objective (4.2),
  $$a \mapsto \Big(a - \frac{\theta_i}{n}\sum_{j \neq i}\pi^j\Big)\big(\mu + \widetilde{g}(a)\big) - \frac{\sigma^2}{2\delta_i}\Big(a - \frac{\theta_i}{n}\sum_{j \neq i}\pi^j\Big)^2,$$
  implies that there exist at least one and at most two global maxima under the standing assumptions of Section 4 ($g : \mathbb{R} \to \mathbb{R}$ strictly increasing, continuous, $g(0) = 0$, and sublinear $\lim_{x \to \pm\infty} g(x)/x = 0$). Because a continuous strictly increasing bounded function can interpolate between chosen values at finitely many points while staying strictly below the corresponding parabola elsewhere, three (or more) global maxima can occur while preserving strict monotonicity, continuity, $g(0) = 0$, and boundedness (hence sublinearity).
- **Lean counterexample**: `Papers.arxiv_2303_18161.threeMaxImpact`, `Papers.arxiv_2303_18161.exists_strictMono_sublinear_three_global_maxima` ($n = 1$), and `Papers.arxiv_2303_18161.exists_twoAgent_strictMono_sublinear_three_global_maxima` ($n = 2$, positive concern weight $\theta_j = 1/2$, `CaraNonlinearExamples.lean`) construct an explicit continuous, strictly increasing, bounded function vanishing at $0$ on a concrete glued Wiener market for which `nonlinearCaraAuxObj` attains its global maximum $1$ at three distinct points $a \in \{2, 3, 4\}$.
- **Formalized statement**: The existence of at least one finite global maximizer holds unconditionally under continuity and sublinearity and is formalized in `Papers.arxiv_2303_18161.nonlinearCaraAuxObj_exists_max` (`CaraNonlinear.lean`).

---

### 6. Admissibility Class in Theorem 5.1 (Section 5)

- **Source location**: `revision.tex` (`arXiv:2303.18161v2`), lines 606–618 (`Theorem 5.1`).
- **Note**: `Theorem 5.1` states that under conditions (a)–(c) (including $n\sigma^2 - 2\delta_i\alpha > 0$), the constant profile $\pi^{i,*}$ is the unique constant Nash equilibrium over unrestricted $\mathcal{A}$ (`IsAdmissibleStrategy`). Because CRRA relative wealth involves $\left(X_T^{i,\pi^i}\right)^{(\delta_i - 1)/\delta_i}$ with exponent $p_i = (\delta_i - 1)/\delta_i$, the effective quadratic coefficient multiplying $\int_0^T (\pi_t^i)^2\,\mathrm{d}t$ inside the exponential under the Girsanov measure $\mathbb{Q}$ is $p_i(\alpha/n - \sigma^2/2)$:
  - When $\delta_i \ge 1$ or $2\alpha < n\sigma^2$, `Theorem 5.1` holds unconditionally over all unrestricted $\pi^i \in \mathcal{A}$ (`IsAdmissibleStrategy`).
  - When some investor satisfies $0 < \delta_i < 1$ and $n\sigma^2 \le 2\alpha$ (which is jointly compatible with (a)–(c), e.g., $n = 2$, $\sigma = 0.2$, $\alpha = 0.05$, $\delta_1 = \delta_2 = 1/2$, $\theta_1 = \theta_2 = 1/2$), the exponent $p_i$ is negative and $\alpha/n - \sigma^2/2 \ge 0$, so a doubling strategy in $\mathcal{A}$ driven by the Girsanov Brownian motion $W^{\mathbb{Q}}$ makes $p_i \cdot \mathrm{log\text{-}wealth}$ unboundedly negative $\mathbb{P}$-a.s., strictly beating every constant strategy in expected power utility.
- **Lean counterexample**:
  - `Papers.arxiv_2303_18161.crraBestResponse_not_optimal_of_admissible` (`CrraBestResponse.lean`) and `Papers.arxiv_2303_18161.crraOptimalProfile_not_isNashEquilibrium_of_admissible` (`CrraLinear.lean`) construct an explicit Girsanov doubling deviation in `IsAdmissibleStrategy M` whenever $\delta_i < 1$ and $n\sigma^2 \le 2\alpha$.
  - `Papers.arxiv_2303_18161.gluedWiener_crra_separation` (`CrraLinear.lean`) instantiates a concrete $2$-agent glued Wiener market satisfying all hypotheses (a)–(c) of `Theorem 5.1` where `crraOptimalProfile` is a Nash equilibrium over `IsExpQuadVarAdmissible` while failing over unrestricted `IsAdmissibleStrategy`.
- **Formalized statement**:
  - Over `IsExpQuadVarAdmissible M` and bounded strategies (`IsBoundedStrategy M`, `IsGlobalBoundedStrategy M`), `Papers.arxiv_2303_18161.crraOptimalProfile_isNashEquilibrium_of_expQuadVarAdmissible`, `Papers.arxiv_2303_18161.crraOptimalProfile_isNashEquilibrium_of_bounded`, and `Papers.arxiv_2303_18161.crraOptimalProfile_unique_constant_nash` (`CrraLinear.lean`) establish `Theorem 5.1` for all $\delta_i > 0$ satisfying (a)–(c).
  - Over unrestricted `IsAdmissibleStrategy M`, `Papers.arxiv_2303_18161.crraOptimalProfile_isNashEquilibrium_of_admissible` (`CrraLinear.lean`) establishes `Theorem 5.1` under the exact necessary and sufficient regime condition $\forall i,\, 1 \le \delta_i \lor 2\alpha < n\sigma^2$.

## Source & Attribution

- **Title**: *Nash equilibria for relative investors with (non)linear price impact*
- **Author(s)**: Nicole Bäuerle, Tamara Göll
- **Copyright**: Copyright © 2023 Nicole Bäuerle, Tamara Göll (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.18161 (`arXiv:2303.18161v2`, staged LaTeX file `revision.tex`); DOI: https://doi.org/10.1007/s11579-024-00356-0; Bäuerle, N., Göll, T., *Mathematics and Financial Economics* (2024).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers.arxiv_2303_18161` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.

Every formalizable theorem, proposition, lemma, definition, remark, and analytical benchmark example in the compiled source is formalized on canonical continuous-time Brownian filtration and stochastic-integral carriers inside `namespace Papers.arxiv_2303_18161`, instantiated concretely on the glued infinite-product Wiener path space (`ℕ → C(unitInterval, ℝ)` with `stdWienerInfinitePi`). Because the paper's numerical Figures 1–3 and Example 4.4 curve over $\gamma \in (0, 1]$ rely on numerical root finding rather than closed-form nonlinear equilibrium existence, the formalization proves the exact algebraic/analytical parameter conditions, critical-impact localizations, monotonicity/sign-flip characterizations, and canonical glued-Wiener Nash equilibrium and separation witnesses at the paper's parameter values rather than plotting figures or solving general nonlinear fixed-point equations numerically.

During formalization, six statement discrepancies were identified in the compiled text (regarding admissibility restrictions ruling out doubling strategies, an algebraic omission of the baseline drift term in the Section 3.2 equilibrium drift display, the $n \ge 2$ condition for $1 < \hat{s}(\alpha_{\max})$, and the maximum multiplicity of optima in Remark 4.3). Each discrepancy is documented with a compiling counterexample on canonical Wiener space and a sharp amended theorem in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section / Result | Lean Module(s) |
|:--- |:--- |
| Section 2: Price-impact market, admissible strategies $\mathcal{A}$, stock SDE (2.1), canonical Wiener markets | [`Defs.lean`](Papers/arxiv_2303_18161/Defs.lean), [`WienerMarket.lean`](Papers/arxiv_2303_18161/WienerMarket.lean), [`MomentTools.lean`](Papers/arxiv_2303_18161/MomentTools.lean), [`StochasticTools.lean`](Papers/arxiv_2303_18161/StochasticTools.lean), [`DoublingTools.lean`](Papers/arxiv_2303_18161/DoublingTools.lean) |
| Section 3 (Definition 3.1): General Nash equilibrium (`GameTheory.IsNashEquilibriumOn`) | [`Defs.lean`](Papers/arxiv_2303_18161/Defs.lean) (`PaperLib.Optimization.GameTheory.Basic`) |
| Section 3.1 (Lemma 3.2): Auxiliary CARA optimization problem (unconditional for $\alpha < 0$; over `IsExpQuadVarAdmissible` / bounded strategies for $0 < n\sigma^2 - 2\delta_i\alpha$; doubling separation for $0 \le \alpha$) | [`CaraLinear.lean`](Papers/arxiv_2303_18161/CaraLinear.lean) |
| Section 3.1 (Theorem 3.3, Remark 3.4): Constant CARA Nash equilibrium, uniqueness, nonexistence at critical $\alpha_0$, and special cases ($\alpha = 0$, $\theta = 0$) | [`CaraLinear.lean`](Papers/arxiv_2303_18161/CaraLinear.lean) |
| Section 3.2 (Figure 1): Comparative statics of $\hat{s}(\alpha)$, critical $\alpha_0$ ($n \ge 2$ vs. $n = 1$), $\pi^{i,*}$ monotonicity/sign flips, repaired equilibrium drift, stock-price ordering | [`CaraSensitivity.lean`](Papers/arxiv_2303_18161/CaraSensitivity.lean), [`CaraStockPrice.lean`](Papers/arxiv_2303_18161/CaraStockPrice.lean) |
| Section 4 (Proposition 4.1, Proposition 4.2): Nonlinear CARA utility — superlinear nonexistence, sublinear drift integrability, finite maximizer, and Girsanov optimality over `IsExpQuadVarAdmissible` / bounded strategies, doubling separation | [`CaraNonlinear.lean`](Papers/arxiv_2303_18161/CaraNonlinear.lean) |
| Section 4 (Remark 4.3; Example 4.4, Figure 2): Three-maxima counterexample ($n = 1$ and $n = 2$) for Remark 4.3; signed-power price impact, $\gamma = 1/2$ sublinear witness, $\gamma = 1$ baseline ($0 < \pi^{1,*} < \pi^{2,*}$), and cubic witness for Example 4.4 | [`CaraNonlinearExamples.lean`](Papers/arxiv_2303_18161/CaraNonlinearExamples.lean) |
| Section 5 (Theorem 5.1, Remark 5.2, Figure 3): CRRA best-response verification (log and power, regime characterization and Girsanov doubling separation), constant CRRA Nash equilibrium, $\alpha = 0$ and $\theta = 0$ special cases, Figure 3 $\alpha_0$ sensitivity | [`CrraBestResponse.lean`](Papers/arxiv_2303_18161/CrraBestResponse.lean), [`CrraLinear.lean`](Papers/arxiv_2303_18161/CrraLinear.lean), [`CrraSensitivity.lean`](Papers/arxiv_2303_18161/CrraSensitivity.lean) |

## Building and Checking

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2303_18161'
lake exe axioms --module 'Papers.arxiv_2303_18161'
```
