# Horizon Fluxes of Binary Black Holes in Eccentric Orbits (`arXiv:2305.03771v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sayak Datta, *Horizon fluxes of binary black holes in eccentric orbits* (`arXiv:2305.03771v2`).

## Source & Attribution

- **Title**: *Horizon fluxes of binary black holes in eccentric orbits*
- **Author(s)**: Sayak Datta
- **Copyright**: Copyright © 2023 Sayak Datta (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03771 (`arXiv:2305.03771v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Organization

Every definition, identity, asymptotic expansion, orbital average, ODE perturbation result, and qualitative monotonicity/ordering property from Sections 2–6 and Figure 1 (`ScaleFactor.pdf`) of `arXiv:2305.03771v2` is formalized inside `namespace Papers.arxiv_2305_03771` and re-exported by `Papers/arxiv_2305_03771/`.

General textbook Kepler orbital time-averaging and closed-form inverse-power cosine integrals
$$I_k(e) = \frac{1}{2\pi}\int_0^{2\pi} (1 - e \cos u)^{-k}\,\mathrm{d}u \qquad (k = 1, \dots, 9)$$
are formalized in the reusable library module `PaperLib.Dynamics.Kepler.OrbitalAveraging` (`Dynamics.keplerOrbitalAvg`, `Dynamics.keplerInvCosAvg`).

| Module | Paper Scope | Key Formalized Contents |
|---|---|---|
| `PaperLib.Dynamics.Kepler.OrbitalAveraging` | Section 4A (`main.tex:205–208`) | Orbital time-averaging functional `Dynamics.keplerOrbitalAvg`, inverse-power averages `Dynamics.keplerInvCosAvg` for $k = 1, \dots, 9$, recurrence, positivity, continuity, and circular limit $e \to 0$. |
| `Papers.arxiv_2305_03771.TidalMoments` | Sections 2, 3, and 4 (`main.tex:85–191`) | Planar orthonormal triad $(\mathbf{n}, \boldsymbol{\Phi}, \mathbf{l})$, symmetric trace-free tensors `stfProd`, 1.5PN barycentric tidal moments $\mathcal{E}_{ab}, \mathcal{B}_{ab}$, 1.5PN harmonic-gauge quasi-Keplerian orbit $(r, \dot{r}, \dot{\phi}, \dot{u})$, radial-to-azimuthal frequency relation $\xi/\xi_\phi$, black-hole frame transformation $(\bar{t}, \mathcal{N}_{ab}, \dot{A}, \Omega, \bar{\phi})$, and leading-order `IsBigO` estimates as $\xi \to 0^+$. |
| `Papers.arxiv_2305_03771.EccentricityPerturbation` | Section 5 (`main.tex:299–358`) | General perturbative ODE analysis for $e_t' = e_t f_1 + e_t^3 f_3 + R$ with $e_t(\xi_{\phi,0}) = e_0$: exact logarithmic integral identity, Bernoulli closed form, real Grönwall inequalities, and $\mathcal{O}(e_0^5)$ asymptotic expansion via $A, A_2, B$. |
| `Papers.arxiv_2305_03771.LeadingOrderFluxes` | Sections 3, 4A–4B, and Fig. 1 (`main.tex:146–274`) | Orbital average of $\dot{\phi}$, leading-order non-rotating mass flux $\dot{m}_1$, $\langle\dot{m}_1\rangle$, $\mathcal{M}(e_t)$; leading-order rotating angular momentum and mass fluxes $\dot{J}_1, \dot{m}_1, \langle\dot{J}_1\rangle, \langle\dot{m}_1\rangle, \mathcal{J}_\chi(e_t), \mathcal{M}_\chi(e_t)$; circular limits; strict monotonicity, ordering $1 < \mathcal{J}_\chi < \mathcal{M}_\chi < \mathcal{M}$, and high-eccentricity bounds matching Figure 1 (`ScaleFactor.pdf`); plus counterexample and repair for `main.tex:230`. |
| `Papers.arxiv_2305_03771.PostNewtonianEvolution` | Section 5 (`main.tex:288–422`) | 1.5PN radiative evolution rates $dn/dt$ and $de_t/dt$ (Arun et al. / Klein–Jetzer coefficients $\mathcal{N}_n, \mathcal{N}_1, \mathcal{N}_{\mathrm{hered}}, \varphi, \mathcal{E}_n, \mathcal{E}_1, \mathcal{E}_{\mathrm{hered}}, \varphi_e$), chain rule for $de_t/d\xi_\phi$, counterexample and repair for `main.tex:297`, and 1.5PN asymptotic derivations of $A, A_2, B$, and $AB$. |
| `Papers.arxiv_2305_03771.FluxExpansionEt` | Section 6 (`main.tex:430`) | $\mathcal{O}(e_t^6)$ Taylor expansions at fixed $\xi_\phi$ of $\xi^6\mathcal{M}$, $\xi^5\mathcal{M}_\chi$, and $\xi^4\mathcal{J}_\chi$, 1.5PN intermediate polynomials $Q_0, Q_2, Q_4$, and Newtonian/circular-orbit limits. |
| `Papers.arxiv_2305_03771.FluxExpansion` | Section 6 (`main.tex:434–481`) | Initial-eccentricity flux expansions up to $\mathcal{O}(e_0^4)$ in terms of $(e_0, \xi_\phi)$, exact 1.5PN verification of $\mathcal{M}_0, \mathcal{M}_{\chi 0}, \mathcal{J}_0, \mathcal{M}_2, \mathcal{M}_{\chi 2}, \mathcal{J}_2$, counterexamples and repaired formulas for $\mathcal{M}_4, \mathcal{M}_{\chi 4}, \mathcal{J}_4$ restoring the omitted $-B(\xi_{\phi,0})$ term (`main.tex:465–477`), and joint intended-domain non-vacuity (`intended_domain_nonvacuity`). |

## Formalization Notes

Three minor, repairable discrepancies in the compiled source (`arXiv:2305.03771v2`) were identified during formalization; in each case both the literal statement (with a formally verified counterexample under all physical hypotheses) and the sharp repaired statement (with all downstream proofs) are formalized:

1. **Spin-orientation sign factor in rotating black-hole mass rate (`main.tex:230`, `arXiv:2305.03771v2`)**:
   The mass-flux relation in Section 4B (`main.tex:230`) is written as $\dot{m}_1 = \frac{d\bar{\phi}}{d\bar{t}}\dot{J}_1$ without the spin-alignment factor $\epsilon \in \{+1, -1\}$ (where $\mathbf{s} = \epsilon \mathbf{l}$), whereas the immediately following evaluated expression (`main.tex:238`) and orbital average (`main.tex:247`) include $\epsilon$. For an anti-aligned spin ($\epsilon = -1$), the literal product equals $-\dot{m}_1 \neq \dot{m}_1$.
   - Disproof and counterexample: `Papers.arxiv_2305_03771.l230_missing_eps_antialigned`, `Papers.arxiv_2305_03771.l230_missing_eps_counterexample`, `Papers.arxiv_2305_03771.l230_missing_eps_disproof`.
   - Sharp repair ($\dot{m}_1 = \epsilon\,\frac{d\bar{\phi}}{d\bar{t}}\,\dot{J}_1$): `Papers.arxiv_2305_03771.spinningMassRate`, `Papers.arxiv_2305_03771.spinningMassRate_loElectricTidal`, and `Papers.arxiv_2305_03771.spinningMassRate_loAzimuthalRate_loSpinningInstAngMomRate`.

2. **PN frequency variable $x = \xi^{2/3}$ vs. $x = \xi_\phi^{2/3}$ in eccentricity evolution (`main.tex:297`, `arXiv:2305.03771v2`)**:
   Following the radiative evolution equations (`main.tex:291–295`), the text (`main.tex:297`) states `where $x = \xi^{2/3}$`. However, the 1.5PN evolution expressions for $A(\xi_\phi)$, $A_2(\xi_\phi)$, $B(\xi_\phi)$, and $A(\xi_\phi)B(\xi_\phi)$ (`main.tex:394–413`) correspond to the standard azimuthal PN parameter $x = \xi_\phi^{2/3}$ (as in Arun et al., 2009). Substituting the literal $x = \xi^{2/3}$ instead shifts the 1PN ($\xi_\phi^{2/3}$) coefficient of $F_1(\xi_\phi)$ by $-19/4$ (from $\frac{197}{72}\eta - \frac{2833}{2016}$ to $\frac{197}{72}\eta - \frac{12409}{2016}$), shifting $f_1(\xi_\phi)$ by $-\frac{19}{6}\xi_\phi^{-1/3}$.
   - Counterexample and asymptotic separation: `Papers.arxiv_2305_03771.l297_literal_x_differs_from_eq37`, `Papers.arxiv_2305_03771.tendsto_pnF1LiteralExact_sub_pnF1Exact`, and `Papers.arxiv_2305_03771.l297_literal_x_witness`.
   - Sharp repair ($x = \xi_\phi^{2/3}$): `Papers.arxiv_2305_03771.pnEccDerivOfAzimuthal`, `Papers.arxiv_2305_03771.pnF1Exact_sub_pnF1_isBigO`, `Papers.arxiv_2305_03771.pnF3Exact_sub_pnF3_isBigO`, `Papers.arxiv_2305_03771.eccFactorA_pnF1AntiDeriv_isBigO`, `Papers.arxiv_2305_03771.eccFactorA2_pnF1AntiDeriv_isBigO`, `Papers.arxiv_2305_03771.pnB_sub_eccFactorBSub_isBigO`, and `Papers.arxiv_2305_03771.pnA_mul_pnB_sub_pnAB_isBigO`.

3. **Omitted initial-condition term $-B(\xi_{\phi,0})$ in the $\mathcal{O}(e_0^4)$ flux coefficients (`main.tex:465–477`, `arXiv:2305.03771v2`)**:
   In substituting the perturbative eccentricity solution $e_t(\xi_\phi) = e_0 \frac{A(\xi_\phi)}{A(0)} + e_0^3 \frac{A(\xi_\phi)(B(\xi_\phi) - B(0))}{A(0)A_2(0)} + \mathcal{O}(e_0^4)$ (`main.tex:345`) into the Section 6 flux expansions, the fourth-order coefficients $\mathcal{M}_4$, $\mathcal{M}_{\chi 4}$, and $\mathcal{J}_4$ (`main.tex:465–477`) omit the initial-condition term involving $B(0) = B(\xi_{\phi,0})$. The printed formulas agree to 1.5PN order when $B(0) = 0$ (`nonSpinningM4Paper_sub_B0_zero_isBigO`, `spinningM4Paper_sub_B0_zero_isBigO`, `spinningJ4Paper_sub_B0_zero_isBigO`), but with the physical initial value $B(\xi_{\phi,0}) \neq 0$ they fail boundary consistency at $\xi_\phi = \xi_{\phi,0} \to 0^+$, converging to $87731/912$, $13641/608$, and $-655/608 < 0$ (even giving the wrong sign for $\mathcal{J}_4$) instead of the Newtonian limits $180$, $573/8$, and $105/4$.
   - Counterexamples and boundary-limit disproofs: `Papers.arxiv_2305_03771.tendsto_diagonal_M4Paper_errata`, `Papers.arxiv_2305_03771.tendsto_scaled_M4Paper_errata`, and `Papers.arxiv_2305_03771.omitted_B0_erratum_rational_witness`.
   - Sharp repairs restoring $-2\frac{B(0)}{A_2(0)}\mathcal{M}_2$ (and analogously for $\mathcal{M}_{\chi 4}$ and $\mathcal{J}_4$): `Papers.arxiv_2305_03771.nonSpinningM4Repaired`, `Papers.arxiv_2305_03771.spinningM4Repaired`, `Papers.arxiv_2305_03771.spinningJ4Repaired`, `Papers.arxiv_2305_03771.nonSpinningM4Repaired_sub_isBigO`, `Papers.arxiv_2305_03771.spinningM4Repaired_sub_isBigO`, `Papers.arxiv_2305_03771.spinningJ4Repaired_sub_isBigO`, `Papers.arxiv_2305_03771.diagonal_M4Repaired_sub_Q4_isBigO`, `Papers.arxiv_2305_03771.tendsto_diagonal_M4Repaired`, and the full ODE-consistency theorems `Papers.arxiv_2305_03771.nonSpinning_pn_ode_coeffs_sub_repaired_isBigO`, `Papers.arxiv_2305_03771.spinningMass_pn_ode_coeffs_sub_repaired_isBigO`, and `Papers.arxiv_2305_03771.spinningAngMom_pn_ode_coeffs_sub_repaired_isBigO`.
