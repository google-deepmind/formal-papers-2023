# Singular Minimal Ruled Surfaces (`arXiv:2308.05499v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Muhittin Evren Aydin and Ayla Erdur Kara, *"Singular Minimal Ruled
Surfaces"* (`arXiv:2308.05499v1`, `main.tex` lines 1–495), placed
entirely inside `namespace Papers.arxiv_2308_05499` and verified strictly **under standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or external
megatheorems.

## Formalization Notes

All notes below pertain strictly to the compiled source of Muhittin Evren Aydin and Ayla Erdur
Kara, *"Singular Minimal Ruled Surfaces"* (`arXiv:2308.05499v1`,
`main.tex`, lines 1–495).

---

### 1. Sections 1–2: Factor-of-2 Normalization Shift Between Eq. (2) and Eq. (3)

- **Source location**: `main.tex`, Section 1, line 118
  (Eq. (2)) and Section 2, lines 170–174 (mean curvature formula and
  Eq. (3)).
- **Note**: Eq. (2) defines an $\alpha$-singular maximal spacelike
  surface by
  $$H = \alpha \frac{\langle N, \vec{v} \rangle_L}{\langle X, \vec{v} \rangle_L},$$
  whereas line 170 defines the Lorentzian mean curvature with a leading factor $-\frac{1}{2}$:
  $$H = -\frac{1}{2} \frac{G(X_s, X_t, X_{ss}) - 2F(X_s, X_t, X_{st}) + E(X_s, X_t, X_{tt})}{|E G - F^2|^{3/2}}.$$
  Substituting this expression for $H$ into Eq. (2) produces a factor of
  $2\varepsilon\alpha$ on the right-hand side of Eq. (3) rather than
  $\varepsilon\alpha$ (line 174). Conversely, Eq. (3) as printed corresponds to
  $2H = \alpha \langle N, \vec{v} \rangle_L / \langle X, \vec{v} \rangle_L$ (parameter
  $\alpha/2$ in Eq. (2)).
- **Lean counterexample**:
  [`not_isAlphaSingularMaximalOn_one_lorentzCatenaryCylinder`](Papers/arxiv_2308_05499/LorentzSurfaces.lean) proves that the
  spacelike hyperbolic-catenary cylinder $X(s, t) = (t, \sinh s, \cosh s)$ with $\vec{v} = (0, 0, -1)$
  satisfies Eq. (3) with $\varepsilon = -1$ and $\alpha = 1$
  (`SatisfiesLorentzAuxEqOn (-1) 1`), yet fails Eq. (2) at $\alpha = 1$
  (`¬ IsAlphaSingularMaximalOn 1`); instead,
  [`satisfiesLorentzAuxEqOn_lorentzCatenaryCylinder`](Papers/arxiv_2308_05499/LorentzSurfaces.lean) shows it is
  $(1/2)$-singular maximal.
- **Formalization**: Both predicates are defined separately (`IsAlphaSingularMaximalOn` and
  `SatisfiesLorentzAuxEqOn`), and
  [`isAlphaSingularMaximalOn_iff_satisfiesLorentzAuxEqOn`](Papers/arxiv_2308_05499/LorentzSurfaces.lean) proves the exact
  equivalence `IsAlphaSingularMaximalOn α v X U ↔ ... ∧ SatisfiesLorentzAuxEqOn (-1) (2 * α) v X U`.
  Consequently, the exceptional parameter $\alpha_3 = -1/2$ in Eq. (3) in Section 4
  corresponds to $\alpha = -1/4$ in Eq. (2).

---

### 2. Section 3: Theorem 3.1 — Omitted $\alpha \neq 0$ and Non-Conical $P \neq 0$ Hypotheses

- **Source location**: `main.tex`, Section 3, lines
  207 and 218–220 (Theorem 3.1).
- **Note**: Theorem 3.1 asserts without qualification that planes and
  $\alpha$-catenary cylinders in $\mathbb{R}^3$ are the only singular minimal ruled surfaces. Two
  necessary hypotheses are missing from the theorem statement:
  1. **$\alpha \neq 0$**: As remarked in Section 1 (lines 103 and 128), $\alpha = 0$ corresponds to
     classical minimal surfaces, which include non-cylindrical ruled helicoids.
  2. **Non-conicality ($P(s) = (w(s), w'(s), \gamma'(s)) \not\equiv 0$)**: Line 207 introduces
     $P(s)$ in the spherical moving frame and assumes $P(s) \neq 0$ on $I$ without ruling out the
     conical/developable branch $P \equiv 0$ (which contains singular minimal circular cones).
- **Lean counterexamples**:
  - [`helicoid_singularMinimal_zero`](Papers/arxiv_2308_05499/EuclideanClassification.lean) proves at $\alpha = 0$ that the
    right helicoid $X(s, t) = (t\cos s, t\sin s, s + 1)$ over $(0, 1) \times (-1/2, 1/2)$ with
    $\vec{v} = (0, 0, 1)$ is regular ($\gamma' \neq 0$, $\|w\| = 1$, $X_s \times X_t \neq 0$),
    $0$-singular minimal (`IsSingularMinimalOn 0`), non-cylindrical, and non-planar.
  - [`circularCone_singularMinimal_pos`](Papers/arxiv_2308_05499/EuclideanClassification.lean) proves for every
    $\alpha > 0$ that the circular half-cone $X(s, t) = (1 + t)(c\cos s, c\sin s, s_0)$ with
    $c = (1 + \alpha)^{-1/2}$, $s_0 = \sqrt{\alpha}\,c$, and $\gamma = w$ over
    $(0, 1) \times (0, 1)$ satisfies $\gamma' \neq 0$, $\|w\| = 1$, $P \equiv 0$, and
    `IsSingularMinimalOn α`, while being neither cylindrical nor planar.
- **Formalization**: [`theorem_E`](Papers/arxiv_2308_05499/EuclideanClassification.lean) establishes for all $\alpha \neq 0$ the
  exact trichotomy ($\alpha$-catenary cylinder, plane parallel to $\vec{v}$, or non-cylindrical
  with $P \equiv 0$), and [`theorem_E_repaired`](Papers/arxiv_2308_05499/EuclideanClassification.lean) adds the hypothesis
  `¬ IsCylindricalDirectionOn w I → ∃ s ∈ I, euclideanP γ w s ≠ 0` to obtain the sharp two-way
  classification.

---

### 3. Section 4: Proposition 4.1 — Simultaneous Orthogonality $\langle \gamma', w \rangle_L = 0$ and $\langle \gamma', w' \rangle_L = 0$

- **Source location**: `main.tex`, Section 4, lines
  295–321 (Proposition 4.1).
- **Note**: Given a spacelike non-cylindrical ruled surface $X_1(s, t) = \gamma_1(s) + t w(s)$
  with $\langle \gamma_1', w \rangle_L = 0$, $\langle w, w \rangle_L = 1$, and
  $\langle w', w' \rangle_L = \pm 1$, Proposition 4.1 claims there exists a
  reparametrization $X(s, t) = \gamma(s) + t w(s)$ satisfying both $\langle \gamma', w \rangle_L = 0$
  and $\langle \gamma', w' \rangle_L = 0$. In fact, shifting the directrix along rulings by
  $\gamma(s) = \gamma_1(s) + \lambda(s) w(s)$ uniquely forces the striction curve
  $\lambda(s) = -\delta \langle \gamma_1'(s), w'(s) \rangle_L$ (where
  $\delta = \langle w', w' \rangle_L \in \{\pm 1\}$) in order to achieve
  $\langle \gamma', w' \rangle_L = 0$, leaving $\langle \gamma', w \rangle_L = \lambda'(s)$
  non-zero whenever $\langle \gamma_1', w' \rangle_L$ is non-constant. Moreover, the ansatz
  $\gamma(s) = y_1(s)\gamma_1(s) + y_2(s) w(s)$ in lines 312–319 does not represent a
  reparametrization of the same ruled surface when $y_1 \neq 1$.
- **Lean counterexample**: [`prop_4_1_counterexample`](Papers/arxiv_2308_05499/LorentzNonNull.lean) exhibits
  $X_1(s, t) = (s\cos s - \sin s, s\sin s + \cos s, s) + t(\cos s, \sin s, 0)$ over
  $I \times J = (2, 4) \times (0, 1)$, proving that all hypotheses of Proposition 4.1
  hold ($\langle \gamma_1', \gamma_1' \rangle_L = s^2 - 1 > 0$, $\langle \gamma_1', w \rangle_L = 0$,
  $\langle w, w \rangle_L = 1$, $\langle w', w' \rangle_L = 1$, and $X_1$ is everywhere spacelike on
  $I \times J$), yet no $C^1$ shift $\gamma_1(s) + \lambda(s) w(s)$—nor even any unit-speed
  reparametrization $\gamma_1(\varphi(u)) + \mu(u) w(\varphi(u))$ with $(\varphi')^2 = 1$—can
  simultaneously satisfy $\langle \gamma', w \rangle_L = 0$ and $\langle \gamma', w' \rangle_L = 0$.
- **Formalization**: [`lorentz_striction_reparam`](Papers/arxiv_2308_05499/LorentzNonNull.lean) constructs the canonical striction
  curve $\gamma_{\mathrm{str}}(s) = \gamma_1(s) - \delta\langle \gamma_1'(s), w'(s) \rangle_L w(s)$
  satisfying $\langle \gamma_{\mathrm{str}}', w' \rangle_L = 0$ and proves the exact compatibility
  criterion for $\langle \gamma_{\mathrm{str}}', w \rangle_L = 0$. The downstream proof of
  Theorem 4.2 (`lorentz_nonNull_frame_derivs`, `lorentz_nonNull_poly_eq`,
  `lorentz_L1_noncylindrical_impossible`) retains $p_0 := \langle \gamma', w \rangle_L$ without
  assuming $p_0 = 0$.

---

### 4. Section 4: Theorem 4.2 — Omitted $\alpha \neq 0$, $\alpha \neq -1/4$ ($\alpha_3 \neq -1/2$), and $P \neq 0$ Hypotheses

- **Source location**: `main.tex`, Section 4, lines
  325–363 (Theorem 4.2).
- **Note**: Theorem 4.2 asserts that every spacelike non-planar ruled surface with
  non-degenerate $w'$ that is $\alpha$-singular maximal must be cylindrical. Its proof invokes
  Proposition 4.1 to set $\langle \gamma', w \rangle_L = 0$ and omits three hypotheses:
  1. **$\alpha \neq 0$**: classical minimal ($0$-singular maximal) spacelike helicoids are
     non-cylindrical and non-planar.
  2. **Non-conicality ($P(s) = (\gamma'(s), w(s), w'(s)) \not\equiv 0$)**: the proof divides by
     $P$ without ruling out $P \equiv 0$, which admits non-cylindrical spacelike circular cones.
  3. **$\alpha \neq -1/4$ (equivalently $\alpha_3 \neq -1/2$ in Eq. (3)) when $w'$
     is timelike ($\delta = -1$)**: retaining $p_0 = \langle \gamma', w \rangle_L$ produces the
     factor $(2\alpha_3 + 1) p_0 \langle w, \vec{v} \rangle_L = 0$ (where $2\alpha_3 + 1 = 4\alpha + 1$
     under Eq. (2)). For $\alpha = -1/4$ ($\alpha_3 = -1/2$) and timelike
     $w'$, genuine non-cylindrical, non-planar, non-conical ($P \neq 0$) examples exist even when
     $\langle \gamma', w' \rangle_L = 0$ (and necessarily $\langle \gamma', w \rangle_L \neq 0$).
- **Lean counterexamples**:
  - [`helicoid_alphaMaximal_zero`](Papers/arxiv_2308_05499/LorentzNonNullExamples.lean): at $\alpha = 0$, the spacelike
    helicoid $X(s, t) = (2\cos s, 2\sin s, s + 2) + t(\cos s, \sin s, 0)$ over
    $(0, 1) \times (0, 1)$ satisfies $\langle \gamma', \gamma' \rangle_L = 3 > 0$,
    $\langle \gamma', w \rangle_L = 0$, $\langle w, w \rangle_L = 1$,
    $\langle w', w' \rangle_L = 1$, $P = 1 \neq 0$, and `IsAlphaSingularMaximalOn 0`, yet is
    neither cylindrical nor planar.
  - [`circularCone_alphaMaximal_pos`](Papers/arxiv_2308_05499/LorentzNonNullExamples.lean): for every $0 < \alpha < 1/2$,
    the spacelike circular cone $X(s, t) = (1 + t) w(s)$ with $c = (1 - 2\alpha)^{-1/2}$,
    $s_0 = \sqrt{2\alpha}\,c$, and $\gamma(s) = w(s) = (c\cos(s/c), c\sin(s/c), s_0)$ satisfies
    $\langle \gamma', \gamma' \rangle_L = 1 > 0$, $\langle w, w \rangle_L = 1$,
    $\langle w', w' \rangle_L = 1$, $P \equiv 0$, and `IsAlphaSingularMaximalOn α`, yet is
    neither cylindrical nor planar.
  - [`nonNull_delta_neg_neg_quarter`](Papers/arxiv_2308_05499/LorentzNonNullExamples.lean): at $\alpha = -1/4$
    ($\alpha_3 = -1/2$), the $C^3$ spacelike ruled surface over $(1/2, 1) \times (-1/4, 1/4)$ with
    timelike $w'(s)$ ($\delta = -1$, $w(s) = (\cosh s, 0, \sinh s)$),
    $\langle \gamma', \gamma' \rangle_L > 0$, $\langle \gamma', w' \rangle_L = 0$, and $P \neq 0$
    satisfies `IsAlphaSingularMaximalOn (-1/4)` (`SatisfiesLorentzAuxEqOn (-1) (-1/2)`), yet is
    neither cylindrical nor planar.
- **Formalization**: [`lorentz_L1_repaired`](Papers/arxiv_2308_05499/LorentzNonNullTheorem.lean) and
  [`lorentz_L1_isAlphaSingularMaximal`](Papers/arxiv_2308_05499/LorentzNonNullTheorem.lean) prove that for $\alpha_3 \neq 0$
  and $2\alpha_3 + 1 \neq 0$ (resp. $\alpha \neq 0$ and $4\alpha + 1 \neq 0$ in Eq. (2)),
  every $C^3$ spacelike ruled surface with non-null $w'$ satisfying
  the PDE on $I \times J$ is either cylindrical or conical ($P \equiv 0$). When both
  $\langle \gamma', w \rangle_L = 0$ and $\langle \gamma', w' \rangle_L = 0$ hold,
  [`lorentz_L1_of_orth_and_striction`](Papers/arxiv_2308_05499/LorentzNonNullTheorem.lean) recovers nonexistence of $P \neq 0$
  solutions for every $\alpha_3 \neq 0$.

---

### 5. Section 4: Setup & Theorem 4.3 — Normalization Typo, Factor-of-2 / Sign Discrepancies, Simultaneous Affine / Unit-Speed Reparametrization, and Omitted $\alpha \notin \{0, -1/4\}$

- **Source location**: `main.tex`, Section 4, lines
  365–436 (setup and Theorem 4.3).
- **Discrepancies**:
  1. **Line 367 typo**: Writes $\langle \gamma(s), \gamma(s) \rangle_L = 1$ instead of the unit-speed
     tangent condition $\langle \gamma'(s), \gamma'(s) \rangle_L = 1$ used immediately on line 369
     for the orthonormal frame $\{\gamma', w, \gamma' \times_L w\}$.
  2. **Lines 371–380 and 419–435 (affine parameter vs. unit speed, and factor-of-2 arithmetic)**:
     After reparametrizing $w$ to be affine ($w(s) = s\vec{a} + \vec{b}$, hence $w'' = 0$), lines
     384–435 continue to assume unit speed $\langle \gamma', \gamma' \rangle_L = 1$; in general, a
     single $s$-reparametrization cannot preserve both $w'' = 0$ and
     $\langle \gamma', \gamma' \rangle_L = 1$ simultaneously. In addition, the proof in lines
     425–435 implicitly uses $\alpha \neq 0$ when canceling $2\alpha Q^2$ and writes
     $Q'\langle \gamma, \vec{v} \rangle_L + \alpha Q b = 0$ and $Q' a + 2\alpha Q^2 b = 0$ (hence
     deducing $\langle \gamma, \vec{v} \rangle_L = a / Q$ instead of $a / (2Q)$ and overlooking the
     sign $\sigma_0 \in \{\pm 1\}$ from $w \times_L w' = -\sigma_0 w'$).
  3. **Omitted $\alpha \neq 0$ and $\alpha \neq -1/4$ (without assuming $w'' = 0$ alongside unit
     speed)**: Without simultaneously imposing $w'' = 0$, Theorem 4.3 fails both at
     $\alpha = 0$ (even with affine $w$ and unit-speed $\gamma$) and at $\alpha = -1/4$
     ($\alpha_3 = -1/2$ in Eq. (3)), where unit-speed non-cylindrical,
     non-planar B-scrolls exist.
- **Lean counterexamples**:
  - [`minimal_unitSpeed_bScroll_zero`](Papers/arxiv_2308_05499/LorentzNullExamples.lean) exhibits at $\alpha = 0$ the
    unit-speed B-scroll $\gamma(s) = (-\frac{1}{2}s^2, -\frac{1}{6}s^3 + s, -\frac{1}{6}s^3 + 1)$,
    $w(s) = (1, s, s) = s(0, 1, 1) + (1, 0, 0)$ over $(0, 1) \times (0, 1)$, satisfying
    $\langle \gamma', \gamma' \rangle_L = 1$, $\langle \gamma', w \rangle_L = 0$,
    $\langle w, w \rangle_L = 1$, lightlike $w'$, and `IsAlphaSingularMaximalOn 0`, yet neither
    cylindrical nor planar.
  - [`polynomial_bScroll_neg_quarter`](Papers/arxiv_2308_05499/LorentzNullExamples.lean) and
    [`unitSpeed_bScroll_neg_quarter`](Papers/arxiv_2308_05499/LorentzNullExamples.lean) construct an explicit $C^2$
    unit-speed spacelike B-scroll at $\alpha = -1/4$ ($\alpha_3 = -1/2$ in Eq. (3))
    via arc-length reparametrization of
    $\gamma(s) = (-2s^3, -s^4 + 10s, -s^4 - 3s^2 + 10s)$ and $w(s) = (1, s, s)$, satisfying
    $\langle \gamma_t', \gamma_t' \rangle_L = 1$, $\langle \gamma_t', w_t \rangle_L = 0$,
    $\langle w_t, w_t \rangle_L = 1$, lightlike $w_t'$, and `IsAlphaSingularMaximalOn (-1/4)`, yet
    neither cylindrical nor planar.
- **Formalization**: [`lorentz_L2_nonexistence`](Papers/arxiv_2308_05499/LorentzNull.lean) proves the corrected affine-null
  nonexistence theorem for all $\alpha \neq 0$ (using exact factor $a / (2Q)$ and sign $\sigma_0$),
  and [`lorentz_L2_repaired_aux`](Papers/arxiv_2308_05499/LorentzNullTheorem.lean) /
  [`lorentz_L2_repaired`](Papers/arxiv_2308_05499/LorentzNullTheorem.lean) establish the full amended Theorem 4.3
  without assuming $w'' = 0$ or unit speed of $\gamma$, under the sharp hypotheses
  $\alpha_3 \neq 0, 2\alpha_3 + 1 \neq 0$ (respectively $\alpha \neq 0, 4\alpha + 1 \neq 0$ in
  Eq. (2)).

## Source & Attribution

- **Title**: *Singular Minimal Ruled Surfaces* (note: `SOURCE_LICENSE.txt` records the metadata
  spelling *Singular Miminal Ruled Surfaces*)
- **Author(s)**: Muhittin Evren Aydin, Ayla Erdur Kara
- **Copyright**: Copyright © 2023 Muhittin Evren Aydin, Ayla Erdur Kara (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05499 (`arXiv:2308.05499v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms used**: Verified exclusively under **standard Lean axioms** (`propext`,
  `Classical.choice`, `Quot.sound`). The cited cylindrical theorem of López (2018, Theorem 1) is
  proved directly from first principles (`lopez_cylindrical_singularMinimal`), with zero external
  axioms or megatheorems.
- **Canonical carriers**: Uses `EuclideanSpace ℝ (Fin 3)` (`InnerProductGeometry`,
  `ParametricSurface`) for Euclidean geometry in $\mathbb{R}^3$ and `Fin 3 → ℝ` with
  `PseudoEuclidean` signed metric $dx^2 + dy^2 - dz^2$ for Lorentz–Minkowski space $\mathbb{L}^3$.
- **Repaired source statements**: Several preprint theorems in `arXiv:2308.05499v1` omit necessary
  hypotheses ($\alpha \neq 0$, non-conicality $P \neq 0$, and the resonant value $\alpha \neq -1/4$
  in Eq. (2)) or rely on a factor-of-$2$ normalization shift and an
  over-constrained striction reparametrization (Proposition 4.1). Rather than weakening
  specifications, we formalize exact adjusted formulations together with compiling counterexamples to every
  omitted hypothesis and calculation discrepancy; see `## Formalization Notes`.

## Module Map

| Module | Source Section | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_05499/`](Papers/arxiv_2308_05499/) | Umbrella | Exports all 11 modules below |
| [`EuclideanPrelim.lean`](Papers/arxiv_2308_05499/EuclideanPrelim.lean) | Sec. 1 & Sec. 2 (Euclidean) | `euclideanHalfSpace`, `potentialAlphaEnergy`, `IsSingularMinimalOn`, `IsPlanarAlphaCatenary`, `IsAlphaCatenaryInPlane`, `ruledSurface`, `IsAlphaCatenaryCylinderOn`, `isSingularMinimalOn_catenaryCylinder` |
| [`LorentzPrelim.lean`](Papers/arxiv_2308_05499/LorentzPrelim.lean) | Sec. 2 ($\mathbb{L}^3$ vectors/subspaces) | `lorentzInner`, `lorentzNorm`, `lorentzHalfSpace`, `IsSpacelikeVec3`, `IsTimelikeVec3`, `IsLightlikeVec3`, `timelikeCone`, `hyperbolicAngle`, `lorentzOrthogonal`, subspace duality |
| [`LorentzSurfaces.lean`](Papers/arxiv_2308_05499/LorentzSurfaces.lean) | Sec. 2 ($\times_L$, $I, II$, $H$, Eq. (3)) | `det3`, `lorentzCross`, `lorentzE`/`F`/`G`, `lorentzMeanCurvature`, `IsAlphaSingularMaximalOn`, `SatisfiesLorentzAuxEqOn`, `isAlphaSingularMaximalOn_iff_satisfiesLorentzAuxEqOn`, `isSingularMinimalOn_iff_euclideanAuxEqOn`, `not_isAlphaSingularMaximalOn_one_lorentzCatenaryCylinder` |
| [`EuclideanRuled.lean`](Papers/arxiv_2308_05499/EuclideanRuled.lean) | Sec. 3 (López & moving frame) | `lopez_cylindrical_singularMinimal`, `euclideanP`, `euclideanQ`, `euclidean_noncylindrical_impossible` |
| [`EuclideanClassification.lean`](Papers/arxiv_2308_05499/EuclideanClassification.lean) | Sec. 3 (Theorem 3.1) | `ruledSurface_eq_paperLib`, `isSingularMinimalOn_ruled_reparam_shift`, `theorem_E`, `theorem_E_repaired`, `helicoid_singularMinimal_zero`, `circularCone_singularMinimal_pos` |
| [`LorentzNonNull.lean`](Papers/arxiv_2308_05499/LorentzNonNull.lean) | Sec. 4 (Proposition 4.1 & frame) | `prop_4_1_counterexample`, `lorentz_striction_reparam`, `lorentzP`, `lorentzQ`, `lorentz_nonNull_frame_derivs`, `lorentz_nonNull_poly_eq` |
| [`LorentzNonNullTheorem.lean`](Papers/arxiv_2308_05499/LorentzNonNullTheorem.lean) | Sec. 4 (Theorem 4.2) | `lorentz_L1_of_orth_and_striction`, `lorentz_L1_noncylindrical_impossible`, `satisfiesLorentzAuxEqOn_ruled_reparam_shift`, `lorentz_L1_repaired`, `lorentz_L1_isAlphaSingularMaximal` |
| [`LorentzNonNullExamples.lean`](Papers/arxiv_2308_05499/LorentzNonNullExamples.lean) | Sec. 4 (Theorem 4.2 sharpness) | `helicoid_alphaMaximal_zero`, `circularCone_alphaMaximal_pos`, `nonNull_delta_neg_neg_quarter` |
| [`LorentzNull.lean`](Papers/arxiv_2308_05499/LorentzNull.lean) | Sec. 4 (affine null director) | `eq_affine_null_line_of_isLightlikeVec3`, `nullDirectorQ`, `nullDirectorQ_ne_zero`, `lorentz_L2_nonexistence` |
| [`LorentzNullTheorem.lean`](Papers/arxiv_2308_05499/LorentzNullTheorem.lean) | Sec. 4 (Theorem 4.3 repaired) | `satisfiesLorentzAuxEqOn_spacelike_reparam_shift`, `lorentz_L2_affine_general_speed`, `lorentz_L2_repaired_aux`, `lorentz_L2_repaired` |
| [`LorentzNullExamples.lean`](Papers/arxiv_2308_05499/LorentzNullExamples.lean) | Sec. 4 (Theorem 4.3 sharpness) | `minimal_unitSpeed_bScroll_zero`, `polynomial_bScroll_neg_quarter`, `unitSpeed_bScroll_neg_quarter` |

## Verification

Verified under Lean `v4.36.0` (`module` system) on the repository commit recorded at
submission:

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2308_05499`
- `lake exe axioms --module Papers.arxiv_2308_05499`
