# Energy Decay for Wave Equations with a Potential and a Localized Damping (`arXiv:2302.08114`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Energy decay for wave equations with a potential and a localized damping*
- **Author(s)**: Ryo Ikehata, Xiaoyan Li
- **Copyright**: Copyright © 2024 Ryo Ikehata, Xiaoyan Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.08114 (`arXiv:2302.08114v1`); DOI: https://doi.org/10.1007/s00030-023-00906-3; NoDEA Nonlinear Differential Equations and Applications (Rank #174)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the active compiled text
(`main.tex`, Sections 1–3) of Ikehata and Li's paper on the 1-D
damped wave equation with potential:
$$u_{tt} - u_{xx} + V(x) u + a(x) u_t = 0 \quad (t > 0,\ x \in \mathbb{R})$$
and its semilinear counterpart with power source $|u|^p$:
$$u_{tt} - u_{xx} + V(x) u + a(x) u_t = |u|^p \quad (t > 0,\ x \in \mathbb{R}).$$

All definitions, intermediate lemmas, propositions, theorems, remarks, and concrete potential
examples are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
only, using canonical Sobolev (`TauCeti.W1p`, `TauCeti.Wkp`), Bochner-Lebesgue (`MeasureTheory.Lp`),
and strongly continuous contraction semigroup (`TauCeti.StronglyContinuousSemigroup`) carriers.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2302_08114/` | Root umbrella module re-exporting all 17 paper modules |
| `Papers/arxiv_2302_08114/Defs.lean` | Hypotheses `(A.1)`–`(A.2)`, `(V.1)`–`(V.2)`, `(B.1)`–`(B.2)`, `p*(β)`, energy norms, and non-degenerate witnesses |
| `Papers/arxiv_2302_08114/WeightedL2.lean` | Weighted space `L²_{V⁻¹}(ℝ)` (`MemWeightedL2`), `‖(V + a)⁻¹/² ·‖_{L²}`, and integrability bounds |
| `Papers/arxiv_2302_08114/Examples.lean` | Verification of `(V.1)`–`(V.2)` for Example 1 (`V(x) = 2 V₀ / L^β - (V₀ / L^{2β}) |x|^β` on `|x| ≤ L`, `V₀ |x|^{-β}` outside) and Example 2 (`V(x) = V₀ e^{-ν x²}`) |
| `Papers/arxiv_2302_08114/Poincare.lean` | Modified Poincaré inequality on `[-L, L]` (`Lemma 2.2`) and endpoint minimum bound for `V` under `(V.2)` |
| `Papers/arxiv_2302_08114/MultiplierIBP.lean` | Integration-by-parts identities on `H¹(ℝ)` and `H²(ℝ)` for multiplier estimates |
| `Papers/arxiv_2302_08114/WeightedApprox.lean` | Smooth cutoff approximation in `H²(ℝ)` preserving `L²_{V⁻¹}(ℝ)` convergence |
| `Papers/arxiv_2302_08114/Density.lean` | Density of `H²(ℝ) ∩ L²_{V⁻¹}(ℝ)` in `H¹(ℝ) ∩ L²_{V⁻¹}(ℝ)` and `H¹(ℝ)` in `L²(ℝ) ∩ L²_{V⁻¹}(ℝ)` |
| `Papers/arxiv_2302_08114/WavePhase.lean` | Phase space `X = H¹(ℝ) × L²(ℝ)` (`WavePhase`), inner product, and norm equivalence with `‖·‖_E` |
| `Papers/arxiv_2302_08114/Semigroup.lean` | Damped wave generator `A`, m-dissipativity, contraction semigroup `e^{tA}`, and strong/mild solution regularity |
| `Papers/arxiv_2302_08114/Translation.lean` | Spatial translation semigroup / shift operators on `H¹(ℝ)` and `L²(ℝ)` |
| `Papers/arxiv_2302_08114/DAlembert.lean` | 1-D d'Alembert representation on `ℝ` and on the exterior light cone `|x| > R + t` |
| `Papers/arxiv_2302_08114/FiniteSpeed.lean` | Exterior energy flux monotonicity and finite speed of propagation for linear mild solutions |
| `Papers/arxiv_2302_08114/EnergyIdentities.lean` | Local `L²` bound (`Lemma 2.1`), energy/virial identities (`(2.2)`–`(2.3)`), Nakao multiplier identity (`(2.4)`), and Lyapunov estimates (`Lemma 2.3`, `Lemma 2.4`) |
| `Papers/arxiv_2302_08114/WeightedIdentities.lean` | Morawetz `L²` and localized damping bound (`Lemma 2.5`) |
| `Papers/arxiv_2302_08114/LinearDecay.lean` | Main linear decay theorem (`Theorem 1.1`), total energy decay (`Proposition 2.1`), local `L²({|x| ≤ L})` decay (`Proposition 2.2`), `Remark 2.1`, and Examples 1–2 |
| `Papers/arxiv_2302_08114/SemilinearLocal.lean` | Convolution decay (`Lemma 3.1`), Nemytskii nonlinearity `|u|^p`, local mild well-posedness, and semilinear finite speed of propagation |
| `Papers/arxiv_2302_08114/SemilinearGlobal.lean` | Global small-data existence, uniqueness, regularity, and algebraic energy decay (`Theorem 3.1`) plus existential-threshold `Theorem 1.1` |

## Paper-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2302_08114`:

| Paper Item | Lean Declaration(s) |
|:--- |:--- |
| Hypotheses `(A.1)` and `(A.2)` | `IsBC`, `IsDampingA1`, `IsDampingA2`, `nondegenerateDampingWitness` |
| Hypotheses `(V.1)` and `(V.2)` | `IsPotentialV1`, `IsPotentialV2`, `nondegeneratePotentialWitness` |
| Energy `E(t)`, `‖·‖_E`, `I₀`, `L²_{V⁻¹}` | `totalEnergy`, `energyNorm`, `initialDataNorm`, `invSqrtPotNorm`, `MemWeightedL2` |
| **Theorem 1.1** (Linear decay & `L²` boundedness) | `theorem1_1`, `theorem1_1_of_mu`, `theorem1_1_exists_threshold` |
| **Example 1** (`V(x) = 2 V₀ / L^β - (V₀ / L^{2β}) |x|^β` on `|x| ≤ L`, `V₀ |x|^{-β}` outside) | `exampleOnePotential`, `isPotentialV1_exampleOnePotential`, `isPotentialV2_exampleOnePotential`, `theorem1_1_exampleOnePotential` |
| **Example 2** (`V(x) = V₀ e^{-ν x²}`) | `exampleTwoPotential`, `isPotentialV1_exampleTwoPotential`, `isPotentialV2_exampleTwoPotential`, `theorem1_1_exampleTwoPotential` |
| Contraction semigroup & mild/strong solutions | `waveSemigroup`, `waveGenerator`, `IsLinearWaveStrong`, `IsLinearWaveMild` |
| **Lemma 2.1** (Local `L²({|x| ≤ L})` bound by `2 / V_L · E_u(t)`) | `localized_L2_le_two_div_min_energy` |
| **Lemma 2.2** (Modified Poincaré inequality on `[-L, L]`) | `poincare_localized_Icc`, `poincare_localized_Icc_sq` |
| Energy/virial identities `(2.2)`–`(2.3)` & multiplier IBP `(2.4)` | `energy_dissipation_identity`, `virial_identity_deriv`, `nakao_multiplier_identity_deriv` |
| **Lemma 2.3** & **Lemma 2.4** (Lyapunov functional `G_k(t)` bounds) | `lyapunov_functional_integral_bound`, `lyapunov_functional_nonneg_of_large` |
| **Lemma 2.5** (Morawetz `L²` & localized damping bound) | `morawetz_L2_and_damping_bound` |
| **Proposition 2.1** (Total energy decay `(1 + t) E_u(t) ≤ C I₀²`) | `proposition2_1` |
| **Proposition 2.2** (Local `L²({|x| ≤ L})` decay `(1 + t) ∫_{|x| ≤ L} u² ≤ C I₀²` for smooth data) | `proposition2_2` |
| **Remark 2.1** (Extension of Proposition 2.2 to weak solutions in `(H¹(ℝ) ∩ L²(ℝ, w)) × L²(ℝ, w)`) | `remark2_1_local_energy_decay` |
| Hypotheses `(B.1)`, `(B.2)`, and `p*(β)` | `IsCompactlySupportedData`, `pStar`, `pStar_def` |
| **Lemma 3.1** (Convolution decay estimate) | `convolution_decay_rpow_le` |
| Nemytskii operator `|u|^p` & local mild well-posedness | `nemytskiiPower`, `norm_nemytskiiPower_le_gagliardoNirenberg`, `IsSemilinearWaveMild`, `IsGlobalSemilinearWaveMild`, `exists_local_isSemilinearWaveMild`, `isCompactlySupportedData_of_isSemilinearWaveMild` |
| **Theorem 3.1** (Global small-data existence & decay) | `theorem3_1`, `theorem3_1_nondegenerate_witness` |
