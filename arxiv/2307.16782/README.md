# Formalization of `arXiv:2307.16782v1`: Multiplicative Rectifying Curves

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below refer to the compiled source `Manuscript-Aydin,Has,Yilmaz.tex` (`arXiv:2307.16782v1`). Each note is backed by a compiling counterexample on genuine multiplicative Euclidean space curves in `Papers.arxiv_2307_16782` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Theorem 3.1 (Existence): Initial Data and Regularity (Section 3, lines 295–297)

- **Compiled claim**: Given multiplicative differentiable functions $f(s) > 0_*$ and $g(s)$ on $I$, there is a unique multiplicative parametrized curve whose curvature and torsion are $\kappa(s) = f(s)$ and $\tau(s) = g(s)$.
- **Note**: Curvature and torsion are invariant under proper multiplicative rigid motions (and multiplicative arc-length reparametrization), so literal uniqueness of the curve fails unless one fixes the parametrization (multiplicative unit speed) together with an initial position $\mathbf{x}(s_0)$ and an initial right-handed multiplicative Frenet frame $(\mathbf{t}_0, \mathbf{n}_0, \mathbf{b}_0)$ at a base point $s_0 \in I$. In addition, realizing a $C^3_*$ curve with well-defined torsion requires $f$ to be $C^1_*$ and $g$ to be continuous on an open interval $(p, q)$.
- **Counterexample**: `SphericalCurves.lean`, `counterexample_existence_not_unique_without_ivp` exhibits two distinct global $C^3_*$ unit-speed space curves with identical constant $\kappa \equiv 1_*$ and $\tau \equiv 1_*$.
- **Amended results**: `exists_mulUnitSpeed_curve_of_mulCurvature_torsion_ivp` (Cauchy IVP existence), `eqOn_mulUnitSpeed_curve_of_mulCurvature_torsion_ivp` (Cauchy IVP uniqueness), `exists_mulUnitSpeed_curve_of_mulCurvature_torsion_on_Ioo` (unconditional existence), and `existsUnique_properMulRigidMotion_of_frenet_eqOn_Ioo` (Theorem 3.2, uniqueness up to a unique proper multiplicative rigid motion).

### 2. Tangential Projection Norm Sign (Section 3, line 317)

- **Compiled claim**: $\|\mathbf{x}^{\intercal_*}(s)\|_* = \langle \mathbf{x}(s), \mathbf{t}(s) \rangle_*$.
- **Note**: Because the multiplicative norm satisfies $\|\mathbf{v}\|_* \ge 0_*$ (`mulNorm_nonneg`), the norm of $\mathbf{x}^{\intercal_*}(s) = \langle \mathbf{x}(s), \mathbf{t}(s) \rangle_* \cdot_* \mathbf{t}(s)$ equals $|\langle \mathbf{x}(s), \mathbf{t}(s) \rangle_*|_*$; the unguarded equality fails whenever $\langle \mathbf{x}(s), \mathbf{t}(s) \rangle_* < 0_*$.
- **Counterexample**: `FrenetPlanes.lean`, `counterexample_mulNorm_mulTangentProj_neg` constructs a global $C^3_*$ unit-speed biregular (and twisted) curve $\gamma$ with $\langle \gamma(0_*), \mathbf{t}(0_*) \rangle_* = -_* 2_* < 0_*$ and $\|\gamma^{\intercal_*}(0_*)\|_* \neq \langle \gamma(0_*), \mathbf{t}(0_*) \rangle_*$.
- **Amended results**: `mulNorm_mulTangentProj` (`mulNorm (mulTangentProj γ s) = |mulTanComp γ s|`) and `mulNorm_mulTangentProj_of_nonneg` (with `0 ≤ mulTanComp γ s`).

### 3. Proposition 3.3 and Spherical Radius Formula (Section 3, lines 339 and 389–390)

- **Compiled claim**: In the classical coordinate transcription of Proposition 3.3 and the ensuing spherical radius identity, the multiplicative derivative $(e^{-1} /_* \kappa(s))^*$ is transcribed as $(-1 / \log \kappa(s))^*$ (line 339) and $e^{s(-1 / \log \kappa(s))'}$ (line 389).
- **Note**: Because $\log(e^{-1} /_* \kappa(s)) = -1 / \log \kappa(s)$ and $\log(f^*(s)) = s (\log f(s))'$, one has
  $$\log\bigl((e^{-1} /_* \kappa(s))^*\bigr) = s (-1 / \log \kappa(s))',$$
  without an extra outer exponential. Thus the multiplicative forms on lines 335 and 385 are exact, whereas the classical expressions on lines 339 and 389 replace $\log((e^{-1}/_*\kappa(s))^*)$ by $(e^{-1}/_*\kappa(s))^* = e^{s(-1/\log\kappa(s))'}$.
- **Counterexample**: `SphericalCurves.lean`, `counterexample_prop1_classical_exp_typo` constructs a $C^\infty_*$ unit-speed twisted curve on the unit multiplicative sphere $\mathbb{S}_*^2$ over $(e^1, e^3)$ (via the Gudermannian curve) for which both literal classical formulas on lines 339 and 389 fail at $s = e^2$.
- **Amended results**: `eq_of_isMulSphericalOn_twisted`, `val_coord_of_isMulSphericalOn_twisted`, `val_coord_of_isMulSphericalOn_twisted_classical`, `radius_eq_of_isMulSphericalOn_twisted`, `log_radius_sq_eq_of_isMulSphericalOn_twisted`, and `log_radius_sq_eq_of_isMulSphericalOn_twisted_classical`.

### 4. Spherical Curves with Vanishing Torsion (Section 3, lines 393–396)

- **Compiled claim**: If $\mathbf{x}(s) \subset \mathbb{S}_*^2$ has $\tau(s) = 0_*$, then differentiating $\langle \mathbf{x}(s), \mathbf{n}(s) \rangle_* = e^{-1} /_* \kappa(s)$ yields $\langle \mathbf{x}(s), \mathbf{b}(s) \rangle_* = 0_*$, so $\mathbf{x}(s) = (e^{-1} /_* \kappa(s)) \cdot_* \mathbf{n}(s)$ and $r = |e^{-1} /_* \kappa(s)|_*$.
- **Note**: Differentiating $\langle \mathbf{x}(s), \mathbf{n}(s) \rangle_* = e^{-1} /_* \kappa(s)$ yields $(e^{-1} /_* \kappa(s))^* = \tau(s) \cdot_* \langle \mathbf{x}(s), \mathbf{b}(s) \rangle_*$. When $\tau(s) = 0_*$, this implies that $\kappa(s)$ and $\langle \mathbf{x}(s), \mathbf{b}(s) \rangle_*$ are constant, rather than $\langle \mathbf{x}(s), \mathbf{b}(s) \rangle_* = 0_*$. Non-great small circles on $\mathbb{S}_*^2$ satisfy $\tau \equiv 0_*$ and $\kappa > 0_*$ with constant nonzero $\langle \mathbf{x}, \mathbf{b} \rangle_*$. The stated formula holds precisely when the osculating plane passes through $\mathbf{0}_*$ (a multiplicative great circle).
- **Counterexample**: `SphericalCurves.lean`, `counterexample_torsion_zero_spherical_small_circle` uses the small circle from Section 4 (line 665), verifying $\mathbf{y}(s) \in \mathbb{S}_*^2$, unit speed, $\kappa > 0_*$, $\tau \equiv 0_*$, $\langle \mathbf{y}(s), \mathbf{b}(s) \rangle_* \neq 0_*$, $\mathbf{y}(s) \neq (e^{-1} /_* \kappa(s)) \cdot_* \mathbf{n}(s)$, and $1_* \neq |e^{-1} /_* \kappa(s)|_*$.
- **Amended results**: `mulCurvature_const_of_isMulSphericalOn_torsion_zero`, `mulBinormComp_const_of_isMulSphericalOn_torsion_zero`, `radius_sq_eq_of_isMulSphericalOn_torsion_zero`, and `eq_of_isMulSphericalOn_torsion_zero`.

### 5. Proposition 4.1: Isolated Zero of Torsion (Section 4, lines 433–439)

- **Compiled claim**: If $\mathbf{x}(s) \subset \mathbb{E}_*^3$ with $\kappa \neq 0_*$ is a multiplicative rectifying curve, then nowhere is $\tau(s) = 0_*$, and $\langle \mathbf{x}(s), \mathbf{t}(s) \rangle_* = s +_* a$, $\langle \mathbf{x}(s), \mathbf{b}(s) \rangle_* = b \neq 0_*$.
- **Note**: The Frenet relation $(s +_* a) \cdot_* \kappa(s) = b \cdot_* \tau(s)$ with $b \neq 0_*$ and $\kappa(s) \neq 0_*$ shows that $\tau(s) = 0_*$ if and only if $s = -_* a$. Thus $\tau$ is nowhere $0_*$ on $I$ if and only if $-_* a \notin I$; when $-_* a \in I$, $\tau(-_* a) = 0_*$.
- **Counterexample**: `RectifyingCurves.lean`, `counterexample_chen_pr_1_torsion_zero_at_origin` shows that the arc-length reparametrization `introUnitSpeedMulRectifyingCurve` of the paper's curve in Eq. (1) is $C^3_*$, unit-speed, and multiplicatively rectifying on all of $\mathbb{R}_*$ (with $a = 0_*$), yet $\tau(0_*) = 0_*$.
- **Amended results**: `components_and_torsion_of_isMulRectifyingOn`, `mulTorsion_ne_zero_of_isMulRectifyingOn_of_neg_not_mem`, and `isMulRectifyingOn_of_tan_and_binorm_components`.

### 6. Proposition 4.2: Exponential Formula and Congruence in the Converse (Section 4, lines 479–485 and 504)

- **Compiled claims**:
  1. For a multiplicative rectifying curve, $\tau(s) /_* \kappa(s) = c \cdot_* s +_* d = e^{c \log s + \log d}$ with $c, d \in \mathbb{R}_*$, $c \neq 0_*$ (line 482).
  2. The converse statement (that $\tau(s)/_*\kappa(s) = c \cdot_* s +_* d$ implies $\mathbf{x}(s)$ is a multiplicative rectifying curve) holds (line 484).
- **Discrepancies**:
  1. By definition of $\cdot_*$ and $+_*$, $(c \cdot_* s +_* d) = e^{\log c \log s + \log d}$, omitting $\log$ on $c$ in line 482.
  2. As shown in line 504 of the paper's own proof, $\tau(s)/_*\kappa(s) = c \cdot_* s +_* d$ implies $\mathbf{x}(s) -_* (s +_* a)\cdot_*\mathbf{t}(s) -_* b\cdot_*\mathbf{b}(s)$ is constant, so $\mathbf{x}$ is multiplicatively congruent (in fact, via a multiplicative translation) to a multiplicative rectifying curve, rather than rectifying about $\mathbf{0}_*$ without translation.
- **Counterexamples**: `RectifyingCurves.lean`, `counterexample_chen_pr_2_exp_typo` (for $e^{c \log s + \log d}$ at $s = e^1$) and `counterexample_chen_pr_2_untranslated_converse` (translating `introUnitSpeedMulRectifyingCurve` by $\mathbf{e}_1$ preserves $\tau /_* \kappa = c \cdot_* s +_* d$ with $c \neq 0_*$ while breaking $\langle \mathbf{x}, \mathbf{n} \rangle_* = 0_*$).
- **Amended results**: `exists_torsion_div_curvature_of_isMulRectifyingOn`, `exists_translate_isMulRectifyingOn_iff_torsion_div_curvature`, and `exists_properMulRigidMotion_isMulRectifyingOn_iff_torsion_div_curvature`.

### 7. Theorem 4.5: Curvature Condition $\kappa_{\mathbf{y}} > 1_*$ in the Converse (Section 4, lines 572–578)

- **Compiled claim**: Conversely, $\mathbf{x}(\tilde{s}) = (a \cdot_* \sec_* \tilde{s}) \cdot_* \mathbf{y}(\tilde{s})$ ($a > 0_*$) is a multiplicative rectifying curve whenever $\mathbf{y}(\tilde{s}) \subset \mathbb{S}_*^2$ is parametrized by multiplicative arc length.
- **Note**: Multiplicative rectifying curves are required to be multiplicatively biregular ($\kappa_{\mathbf{x}} \neq 0_*$, line 422). Along $\mathbf{y} \subset \mathbb{S}_*^2$ of unit speed, $\kappa_{\mathbf{y}}^2 = 1_* +_* \beta^2$ where $\beta = \langle \mathbf{y}^{**}, \mathbf{y} \times_* \mathbf{y}^* \rangle_*$, and $\mathbf{x}^* \times_* \mathbf{x}^{**}$ vanishes precisely where $\beta = 0_*$, i.e., $\kappa_{\mathbf{y}} = 1_*$ (a multiplicative great circle). Thus $\mathbf{x}$ is biregular—and hence multiplicatively rectifying—on $(p, q) \subseteq (-\pi /_* 2, \pi /_* 2)$ if and only if $\kappa_{\mathbf{y}}(\tilde{s}) > 1_*$ everywhere on $(p, q)$.
- **Counterexample**: `RectifyingCurves.lean`, `counterexample_chen_th_1_great_circle_collinear` shows that for the multiplicative great circle $\mathbf{y}(s) = (\cos_* s, \sin_* s, 0_*)$ on $\mathbb{S}_*^2$ (which has $\kappa_{\mathbf{y}} \equiv 1_*$), $(1_* \cdot_* \sec_* s) \cdot_* \mathbf{y}(s) = (1_*, \tan_* s, 0_*)$ traces a multiplicative straight line with $\kappa_{\mathbf{x}} \equiv 0_*$, and is neither biregular nor rectifying.
- **Amended results**: `isMulBiregularOn_mulSec_smul_iff_gt_one_curvature`, `isMulRectifyingOn_mulSec_smul_iff_gt_one_curvature`, and `isMulRectifyingOn_mulSec_smul_of_spherical`.

## Source & Attribution

- **Title**: *A non-Newtonian approach in differential geometry of curves: multiplicative rectifying curves*
- **Author(s)**: Muhittin Evren Aydin, Aykut Has, Beyhan Yilmaz
- **Copyright**: Copyright © 2023 Muhittin Evren Aydin, Aykut Has, Beyhan Yilmaz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16782 (`arXiv:2307.16782`, formalized from `arXiv:2307.16782v1`, submitted 2023-07-31); arXiv math.DG
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes the compiled definitions, examples, propositions, theorems, and proofs of `Manuscript-Aydin,Has,Yilmaz.tex` (`arXiv:2307.16782v1`) in Lean 4 (`v4.36.0`), building on `Mathlib`, `TauCeti`, and `PaperLib` (notably `PaperLib.Analysis.NonNewtonian.Arithmetic`, `PaperLib.Geometry.DifferentialGeometry.FrenetSerret`, `FrenetSerretMatrix`, `FundamentalTheorem`, `Lancret`, and `CurveExistence`). All formalized declarations and proofs are `sorry`-free and rely strictly on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Where the compiled preprint contains mathematical statement discrepancies (such as missing initial-value or congruence qualifiers, missing curvature thresholds, or classical coordinate transcription slips), those discrepancies are documented in `## Formalization Notes` alongside compiling counterexamples on genuine carriers and sharp amended theorems.

## Module Map

| Module | Mathematical Scope |
|:--- |:--- |
| [`Papers/arxiv_2307_16782/`](Papers/arxiv_2307_16782/) | Umbrella module re-exporting the paper formalization |
| [`MultiplicativeEuclideanSpace.lean`](Papers/arxiv_2307_16782/MultiplicativeEuclideanSpace.lean) | Multiplicative real field $\mathbb{R}_*$ (`NonNewtonianReal.expGenerator`), trig/inverse-trig functions, multiplicative derivative and integral, $\mathbb{E}_*^n$, inner product, norm, cross product, lines/planes/spheres, proper rigid motions, vector calculus, and Section 1 planar circle |
| [`SpaceCurves.lean`](Papers/arxiv_2307_16782/SpaceCurves.lean) | Logarithmic curve bridge (`toEuclideanCurve` / `ofEuclideanCurve`), higher vector derivatives, chain rule, regularity, unit-speed curves, arc-length reparametrization existence, and biregularity |
| [`FrenetFrame.lean`](Papers/arxiv_2307_16782/FrenetFrame.lean) | Multiplicative Frenet trihedron $(\mathbf{t}, \mathbf{n}, \mathbf{b})$, curvature $\kappa$, torsion $\tau$, arbitrary-speed and unit-speed Frenet–Serret equations (vector and coordinate forms), reparametrization and proper rigid-motion invariance, and twistedness |
| [`FrenetPlanes.lean`](Papers/arxiv_2307_16782/FrenetPlanes.lean) | Osculating, normal, and rectifying planes; line and osculating-plane characterizations; spherical curves; position-vector decomposition (Eqs. (3)–(4)); tangent/normal projections; and twisted-curve witness |
| [`SphericalCurves.lean`](Papers/arxiv_2307_16782/SphericalCurves.lean) | Multiplicative Fundamental Theorem of Space Curves (existence and Cauchy/rigid-motion uniqueness via `PaperLib.Geometry.DifferentialGeometry.CurveExistence`), Proposition 3.3, spherical radius formulas, planar ($\tau = 0_*$) spherical analysis, multiplicative great circle (Section 3), and Section 3 counterexamples |
| [`RectifyingCurves.lean`](Papers/arxiv_2307_16782/RectifyingCurves.lean) | Multiplicative rectifying curves (Eq. (10)), Propositions 4.1–4.4, Theorem 4.5 spherical classification, flagship curve (Eq. (1)), and Section 4 counterexamples |

## Supporting Paper-Independent Library Module

- [`PaperLib/Geometry/DifferentialGeometry/CurveExistence.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/DifferentialGeometry/CurveExistence.lean): proves the existence and Cauchy initial-value uniqueness halves of the classical Fundamental Theorem of Space Curves in `EuclideanSpace ℝ (Fin 3)` on open intervals $(a, b)$ under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), complementing `PaperLib.Geometry.DifferentialGeometry.FundamentalTheorem`.
