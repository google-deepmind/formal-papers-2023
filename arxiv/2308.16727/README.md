# Formalization of `arXiv:2308.16727`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All discrepancies below refer to the compiled LaTeX text of Muneya Matsui and Toshiro Watanabe, *On convolution closure properties of subexponentiality approaching from densities* (`arXiv:2308.16727`, `main.tex`, lines 1–2148 up to `\end{document}`). All counterexample and amended theorems are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 3 Introductory Remark on Example 2 (`main.tex`, line 656)

- **Source statement**: In the Section 3 introduction (`main.tex:656`, `arXiv:2308.16727`), the text remarks that in Example 2 both $(\mathcal{L} \setminus \mathcal{S}) \cap \mathcal{D}^c$ (by $f$) and $\mathcal{S} \cap \mathcal{D}^c$ (by $g$) are recovered.
- **Note**: In the compiled definition of Example 2 (`main.tex:940–948` and slope display `main.tex:973–985`), $g$ is equal to the non-increasing sequence $w_n = e^{-n} n^{-(3+\varepsilon)}$ on $[a_n, a_{n,3}]$ and interpolates linearly down to $w_{n+1} < w_n$ on $(a_{n,3}, a_{n+1}]$. Hence $g$ is non-increasing on $[0, \infty)$ and therefore lies in $\mathcal{A} \subseteq \mathcal{D}$ rather than $\mathcal{D}^c$ (the commented lines `main.tex:946, 976–979` suggest an earlier draft with a peak on $g$ had been removed). All formal assertions stated in Example 2 itself (`f \in \mathcal{L} \cap \mathcal{S}^c`, `g \in \mathcal{S}`, `f \ast g \in \mathcal{L} \cap \mathcal{S}^c`) remain completely true and are formalized in `Papers.arxiv_2308_16727.example2` and `Papers.arxiv_2308_16727.example2_convolution`.
- **Lean witness & repair**:
  - `Papers.arxiv_2308_16727.antitoneOn_ex2G` (`Example2.lean`): proves `ex2G ε` is antitone on $[0, \infty)$ for $\varepsilon \ge 0$.
  - `Papers.arxiv_2308_16727.isAsymptoticNonIncreasing_ex2G` and `Papers.arxiv_2308_16727.isAlmostDecreasing_ex2G` (`Example2.lean`): prove `ex2G ε ∈ 𝒜` and `ex2G ε ∈ 𝒟`.
  - `Papers.arxiv_2308_16727.example3_fPlus_subexp_not_ald` (`Example3PositiveHalf.lean`): verifies that the positive-half component $f_+ = \mathrm{ex3FPlus}\,\varepsilon$ in Example 3 (`main.tex:1141–1241`) provides a genuine density in $\mathcal{S} \cap \mathcal{D}^c$.

### 2. Tail-Asymptotic Constant in Example 5 (`main.tex`, lines 1439–1441)

- **Source statement**: In Example 5 (`main.tex:1439–1441`, `arXiv:2308.16727`), for the exponential tilts $F(dx) = e^{-\gamma x} f(x)\,dx / \widehat{f}(-\gamma)$ and $G(dx) = e^{-\gamma x} g(x)\,dx / \widehat{g}(-\gamma)$ ($\gamma > 0$) of Example 4's densities ($f = \mathrm{ex2F}\,\varepsilon$, $g$ standard Weibull with $0 < k < 1$), the display writes
  $$\overline{F \ast G}(x) \sim c_1 e^{-\gamma x} (f \ast g)(x) \sim c_1 e^{-\gamma x} f(x) \sim \widehat{f}(\gamma)\,\overline{F}(x).$$
- **Note**:
  1. Literally, the Laplace transform $\widehat{f}(\gamma) = \int_0^\infty e^{\gamma x} f(x)\,dx$ diverges for every $\gamma > 0$ because $f(x) \ge c x^{-1} (\log x)^{-(3+\varepsilon)}$ for large $x$.
  2. Even if $\widehat{f}(\gamma)$ is interpreted (per the commented fragment on `main.tex:1439`) as $\widehat{F}(\gamma) = \int_0^\infty e^{\gamma x} F(dx) = 1 / \widehat{f}(-\gamma)$, the actual normalizing factor connecting the density of $F \ast G$, namely $(f_\gamma \ast g_\gamma)(x) = e^{-\gamma x} (f \ast g)(x) / (\widehat{f}(-\gamma) \widehat{g}(-\gamma))$, to $\overline{F}(x) \sim \gamma^{-1} e^{-\gamma x} f(x) / \widehat{f}(-\gamma)$ is
     $$\widehat{G}(\gamma) = \int_0^\infty e^{\gamma x} G(dx) = \frac{1}{\widehat{g}(-\gamma)},$$
     matching Klüppelberg and Villaseñor (1991, Lemma 1). For sufficiently large $\gamma > 0$, $\widehat{G}(\gamma) < \widehat{F}(\gamma)$, so replacing $\widehat{G}(\gamma)$ with $\widehat{F}(\gamma)$ yields a limit strictly different from $1$.
- **Lean witness & repair**:
  - `Papers.arxiv_2308_16727.not_integrable_exp_mul_ex2F` (`Example4And5.lean`): proves `¬ Integrable (fun x ↦ Real.exp (γ * x) * ex2F ε x) volume` for all $\gamma > 0$ and $\varepsilon \ge 0$.
  - `Papers.arxiv_2308_16727.exists_gamma_measureExpMoment_ne` and `Papers.arxiv_2308_16727.not_tendsto_ex5_with_F_moment` (`Example4And5.lean`): prove there exists $\gamma > 0$ with `measureExpMoment G γ < measureExpMoment F γ`, for which `upperTailProb (F ∗ G) x / (measureExpMoment F γ * upperTailProb F x)` does not tend to $1$.
  - `Papers.arxiv_2308_16727.example5_erratum` (`Example4And5.lean`): combines both counterexample statements.
  - `Papers.arxiv_2308_16727.example5` (`Example4And5.lean`): proves the repaired Example 5 result with $\widehat{G}(\gamma) = \mathrm{measureExpMoment}\,G\,\gamma$ for all $\varepsilon \in (0, 1)$, $k \in (0, 1)$, and $\gamma > 0$.

### 3. Minor Typographical Notes in Compiled Constructions

The following minor typographical slips in the Example 1–3 formulas are corrected transparently in the formalization (`Example1.lean`, `Example2.lean`, `Example3Profiles.lean`, `Example3PositiveHalf.lean`):

- **Initial constant interval in Examples 1 and 2 (`main.tex`, lines 702, 852, 1115)**: printed as $[0, e^{-4}]$, whereas continuity at $a_4 = e^4$ and the stated initial integral $1/16$ in Example 1 require $[0, e^4]$.
- **Point evaluation in Example 3 (`main.tex`, line 1181)**: prints $f_+(a_{n,2}) = e^{-2} n^{-2}$ instead of $e^{-n} n^{-2}$.
- **Insensitivity scale for $f_+$ in Example 3 (`main.tex`, line 1214)**: prints $\alpha(x) = e^{-n} n^{-\delta}$ instead of the growing scale $\alpha(x) = e^n n^{-\delta}$ used on lines 1221 and 1301.
- **Notation and constant slips in Example 3 (`main.tex`, lines 1262, 1299, 1301)**: line 1262 writes $f'(x)$ for $f_+'(x)$, line 1299 writes $2 J_1(x) + J_2(x) \sim g(x)$ omitting the factor $2$ on $g(x)$, and line 1301 writes $f$ for $f_+$.

## Source & Attribution

- **Title**: *On convolution closure properties of subexponentiality approaching from densities*
- **Author(s)**: Muneya Matsui, Toshiro Watanabe
- **Copyright**: Copyright © 2023 Muneya Matsui, Toshiro Watanabe (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16727 (`arXiv:2308.16727v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all compiled definitions, theoretical lemmas, remarks, and explicit counterexample constructions in `main.tex` (lines 1–2148 up to `\end{document}`; lines 2149–2574 appear after `\end{document}` and are excluded).

- All theorems in `Papers.arxiv_2308_16727` and supporting library modules in `PaperLib.Probability.Subexponential` are proved with zero `sorry`s and depend solely on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).
- Two statement discrepancies discovered in the compiled source text—the Section 3 introductory remark on Example 2 (`main.tex:656`) and the printed asymptotic constant in Example 5 (`main.tex:1439–1441`)—together with minor typographical slips in Examples 1–3 are formally verified with counterexamples and repaired in the corresponding theorems; see `## Formalization Notes`.

## Shared Library Prerequisites (`PaperLib`)

General, paper-independent definitions and textbook results on subexponential probability densities and distributions reside in `PaperLib/Probability/Subexponential/`:

- `PaperLib.Probability.Subexponential.Defs`: probability densities (`IsProbDensity`, `IsPosProbDensity`, `IsNegProbDensity`), Lebesgue-density measures (`densityMeasure`), upper-tail functions (`upperTailProb`), long-tailed classes $\mathcal{L}_\gamma$ / $\mathcal{L}$ (`IsLongTailedGamma`, `IsLongTailedFn`), $\alpha$-insensitivity (`IsInsensitive`), almost decreasingness $\mathcal{D}$ (`IsAlmostDecreasing`), asymptotic non-increasingness $\mathcal{A}$ (`IsAsymptoticNonIncreasing`), $\gamma$-subexponential classes $\mathcal{S}_\gamma$ / $\mathcal{S}$ (`IsSubexpDensityGamma`, `IsSubexpDensity`, `IsSubexpMeasureGamma`, `IsSubexpMeasure`), exponential moments (`expMoment`, `measureExpMoment`), Esscher tilting (`expTilt`), and exponential/Pareto benchmark witnesses.
- `PaperLib.Probability.Subexponential.LongTailed`: uniform shift convergence on compact sets, insensitivity-scale extraction, Potter-type exponential growth bounds, integrability of convolution integrands, $\mathcal{L}$ closure under convex combinations and convolutions, universal convolution lower bounds, and the Watanabe–Yamamuro (2010) density–distribution bridge for $\gamma > 0$.
- `PaperLib.Probability.Subexponential.DensityChar`: 5-region and 3-region convolution decompositions, middle-integral characterizations of $\mathcal{S}$ on $\mathbb{R}_+$ (Foss–Korshunov–Zachary 2013, Theorem 4.7) and $\mathbb{R}$ (Matsui 2023, Lemma 3.7(v)), tail-equivalence closure (FKZ Theorem 4.8; Matsui Lemma 3.11), positive-half conditional density lifting under $\mathcal{D}$ (FKZ Lemma 4.13), and Weibull density ($0 < k < 1$) subexponentiality.

## Paper Module Map (`Papers/arxiv_2308_16727/`)

Root import umbrella: [`Papers/arxiv_2308_16727/`](Papers/arxiv_2308_16727/) (`namespace Papers.arxiv_2308_16727`).

| Module | Source Coverage (`main.tex`) | Key Declarations |
|:--- |:--- |:--- |
| [`PositiveHalfClosure.lean`](Papers/arxiv_2308_16727/PositiveHalfClosure.lean) | Section 2.1, Lemmas 1–2 (`501–539`, `1547–1780`) | `lem_conv_sum_i`, `lem_conv_sum_ii`, `lem_conv_rplus_i`, `lem_conv_rplus_ii` |
| [`TwoSidedClosure.lean`](Papers/arxiv_2308_16727/TwoSidedClosure.lean) | Section 2.2, Lemmas 3–6 & Remarks 1–2 (`541–611`, `1782–1990`) | `lem_ani_R`, `lem_conv_sum_R_asymp_of_mixture`, `lem_conv_sum_R_subexp_of_mixture`, `lem_conv_sum_R_of_conv`, `remark_conv_sum_R_iff`, `lem_conv_two_sided_i`, `lem_conv_two_sided_ii`, `lem_exp_tilt_longTailed`, `lem_exp_tilt_subexp`, `lem_exp_tilt_convolution_subexp` |
| [`PiecewiseLinearHelpers.lean`](Papers/arxiv_2308_16727/PiecewiseLinearHelpers.lean) | Section 3 common piecewise-linear machinery | `segLerp`, `normalizeDensity`, `ellFn`, `isLongTailedFn_of_block_lipschitz`, `isInsensitive_of_block_lipschitz`, `isSubexpDensity_of_insensitive_and_middle`, `not_isSubexpDensity_of_subinterval_lb` |
| [`Example1.lean`](Papers/arxiv_2308_16727/Example1.lean) | Section 3, Example 1 (`684–916`) | `ex1H`, `ex1F`, `ex1G`, `example1_midpoint_and_components`, `example1` ($f, g \in \mathcal{L} \cap \mathcal{S}^c \Rightarrow f \ast g \in \mathcal{S}$) |
| [`Example2.lean`](Papers/arxiv_2308_16727/Example2.lean) | Section 3, Example 2 (`918–1129`, `1356–1404`) | `ex2F`, `ex2G`, `ex2Mix`, `isAlmostDecreasing_ex2G`, `ex2F_ge_lowerEnvelope`, `example2`, `example2_convolution` ($f \in \mathcal{L} \cap \mathcal{S}^c \cap \mathcal{D}^c$, $g \in \mathcal{S} \cap \mathcal{A} \Rightarrow f \ast g \in \mathcal{L} \cap \mathcal{S}^c$) |
| [`Example3Profiles.lean`](Papers/arxiv_2308_16727/Example3Profiles.lean) | Section 3, Example 3 grid & profiles (`1134–1205`, `1246–1293`) | `ex3BlockRaw`, `ex3RawFPlus`, `ex3RawG`, `ex3RawH`, `ex3FPlus`, `ex3G`, `ex3H`, `isPosProbDensity_ex3FPlus`, `isPosProbDensity_ex3G`, `isPosProbDensity_ex3H` |
| [`Example3PositiveHalf.lean`](Papers/arxiv_2308_16727/Example3PositiveHalf.lean) | Section 3, Example 3 positive-half analysis (`1170–1342`) | `antitoneOn_ex3H`, `isAlmostDecreasing_ex3H`, `not_isAlmostDecreasing_ex3FPlus`, `isSubexpDensity_ex3FPlus`, `isSubexpDensity_ex3G`, `example3_fPlus_subexp_not_ald` |
| [`Example3.lean`](Papers/arxiv_2308_16727/Example3.lean) | Section 3, Example 3 two-sided convolution (`1134–1140`, `1241–1244`, `1329–1343`) | `ex3F`, `ex3FMinus`, `ex3HMix`, `isSubexpDensity_conv_ex3F_ex3G`, `tendsto_conv_ex3F_ex3G_div`, `example3` ($f \in \mathcal{L} \cap \mathcal{S}^c$, $g \in \mathcal{S} \Rightarrow f \ast g \in \mathcal{L} \cap \mathcal{S}$) |
| [`Example4And5.lean`](Papers/arxiv_2308_16727/Example4And5.lean) | Section 3, Examples 4–5 (`1348–1443`) | `example4` (counterexample to KV91 Lemma 2), `example5` (repaired counterexample to KV91 Lemma 1), `example5_erratum` |
| [`Example6.lean`](Papers/arxiv_2308_16727/Example6.lean) | Section 3, Example 6 (`1445–1541`) | `ex6F`, `isAsymptoticNonIncreasing_ex6F`, `not_isSubexpDensity_ex6F`, `example6` ($f \in \mathcal{L} \cap \mathcal{S}^c \cap \mathcal{A}$) |

## References

- Muneya Matsui and Toshiro Watanabe, *On convolution closure properties of subexponentiality approaching from densities*, `arXiv:2308.16727` (2023).
- S. Foss, D. Korshunov, and S. Zachary, *An Introduction to Heavy-Tailed and Subexponential Distributions*, Springer, 2013.
- C. Klüppelberg and J. A. Villaseñor, *The full solution of the convolution closure problem for convolution-equivalent distributions*, *J. Math. Anal. Appl.* **160** (1991), 79–92.
- M. Matsui, *Subexponentiality of densities of infinitely divisible distributions*, *Electron. J. Probab.* **28** (2023), 1–29.
- T. Watanabe and K. Yamamuro, *Local subexponentiality and self-decomposability*, *J. Theoret. Probab.* **23** (2010), 1039–1067.
