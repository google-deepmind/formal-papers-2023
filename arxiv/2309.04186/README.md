# The Prime Geodesic Theorem in Arithmetic Progressions (`arXiv:2309.04186`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization (with standard axioms) of:

> Dimitrios Chatzakos, Gergely Harcos, and Ikuya Kaneko,
> *The Prime Geodesic Theorem in Arithmetic Progressions*,
> [arXiv:2309.04186v1](https://arxiv.org/abs/2309.04186).

## Source & Attribution

- **Title**: *The Prime Geodesic Theorem in Arithmetic Progressions*
- **Author(s)**: Dimitrios Chatzakos, Gergely Harcos, Ikuya Kaneko
- **Source**: [https://arxiv.org/abs/2309.04186](https://arxiv.org/abs/2309.04186) (latest arXiv record: [`arXiv:2309.04186v1`](https://arxiv.org/abs/2309.04186v1), 2023-09-08); DOI: [10.1093/imrn/rnae198](https://doi.org/10.1093/imrn/rnae198); Journal reference: Int. Math. Res. Not. 2024, no. 20, 13180-13190
- **Copyright**: Copyright © 2023 Dimitrios Chatzakos, Gergely Harcos, Ikuya Kaneko (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2309_04186/` and `Papers/arxiv-2309.04186/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Unconditional Instantiations

No open conjectures are assumed: every theorem parameterized by a quadratic Dirichlet $L$-function
critical-line exponent $\vartheta$ (`DirichletCharacter.IsQuadraticCriticalLineExponent θ`) is
unconditionally instantiated at the convexity exponent $\vartheta = 1 / 4$
(`DirichletCharacter.isQuadraticCriticalLineExponent_one_fourth`), yielding unconditional theorems
(`prime_geodesic_theorem_ap_unconditional` and `sum_psiGamma_legendre_unconditional`) with error
term $O_\varepsilon(x^{7/8 + \varepsilon})$ (resp. $O_{p,\varepsilon}(x^{7/8 + \varepsilon})$).

## Supporting `PaperLib` Infrastructure

1. `PaperLib.NumberTheory.QuadraticOrder.RealClassNumber`:
   - Fundamental Pell unit $\varepsilon_d$ for positive nonsquare discriminants $d$, real quadratic
     analytic class number formula, and universal narrow class number formula
     $h^+(d)\log \varepsilon_d = \sqrt{d}\,L(1, \chi_d)$ for all discriminants $d = D f^2$.
2. `PaperLib.NumberTheory.LFunctions.QuadraticConvexity`:
   - Critical-line conductor exponent predicate
     `DirichletCharacter.IsQuadraticCriticalLineExponent` and Phragmén–Lindelöf convexity bound
     `DirichletCharacter.isQuadraticCriticalLineExponent_one_fourth` ($\vartheta = 1 / 4$), proved
     under standard Lean axioms.
3. Additional `PaperLib` modules used: Estermann's composite Weil Kloosterman bound
   (`PaperLib.NumberTheory.Kloosterman.CompositeBound`) and simple-pole vertical Mellin contour
   shifting (`PaperLib.NumberTheory.ClassFieldHecke.HeckeAnalytic.ContourShift`).

## Paper Modules (`Papers.arxiv_2309_04186`)

| Module | Contents |
|:--- |:--- |
| `HyperbolicGeodesics` | `Matrix.ProjectiveSpecialLinearGroup (Fin 2) ℤ` hyperbolic conjugacy classes, positive trace, norm $N(P)$, primitive roots, $\Lambda_\Gamma(P)$, $\Psi_\Gamma(x; p, a)$, Sarnak's bijection, and Eq. (2.1). |
| `ZagierLSeries` | Canonical decomposition $\delta = D l^2$, Zagier's $L$-series $L(s, \delta)$ and $p$-removed $L^p(s, \delta)$, Euler product Eq. (2.3), multiplicativity of $\lambda_q(\delta)$, critical-line and strip bounds. |
| `ZagierKloosterman` | Soundararajan–Young Lemma 2.3 expressing $\lambda_q(t^2 - 4)$ as a Kloosterman sum average (`Int.kloostermanSum`). |
| `ElementaryEstimates` | Section 4 Legendre residue counts $(p - 3) / 2, (p - 1) / 2, 2$, geometric-series exponential sum bounds in arithmetic progressions, squarefree part, exponentially smoothed Möbius sum evaluation, and weighted partial summation. |
| `EquidistributionLambda` | Proposition 2.1 and weighted short-interval sum over $(X, X']$. |
| `SmoothedApproximation` | Reality of $L(1, \delta)$ and $L^p(1, \delta)$, Eq. (2.2), $\Psi_\Gamma^\star(x; p^n, r)$ (Eq. (2.4)), smoothed sum $\Lambda_V^p(\delta)$, and Cahen–Mellin contour shift. |
| `ShortInterval` | Proposition 2.2 (Eq. (2.5)) and Corollary 2.3 (Eq. (2.6)). |
| `PrimePowerPieces` | Section 3 exact $p$-adic reductions for non-ramified and ramified classes, valuation pieces $\Psi_\Gamma(x; p, a_0; k)$, and geometric-series coefficient identities. |
| `MainTheorem` | Section 3 piece asymptotics (Eqs. (3.1) and (3.2)), Theorem 1.1 (Eq. (1.2), Remark 1 uniformity), Corollary 1.2, unconditional $\vartheta = 1 / 4$ theorems, Remark 2 ($p = 3$), and joint intended-domain non-vacuity checks. |

## Paper-to-Lean Correspondence

| Paper Result (`arXiv:2309.04186v1`) | Lean Declaration (`namespace Papers.arxiv_2309_04186`) |
|:--- |:--- |
| Section 2, Eq. (2.1) | `psiGamma_eq_sum_LFunction_one` |
| Section 2, Eq. (2.2) | `psiGamma_eq_sum_zagierLSeries`, `psiGamma_eq_sum_zagierLSeries_complex` |
| Section 2, Eq. (2.3) | `zagierLSeries_mul_localFactor`, `zagierLSeries_one_eq_mul_zagierLSeriesRemoved` |
| Section 2, Eq. (2.4) | `psiGammaStar`, `psiGammaStar_def` |
| Proposition 2.1 | `sum_zagierCoeff_modEq_asymptotic` |
| Proposition 2.2 (Eq. (2.5)) | `psiGammaStar_sub_asymptotic` |
| Corollary 2.3 (Eq. (2.6)) | `psiGammaStar_asymptotic` |
| Section 3, Eqs. (3.1), (3.2) | `psiGammaPiece_odd_asymptotic`, `psiGammaPiece_even_asymptotic` |
| Theorem 1.1 (Eq. (1.2), Remark 1) | `prime_geodesic_theorem_ap_legendre_one`, `prime_geodesic_theorem_ap_legendre_neg_one`, `prime_geodesic_theorem_ap_legendre_zero`, `prime_geodesic_theorem_ap`, `prime_geodesic_theorem_ap_unconditional` |
| Remark 2 ($p = 3$) | `not_legendreSym_three_sq_sub_four_eq_one` |
| Corollary 1.2 | `sum_psiGamma_legendre_one`, `sum_psiGamma_legendre_neg_one`, `sum_psiGamma_legendre_zero`, `sum_psiGamma_legendre_unconditional` |

## Building

```bash
lake build
```
