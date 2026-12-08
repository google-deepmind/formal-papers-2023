# Feedback Stabilization of Tank-Liquid System with Robustness to Surface Tension

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of all definitions, lemmas, propositions, and stabilization results from *Feedback Stabilization of Tank-Liquid System with Robustness to Surface Tension* (`arXiv:2301.01688v1`).

## Source & Attribution

- **Title**: *Feedback Stabilization of Tank-Liquid System with Robustness to Surface Tension*
- **Authors**: Iasson Karafyllis, Filippos Vokos, Miroslav Krstic
- **Copyright**: Copyright © 2023 Iasson Karafyllis, Filippos Vokos, and Miroslav Krstic, retained under the Creative Commons Attribution 4.0 International license.
- **Source**: <https://arxiv.org/abs/2301.01688> (`arXiv:2301.01688v1`, 2023-01-04, `math.OC`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided as-is and without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization and `README.md` are an AI-generated adaptation derived from `arXiv:2301.01688v1` by translating its mathematical definitions, PDE-ODE classical solution framework, Lyapunov estimates, and theorem proofs into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Formalized version**: `arXiv:2301.01688v1` (`main.tex`).
- **Carriers**: The ambient state space is modeled natively as the $L^2$-product Hilbert space $\mathbb{R}^2 \times H^1(0, L) \times L^2(0, L)$ (`Papers.arxiv_2301_01688.TankAmbient`, proved isometrically isomorphic to `tankNormX` via `Papers.arxiv_2301_01688.TankParameters.norm_toTankAmbient_eq_tankNormX`). Classical solutions (`Papers.arxiv_2301_01688.TankParameters.IsTankClassicalSolution`) encode the exact mixed `ContDiffOn` / `HasDerivWithinAt` / `deriv` equations `(6)–(10)` and `(12)` on `[0, ∞) × [0, L]` and `(0, ∞) × (0, L)`.
- **Minor notation normalization & generalizations**:
  - In Theorem 1 `(35)`, the source prints $h^* \chi_{[0,1]}$ in the right-hand norm (a minor domain typo for $[0, L]$, cf. `(28)` and `(31)`); the formalization normalizes this consistently to `P.hEq` ($h^* \chi_{[0, L]}$).
  - `lemma3_dissipation_bound` (Lemma 3), `lemma4_lower_bound` (Lemma 4 `(40)`), and `lemma5_lyapV_deriv_le` (Lemma 5) generalize the paper slightly by allowing arbitrary `k : ℝ`; `lemma3_dissipation_bound` also omits `h ∈ H²(0, L)` since the curvature integral on the right-hand side of `(38)` is pointwise nonnegative.
  - Consistent with Section 5 of the source paper, existence and uniqueness of global classical solutions for arbitrary initial data are not treated; Theorem 1 applies universally to every closed-loop classical solution starting in $X_V(r)$.

## Formalization Notes

None.

## Module & Section Correspondence

| Source Reference (`main.tex`) | Formalization Module | Key Declarations |
| :--- | :--- | :--- |
| Sections 2, 3.1–3.3 (`(6)–(26)`, `(28)–(29)`, `(33)–(34)`) | [`Defs.lean`](Papers/arxiv_2301_01688/Defs.lean) | `TankParameters`, `TankAmbient`, `tankNormX`, `MemS`, `MemX`, `MemXV`, `energyE`, `energyW`, `lyapV`, `funcG`, `funcGInv`, `boundQ1`, `boundQ2`, `radius`, `theta`, `feedbackLaw`, `IsTankClassicalSolution`, `equilibrium_classicalSolution` |
| Sections 3.1–3.2, 4 (Lemma 1, Remark 1, `(27)`, `(30)`, Proposition 1) | [`StateBounds.lean`](Papers/arxiv_2301_01688/StateBounds.lean) | `lyapV_split_eq`, `lemma1_bounds`, `contDiffOn_funcG`, `remark1_boundQ1_pos`, `boundQ2_lt_Hmax_of_lt_radius`, `state_bounds_of_lt_radius`, `memX_of_memXV`, `proposition1_lyapV_le`, `exists_ambient_ball_subset_memXV` |
| Section 4 (mass conservation, regularity, uniform interior curvature bounds) | [`EnergyReg.lean`](Papers/arxiv_2301_01688/EnergyReg.lean) | `hasDerivAt_integral_h_eq_zero_of_pde`, `integral_h_eq_initial_of_pde`, `hasDerivAt_integral_h_eq_zero`, `continuousOn_energyE`, `continuousOn_energyW`, `continuousOn_lyapV`, `intervalIntegrable_iteratedDeriv_two_h_weighted` |
| Section 4 (Lemma 2, `(36)–(37)`, CLF derivative) | [`EnergyDeriv.lean`](Papers/arxiv_2301_01688/EnergyDeriv.lean) | `IsTankClassicalSolution.lemma2_energyE_deriv`, `IsTankClassicalSolution.lemma2_energyW_deriv`, `IsTankClassicalSolution.hasDerivAt_lyapV` |
| Sections 3.3, 4 (Lemmas 3–5, Theorem 1, `(35)`, `(38)–(41)`) | [`Stabilization.lean`](Papers/arxiv_2301_01688/Stabilization.lean) | `lemma3Lambda`, `lemma3_dissipation_bound`, `lemma4G1`, `lemma4G2`, `lemma4_upper_bound`, `lemma4_lower_bound`, `lemma5_lyapV_deriv_le`, `theorem1Beta`, `theorem1_stabilization`, `theorem1_stabilization_ambient` |
| Non-vacuity and intended-domain witnesses | [`Witnesses.lean`](Papers/arxiv_2301_01688/Witnesses.lean) | `sampleTankParameters`, `sample_radius_gt_half`, `sample_theta_gain_lt`, `sample_memXV`, `sample_memX`, `sample_feedbackLaw_ne_zero`, `sample_theorem1_equilibrium_witness`, `galilean_classicalSolution`, `const_xi_classicalSolution` |
| Top-level package re-export | [`Papers/arxiv_2301_01688/`](Papers/arxiv_2301_01688/) | Re-exports all modules for `arxiv-2301.01688` |
| Reusable 1D Wirtinger–Poincaré library | [`../../PaperLib/Analysis/Sobolev/IntervalWirtinger.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Sobolev/IntervalWirtinger.lean) | 1D Dirichlet and zero-mean Wirtinger–Poincaré inequalities in `TauCeti.W1p` and classical forms |
