# Exact Sinogram: An Analytical Approach to the Radon Transform of Phantoms

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory in **arXiv:2302.06283v1**.

## Source & Attribution

- **Title**: *Exact sinogram: an analytical approach to the Radon transform of phantoms*
- **Authors**: Monica Dessole, Marta Gatto, Davide Poggiali, Francesca Tedeschi
- **Copyright**: Copyright © 2023 Monica Dessole, Marta Gatto, Davide Poggiali, Francesca Tedeschi (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2302.06283 (`arXiv:2302.06283v1`, February 13, 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation & Non-Endorsement Notice**: The Lean 4 modules under `Papers/arxiv_2302_06283/` (re-exported by `Papers/arxiv_2302_06283/`) together with `README.md` are an AI-generated formalization adapted from `arXiv:2302.06283v1`. Mathematical definitions, analytical formulas, and proofs from the source paper have been translated and formalized in Lean 4; no endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All paper-specific declarations live inside `namespace Papers.arxiv_2302_06283`, built on canonical `Mathlib` and `PaperLib.Analysis.RadonTransform` carriers and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven conjecture hypotheses:

- **Formalized (Section 2, *Mathematical tools*)**:
  - The planar Radon transform (sinogram) $Rf(t, \theta) = \int_{-\infty}^{\infty} f(t\cos\theta - s\sin\theta, t\sin\theta + s\cos\theta)\,ds$ along the line $l_{t, \theta}$ passing through $(t\cos\theta, t\sin\theta)$ orthogonal to the unit normal $\mathbf{n} = (\cos\theta, \sin\theta)$, its geometric normal-equation and Euclidean inner-product characterizations, isometric arc-length chord distances, Lebesgue integrability and total mass conservation on compactly supported continuous and piecewise-constant attenuation functions, angular $2\pi$-periodicity on $\mathbb{R} \times [0, 2\pi)$, antipodal symmetry, and Euclidean roto-translation equivariance.
  - **Phantom of ellipses** (`\eqref{eq:radon_ellipse}`): six-parameter planar ellipses $(a, b, x_0, y_0, \phi, \delta)$ with semi-axes $a, b > 0$, roto-translated coordinates $(\hat{x}, \hat{y})$ and shifted projection coordinates $(\hat{\theta}, \hat{t}) = (\theta - \phi, t - x_0\cos\theta - y_0\sin\theta)$, explicit line–ellipse boundary intersection points ($\hat{x}^2/a^2 + \hat{y}^2/b^2 = 1$) and Euclidean chord distance, exact closed-form Lebesgue integral proof of `\eqref{eq:radon_ellipse}`, compact support, plane and line integrability, area mass $\delta \pi a b$, and sharpness of semi-axis positivity.
  - **Phantom of squares and rectangles**: five-parameter rotated squares $(x_0, y_0, w, \phi, \delta)$ ($w > 0$) and six-parameter rotated rectangles $(x_0, y_0, w_1, w_2, \phi, \delta)$ ($w_1, w_2 > 0$) represented as intersections of orthogonal vertical and horizontal infinite bands in the roto-translated frame, explicit line–band crossing intervals and entry/exit points along $l_{t, \theta}$, exact proof that $Rf(t, \theta)$ equals $\delta$ times the Euclidean distance between the exit and entry points across all offsets and angles (with explicit piecewise trigonometric formulas at generic and axis-aligned directions, plus agreement with open-interior figures off axis-aligned directions), and area mass $\delta w^2$ / $\delta w_1 w_2$.
  - **Overlapping figures and composite phantom linearity**: pointwise additive attenuation on overlapping regions and unconditional linearity of the analytical sinogram for arbitrary finite combinations of ellipses, squares, and rectangles, accompanied by concrete non-degenerate single-figure and overlapping multi-figure witnesses.
- **Non-mathematical / software / empirical sections (Sections 1, 3, and 4)**:
  - Section 1 (*Introduction and motivations*) provides historical and imaging motivation.
  - Section 3 (*The library*) documents the Python API and usage of the `exact-sinogram` package on top of `numpy`, `scipy`, and `scikit-image`.
  - Section 4 (*Results and conclusions*, including Table 1) reports empirical relative $\ell_2$ reconstruction errors obtained numerically with `scikit-image`'s discrete `radon` and `iradon` routines (no additional mathematical theorems).

## Module Overview

| Paper section | Lean module | Contents |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2302_06283/` | Re-exports all paper modules under `Papers.arxiv_2302_06283` and summarizes main theorems |
| Section 2 (lines 96–101, 111–112, 144) | `Papers/arxiv_2302_06283/Sinogram.lean` | Sinogram line $l_{t, \theta}$, `radonSinogram`, Euclidean hyperplane line-integral identity, compact-support regularity, $2\pi$-periodicity, roto-translation equivariance, and figure overlap linearity |
| Section 2 (`\begin{phm}[Phantom of ellipses]`, `\eqref{eq:radon_ellipse}`) | `Papers/arxiv_2302_06283/EllipsePhantom.lean` | Six-parameter `EllipsePhantom`, exact line–ellipse boundary intersections, chord-distance derivation, and closed-form proof of `\eqref{eq:radon_ellipse}` |
| Section 1–2 (lines 90, 93, 144) | `Papers/arxiv_2302_06283/MultiEllipse.lean` | Multi-ellipse phantom superposition, overlap additivity, and non-degenerate single and overlapping ellipse witnesses |
| Section 1–2 (lines 93, 106, 142, 144) | `Papers/arxiv_2302_06283/RectanglePhantom.lean` | Rotated orthogonal infinite bands, `RectanglePhantom`, band-crossing intervals and entry/exit points, chord-distance and closed-form sinograms, and multi-rectangle superposition |
| Section 2 (`\begin{phm}[Phantom of squares]`) | `Papers/arxiv_2302_06283/SquarePhantom.lean` | Five-parameter `SquarePhantom`, band-crossing intervals and entry/exit points, chord-distance and closed-form sinograms, multi-square superposition, and overlapping square witnesses |
| Section 1–2 (lines 93, 104, 106, 144) | `Papers/arxiv_2302_06283/CompositePhantom.lean` | Unified `PlanarPhantomFigure` sum type (ellipses, squares, rectangles), overlap additivity, and unconditional composite analytical sinogram linearity |
| Supporting theory | `PaperLib/Analysis/RadonTransform/{RigidLine,CharacteristicChord,RectangleChord}.lean` | Reusable planar Radon line locus, Euclidean roto-translation equivariance, and centered ellipse/rectangle chord Radon integrals |
