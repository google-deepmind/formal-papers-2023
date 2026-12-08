# Timelike General Rotational Surfaces in Minkowski 4-Space with Density

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Ahmet Kazan, Mustafa Altın, Dae Won Yoon, *Timelike General Rotational Surfaces in Minkowski 4-Space with Density*, `arXiv:2305.18237v1`.

### 1. Omitted $(-1)^i$ Sign Factor in the Mean Curvature of First-Type Surfaces $\mathcal{S}_1$ (`(s9)`–`(s10)`)

#### Location in `arXiv:2305.18237v1`
- **Equations `(s9)` and `(s10)`** (Section 2, lines 321–338 of the compiled TeX source), and their downstream consequences for $\mathcal{S}_1$ ($i = 1$, $\varepsilon = (-1)^1 = -1$):
  - **Equations `(s14)`, `(s15)`, `(ss16)`** (Proposition 1, lines 408–490) and **Equation `(s17)`** (Theorem 1, lines 501–505),
  - **Example 1, Equations `(ex2)` and `(ex3)`** (lines 520–549),
  - **Equations `(s18)`–`(s19)` and `(s21)`–`(s24)`** (Theorem 2, lines 604–684),
  - **Equations `(s25)`–`(s26)` and `(s28)`–`(s29)`** (Theorem 3, lines 706–762),
  - **Equations `(s30)`–`(s31)`** (Theorem 4, lines 776–804) and **Equations `(s34)`–`(s37)`** (Theorem 5, lines 837–878),
  - **Example 5, Equations `(ex14)` and `(ex17)`** (lines 1220–1273).

#### Note
In Minkowski 4-space $\mathbb{E}_1^4$ with metric signature $(+,+,+,-)$, the adapted normal field $n_1$ in `(s3)` for a first-type surface $\mathcal{S}_1$ ($i = 1$) satisfies $\langle n_1, n_1 \rangle = +1$, while the tangent fields $e_1, e_2$ satisfy $\langle e_1, e_1 \rangle = f'(u)^2 + g'(u)^2 > 0$ and $\langle e_2, e_2 \rangle = \alpha^2 f(u)^2 - \beta^2 g(u)^2 < 0$. Computing the trace of the shape operator $H_1^{\mathcal{S}_1} = \frac{1}{2}\mathrm{tr}(g^{-1} h_{n_1}) = \frac{1}{2}\left(\frac{(h_{n_1})_{11}}{E} + \frac{(h_{n_1})_{22}}{G}\right)$ yields
$$
H_1^{\mathcal{S}_1} = \frac{(-1)^1\bigl((f' g'' - f'' g')(\alpha^2 f^2 - \beta^2 g^2) + (\alpha^2 f g' + \beta^2 g f')(f'^2 + g'^2)\bigr)}{2(f'^2 + g'^2)^{3/2}(\alpha^2 f^2 - \beta^2 g^2)},
$$
which carries the sign factor $(-1)^i = -1$ when $i = 1$ ($\mathcal{S}_1$) and $(-1)^2 = +1$ when $i = 2$ ($\mathcal{S}_2$). Equations `(s9)`–`(s10)` omit this $(-1)^i$ factor, giving the opposite sign for $\overrightarrow{H^{\mathcal{S}_1}}$ and $H_1^{\mathcal{S}_1}$ while remaining exact for $\mathcal{S}_2$.

Because $(H_1^{\mathcal{S}_1})_\phi = H_1^{\mathcal{S}_1} - \frac{1}{2}\frac{d\phi}{dn_1}$ subtracts the unflipped normal derivative $\frac{1}{2}\frac{d\phi}{dn_1}$ from $H_1^{\mathcal{S}_1}$, the sign flip in $H_1^{\mathcal{S}_1}$ reverses the relative sign between the unweighted curvature terms and the density-gradient terms in `(s14)`–`(s17)` for $\mathcal{S}_1$:
1. In **Example 1** (`(ex1)`, $f(u) = \sin u$, $g(u) = \cos u$, $\alpha = \beta = 1$, $u \in (-\pi/4, \pi/4)$), the inner constant term in `(ex2)` is $+2$ rather than $-2$, and `(ex3)` is $H_\phi^{\mathcal{S}_1} = |1 + \lambda\sin^2 u + \mu\cos^2 u|$ rather than $|-1 + \lambda\sin^2 u + \mu\cos^2 u|$. Consequently, `(ex1)` is weighted minimal for $e^{-x^2 - y^2 - z^2 + t^2}$ ($\lambda = \mu = -1$), whereas for $e^{x^2 + y^2 + z^2 - t^2}$ ($\lambda = \mu = 1$) it has $H_\phi^{\mathcal{S}_1} = 2 \neq 0$.
2. In **Theorem 2** (`(s18)`–`(s24)`, constant $f(u) = c_0 \neq 0$), for $\mathcal{S}_1$ ($\varepsilon = (-1)^1 = -1$) the factor $\varepsilon^2 = +1$ multiplies $2 c_0^2 \lambda$ while $\varepsilon = -1$ multiplies $2 \beta^2 \lambda g(u)^2$ (swapping $\varepsilon$ between those two terms in `(s18)`–`(s19)` and `(s21)`–`(s24)`).
3. In **Theorem 3** (`(s25)`–`(s29)`, constant $g(u) = l \neq 0$ on $\mathcal{S}_1$), the $(-1)^1 = -1$ factor on $\beta^2 l f'(u)$ yields $-\beta^2(1 + 2 l^2 \mu)$ in `(s25)` (instead of $+\beta^2(1 - 2 l^2 \mu)$) and $l(1 \pm 2 H_\phi^{\mathcal{S}_1} l + 2 l^2 \mu)$ in `(s26)` and `(s28)`–`(s29)` (instead of $l(-1 \pm 2 H_\phi^{\mathcal{S}_1} l + 2 l^2 \mu)$).
4. In **Theorem 4** (`(s30)`–`(s31)`, $f(u) = u$ on $\mathcal{S}_1$) and **Theorem 5** (`(s34)`–`(s37)`, $g(u) = u$ on $\mathcal{S}_1$), the unweighted curvature term in `(s30)`–`(s31)` carries the factor $(-1)^i$ (`k.sign`), and the $\lambda$- and $\mu$-terms in `(s37)` ($A_2$) carry the factor $(-1)^i$ for $\mathcal{S}_1$ while agreeing verbatim with the paper for $\mathcal{S}_2$.
5. In **Example 5** (`(ex13)`, $f(u) = \tan u$, $g(u) = \sec u$ on $\mathcal{S}_1$), the inner curvature terms in `(ex14)` are $+4\tan^2 u - 2(\tan^2 u + \sec^2 u)$ and $-(\tan^2 u + \sec^2 u)(\alpha^2\tan^2 u\sec u + \beta^2\sec^3 u)\sec^2 u$ rather than $-4\tan^2 u + 2(\tan^2 u + \sec^2 u)$ and $+(\tan^2 u + \sec^2 u)(\alpha^2\tan^2 u\sec u + \beta^2\sec^3 u)\sec^2 u$, and for $\alpha = \beta \neq 0$ `(ex17)` becomes
$$
H_\phi^{\mathcal{S}_1} = \frac{|(7\lambda - 12\mu + 4(\mu - 2(\lambda - 1))\cos(2u) + \lambda\cos(4u) - 8)\sec u|}{2\sqrt{2(3 - \cos(2u))^3}}
$$
(with $+4(\mu - 2(\lambda - 1))\cos(2u) - 8$ instead of $+4(\mu - 2(\lambda + 1))\cos(2u) + 8$).

#### Formal Counterexamples and Repairs
- **Counterexamples** (in [`Examples.lean`](Papers/arxiv_2305_18237/Examples.lean)):
  - `erratum_s9_s10_counterexample`: proves on Example 1 at $(u, v) = (0, 0)$ that $H_1^{\mathcal{S}_1}(0, 0) = 1$ and $\overrightarrow{H^{\mathcal{S}_1}}(0, 0) = (0, 0, -1, 0)$, disproving `(s9)`–`(s10)` (which yield $-1$ and $(0, 0, 1, 0)$).
  - `example1_paper_erratum_counterexample`: proves on Example 1 with density $e^{x^2 + y^2 + z^2 - t^2}$ ($\lambda = \mu = 1$) at $(u, v) = (0, 0)$ that $H_\phi^{\mathcal{S}_1}(0, 0) = 2 \neq 0$ and `¬ IsWeightedMinimalAt`, disproving `(ex3)`.
  - `erratum_s18_s24_counterexample`: proves on the regular $\mathcal{S}_1$ surface with $\alpha = \beta = 1$, $f(u) = 1$, $g(u) = 2u$, and density $e^{x^2 + y^2 + z^2 - t^2}$ at $(u, v) = (1, 0)$ that $H_\phi^{\mathcal{S}_1}(1, 0) = 5/6$ and the repaired parametrization `rotWeightedMeanCurvParamConstF` recovers $(1, 0, 2, 0)$, disproving `(s18)` (which gives $7/6$) and `(s21)` (which yields $\sqrt{-2}$).
  - `erratum_s25_s29_counterexample`: proves on the regular $\mathcal{S}_1$ surface with $\alpha = \beta = 1$, $f(u) = u$, $g(u) = -2$, and density $e^{x^2 + y^2 - (z^2 - t^2)}$ ($\lambda = 1, \mu = -1$) at $(u, v) = (1, 0)$ that $H_\phi^{\mathcal{S}_1}(1, 0) = 5/3$ and the repaired parametrization `rotWeightedMeanCurvParamConstG` recovers $(1, 0, -2, 0)$, disproving `(s25)` (which gives $7/3$) and `(s29)` (which gives $(\sqrt{7}, 0, -2, 0)$).
- **Amended Theorems**:
  - `meanCurv_rotNormal_rotSurface` and `meanCurvVec_rotSurface` in [`SurfaceCurvature.lean`](Papers/arxiv_2305_18237/SurfaceCurvature.lean),
  - `weightedMeanCurvComp_rotNormal_rotSurface`, `weightedMeanCurv_rotSurface`, `weightedMeanCurv_rotSurface_symm`, and `isWeightedMinimalAt_rotSurface_iff` in [`WeightedCurvature.lean`](Papers/arxiv_2305_18237/WeightedCurvature.lean),
  - `weightedMeanCurv_rotSurface_const_fst`, `weightedMeanCurv_const_fst_param_iff`, `weightedMeanCurv_rotSurface1_const_snd`, `weightedMeanCurv_const_snd_param_iff`, `isWeightedMinimalAt_rotSurface_id_fst_iff`, and `isWeightedMinimalAt_rotSurface_id_snd_iff` in [`WeightedMinimalODE.lean`](Papers/arxiv_2305_18237/WeightedMinimalODE.lean),
  - `example1_weightedMeanCurv`, `example1_weightedMeanCurv_symm`, `example1_weightedMinimal`, `example5_weightedMeanCurv`, and `example5_weightedMeanCurv_symm_eq` in [`Examples.lean`](Papers/arxiv_2305_18237/Examples.lean).

## Source & Attribution

- **Title**: *Timelike General Rotational Surfaces in Minkowski 4-Space with Density*
- **Author(s)**: Ahmet Kazan, Mustafa Altın, Dae Won Yoon
- **Copyright**: Copyright © 2023 Ahmet Kazan, Mustafa Altın, Dae Won Yoon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.18237 (`arXiv:2305.18237v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Map

This directory contains a Lean 4 formalization of *Timelike General Rotational Surfaces in Minkowski 4-Space with Density* (`arXiv:2305.18237v1`, Kazan, Altın, and Yoon, 2023), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on canonical pseudo-Euclidean carriers (`PaperLib.Geometry.PseudoRiemannian.MinkowskiSpace`, `MovingFrame`, `ParametricHypersurface`, `StationaryWeierstrass`):

| Module | Source Coverage | Key Declarations |
| --- | --- | --- |
| [`SurfaceGeometry.lean`](Papers/arxiv_2305_18237/SurfaceGeometry.lean) | Section 2, `(s1)`–`(s8)` | `RotType`, `rotSurface`, `IsRotRegularAt`, `firstFundForm_rotSurface`, `det_firstFundForm_rotSurface_neg`, `rotFrame`, `isPseudoOrthonormalFrame_rotFrame`, `isUnitNormalAt_rotNormal` |
| [`SurfaceCurvature.lean`](Papers/arxiv_2305_18237/SurfaceCurvature.lean) | Section 2, `(s9)`–`(s11)` | `secondFundForm_rotNormal1`, `secondFundForm_rotNormal2`, `rotMeanCurvExpr`, `meanCurv_rotNormal_rotSurface`, `meanCurvVec_rotSurface`, `rotGaussCurvExpr`, `surfaceGaussCurv_rotSurface`, `surfaceGaussCurv_eq_surfaceGaussianCurvature` |
| [`WeightedCurvature.lean`](Papers/arxiv_2305_18237/WeightedCurvature.lean) | Section 3, `(s12)`–`(s17)`, `(s39)`–`(s41)`, Props. 1–2, Thms. 1, 6, 7, Cor. 3 | `densityExp`, `minkowski31Grad`, `minkowski31Laplacian`, `weightedMeanCurv`, `weightedMeanCurv_rotSurface` (Prop. 1), `weightedMeanCurv_rotSurface_symm` (`(ss16)`), `isWeightedMinimalAt_rotSurface_iff` (Thm. 1), `weightedGaussCurv_rotSurface` (Prop. 2), `isWeightedFlatAt_rotSurface_iff` (Thm. 6), `isWeightedFlatAt_rotSurface_iff_of_densityDelta_eq_zero` (Cor. 3), `isWeightedFlatAt_rotSurface_of_linear_dep` (Thm. 7) |
| [`WeightedMinimalODE.lean`](Papers/arxiv_2305_18237/WeightedMinimalODE.lean) | Section 3.1, `(s18)`–`(s37)`, Thms. 2–5, Cors. 1–2 | `weightedMeanCurv_rotSurface_const_fst`, `weightedMeanCurv_const_fst_param_iff` (Thm. 2), `not_const_weightedMeanCurv_of_const_fst` (Cor. 1), `not_isRotRegularAt_second_const_snd`, `weightedMeanCurv_const_snd_param_iff` (Thm. 3), `not_const_weightedMeanCurv_of_const_snd` (Cor. 2), `isWeightedMinimalAt_rotSurface_id_fst_iff` (Thm. 4), `isWeightedMinimalAt_rotSurface_id_snd_iff` (Thm. 5) |
| [`WeightedFlatODE.lean`](Papers/arxiv_2305_18237/WeightedFlatODE.lean) | Section 3.2, `(s42)`–`(s56)`, Thms. 8–10, Cor. 4 | `weightedGaussCurv_rotSurface_const_fst`, `weightedGaussCurv_rotSurface1_const_snd`, `weightedGaussCurv_const_fst_param_iff` & `weightedGaussCurv_const_snd_param_iff` (Thm. 8), `not_const_weightedGaussCurv_of_const_fst` & `not_const_weightedGaussCurv_of_const_snd` (Cor. 4), `isWeightedFlatAt_rotSurface_id_fst_iff` (Thm. 9), `isWeightedFlatAt_rotSurface_id_snd_iff` (Thm. 10) |
| [`Examples.lean`](Papers/arxiv_2305_18237/Examples.lean) | Examples 1–6, `(ex1)`–`(ex21)` | `example1_param`–`example1_weightedMinimal`, `example2_param`–`example2_weightedMinimal`, `example3_param`–`example3_weightedFlat`, `example4_param`–`example4_weightedFlat`, `example5_param`–`example5_weightedGaussCurv_symm_eq`, `example6_param`–`example6_weightedGaussCurv_symm_eq`, `erratum_s9_s10_counterexample`, `example1_paper_erratum_counterexample`, `erratum_s18_s24_counterexample`, `erratum_s25_s29_counterexample` |
| [`Papers/arxiv_2305_18237/`](Papers/arxiv_2305_18237/) | Root export umbrella | Re-exports all six submodules |

## Scope & Verification

- Every numbered proposition, theorem, corollary, equation `(s1)`–`(s56)`, and explicit example `(ex1)`–`(ex21)` in `arXiv:2305.18237v1` is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.
- Figures 1–3 of `arXiv:2305.18237v1` (`figure1.eps`, `figure2.eps`, `figure3.eps`) are 3D coordinate-projection visualizations of Examples 1–6 and contain no additional mathematical definitions or theorems.
- Minor sign formalization notes in the source preprint's $\mathcal{S}_1$ mean-curvature sign convention (`(s9)`–`(s10)` and downstream equations) are documented with compiling counterexamples and sharp amended statements in `## Formalization Notes`.
