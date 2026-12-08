# Rational Extensions of an Oscillator-Shaped Quantum Well Potential in a Position-Dependent Mass Background (`arXiv:2309.11364`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Rational extensions of an oscillator-shaped quantum well potential in a position-dependent mass background*
- **Author(s)**: C. Quesne
- **Copyright**: Copyright © 2023 C. Quesne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11364 (`arXiv:2309.11364v2`); Phys. Scr. 98 (2023) 125264 (`rat-ext-PDM-1-copie.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

This directory formalizes in Lean 4 the mathematical definitions, point canonical transformation (PCT) derivations, Darboux bridges, exceptional orthogonal polynomial identities, spectral equations, boundary conditions, $L^2$ spectral properties, and concrete benchmark examples from C. Quesne's paper (`arXiv:2309.11364`; Phys. Scr. 98 (2023) 125264).

- **Axioms & verification**: Every theorem is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero extra axioms, zero conjectures, and zero external axiomatized theorems.
- **Canonical foundations**: Reuses standard ODE, Darboux–Crum, and classical/multi-indexed Jacobi orthogonal polynomial theories from `Mathlib` and `PaperLib` (`PaperLib.Analysis.ODE.CrumDarboux` and `PaperLib.Analysis.OrthogonalPolynomials.{Jacobi,JacobiShift,JacobiHilbertBasis,MultiIndexed.Jacobi}`). All paper-specific constructions live strictly inside `namespace Papers.arxiv_2309_11364`.
- **Graphical plots & numerical remarks**: Figures 1 and 2 (`Quesne-fig1.eps`, `Quesne-fig2.eps`) illustrate the `ω = a = 1, b = 3` extended potential and first three wavefunctions. Their mathematical content is formalized analytically via the exact explicit rational formula, strict leftward displacement of the global minimum from `x_min = 3/2`, infinite-wall limits as `x → 1⁺` and `x → 3⁻`, eigenvalues `13/4, 71/12, 37/4`, and exact sign and nodal behavior of `ψ₀`, `ψ₁`, and `ψ₂` on `(1, 3)` (`oscX1_benchmark_witness`). For the three `X₂`-Jacobi families (which the paper sketches in Section 3), the formalization establishes denominator positivity, Darboux/PCT operator intertwining, infinite-wall limits, Dirichlet boundary vanishing, and exact $L^2$ integrability and orthonormality (including the Type III ground state `n = -2`), matching the source scope.

## Module Map

Root entry module: `Papers/arxiv_2309_11364/` (`Papers.arxiv_2309_11364`).

| Module | Paper Source | Key Formalized Content |
|:--- |:--- |:--- |
| `PointCanonicalTransform.lean` | Section 2, eqs. (2.1), (2.6), (2.11)–(2.15), lines 183 & 238 | BenDaniel–Duke PDM operator `pdmSchrodingerOp`, effective mass potential `pctMassPotential`, PCT intertwining `pdmSchrodingerOp_pctWave`, eigenvalue transfer, $L^2$ inner-product and orthonormality transfer `pct_orthonormal_transfer`, constant-mass and nonconstant-mass witnesses. |
| `ScarfI.lean` | Section 2, eqs. (2.6)–(2.10), Benchmark (2.20)/(3.7) | Constant-mass Scarf I potential `scarfIPotential`, spectrum `scarfIEnergy`, Gamma normalization `scarfINorm`, ground state and wavefunctions `scarfIWave`, Schrödinger ODE `schrodingerOp_scarfIWave`, boundary vanishing at `±π/2`, $L^2(-π/2, π/2)$ orthonormality and completeness, `(A, B) = (7/2, 3/2)` benchmark. |
| `X1Jacobi.lean` | Section 3, eq. (3.4), line 274 | $X_1$-Jacobi polynomials `x1JacobiPoly` (`\hat{P}_{n+1}^{(α,β)}`), pole `x1JacobiPole`, multi-indexed Jacobi bridge, exact degree `n + 1`, backward Darboux shift, Fuchsian ODE, GKM expansion, reflection symmetry, orthogonality, $L^2$ norm, completeness, and alternative normalization `x1JacobiPolyAlt`. |
| `OscillatorPDM.lean` | Section 2, eqs. (2.2)–(2.5), (2.16)–(2.22), line 238 | Oscillator PDM mass `oscMass` and potential `oscPotential` on `(a, b)`, exact `pctMassPotential` identity, primitive integral `intervalIntegral_sqrt_oscMass`, PCT parameters (`oscPctCoord`, `oscPctABar`, `oscPctCBar`, `oscPctLam`, `oscPctA`, `oscPctB`), parameter equivalence, PDM eigenvalue equation `pdmSchrodingerOp_oscWave`, infinite walls, boundary vanishing, $L^2(a, b)$ orthonormality and completeness, `ω = a = 1, b = 3` witness. |
| `X1ScarfIExtension.lean` | Section 3, eqs. (3.1)–(3.4), (3.7) | $X_1$-Scarf I denominator positivity, rational correction `scarfIX1Rat`, normalization `scarfIX1Norm`, Darboux seed `scarfIX1Seed` and eigenfunction bridge `darbouxTransform_scarfIWave_eq_scarfIX1Wave`, isospectrality, boundary vanishing, $L^2(-π/2, π/2)$ orthonormality and completeness, `(7/2, 3/2)` witness. |
| `X2ScarfIExtension.lean` | Section 3, eqs. (3.11)–(3.14), (3.7) | Types I, II, and III $X_2$-Scarf I rational corrections and potentials, global denominator positivity on `ℝ`, Darboux seed potential identities, eigenfunctions `scarfIX2Wave*` (including Type III ground state `n = -2` and excited states `1 ≤ n`), Schrödinger eigenvalue equations, boundary vanishing, $L^2(-π/2, π/2)$ orthonormality, and `(7/2, 3/2)` witness. |
| `X1OscillatorExtension.lean` | Section 3, eqs. (3.5)–(3.10), line 290, Figs. 1–2 | $X_1$-oscillator PDM potential `oscX1Potential`, leftward shift of the global minimum `exists_lt_oscMinPoint_min_oscX1Potential`, infinite walls, PCT potential/normalization/wavefunction matching, PDM eigenvalue equation `pdmSchrodingerOp_oscX1Wave`, boundary vanishing, $L^2(a, b)$ orthonormality and completeness, and `ω = a = 1, b = 3` nodal/sign benchmark `oscX1_benchmark_witness`. |
| `X2OscillatorExtension.lean` | Section 3, eqs. (3.15)–(3.19) | Types I, II, and III $X_2$-oscillator PDM potentials, parameter-regime equivalences (`oscPct_scarfIX2I_params_iff`, `oscPct_scarfIX2II_params_iff`), denominator positivity (`oscX2DenomI_pos` on `[a, b]`; `oscX2DenomII_pos`, `oscX2DenomIII_pos` on `ℝ`), PCT potential matching, integer-indexed spectrum `oscEnergyZ`, infinite walls, PDM eigenvalue equations, boundary vanishing, $L^2(a, b)$ orthonormality, and `ω = a = 1, b = 3` witness `oscX2_benchmark_witness`. |
