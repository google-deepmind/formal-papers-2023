# Functional Determinants of Higher-Derivative Scalar Fields on Sphere Products

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of J. S. Dowker, *"A note on the functional determinant of higher-derivative
scalar fields on sphere products"* (`arXiv:2310.12027v2`), proved entirely under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A note on the functional determinant of higher-derivative scalar fields on sphere products*
- **Author(s)**: J. S. Dowker
- **Copyright**: Copyright © 2023 J. S. Dowker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12027 (`arXiv:2310.12027v2`); arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2310_12027/`: Root module exporting `SphereSpectrum` and `Determinants`.
- `Papers/arxiv-2310.12027/SphereSpectrum.lean`: Hemisphere boundary conditions (`HemisphereBC`),
  equator reflection, harmonic Cauchy extensions and exact `q.multichoose ℓ` mode counts (including
  `S⁰` two-point modes), the mixed-signature conformal Laplacian `mixedConformalLaplacian` (`P₂`),
  and Branson's linear/quadratic `P_{2k}` factorizations matching `TauCeti.Sobolev.gjmsEigenvalue`.
- `Papers/arxiv-2310.12027/Determinants.lean`: Multi-index spectral shifts (`productShift₁`,
  `productShift₂`, `productShift₃`), convergent Barnes zeta Dirichlet series and frequency reversal
  (with Nörlund–Bernoulli integer checks), `P₂` and `P₄` determinants (including `d = 5` examples
  and `d = 3` hemisphere anomalies), conformal anomaly vanishing and signature-reversal phase
  invariance, the general odd-dimensional `P_{2k}` symmetry/parity theorem, even-dimensional
  `N - D` equator reduction, three-dimensional non-vacuity (`S³`), and the four-dimensional
  even-dimensional anomaly counterexample (`S⁴ × S⁰`).

## Scope & Assumptions

- All theorems in `Papers/arxiv-2310.12027` are proved under standard Lean axioms.
- Following the paper (`arXiv:2310.12027v2`, Sections 2–5), functional determinants of `P_{2k}` on
  unit sphere products `S^q × S^p` are defined via the zeta-regularized sum over Branson's linear
  factors (`gjmsProductZeta`, `productNegLogDet`, `signatureReversedProductZeta`,
  `signatureReversedProductNegLogDet`) under the standing assumptions of odd total dimension
  `d = q + p` (where multiplicative and global conformal anomalies vanish) and subcritical
  derivative order `2 * k < q + p` (ensuring positive Barnes zeta shifts and analyticity at
  `s = 0`).
- Signature reversal for `q < p` is captured by `signatureReversedProductZeta` and
  `signatureReversedProductNegLogDet`, grounded in the algebraic operator swap
  (`mixedConformalLaplacian_swap`, `bransonLinearEigenvalue_swap`) and the conformal anomaly
  vanishing characterization (`gjmsProductZeta_zero`, `signatureReversedProductNegLogDet_comm_iff_of_lt`,
  and the `d = 4` asymmetry counterexample `signatureReversedProductNegLogDet_even_dim_asymm`).
- Non-vacuity is established explicitly on `S³` (`k = 1`) via the Riemann zeta functional
  equation (`singleSphereNegLogDet_three_one_lt_zero`), separating `S³ × S⁰` from `S² × S¹`.
- Brief outlook remarks in Section 5 regarding the Dirac field and literature references for
  closed-form odd-sphere Riemann-zeta expressions are not separate theorems in the source and are
  outside the formalized theorem scope.
