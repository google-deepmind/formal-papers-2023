# Matrix elements of $SO(3)$ in $\mathfrak{sl}_3$ representations as bispectral multivariate functions (`arXiv:2308.12809v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nicolas Crampé, Julien Gaboriaud, Loïc Poulain d’Andecy, and Luc Vinet,
*Matrix elements of $SO(3)$ in $\mathfrak{sl}_3$ representations as bispectral multivariate
functions*, `arXiv:2308.12809v2` (`rotation-su3_v2.tex`), published in *Journal of Mathematical
Physics* (DOI: `10.1063/5.0173787`).

## Source & Attribution

- **Title**: *Matrix elements of SO(3) in sl3 representations as bispectral multivariate functions*
- **Author(s)**: Nicolas Crampé, Julien Gaboriaud, Loïc Poulain d’Andecy, Luc Vinet
- **Copyright**: Copyright © 2023 Nicolas Crampé, Julien Gaboriaud, Loïc Poulain d’Andecy, Luc Vinet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12809 (`arXiv:2308.12809v2`); DOI: https://doi.org/10.1063/5.0173787; Journal of Mathematical Physics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

All declarations live inside `namespace Papers.arxiv_2308_12809`, exported through
`Papers/arxiv_2308_12809/`:

- `Papers/arxiv_2308_12809/Defs.lean` — Canonical carriers (`LieAlgebra.SpecialLinear.sl (Fin 3) K`, `UniversalEnvelopingAlgebra`, `Matrix.specialOrthogonalGroup (Fin 3) ℝ`, `Sl3Weight`, `Sl3GTPattern`), Gelfand–Tsetlin matrices, Krawtchouk and Racah polynomials (`Hypergeometric.terminatingGeneralized`, `Hypergeometric.racahPolynomial`), and change-of-basis matrices `rhoMat`, `tauMat`, `tauInvMat`, `sigmaMat`.
- `Papers/arxiv_2308_12809/GTBasis.lean` — Sections 2–3: `sl₃` Gelfand–Tsetlin representation (`gtLieHom`, `gtUsl3Rep`), equivalence with `TauCeti.GTPattern 3`, weighted `⋆`-transposition (`weightedStar`), quadratic and cubic Casimirs `C₂`, `C₃`, Schur's lemma (`schur_gtRep`), `SO(3)` automorphisms `psiR`, and Euler decomposition `rotZ χ * rotT * rotZ θ * rotT⁻¹ * rotZ φ`.
- `Papers/arxiv_2308_12809/KrawtchoukRot.lean` — Section 4: generating polynomial `krawPoly`, additivity, continuity, `φ → 0` limit, weighted orthogonality, and full `sl₃` intertwining (`rhoMat_isChangeOfBasis`) for `R^z_φ`.
- `Papers/arxiv_2308_12809/KrawtchoukProps.lean` — Section 4 & Section 7.1: `Krawtchouk` recurrence (`rhoMat_recurrence_KK`), orthogonality (`krawtchouk_orthogonality`), `p → 0⁺` limit (`krawtchouk_tendsto_zero`), Proposition 4.1 (`prop_rho`), and Krawtchouk symmetry disproof + repair (`krawtchouk_symmetry_paper_counterexample`, `krawtchouk_symmetry`).
- `Papers/arxiv_2308_12809/RacahContiguity.lean` — Section 5: hypergeometric `₄F₃` contiguity (footnote disproof + repair), four-term Racah contiguity (`racahTilde_four_term_contiguity`), Wilson's relation `(4.13)` (`racahTilde_wilson_4_13`), Chu–Vandermonde, Thomae, and Pfaff–Saalschütz identities, and symmetric Racah evaluation.
- `Papers/arxiv_2308_12809/RacahRot.lean` — Section 5: action of `Ψ_T` on `J, y, h`, support constraints, explicit inverse formula (`tauInvMat_formula`), and intertwining for `e₁₃` and `e₂₁`.
- `Papers/arxiv_2308_12809/RacahRotProps.lean` — Section 5: intertwining for `e₃₂` and full `sl₃` (`tauMat_isChangeOfBasis`), weighted orthogonality (`tauMat_isWeightedOrthogonal`), two-sided inverse identities, `J`-recurrence (`tauMat_recurrence_J`), Proposition 5.1 (`prop_tau`), and Corollary 5.2 (`coro_symmetric_racah_1row`, `coro_symmetric_racah_2row`).
- `Papers/arxiv_2308_12809/GeneralMatrix.lean` — Section 6: change-of-basis, orthogonality, and uniqueness for `sigmaMat`, and Theorem 6.1 (`thm_general_matrix`).
- `Papers/arxiv_2308_12809/GeneralMatrixBispectral.lean` — Section 6: abstract and explicit recurrence relations (`sigmaMat_recurrence_gen`, `sigmaMat_recurrence_H`) and difference relations (`sigmaMat_difference_gen`, `sigmaMat_difference_H`) for `H, Y, J`.
- `Papers/arxiv_2308_12809/Examples.lean` — Section 7: bivariate Griffiths–Krawtchouk Theorem 7.1 (disproof `theo_symmetric_paper_counterexample` + repair `theo_symmetric`), bivariate hybrid Krawtchouk–Racah Proposition 7.2 (`prop_hybrid_KR`, `prop_hybrid_KR_unguarded`, `hybridMat_eq_hybridKR`, and recurrence/difference support relations), plus unconditional non-degenerate joint-hypothesis witnesses (`nonvacuity_witness_general`, `nonvacuity_witness_symmetric`, `nonvacuity_witness_centralizer`).
- `Papers/arxiv_2308_12809/RacahAlgebra.lean` — Section 8: Chevalley basis of `sl₃` and verified PBW normal-form arithmetic in `U(sl₃)`.
- `Papers/arxiv_2308_12809/RacahRelations.lean` — Section 8: centrality of `C₂, C₃`, Racah algebra commutation relations (`racah_comm_J_K`, `racah_comm_K_Jbar`), `b^±` counterexamples (`racah_bPlus_paper_counterexample`, `racah_bMinus_paper_counterexample`), Casimir `Γ` evaluation (`racah_Gamma_eq_rhs`), and centrality of `Γ`.
- `Papers/arxiv_2308_12809/CentralizerBasis.lean` — Section 8: Cartan centralizer `cartanCentralizer`, cubic sum identity (`cubic_sum_eq`, `cubic_sum_paper_counterexample`), PBW filtration dimensions, Hilbert–Poincaré series (`prop_centralizer_hilbertPoincare`), and Proposition 8.1 (`prop_centralizer_generators`).
- `Papers/arxiv_2308_12809/Centralizer.lean` — Section 8: abstract special Racah algebra quotient `SpecialRacahAlg`, PBW basis of the centralizer (`coro_centralizer_basis`), and algebra isomorphism (`coro_centralizer_equiv`).

## Statement Coverage

| Paper Statement (`rotation-su3_v2.tex`) | Lean Declaration (`Papers.arxiv_2308_12809`) |
| --- | --- |
| Sec. 2–3: GT rep, Casimirs, Schur's lemma, `Ψ_R`, Euler decomp. | `gtUsl3Rep`, `gtUsl3Rep_uC2`, `gtUsl3Rep_uC3`, `schur_gtRep`, `psiR`, `eulerRot_eq_decomp` |
| Sec. 4, Proposition 4.1 (L634–643) | `prop_rho`, `rhoMat_isChangeOfBasis`, `rhoMat_recurrence_KK`, `krawtchouk_orthogonality` |
| Sec. 5, Proposition 5.1 (L747–764) & inverse formula (L1003–1008) | `prop_tau`, `tauMat_isChangeOfBasis`, `tauMat_isWeightedOrthogonal`, `tauInvMat_formula`, `tauMat_recurrence_J` |
| Sec. 5, Corollary 5.2 (L889–908) | `coro_symmetric_racah_1row`, `coro_symmetric_racah_2row` |
| Sec. 6, Theorem 6.1 (L934–986) | `thm_general_matrix`, `sigmaMat_isChangeOfBasis`, `sigmaMat_isWeightedOrthogonal` |
| Sec. 6, Recurrence & difference relations (L1038–1086) | `sigmaMat_recurrence_gen`, `sigmaMat_recurrence_H`, `sigmaMat_difference_gen`, `sigmaMat_difference_H` |
| Sec. 7.1, Theorem 7.1 (L1103–1142) | `theo_symmetric` (repaired), `theo_symmetric_paper_counterexample` |
| Sec. 7.2, Proposition 7.2 (L1177–1203) & hybrid Krawtchouk–Racah dictionary (L1207–1228) | `prop_hybrid_KR`, `prop_hybrid_KR_unguarded`, `hybridMat_eq_hybridKR`, `hybridMat_recurrence_e11`, `hybridMat_recurrence_e21_e12`, `hybridMat_difference_e11`, `hybridMat_difference_J` |
| Sec. 8, Racah & special Racah relations (L1250–1295) | `racah_comm_J_K`, `racah_comm_K_Jbar`, `racah_Gamma_eq_rhs`, `racahGamma_comm_uJ`, `racahGamma_comm_uJbar`, `racahGamma_comm_uK` |
| Sec. 8, Proposition 8.1 & Hilbert–Poincaré series (L1313–1322) | `prop_centralizer_generators`, `prop_centralizer_hilbertPoincare` |
| Sec. 8, Corollary 8.2 (L1373–1377) | `coro_centralizer_basis`, `coro_centralizer_equiv` |

## Formalization Notes

Five minor typographical discrepancies in `rotation-su3_v2.tex` (`arXiv:2308.12809v2`) were
identified during formalization; each is repairable with all downstream results holding intact.
For each item, a counterexample disproving the printed expression and a proof of the repaired
statement are included under standard Lean axioms:

1. **Section 5, Footnote (`rotation-su3_v2.tex:841–845`, `arXiv:2308.12809v2`)**: The printed `₄F₃`
   hypergeometric contiguity relation has an overall sign error on the left-hand side (`LHS = -RHS`,
   disproved by `Papers.arxiv_2308_12809.footnote_4F3_contiguity_paper_counterexample`). The
   repaired relation `(α₂ / (α₂ - α₁)) ₄F₃(α₂ + 1) - (α₁ / (α₂ - α₁)) ₄F₃(α₁ + 1) = ₄F₃` is proved
   in `Papers.arxiv_2308_12809.footnote_4F3_contiguity` and yields the four-term Racah contiguity
   relation (`racahTilde_four_term_contiguity`) as stated.
2. **Section 7.1, Theorem 7.1 (`rotation-su3_v2.tex:1133–1138`, `arXiv:2308.12809v2`)**:
   The printed prefactor `f_ℓ` contains three factorial placement/notation discrepancies:
   `(ℓ - λ₂₁ - 2λ₃₃)!` belongs in the numerator rather than the denominator; the factor
   `[(λ₂₁ - λ₃₃)!]²` cancels and should not appear in the numerator (leaving only
   `[(λ'₂₁ - λ₃₃)!]²`); and the denominator factor `(-2λ₃₃ - λ₂₁)` is missing its factorial `!`.
   The printed formula is refuted at `w = ⟨2, 0⟩`, `χ = θ = φ = π/4` by
   `Papers.arxiv_2308_12809.theo_symmetric_paper_counterexample`, and the repaired formula is
   proved in `Papers.arxiv_2308_12809.theo_symmetric`.
3. **Section 7.1, Krawtchouk symmetry (`rotation-su3_v2.tex:1151`, `arXiv:2308.12809v2`)**: The
   printed symmetry factor `(n! / (N - n)!) (-1)^(x + n) p^(n - x) (1 - p)^(x + n - N)` does not
   hold (disproved by `Papers.arxiv_2308_12809.krawtchouk_symmetry_paper_counterexample`). The
   exact symmetry identity `K_n(x; p, N) = ((p - 1) / p)^(x + n - N) K_{N - n}(N - x; p, N)` is
   proved in `Papers.arxiv_2308_12809.krawtchouk_symmetry`.
4. **Section 8, Racah algebra parameters `b^±` (`rotation-su3_v2.tex:1260`, `arXiv:2308.12809v2`)**:
   The trailing linear factor in `b^±` is printed as `(y ∓ h)` instead of `(y ± h)`. With the
   printed sign, both `[J, K]` and `[K, J̄]` fail in the defining representation of `sl₃`
   (`Papers.arxiv_2308_12809.racah_bPlus_paper_counterexample`,
   `Papers.arxiv_2308_12809.racah_bMinus_paper_counterexample`). With the repaired factor
   `(y ± h)`, both Racah relations (`racah_comm_J_K`, `racah_comm_K_Jbar`), the evaluation and
   centrality of `Γ`, and Corollary 8.2 (`coro_centralizer_equiv`) hold identically.
5. **Section 8, Cubic sum identity (`rotation-su3_v2.tex:1349`, `arXiv:2308.12809v2`)**: In the
   proof of Proposition 8.1, the trailing term `- H₁` in the expression for
   `e₃₁ e₁₂ e₂₃ + e₃₂ e₂₁ e₁₃` should be `+ H₁` (the printed RHS differs from the LHS by
   `-(4/3) H₁`, proved in `Papers.arxiv_2308_12809.cubic_sum_paper_diff` and
   `Papers.arxiv_2308_12809.cubic_sum_paper_counterexample`). The repaired identity is proved in
   `Papers.arxiv_2308_12809.cubic_sum_eq`, and Proposition 8.1 holds as stated.
