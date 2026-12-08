# Formalization of `arXiv:2309.06044v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: Y. C. Acar, L. Acevedo, and Ş. Kuru, *"Unusual isospectral factorizations of shape
invariant Hamiltonians with Scarf II potential"*, `arXiv:2309.06044v2` (`quant-ph`, 2023;
*Phys. Scr.* **98** (2023) 125229).
**Source**: `scarf2_arxiv_23v2.tex` (with Figure 5 `table1.pdf`)
**Umbrella module**: `Papers.arxiv_2309_06044` (`Papers/arxiv_2309_06044/`)

## Formalization Notes

### Formalization notes in `arXiv:2309.06044v2`

Source file: `scarf2_arxiv_23v2.tex`
(*"Unusual isospectral factorizations of shape invariant Hamiltonians with Scarf II potential"*,
Y. C. Acar, L. Acevedo, and Ş. Kuru, `arXiv:2309.06044v2`).

Each item below records a discrepancy in `scarf2_arxiv_23v2.tex`
whose literal printed statement is false on the canonical Scarf II carriers, together with its
disproof theorem and sharp amended theorem formalized under standard Lean axioms in
`Papers.arxiv_2309_06044` (all downstream claims are proved using the adjusted formulations).

---

### Note 1 — Missing Minus Sign in $\tilde{A}_{\alpha,\beta}^\pm$ vs. $A_{\alpha,\beta+2}^\mp$

1. **Source location**: `scarf2_arxiv_23v2.tex:101` (Section 2.1, inline equation after
   `\label{apm1}` / before `\label{h12b}`):
   `"we get another set of first order differential operators \tilde{A}_{\alpha,\beta}^{\pm} that coincide with A_{\alpha,\beta+2}^\mp"`.
2. **Mathematical diagnosis & counterexample**: From `\label{apm1}` (`scarf2_arxiv_23v2.tex:96`) and
   `\label{apm2}` (`scarf2_arxiv_23v2.tex:107`),
   $\tilde{A}_{\alpha,\beta}^+ = -\frac{d}{dx} - \frac{\alpha}{\cosh 2x} - (\beta + 1)\tanh(2x) =
   -\bigl(\frac{d}{dx} + \frac{\alpha}{\cosh 2x} + ((\beta+2) - 1)\tanh(2x)\bigr) =
   -A_{\alpha,\beta+2}^-$ and $\tilde{A}_{\alpha,\beta}^- = -A_{\alpha,\beta+2}^+$. Applying
   $\tilde{A}_{\alpha,\beta}^\pm$ and $A_{\alpha,\beta+2}^\mp$ to $x \mapsto x$ at $x = 0$ differs on
   the derivative term ($-1 \neq +1$ for all $\alpha, \beta \in \mathbb{C}$). (The quadratic product
   $\tilde{A}_{\alpha,\beta}^+ \tilde{A}_{\alpha,\beta}^- =
   A_{\alpha,\beta+2}^- A_{\alpha,\beta+2}^+$ in `\label{h12b}` is unaffected because
   $(-1)(-1) = +1$.)
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.realShiftTilde_ne_realShift_add_two`
   (`ShiftOperators.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.realShiftTildePlus_eq_neg`,
   `Papers.arxiv_2309_06044.realShiftTildeMinus_eq_neg`, and
   `Papers.arxiv_2309_06044.scarfHamiltonian_eq_realShift_add_two` (`ShiftOperators.lean`).

---

### Note 2 — Swapped Sign of $\pm i\lambda$ in Jacobi Parameters of $\psi_{\alpha,\beta}^n$

1. **Source location**: `scarf2_arxiv_23v2.tex:151–156` (Section 2.1, Eq. `\label{psin}`):
   $P_n^{(i\lambda - s - 1/2,\; -i\lambda - s - 1/2)}(iy)$ with $y = \sinh 2x$, $\lambda = \alpha/2$,
   and $s = (\beta - 1)/2$.
2. **Mathematical diagnosis & counterexample**: With the paper's potential `\label{hv}`
   (`scarf2_arxiv_23v2.tex:77`, $+2\alpha\beta\sinh(2x)/(\cosh 2x)^2$) and ground state `\label{psi0}`
   (`scarf2_arxiv_23v2.tex:124`, prefactor $e^{-(\alpha/2)\mathrm{gd}(2x)}$), acting $H_{\alpha,\beta}$
   on the printed $n = 1$ expression `scarfEigenfunPrinted α β 1 1` leaves a nonzero residual whenever
   $\alpha \neq 0$ and $\beta \neq 2$ (for example, at $(\alpha, \beta) = (2, 4)$ in
   `scarfEigenfunPrinted_counterexample`). Negating $\lambda$ gives the exact Jacobi parameters
   $(-i\lambda - s - 1/2,\; i\lambda - s - 1/2)$.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.scarfHamiltonian_scarfEigenfunPrinted_ne` and
   `Papers.arxiv_2309_06044.scarfEigenfunPrinted_counterexample` (`LeftHierarchy.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.scarfHamiltonian_scarfEigenfun` (`ShiftActions.lean`)
   and `Papers.arxiv_2309_06044.scarfHamiltonian_scarfEigenfunPrinted_eq_iff`
   (`LeftHierarchy.lean`).

---

### Note 3 — Upper Bound $n_{\max} = \lfloor(\beta - 1)/2\rfloor$ Fails at Odd-Integer $\beta$

1. **Source location**: `scarf2_arxiv_23v2.tex:158` (Section 2.1, Eq. `\label{e1}`) and
   `scarf2_arxiv_23v2.tex:282` (Section 2.2):
   `"n_{max}=[\frac{\beta-1}{2}]\ \ {\rm and} \quad \beta>1,\ \beta-2n_{\rm max}-1>0"`.
2. **Mathematical diagnosis & counterexample**: Square integrability of $\psi_{\alpha,\beta}^n$
   requires strict decay exponent $\beta - 2n - 1 > 0$, i.e. $n < (\beta - 1)/2$. Whenever
   $(\beta - 1)/2 \in \mathbb{Z}_{>0}$ (odd integer $\beta \ge 3$, e.g. $\beta = 3$, $n = 1$),
   $\lfloor(3 - 1)/2\rfloor = 1 = (3 - 1)/2$, and $|\psi_{\alpha,3}^1(x)|$ fails to decay at
   $\pm\infty$, so $\psi_{\alpha,3}^1 \notin L^2(\mathbb{R})$. The sharp integer upper bound valid
   for all real $\beta > 1$ is $n \le \lceil(\beta - 1)/2\rceil - 1$, which agrees with
   $\lfloor(\beta - 1)/2\rfloor$ if and only if $(\beta - 1)/2 \notin \mathbb{Z}$.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.not_memLp_scarfEigenfun_three_one`
   (`LeftHierarchy.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.boundState_index_iff_le_ceil_sub_one`,
   `Papers.arxiv_2309_06044.ceil_sub_one_eq_floor_of_not_int`,
   `Papers.arxiv_2309_06044.ceil_sub_one_eq_floor_iff` (`LeftHierarchy.lean`), and
   `Papers.arxiv_2309_06044.memLp_scarfEigenfun` (`RealSpectrum.lean`).

---

### Note 4 — Off-By-Two Operator Index in Iterated $C^-$ Product Eq. `\label{complex2}`

1. **Source location**: `scarf2_arxiv_23v2.tex:288–291` (Section 2.2, Eq. `\label{complex2}`):
   `"C_{\alpha-(2k+2)i,\beta}^-\dots C_{\alpha,\beta}^-\psi_{\alpha,\beta}^n(x) \propto \psi_{\alpha-2ki,\beta}^n"`.
2. **Mathematical diagnosis & counterexample**: Each factor $C_{\alpha - 2ji, \beta}^-$ shifts
   $\alpha - 2ji \mapsto \alpha - 2(j+1)i$. Ending with leftmost index $\alpha - (2k + 2)i$ applies
   $k + 2$ factors and lands in sector $\alpha - (2k + 4)i$, whose eigenstates are never
   proportional to $\psi_{\alpha - 2ki, \beta}^n$ (verified at $n = 0$ via annihilation by
   $A_{\alpha - 2ki, \beta}^-$). Reaching $\psi_{\alpha - 2ki, \beta}^n$ uses the $k$-fold product
   with leftmost index $\alpha - (2k - 2)i$ (for $k \ge 1$).
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.not_exists_smul_iteratedComplexShiftMinus_add_two`
   (`ComplexHierarchy.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.iteratedComplexShiftMinus_scarfEigenfun`,
   `Papers.arxiv_2309_06044.iteratedComplexShiftMinus_coeff_ne_zero`, and
   `Papers.arxiv_2309_06044.exists_smul_iteratedComplexShiftMinus_scarfEigenfun`
   (`ComplexHierarchy.lean`).

---

### Note 5 — Self-Orthogonality in Eq. `\label{prod5}` at $(\alpha, \beta) = (0, 2n + 2)$

1. **Source location**: `scarf2_arxiv_23v2.tex:339–344` (Section 2.2, Eq. `\label{prod5}`):
   `"\langle C^-_{\alpha,\beta} \psi_{\alpha,\beta}^{n}\,, C^-_{\alpha,\beta} \psi_{\alpha,\beta}^{n} \rangle = (E_{\alpha,\beta}^{n}- \mu_\alpha) \langle \psi_{\alpha,\beta}^{n}\,, \psi_{\alpha,\beta}^{n} \rangle \neq 0"`.
2. **Mathematical diagnosis & counterexample**: For real $\alpha, \beta$ with $0 < \beta - 2n - 1$
   and $N \neq 0$, $\langle \psi_{\alpha,\beta}^n, \psi_{\alpha,\beta}^n \rangle \neq 0$ while
   $E_{\alpha,\beta}^n - \mu_\alpha = (-\alpha + i(\beta - 2n))(\alpha + i(\beta - 2n - 2))$. At
   $(\alpha, \beta) = (0, 2n + 2)$ ($0 < \beta - 2n - 1 = 1$), $E_{0,2n+2}^n = -1 = \mu_0$:
   the lowered state $C_{0,2n+2}^- \psi_{0,2n+2}^n = 2i\,\psi_{-2i,2n+2}^n$ is nonzero in
   $L^2(\mathbb{R})$, yet $C_{0,2n+2}^+ \psi_{-2i,2n+2}^n = 0$ and its complex bilinear
   self-pairing is zero.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.complexShiftPlus_scarfEigenfun_sub_two_I_zero_at_critical`
   (`ComplexHierarchy.lean`),
   `Papers.arxiv_2309_06044.complexBilinearPairing_complexShiftMinus_zero_at_critical`, and
   `Papers.arxiv_2309_06044.complexBilinearPairing_scarfEigenfun_sub_two_I_zero_at_critical`
   (`ComplexBilinearOrthogonality.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.complexBilinearPairing_complexShiftMinus_scarfEigenfun_self`,
   `Papers.arxiv_2309_06044.complexBilinearPairing_complexShiftMinus_self_ne_zero_iff`, and
   `Papers.arxiv_2309_06044.complexBilinearPairing_scarfEigenfun_sub_two_I_self_ne_zero_iff`
   (`ComplexBilinearOrthogonality.lean`).

---

### Note 6 — Overbroad Claim That $C_{\alpha \pm 2ki, \beta}^\pm$ Annihilate No $L^2(\mathbb{R})$ States

1. **Source location**: `scarf2_arxiv_23v2.tex:347` (Section 2.2):
   `"ii) the complex operators C^\pm_{\alpha\pm 2k i,\beta} do not annihilate physical square integrable states."`.
2. **Mathematical diagnosis & counterexample**: From $C_{z,\beta}^- = A_{i\beta, -iz}^-$ and
   $C_{z,\beta}^+ = -A_{-i\beta, iz + 2}^-$, a nonzero smooth kernel element of
   $C_{\alpha_0 + 2mi, \beta}^-$ ($\alpha_0, \beta \in \mathbb{R}, m \in \mathbb{Z}$) belongs to
   $L^2(\mathbb{R})$ iff $m \ge 1$, while a nonzero smooth kernel element of
   $C_{\alpha_0 + 2mi, \beta}^+$ belongs to $L^2(\mathbb{R})$ iff $m \le 0$. Thus spontaneous
   breaking of complex SUSY for $H_{\alpha_0,\beta}$ (`\label{psi0cm}`: $C_{\alpha_0,\beta}^-$
   at $m = 0$ and $C_{\alpha_0+2i,\beta}^+$ at $m = 1$) holds, but at $m = 1$ the operator
   $C_{\alpha_0 + 2i, \beta}^-$ annihilates $\varphi = \psi_{i\beta, 2 - i\alpha_0}^0(1) \in
   L^2(\mathbb{R}) \setminus \{0\}$ (giving an $L^2(\mathbb{R})$ eigenstate of
   $H_{\alpha_0 + 2i, \beta}$ with eigenvalue $(\alpha_0 + i)^2$), and at $m = 0$ the operator
   $C_{\alpha_0,\beta}^+$ annihilates $\psi_{-i\beta, 2 + i\alpha_0}^0(1) \in
   L^2(\mathbb{R}) \setminus \{0\}$.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.complexShiftMinus_add_two_I_kernel_eigenstate`
   and `Papers.arxiv_2309_06044.complexShiftPlus_ofReal_kernel_eigenstate`
   (`ComplexHierarchy.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.broken_complex_susy_ofReal`,
   `Papers.arxiv_2309_06044.exists_memLp_complexShiftMinus_eq_zero_iff`,
   `Papers.arxiv_2309_06044.exists_memLp_complexShiftPlus_eq_zero_iff`,
   `Papers.arxiv_2309_06044.exists_memLp_complexShiftMinus_lattice_eq_zero_iff`, and
   `Papers.arxiv_2309_06044.exists_memLp_complexShiftPlus_lattice_eq_zero_iff`
   (`ComplexHierarchy.lean`).

---

### Note 7 — Sector Shift in Printed $C^+$ Generator and Sign of $[C^-, C^+]$

1. **Source location**: `scarf2_arxiv_23v2.tex:414` (Section 3.2, Eq. `\label{ces}`) and
   `scarf2_arxiv_23v2.tex:419` (Section 3.2, Eq. `\label{su11b}`):
   $C^+ \psi_{\alpha,\beta}^n:= \frac{1}{2} C_{\alpha,\beta+2}^+ \psi_{\alpha,\beta}^n \propto
   \psi_{\alpha+2i,\beta+2}^n$ and $[C^-, C^+] = 2i C^0$.
2. **Mathematical diagnosis & counterexample**:
   - **(7a)** $C^+$ shifts $\alpha \mapsto \alpha + 2i$ at fixed $\beta$; shifting $\beta \mapsto
     \beta + 2$ violates $[A^0, C^+] = 0$ (`[A^0, C^+_{\text{printed}}] \neq 0$) and fails to close
     $[C^-, C^+_{\text{printed}}]$ onto $\pm 2i C^0$. By `\label{complex1}`, raising uses
     $\frac{1}{2} C_{\alpha+2i,\beta}^+$ into sector $(\alpha + 2i, \beta)$.
   - **(7b)** With the repaired $C^+$, on sector $(\alpha, \beta)$,
     $(C^- C^+ - C^+ C^-) f = \frac{1}{4}(\mu_\alpha - \mu_{\alpha+2i}) f =
     \frac{1}{4}((\alpha - i)^2 - (\alpha + i)^2) f = -i\alpha f = -2i C^0 f$ (not $+2i C^0 f$).
     Setting $K_0 = \frac{1}{2}(C^+ + C^-)$, $K_1 = \frac{1}{2}(C^+ - C^-)$, $K_2 = -i C^0$
     realizes $\mathfrak{su}(1,1)$ with noncompact $K_2$ and Casimir
     $C^+ C^- + C^0(C^0 - i) = \frac{1}{4}(H + 1)$.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.lie_realGenZero_complexGenPlusPrinted_ne_zero`,
   `Papers.arxiv_2309_06044.lie_complexGenMinus_complexGenPlusPrinted_ne`, and
   `Papers.arxiv_2309_06044.lie_complexGenMinus_complexGenPlus_ne_printed`
   (`ComplexPotentialAlgebra.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.lie_complexGenMinus_complexGenPlus`,
   `Papers.arxiv_2309_06044.isSl2Triple_complexGen`,
   `Papers.arxiv_2309_06044.complexCasimir_eq_quarter_hamiltonian_add_one`
   (`ComplexPotentialAlgebra.lean`), and `Papers.arxiv_2309_06044.complexPotentialLieEquivSu11`
   (`RealForms.lean`).

---

### Note 8 — Missing $-(\beta + 2m)^2$ Term and Reality / $\mathcal{PT}$-Symmetry Conditions on $V_{\alpha+2ki,\beta+2m}$

1. **Source location**: `scarf2_arxiv_23v2.tex:471–478` (Section 3.3, Eq. `\label{vgim2}` and
   following paragraph):
   - `\label{vgim2}` (`scarf2_arxiv_23v2.tex:472`) prints $+(\beta + 2m)^2$ in the real-part
     numerator instead of $-(\beta + 2m)^2$.
   - `scarf2_arxiv_23v2.tex:476` states `"From here, we see that only if $k=0$, the potentials are real."`
   - `scarf2_arxiv_23v2.tex:476–478` states `"this is not a PT-invariant potential (unless for the case where the coefficient $2\alpha(\beta+2m)$ be zero)."`
2. **Mathematical diagnosis & counterexample**:
   - **(8a)** Expanding $(\alpha + 2ki)^2 - (\beta + 2m)^2 + 1 + 2(\alpha + 2ki)(\beta + 2m)\sinh(2x)$
     gives real numerator $\alpha^2 - 4k^2 - (\beta + 2m)^2 + 1 + 2\alpha(\beta + 2m)\sinh(2x)$
     and imaginary numerator $4k(\alpha + (\beta + 2m)\sinh(2x))$. Whenever $\beta + 2m \neq 0$,
     the printed formula differs by $2(\beta + 2m)^2 / \cosh^2(2x) \neq 0$.
   - **(8b)** At $(\alpha, \beta, m, k) = (0, 0, 0, 1)$, $k \neq 0$ yet $\mathrm{Im}\,V_{2i,0}(x) = 0$
     for all $x \in \mathbb{R}$. Real-valuedness on $\mathbb{R}$ holds if and only if
     $k = 0 \lor (\alpha = 0 \land \beta + 2m = 0)$.
   - **(8c)** Under $\mathcal{PT}$ ($x \mapsto -x$, conjugation),
     $\overline{V_{\alpha+2ki,\beta+2m}(-x)} - V_{\alpha+2ki,\beta+2m}(x) =
     -\frac{4\alpha(\beta+2m)\sinh(2x) + 8k\alpha i}{\cosh^2(2x)}$. At
     $(\alpha, \beta, m, k) = (3, 2, -1, 1)$, $2\alpha(\beta+2m) = 0$ yet
     $\overline{V_{3+2i,0}(-0)} - V_{3+2i,0}(0) = -24i \neq 0$. Sharp $\mathcal{PT}$-symmetry holds
     if and only if $\alpha = 0 \lor (k = 0 \land \beta + 2m = 0)$.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_06044.scarfPotential_lattice_ne_printed`,
   `Papers.arxiv_2309_06044.scarfPotential_lattice_im_zero_counterexample`, and
   `Papers.arxiv_2309_06044.not_isPTSymmetric_of_prod_zero_counterexample`
   (`AdjointsAndLattice.lean`).
4. **Formalization**: `Papers.arxiv_2309_06044.scarfPotential_lattice_eq`,
   `Papers.arxiv_2309_06044.scarfPotential_lattice_re`,
   `Papers.arxiv_2309_06044.scarfPotential_lattice_im`,
   `Papers.arxiv_2309_06044.scarfPotential_lattice_im_eq_zero_iff`, and
   `Papers.arxiv_2309_06044.isPTSymmetric_scarfPotential_lattice_iff` (`AdjointsAndLattice.lean`).

## Source & Attribution

- **Title**: *Unusual isospectral factorizations of shape invariant Hamiltonians with Scarf II potential*
- **Author(s)**: Yiğit Can Acar, Lorena Acevedo, Şengül Kuru
- **Copyright**: Copyright © 2023 Yiğit Can Acar, Lorena Acevedo, Şengül Kuru (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06044 (`arXiv:2309.06044v2`); DOI: https://doi.org/10.1088/1402-4896/ad081c; Phys. Scr. 98 (2023) 125229 (Rank #164)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope Notes

- **Source figures**: Figures 1–4 (`fig1a.pdf`–`fig4c.pdf`) are illustrative plots of real and
  complex potentials and wavefunctions at $\alpha = 3$, $\beta \in \{3.3, 5.3, 6.8, 7.3\}$;
  Figure 5 (`table1.pdf`) is the schematic 2D $(\alpha + 2ki, \beta + 2m)$
  hierarchy lattice whose intertwining actions are formalized in `LatticeIntertwining.lean`.

## Canonical Shared Carriers

- **Differential operators & wavefunctions**: smooth complex-valued functions
  `SmoothFun := ↥smoothFunSubmodule` (`{f : ℝ → ℂ | ContDiff ℝ ∞ f}`) inside
  `Papers.arxiv_2309_06044`, differential endomorphisms `Module.End ℂ SmoothFun`, Lebesgue
  $L^2(\mathbb{R})$ membership `MeasureTheory.MemLp f.val 2 MeasureTheory.volume`, $H^1(\mathbb{R})$
  regularity via `MemLp` of `deriv f.val`, and Bochner integration `∫ x : ℝ, ...` for both the
  Hermitian $L^2(\mathbb{R})$ inner product and the complex bilinear pairing
  `complexBilinearPairing`.
- **Special functions & orthogonal polynomials**: Gudermannian `Real.gudermannian`
  (`PaperLib.Analysis.SpecialFunctions.Gudermannian`), and classical Jacobi polynomials
  `Polynomial.jacobiPoly` with differential shift identities from
  `PaperLib.Analysis.OrthogonalPolynomials.{Jacobi,JacobiShift}`.
- **Potential Lie algebras & Casimir invariants**: bigraded hierarchy space
  `HierarchySpace := ⨁ (_ : ℂ × ℂ), SmoothFun` (`DirectSum`), abstract $\mathfrak{sl}_2$
  triples `IsSl2Triple` (`Mathlib.Algebra.Lie.Sl2`) and `TauCeti.sl2Casimir`
  (`TauCeti.Algebra.Lie.Sl2.Casimir`), and the canonical indefinite unitary matrix Lie algebra
  `su11 : LieSubalgebra ℝ (Matrix (Fin 2) (Fin 2) ℂ)` (`totalPotentialLieEquiv:
  totalPotentialLieAlg ≃ₗ⁅ℝ⁆ su11 × su11`).

## Module Map

| Module | Lines | Scope |
|:--- | ---: |:--- |
| `Papers/arxiv_2309_06044/` | 85 | Public re-export umbrella for all 16 modules |
| `Papers/arxiv_2309_06044/Operators.lean` | 560 | `SmoothFun`, differential endomorphisms, general-scale ($\gamma$) Scarf II operators & factorizations |
| `Papers/arxiv_2309_06044/ShiftOperators.lean` | 575 | Standard ($\gamma = 2$) potential/Hamiltonian, real ($A^\pm$) & complex ($C^\pm$) shifts, Note 1, factorizations & intertwining |
| `Papers/arxiv_2309_06044/AdjointsAndLattice.lean` | 684 | $L^2(\mathbb{R})$ / $H^1(\mathbb{R})$ formal adjoints, complex bilinear transpose, lattice $\mathcal{PT}$-symmetry, Note 8 |
| `Papers/arxiv_2309_06044/GroundStates.lean` | 437 | `Real.gudermannian` bridge, `scarfGroundState`, smooth kernel of $A_{\alpha,\beta}^-$, `scarfEigenfun` & reality |
| `Papers/arxiv_2309_06044/Eigenstates.lean` | 578 | Jacobi derivative/shift identities and universal real shift actions ($A^\pm$) on $\psi_{\alpha,\beta}^n$ |
| `Papers/arxiv_2309_06044/ShiftActions.lean` | 413 | Complex shift actions ($C^\pm$), coefficient nonvanishing, eigenvalue equation, `iteratedRealShiftPlus` |
| `Papers/arxiv_2309_06044/RealSpectrum.lean` | 571 | Sharp $L^2(\mathbb{R}) \cap H^1(\mathbb{R})$ regularity, $L^2(\mathbb{R})$ orthogonality & norm positivity, real bilinear pairing |
| `Papers/arxiv_2309_06044/LeftHierarchy.lean` | 586 | Formalization notes 2 & 3 (`\label{psin}` and `\label{e1}`), left ($\tilde{\beta} < -1$) mirror hierarchy & `iteratedRealShiftMinus` |
| `Papers/arxiv_2309_06044/PotentialAlgebra.lean` | 528 | Sector cross-commutation, `HierarchySpace`, index-free $(A^\pm, A^0)$, real Casimir & `TauCeti.sl2Casimir` bridge |
| `Papers/arxiv_2309_06044/ComplexPotentialAlgebra.lean` | 531 | Index-free $(C^\pm, C^0)$, Note 7 (`\label{ces}` & `\label{su11b}`), complex Casimir & `[C^i, A^j] = 0` |
| `Papers/arxiv_2309_06044/Su11Algebra.lean` | 711 | Canonical matrix `su11`, elliptic/hyperbolic squares, basis (`dim = 3`), 6D linear independence |
| `Papers/arxiv_2309_06044/RealForms.lean` | 690 | Compact ($K_0 = i A^0$) & noncompact ($K_2 = -i C^0$) subalgebras and `totalPotentialLieEquiv` |
| `Papers/arxiv_2309_06044/ComplexHierarchy.lean` | 508 | Smooth/$L^2(\mathbb{R})$ kernels of $C^\pm$, broken SUSY, Formalization notes 4 & 6, iterated $C^\mp$ ladders |
| `Papers/arxiv_2309_06044/ComplexBilinearOrthogonality.lean` | 388 | Hermitian non-orthogonality, complex bilinear orthogonality, Note 5, Section 2 witness |
| `Papers/arxiv_2309_06044/HierarchyRepresentations.lean` | 545 | `[hierarchyHamiltonian, X] = 0`, lowest-bounded ($\nu = \beta/2$) & upper-bounded ($\nu = -\tilde{\beta}/2$) ladders, mirror duality |
| `Papers/arxiv_2309_06044/LatticeIntertwining.lean` | 314 | 1D/2D integer lattice shifts (`latticeShiftOp`) & combined algebra/lattice benchmark witness |

## Intended-Domain Non-Vacuity

- **Joint benchmark witnesses**: `Papers.arxiv_2309_06044.scarf_benchmark_section2`
  (`ComplexBilinearOrthogonality.lean`) and
  `Papers.arxiv_2309_06044.scarf_benchmark_algebra_and_lattice` (`LatticeIntertwining.lean`)
  instantiate the paper's benchmark $(\alpha, \beta) = (3, 6.8) = (3, 34/5)$ (Figs. 2 and 4),
  verifying 3 distinct $L^2(\mathbb{R}) \cap H^1(\mathbb{R})$ bound states $n \in \{0, 1, 2\}$,
  non-$\mathcal{PT}$-symmetric complex lattice Hamiltonians for all $k \neq 0$, complex bilinear
  orthogonality and nonvanishing self-pairings, failure of standard Hermitian $L^2(\mathbb{R})$
  orthogonality at $3 - 2i$, dual lowest/upper-bounded $\mathfrak{su}(1,1)$ ladders with shared
  Casimir eigenvalue $-204/25$, and 6-dimensional $\mathfrak{su}(1,1) \oplus \mathfrak{su}(1,1)$
  symmetry.
- **Formalization notes**: All 8 source discrepancies discovered during formalization are documented with exact
  `scarf2_arxiv_23v2.tex` line citations, compiling disproof theorems, and sharp repaired
  theorems in [Formalization Notes](#formalization-notes).
