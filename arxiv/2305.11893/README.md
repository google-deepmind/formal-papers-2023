# Formalization of `arXiv:2305.11893v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the (3 + 1)-dimensional nonlinear Charney–Obukhov quasi-geostrophic potential-vorticity equation for the ocean, its nonlinear flat-bottom / rigid-lid boundary conditions, the general traveling-wave Helmholtz and separation-of-variables reductions, and all nine exact separated-variable solution families.

## Source & Attribution

- **Title**: *Solutions of the (3 + 1) dimensional Charney-Obukhov equation for the ocean, Part I: case of "separation'' of variables*
- **Author(s)**: V. A. Goloveshkin, A. G. Kudryavtsev, N. N. Myagkov
- **Source**: https://arxiv.org/abs/2305.11893 (`arXiv:2305.11893v1`, submitted 2023-05-12)
- **Copyright**: Copyright © 2023 V. A. Goloveshkin, A. G. Kudryavtsev, N. N. Myagkov.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided without warranties (see Section 5 of CC BY 4.0).
- **Modifications**: AI-generated Lean 4 formalization adapted from the source preprint; no endorsement by the original authors is implied.

## Formalization Notes

None.

## Scope & Coverage

- All compiled equations and solution formulas in V. A. Goloveshkin, A. G. Kudryavtsev, and N. N. Myagkov, *Solutions of the (3 + 1) dimensional Charney-Obukhov equation for the ocean, Part I: case of "separation'' of variables* (`arXiv:2305.11893v1`, `\eqref{eq1}`–`\eqref{eq32}`) verify in Lean 4 under the standard tacit well-definedness conditions (nonzero depth $H \neq 0$, integer mode $n \ge 1$, nonzero parameter $K \neq 0$, nonzero vertical wavenumber $k_z \neq 0$ for Solutions 6 and 9, and non-vanishing denominators in the boundary-condition constants $M$).
- All declarations live strictly inside `namespace Papers.arxiv_2305_11893` on canonical Euclidean (`EuclideanSpace ℝ (Fin 2)`, `EuclideanSpace ℝ (Fin 3)`), coordinate-derivative (`TauCeti.coordinateDeriv`), slab-splitting (`TauCeti.PDE.slabJoin`), and elliptic Helmholtz regularity (`Elasticity.IsWeakHelmholtzOn`, `AnalyticOnNhd`) carriers.
- The (3 + 1)-dimensional nonlinear Charney–Obukhov equation (`\eqref{eq1}`) and flat-bottom ($z = 0$) / rigid-lid ($z = H$) nonlinear boundary condition operator (`\eqref{eq2}`), proved equivalent at $C^3$ points to the 3D Laplacian potential-vorticity transport form (`charneyObukhovOp_eq_qgpv_transport`).
- Automatic Petrowsky real-analyticity and $C^\infty$ regularity upgrade for classical $C^2$ planar Helmholtz modes (`IsPlanarHelmholtzOn.analyticOnNhd`, `IsPlanarHelmholtzOn.contDiffOn_top`), so all separated solutions require only $C^2$ regularity on the horizontal wave profile $F$.
- General 3D traveling-wave Helmholtz reduction (`charneyObukhovOp_travelingWaveStreamFun`, `isCharneyObukhovSolOn_travelingWaveStreamFun`, `isCharneyObukhovSolOn_travelingWaveStreamFun_sum`), general separated-variable reduction (`\eqref{eq32}`), pure zonal-flow invariance (`isCharneyObukhovSolOn_zonalStreamFun`, `satisfiesCharneyObukhovBCOn_zonalStreamFun`), pure wave/vortex non-solution theorem (`not_isCharneyObukhovSolOn_separatedStreamFun_zero_zonal`), and finite-sum linear superposition of planar Helmholtz modes at fixed background flow (`isCharneyObukhovSolOn_separatedStreamFun_sum`, `satisfiesCharneyObukhovBCOn_separatedStreamFun_sum`).
- All nine exact separated solution families (`\eqref{eq3}`–`\eqref{eq31}`) on both global (`Set.univ`), general open traveling-wave, and physical ocean-slab (`0 \le z \le H`) domains, exact evaluation of the nonlinear boundary condition operator on each family (`\eqref{eq5}`, `\eqref{eq9}`, `\eqref{eq12}`, `\eqref{eq15}`, `\eqref{eq18}`, `\eqref{eq22}`, `\eqref{eq25}`, `\eqref{eq28}`, `\eqref{eq31}`), automatic denominator non-vanishing proofs for Solutions 5, 6, 8, and 9 (`sol5Denom_ne_zero`, `sol6Denom_ne_zero`, `sol8Denom_ne_zero`, `sol9Denom_ne_zero`), and concrete non-degenerate intended-domain witnesses (`sol1_witness`–`sol9_witness`, `sol1_oceanSlab_witness`, `travelingWave_witness`, `travelingWave_superposition_witness`, `superposition_witness`, `zonal_flow_witness`, `pure_wave_failure_witness`, and negative non-tautology checks).

## Module Architecture

| Module | Contents | Source (`main.tex`, `arXiv:2305.11893v1`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_11893/` | Root umbrella re-exporting all modules | Overview (`\eqref{eq1}`–`\eqref{eq32}`) |
| `Papers/arxiv_2305_11893/Defs.lean` | Core PDE & BC operators, classical solution/BC predicates, domains, ansätze | `\eqref{eq1}`–`\eqref{eq2}`, `\eqref{eq32}` |
| `Papers/arxiv_2305_11893/QGPVTransport.lean` | 3D Laplacian QGPV transport equivalence, traveling-wave openness, shift invariance | `\eqref{eq1}`, `\eqref{eq32}` |
| `Papers/arxiv_2305_11893/PlanarHelmholtz.lean` | Petrowsky real-analyticity & $C^\infty$ upgrade, superposition, explicit modes | Intro, `\eqref{eq4}`, `\eqref{eq8}`, `\eqref{eq21}` |
| `Papers/arxiv_2305_11893/TravelingWaveHelmholtz.lean` | General 3D traveling-wave Helmholtz reduction & finite-mode superposition | Intro (line 53) |
| `Papers/arxiv_2305_11893/SeparationOfVariables.lean` | Separated-variable PDE/BC reduction, zonal flows, pure-wave non-solutions, superposition | Intro (lines 52–53), `\eqref{eq32}` |
| `Papers/arxiv_2305_11893/TrigSolutions.lean` | Trigonometric vertical/zonal families (Solutions 1, 2, 3) | `\eqref{eq3}`–`\eqref{eq12}` (lines 95–179) |
| `Papers/arxiv_2305_11893/MixedSinhSolutions.lean` | Mixed sinh-vertical families (Solutions 4, 5) and `sol5Denom_ne_zero` | `\eqref{eq13}`–`\eqref{eq18}` (lines 181–254) |
| `Papers/arxiv_2305_11893/MixedCoshSolutions.lean` | Mixed cosh-vertical families (Solutions 7, 8) and `sol8Denom_ne_zero` | `\eqref{eq23}`–`\eqref{eq28}` (lines 289–347) |
| `Papers/arxiv_2305_11893/DegenerateSolutions.lean` | Degenerate ($K = 0$) quadratic-flow families (Solutions 6, 9) and non-vanishing | `\eqref{eq19}`–`\eqref{eq22}`, `\eqref{eq29}`–`\eqref{eq31}` |
| `Papers/arxiv_2305_11893/Witnesses.lean` | Non-degenerate global and ocean-slab witnesses for Solutions 1–9, 3D/separated superposition, zonal flow, pure-wave failure, and negative checks | Intro, `\eqref{eq1}`–`\eqref{eq32}` |
