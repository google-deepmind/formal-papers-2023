# Hyperbolic Spinor Representations of Non-Null Framed Curves (`arXiv:2311.17418v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below pertain to the compiled LaTeX source `sn-article.tex` (up to `\end{document}` at
line 1370) of Zehra İşbilir, Bahar Doğan Yazıcı, and Mehmet Güner, *Hyperbolic Spinor
Representations of Non-Null Framed Curves*, `arXiv:2311.17418v1` (2023-11-29). Note that
`sn-article.tex` shares a single counter `(1)–(19)` across `Proposition` and `Theorem`
(Propositions 1–2 in §3.1–3.2, Theorems 3–13 in §4.1, and Theorems 14–19 in §4.2) and a single
continuous equation counter `(1)–(49)`. For each discrepancy, the Lean 4 formalization includes both
a formal counterexample on genuine carriers satisfying all standing assumptions of the paper and the
sharp amended statement.

---

### 1. Section 2 & §2.1, Eqs. (2)–(3), (8)–(9): Hyperbolic Pauli Matrices vs. Minkowski Signature `(-, +, +)`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Section 2, line 186 and
  Subsection 2.1, Eqs. (2)–(3) (lines 231–265) and Eqs. (8)–(9) (lines 296–299).
- **Note**: Line 186 defines Minkowski 3-space $\mathbb{R}_1^3$ with signature $(-, +, +)$:
  $\langle \omega, \varsigma \rangle = -\omega_1 \varsigma_1 + \omega_2 \varsigma_2 + \omega_3 \varsigma_3$
  and cross product $\omega \times \varsigma = (-\mathbf{e}_1, \mathbf{e}_2, \mathbf{e}_3) \wedge \omega \wedge \varsigma$.
  However, Eq. (3) (lines 254–265, imported from works using signature $(+, -, +)$) sets
  $\sigma_1 = \mathrm{diag}(1, -1)$, $\sigma_2 = \mathrm{diag}(j, j)$, and
  $\sigma_3 = \bigl(\begin{smallmatrix} 0 & -1 \\ -1 & 0 \end{smallmatrix}\bigr)$, giving
  $\vartheta = \eta^t \sigma \eta = (\eta_1^2 - \eta_2^2,\, j(\eta_1^2 + \eta_2^2),\, -2\eta_1\eta_2)$.
  This vector satisfies $\vartheta_1^2 - \vartheta_2^2 + \vartheta_3^2 = 0$ (isotropic for
  $(+, -, +)$) rather than $-\vartheta_1^2 + \vartheta_2^2 + \vartheta_3^2 = 0$. Consequently, for
  a unit spinor $\overline{\eta}^t \eta = 1$, the induced real vectors $a, b, c$ from Eqs. (2) and
  (8)–(9) satisfy $\langle b, b \rangle = 2 b_3^2 + 1 \ge 1$ in $\mathbb{R}_1^3$ (so $b \notin \mathbb{H}_0^2$)
  and fail to form an orthogonal triad in $\mathbb{R}_1^3$.
- **Lean counterexample**: `Papers.arxiv_2311_17418.printedPauli_minkowski3_counterexample` and
  `Papers.arxiv_2311_17418.printedSpinorVecB_not_mem_hyperbolic2` in
  `Papers/arxiv-2311.17418/HyperbolicSpinor.lean` (evaluating the unit spinor
  $\eta_0 = (1,\, 1 + j)^t$ with $\overline{\eta}_0^t \eta_0 = 1$, where
  $\langle a, a \rangle = 7$, $\langle b, b \rangle = 9$, $\langle a, b \rangle = 8$, and
  $a \times b \ne c$).
- **Formalization**: Permuting and orienting the Pauli triple as
  `minkowski3Pauli := ![printedPauli 1, printedPauli 0, -printedPauli 2]` places the timelike
  component in coordinate `0` and produces genuine $\mathbb{R}_1^3$ pseudo-orthonormal triads
  $(a, b) \in \Delta_1$ with $a \times b = c$ (`spinorVec_mem_delta1_of_normSq_eq_one`,
  `spinor_eq_or_eq_neg_iff_same_triad`, `exists_unit_spinor_of_mem_delta1`), while the algebraic
  identities for `printedPauli` are also formalized (`printedSpinorVec_pseudoOrthonormal`,
  `spinorBilin_printedPauli_self`, `neg_spinorBilin_printedPauli_spinorMate_self`).

---

### 2. Subsection 2.2, Eq. (11): Causal Sign `-δ(s)` in the First Curvature `l₁(s)`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 2.2, Eq. (10) (lines
  317–332) and Eq. (11) (lines 333–341).
- **Note**: Definition 1 allows $(\nu_1, \nu_2) \in \Delta_1$ to lie in either
  $\mathbb{S}_1^2 \times \mathbb{H}_0^2$ ($\delta(s) = \langle \nu_1(s), \nu_1(s) \rangle = +1$,
  $\langle \nu_2(s), \nu_2(s) \rangle = -1$) or $\mathbb{H}_0^2 \times \mathbb{S}_1^2$
  ($\delta(s) = -1$, $\langle \nu_2(s), \nu_2(s) \rangle = +1$). From the Frenet-type equation
  $\nu_1'(s) = l_2(s)\mu(s) + l_1(s)\nu_2(s)$ in Eq. (10), taking the Lorentzian inner product with
  $\nu_2(s)$ yields $\langle \nu_1'(s), \nu_2(s) \rangle = l_1(s)\langle \nu_2(s), \nu_2(s) \rangle = -\delta(s) l_1(s)$,
  so $l_1(s) = -\delta(s)\langle \nu_1'(s), \nu_2(s) \rangle$. Equation (11) (line 336) writes
  $l_1(s) = \langle \nu_1'(s), \nu_2(s) \rangle$, which holds when $\delta(s) = -1$
  (`l₁_eq_of_spacelikeDelta_eq_neg_one`) but has the opposite sign when $\delta(s) = +1$.
- **Lean counterexample**: `Papers.arxiv_2311_17418.spacelike_printed_l1_sign_counterexample` in
  `Papers/arxiv-2311.17418/FramedCurves.lean` (a smooth unit-speed spacelike framed line with
  $\delta(s) = +1$, $l_1(s) = 1$, and $\langle \nu_1'(0), \nu_2(0) \rangle = -1 \ne 1$).
- **Formalization**: `Papers.arxiv_2311_17418.l₁_eq_neg_spacelikeDelta_mul_inner` and
  `Papers.arxiv_2311_17418.hasSpacelikeFrenetOn_of_isSpacelikeFramedCurveOn` in
  `Papers/arxiv-2311.17418/FramedCurves.lean`.

---

### 3. Subsection 3.1, Proposition 1: Sign and Magnitude in Regular Spacelike Curvature `κ(s)`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 3.1, Proposition 1
  (lines 488–515, especially lines 491, 504, and 509).
- **Note**: For a regular spacelike framed curve $(\gamma, \breve{\nu}_1, \breve{\nu}_2)$ in
  Frenet-Serret adapted form, $\mu(s) \times \breve{\nu}_1(s) = -\delta(s)\breve{\nu}_2(s)$, so
  $\gamma'(s) \times \gamma''(s) = \alpha(s)^2 p(s) \breve{\nu}_2(s)$ (canceling $(-\delta(s))^2 = 1$,
  whereas line 504 retains $-\delta(s)$). Taking Minkowski norms in
  $\kappa(s) = \lVert \gamma'(s) \times \gamma''(s) \rVert / \lVert \gamma'(s) \rVert^3$ gives the
  nonnegative quantity $\kappa(s) = |p(s)| / |\alpha(s)|$, whereas line 491 prints
  $\kappa(s) = \delta(s) p(s) / \alpha(s)$ (and line 509 prints $\delta(s) p(s) / |\alpha(s)|$),
  which becomes negative whenever $\delta(s) = -1$ and $p(s), \alpha(s) > 0$, or when
  $\delta(s) = +1$, $p(s) > 0$, and $\alpha(s) < 0$.
- **Lean counterexample**: `Papers.arxiv_2311_17418.prop1_printed_kappa_counterexample` in
  `Papers/arxiv-2311.17418/AdaptedFrames.lean` (exhibiting smooth regular spacelike framed curves
  with $p = \lVert \mu' \rVert = 1 > 0$ in both the $\delta = -1, \alpha = 1 > 0$ and
  $\delta = +1, \alpha = -1 < 0$ regimes where $\kappa(0) = 1 \ne -1$).
- **Formalization**: `Papers.arxiv_2311_17418.lorentzCurvature_spacelike_adapted`
  ($\kappa(s) = |p(s)| / |\alpha(s)|$), together with specializations
  `lorentzCurvature_spacelike_adapted_of_nonneg` and `lorentzCurvature_spacelike_adapted_of_pos`,
  and `lorentzTorsion_spacelike_adapted` ($\tau(s) = q(s) / \alpha(s)$) in
  `Papers/arxiv-2311.17418/AdaptedFrames.lean`.

---

### 4. Subsection 3.2, Proposition 2: Orientation Sign in Regular Timelike Torsion `τ(s)` and Magnitude in `κ(s)`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 3.2, Proposition 2
  (lines 605–632, especially lines 608, 621–622, 626, and 630).
- **Note**: For a timelike framed curve $(\gamma, \breve{\nu}_1, \breve{\nu}_2)$ with
  $(\breve{\nu}_1, \breve{\nu}_2) \in \Delta_2 \subset \mathbb{S}_1^2 \times \mathbb{S}_1^2$ and
  $\mu = \breve{\nu}_1 \times \breve{\nu}_2 \in \mathbb{H}_0^2$, the Lorentzian cross product in
  signature $(-, +, +)$ satisfies $\mu \times \breve{\nu}_1 = -\breve{\nu}_2$ and
  $\det(\mu, \breve{\nu}_1, \breve{\nu}_2) = \langle \mu \times \breve{\nu}_1, \breve{\nu}_2 \rangle = -1$.
  Consequently, $\gamma'(s) \times \gamma''(s) = -\alpha(s)^2 p(s) \breve{\nu}_2(s)$ and
  $\det(\gamma'(s), \gamma''(s), \gamma'''(s)) = -\alpha(s)^3 p(s)^2 q(s)$ (lines 621–622 omit the
  minus signs), so $\tau(s) = -q(s) / \alpha(s)$ rather than $q(s) / \alpha(s)$, and
  $\kappa(s) = |p(s)| / |\alpha(s)|$ rather than $p(s) / \alpha(s)$.
- **Lean counterexample**: `Papers.arxiv_2311_17418.prop2_printed_torsion_counterexample` in
  `Papers/arxiv-2311.17418/AdaptedFrames.lean` (a smooth unit-speed timelike helix with
  $\alpha(s) = 1 > 0$, $p(s) = 5/3 > 0$, and $q(s) = 4/3$, for which $\tau(0) = -4/3 \ne 4/3$).
- **Formalization**: `Papers.arxiv_2311_17418.lorentzCurvature_timelike_adapted`
  ($\kappa(s) = |p(s)| / |\alpha(s)|$) and
  `Papers.arxiv_2311_17418.lorentzTorsion_timelike_adapted` ($\tau(s) = -(q(s) / \alpha(s))$) in
  `Papers/arxiv-2311.17418/AdaptedFrames.lean`.

---

### 5. Subsection 4.1, Corollaries 4, 5 & 6: Additional Vanishing Conditions for Pure `φ̂`/`Υ̂` Hyperbolic Angles Under `Θ' = 0`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 4.1, Corollary 4
  (lines 934–935), Corollary 5 (lines 953–955), and Corollary 6 (lines 1004–1005).
- **Discrepancies**:
  1. **Corollaries 4 & 5 (Bishop-adapted setting $\Theta' = l_1$)**: Under $\Theta'(s) = 0$,
     Theorem 8 (Eq. (44)) and Theorem 9 give
     $\frac{d\phi}{ds} = -\frac{1}{2}(\breve{l}_2 + j\breve{l}_3)e^{j\Theta}\widehat{\phi} = \mp\frac{1}{2}e^{j\Theta/2}(\breve{l}_2 + j\breve{l}_3)\widehat{\Upsilon}$.
     Whenever $\breve{l}_3(s) \ne 0$, the non-real split-complex factor $\breve{l}_2(s) + j\breve{l}_3(s)$
     contributes an additional hyperbolic phase or changes causal character, so $\frac{d\phi}{ds}$ is
     not a real scalar multiple of $e^{j\Theta}\widehat{\phi}$ (Corollary 4) or
     $e^{j\Theta/2}\widehat{\Upsilon}$ (Corollary 5); pure hyperbolic angle $\Theta$ (resp. $\Theta/2$)
     requires $\breve{l}_3(s) = 0$.
  2. **Corollary 6 (Frenet-Serret adapted setting $l_2 = p\cosh\Theta, l_3 = p\sinh\Theta, q = -\Theta' + l_1$)**:
     By Theorem 10, $\frac{d\phi}{ds} = \frac{1}{2}[j(q + \Theta')\phi - p e^{j\Theta}\widehat{\phi}]$.
     While the $\widehat{\phi}$-component pairing $\overline{\widehat{\phi}}^t \frac{d\phi}{ds} = -\frac{p}{2}e^{j\Theta}$
     has hyperbolic angle $\Theta$ unconditionally (`spacelike_spinor_deriv_frenet_adapted_mate_inner`),
     under $\Theta'(s) = 0$ alone the $\phi$-component $\frac{1}{2} j q(s)\phi(s)$ remains nonzero
     whenever $q(s) \ne 0$, so $\frac{d\phi}{ds}$ is not proportional to $\widehat{\phi}$ unless
     $q(s) + \Theta'(s) = 0$ (which reduces to $q(s) = 0$ when $\Theta'(s) = 0$).
- **Lean counterexamples**:
  - `Papers.arxiv_2311_17418.spacelike_bishop_cor4_cor5_angle_counterexample` in
    `Papers/arxiv-2311.17418/SpacelikeSpinor.lean` (a smooth regular spacelike framed hyperbola with
    $l_1 = 0, l_2 = 0, l_3 = 1, \Theta = 0$, so $\Theta'(0) = 0$ and $\breve{l}_3(0) = 1 \ne 0$, where
    $\phi'(0) = -\frac{1}{2} j \widehat{\phi}(0)$ is neither a real multiple of $e^{j\Theta(0)}\widehat{\phi}(0)$
    nor a real multiple of $e^{j\Theta(0)/2}\widehat{\Upsilon}(0)$).
  - `Papers.arxiv_2311_17418.spacelike_frenet_cor6_angle_counterexample` in
    `Papers/arxiv-2311.17418/SpacelikeSpinor.lean` (a smooth regular polynomial spacelike framed
    curve with $p = 1 > 0, q = 1 \ne 0, \Theta = 0$, so $\Theta'(0) = 0$, where $\phi'(0)$ is not
    even a hyperbolic-scalar multiple of $\widehat{\phi}(0)$).
- **Adjusted formulations**:
  - `Papers.arxiv_2311_17418.spacelike_spinor_deriv_bishop_adapted_of_deriv_eq_zero_of_bishopL3_eq_zero`
    and `Papers.arxiv_2311_17418.spacelike_spinor_deriv_bishop_in_adapted_of_deriv_eq_zero_of_bishopL3_eq_zero`
    (alongside the general $\Theta' = 0$ specializations `spacelike_spinor_deriv_bishop_adapted_of_deriv_eq_zero`
    and `spacelike_spinor_deriv_bishop_in_adapted_of_deriv_eq_zero`) in
    `Papers/arxiv-2311.17418/SpacelikeSpinor.lean`.
  - `Papers.arxiv_2311_17418.spacelike_spinor_deriv_frenet_adapted_of_add_deriv_eq_zero` and
    `Papers.arxiv_2311_17418.spacelike_spinor_deriv_frenet_adapted_of_deriv_eq_zero` (alongside
    `spacelike_spinor_deriv_frenet_adapted_mate_inner` and
    `spacelike_spinor_deriv_frenet_adapted_mate_proj`) in
    `Papers/arxiv-2311.17418/SpacelikeSpinor.lean`.

---

### 6. Subsection 4.1, Theorem 10, Eq. (45): Sign of the `p e^{j Θ} φ̂` Term

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 4.1, Theorem 10, Eq. (45)
  (lines 958–972; cf. Theorem 13, line 1025).
- **Note**: Equation (45) (line 961) states
  $\frac{d\phi}{ds} = \frac{1}{2}[j(q + \Theta')\phi + p e^{j\Theta}\widehat{\phi}]$ with a `+` sign
  before $p e^{j\Theta}\widehat{\phi}$, whereas the last line of its own proof (line 970) and
  Theorem 13 (line 1025) derive the `-` sign
  $\frac{d\phi}{ds} = \frac{1}{2}[j(q + \Theta')\phi - p e^{j\Theta}\widehat{\phi}]$.
- **Lean counterexample**: `Papers.arxiv_2311_17418.spacelike_frenet_adapted_printed_sign_counterexample`
  in `Papers/arxiv-2311.17418/SpacelikeSpinor.lean` (a regular unit-speed spacelike framed circle with
  $p = \lVert \mu' \rVert = 1 > 0$, $q = 0$, $\Theta = 0$).
- **Formalization**: `Papers.arxiv_2311_17418.spacelike_spinor_deriv_frenet_adapted` in
  `Papers/arxiv-2311.17418/SpacelikeSpinor.lean`. (Note: in Corollary 1's proof at line 826, `i` is
  printed once for `j` in $\widehat{\phi}^t \sigma_2 \phi$, which does not affect Corollary 1's
  statement at line 731.)

---

### 7. Subsection 4.2, Definitions 5–6, Theorems 14–19, Corollary 7 & Adapted Items 1–2 (Eqs. (46)–(47)): Causal Slot Assignment `μ + j ν₁` vs. `ν₁ + j μ`

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Subsection 4.2, lines 1041–1137.
- **Note**:
  1. For any unit hyperbolic spinor $\psi$ ($\overline{\psi}^t \psi = 1$), the real part of
     $\psi^t \sigma \psi$ is spacelike ($\in \mathbb{S}_1^2$) while the $j$-part is timelike
     ($\in \mathbb{H}_0^2$). Definition 5 (lines 1044–1046) and Definition 6 (lines 1061–1063)
     write $\mu + j \nu_1 = \psi^t \sigma \psi$ and $\nu_2 = -\widehat{\psi}^t \sigma \psi$ for a
     timelike framed curve $(\gamma, \nu_1, \nu_2) : I \to \mathbb{R}_1^3 \times \Delta_2$, where
     $\mu = \nu_1 \times \nu_2 \in \mathbb{H}_0^2$ is timelike and $\nu_1 \in \mathbb{S}_1^2$ is
     spacelike. Under `minkowski3Pauli`, no unit spinor can satisfy $\mu + j \nu_1 = \psi^t \sigma \psi$
     with $(\nu_1, \nu_2) \in \Delta_2$; even under `printedPauli`, no unit spinor satisfies
     $(\nu_1, \nu_2) \in \Delta_2$ together with $\mu = \nu_1 \times \nu_2$.
  2. In Theorem 14 (lines 1052–1055, which also writes $\Delta_1$ for $\Delta_2$), differentiating
     the formal ansatz $\mu + j \nu_1 = \psi^t \sigma \psi$, $\nu_2 = -\widehat{\psi}^t \sigma \psi$
     along the printed ODE $\frac{d\psi}{ds} = \frac{1}{2}[j l_2 \psi - (l_3 + j l_1)\widehat{\psi}]$
     produces $\nu_2' = -l_3 \mu + l_1 \nu_1$, which has the opposite sign of Eq. (12)'s
     $\nu_2' = l_3 \mu - l_1 \nu_1$.
  3. Adapted Items 1–2 (Eqs. (46)–(47)), Theorem 15, Corollary 7, and Theorems 16–19 inherit this
     $\mu \leftrightarrow \nu_1$ and $l_1 \leftrightarrow l_3$ slot assignment (and Definition 6
     line 1059 writes $\Upsilon$ in prose for $\eta$, while Theorem 16 line 1111 writes lowercase
     $\theta$ once for $\Theta$).
- **Lean counterexamples**:
  - `Papers.arxiv_2311_17418.printed_timelike_spinor_def_inconsistent` and
    `Papers.arxiv_2311_17418.not_exists_printed_def5_minkowski3Pauli` in
    `Papers/arxiv-2311.17418/TimelikeSpinor.lean` (proving vacuity of $\mu + j \nu_1 = \psi^t \sigma \psi$
    for $(\nu_1, \nu_2) \in \Delta_2$).
  - `Papers.arxiv_2311_17418.printed_timelike_spinor_ode_third_leg_mismatch` in
    `Papers/arxiv-2311.17418/TimelikeSpinor.lean` (proving the third-leg sign reversal
    $\nu_2' = -l_3 \mu + l_1 \nu_1 \ne l_3 \mu - l_1 \nu_1$).
- **Formalization**: Assigning the spacelike normal $\nu_1 \in \mathbb{S}_1^2$ to the real slot and
  the timelike tangent $\mu \in \mathbb{H}_0^2$ to the $j$-slot via
  $\nu_1 + j \mu = \psi^t \sigma \psi$ and $\nu_2 = -\widehat{\psi}^t \sigma \psi$
  (`RepresentsTimelikeFrameAt` / `RepresentsTimelikeFrameOn`) gives a non-vacuous two-to-one spinor
  representation of every future-timelike triad on $\Delta_2$
  (`exists_unit_spinor_representing_timelike_triad`, `timelike_spinor_nonvacuous_witness`), the
  exact single spinor differential equation
  $\frac{d\psi}{ds} = \frac{1}{2}[j l_2 \psi - (l_1 + j l_3)\widehat{\psi}]$ and its converse
  (`timelike_spinor_deriv_eq`, `hasTimelikeFrenetOn_of_timelike_spinor_deriv`), the elliptic
  half-angle adapted lift $\psi = \pm(\cos(\Theta/2)\eta - \sin(\Theta/2)\widehat{\eta})$
  (`timelike_adapted_spinor_relation`), and the repaired adapted curvature equations
  (`timelike_bishop_spinor_deriv_eq`, `timelike_adapted_frenet_spinor_deriv_eq`,
  `timelike_spinor_deriv_bishop_curvatures`, `timelike_spinor_deriv_frenet_curvatures`,
  `timelike_bishop_spinor_deriv_general_curvatures`,
  `timelike_adapted_frenet_spinor_deriv_general_curvatures`), alongside the algebraic substitution
  identities for `printedTimelikeSpinorRHS`.

---

### 8. Section 5, Examples 1 & 2, Eqs. (48)–(49): Coordinate Expressions for Curvatures, Spinor Radicands, and Singular Point

- **Source location (`arXiv:2311.17418v1`)**: `sn-article.tex`, Section 5, Example 1, Eq. (48)
  (lines 1142–1183) and Example 2, Eq. (49) (lines 1185–1220).
- **Discrepancies**:
  1. **Example 1 curvature $l_1(s)$ and spinor radicands (lines 1165, 1172–1173, 1179)**: For the
     smooth spacelike curve $\gamma(s) = (s^3/3,\, s^4/4 + s^3/3,\, s^5/5 + s^3/3)$ (Eq. (48),
     singular at $s = 0$) with frame $(\nu_1, \nu_2)$ having $\delta(s) = +1$, direct
     differentiation gives
     $l_1(s) = -\delta(s)\langle \nu_1'(s), \nu_2(s) \rangle = -\frac{s^2 + 2s - 1}{(s^4 + 3s^2 + 2s + 2)\sqrt{s^4 + 3s^2 + 2s + 1}}$,
     so $l_1(0) = 1/2$, whereas line 1165 prints a rational-radical expression with factor $s$ in
     the numerator that vanishes at $s = 0$. In lines 1172–1173, the $j$-coefficients under the
     square roots for $\phi_1, \phi_2$ write $\sqrt{s^4 + 3s^2 + 2s + 2}$ in place of
     $\sqrt{s^4 + 3s^2 + 2s + 1}$, giving split-complex radicands of negative norm at $s = 1$ with
     no square root in $\mathbb{H}$.
  2. **Example 2 singular point, frame orientation, and spinor radicand (lines 1190, 1193–1194,
     1213–1214, 1218)**: For Eq. (49),
     $\gamma(s) = (2(s - 3)\sinh s - 2\cosh s,\, -2(s - 3)\cosh s + 2\sinh s,\, s^2/2 - 3s)$,
     line 1209 records $\alpha(s) = \sqrt{3}(s - 3)$, so the unique singular point where
     $\gamma'(s) = 0$ is $s = 3$ rather than line 1190's $s = 0$ (at $s = 0$,
     $\gamma'(0) = (-6, 0, -3) \ne 0$). Moreover, the printed legs satisfy
     $\nu_1(s) \times \nu_{2,\mathrm{printed}}(s) = -\mu_{\mathrm{printed}}(s)$, and line 1214
     writes $\eta_2 = \pm \frac{1}{\sqrt{2}}\sqrt{(-1 - 2/\sqrt{3})e^{js}}$, whose radicand has
     strictly negative real part for all $s \in \mathbb{R}$ and admits no square root in
     $\mathbb{H}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2311_17418.example1_printed_l1_counterexample` and
    `Papers.arxiv_2311_17418.example1_printed_spinor_radicand_discrepancy` in
    `Papers/arxiv-2311.17418/Examples.lean`.
  - `Papers.arxiv_2311_17418.example2_printed_singular_erratum`,
    `Papers.arxiv_2311_17418.example2_printed_cross_eq_neg_mu`,
    `Papers.arxiv_2311_17418.example2_printed_radicand_no_hyp_sqrt`, and
    `Papers.arxiv_2311_17418.example2_printed_ode_mismatch` in
    `Papers/arxiv-2311.17418/Examples.lean`.
- **Adjusted formulations**:
  - Example 1: `example1L1`, `example1Spinor`, `example1_isSpacelikeFramedCurveOn`,
    `example1_singular_iff`, `example1_hasSpacelikeFrenetOn`, `example1_representsSpacelikeFrameOn`,
    and `example1_spinor_ode` in `Papers/arxiv-2311.17418/Examples.lean`.
  - Example 2: `example2Nu2 := -example2PrintedNu2`, `example2Spinor` (with positive radicand
    coefficient $(1 + 2/\sqrt{3})/2$), `example2_isTimelikeFramedCurveOn`, `example2_singular_iff`
    ($s = 3$), `example2_hasTimelikeFrenetOn` ($l_1 = -1/\sqrt{3}$, $l_2 = 2/\sqrt{3}$, $l_3 = 0$),
    `example2_representsTimelikeFrameOn`, `example2_spinor_sq`, `example2_spinor_ode`,
    `example2_lorentzCurvature`, and `example2_lorentzTorsion` in
    `Papers/arxiv-2311.17418/Examples.lean`.

## Source & Attribution

- **Title**: *Hyperbolic Spinor Representations of Non-Null Framed Curves*
- **Author(s)**: Zehra İşbilir, Bahar Doğan Yazıcı, Mehmet Güner
- **Copyright**: Copyright © 2023 Zehra İşbilir, Bahar Doğan Yazıcı, Mehmet Güner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.17418 (`arXiv:2311.17418v1`, submitted 2023-11-29); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2311.17418v1`
(*Hyperbolic Spinor Representations of Non-Null Framed Curves*, Sections 2–5) under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms or external
megatheorems.

All paper-specific definitions, lemmas, and theorems live in `namespace Papers.arxiv_2311_17418`
and build directly on canonical algebraic and pseudo-Riemannian carriers:

- **Hyperbolic numbers and spinors**: `HypNum := SplitComplex ℝ` (`j^2 = 1`, `j ≠ ±1`), equipped
  with conjugation `star`, norm-squared `SplitComplex.normSq`, hyperbolic exponential `hypExp`,
  two-component hyperbolic spinors `HypSpinor := Fin 2 → HypNum`, spinor mate `spinorMate`, and
  special hyperbolic unitary group `specialHypUnitary2`.
- **Minkowski 3-space $\mathbb{R}_1^3$**: `Fin 3 → ℝ` equipped with causal signature
  `minkowski3Sign = ![-1, 1, 1]`, Lorentzian bilinear inner product
  `⟨u, v⟩ = -u₀ v₀ + u₁ v₁ + u₂ v₂`, norm `‖u‖ = √|⟨u, u⟩|`, cross product
  `u × v = (-e₀, e₁, e₂) ∧ u ∧ v`, de Sitter 2-space $\mathbb{S}_1^2$, hyperbolic 2-space
  $\mathbb{H}_0^2$, and orthogonal frame bundles $\Delta_1$ and $\Delta_2$.

Where `arXiv:2311.17418v1` exhibits convention or sign discrepancies (such as importing `(+, -, +)`
hyperbolic Pauli matrices into a `(-, +, +)` Minkowski space, or placing the timelike leg in the
spacelike real slot of $\psi^t \sigma \psi$ in Subsection 4.2), the formalization provides:

1. Exact algebraic definitions and component identities matching the printed formulas where
   applicable (`printedPauli`, `printedSpinorVecA`/`B`/`C`, `printedTimelikeSpinorRHS`),
2. Formal counterexamples on genuine carriers demonstrating each geometric discrepancy, and
3. The sharp repaired geometric definitions and theorems on $\mathbb{R}_1^3$ (`minkowski3Pauli`,
   repaired Frenet/curvature signs, and the `ν₁ + j μ = ψ^t σ ψ` timelike spinor correspondence).

All statement discrepancies and formalization notes are cataloged in `## Formalization Notes`.

## Section-to-Module Mapping

| Source Section (`sn-article.tex`) | Lean Module | Mathematical Content |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2311_17418/` | Re-exports all six modules of the formalization |
| §2 & §2.1, Eqs. (1)–(9) | `Papers/arxiv-2311.17418/HyperbolicSpinor.lean` | Minkowski 3-space $\mathbb{R}_1^3$, $\mathbb{S}_1^2$, $\mathbb{H}_0^2$, $\Delta_1$, $\Delta_2$, hyperbolic numbers $\mathbb{H}$, Euler formula, spinor mate, $\mathrm{SU}(2, \mathbb{H})$, `printedPauli` vs. `minkowski3Pauli`, bilinear identities, two-to-one triad correspondence, and spinor reconstruction on $\Delta_1$ |
| §2.2 & §2.3, Defs. 1–2, Eqs. (10)–(13) | `Papers/arxiv-2311.17418/FramedCurves.lean` | Spacelike and timelike framed curves on `Set ℝ`, singular points ($\alpha(s_0) = 0$), Frenet-type equations, curvature extraction formulas, and classical Lorentzian curvature $\kappa$ and torsion $\tau$ |
| §3.1 & §3.2, Props. 1–2, Eqs. (14)–(23) | `Papers/arxiv-2311.17418/AdaptedFrames.lean` | Hyperbolic adapted frames for spacelike framed curves and elliptic adapted frames for timelike framed curves (Bishop-type and Frenet-Serret-type), jet expansions, and sharp formulas relating $(\kappa, \tau)$ to $(p, q, \alpha)$ |
| §4.1, Defs. 3–4, Thms. 3–13, Cors. 1–6, Eqs. (24)–(45) | `Papers/arxiv-2311.17418/SpacelikeSpinor.lean` | Unit hyperbolic spinor representations of spacelike framed curves, single spinor ODE and converse, vector and coordinate component reconstructions, hyperbolic half-angle rotation $\phi = \pm e^{j \Theta / 2} \Upsilon$, and adapted angle/proportionality laws |
| §4.2, Defs. 5–6, Thms. 14–19, Cor. 7, Eqs. (46)–(47) | `Papers/arxiv-2311.17418/TimelikeSpinor.lean` | Unit hyperbolic spinor representations of timelike framed curves ($\nu_1 + j \mu = \psi^t \sigma \psi$, $\nu_2 = -\widehat{\psi}^t \sigma \psi$), single spinor ODE and converse, elliptic half-angle rotation $\psi = \pm (\cos(\Theta/2)\eta - \sin(\Theta/2)\widehat{\eta})$, adapted spinor curvature equations, and analysis of the printed $\mu + j \nu_1$ convention |
| §5, Examples 1–2, Eqs. (48)–(49) | `Papers/arxiv-2311.17418/Examples.lean` | Smooth singular spacelike framed curve (singular at $s = 0$) and smooth singular timelike framed curve (singular at $s = 3$) on $\mathbb{R}$, verified frames, curvatures, global smooth unit spinor lifts, spinor ODEs, and counterexamples to typographical discrepancies in the printed coordinate expressions |
