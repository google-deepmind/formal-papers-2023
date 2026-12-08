# On Plurisubharmonic Gaussian Correlation of Barthe and Cordero-Erausquin

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yi C. Huang, *On plurisubharmonic Gaussian correlation of Barthe and
Cordero-Erausquin* (`arXiv:2304.12970v1`, 2023-04-24).

## Source & Attribution

- **Title**: *On plurisubharmonic Gaussian correlation of Barthe and Cordero-Erausquin*
- **Author(s)**: Yi C. Huang
- **Copyright**: Copyright © 2023 Yi C. Huang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12970 (`arXiv:2304.12970v1`, submitted 2023-04-24); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers Sections 1–3 of `arXiv:2304.12970v1` under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or unproven conjecture
hypotheses:

- **Standard complex Gaussian measure and plurisubharmonic potentials**: On $\mathbb{C}^n$
  (`Fin n → ℂ`), `stdComplexGaussian n` models $d\gamma(w) = \pi^{-n} e^{-|w|^2}\,d\ell(w)$ via
  `TauCeti.Probability.properComplexGaussianMeasure 0 1`, with explicit Lebesgue density verified
  in `stdComplexGaussian_eq_withDensity`. Plurisubharmonicity is modeled for general
  `[-\infty, \infty)`-valued functions `u : (Fin n → ℂ) → EReal` via
  `Complex.IsPlurisubharmonicOn u Set.univ`, and characterized for $C^2$ real-valued functions by
  positive semidefiniteness of the Hermitian complex Hessian
  $D^2_{\mathbb{C}} h = (\partial^2_{z_j \overline{z_k}} h)_{j,k}$
  (`isPlurisubharmonicOn_iff_forall_posSemidef_complexHessian`,
  `isPlurisubharmonicOn_iff_sum_mixedWirtinger_nonneg`).
- **Controlled growth and smooth regularization**: The informal hypothesis "(with controlled
  growth at infinity)" in Theorem 1.1 is formalized explicitly as
  `HasControlledGrowth u`, combining a sub-Gaussian upper bound
  $u(z) \le C e^{c \sum_j |z_j|^2}$ with $0 \le c < 1/2$ and Gaussian square-integrability
  $\int^- |u(z)|^2\,d\gamma(z) < \infty$ (ensuring $f, g, fg \in L^1(d\gamma)$). Sharpness of the
  critical exponent $c < 1/2$ is proved in `not_hasControlledGrowth_exp_half_sum_norm_sq`, and
  joint satisfiability on genuinely singular `[-\infty, \infty)`-valued potentials is verified in
  `psh_gaussian_correlation_log_norm_witness` for $f(z) = \log |z_0|$ and
  $g(z) = \log |z_0 - 1|$. Lower truncation `pshCutoff` and radial smooth bump convolution
  `pshMollify` bridge general `EReal`-valued plurisubharmonic functions to $C^\infty$
  plurisubharmonic functions with sub-Gaussian derivatives of all orders
  (`correlation_of_smooth_psh`).
- **Second-order complex Gaussian integration by parts**: Section 2's differential operators
  $\mathbb{L}$ (`complexOU`), $L$ (`complexL`), $\overline{L}$ (`conjComplexL`), and the angular
  generator (`angularOp`), together with the commutativity relation
  $\partial_{z_j} L = L \partial_{z_j}$ (`wirtingerCoord_complexL_comm`), angular decompositions,
  circular-symmetric operator collapse $L f = \overline{L} f = \mathbb{L} f$ and
  $L^2 f = \mathbb{L}^2 f = \overline{L} L f$, coercivity of $-L$ (Remark 2.2), and Lemma 2.1 are proved both under polynomial-growth regularity (`IntegrationByParts.lean`)
  and under sub-Gaussian derivative bounds (`SubgaussianIBP.lean`).
- **Ornstein–Uhlenbeck semigroup interpolation and Theorem 1.1**: Section 3's Mehler semigroup
  $P_t^{\mathbb{L}}$ (`complexOUSemigroup`), preservation of circular symmetry and
  plurisubharmonicity, time-derivative PDE $\frac{d}{dt} P_t^{\mathbb{L}} f =
  \mathbb{L}(P_t^{\mathbb{L}} f)$, interpolation functional
  $\alpha(t) = \int (P_t^{\mathbb{L}} f) g\,d\gamma$ (`corrAlpha`), trace formula
  $\alpha''(t) = \int \mathrm{Re}\,\mathrm{Tr}(D^2_{\mathbb{C}}(P_t^{\mathbb{L}} f)\,
  D^2_{\mathbb{C}} g)\,d\gamma \ge 0$, convexity on $[0, \infty)$, asymptotic decorrelation
  $\lim_{t \to \infty} \alpha(t) = (\int f\,d\gamma)(\int g\,d\gamma)$, and monotonicity yield both
  `psh_gaussian_correlation_smooth` and the full theorem `psh_gaussian_correlation`.

## Module Structure

| Source section (`Hua-ComplexGaussCorr.ltx`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1 (setup: $d\gamma$, Wirtinger calculus, $D^2_{\mathbb{C}}$, $C^2$ PSH criterion) | `Papers/arxiv_2304_12970/ComplexGaussianBase.lean` | `stdComplexGaussian`, `stdComplexGaussian_eq_withDensity`, `IsCircularSymmetric`, `wirtingerCoord`, `conjWirtingerCoord`, `complexHessian`, `isPlurisubharmonicOn_iff_forall_posSemidef_complexHessian` |
| Section 1 (Theorem 1.1 controlled-growth class & sharpness) | `Papers/arxiv_2304_12970/Growth.lean` | `HasSubgaussianBound`, `HasControlledGrowth`, `pshCutoff`, `isPlurisubharmonicOn_and_hasControlledGrowth_log_norm_coord`, `not_hasControlledGrowth_exp_half_sum_norm_sq` |
| Section 1 (radial smooth PSH approximation bridge) | `Papers/arxiv_2304_12970/PshRegularization.lean` | `pshMollify`, `contDiff_pshMollify`, `pshMollify_circular`, `isPlurisubharmonicOn_pshMollify`, `tendsto_pshMollify_nhdsGT_zero`, `correlation_of_smooth_psh` |
| Section 2 ($\mathbb{L}, L, \overline{L}$, `\eqref{e:comm}`, Lemma 2.1, Remark 2.2) | `Papers/arxiv_2304_12970/IntegrationByParts.lean` | `complexL`, `conjComplexL`, `complexOU`, `angularOp`, `wirtingerCoord_complexL_comm`, `integral_complexL_mul_eq_neg_dotProduct`, `integral_complexL_mul_eq_mul_conjComplexL`, `integral_complexL_sq_mul_of_isCircularSymmetric`, `integral_neg_complexL_mul_conj` |
| Section 2 & 3 (Lemma 2.1 under sub-Gaussian derivative bounds) | `Papers/arxiv_2304_12970/SubgaussianIBP.lean` | `integral_re_coord_mul_eq_subgaussian`, `integral_im_coord_mul_eq_subgaussian`, `integral_complexL_mul_eq_neg_dotProduct_subgaussian`, `integral_complexL_mul_eq_mul_conjComplexL_subgaussian`, `integral_complexL_sq_mul_eq_integral_trace_subgaussian` |
| Section 3 (Mehler semigroup $P_t^{\mathbb{L}}$ & generator PDE) | `Papers/arxiv_2304_12970/Semigroup.lean` | `complexOUSemigroup`, `IsCircularSymmetric.complexOUSemigroup`, `isPlurisubharmonicOn_complexOUSemigroup`, `contDiff_complexOUSemigroup`, `hasDerivAt_complexOUSemigroup_pos` |
| Section 1 & 3 ($\alpha(t)$ convexity, Theorem 1.1, singular witness) | `Papers/arxiv_2304_12970/CorrelationInequality.lean` | `corrAlpha`, `hasDerivAt_deriv_corrAlpha_pos`, `deriv2_corrAlpha_nonneg`, `convexOn_corrAlpha`, `tendsto_corrAlpha_atTop`, `antitoneOn_corrAlpha`, `psh_gaussian_correlation_smooth`, `psh_gaussian_correlation`, `psh_gaussian_correlation_log_norm_witness` |
| Umbrella export | `Papers/arxiv_2304_12970/` | Re-exports all modules under `namespace Papers.arxiv_2304_12970` |
