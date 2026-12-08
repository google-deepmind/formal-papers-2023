# The Hamilton-Jacobi Analysis for Higher-Order Modified Gravity

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization, verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), of the mathematical constructions, derivations, and theorems in:

> Alberto Escalante and J. Aldair Pantoja-Gonzalez,
> *The Hamilton-Jacobi analysis for higher-order modified gravity*,
> `arXiv:2301.00787v1` (2023).

## Formalization Notes

All references below refer to `main.tex` (`arXiv:2301.00787v1`).
Each discrepancy has a compiling counterexample on explicit Schwartz test fields in
[`SourceErrata.lean`](Papers/arxiv_2301_00787/SourceErrata.lean) under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), together with the corresponding amended statement in the main formalization.

1. **Overall `1/2` factor between eqs. (3) and (4) (`main.tex` lines 60 and 68–75)**
   - **Printed formula**: Eq. (3) defines $S[h_{\mu\nu}] = -\frac{1}{2}\int_M h^{\mu\nu}(G^{\mathrm{lin}}_{\mu\nu} + C^{\mathrm{lin}}_{\mu\nu})\,d^4x$, whereas eq. (4) prints the 3+1 Lagrangian $\mathcal{L}$ without the overall $\frac{1}{2}$ factor (equivalently, $\int \mathcal{L}_{(4)}\,d^4x = 2 S[h]$). Note also line 76 defines $\epsilon^{ijk} \equiv \epsilon_{0}{}^{ijk}$ and $\mu \equiv 2\Omega$.
   - **Counterexample (`SourceErrata.lean`)**: `erratum1_action3Plus1_ne_action4D` constructs the symmetric Schwartz perturbation `erratum1Metric` and proves `action3Plus1 (muOf Ω) erratum1Metric = 2 * action4D Ω erratum1Metric` and `action3Plus1 (muOf Ω) erratum1Metric ≠ action4D Ω erratum1Metric` for every `Ω ≠ 0`.
   - **Amended form (`ActionDecomposition.lean`)**: `two_mul_action4D_eq_action3Plus1` proves `2 * action4D Ω h = action3Plus1 (muOf Ω) h`, and the first-order / Hamilton-Jacobi development consistently works with `action3Plus1`.

2. **Misprinted variable in fundamental Poisson bracket (eq. (21) in the eqs. (20)–(22) block, `main.tex` line 144)**
   - **Printed formula**: Line 144 prints $\{K_{ij}, \pi^{kl}\} = \frac{1}{2}(\delta_i^k \delta_j^l + \delta_j^k \delta_i^l)\delta^3(x - y)$, whereas $K_{ij}$ and $\pi^{kl}$ are not canonically conjugate ($\pi^{kl}$ is conjugate to $h_{kl}$, while $P^{kl}$ is conjugate to $K_{kl}$ as used in eq. (29) at line 190).
   - **Counterexample (`SourceErrata.lean`)**: `erratum2_pb_K_pi_ne_printed` proves `poissonBracketGrad (gradSmearK 0 0 realGaussian3) (gradSmearPi 0 0 realGaussian3) = 0`, whereas `poissonBracketGrad (gradSmearK 0 0 realGaussian3) (gradSmearP 0 0 realGaussian3) ≠ 0`.
   - **Amended form (`PhaseSpace.lean`)**: `pb_K_pi_eq_zero` proves $\{K_{ab}, \pi^{cd}\} = 0$, and `pb_K_P` proves $\{K_{ab}, P^{cd}\} = \frac{1}{2}(\delta_a^c\delta_b^d + \delta_b^c\delta_a^d)\delta^3(x - y)$.

3. **Index typo and `1/μ` sign in eq. (40) (`main.tex` lines 241–247, propagating to eq. (43), lines 256–267)**
   - **Printed formula**: Eq. (40) prints $(\epsilon^{ikm}\eta^{jl} + \epsilon^{jkm}\eta^{il} + \epsilon^{ilm}\eta^{jk} + \epsilon^{ilm}\eta^{ik})$, repeating $\epsilon^{ilm}$ where the fourth term should be $\epsilon^{jlm}\eta^{ik}$ so the operator is symmetric in $(i, j)$ (and $(k, l)$). In addition, with $H_8^{ij} = \pi^{ij} - 2K^{ij} + 2\eta^{ij}K^k{}_k - \frac{2}{\mu}(\epsilon^{ikl}\eta^{jm} + \epsilon^{jkl}\eta^{im})\partial_k K_{lm}$ (eq. (38)), the Stage-I generalized bracket $\{H_4^{ij}, H_8^{kl}\}^*$ carries coefficient $-\frac{1}{2\mu}$ (matching `stage2BracketOp (-μ)`) rather than $+\frac{1}{2\mu}$, which flips the overall sign of the $\frac{1}{\mu}$ Cotton terms in the inverse Green operator of eq. (43).
   - **Counterexample (`SourceErrata.lean`)**: `erratum3_printedPB48Op_not_symm_and_ne` proves `printedPB48Op μ S 1 0 ≠ printedPB48Op μ S 0 1` on the symmetric Schwartz tensor `S = symKron3 0 0 realGaussian3`, and proves `stage1BracketGrad (gradHam4 M) (gradHam8 μ N) ≠ ∑ i j, ip3 (M i j) (stage2BracketOp μ N i j)` for every `μ ≠ 0`.
   - **Amended form (`GreensInversion.lean`, `StageTwoBrackets.lean`)**: `stage2BracketOp_eq_explicit` uses the $(i \leftrightarrow j)$-symmetric fourth term $\epsilon^{jlm}\eta^{ik}$, `stage1_pb_ham4_ham8` establishes $\{H_4, H_8\}^*$ with `stage2BracketOp (-μ)`, and `stage2_pb_h_K_xi` together with `greenNumerator (-μ)` gives the exact inverted Stage-II bracket $\{h_{ij}, K_{kl}\}^{**}$.

4. **Factor `1/2` instead of `1` in eq. (55) (`main.tex` line 310)**
   - **Printed formula**: Eq. (55) prints $d\pi^{0i} = \frac{1}{2}\partial_j \pi^{ij}\,dt$, whereas evaluating $\{\pi^{0i}, H'\}^{**}\,dt$ with $H_2^{0i} = \pi^{0i}$ and $-2 h_{0j} \partial_i \pi^{ij}$ in $\mathcal{H}_0$ yields coefficient $1$ ($d\pi^{0i} = \partial_j \pi^{ij}\,dt$).
   - **Counterexample (`SourceErrata.lean`)**: `erratum4_printed_ce5_false` constructs a symmetric `PhasePoint` with `z.pi = symKron3 0 0 realGaussian3` and proves `stage2FundDiff` matches `ip3 φ (∑ j, sd3 j (z.pi 0 j))` while rejecting `(1 / 2 : ℝ) * ip3 φ (∑ j, sd3 j (z.pi 0 j))` for every `μ ≠ 0`.
   - **Amended form (`CharacteristicEquations.lean`)**: `stage2_ce5` proves $d\pi^{0i} = \partial_j \pi^{ij}\,dt$.

5. **Off-shell sign on $\eta^{ij} R_{kl}{}^{kl}$ in eq. (56) and eq. (60) ($\dot{\pi}^{ij}$) (`main.tex` lines 313–316 and 330–332)**
   - **Printed formula**: Eqs. (56) and (60) ($\dot{\pi}^{ij}$) print $-\eta^{ij} R_{kl}{}^{kl}$, whereas the off-shell variational derivative of $\mathcal{H}_0'$ ($-h_{ij} R^{ij} + \dots$) gives $+\eta^{ij} R_{kl}{}^{kl}$ (`piEomRhs`); the two signs agree only on the constraint surface $H_6^{00} = -R_{kl}{}^{kl} = 0$.
   - **Counterexample (`SourceErrata.lean`)**: `erratum5_printed_ce6_false` proves on `z.h i j = (if i = 1 ∧ j = 1 then realGaussian3 else 0)` that `stage2FundDiff` holds with `piEomRhs μ z 0 0` and fails with `printedCe6PiEomRhs z μ 0 0` for every `μ ≠ 0`.
   - **Amended form (`CharacteristicEquations.lean`)**: `piEomRhs`, `stage2_ce6`, and `stage2_time_evolution_eoms` formalize the exact off-shell expression with $+\eta^{ij} R_{kl}{}^{kl}$.

6. **Normalization, $(\mu \leftrightarrow \nu)$ symmetrization, and $\epsilon^{0\mu\lambda\gamma}$ index placement in eq. (66) (`main.tex` lines 357–360)**
   - **Printed formula**: Eq. (66) omits the overall $-\frac{1}{2}$ factor matching eq. (3) ($S[h]$), omits $(\mu \leftrightarrow \nu)$ symmetrization on $2 \partial^\mu \partial_\lambda h^{\nu\lambda}$ and on the $\frac{1}{\mu}$ Cotton term, and writes $\epsilon^{0\mu\lambda\gamma}$ instead of $\epsilon_0{}^{\mu\lambda\gamma}$ (cf. line 62).
   - **Counterexample (`SourceErrata.lean`)**: `erratum6_printedVariationL_asymm_and_ne` exhibits symmetric Schwartz perturbations `h` and `δh` and proves for every `μ ≠ 0` that `printedVariationL μ h 0 1 ≠ printedVariationL μ h 1 0` and that its pairing fails to match the Gateaux derivative of both `action4D (μ / 2)` and `action3Plus1 μ`.
   - **Amended form (`Action4D.lean`, `ActionDecomposition.lean`)**: `eomTensor4D` includes full `(α ↔ β)` symmetrization and `eps04` ($\epsilon_0{}^{\mu\lambda\gamma}$), and `hasDerivAt_action4D_eom` and `hasDerivAt_action3Plus1` establish the exact Gateaux derivatives of $S[h]$ and `action3Plus1 μ`.

7. **Missing $\partial_0$ on $\partial^i h^j{}_j$ and $1/(2\mu)$ vs $1/\mu$ in the expanded $\delta S$ formula (eq. (68), `main.tex` line 375)**
   - **Printed formula**: Line 375 prints the coefficient of $(-\partial_i \xi + \delta\omega^2_{0i} + \partial_0 \delta\omega^7_{0i})$ with $\partial^i h^j{}_j$ (omitting the time derivative $\partial_0$, i.e., $\partial^i \dot{h}^j{}_j$) and with $\frac{1}{2\mu}$ instead of $\frac{1}{\mu}$ on the Cotton bracket.
   - **Counterexample (`SourceErrata.lean`)**: `erratum7_printedDeltaSIntegrand_false` exhibits two symmetric Schwartz perturbations `hA` and `hB` and proves for every `μ ≠ 0` that `printedDeltaSIntegrand μ hA` is nonzero when paired with `ω2A` even though the true variation vanishes (`HasDerivAt ... 0 0`), and that `printedDeltaSIntegrand μ hB` disagrees (up to both signs) with the exact Gateaux derivative along `hjGaugeVar 0 ω2B 0`.
   - **Amended form (`DynamicsAndGauge.lean`)**: `variation_action3Plus1_hjGaugeVar` and `variation_action3Plus1_hjGaugeVar_iff_relationParameters` prove the exact expanded $\delta S$ identity and the gauge-invariance equivalence $\omega_2 i = -\partial_0 \omega_7 i + \partial_i \xi$.

8. **Sign on $\mu/4$ Levi-Civita $\partial_m$ terms in eq. (43) (`main.tex` lines 256–267)**
   - **Printed formula**: Eq. (43) prints $+\frac{\mu}{4}$ on the Levi-Civita $\partial_m$ terms inside $\{h_{ij}, K_{kl}\}^{**}$ (`greenNumerator μ`), matching the inverse of the inaccurate $+\frac{1}{2\mu}$ expression printed in eq. (40) (`stage2BracketOp μ`) rather than the true Stage-I bracket `stage2BracketOp (-μ)` (`stage1_pb_ham4_ham8`), whose exact Green numerator is `greenNumerator (-μ)` (carrying $-\frac{\mu}{4}$).
   - **Counterexample (`SourceErrata.lean`)**: `erratum8_printed_gb3_false` proves for every `μ ≠ 0` that `greenNumerator μ (symKron3 1 2 realGaussian3) 0 1 ≠ greenNumerator (-μ) (symKron3 1 2 realGaussian3) 0 1` and proves that on the nonzero Schwartz test function `φ := greenNumerator μ (symKron3 1 2 realGaussian3) 0 1 - greenNumerator (-μ) (symKron3 1 2 realGaussian3) 0 1`, `Stage2BracketHolds μ` holds with `greenNumerator (-μ)` and fails with the printed `greenNumerator μ`.
   - **Amended form (`GreensInversion.lean`, `StageTwoBrackets.lean`)**: `stage2_pb_h_K_xi` establishes the Stage-II generalized bracket $\{h_{ab}, K_{cd}\}^{**}$ using `greenNumerator (-μ)`.

## Source & Attribution

- **Title**: *The Hamilton-Jacobi analysis for higher-order modified gravity*
- **Author(s)**: Alberto Escalante, J. Aldair Pantoja-Gonzalez
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain
  Dedication.
- **Source**: https://arxiv.org/abs/2301.00787 (`arXiv:2301.00787v1`); arXiv gr-qc (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication
  (https://creativecommons.org/publicdomain/zero/1.0/, legal code:
  https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0
  1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Linearized perturbative setting & Schwartz carriers**: Following Section II of
  `arXiv:2301.00787v1`, metric perturbations $h_{\mu\nu}$ around the 4D Minkowski background
  $\eta_{\mu\nu}$ ($g_{\mu\nu} = \eta_{\mu\nu} + h_{\mu\nu}$) with Chern-Simons coupling $\theta = t/\Omega$
  ($\mu = 2\Omega \ne 0$) are formalized using real-valued Schwartz test fields
  `𝓢(EuclideanSpace ℝ (Fin 4), ℝ)` on 4D spacetime and `𝓢(EuclideanSpace ℝ (Fin 3), ℝ)` on 3D
  spatial Cauchy slices, reusing `TauCeti.PDE.partialDeriv`, `TauCeti.Manifold.minkowskiBilin4`,
  `SchwartzMap.gaussian`, `InnerProductSpace.laplacian`, and `CrossProduct`.
- **Upfront summary of source discrepancies (`## Formalization Notes`)**: Eight printed formula discrepancies
  in `arXiv:2301.00787v1` — covering the `1/2` normalization between eqs. (3) and (4), the
  $\{K_{ij}, \pi^{kl}\}$ vs $\{K_{ij}, P^{kl}\}$ fundamental Poisson bracket (eq. (21)), index asymmetry and `1/μ`
  sign in eq. (40), the $+\mu/4$ vs $-\mu/4$ Levi-Civita sign in eq. (43),
  the `1/2` vs `1` coefficient in eq. (55), the off-shell $-\eta^{ij} R_{kl}{}^{kl}$ sign in
  eqs. (56) and (60), missing $-1/2$ and $(\mu \leftrightarrow \nu)$ symmetrization in eq. (66),
  and missing $\partial_0$ and $1/(2\mu)$ vs $1/\mu$ in the expanded $\delta S$ formula (eq. (68) at line 375) —
  are cataloged in `## Formalization Notes`, proved false on explicit Schwartz metric/phase-space
  witnesses in [`SourceErrata.lean`](Papers/arxiv_2301_00787/SourceErrata.lean), and repaired in the main development.
- **Narrative sections**: Non-mathematical prose (Section I background survey and Section III
  discussion of future non-perturbative and quantization programs) contains no formalizable
  mathematical claims. All mathematical derivations in Section II (and the resulting conclusions in
  Section III) are formalized under standard Lean axioms (`#print axioms` reports only `propext`,
  `Classical.choice`, `Quot.sound`).

## Module Map

All declarations live strictly inside `namespace Papers.arxiv_2301_00787` and are re-exported by
[`Papers/arxiv_2301_00787/`](Papers/arxiv_2301_00787/).

- [`TensorCalculus.lean`](Papers/arxiv_2301_00787/TensorCalculus.lean) — 4D Minkowski spacetime `Spacetime4` and 3D Cauchy
  slice `Space3`, Levi-Civita tensor `eps3` and contractions, Schwartz partial derivatives with
  integration by parts, and 3D linearized Ricci/Einstein/Bianchi calculus.
- [`GreensInversion.lean`](Papers/arxiv_2301_00787/GreensInversion.lean) — Stage-II bracket operator `stage2BracketOp`,
  fourth-order denominator `xiOp` ($\Xi = -\mu^2(\nabla^2 + \mu^2)(\nabla^2 + \mu^2/4)$), Green
  numerator `greenNumerator`, two-sided operator inversion identities, and Fourier injectivity on
  symmetric 3D Schwartz tensors.
- [`Action4D.lean`](Papers/arxiv_2301_00787/Action4D.lean) — 4D linearized Einstein-Hilbert and Chern-Simons-Cotton action
  `action4D`, Gateaux variation (`eomTensor4D`), 4D contracted Bianchi identities, and linearized
  diffeomorphism invariance under `gaugeShift4`.
- [`ActionDecomposition.lean`](Papers/arxiv_2301_00787/ActionDecomposition.lean) — 3+1 decomposition of `S[h]` into
  `action3Plus1`, proving `2 * action4D Ω h = action3Plus1 (muOf Ω) h` and its Gateaux derivative.
- [`FirstOrderLagrangian.lean`](Papers/arxiv_2301_00787/FirstOrderLagrangian.lean) — Order reduction via extrinsic
  curvature `K_{ij}` and Lagrange multipliers `ψ^{ij}`, canonical momenta `π^{00} = 0`,
  `π^{0i} = 0`, `π^{ij} = ψ^{ij}`, `P^{ij} = 0`, `Λ^{ij} = 0`, and Euler-Lagrange equivalence.
- [`PhaseSpace.lean`](Papers/arxiv_2301_00787/PhaseSpace.lean) — 10-field extended phase space `PhasePoint`, Gateaux
  variational derivatives, smeared coordinate functionals, and fundamental Poisson brackets
  (including the `{K_{ij}, P^{kl}}` correction).
- [`StageOneHamiltonian.lean`](Papers/arxiv_2301_00787/StageOneHamiltonian.lean) — Primary and secondary Hamiltonians
  `H₁..H₈`, Stage-I matrix inversion eliminating `(ψ_{ij}, Λ^{kl})` into `{·, ·}^*`, canonical
  Hamiltonian `H₀`, and Ostrogradsky ghost removal `H₀ = H₀'`.
- [`StageTwoBrackets.lean`](Papers/arxiv_2301_00787/StageTwoBrackets.lean) — Stage-I fundamental differential, Frobenius
  integrability yielding `(H₆, H₇, H₈)`, null vector `v` and involutive Hamiltonian `H₉`, Stage-II
  generalized brackets `{·, ·}^{**}`, and involutive closure `dH₇ = 0`, `dH₉ = -∂_i H₇^{0i} = 0`.
- [`CharacteristicEquations.lean`](Papers/arxiv_2301_00787/CharacteristicEquations.lean) — Stage-II characteristic
  equations `CE1..CE8`, equations of motion for `(h_{ij}, π^{ij}, K_{ij})`, and physical
  degrees-of-freedom count `DOF = (1/2)(12 - 8) = 2`.
- [`SpacetimeSlicing.lean`](Papers/arxiv_2301_00787/SpacetimeSlicing.lean) — `{x₀ = t}` Cauchy-slice restriction
  `timeSlice`, induced phase-space trajectory `slicePhase`, and equivalence between
  `eomTensor4D μ h = 0` and the 3+1 Hamilton-Jacobi equations.
- [`DynamicsAndGauge.lean`](Papers/arxiv_2301_00787/DynamicsAndGauge.lean) — `dt = 0` canonical transformations,
  second-order `h_{ij}` time evolution, off-shell gauge-invariance equivalence
  `ω₂ = -∂_0 ω₇ + ∂_i ξ` identifying 4D linearized diffeomorphisms `δh_{μν} = ∂_μ ξ_ν + ∂_ν ξ_μ`,
  and joint non-vacuity witnesses on concrete nonzero Schwartz Gaussians (`jointPhaseSolution`,
  `jointSpacetimeSolution`).
- [`SourceErrata.lean`](Papers/arxiv_2301_00787/SourceErrata.lean) — Compiling Schwartz counterexamples verifying all
  eight statement and formula discrepancies documented in `## Formalization Notes`.
- `## Formalization Notes` — Detailed list of source formula discrepancies and repairs.
