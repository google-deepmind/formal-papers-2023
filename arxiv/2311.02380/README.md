# On Implicit Interpolation Models for Nonlinear Anisotropic Magnetic Material Behavior (`arXiv:2311.02380v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory of implicit anisotropic magnetic coenergy and energy
interpolation models developed by Herbert Egger and Michael Mandlmayr in `arXiv:2311.02380v1`.

## Formalization Notes

The notes below record four mathematical discrepancies encountered while formalizing the compiled
manuscript `anisotropic.tex` of Herbert Egger and Michael Mandlmayr,
*"On implicit interpolation models for nonlinear anisotropic magnetic material behavior"*,
`arXiv:2311.02380v1` (`https://arxiv.org/abs/2311.02380v1`). For each item, the Lean formalization
provides both a counterexample satisfying the paper's standing assumptions and the sharp repaired
statement.

---

### 1. Section 2.2 (`anisotropic.tex:111–113`, `arXiv:2311.02380v1`): Concavity of Inverse Axis Coenergies $\hat h_i(w_*)$

- **Compiled source text**: Section 2.2 defines $w_{*,i}(h_i) = \int_0^{h_i} b_i(s)\,\mathrm{d}s$
  and states that its inverse functions $\hat h_i(w_*)$ on $[0, \infty)$ are monotonically
  increasing *and convex*.
- **Note**: Under Assumption 1 (`anisotropic.tex:94–106`), $b_i$ is smooth,
  odd, and satisfies $0 < \underline{\beta} \le b_i'(s) \le \overline{\beta}$, so
  $w_{*,i}''(h_i) = b_i'(h_i) \ge \underline{\beta} > 0$. Because $w_{*,i}$ is strictly increasing
  and strictly convex on $[0, \infty)$, its inverse $\hat h_i : [0, \infty) \to [0, \infty)$ has
  $\hat h_i''(w_*) = -b_i'(\hat h_i(w_*)) / b_i(\hat h_i(w_*))^3 < 0$ on $(0, \infty)$ and is
  therefore **strictly concave**, rather than convex, for every $b_i$ satisfying Assumption 1 (for
  example, in Example 1 on `anisotropic.tex:221`, $\hat h_i(w_*) = c_i \sqrt{2 w_*}$). None of the
  subsequent lemmas depend on convexity of $\hat h_i$.
- **Lean counterexample and amended statement** (`Papers/arxiv_2311_02380/AxisCurves.lean`):
  - Counterexamples: `MagneticAnisotropy.not_convexOn_invAxisCoenergy` and
    `MagneticAnisotropy.not_convexOn_Ioi_invAxisCoenergy` (applicable to every `b` satisfying
    `IsPrincipalBHCurve`, instantiated e.g. by `isPrincipalBHCurve_linearBHCurve`).
  - Amended statement: `MagneticAnisotropy.strictConcaveOn_invAxisCoenergy` (and dual energy form
    `MagneticAnisotropy.strictConcaveOn_invAxisEnergy` /
    `MagneticAnisotropy.not_convexOn_invAxisEnergy` in `ConjugateDuality.lean`).

---

### 2. Section 2.4, Lemma 2 (`anisotropic.tex:135–139`, `arXiv:2311.02380v1`): Strict Exponent Bound $n > 1$ for $C^1$ Regularity

- **Compiled source statement**: Lemma 2 states that under Assumption 1 and
  constant exponent $n \ge 1$, the implicitly defined coenergy $w_*(h_1, h_2)$ is continuously
  differentiable ($C^1$), and for $n \ge 2$ it is twice continuously differentiable ($C^2$) on
  $\mathbb{R}^2 \setminus \{(0, 0)\}$ (translated to the energy model in Section 2.6).
- **Note**: At the boundary exponent $n = 1$, $t \mapsto |t|^n = |t|$ is not differentiable
  at $0$, creating a corner along the nonzero principal axes. For instance, with linear principal
  curves $b_1(s) = b_2(s) = s$ ($\underline{\beta} = \overline{\beta} = 1$, Example 1 with
  $c_1 = c_2 = 1$), equation (3) gives $w_*(h_1, h_2) = \frac{1}{2}(|h_1| + |h_2|)^2$, whose
  transverse partial derivative at $(1, 0)$ jumps from $-1$ to $+1$. More generally, for *any* pair
  $(b_1, b_2)$ satisfying Assumption 1, $w_*$ fails to be differentiable at $(1, 0)$ when $n = 1$.
  Continuous differentiability on $\mathbb{R}^2$ holds for all strict exponents $n > 1$, and the
  second assertion ($C^2$ regularity on $\mathbb{R}^2 \setminus \{(0, 0)\}$ for all $n \ge 2$,
  including $n = 2$) holds verbatim.
- **Lean counterexample and amended statement** (`Papers/arxiv_2311_02380/Differentiability.lean`,
  `Papers/arxiv_2311_02380/EnergyModel.lean`):
  - Counterexamples: `MagneticAnisotropy.not_differentiableAt_implicitCoenergy_one`,
    `MagneticAnisotropy.not_contDiff_one_implicitCoenergy_one`,
    `MagneticAnisotropy.not_contDiff_one_implicitCoenergy_linearBHCurve_one` (and dual energy forms
    `MagneticAnisotropy.not_differentiableAt_implicitEnergy_one`,
    `MagneticAnisotropy.not_contDiff_one_implicitEnergy_one`).
  - Amended statements: `MagneticAnisotropy.contDiff_one_implicitCoenergy` ($n > 1$),
    `MagneticAnisotropy.hasGradientAt_implicitCoenergy_zero` ($n > 0$ at the origin),
    `MagneticAnisotropy.contDiffAt_top_implicitCoenergy_of_axes_ne_zero` ($n > 0$ off both axes),
    and `MagneticAnisotropy.contDiffOn_two_implicitCoenergy` ($n \ge 2$ on
    $\mathbb{R}^2 \setminus \{0\}$), together with `MagneticAnisotropy.contDiff_one_implicitEnergy`
    and `MagneticAnisotropy.contDiffOn_two_implicitEnergy`.

---

### 3. Section 2.5, Remark 4(i), (iii) and Lemma 3 (`anisotropic.tex:170–174, 179–181`, `arXiv:2311.02380v1`): Sublevel Sets and Hessian Semidefiniteness

- **Compiled source statements**: Remark 4 lists general properties of a convex function
  $w_* : \mathbb{R}^2 \to \mathbb{R}$, including:
  - (i) convexity of the equality level sets $L(s) := \{(h_1, h_2) : w_*(h_1, h_2) = s\}$ (invoked
    in Lemma 3 for $1 \le n(w_*) \le \infty$), and
  - (iii) positive definiteness of the Hessian $H w_*(h_1, h_2)$ whenever $w_*$ is strictly convex
    and $C^2$ at $(h_1, h_2)$.
- **Note**:
  - In (i) and Lemma 3, convexity of $w_*$ yields convexity of the **sublevel sets**
    $\{(h_1, h_2) : w_*(h_1, h_2) \le s\}$ (the regions enclosed by the equal-coenergy contours),
    whereas equality level sets $\{(h_1, h_2) : w_*(h_1, h_2) = s\}$ are contour boundaries and are
    generally non-convex — e.g., for $w_*(h_1, h_2) = \frac{1}{2}(h_1^2 + h_2^2)$ (Example 1 with
    $c_1 = c_2 = 1, n = 2$) and $s = \frac{1}{2}$, $L(1/2)$ is the unit circle containing $(1, 0)$
    and $(-1, 0)$ but not their midpoint $(0, 0)$.
  - In (iii), strict convexity of a $C^2$ function implies that its Hessian is symmetric **positive
    semidefinite**, whereas **strong convexity** (as noted in Section 1, `anisotropic.tex:53`) yields
    positive definiteness: $w_*(h_1, h_2) = h_1^4 + h_2^4$ is $C^\infty$ and strictly convex on
    $\mathbb{R}^2$, yet $H w_*(0, 0) = 0$.
- **Lean counterexamples and amended statements** (`Papers/arxiv_2311_02380/AxisCurves.lean`,
  `Papers/arxiv_2311_02380/WellPosedness.lean`):
  - Counterexamples: `MagneticAnisotropy.not_convex_levelSet_half_norm_sq`,
    `MagneticAnisotropy.not_convex_levelSet_implicitCoenergy`, and
    `MagneticAnisotropy.not_posDef_permeabilityMatrix_quartic_zero`.
  - Amended statements: `MagneticAnisotropy.convex_sublevel_of_convexOn`,
    `MagneticAnisotropy.convex_coenergyVarSublevel`,
    `MagneticAnisotropy.convex_coenergyLinftySublevel`,
    `MagneticAnisotropy.convex_sublevel_implicitCoenergy`,
    `MagneticAnisotropy.posSemidef_permeabilityMatrix_of_strictConvexOn`, and
    `MagneticAnisotropy.posDef_permeabilityMatrix_of_strongConvexOn`.

---

### 4. Section 2.5, Proof of Lemma 4 (Eq. (7), `anisotropic.tex:191–197`, `arXiv:2311.02380v1`): Scaling Factor $\lambda^{-n}$

- **Compiled source equation**: Under $\hat h_1(w_*) = \lambda \hat h_2(w_*)$ ($\lambda > 0$) and
  $\psi(w_*) := \hat h_2^2(w_*)^{n/2}$, Eq. (7) writes
  $w_*(h_1, h_2) = \psi^{-1}(\lambda^n |h_1|^n + |h_2|^n)$.
- **Note**: Substituting $\hat h_1(w_*) = \lambda \hat h_2(w_*)$ into Eq. (3),
  $|h_1 / \hat h_1(w_*)|^n + |h_2 / \hat h_2(w_*)|^n = 1$, places $\lambda$ in the denominator of
  the first term, yielding
  $w_*(h_1, h_2) = \psi^{-1}(\lambda^{-n} |h_1|^n + |h_2|^n) = w_{*,2}(\|(\lambda^{-1} h_1, h_2)\|_n)$
  (consistent with Example 1, Eq. (8), where $\hat h_i(w_*) = c_i \sqrt{2 w_*}$ has
  $\lambda = c_1 / c_2$ and $(|h_1 / c_1|^n + |h_2 / c_2|^n)$). For $b_1 = \mathrm{linearBHCurve}\ 2$,
  $b_2 = \mathrm{linearBHCurve}\ 1$ ($\lambda = 2$), $n = 2$, and $(h_1, h_2) = (2, 0)$, Eq. (3)
  gives $w_*(2, 0) = \frac{1}{2}$, whereas $\psi^{-1}(2^2 \cdot 2^2 + 0) = 8$. The convexity
  statement of Lemma 4 itself is unaffected and holds verbatim for all $n \ge 1$
  and $\lambda > 0$.
- **Lean counterexample and amended equation** (`Papers/arxiv_2311_02380/WellPosedness.lean`):
  - Counterexample to $\lambda^n$: `MagneticAnisotropy.eq_special_pos_exponent_counterexample`.
  - Repaired explicit formulas and verbatim convexity theorem:
    `MagneticAnisotropy.implicitCoenergy_eq_coenergyPsiInv`,
    `MagneticAnisotropy.implicitCoenergy_eq_axisCoenergy_weightedLpNorm`, and
    `MagneticAnisotropy.convexOn_implicitCoenergy_of_proportional`.

## Source & Attribution

- **Title**: On implicit interpolation models for nonlinear anisotropic magnetic material behavior
- **Authors**: Herbert Egger and Michael Mandlmayr
- **Copyright**: Copyright © 2023 Herbert Egger and Michael Mandlmayr (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2311.02380v1](https://arxiv.org/abs/2311.02380v1) (formalized version: `arXiv:2311.02380v1`, submitted 2023-11-04)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is licensed under CC BY 4.0 without warranties of any kind, as set forth in Section 5 of the [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2311_02380/` and `Papers/arxiv_2311_02380/*.lean`, together with `README.md`, are an AI-generated mathematical formalization adapted from `arXiv:2311.02380v1` (`anisotropic.tex`), translating the paper's definitions, constitutive models, lemmas, analytical examples, and proofs into machine-checked Lean 4. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

Every formalizable mathematical definition, assumption, lemma, remark, constitutive equation, and
analytical example in the compiled manuscript `anisotropic.tex`
(Sections 1–4) is proved in **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no external axiom pillars or conditional conjecture hypotheses.

- **Carriers**: Planar magnetic fields $h = (h_1, h_2)$ and magnetic fluxes $b = (b_1, b_2)$ are
  modeled on the canonical two-dimensional Euclidean inner-product space
  `EuclideanSpace ℝ (Fin 2)`, constitutive laws via Fréchet gradients (`gradient`), differential
  reluctivity and permeability tensors via `fderiv` and symmetric $2 \times 2$ real matrices
  (`Matrix (Fin 2) (Fin 2) ℝ`), principal-axis coenergies and energies via `intervalIntegral`, and
  convex duality via `TauCeti.fenchelConjugate`.
- **Numerical figures**: Section 3, Example 2 (`anisotropic.tex:273–283`) consists solely of plots
  computed from an external experimental data table (`[Table 1, martin16]`) not included in the
  source manuscript and contains no additional mathematical statements beyond the variable-exponent
  contour and axis properties proved in Section 2.

## Section-to-Module Mapping

| Paper Section (`anisotropic.tex`) | Lean Module | Contents |
|:--- |:--- |:--- |
| Section 1 (Eqs. (1)–(2)), Section 2.1 (Assumption 1), Section 2.2, Section 2.5 (Remark 4) | `Papers/arxiv_2311_02380/AxisCurves.lean` | Planar `EuclideanSpace ℝ (Fin 2)` helpers, constitutive gradients and inverse reluctivity/permeability Hessians, Remark 4 sublevel/slice/Hessian theorems and counterexamples, `IsPrincipalBHCurve`, smooth inversion `invBHCurve`, linear and nonlinear saturating witnesses, and `axisCoenergy` / `invAxisCoenergy` calculus and strict concavity. |
| Sections 2.4–2.5 (Lemmas 2–3), Section 3 (Eqs. (8)–(9)) | `Papers/arxiv_2311_02380/WeightedLp.lean` | $C^1$/$C^2$ regularity, $n = 1$ non-differentiability, and $1 < n < 2$ second-derivative blow-up of $t \mapsto \lvert t\rvert^n$; weighted planar $\ell^n$ norms and sublevel convexity ($1 \le n \le \infty$); weighted Hölder inequality; closed-form potentials and off-axis hard magnetization. |
| Section 1 (Eq. (3)), Section 2.3 (Lemma 1), Section 2.5 (Lemmas 3–4, Eq. (7)) | `Papers/arxiv_2311_02380/WellPosedness.lean` | Implicit coenergy contour equation and `implicitCoenergy`; unique solvability, continuity, quadratic bounds, superlinear coercivity, reflection symmetries, and axis reproduction; monotone variable-exponent uniqueness vs. smooth 3-solution non-uniqueness; contour/slice convexity and global convexity in the proportional case $\hat h_1 = \lambda \hat h_2$. |
| Section 2.4 (Lemma 2, Remarks 2–3) | `Papers/arxiv_2311_02380/Differentiability.lean` | Positive discriminant `coenergyDiscriminant`, derivative-free constitutive law, $C^1$ regularity on $\mathbb{R}^2$ and principal-axis collinearity for $n > 1$, non-differentiability at $n = 1$, $C^2$ regularity on $\mathbb{R}^2 \setminus \{0\}$ for $n \ge 2$ with closed-form permeability entries, and $1 < n < 2$ axis blow-up. |
| Section 1, Section 2.6, Section 3 | `Papers/arxiv_2311_02380/ConjugateDuality.lean` | Dual axis energies `axisEnergy` / `invAxisEnergy`, scalar Young duality, proportionality equivalence across coenergy and energy settings, and 2D Legendre–Fenchel conjugacy (`TauCeti.fenchelConjugate`) for nonlinear proportional potentials. |
| Section 1 (Eq. (4)), Section 2.6, Sections 3–4 (Eqs. (8)–(9)) | `Papers/arxiv_2311_02380/EnergyModel.lean` | Implicit energy functional `implicitEnergy`, transfer of well-posedness, regularity, convexity, and $1 < p < 2$ principal-axis reluctivity singularities, Example 1 benchmark (`c₁ = 2, c₂ = 1, n = 13/3, p = 13/10`), and nonlinear proportional Legendre–Fenchel duality with saturating material witness. |
| Umbrella | `Papers/arxiv_2311_02380/` | Public re-export of all six modules. |
