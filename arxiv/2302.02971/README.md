# U-Clip: On-Average Unbiased Stochastic Gradient Clipping (`arXiv:2302.02971v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *U-Clip: On-Average Unbiased Stochastic Gradient Clipping* by Bryn Elesedy and Marcus Hutter (`arXiv:2302.02971v1`), verified completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope & Overview

This formalization covers all definitions, motivational counterexamples, lemmas, propositions, theorems, corollaries, and remarks in Sections 1–2 and Appendix B of `arXiv:2302.02971v1` (empirical neural-network training plots and tables in Section 3 and Appendices C–E are outside the formal mathematical scope):

- **Algorithm 1 & On-Average Unbiasedness** (`Papers/arxiv-2302.02971/Defs.lean`): coordinate-wise and Euclidean norm clipping (`coordClip`, `vecCoordClip`, `vecCoordClipConst`, `normClip`), the 1-indexed U-Clip carry buffer and SGD rollout (`scalarUClipCarry`, `uClipCarry`, `uClipUpdate`, `uClipSGDIterate`, Algorithm 1), carry unrolling (`uClipCarry_eq_sum`), average cumulative bias (`avgBias`), and on-average unbiasedness whenever $\mathbb{E}[\|\Delta_t\|] / t \to 0$ (`tendsto_norm_avgBias_zero`).
- **Clipping Bias & Subgradient Aliasing Counterexamples** (`Papers/arxiv-2302.02971/Examples.lean`): Section 1.1 quadratic stationary-region bias (`main.tex:287-298`, Chen et al. 2020, Example 2) contrasted with the two-step U-Clip carry buffer, and stochastic subgradient aliasing (`main.tex:300-345`) shifting the minimizer from $x = 1/4$ to $x = -1$.
- **Gradient Transformation Regret Lemma** (`Papers/arxiv-2302.02971/GradientTransformation.lean`): Lemma 2.3 (`main.tex:548-620`, Appendix B.3 `main.tex:1235-1376`) in expectation (`gradTransform_expected_regret_le`) and high probability (`gradTransform_highProb_regret_le_sqrt_log`, `gradTransform_highProb_regret_le`), together with the remarks on unbounded carry with zero regret (`exists_unbounded_carry_zero_regret`) and asymptotic convergence under sublinear carry (`tendsto_expected_regret_zero_of_sublinear_carry`).
- **Component-Wise and Adaptive Carry Bounds** (`Papers/arxiv-2302.02971/CarryBounds.lean`): backward last-crossing partition (`scalarUClipCarry_last_nonpos_crossing`, `carryCrossingEvent`), Proposition 2.4 (`prop_carry_bounded_tail`, `prop_carry_bounded_expectation`), Corollary 2.5 (`cor_carry_bounded_tail`, `cor_carry_bounded_highProb`), Proposition 2.6 (`prop_adaptive_clipping_highProb`, `prop_adaptive_clipping_expectation`), and Remark 2.7 on proportional adaptive clipping (`propAdaptiveClip_margin_cube_le`, `iInf_gap_eq_zero_of_iInf_subgrad_norm_eq_zero`).
- **Expected Average Regret Convergence Theorems** (`Papers/arxiv-2302.02971/Convergence.lean`): Theorem B.1 (`thm_uclip_convergence`), Theorem 2.1 (`thm_uclip_convergence_simple`), Theorem 2.2 (`thm_adaptive_clipping`), and a concrete 2D intended-domain joint non-vacuity witness (`exists_uClip_convergence_witness`).

Two minor typographical discrepancies in `arXiv:2302.02971v1` (`main.tex:613` and `main.tex:730`) are documented with compiling counterexamples and amended statements in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2302_02971/`](Papers/arxiv_2302_02971/) | Root export umbrella importing all formalization modules |
| [`Papers/arxiv-2302.02971/Defs.lean`](Papers/arxiv_2302_02971/Defs.lean) | Clipping operators, U-Clip carry/SGD recursions, unrolling, average bias, regret, and conditional sub-Gaussian predicates |
| [`Papers/arxiv-2302.02971/Examples.lean`](Papers/arxiv_2302_02971/Examples.lean) | Section 1.1 quadratic stationary-region bias and subgradient aliasing counterexamples |
| [`Papers/arxiv-2302.02971/GradientTransformation.lean`](Papers/arxiv_2302_02971/GradientTransformation.lean) | Lemma 2.3 (expectation and high-probability regret bounds), post-lemma remarks, and `main.tex:613` counterexample |
| [`Papers/arxiv-2302.02971/CarryBounds.lean`](Papers/arxiv_2302_02971/CarryBounds.lean) | Propositions 2.4 & 2.6, Corollary 2.5 (with `main.tex:730` counterexample), and Remark 2.7 |
| [`Papers/arxiv-2302.02971/Convergence.lean`](Papers/arxiv_2302_02971/Convergence.lean) | Theorems B.1, 2.1, and 2.2 ($O(T^{-1/2})$ expected regret bounds) and joint non-vacuity witness |
| `## Formalization Notes` | Formalization notes and counterexample references for `arXiv:2302.02971v1` |

## Formalization Notes

The notes below record two minor typographical discrepancies in the compiled LaTeX source of Bryn Elesedy and Marcus Hutter, *U-Clip: On-Average Unbiased Stochastic Gradient Clipping* (`arXiv:2302.02971v1`, `main.tex`), along with their amended statements and compiling counterexamples.

### 1. Missing `+` Sign in Lemma 2.3, Item 2 (`main.tex:613`)

- **Location**: `main.tex`, line 613 (single-column `\else` branch of `\gtlemma`, Lemma 2.3).
- **Note**: The single-column display omits the `+` sign between the final two terms, printing
  $$R_T \le \frac{2\eta D_{T+1}}{T}\sum_{t=1}^T \Gamma_t + \frac{\eta}{2T}\sum_{t=1}^T \Gamma_t^2 + \frac{1}{2\eta T}\|x_1 - x_*\|^2 + \frac{D_{T+1}}{T}\|x_1 - x_*\|\frac{\sqrt{2}R\sigma}{\sqrt{T}}\log(2/\delta),$$
  multiplying $\frac{D_{T+1}}{T}\|x_1 - x_*\|$ by $\frac{\sqrt{2}R\sigma}{\sqrt{T}}\log(2/\delta)$ rather than adding them (compare the two-column display at `main.tex:605-606`, where the `+` sign is present, and the proof at `main.tex:1336-1375`, which bounds the carry-offset terms and the noise sum separately). When $D_{T+1} = 0$ and $\sigma > 0$, the product vanishes while the noise term remains nonzero.
- **Counterexample**: `Papers.arxiv_2302_02971.exists_counterexample_gtlemma_item2_missing_plus` in `Papers/arxiv-2302.02971/GradientTransformation.lean` constructs an explicit 5-outcome uniform probability space (`Fin 5`) with $T = 1$, $\eta = 10$, $D_t = 0$, $\Gamma_t = 0$, $R = 1$, $\sigma = 5/2$, and $\delta = 1/5$, satisfying every hypothesis of Lemma 2.3(2) while the printed product bound fails on all 5 outcomes (probability $0 < 4/5 = 1 - \delta$).
- **Amended formalization**: `Papers.arxiv_2302_02971.gradTransform_highProb_regret_le_sqrt_log` (sharp $\sqrt{\log(2/\delta)}$ Hoeffding scaling) and `Papers.arxiv_2302_02971.gradTransform_highProb_regret_le` (recovering the $\log(2/\delta)$ scaling for $0 < \delta \le 2$ via $\sqrt{u} \le u$ for $u \ge 1$) in `Papers/arxiv-2302.02971/GradientTransformation.lean`.

### 2. Prefactor $G^2 / \alpha^2$ Instead of $G^2 / \alpha$ in Corollary 2.5 (`main.tex:730`)

- **Location**: `main.tex`, line 730 (Corollary 2.5 following Proposition 2.4).
- **Note**: Setting the simplified tail bound $4 G^2 \alpha^{-2} \exp(-\alpha \epsilon / G^2)$ from `main.tex:725-726` equal to $\delta$ yields $\epsilon = \frac{G^2}{\alpha}\log\left(\frac{4G^2}{\alpha^2\delta}\right)$, whereas `main.tex:730` prints an extra factor of $\alpha^{-1}$ in the leading prefactor:
  $$|\Delta_t| \le \frac{G^2}{\alpha^2}\log\left(\frac{4G^2}{\alpha^2\delta}\right) + 2G.$$
  For $\alpha > 1$, $\frac{G^2}{\alpha^2} < \frac{G^2}{\alpha}$, making the printed bound strictly too small.
- **Counterexample**: `Papers.arxiv_2302_02971.exists_counterexample_cor25_alpha_sq` in `Papers/arxiv-2302.02971/CarryBounds.lean` constructs an explicit 6-coin uniform probability space (`Fin 6 → Bool`, $2^6 = 64$ outcomes) with $G = 100$, $\gamma_s = \gamma_+ = 50$, $\alpha = 50$, $t = 7$, and $\delta = 1/64$, satisfying every hypothesis of Corollary 2.5 while the printed bound $\frac{100^2}{50^2}\log(1024) + 200 < 240$ fails on the two extreme trajectories ($|\Delta_7| = 300$), giving success probability at most $31/32 < 63/64 = 1 - \delta$.
- **Amended formalization**: `Papers.arxiv_2302_02971.cor_carry_bounded_highProb` in `Papers/arxiv-2302.02971/CarryBounds.lean` proves the high-probability bound with the corrected prefactor $\frac{G^2}{\alpha}$.

## Source & Attribution

- **Title**: *U-Clip: On-Average Unbiased Stochastic Gradient Clipping*
- **Author(s)**: Bryn Elesedy, Marcus Hutter
- **Copyright**: Copyright © 2023 Bryn Elesedy, Marcus Hutter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02971 (`arXiv:2302.02971v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
