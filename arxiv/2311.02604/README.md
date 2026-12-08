# Transposed Poisson superalgebra (`arXiv:2311.02604v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Transposed Poisson superalgebra* by Viktor Abramov and Olga Liivapuu (`arXiv:2311.02604v1`).

## Formalization Notes

The notes below record mathematical discrepancies observed while formalizing Viktor Abramov and Olga Liivapuu, *Transposed Poisson superalgebra* (`arXiv:2311.02604v1`, compiled source `main.tex`), together with compiling counterexamples and adjusted formulations inside `namespace Papers.arxiv_2311_02604`.

### 1. Section 3 — Case II Displayed Multiplication (`main.tex`, lines 172–176)

- **Source text (`arXiv:2311.02604v1`, `main.tex:172–176`)**: After deriving `a = b = 0` for the `(1,1)` Lie superalgebra II (`[e₀, e₀] = 0`, `[e₀, e₁] = 0`, `[e₁, e₁] = e₀`), line 174 prints the multiplication table `e₀ · e₀ = e₀` (`a = 1`) and `e₀ · e₁ = 0 · e₀ = 0` (`b = 0`).
- **Counterexample**: [`caseII_displayed_counterexample`](Papers/arxiv_2311_02604/Classification11.lean) constructs the displayed `(1,1)` algebra `Model11 caseIIDisplayedParams` (`a = 1, b = 0, α = 0, β = 1`) and proves that transposed Poisson compatibility fails on `(x, y, z) = (e₁, e₁, e₀)`: `2 (e₀ · [e₁, e₁]) = 2 e₀ ≠ 0 = [e₀ · e₁, e₁] - [e₁, e₀ · e₁]`.
- **Formalization**: [`caseII_unique_zero_mul`](Papers/arxiv_2311_02604/Classification11.lean) proves that transposed Poisson compatibility with `[e₁, e₁] = e₀` (`β = 1`) uniquely forces `a = 0`, `b = 0`, and `α = 0`, giving the unique Case II transposed Poisson superalgebra [`caseIIParams 0 0`](Papers/arxiv_2311_02604/Classification11.lean) ([`isTransposedPoissonSuperalgebra_caseII_00`](Papers/arxiv_2311_02604/Classification11.lean)).

### 2. Section 3 — Omitted Zero-Multiplication Models and Case III 1-Parameter Family (`main.tex`, lines 162–181)

- **Source text (`arXiv:2311.02604v1`, `main.tex:162–181`)**: For the Abelian Lie superalgebra I, lines 162–171 state that there are two transposed Poisson superalgebras (`(a, b) = (1, 0)` and `(1, 1)`), omitting `(a, b) = (0, 0)`. For Lie superalgebra III (`[e₀, e₁] = e₁`), lines 177–181 state `a = b` and display only `(a, b) = (1, 1)` ("one more transposed Poisson superalgebra"), omitting both `(a, b) = (0, 0)` and the remaining continuous family `a = b ∈ ℂ`.
- **Counterexample**: [`zero_mul_witnesses`](Papers/arxiv_2311_02604/Classification11.lean) proves that `(a, b) = (0, 0)` yields genuine transposed Poisson superalgebras in both Case I and Case III that are non-isomorphic to `(1, 0)`, `(1, 1)` in Case I and to `caseIIIParams a` (`a ≠ 0`) in Case III. [`caseIII_not_equiv_of_ne`](Papers/arxiv_2311_02604/Classification11.lean) further shows that `caseIIIParams a₁` and `caseIIIParams a₂` are non-isomorphic whenever `a₁ ≠ a₂`.
- **Formalization**: [`classification_11`](Papers/arxiv_2311_02604/Classification11.lean) gives the complete isomorphism classification of `(1,1)`-dimensional transposed Poisson superalgebras over `ℂ`: the three Case I models `(0, 0)`, `(1, 0)`, `(1, 1)`, the single Case II model `(0, 0)`, and the entire `ℂ`-parameterized family `caseIIIParams a` (`a ∈ ℂ`), proved pairwise non-isomorphic by [`caseI_pairwise_not_equiv`](Papers/arxiv_2311_02604/Classification11.lean), [`caseIII_not_equiv_of_ne`](Papers/arxiv_2311_02604/Classification11.lean), and [`canonical11_cross_case_not_equiv`](Papers/arxiv_2311_02604/Classification11.lean).

### 3. Section 4 — Anticommutation of the Odd BRST Operator `s` with Grassmann Parameters (`main.tex`, line 258)

- **Source text (`arXiv:2311.02604v1`, `main.tex:258`)**: In defining the odd BRST superderivation `s`, line 258 states `s ξ = ξ s` for spacetime-independent Grassmann parameters `ξ`.
- **Counterexample**: Because `s` is an odd (`ZMod 2` degree `1`) superderivation annihilating constant Grassmann parameters (`s(ξ) = 0`) and `ξ` has odd parity `1`, graded Leibniz yields `s(ξ φ) = -ξ s(φ)` ([`ymBRST_mul_ymGrassmann`](Papers/arxiv_2311_02604/YangMillsBRST.lean)). On `φ = \bar c^a`, [`ymBRST_grassmann_comm_counterexample`](Papers/arxiv_2311_02604/YangMillsBRST.lean) proves `s(ξ₀ \bar c^a) = -ξ₀ b^a ≠ ξ₀ b^a = ξ₀ s(\bar c^a)`.
- **Formalization**: The paper's downstream conclusion that `δ = ξ₀ s` is an even superderivation holds unconditionally without `s ξ = ξ s`, proved in [`isEvenSuperderivation_ymBRSTVariation`](Papers/arxiv_2311_02604/YangMillsBRST.lean) using graded Leibniz for `s` together with the cancellation of the two Koszul signs `(-1)^{|φ|} (-1)^{|φ|} = 1` when moving `ξ₀` past `φ`.

### 4. Section 4 — Operator Typo Inside the `δ(φ ψ)` Derivation Calculation (`main.tex`, lines 260–262)

- **Source text (`arXiv:2311.02604v1`, `main.tex:260–262`)**: Line 260 writes `δ(φ ψ) = ξ s(φ ψ) = ξ (δ(φ) ψ + (-1)^{|φ|} φ δ(ψ))` with `δ` instead of `s` on the right-hand side, propagating `ξ δ(φ)` into lines 261–262.
- **Counterexample**: Because `δ = ξ₀ s` and `ξ₀² = 0`, [`ymBRSTVariation_line260_rhs_eq_zero`](Papers/arxiv_2311_02604/YangMillsBRST.lean) shows that the literal displayed right-hand side `ξ₀ (δ(φ) ψ + (-1)^{|φ|} φ δ(ψ))` vanishes identically for all homogeneous `φ`, while [`ymBRSTVariation_line260_typo_counterexample`](Papers/arxiv_2311_02604/YangMillsBRST.lean) exhibits `(φ, ψ) = (\bar c^a, b^a)` on which the literal expression is `0` whereas `δ(\bar c^a b^a) = ξ₀ (b^a)² ≠ 0`.
- **Formalization**: Expanding `ξ₀ s(φ ψ) = ξ₀ (s(φ) ψ + (-1)^{|φ|} φ s(ψ))` yields the intended even derivation law `δ(φ ψ) = δ(φ) ψ + φ δ(ψ)` ([`isEvenSuperderivation_ymBRSTVariation`](Papers/arxiv_2311_02604/YangMillsBRST.lean)).

### 5. Section 5 — Intermediate Proof-Display Typos in Theorem 2 (`main.tex`, lines 298 and 338–339)

- **Source text (`arXiv:2311.02604v1`, `main.tex:298` and `338–339`)**:
  - Line 298 in the proof of Eq. `(14)` prints `[x, y · x]` for the final bracket instead of `[z, y · x]`.
  - Lines 338–339 (Eq. `(24)`) in the proof of Eq. `(15)` repeat the nested brackets of Eq. `(23)` (`[[y, z], h · x]`, `[2 h · [z, x], y] - [[h · z, x], y]`, `[[h · x, y], z]`) with shifted Koszul signs instead of cyclically shifting `(x, y, z) ↦ (z, x, y)`.
- **Counterexamples**: On `SemiFreeAlgebra ℂ Unit Bool` equipped with [`semiFreePDerivLieSuperalgebra`](Papers/arxiv_2311_02604/Identities.lean), [`identity_one_line298_counterexample`](Papers/arxiv_2311_02604/Identities.lean) provides a counterexample to the literal equation printed at line 298 on `(x, y, z) = (x₀², θ₀, θ₁)`, and [`identity_two_relation_four_counterexample`](Papers/arxiv_2311_02604/Identities.lean) provides a counterexample to the literal Eq. `(24)` at lines 338–339 on `(h, x, y, z) = (θ₀, θ₁, x₀, x₀²)`.
- **Formalization**: Theorem 2 itself and all six identities hold cleanly ([`two_nsmul_identity_one`](Papers/arxiv_2311_02604/Identities.lean), [`identity_one`](Papers/arxiv_2311_02604/Identities.lean), [`identity_two`](Papers/arxiv_2311_02604/Identities.lean)–[`identity_six`](Papers/arxiv_2311_02604/Identities.lean)), with [`identity_two_relation_five`](Papers/arxiv_2311_02604/Identities.lean) proved directly by applying [`identity_two_relation_two`](Papers/arxiv_2311_02604/Identities.lean) to the three cyclic permutations of `(x, y, z)`.

## Source & Attribution

- **Title**: *Transposed Poisson superalgebra*
- **Author(s)**: Viktor Abramov, Olga Liivapuu
- **Copyright**: Copyright © 2023 Viktor Abramov, Olga Liivapuu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02604 (`arXiv:2311.02604v1`); arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every definition, theorem, proposition, classification, example, and graded identity from `main.tex` (`arXiv:2311.02604v1`, lines 1–408 up to `\end{document}`) is formalized inside `namespace Papers.arxiv_2311_02604` and proved strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero custom axioms, and zero unproved external hypotheses.
- All results are instantiated on canonical shared carriers (`PaperLib.Algebra.LieSuperalgebra.Basic`, `PaperLib.Algebra.Superalgebra.*`, `PaperLib.Algebra.TransposedPoisson.Basic`, `PaperLib.Algebra.DifferentialGraded.*`, `PaperLib.Geometry.Manifold.CartanCalculus`, `TauCeti.Geometry.Manifold.DeRham.*`, `TauCeti.RepresentationTheory.SU2.LieAlgebra`).
- Several source discrepancies (Section 3 Case II display and Case I/III classification completeness, Section 4 `s ξ = ξ s` and line 260 typo, and Section 5 intermediate proof-display typos) are resolved via sharp Lean repairs and compiling counterexamples; see `## Formalization Notes`.

## Module Map

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| [Papers/arxiv_2311_02604/](Papers/arxiv_2311_02604/) | Umbrella | Imports all 7 modules below |
| [Defs.lean](Papers/arxiv_2311_02604/Defs.lean) | Section 2 | `smoothFunctionBracket`, `IsNonUnitalSuperCommutative`, `IsTransposedPoissonSuperalgebra`, `EvenPart`, `isTransposedPoissonBracket_evenPartBracket`, `IsEvenSuperderivation`, `derivationSuperbracket`, `lieSuperalgebraOfEvenDerivation`, `isTransposedPoissonSuperalgebra_of_evenDerivation`, `LieSuperEquiv`, `TransposedPoissonSuperEquiv` |
| [Classification11.lean](Papers/arxiv_2311_02604/Classification11.lean) | Section 3 | `SuperVec11`, `Params11`, `Model11`, `mul_structure_of_dim_11`, `bracket_structure_of_dim_11`, `classification_11`, `lie11_pairwise_not_equiv`, `caseI_pairwise_not_equiv`, `caseIII_not_equiv_of_ne`, `canonical11_cross_case_not_equiv`, `caseII_displayed_counterexample`, `caseII_unique_zero_mul`, `zero_mul_witnesses` |
| [GradedDifferential.lean](Papers/arxiv_2311_02604/GradedDifferential.lean) | Section 4 (Part 1) | `gradedAntiCommutator`, `isGradedDerivation_gradedAntiCommutator`, `lieSuperalgebraOfGradedAntiCommutator`, `isTransposedPoissonSuperalgebra_of_isCommDGAlgebra`, `TotalSmoothForm`, `totalExtDeriv`, `totalInterior`, `totalLieDeriv`, `totalLieDeriv_eq_cartan`, `isTransposedPoissonSuperalgebra_totalSmoothForm`, `derivationSuperbracket_totalLieDeriv_ofFunction` |
| [DeRhamBracket.lean](Papers/arxiv_2311_02604/DeRhamBracket.lean) | Section 4 (Part 2) | `smoothFormLieBracket`, `smoothFormLieBracket_mem_closedForms`, `smoothFormLieBracket_mextDerivₗ`, `smoothFormLieBracket_mem_exactForms_of_closed`, `deRhamCohomologyBracket`, `deRhamAlgebraBracket`, `isTransposedPoissonSuperalgebra_deRhamAlgebra`, `deRhamAlgebraBracket_eq_zero`, `totalSmoothForm_real_bracket_nontrivial` |
| [YangMillsFields.lean](Papers/arxiv_2311_02604/YangMillsFields.lean) | Section 4 (Part 3a) | `su2Basis`, `su2StructConst`, `bracket_su2Basis`, `su2StructConst_jacobi`, `semiFreeSuperderivation`, `isSuperderivation_semiFreeSuperderivation`, `YangMillsAlgebra`, `ymPDeriv`, `ymIterPDeriv` |
| [YangMillsBRST.lean](Papers/arxiv_2311_02604/YangMillsBRST.lean) | Section 4 (Part 3b) | `ymCovDerivGhost`, `ymBRST`, `isSuperderivation_ymBRST`, `ymBRST_comp_ymPDeriv`, `ymBRST_comp_ymBRST`, `ymBRSTVariation`, `isEvenSuperderivation_ymBRSTVariation`, `lieSuperalgebraOfYangMillsBRST`, `isTransposedPoissonSuperalgebra_yangMillsBRST`, `ymBRST_grassmann_comm_counterexample`, `ymBRSTVariation_line260_typo_counterexample`, `yangMillsBRST_nontrivial` |
| [Identities.lean](Papers/arxiv_2311_02604/Identities.lean) | Section 5 | `two_nsmul_identity_one`, `identity_one`, `identity_two`, `identity_three`, `two_nsmul_identity_four_of_identity_one`, `identity_four`, `identity_five`, `two_nsmul_identity_six`, `identity_six`, `semiFreePDeriv_identities_nontrivial`, `identity_one_line298_counterexample`, `identity_two_relation_four_counterexample` |

## Mathematical Notes

- **Generalization to arbitrary commutative rings**: Definition 2.1, Theorem 1, and Theorem 2 are proved over an arbitrary commutative ring `R`, rather than restricting to `ℝ` or `ℂ`. For Identities 1, 4, and 6, `Identities.lean` provides both characteristic-free `2`-scaled statements and exact statements under `[Invertible (2 : R)]`; Identities 2, 3, and 5 hold unconditionally over any `CommRing R` without `Invertible (2 : R)`.
- **de Rham cohomology bracket**: Proposition 1 (`smoothFormLieBracket_mem_closedForms`, `smoothFormLieBracket_mem_exactForms_of_closed`) holds as stated, and the descended bracket `deRhamAlgebraBracket X` defines a transposed Poisson superalgebra structure on de Rham cohomology `TauCeti.deRhamAlgebra I M`. Because `[φ, θ]_X = d(φ ∧ i_X θ) - (-1)^{|φ||θ|} d(θ ∧ i_X φ)` for closed forms `φ, θ`, this descended cohomology bracket vanishes identically (`deRhamAlgebraBracket_eq_zero`), whereas the bracket on forms and functions is genuinely non-abelian (`totalSmoothForm_real_bracket_nontrivial` on `M = ℝ`).
- **Yang–Mills BRST algebra**: `YangMillsAlgebra γ` models the differential polynomial superalgebra generated by `SU(2)` gauge fields `A^a_μ`, auxiliary fields `b^a`, ghosts `c^a`, antighosts `\bar c^a`, all spacetime jet derivatives `∂^α`, and spacetime-independent Grassmann parameters `ξ_idx` (`idx : γ`), with `su2Basis` and `su2StructConst` derived directly from `TauCeti.SU2`. Non-vacuity (`yangMillsBRST_nontrivial` on `γ = Bool`) shows that `ymBRSTVariation false` and its bracket are nonzero.
