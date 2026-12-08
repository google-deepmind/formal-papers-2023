# Egan conjecture holds (`arXiv:2310.10816v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations below refer to the compiled LaTeX source `egans-conjecture.tex` of Sergei Drozdov, *"Egan conjecture holds"*, `arXiv:2310.10816v2` (2023-10-16).

### 1. Strict Off-Diagonal Hypotheses in the $2 \times 2$ Lorentz SVD Lemma (Section 2, Step 3)

- **Source location**: `arXiv:2310.10816v2`, Section 2, Step 3 (lines 415–452 and 458–507 of `egans-conjecture.tex`, equations `\eqref{eq:sqrts}`–`\eqref{eq:cosh}`, and lines 613–647).
- **Note**: In the $2 \times 2$ Lorentz singular value decomposition lemma for
  $$A = \begin{pmatrix} X & Y \\ Z & T \end{pmatrix},$$
  the lemma states strict positivity hypotheses $|Z - Y| > 0$ and $|Z + Y| > 0$ and asserts $|Z - Y| > |Z + Y|$ when specialized to $X = bc \cos\alpha$, $Y = c \sin\alpha$, $Z = -b \sin\alpha$, and $T = \cos\alpha$. When the circumradii are equal ($b = c > 1$, $\alpha \in (0, \pi/2)$), one has $|Z + Y| = |(c - b)\sin\alpha| = 0$ (so $|Z + Y| > 0$ fails); when the circumcenters coincide ($\alpha = 0$), both $|Z - Y| = 0$ and $|Z + Y| = 0$ (so $|Z - Y| > 0$, $|Z + Y| > 0$, and $|Z - Y| > |Z + Y|$ all fail).
- **Lean counterexample**: [`Papers.arxiv_2310_10816.sphericalCorner_offDiag_sum_eq_zero`](Papers/arxiv_2310_10816/LorentzSVD.lean) proves that for any $b > 0$ and $\alpha \in [0, \pi/2)$ satisfying $(2b)\sin\alpha < (b^2 - 1)\cos\alpha$, setting $Y = b \sin\alpha$ and $Z = -b \sin\alpha$ yields $|Z + Y| = 0$.
- **Sharp repaired formalization**: Because $\operatorname{arsinh}(0) = 0$ and $\cosh(0) = 1$, the hyperbolic boost formulas in `\eqref{eq:arcsinh}`–`\eqref{eq:cosh}` remain valid whenever $|Z - Y| < X - T$, $|Z + Y| < X + T$, and $XT - ZY > 0$, without requiring $|Z - Y| > 0$ or $|Z + Y| > 0$. [`Papers.arxiv_2310_10816.exists_lorentzSVD2`](Papers/arxiv_2310_10816/LorentzSVD.lean) proves the decomposition under these sharp hypotheses (and [`Papers.arxiv_2310_10816.exists_lorentzSVD2_strict`](Papers/arxiv_2310_10816/LorentzSVD.lean) additionally records the lemma under the verbatim strict hypotheses).

### 2. Strict vs. Non-Strict Inequality in the Spherical Grace–Danielsson Corollary (Section 3, Corollary `\label{cor:sphgd}`)

- **Source location**: `arXiv:2310.10816v2`, Section 3, Corollary `\label{cor:sphgd}` (lines 950–988 of `egans-conjecture.tex`).
- **Note**: For a spherical simplex $U$ with $n + 1$ vertices on $S^n$ ($n \ge 2$), circumradius $\beta$, inradius $\Gamma$, and distance $\alpha$ between the circumcenter $O$ and incenter $I$, Corollary `\label{cor:sphgd}` sets $R = \tan\beta$, $r = \tan\Gamma$, $d = \tan\alpha$ and concludes the strict inequality
  $$(R - n r)(R + (n - 2)r) > d^2$$
  from $(R - r)^2 - (1 + R r)^2 d^2 \ge (n - 1)^2 (1 + d^2) r^2$ by invoking $1 + R r > 1$ and $1 + d^2 > 1$. When $O = I$ (such as for a regular spherical simplex), $\alpha = 0$ and $d = 0$, so $1 + d^2 = 1$, $R = \sqrt{n}$, $r = 1 / \sqrt{n}$, and both sides equal $0$:
  $$(R - n r)(R + (n - 2)r) = 0 = d^2.$$
- **Lean counterexample**: [`Papers.arxiv_2310_10816.stdOrthonormalSphericalSimplex_grace_danielsson_eq_zero`](Papers/arxiv_2310_10816/SphericalInequality.lean) proves that for every $n \ge 2$, the standard orthonormal spherical simplex `InnerProductGeometry.stdOrthonormalSphericalSimplex (n + 1)` on $S^n \subset \mathbb{R}^{n+1}$ has coinciding circumcenter and incenter ($d = 0$), $R = \sqrt{n}$, $r = (\sqrt{n})^{-1}$, and satisfies $(R - n r)(R + (n - 2)r) = 0 = d^2$.
- **Sharp repaired formalization**: [`Papers.arxiv_2310_10816.spherical_grace_danielsson_inequality`](Papers/arxiv_2310_10816/SphericalInequality.lean) proves the sharp non-strict spherical Grace–Danielsson inequality $d^2 \le (R - n r)(R + (n - 2)r)$ for all $n \ge 2$, and [`Papers.arxiv_2310_10816.spherical_grace_danielsson_strict_of_ne`](Papers/arxiv_2310_10816/SphericalInequality.lean) proves the strict inequality $d^2 < (R - n r)(R + (n - 2)r)$ whenever $O \ne I$.

## Source & Attribution

- **Title**: *Egan conjecture holds*
- **Author(s)**: Sergei Drozdov
- **Copyright**: Copyright © 2023 Sergei Drozdov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10816 (`arXiv:2310.10816v2`, submitted 2023-10-16); arXiv math.MG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes all definitions, intermediate lemmas, propositions, theorems, and corollaries of Sergei Drozdov's paper *"Egan conjecture holds"* (`arXiv:2310.10816v2`, `egans-conjecture.tex`) in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Spherical simplices, polarity, and Satô's duality** (Section 2, Definitions 2.1–2.3 and Theorem `\label{adjacent}`): formalized in the reusable library modules [`PaperLib/Geometry/Sphere/PolarSimplex.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Sphere/PolarSimplex.lean) and [`PaperLib/Geometry/Sphere/PolarDuality.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Sphere/PolarDuality.lean), including biorthogonal expansions, facet distances, Satô's circumsphere–insphere duality ($\beta + B = \pi / 2$ and $O_u = I_v$), canonical involutive polar construction, and benchmark witnesses.
2. **Lorentz singular value decomposition and Lorentzian null-cone trace inequality** (Section 2, Steps 1–6 and Theorem `\label{th:main}`): formalized in [`LorentzSVD.lean`](Papers/arxiv_2310_10816/LorentzSVD.lean), [`LorentzNullCone.lean`](Papers/arxiv_2310_10816/LorentzNullCone.lean), and [`SphericalInequality.lean`](Papers/arxiv_2310_10816/SphericalInequality.lean), proving that for mutually polar spherical simplices $U, V$ in $\mathbb{R}^n$ ($n \ge 3$) with circumradii $\beta, \gamma$ and central angle $\alpha = \angle(O_u, O_v)$,
   $$\sqrt{(bc - 1)^2 \cos^2 \alpha - (b + c)^2 \sin^2 \alpha} \ge n - 2 \qquad (b = \tan \beta,\ c = \tan \gamma),$$
   with equality $= 1$ when $n = 3$ and equivalence to the Cho–Naranjo spherical triangle identity $\sin^2(R - r) - \sin^2 r \cos^2 R = \sin^2 d$.
3. **Spherical and Euclidean Grace–Danielsson inequalities — Egan conjecture** (Section 3, Corollary `\label{cor:sphgd}` and Theorem `\label{th:ecproof}`): formalized in [`SphericalInequality.lean`](Papers/arxiv_2310_10816/SphericalInequality.lean) and [`EuclideanInequality.lean`](Papers/arxiv_2310_10816/EuclideanInequality.lean), proving the spherical inequality $(R - n r)(R + (n - 2)r) \ge d^2$ (strict whenever $O \ne I$) and, via the large-sphere limit $H \to \infty$, the Euclidean Egan conjecture
   $$(R - n r)(R + (n - 2)r) \ge d^2$$
   for every Euclidean $n$-simplex in $\mathbb{R}^n$ ($n \ge 2$), together with the $n = 3$ tetrahedron specialization and a regular-simplex sharpness witness attaining equality.

Two minor boundary refinements in `arXiv:2310.10816v2` (off-diagonal strictness in the $2 \times 2$ Lorentz SVD lemma of Section 2, Step 3, and strict vs. non-strict inequality when $O = I$ in Corollary `\label{cor:sphgd}` of Section 3) are documented with formal counterexamples and sharp amended statements in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Location (`arXiv:2310.10816v2`) | Lean Module | Key Declarations |
|---|---|---|
| Root export | [`Papers/arxiv_2310_10816/`](Papers/arxiv_2310_10816/) | Re-exports all modules below |
| Sec. 2, Defs. 2.1–2.3 (spherical simplex, circumsphere, insphere, polarity) | [`PaperLib/Geometry/Sphere/PolarSimplex.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Sphere/PolarSimplex.lean) | `InnerProductGeometry.SphericalSimplex`, `IsNondegenerate`, `IsCircumsphere`, `IsInsphere`, `MutuallyPolar` |
| Sec. 2, Thm. `\label{adjacent}` ($\beta + B = \pi / 2$, $O_u = I_v$) | [`PaperLib/Geometry/Sphere/PolarDuality.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Sphere/PolarDuality.lean) | `MutuallyPolar.isInsphere_iff_isCircumsphere`, `MutuallyPolar.circumradius_add_inradius_eq_pi_div_two_and_center_eq`, `IsNondegenerate.polar` |
| Sec. 2, Steps 2–4 (`\eqref{eq:sqrts}`–`\eqref{eq:cosh}`, Lorentz SVD & cone reduction) | [`LorentzSVD.lean`](Papers/arxiv_2310_10816/LorentzSVD.lean) | `exists_lorentzSVD2`, `exists_lorentzSVD2_strict`, `exists_lorentzSVD2_sphericalCorner`, `lorentzConeReduction` |
| Sec. 2, Steps 5–6 (`\eqref{eq:g}`, Lorentzian trace bound & $n = 3$ equality) | [`LorentzNullCone.lean`](Papers/arxiv_2310_10816/LorentzNullCone.lean) | `lorentzMetricDiag`, `trace_lorentzMetricDiag_nonneg`, `trace_lorentzMetricDiag_eq_zero_three` |
| Sec. 2, Step 1 (`\eqref{eq:betagamma2}`–`\eqref{eq:ineq3}`), Thm. `\label{th:main}`, `\eqref{spherical}` | [`SphericalInequality.lean`](Papers/arxiv_2310_10816/SphericalInequality.lean) | `circumradius_add_gt_angle_add_pi_div_two`, `spherical_polar_simplex_inequality`, `spherical_polar_simplex_inequality_of_finrank`, `spherical_polar_simplex_eq_three`, `cho_naranjo_spherical_triangle_eq` |
| Sec. 3, Cor. `\label{cor:sphgd}` (spherical Grace–Danielsson inequality) | [`SphericalInequality.lean`](Papers/arxiv_2310_10816/SphericalInequality.lean) | `spherical_grace_danielsson_inequality`, `spherical_grace_danielsson_strict_of_ne`, `stdOrthonormalSphericalSimplex_grace_danielsson_eq_zero` |
| Sec. 3, Thm. `\label{th:ecproof}` (Egan conjecture / $n$-D Grace–Danielsson inequality) | [`EuclideanInequality.lean`](Papers/arxiv_2310_10816/EuclideanInequality.lean) | `egan_conjecture`, `egan_conjecture_of_finrank`, `grace_danielsson_tetrahedron`, `egan_conjecture_regular_simplex_eq_zero` |
