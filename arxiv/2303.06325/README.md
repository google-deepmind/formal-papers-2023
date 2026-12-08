# Formalization of `arXiv:2303.06325v1`: Dynamics of the Infinite Discrete Nonlinear Schrödinger Equation

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below refer to the compiled LaTeX source `dynamics-of-DNLS-arxiv-v1.tex` (`arXiv:2303.06325v1`).

1. **Missing a priori spatial growth bound in `Lemma 5.1` (`lemma:uniqueness-of-solutions`, `dynamics-of-DNLS-arxiv-v1.tex:600–605`)**:
   - The paragraph at `L600` asserts that any solution of the infinite discrete nonlinear Schrödinger (DNLS) Cauchy problem starting from `ψ₀ ∈ X_{1/2}` lies in a finite `X_{1/2}` ball on every compact interval `[0, T]`, and `Lemma 5.1` (`L602–605`) omits an explicit `X_{1/2}` or `U_q` growth assumption from its hypothesis.
   - Without an a priori spatial growth condition, uniqueness fails even from `ψ₀ = 0` with the 1D standard discrete Laplacian `standardDiscreteLaplacian 1` (`λ > 0`): `Papers.arxiv_2303_06325.counterexampleField` constructs a smooth nontrivial solution from `expNegInvGlue` (`uniqueness_without_growth_counterexample`, `not_uniqueness_without_growth_bound` in `Uniqueness.lean`, under standard Lean axioms).
   - **Formalization repair**: `uniqueness_of_solutions`, `uniqueness_of_expBounded_solutions`, and their global counterparts `uniqueness_of_solutions_global` and `uniqueness_of_expBounded_solutions_global` explicitly assume local-in-time boundedness in `X_{1/2}` (or in `U_q` for some `q ∈ (0, 1/(4ℓ))`), under which the paper's second-order Duhamel iteration proof holds cleanly. Joint non-vacuity is verified by `nonVacuity_uniqueness_hypotheses`, and all downstream results (`Theorem 2.6`, `Lemma 6.1`, `Remark 6.2`, `Lemma 6.3`, `Theorem 7.3`) hold unconditionally on the canonical bounded flow `dnlsFlow`.

2. **Lipschitz growth factor `n^2` vs. `(n + 1)^2` in proof of `Lemma 5.1` (`dynamics-of-DNLS-arxiv-v1.tex:621, 628, 637, 642`)**:
   - In the proof displays (`L621`, `L628`, `L637`, `L642`), the local Lipschitz bound is written with `c n^2` and `(n (n + 1) ... (n + k))^2`, which vanishes at `n = 0`. Since `⟨x⟩^{1/2} = (1 + |x|_2^2)^{1/4} ≥ 1` on `|x|_∞ ≤ 2 n ℓ` including `n = 0`, the mathematically exact factor is `(n + 1)^2` and `((n + 1) ... (n + k))^2`, which is proved and iterated in `uniquenessLipConst`, `ballDiff_duhamel_le`, and `ballDiff_iterated_le` (`Uniqueness.lean`).

3. **Interaction range `ℓ` and dimensional constant `√d` in `Lemma 6.3` (`dynamics-of-DNLS-arxiv-v1.tex:847–875`)**:
   - The proof of `Lemma 6.3` sets `ℓ = 1` for simplicity (`L847`) and writes `(1 + |x|)^{1 - 2c} ≤ (k + 1)^{1 - 2c}` (`L850`, `L861`, `L870`) without the Euclidean-to-`ℓ^∞` dimensional factor `√d` in `⟨x⟩ ≤ 1 + √d |x|_∞` and without truncating negative exponents at `0` when `c ≥ 1/2`. `Approximation.lean` proves `uniform_cauchy_condition` for arbitrary `d ≥ 1`, finite interaction range `ℓ ≥ 1`, and all `c > 0` with step size `ℓ` and factors `(1 + √d * (k + ℓ))^{max (1 - 2c) 0}`.

4. **Power-law exponent range `c ∈ (0, 1/4)` in `Theorem 7.3(2)–(3)` (`dynamics-of-DNLS-arxiv-v1.tex:925–933, 996, 998`)**:
   - The uniform-in-`L` fourth-moment bound (`L994`) gives `sup_x ∫ |ψ(x)|^ξ dμ < ∞` for `ξ < 4` (and `ξ = 4`). Feeding `ξ < 4` into `Proposition 7.1` (`L905`, requiring `ξ > a · d` with `d = 1`) yields `a < 4`, hence `X_{1/a} = X_{1/2 - c}` almost surely for arbitrarily small `c ∈ (0, 1/4)`. By contrast, `Theorem 7.3(1)` (Gaussian initial data) holds for all `c ∈ (0, 1/2)` and is sharp at `c ≥ 1/2` (`not_ae_mem_powerLawSpace_iidComplexGaussian_of_half_le` in `GaussianInitialData.lean`).

5. **Chemical potential symbol and quartic coefficient in Section 7 (`dynamics-of-DNLS-arxiv-v1.tex:948–955, 980`)**:
   - `Definition 7.5` (`L948`) introduces the chemical potential as `ν ∈ ℝ` and then writes `μ` in `eq:def-gibbs-measure` (`L950`) and `ν_{L,β,μ}` (`L950, L953, L955`). The formalization consistently names the chemical potential parameter `nu`.
   - At `L980`, the displayed expansion of `∫ H_L(ψ) dμ` omits the factor `λ / 2` in front of `∑_x |ψ(x)|^4` (compare `eq:finite-hamiltonian` at `L263`). All conservation and fourth-moment estimates use the exact `finiteHamiltonian` (`H_L`) from `L263`.

## Source & Attribution

- **Title**: *Dynamics of the infinite discrete nonlinear Schr\"odinger equation*
- **Author(s)**: Aleksis Vuoksenmaa
- **Copyright**: Copyright © 2023 Aleksis Vuoksenmaa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06325 (`arXiv:2303.06325v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, lemmas, propositions, theorems, and remarks from the compiled preprint `arXiv:2303.06325v1` (`dynamics-of-DNLS-arxiv-v1.tex`), organized under `namespace Papers.arxiv_2303_06325`. Finite-box ODE well-posedness reuses `PaperLib.Analysis.ODE.AutonomousFlow`.

Two mathematical refinements from the source text are incorporated directly in the formalized theorems and documented in `## Formalization Notes`:
- **Growth-bound uniqueness (`Lemma 5.1`)**: The unguarded literal statement of `Lemma 5.1` (`L602–605`) without an a priori spatial growth condition is false even for `ψ₀ = 0` and the 1D standard discrete Laplacian, as shown by the smooth Tychonoff-type counterexample `Papers.arxiv_2303_06325.not_uniqueness_without_growth_bound`. Uniqueness is proved under the paper's local-in-time `X_{1/2}` (or `U_q`, `0 < q < 1/(4ℓ)`) norm bound (`uniqueness_of_solutions`, `uniqueness_of_expBounded_solutions`), with joint non-vacuity `nonVacuity_uniqueness_hypotheses`. All downstream results (`Theorem 2.6`, `Lemma 6.1`, `Remark 6.2`, `Lemma 6.3`, `Theorem 7.3`) hold unconditionally on the canonical global flow `dnlsFlow`.
- **Dimension/range generality and random-data exponents (`Lemma 6.3`, `Theorem 7.3`)**: `Lemma 6.3` (`uniform_cauchy_condition`) is proved for arbitrary dimension `d ≥ 1` and finite interaction range `ℓ ≥ 1` with explicit dimensional factor `√d`. `Theorem 7.3(1)` (`almost_sure_initial_data_gaussian`) holds for all `c ∈ (0, 1/2)` (and is shown sharp at `c ≥ 1/2` by `not_ae_mem_powerLawSpace_iidComplexGaussian_of_half_le`), while parts `(2)` and `(3)` (`almost_sure_initial_data_microcanonical`, `almost_sure_initial_data_gibbs`, and unified `almost_sure_initial_data`) hold for arbitrarily small `c ∈ (0, 1/4)`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2303_06325/`](Papers/arxiv_2303_06325/) | Umbrella module re-exporting all 12 paper modules |
| [`Defs.lean`](Papers/arxiv_2303_06325/Defs.lean) | Lattice norms, periodic box `Λ_L`, `truncPeriodic`/`embedPeriodic`, `dnlsRHS`, `dnlsSecondOrder`, `IsSolution`, `IsFiniteSolution`, `finiteParticleNumber`, `finiteHamiltonian`, `weightedSpace`, `expSpace` (`U_q`), `powerLawSpace` (`X_p`) |
| [`FiniteSystem.lean`](Papers/arxiv_2303_06325/FiniteSystem.lean) | Conservation of `N_L` and `H_L`, global well-posedness and semigroup `finiteFlow`, 1st- and 2nd-order Duhamel identities and equivalence |
| [`LocalParticleDensity.lean`](Papers/arxiv_2303_06325/LocalParticleDensity.lean) | Local particle density `Q_{ε,x}` (`Lemma 3.1`), uniform-in-`L` growth bounds in `U_q` and `X_p` |
| [`InfinitePropagation.lean`](Papers/arxiv_2303_06325/InfinitePropagation.lean) | Infinite-lattice `N_{ε,x}` control (`Remark 3.3`) and finite-horizon `X_p` propagation for `U_q`-bounded solutions |
| [`GaussianInitialData.lean`](Papers/arxiv_2303_06325/GaussianInitialData.lean) | Lanford–Lebowitz–Lieb Borel–Cantelli criterion (`Proposition 7.1`), Gaussian initial data (`Theorem 7.3(1)`), i.i.d. witness and `c ≥ 1/2` sharpness |
| [`Existence.lean`](Papers/arxiv_2303_06325/Existence.lean) | Banach space `WeightedSeq Φ`, Arzelà–Ascoli + diagonalization existence (`Lemma 4.1`), inherited `U_q`/`X_p` bounds, `C([0, T], X_Φ)` continuity (`Remark 4.2`) |
| [`Uniqueness.lean`](Papers/arxiv_2303_06325/Uniqueness.lean) | Local Lipschitz iteration, repaired `Lemma 5.1` (`uniqueness_of_solutions`, `uniqueness_of_expBounded_solutions`), Tychonoff counterexample `not_uniqueness_without_growth_bound`, and `nonVacuity_uniqueness_hypotheses` |
| [`MicrocanonicalMeasures.lean`](Papers/arxiv_2303_06325/MicrocanonicalMeasures.lean) | Torus shifts, weak cluster-point moment bounds, finite/infinite microcanonical measures (`Definition 7.4`), uniform 4th-moment bound, Dirac witness, `Theorem 7.3(2)` |
| [`GibbsMeasures.lean`](Papers/arxiv_2303_06325/GibbsMeasures.lean) | Finite-box grand canonical Gibbs weight, partition function, and normalized measure (`Definition 7.5`) |
| [`GibbsIntegrationByParts.lean`](Papers/arxiv_2303_06325/GibbsIntegrationByParts.lean) | Radial quartic integration by parts and Dyson–Schwinger even-moment identities on `Λ_L` |
| [`EquilibriumMeasures.lean`](Papers/arxiv_2303_06325/EquilibriumMeasures.lean) | Uniform-in-`L` 4th- and even-moment Gibbs bounds, Prokhorov existence of infinite Gibbs measures, `Theorem 7.3(3)`, unified `almost_sure_initial_data` (`Theorem 7.3`) |
| [`Approximation.lean`](Papers/arxiv_2303_06325/Approximation.lean) | Consecutive differences `Δ_x^L`, `Δ̄_k^L`, `d^L`, `Lemma 6.3` (`uniform_cauchy_condition`), `Lemma 6.1` (`approximation_of_limit`), `Remark 6.2`, canonical semigroup `dnlsFlow`, `Theorem 2.6` (`existence_uniqueness_approximation`), and `almost_sure_existence_uniqueness_approximation` |

## Key Theorems & Source Correspondence

- **Section 2 (`Definition 2.1`, `Assumption 2.2`, `Definitions 2.3–2.5`, `Theorem 2.6`)**: `IsSolution`, `HasInteractionRange`, `weightedSpace`, `expSpace`, `powerLawSpace`, `dnlsFlow`, `existence_uniqueness_approximation`.
- **Section 3 (`Lemma 3.1`, `Remarks 3.2–3.3`)**: `control_of_local_particle_number`, `expNorm_embedPeriodic_le`, `powerLawNorm_embedPeriodic_le`, `infinite_local_particle_number_le`.
- **Section 4 (`Lemma 4.1`, `Remark 4.2`)**: `existence_of_solutions`, `exists_isSolution_of_mem_powerLawSpace`, `exists_isSolution_continuousOn_expWeight`, `exists_isSolution_continuousOn_powerLawWeight`.
- **Section 5 (`Lemma 5.1`)**: `uniqueness_of_solutions`, `uniqueness_of_expBounded_solutions`, `uniqueness_of_solutions_global`, `uniqueness_of_expBounded_solutions_global`, `not_uniqueness_without_growth_bound`.
- **Section 6 (`Lemma 6.1`, `Remark 6.2`, `Lemma 6.3`)**: `uniform_cauchy_condition`, `approximation_of_limit`, `tendsto_finiteTruncTrajectory_of_approx`, `approximation_dnlsFlow`.
- **Section 7 (`Proposition 7.1`, `Remark 7.2`, `Theorem 7.3`, `Definitions 7.4–7.5`)**: `lanford_lebowitz_lieb`, `IsMicrocanonicalMeasure`, `IsGrandCanonicalGibbsMeasure`, `exists_isGrandCanonicalGibbsMeasure`, `almost_sure_initial_data`, `almost_sure_existence_uniqueness_approximation`.
