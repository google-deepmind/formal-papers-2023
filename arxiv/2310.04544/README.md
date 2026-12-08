# A remark on density theorems for Riemann's zeta-function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of János Pintz, *"A remark on density theorems for Riemann's zeta-function"*, `arXiv:2310.04544v1`.

## Source & Attribution

- **Title**: *A remark on density theorems for Riemann's zeta-function*
- **Author(s)**: Janos Pintz
- **Copyright**: Copyright © 2023 Janos Pintz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.04544 (`arXiv:2310.04544v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, theorems, corollaries, and remarks of `arXiv:2310.04544v1` are formalized inside `namespace Papers.arxiv_2310_04544`. Every declaration across all modules—including [`Defs.lean`](Papers/arxiv_2310_04544/Defs.lean), [`PerronContour.lean`](Papers/arxiv_2310_04544/PerronContour.lean), [`PerronShift.lean`](Papers/arxiv_2310_04544/PerronShift.lean), [`PerronBound.lean`](Papers/arxiv_2310_04544/PerronBound.lean), [`PerronContourShift.lean`](Papers/arxiv_2310_04544/PerronContourShift.lean), [`GaussianPerron.lean`](Papers/arxiv_2310_04544/GaussianPerron.lean), [`ZeroDetection.lean`](Papers/arxiv_2310_04544/ZeroDetection.lean), [`MollifierLineShift.lean`](Papers/arxiv_2310_04544/MollifierLineShift.lean), [`MollifierContour.lean`](Papers/arxiv_2310_04544/MollifierContour.lean), [`ShortPerron.lean`](Papers/arxiv_2310_04544/ShortPerron.lean), [`HalaszMeanValue.lean`](Papers/arxiv_2310_04544/HalaszMeanValue.lean), [`ZeroDensityCore.lean`](Papers/arxiv_2310_04544/ZeroDensityCore.lean), [`MainTheorems.lean`](Papers/arxiv_2310_04544/MainTheorems.lean) (including the `LH`-conditional Corollary 1 companions `corollary_1_exponent_of_lh` and `corollary_1_of_lh`, `lindelofMu_eq_zero_of_lindelofHypothesis`, `lindelofHypothesis_iff_lindelofMu_half`, Theorem 1, Corollaries 2–6, Remarks 1–5, and Theorem 2), [`Unconditional.lean`](Papers/arxiv_2310_04544/Unconditional.lean) (`corollary_1_exponent` and `corollary_1`, conditional on `LindelofHypothesis`), and [`Errata.lean`](Papers/arxiv_2310_04544/Errata.lean)—depends only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Two typographical notes and one proof-range boundary note in the compiled LaTeX source (`arXiv:2310.04544v1`) are documented in `## Formalization Notes` below and verified with explicit counterexamples and repaired statements in [`Papers/arxiv-2310.04544/Errata.lean`](Papers/arxiv_2310_04544/Errata.lean) and [`Papers/arxiv-2310.04544/MainTheorems.lean`](Papers/arxiv_2310_04544/MainTheorems.lean).

## Formalization Notes

1. **Theorem 1 (`main.tex:249`, `arXiv:2310.04544v1`): $\max(1/3, 2^{-\ell})$ vs. $\min(1/3, 2^{-\ell})$**
   - **Compiled source statement**: `main.tex:249` states that for $\ell \geq 1$ and $\eta < \max(1/3, 2^{-\ell})$, $B(\eta) \leq \max(4 u_\ell(\eta), 3 v_\ell(\eta))$.
   - **Mathematical note**: For every $\ell \geq 2$, $\min(1/3, 2^{-\ell}) = 2^{-\ell} < 1/3 = \max(1/3, 2^{-\ell})$. At $\eta = 2^{-\ell}$, the denominators $2^{-\ell} - \eta$ and $2^{-(\ell - 1)} - 2\eta$ in eqs. (2.4)–(2.6) vanish; moreover, for every $\eta \in (2^{-\ell}, 1/3)$, $u_\ell(\eta) \leq 0$, $v_\ell(\eta) \leq 0$, and the Corollary 2 bound $\frac{4}{(\ell + 2)(1 - 2^\ell \eta)} < 0$ is strictly negative whereas $B(\eta) \geq 0$. Section 3 (eq. (3.1), `main.tex:371`) states the intended hypothesis $\eta < \min(1/3, 1/2^\ell) = 2^{-\ell}$ for $\ell \geq 2$.
   - **Formalization**: Explicit counterexample `Papers.arxiv_2310_04544.erratum1_theorem1_max_counterexample` in [`Papers/arxiv-2310.04544/Errata.lean`](Papers/arxiv_2310_04544/Errata.lean) and repaired theorem `Papers.arxiv_2310_04544.theorem_1` in [`Papers/arxiv-2310.04544/ZeroDensityCore.lean`](Papers/arxiv_2310_04544/ZeroDensityCore.lean) for all $\ell \geq 1$ and $\eta < 2^{-\ell}$ (all proved under standard Lean axioms).

2. **Equation (3.4) (`main.tex:401`, `arXiv:2310.04544v1`): Brace Placement in Exponent**
   - **Compiled source display**: `main.tex:401` prints $N \gg T^{v_\ell + \varepsilon} = T^{u_{\ell - 1}(2\eta) + \varepsilon} \Longleftrightarrow N^{1/2^{\ell - 1}} - 2\eta \gg T^{\mu(\alpha_{\ell - 1}) + \varepsilon}$, placing $-2\eta$ outside the exponent of $N$ rather than inside it ($N^{1/2^{\ell - 1} - 2\eta}$).
   - **Mathematical note**: Under the standing hypotheses of Lemma 1 and Section 3 ($\ell = 2 \geq 1$, $\eta = 1/16 \in (0, \min(1/3, 2^{-2}))$, $\varepsilon = 1/4 > 0$, and $N(T) = T^{v_2(1/16) + 1/4}$ satisfying $1 \leq N(T) \leq T$ and $N(T) \geq T^{v_2(\eta) + \varepsilon}$ for all $T \geq 2$ via $\mu(1/2) \leq 1/6$), there is no $c > 0$ such that $N(T)^{2^{-(2 - 1)}} - 2\eta \geq c T^{\mu(\alpha_1) + \varepsilon}$ for all $T \geq 2$, because $(v_2(1/16) + 1/4)/2 = \frac{4}{3}\mu(1/2) + \frac{1}{8} \leq \mu(1/2) + \frac{13}{72} < \mu(\alpha_1) + \frac{1}{4}$.
   - **Formalization**: Standing-hypothesis refutation `Papers.arxiv_2310_04544.erratum2_eq34_unconditional_counterexample` and repaired equivalence `Papers.arxiv_2310_04544.erratum2_eq34_corrected_equiv` in [`Papers/arxiv-2310.04544/Errata.lean`](Papers/arxiv_2310_04544/Errata.lean) (proved under standard Lean axioms).

3. **Proof Range of eqs. (3.18)–(3.19) (`main.tex:511–519`, `arXiv:2310.04544v1`) for Theorem 2 (`main.tex:341`)**
   - **Compiled source note**: Theorem 2 (`main.tex:341`) holds for all $\eta \leq 1/2$ ($\sigma \geq 1/2$). On $(0, 1/3)$, eqs. (3.18)–(3.19) give $B(\eta) \leq \max\left(\frac{2}{1 - \eta}, \frac{3}{2(1 - 2\eta)}\right)$, whose second branch strictly exceeds $\frac{2}{1 - \eta}$ on $(1/5, 1/3)$ (for example at $\eta = 1/4$, $\max(8/3, 3) = 3 > 8/3$). Thus eqs. (3.18)–(3.19) establish Theorem 2 on $(0, 1/5]$, while $[1/5, 1/3]$ is covered by Huxley's zero-density estimate $B(\eta) \leq 12/5 < 5/2 \leq \frac{2}{1 - \eta}$ (eq. (3.20)) and $[1/3, 1/2]$ by $B(\eta) \leq 1/\eta \leq \frac{2}{1 - \eta}$ (`main.tex:507`).
   - **Formalization**: Branch comparison `Papers.arxiv_2310_04544.erratum3_eq318_exceeds_on_fifth_to_third` in [`Papers/arxiv-2310.04544/Errata.lean`](Papers/arxiv_2310_04544/Errata.lean) and full proof of Theorem 2 across all $\eta \leq 1/2$ ($\sigma \geq 1/2$) via `theorem_2_on_third`, `huxley_densityExponent_le`, `theorem_2`, `theorem_2_sigma`, and `densityExponent_le_five_halves` in [`Papers/arxiv-2310.04544/MainTheorems.lean`](Papers/arxiv_2310_04544/MainTheorems.lean) (all proved under standard Lean axioms).

## Module Structure

| Module | Source Correspondence (`arXiv:2310.04544v1`) | Main Declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2310_04544/`](Papers/arxiv_2310_04544/) | Top-level entry point | Re-exports all paper modules |
| [`Papers/arxiv-2310.04544/Defs.lean`](Papers/arxiv_2310_04544/Defs.lean) | eqs. (1.1)–(1.11), eq. (2.1), eqs. (2.3)–(2.6), eq. (3.6) | `zetaZeroCountBox`, `zetaZeroCountUpper`, `isUpperDensityExponentBound_iff`, `densityExponent` (`A(σ)`), `densityExponentEta` (`B(η)`), `lindelofMu` (`μ(α)`), `lindelofHypothesis_iff_lindelofMu_half`, `lindelofMu_one`, `lindelofMu_alphaSeq_le`, `uSeq` (`u_ℓ(η)`), `vSeq` (`v_ℓ(η)`), `uSeq_le`, `vSeq_le`, `mollifierPoly`, `mollifierCoeff` |
| [`Papers/arxiv-2310.04544/PerronContour.lean`](Papers/arxiv_2310_04544/PerronContour.lean) | eq. (3.2), eqs. (3.5)–(3.6) | `iterDivCount_le_rpow`, `sum_iterDivCount_sq_div_le`, `norm_sum_Ioc_cpow_neg_le_of_ge`, `perronWeightedSum`, `perronWeightedSum_natCast` |
| [`Papers/arxiv-2310.04544/PerronShift.lean`](Papers/arxiv_2310_04544/PerronShift.lean) | Section 3 (Perron kernel Mellin transform) | `logPerronKernel`, `exists_entire_logPerronKernel`, `mellin_logPerronKernel_cpow_neg` |
| [`Papers/arxiv-2310.04544/PerronBound.lean`](Papers/arxiv_2310_04544/PerronBound.lean) | Lemma 1 (eq. (3.2)) & Phragmén–Lindelöf strip bound | `lemma_1_perron_formula`, `perronWeightedSum_half_int_eq_log_perron`, `norm_logPerronKernel_le`, `norm_logPerronKernel_tail_le`, `exists_norm_riemannZeta_convexity_strip` |
| [`Papers/arxiv-2310.04544/PerronContourShift.lean`](Papers/arxiv_2310_04544/PerronContourShift.lean) | eqs. (3.2)–(3.3) | `perron_contour_bound` |
| [`Papers/arxiv-2310.04544/GaussianPerron.lean`](Papers/arxiv_2310_04544/GaussianPerron.lean) | eq. (3.8), eq. (3.10) | `gaussianPerronWeight`, `gaussianPerronWeight_eq_line`, `norm_gaussianPerronWeight_le`, `norm_gaussianPerronWeight_one_sub_one_le`, `norm_gaussianPerronWeight_tail_le` |
| [`Papers/arxiv-2310.04544/ZeroDetection.lean`](Papers/arxiv_2310_04544/ZeroDetection.lean) | Section 3 (zero separation & `I_j` integral) | `exists_dyadic_separated_zeros`, `mollifierGaussIntegral`, `mollifierGaussIntegral_eq_tsum`, `norm_mollifierGaussIntegral_sub_sum_le` |
| [`Papers/arxiv-2310.04544/MollifierLineShift.lean`](Papers/arxiv_2310_04544/MollifierLineShift.lean) | eq. (3.7) (residue contour shift) | `mollifier_gauss_line_eq` |
| [`Papers/arxiv-2310.04544/MollifierContour.lean`](Papers/arxiv_2310_04544/MollifierContour.lean) | eq. (3.7), eq. (3.9), eq. (3.11) | `mollifier_gauss_contour_bound`, `exists_mollifier_zero_lower_bound`, `exists_dyadic_mollifier_pigeonhole` |
| [`Papers/arxiv-2310.04544/ShortPerron.lean`](Papers/arxiv_2310_04544/ShortPerron.lean) | eqs. (3.3)–(3.4), eq. (3.15) | `perron_contour_bound_short` |
| [`Papers/arxiv-2310.04544/HalaszMeanValue.lean`](Papers/arxiv_2310_04544/HalaszMeanValue.lean) | eqs. (3.12)–(3.16) | `exists_dyadic_power_exponent`, `exists_dyadic_power_large_sum`, `halasz_mean_value_separated` |
| [`Papers/arxiv-2310.04544/ZeroDensityCore.lean`](Papers/arxiv_2310_04544/ZeroDensityCore.lean) | Section 3 & Theorem 1 (eq. (2.7)) | `exists_eta_density_bound_of_alphas`, `theorem_1` |
| [`Papers/arxiv-2310.04544/MainTheorems.lean`](Papers/arxiv_2310_04544/MainTheorems.lean) | 0-axiom `LH`-conditional Corollary 1 companions, Corollaries 2–6, Remarks 1–5, Theorem 2 (eqs. (3.18)–(3.20)) | `corollary_1_exponent_of_lh`, `corollary_1_of_lh`, `corollary_2`–`corollary_6`, `remark_1`–`remark_5`, `huxley_densityExponent_le`, `theorem_2_on_third`, `theorem_2`, `theorem_2_sigma`, `densityExponent_le_five_halves` |
| [`Papers/arxiv-2310.04544/Unconditional.lean`](Papers/arxiv_2310_04544/Unconditional.lean) | Headline forms of Corollary 1 (eq. (2.8)) conditional on `LindelofHypothesis` | `corollary_1_exponent`, `corollary_1` |
| [`Papers/arxiv-2310.04544/Errata.lean`](Papers/arxiv_2310_04544/Errata.lean) | Source divergence counterexamples and repaired equivalences | `erratum1_theorem1_max_counterexample`, `erratum2_eq34_corrected_equiv`, `erratum2_eq34_unconditional_counterexample`, `erratum3_eq318_exceeds_on_fifth_to_third` |

## Supporting Mathematical Libraries

- `PaperLib.NumberTheory.LFunctions.WeylSubconvexity`: Weyl–van der Corput exponential-sum subconvexity bound (`RiemannZeta.exists_norm_sum_Ioc_cpow_neg_I_weyl_le`).
- `PaperLib.NumberTheory.LFunctions.HardyLittlewoodZeta`: Weyl–Hardy–Littlewood zeta bound `ζ(1 - 2^{-ℓ} + it) ≪ |t|^{1 / ((ℓ + 2) 2^ℓ)} (log(|t| + 2))^{ℓ + 1}` (`RiemannZeta.exists_norm_riemannZeta_weyl_hardy_littlewood`).
- `PaperLib.NumberTheory.RiemannHypothesis.Lindelof`: Canonical Lindelöf Hypothesis predicate `LindelofHypothesis`.
- `PaperLib.NumberTheory.ExplicitPrimeAbundancy.HuxleyZeroDensity`: Huxley's zero-density estimate `A(σ) ≤ 12/5` (`RiemannZeta.exists_huxley_zero_density`).
