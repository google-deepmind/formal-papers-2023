# Realizations of the Yang-Poisson Model on Canonical Phase Space (`arXiv:2307.09828v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of S. Meljanac and S. Mignemi, *Realizations of the Yang-Poisson model on
canonical phase space* (`arXiv:2307.09828v2`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies in the compiled source of S. Meljanac and
S. Mignemi, *Realizations of the Yang-Poisson model on canonical phase space* (`arXiv:2307.09828v2`,
`main.tex` up to `\end` at line 348), together with the formal counterexamples and repaired
theorems proved in `Papers/arxiv_2307_09828/`.

1. **Section 3, text after eqs. (30) and (33) (`main.tex` lines 192, 204, 209): Lie-series double
   sum vs. Section 2 algebraic family.**
   - *Source statement*: After summing eqs. (30) and (33) into binomial series with upper index
     `((1 - 2 m) c_i) / 2`, the text states that the sum reproduces eq. (18) with `φ₁, φ₂` given
     by eq. (17), i.e. `φ_i(z) = 2 c_i z² / (√(1 + 4 c_i (1 - c_i) z²) + 1)`.
   - *Discrepancy and counterexample*: Because `∑_{k ≥ 0} Ring.choose (((1 - 2 m) c_i) / 2) k z^{2k}
     = (1 + z²)^{(1 - 2 m) c_i / 2}` for `|z| < 1` and the outer sum over `m` gives
     `√((1 + z²)^{c_i} - q)`, the Lie series sums to `φ_i(z) = (1 + z²)^{c_i} - 1` rather than the
     quadratic-root rationalized expression of eq. (17). While the two families agree at
     `c₁ ∈ {0, 1/2, 1}`, they differ for general `c₁`: at `n = 2`, `α = β = 1`, `c₁ = 1 / 3`, and
     `w = ((0, 1 / 2), (0, 1))` (where `z = 1 / 2` satisfies `|z| < 1` and `w` lies in both open
     positivity domains), `(5 / 4)^{1 / 3} - 1 ≠ (√11 - 3) / 4`. Disproved in
     `Papers.arxiv_2307_09828.counterexample_lieSeries_ne_family` (`LieAutomorphisms.lean`).
   - *Repair*: `hasSum_xHatLie_doubleSeries`, `hasSum_pHatLie_doubleSeries`, and
     `isYangPoissonRealization_lieSeries` (`LieSeriesRealizations.lean`) prove that the Lie series
     converges to `xHatLie` and `pHatLie` with `liePhi c z = (1 + z²)^c - 1`, which independently
     solves `φ₁ φ₂ + φ₁ + φ₂ = z²` whenever `c₁ + c₂ = 1` (`liePhi_mul_add`) and yields an exact
     smooth Yang-Poisson realization.

2. **Section 4, sentence after eq. (39) (`main.tex` line 236): frequency factor in the quotient
   identity.**
   - *Source statement*: From `ẋ = h p` and `ṗ = -h ω² x` (eq. (39)), the text writes
     `ẋ / p = -ω² (ṗ / x)`.
   - *Discrepancy and counterexample*: Dividing `ẋ = h p` by `p` gives `h`, while dividing
     `ṗ = -h ω² x` by `x` gives `-h ω²`, so `ẋ / p = -(1 / ω²) (ṗ / x)`. At `ω = 2`,
     `α = β = 0`, `x(t) = sin(2 t)`, `p(t) = 2 cos(2 t)`, and `t = π / 8`, `ẋ / p = 1` whereas
     `-ω² (ṗ / x) = 16`. Disproved in
     `Papers.arxiv_2307_09828.counterexample_quotient_eq` (`HarmonicOscillator.lean`).
   - *Repair*: Proved with factor `-(1 / ω²)` in
     `deriv_div_eq_neg_inv_sq_of_isOscillatorSolution`, from which conservation of
     `p² + ω² x² = 2 E` (`oscillatorHamiltonian_const_of_isOscillatorSolution`) follows.

3. **Section 4, eq. (44) (`main.tex` line 247): numerical prefactor and elliptic convention in the
   oscillator period.**
   - *Source statement*: Eq. (44) writes the period of `x(t) = (√(2 E) / ω) sn(√(1 - 2 β² E) ω t, m)`
     as `T = (2 π / ω) K(m) / √(1 - 2 β² E)`.
   - *Discrepancy and counterexample*: Because the complete elliptic integral satisfies
     `K(0) = π / 2` and the fundamental real period of Jacobi `sn(·, k)` (`m = k²`) is `4 K(k)`,
     replacing `4` by `2 π` multiplies the period by `π / 2` (giving `π² / ω` rather than `2 π / ω`
     as `E → 0`). In `not_periodic_paperPeriod` and `counterexample_paperPeriod`
     (`HarmonicOscillator.lean`), it is proved that `(2 π / ω) K(√m) / √(1 - 2 E β²)` is never a
     period anywhere in the elliptic regime (with explicit witness `ω = 1, E = 1 / 4, α = 1,
     β = 1 / 2`).
   - *Repair*: `isLeast_oscillatorX_period` proves that the minimal positive period is
     `oscillatorPeriod ω E α β = 4 K(√m) / (ω √(1 - 2 E β²))`, which satisfies `T(0) = 2 π / ω`
     and reproduces the paper's first-order expansion
     `(2 π / ω) [1 + (1 / 2) (β² + α² / ω²) E] + o(E)` as `E → 0⁺`
     (`oscillatorPeriod_asymptotic_within`).

4. **Section 4, text after eq. (44) (`main.tex` line 248): direction of the inequality for the
   classically allowed region.**
   - *Source statement*: Line 248 states that motion is allowed for `|x̂| > √(2 E) / ω`.
   - *Discrepancy and counterexample*: On the energy shell `p̂² + ω² x̂² = 2 E` with `ω > 0` and
     `E ≥ 0`, nonnegativity `p̂² ≥ 0` forces `|x̂| ≤ √(2 E) / ω`. Disproved in
     `not_abs_gt_of_energy_eq` and `counterexample_allowed_region` (`HarmonicOscillator.lean`).
   - *Repair*: `abs_le_iff_exists_momentum_energy` and
     `exists_momentum_energy_and_one_sub_sq_nonneg` prove that `|x̂| ≤ √(2 E) / ω` characterizes
     existence of a real momentum on the energy shell inside the physical domain.

5. **Appendix A, eq. (A.5) (`main.tex` lines 319–320): sign factor `(-1)^{k - l}`.**
   - *Source statement*: While eq. (A.3) includes the sign `(-1)^{k - l}` in front of
     `(d / dx)^l (x choose k)|_{x = 0}`, eq. (A.5) equates `(d / dx)^l (x choose k)|_{x = 0}`
     directly to `(l! / k) ∑ (q₁ ⋯ q_{l-1})⁻¹ = ∑ (k₁ ⋯ k_l)⁻¹` without `(-1)^{k - l}`.
   - *Discrepancy and counterexample*: At `k = 2, l = 1`, `(d / dx) (x (x - 1) / 2)|_{x = 0} =
     -1 / 2`, whereas `C₁ = 1 / 2`. Disproved in
     `not_iterated_deriv_binomialPoly_eval_zero_eq_without_sign` (`AppendixA.lean`).
   - *Repair*: Proved with the `(-1)^{k - l}` sign of eq. (A.3) in
     `neg_one_pow_mul_iterated_deriv_binomialPoly_eval_zero` and
     `compositionInvProdSum_eq_iterated_deriv_binomialPoly` (`AppendixA.lean`).

6. **Appendix B, eqs. (B.1)–(B.3) (`main.tex` lines 331–338): coupling exponents in the
   perturbative ansatz and `(m, n) = (0, 0)` base condition.**
   - *Source statement*: Eq. (B.1) writes `x̂_μ = x_μ ∑_{m, n ≥ 0} α^{2 m + n} β^n f_{m, n} p^{2 m}
     z^n` (with `z = α β x · p`), and eq. (B.3) writes `∑_{l = 0}^{m + 1} ∑_{k = 0}^n l f_{l, k}
     f_{m + 1 - l, n - k} = 0` with initial value `f_{0, 0} = 1`.
   - *Discrepancy and counterexample*:
     (a) In eq. (B.1), `z = α β (x · p)` already contains `α β`, and the `m`-th momentum power
     carries `β^{2 m}` rather than `α^{2 m}`; with the literal prefactor `α^{2 m + n} β^n` at
     `α = 1, β = 2`, the order-2 canonical bracket `{x̂₁, x̂₂}` equals `α² M_{12} = M_{12}` instead
     of `β² M_{12} = 4 M_{12}` (`counterexample_compiled_B1_exponents`, `AppendixB.lean`).
     (b) At `(m, n) = (0, 0)`, `{x̂_μ, x̂_ν} = β² M_{μν}` gives `-2 f_{0, 0} f_{1, 0} = 1`
     (`f_{1, 0} = -1 / 2`), so the left-hand side of eq. (B.3) at `(0, 0)` equals `-1 / 2 ≠ 0`
     (`not_recurrenceB3_at_zero_zero`), and if eq. (B.3) is imposed only for `(m, n) ≠ (0, 0)` with
     `f_{0, 0} = 1` alone, `f` is non-unique (`counterexample_recurrenceB3_B4_nonunique`).
   - *Repair*: `coeff_xHatCorrectedSeries` proves the expansion of `symSeriesF(β² p², z)` with
     prefactors `α^n β^{2 m + n} p^{2 m} (x · p)^n = β^{2 m} p^{2 m} z^n`; `recurrenceB3_symCoeff`
     proves eq. (B.3) for all `(m, n) ≠ (0, 0)` alongside `symCoeff_one_zero: symCoeff 1 0 =
     -1 / 2`; and `eq_symCoeff_of_recurrenceB3_recurrenceB4` proves uniqueness of `f` from
     `f 0 0 = 1`, `f 1 0 = -1 / 2`, `RecurrenceB3 f`, and `RecurrenceB4 f`.

## Source & Attribution

- **Title**: *Realizations of the Yang-Poisson model on canonical phase space*
- **Author(s)**: S. Meljanac, S. Mignemi
- **Copyright**: Copyright © 2023 S. Meljanac, S. Mignemi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09828 (`arXiv:2307.09828v2`); arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations live in `namespace Papers.arxiv_2307_09828` and are exported by
`Papers/arxiv_2307_09828/`, covering Sections 1–5 and Appendices A–B of `arXiv:2307.09828v2`:

- **`YangPoissonAlgebra.lean` (Section 1)**: `n`-dimensional Minkowski metric `diag(-1, 1, ..., 1)`,
  the `IsYangPoissonRealization` Poisson-bracket specification, the `(n + 1)(n + 2) / 2`-dimensional
  matrix Lie algebra `YangPoissonLieAlgebra n α β` and its Kirillov–Kostant–Souriau realization on
  `SymmetricAlgebra ℝ (YangPoissonLieAlgebra n α β)`, Born duality, Snyder (`α = 0`) and de Sitter
  (`β = 0`) contractions, the Lie algebra isomorphism `YangPoissonLieAlgebra 4 α β ≃ₗ⁅ℝ⁆
  LorentzLieAlgebra 6` (`so(1, 5)`) for `α ≠ 0, β ≠ 0`, and centrality of the universal quadratic
  Casimir invariant `yangPoissonCasimir`.
- **`CanonicalPhaseSpace.lean` (Section 2, eqs. (7), (9))**: canonical `2 n`-dimensional phase
  space, Minkowski-sign canonical Poisson bracket on smooth functions
  `C^∞⟮𝓘(ℝ, PhaseSpace n), ↥U; ℝ⟯`, proof of the Jacobi identity and Leibniz rules, and canonical
  Lorentz generators `M_{μν} = x_μ p_ν - x_ν p_μ`.
- **`RadialAnsatz.lean` (Section 2, eqs. (8)–(11))**: radial ansatz `xHat_μ = f(p², z) x_μ`,
  `pHat_μ = g(x², z) p_μ`, `h = f g` with `z = α β (x · p)`, Lorentz covariance, and both PDE
  sufficiency (`isYangPoissonRealization_of_pdeSolution`) and necessity reductions to
  `φ₁(z) φ₂(z) + φ₁(z) + φ₂(z) = z²`.
- **`PhaseSpaceRealizations.lean` (Section 2, eqs. (12)–(20))**: Born-symmetric realization
  `φ(z) = √(1 + z²) - 1`, canonical Born transformations `(x, p) ↦ (-p, x)` and `(x, p) ↦ (p, x)`,
  one-parameter asymmetric family `φ_i(z) = 2 c_i z² / (√(1 + 4 c_i (1 - c_i) z²) + 1)` for
  `c₁ + c₂ = 1`, the universal square-root formula for `h` (`hFamily_eq_sqrt_casimir`,
  `yangPoissonCasimir_family_eq_one`), and 4D non-degeneracy witnesses.
- **`LieSeriesGenerator.lean` (Section 3, eqs. (24)–(27), and Section 5)**: closed-form Lie
  generator `G = (α β)⁻¹ [z (1 - (1 / 2) ln(1 + z²)) - arctan z]`, convergent power series for
  `|z| < 1`, and iterated action of `L_G = {G, ·}` on phase-space invariants and monomials.
- **`LieSeriesRealizations.lean` (Section 3, eqs. (21)–(23), (28)–(36))**: unperturbed Snyder and
  de Sitter generators `xHatZero`, `pHatZero`, Lie-flow differential equations, equality of `r`-th
  iterated Lie derivatives with flow derivatives at `0`, convergent exponential Lie-series
  expansions (`hasSum_xHatLie_expSeries`, `hasSum_pHatLie_expSeries`), combinatorial double-series
  summation to `xHatLie` and `pHatLie`, and smooth realization on `lieDomain`.
- **`LieAutomorphisms.lean` (Section 3, eqs. (30), (33), (35)–(37))**: disproof of coincidence
  between the Lie-series and algebraic families at `c₁ = 1 / 3` (`counterexample_lieSeries_ne_family`),
  invariance `{G̃(x², p², z), M_{μν}} = 0`, general transport along Poisson algebra automorphisms,
  and explicit smooth realizations along the canonical scaling flow generated by `τ z`.
- **`HarmonicOscillator.lean` (Section 4, eqs. (38)–(44))**: one-dimensional deformed harmonic
  oscillator, energy conservation, classically allowed region `|x| ≤ √(2 E) / ω`, exact Jacobi
  elliptic `(sn, cn)` trajectory, elliptic-integral inversion, minimal positive period
  `4 K(√m) / (ω √(1 - 2 E β²))`, and `O(E)` period expansion at `E = 0`.
- **`AppendixA.lean` (Appendix A, eqs. (A.1)–(A.5))**: positive integer compositions, ordered
  prefix reciprocal-product sums, generalized binomial polynomials, and iterated derivative
  identities at `0`.
- **`AppendixB.lean` (Appendix B, eqs. (B.1)–(B.5))**: bivariate formal power series expansion
  `symSeriesF` of the symmetric realization, coupled quadratic recurrences `RecurrenceB3` and
  `RecurrenceB4`, uniqueness theorem, and coupling-exponent analysis.

See `## Formalization Notes` for statement discrepancies and formalization notes.
