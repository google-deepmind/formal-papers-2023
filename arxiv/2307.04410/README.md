# Formalization of Berselli–Georgiadis (2024): Energy Conservation and Inviscid Limit for 3D Euler

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Luigi C. Berselli and Stefanos Georgiadis, *"Three results on the Energy conservation for the 3D Euler equations"* (`arXiv:2307.04410`, published in *NoDEA Nonlinear Differential Equations and Applications*, DOI: `10.1007/s00030-024-00924-9`).

All definitions, intermediate analytic estimates, theorems, and non-vacuity witnesses from the compiled source (`main.tex`, lines `1–1000` up to `\end{document}`) are formalized in `namespace Papers.arxiv_2307_04410` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

None.

## Source & Attribution

- **Title**: *Three results on the Energy conservation for the 3D Euler equations*
- **Author(s)**: Luigi C. Berselli, Stefanos Georgiadis
- **Copyright**: Copyright © 2024 Luigi C. Berselli, Stefanos Georgiadis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04410 (`arXiv:2307.04410v2`); DOI: https://doi.org/10.1007/s00030-024-00924-9; NoDEA Nonlinear Differential Equations and Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

* **Canonical Carriers**: The 3-torus $\mathbb{T}^3 = (\mathbb{R}/2\pi\mathbb{Z})^3$ is modeled via `UnitAddTorus (Fin 3)` equipped with the $(2\pi)^3$-scaled Haar measure `UnitAddTorus.periodicBoxMeasure 3 (2 * Real.pi)`, vector/matrix fields via `EuclideanSpace ℝ (Fin 3)` and `EuclideanSpace ℝ (Fin 3 × Fin 3)`, the solenoidal Hilbert space $H$ as the topological closure of smooth divergence-free periodic fields in `Lp Vec3 2 μT`, Nikol'skiĭ–Besov spaces $B^\beta_{q,\infty}(\mathbb{T}^3)$ via $L^q$-modulus of continuity bounds, and Sobolev spaces $W^{1,q}(\mathbb{T}^3)$ via weak spatial gradients.
* **Theorem 1 (Besov Energy Conservation)**: Formalizes `thm:1` for weak Euler solutions in $L^{1/\alpha}(0, T; B^\beta_{2/(1-\alpha), \infty}(\mathbb{T}^3))$ with $\frac{1}{3} < \alpha < \beta < 1$, proving kinetic energy conservation both almost everywhere on $(0, T)$ and everywhere on $[0, T]$ for the canonical weakly continuous representative $\tilde{v} \in C_w([0, T]; H)$.
* **Theorem 2 (Sobolev Energy Conservation)**: Formalizes `thm:2` for weak Euler solutions in $L^r(0, T; W^{1,q}(\mathbb{T}^3))$ with $q > 2$ and $r > \frac{5q}{5q - 6}$, again establishing both a.e. and pointwise-on-$[0, T]$ energy conservation.
* **Theorem 3 (Inviscid Limit & Dissipation Decay Rates)**: Formalizes `thm:3` for families/sequences of Leray–Hopf Navier–Stokes weak solutions with vanishing viscosity $\nu_n \to 0^+$ under uniform space-time Besov or Sobolev bounds, obtaining strong $L^2((0, T) \times \mathbb{T}^3)$ and $L^p(0, T; H)$ ($1 \le p < \infty$) convergence along a subsequence to an energy-conserving weak Euler solution. Note that $v_0 \in H$ (already included in `IsLerayHopfWeakSolution`) already suffices without separately assuming $v_0 \in B^\beta_{2/(1-\alpha),\infty}(\mathbb{T}^3)$ or $v_0 \in W^{1,q}(\mathbb{T}^3)$, so the Lean theorem statements strictly generalize the paper hypotheses; non-vacuity witnesses in `ShearFlowWitness.lean` additionally verify $v_0 \in H \cap B^\beta_{2/(1-\alpha),\infty} \cap W^{1,q}$ and strict positivity of kinetic energy on the decaying periodic shear flow $v^\nu(t, x) = e^{-\nu t}(0, \sin x_0, 0)$. Section 4's quantitative viscous dissipation bounds and balanced energy-discrepancy rates ($O(\nu^{(\beta-\alpha)/(\alpha-2\alpha\beta+\beta)})$ for $\beta \le 1/2$ and $O(\nu^{(\beta-\alpha)/\beta})$ for $\beta > 1/2$) are also formalized.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_04410/` | Umbrella module re-exporting all formalization modules |
| `Papers/arxiv_2307_04410/Defs.lean` | $\mathbb{T}^3$ measure, divergence/gradient IBP, $H$, $W^{1,q}$, $B^\beta_{q,\infty}$, weak Euler & Leray–Hopf NSE defs, `shearVec3`, `shearFlowDecay` |
| `Papers/arxiv_2307_04410/Mollifier.lean` | Radial mollifiers, periodized kernels, $C^\infty$ smoothing, divergence-free preservation, weak-gradient commutation |
| `Papers/arxiv_2307_04410/MollifierLp.lean` | Kernel $L^s$ bounds, Young's inequality (`eq:conv7`), $L^q$-convergence, self-adjointness, weak-gradient uniqueness |
| `Papers/arxiv_2307_04410/MollifierEstimates.lean` | Lemma 4 (`eq:conv1`–`eq:conv7`), countable rational Besov characterization, space-time Besov measurability |
| `Papers/arxiv_2307_04410/EnergyIdentity.lean` | Constantin–E–Titi commutator (`eq:commutator-Euler`), matrix divergence IBP, mollified Euler energy identity (`energy-eq`) |
| `Papers/arxiv_2307_04410/LerayHopfIdentity.lean` | Continuous mollified Leray–Hopf trajectory and viscous energy-dissipation identity on $[0, T]$ |
| `Papers/arxiv_2307_04410/WeaklyContinuousEuler.lean` | Canonical weakly continuous representative $\tilde{v} \in C_w([0, T]; H)$ for weak Euler solutions |
| `Papers/arxiv_2307_04410/PeriodicSobolevBridge.lean` | Rellich–Kondrachov compactness $H^1(\mathbb{T}^3) \hookrightarrow L^2(\mathbb{T}^3)$ and space-time Aubin–Lions extraction |
| `Papers/arxiv_2307_04410/EnergyConservationBesov.lean` | Theorem 1 (`thm:1`) Besov energy conservation and `shearVec3` non-vacuity witness |
| `Papers/arxiv_2307_04410/EnergyConservationSobolev.lean` | Theorem 2 (`thm:2`) Sobolev energy conservation, exponent witness, and `shearVec3` non-vacuity witness |
| `Papers/arxiv_2307_04410/DissipationRates.lean` | Section 4 viscous dissipation bounds and balanced energy-discrepancy rates |
| `Papers/arxiv_2307_04410/InviscidLimitExtraction.lean` | Uniform mollifier equiconvergence, diagonal subsequence extraction in $L^2((0, T) \times \mathbb{T}^3)$, $L^\infty(0, T; H)$ limit regularity |
| `Papers/arxiv_2307_04410/InviscidLimitTransfer.lean` | Upgrade to strong $L^p(0, T; H)$ convergence ($1 \le p < \infty$), weak Euler & commutator limit transfer |
| `Papers/arxiv_2307_04410/InviscidLimit.lean` | Theorem 3 (`thm:3`) Besov and Sobolev inviscid limit theorems (sequence and family formulations) |
| `Papers/arxiv_2307_04410/ShearFlowWitness.lean` | Exact Leray–Hopf witness `shearFlowDecay`, spatial regularity of `shearVec3`, and Theorem 3 non-vacuity |

## Source Correspondence

| Compiled TeX Item | Lean 4 Declaration(s) (`Papers.arxiv_2307_04410`) |
|:--- |:--- |
| Section 2 function spaces ($H$, $W^{1,q}$, $B^\beta_{q,\infty}$) | `divFreeHSubmodule`, `MemDivFreeH`, `TorusW12`, `MemTorusW1p`, `MemTorusBesov`, `besovSeminorm`, `torusBesovNorm` |
| Definition 1 (`def:Euler-weak-solution`) | `IsWeakEulerSolution`, `ConservesKineticEnergy`, `ConservesKineticEnergyEverywhere` |
| Definition 2 (`def:LH-weak-solution`) | `IsLerayHopfWeakSolution` |
| Lemma 4 (`lem:convolution-Holder`, `eq:conv1`–`eq:conv7`) | `eLpNorm_translate_sub_le_of_memTorusBesov`, `eLpNorm_sub_periodicMollify_le_of_besov`, `exists_const_torusSpatialGrad_periodicMollify_le_of_besov`, `eLpNorm_translate_sub_le_of_memTorusW1p`, `eLpNorm_sub_periodicMollify_le_of_w1p`, `exists_const_torusSpatialGrad_periodicMollify_le`, `exists_const_torusSpatialGrad_periodicMollify_le_of_w1p`, `eLpNorm_periodicMollify_le` |
| Commutator (`eq:commutator-Euler`) & `energy-eq` | `cetRemainder`, `cet_commutator_eq`, `exists_continuous_mollified_euler_rep`, `exists_weaklyContinuous_euler_rep` |
| Theorem 1 (`thm:1`) | `euler_energy_conservation_besov`, `euler_energy_conservation_besov_shearVec3` |
| Theorem 2 (`thm:2`) | `exists_sobolev_holder_exponent`, `euler_energy_conservation_sobolev`, `euler_energy_conservation_sobolev_shearVec3` |
| Theorem 3 (`thm:3`) | `inviscid_limit_besov`, `inviscid_limit_besov_family`, `inviscid_limit_sobolev`, `inviscid_limit_sobolev_family`, `inviscid_limit_besov_shearFlowDecay`, `inviscid_limit_sobolev_shearFlowDecay` |
| Section 4 dissipation & balanced discrepancy rates | `mollified_dissipation_le_of_besov_le_half`, `mollified_dissipation_le_of_besov_half_lt`, `lerayHopf_mollified_energy_discrepancy_rate_low`, `lerayHopf_mollified_energy_discrepancy_rate_high` |
