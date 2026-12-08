# Approximation of Polynomials from Walsh Tail Spaces (`arXiv:2311.09021`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free, standard Lean axioms Lean 4 (`v4.36.0`, `module` system) formalization of:

> Alexandros Eskenazis and Haonan Zhang,
> *Approximation of polynomials from Walsh tail spaces*, `arXiv:2311.09021`
> (`main.tex`).

## Formalization Notes

None. Every formalizable statement in `main.tex` holds as stated
(the minor proof-only indexing typo at `main.tex:475` putting $\varphi_{0, k, n} \equiv 0$ when
$d = 1$ is handled cleanly by splitting the `d = 1` case in `cor_elemSymmPolyCube_asymptotic`).

## Source & Attribution

- **Title**: *Approximation of polynomials from Walsh tail spaces*
- **Author(s)**: Alexandros Eskenazis, Haonan Zhang
- **Copyright**: Copyright © 2023 Alexandros Eskenazis, Haonan Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09021 (`arXiv:2311.09021v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture Across Layers 1–4

- **Layer 1 (`Mathlib`) & Layer 2 (`TauCeti`)**: `MeasureTheory.Lp`, `WithLp`, `AddCircle` Haar
  integration and Chebyshev polynomials `Polynomial.Chebyshev.T`, `TauCeti.seqKFunctional`,
  `TauCeti.holmstedtTwoTopMin`, `TauCeti.hitczenko_rademacherMoment_bounds`, and
  `TauCeti.one_div_sqrt_two_mul_norm_toLp_two_le_rademacherMoment_one`.
- **Layer 3 (`PaperLib/`)**: reusable domain-agnostic infrastructure created for this paper:
  - `PaperLib.Analysis.OrthogonalPolynomials.MarkovCoeff` — V. A. Markov individual coefficient
    bound and $\ell^1$ coefficient-sum growth for polynomials on $[-1, 1]$.
  - `PaperLib.Analysis.Interpolation.SequenceCouple` — finite `PiLp` sequence couples, K-/J-functional
    duality, Holmstedt $(1,2)$ and $(2,\infty)$ formulas, and `sSup` dual norm characterizations.
  - `PaperLib.Analysis.BanachLocalTheory.BleiMixedNorm` — mixed-norm Minkowski and Blei
    multilinear inequalities.
  - `PaperLib.Analysis.BanachLocalTheory.Hitczenko` — Hitczenko's $L^p$ Rademacher sum norm
    equivalence (`hitczenko_rademacherMoment_bounds`).
  - `PaperLib.Analysis.BooleanFunction.ChebyshevFourierGrowth` — quantitative $O_k(1/n)$
    Fourier level convergence of $T_k(S_n(x)/n)$ (Iyer–Rao–Reis–Rothvoss–Yehudayoff Lemma 27).
  - `PaperLib.Analysis.BooleanFunction.FigielProjection` — Figiel's $L^\infty$ Rademacher
    projection inequalities.
  - `PaperLib.Analysis.BooleanFunction.BohnenblustHille` — discrete Bohnenblust–Hille
    inequality on $(\mathrm{Fin}\,n \to \mathrm{Bool}) \to \mathbb{R}$ and Kahane–Salem–Zygmund
    exponent optimality.
- **Layer 4 (`Papers/arxiv_2311_09021/` & `Papers/arxiv_2311_09021/`)**:
  - `Defs.lean`: Walsh spectral band/low/tail/mid subspaces, `cubeELpNorm`, `cubeLpLinearEquiv`,
    `tailInfDist`, unified Hahn–Banach tail-distance attainment and duality, `momentCompConst`,
    `fourierVec`, `elemSymmPolyCube`, and `Fin 3 → Bool` witnesses.
  - `DualityAndHitczenko.lean`: dual moment comparison (`prop:dual-mom`, `eq:dual-mom`), reverse
    duality, degree-$0$ identity (`main.tex:152`), $L^r$ Rademacher sum estimate (`main.tex:163–166`),
    dual Hitczenko formula (`thm:dual-hit`), Holmstedt $(2,\infty)$ formula (`eq:ele`), and active
    `Fin 3 → Bool` witnesses.
  - `Oleszkiewicz.lean`: constructive Jackson–Chebyshev sign-approximating polynomials (`exists_ole_poly`),
    Oleszkiewicz's $L^1$ tail-distance inequality (`eq:ole`, `eq:ole0`), dual $L^\infty$
    equivalence (`Remark 3`), and active `Fin 4 → Bool` and `Fin 3 → Bool` witnesses.
  - `GeneralPolynomials.lean`: Figiel projection bounds (`prop:figiel`, `eq:figiel0`, `eq:figiel`),
    discrete Bohnenblust–Hille and exponent optimality (`eq:bh`), dual intersection estimate
    (`lem:dual-main`), main tail-approximation theorem (`thm:main`, `eq:main`) with explicit
    $C_d = e\,B_d$, dual Bohnenblust–Hille (`eq:dual-bh`) with least-constant optimality, and active
    `Fin 3`/`Fin 4` joint non-vacuity witnesses.
  - `SymmetricPolynomials.lean`: symmetric polynomials `symmPolyCube`, symmetric upper bound
    (`thm:symmetric`, `eq:sym`), asymptotic sharpness for elementary symmetric polynomials (`cor`,
    `eq:cor`), and active `Fin 4 → Bool` witnesses.

## Source Correspondence

| Source (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| `eq:mom` (`137–140`) | `BooleanFunction.WalshTail.momentCompConst`, `HasFourierDegreeLE.cubeELpNorm_le_momentCompConst` |
| `prop:dual-mom`, `eq:dual-mom` (`144–150`, `242–252`) | `tailInfDist_le_momentCompConst_mul`, `momentCompConst_le_of_forall_tailInfDist`, `momentCompConst_eq_sInf_tailInfDist`, `forall_cubeELpNorm_le_iff_forall_tailInfDist_le`, `tailInfDist_dual_reverse` |
| Degree-$0$ remark (`152`) | `tailInfDist_zero_eq_abs_cubeExpect`, `momentCompConst_zero` |
| `thm:dual-hit` (`154–159`, `256–282`) | `dualHitczenkoExpr`, `dual_hitczenko_bounds` |
| $L^r$ Rademacher remark (`163–166`) | `tailInfDist_rademacherSum_two`, `tailInfDist_rademacherSum_equiv` |
| `eq:ole0` (`167–170`) | `oleszkiewicz_rademacherSum_equiv` |
| `eq:ole` (`173–176`) | `oleszkiewicz_tailInfDist_equiv`, `oleszkiewicz_seqKFunctional_equiv`, `tailInfDist_rademacherLin_le_seqKFunctional` |
| `eq:ele` (`181–185`) | `holmstedtTwoTop_equiv_seqKFunctional`, `seqKFunctional_two_top_comp_equiv` |
| `thm:main`, `eq:main`, `rem:d` (`188–194`, `356–395`) | `tailInfDist_le_seqKFunctional_main`, `tailInfDist_le_seqKFunctional_explicit`, `tailInfDist_le_seqKFunctional_sigma` |
| `eq:bh` (`285–288`) | `bohnenblustHille_polynomial_ineq`, `bohnenblustHille_sum_ineq`, `bohnenblustHille_exponent_optimal` |
| `prop:figiel`, `eq:figiel0`, `eq:figiel` (`319–331`) | `figiel_fourierLevelProj_norm_le`, `figiel_fourierTruncProj_norm_le`, `abs_chebyshevTildeCoeff_le_factorial` |
| `lem:dual-main` (`335–352`) | `lem_dual_main`, `sigmaFigielBH` |
| `eq:dual-bh` (`290–311`, `397–402`) | `tailInfDist_le_discreteBohnenblustHille_mul`, `discreteBohnenblustHilleConst_le_of_forall_tailInfDist` |
| Remark 3 (`404–410`) | `oleszkiewicz_dual_equiv` |
| `thm:symmetric`, `eq:sym` (`208–217`, `414–428`) | `symmPolyCube`, `tailInfDist_symmPolyCube_le`, `tailInfDist_elemSymmPolyCube_le` |
| `cor`, `eq:cor` (`221–227`, `432–498`) | `chebAlternatingSymmPoly`, `cor_elemSymmPolyCube_asymptotic` |
