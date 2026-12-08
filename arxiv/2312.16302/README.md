# On the non-parabolicity of $Sol_3$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On the non-parabolicity of $Sol_3$* by Leonardo Bonorino, Giovanni Nunes, Álvaro Ramos, Jaime Ripoll, Lisandra Sauer, and Miriam Telichevesky (`arXiv:2312.16302v1`).

## Source & Attribution

- **Title**: *On the non-parabolicity of $Sol_3$*
- **Author(s)**: Leonardo Bonorino, Giovanni Nunes, Álvaro Ramos, Jaime Ripoll, Lisandra Sauer, Miriam Telichevesky
- **Copyright**: Copyright © 2023 Leonardo Bonorino, Giovanni Nunes, Álvaro Ramos, Jaime Ripoll, Lisandra Sauer, Miriam Telichevesky (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16302 (`arXiv:2312.16302v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled definition, proposition, claim, theorem, and remark from `sol.tex` (`arXiv:2312.16302v1`, with two typographical misstatements in the general $a > 0$ coordinate display documented and refuted with counterexamples under `## Formalization Notes` below) is formally proved **under standard Lean axioms**, with no `sorry`s and no additional axioms. Background definitions and general Riemannian parabolicity/homothety results live in `PaperLib.Geometry.Riemannian.BarrierParabolicity`, which is also proved completely under standard Lean axioms.

## Formalization Notes

Two typographical misstatements appear in Section 3 of *On the non-parabolicity of $Sol_3$* (`sol.tex`, `arXiv:2312.16302v1`) when writing out the general $a > 0$ model $\mathbb{R}^2 \rtimes_{A(a)} \mathbb{R}$ with $A(a) = \begin{pmatrix} 1 & a \\ 0 & -1 \end{pmatrix}$:

1. **Non-polynomiality of the off-diagonal entry $p(z)$ of $\exp(z A(a))$** (`sol.tex:509`):
   - **Source statement**: After writing $e^{Az} = \begin{pmatrix} e^z & p(z) \\ 0 & e^{-z} \end{pmatrix}$, the text states *"where $p(z)$ is a polynomial on $z$"*.
   - **Actual formula and counterexample**: Because $A(a)^2 = I$, we have $e^{z A(a)} = (\cosh z) I + (\sinh z) A(a) = \begin{pmatrix} e^z & a \sinh z \\ 0 & e^{-z} \end{pmatrix}$, so $p(z) = a \sinh z$, which is not a polynomial in $z$ for any $a > 0$. In [`SemidirectModel.lean`](Papers/arxiv_2312_16302/SemidirectModel.lean), `Papers.arxiv_2312_16302.expOp_solMatrix_apply_zero` establishes the exact formula `a * Real.sinh z`, and `Papers.arxiv_2312_16302.solMatrix_offDiag_not_polynomial` proves that for every $a > 0$ and every real polynomial $P \in \mathbb{R}[z]$, there exists $z \in \mathbb{R}$ with $a \sinh z \neq P(z)$. (This typo does not affect Eq. (12), which holds for $p(z) = a \sinh z$, nor Theorem 1, whose harmonic lift `solHarmonicFn a` is independent of $x$.)

2. **Sign, factor-of-$2$, and $e^{\pm z}$ mismatch in the cross term of the general $ds^2$ display** (`sol.tex:511-512`):
   - **Source statement**: The text prints the canonical left-invariant metric for $a > 0$ as
     $$ds^2 = e^{-2z}\,dx^2 + \bigl((p(-z))^2 + e^{2z}\bigr)\,dy^2 + dz^2 + p(-z)\,e^z\,dx\,dy.$$
   - **Actual formula and counterexample**: Left translation of $(v_x, v_y, v_z)$ at $(x, y, z)$ to the identity multiplies $(v_x, v_y)$ by $e^{-z A(a)} = \begin{pmatrix} e^{-z} & -a \sinh z \\ 0 & e^z \end{pmatrix}$ (since $p(-z) = -a \sinh z$), yielding
     $$(e^{-z} v_x + p(-z) v_y)^2 + (e^z v_y)^2 + v_z^2 = e^{-2z}\,v_x^2 + \bigl((p(-z))^2 + e^{2z}\bigr)\,v_y^2 + v_z^2 + 2\,p(-z)\,e^{-z}\,v_x\,v_y,$$
     with symmetric $dx\,dy$ coefficient $2 p(-z) e^{-z} = -2 a e^{-z} \sinh z$ (the dual Laplacian Eq. (12) on `sol.tex:515` already has the matching $2 p(z) e^{-z} u_{xy}$ cross term). Moreover, the printed expression is not positive-definite for large $z$ when $a > 0$. In [`SemidirectModel.lean`](Papers/arxiv_2312_16302/SemidirectModel.lean), `Papers.arxiv_2312_16302.solMatrix_inner_coord` proves the exact Riemannian metric formula, `Papers.arxiv_2312_16302.solMatrix_printedMetric_ne_actual` witnesses the mismatch at $p = (0, 0, 1)$ on $(1, 1, 0)$ for every $a > 0$, and `Papers.arxiv_2312_16302.solMatrix_printedMetric_not_posDef` constructs explicit $(z, v_x, v_y)$ where the printed quadratic form is strictly negative for every $a > 0$.

## Module Map

| File | Mathematical content |
| :--- | :--- |
| [`Papers/arxiv_2312_16302/`](Papers/arxiv_2312_16302/) | Top-level barrel module importing all five paper modules |
| [`SemidirectModel.lean`](Papers/arxiv_2312_16302/SemidirectModel.lean) | Semidirect-product models `TauCeti.SemidirectR2R (solMatrix a)`, closed-form exponential `exp(z • A(a))`, left-invariant orthonormal frame `(E₁, E₂, E₃)`, canonical metric `ds²` (Definition 2), Meeks–Pérez congruence (Remark 4), isometric Lie group isomorphism with `TauCeti.Sol`, and counterexamples to the two source coordinate typos |
| [`MetricClassification.lean`](Papers/arxiv_2312_16302/MetricClassification.lean) | Classification of arbitrary left-invariant metrics on `Sol_3` up to homothety and isometric Lie group isomorphism (Proposition 3) for both `SemidirectR2R (solMatrix 0)` and `TauCeti.Sol` |
| [`HyperbolicEigenfunction.lean`](Papers/arxiv_2312_16302/HyperbolicEigenfunction.lean) | Coordinate gradient and Laplacian on `TauCeti.UpperHalfSpace ℝ`, vertical drift vector field `J` and its geodesic orbits (Claim 6, Figure 1), horocycle signed distance `s = -log η`, exponential weight `w = e^{s/2}`, radial `1/4`-eigenfunction `v`, and drift-harmonic solution `u = v w` satisfying `Δ u - ⟨∇ u, J⟩ = 0`, `u > 0`, `u(0, 2) < u(0, 1) = 1` |
| [`SubmersionLaplacian.lean`](Papers/arxiv_2312_16302/SubmersionLaplacian.lean) | Left-invariant Levi-Civita covariant derivatives (`∇_{E₁} E₁ = E₃`, `∇_{E₂} E₂ = -E₃`, `∇_{E₃} E₃ = 0`), coordinate Laplacians `solMatrixZero_laplaceBeltrami_coord` and `solMatrix_laplaceBeltrami_coord`, `x`-invariance across all `a`, Killing action `Γ`, slice submanifold `SolSlice` isometric to `ℍ²` (Claim 5), Riemannian submersions `projSlice` and `projHyp`, fiber mean curvature, and lift identity `Δ(v ∘ P) = Δ v - ⟨∇ v, J⟩` |
| [`MainTheorem.lean`](Papers/arxiv_2312_16302/MainTheorem.lean) | Lifted positive nonconstant harmonic function `solHarmonicFn a`, failure of parabolicity and the positive-harmonic Liouville property for arbitrary metric Lie groups isomorphic to `Sol_3` (Theorem 1 and Kazdan remark), realization of `Sol_3` inside `Isom₀` of the Minkowski plane, and concrete domain non-vacuity checks |

## Main Results

- **Classification of left-invariant metrics** (`MetricClassification.lean`):
  - `sol3_leftInvariantMetric_classification` & `tauCetiSol_leftInvariantMetric_classification`: any smooth left-invariant metric on a Lie group `G` isomorphic to `Sol_3` is homothetic (with factor `c > 0`) and isometrically isomorphic as a Lie group to `TauCeti.SemidirectR2R (solMatrix a)` with `A(a) = !![1, a; 0, -1]` for some `a ≥ 0`.
- **Submersion reduction and explicit harmonic function** (`HyperbolicEigenfunction.lean`, `SubmersionLaplacian.lean`, `MainTheorem.lean`):
  - `isRiemannianSubmersion_projHyp`: the projection `P(x, y, z) = (y, e^{-z})` from `SemidirectR2R (solMatrix 0)` onto `TauCeti.UpperHalfSpace ℝ` is a Riemannian submersion whose fiber mean curvature projects to `J = -η ∂_η`.
  - `laplaceBeltrami_liftGen_eq_driftOperator`: for all `a : ℝ`, `Δ(v ∘ projHypGen a) = Δ v - ⟨∇ v, J⟩`.
  - `isHarmonic_solHarmonicFn`, `solHarmonicFn_pos`, `solHarmonicFn_nonconstant`: lifting `u = v w` gives an entire smooth, strictly positive, non-constant harmonic function on `SemidirectR2R (solMatrix a)` for every `a : ℝ`.
- **Theorem 1 and Liouville failure** (`MainTheorem.lean`):
  - `not_isParabolic_of_iso_semidirectSol`, `not_isParabolic_of_iso_tauCetiSol`: every metric Lie group isomorphic to `Sol_3` is non-parabolic.
  - `not_hasPositiveHarmonicLiouville_of_iso_semidirectSol`, `not_hasPositiveHarmonicLiouville_of_iso_tauCetiSol`: every metric Lie group isomorphic to `Sol_3` fails the positive-harmonic Liouville property.
  - `semidirectZero_minkowskiIsomHom`, `injective_semidirectZero_minkowskiIsomHom`, `exists_semidirectZero_minkowskiIso_eq`: faithful realization of `SemidirectR2R (solMatrix 0)` inside the identity component of the isometry group of the Minkowski plane `TauCeti.Manifold.minkowskiPlaneMetric`.
