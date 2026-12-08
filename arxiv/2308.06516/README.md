# Runge–Kutta Methods Determined from Extended Phase Space Methods for Hamiltonian Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Robert I McLachlan, *"Runge--Kutta methods determined from extended phase space methods for Hamiltonian systems"*, [`arXiv:2308.06516v1`](https://arxiv.org/abs/2308.06516).

## Scope

- **Formalized version**: `arXiv:2308.06516v1` (`extendedrk.tex`).
- **Coverage**: Every definition, proposition, corollary, explicit Butcher tableau, and order/sharpness calculation in Sections 1–3 of `extendedrk.tex` is formalized in `Papers.arxiv_2308_06516`, built on reusable numerical integration carriers in `PaperLib/NumericalAnalysis/`.

## Repository Structure

### Paper Modules (`Papers/arxiv_2308_06516/`)

- [`Papers/arxiv_2308_06516/`](Papers/arxiv_2308_06516/): Top-level re-export module for `Papers.arxiv_2308_06516`.
- [`ExtendedRKCore.lean`](Papers/arxiv_2308_06516/ExtendedRKCore.lean): Definition 1 (`ExtendedRKTableau`, `HasFullRankConstraints`, `IsStageSlopeSolution`, `IsExtendedStep`), auxiliary-slope elimination to `ButcherTableau s` (`toButcherTableau`, `isExtendedStep_iff_butcherTableau`), Banach-space smooth local step solvability (`exists_contDiffAt_localExtendedStep`), and Proposition 2 on Munthe-Kaas affine equivariance (`IsStageSlopeSolution.map_affine`, `IsExtendedStep.map_affine`, `toButcherTableau_rkStep_map_affine`).
- [`ExtendedRKSymplectic.lean`](Papers/arxiv_2308_06516/ExtendedRKSymplectic.lean): Proposition 3 on conservation of symmetric bilinear quadratic invariants (`bilinear_stepOut_sub_self`, `preserves_quadratic_of_nullspace_symplecticMatrix`), preservation of constant symplectic forms (`omega_fderiv_stepOut_of_nullspace_symplecticMatrix`), exact equivalence between $V^\top M V = 0$ and `ButcherTableau.IsSymplecticTableau` (`toButcherTableau_isSymplecticTableau_iff_nullspace_symplecticMatrix`), and unconditional local symplectic step existence on Banach spaces (`eventually_omega_fderiv_localExtendedStep`).
- [`DuplicatedHamiltonian.lean`](Papers/arxiv_2308_06516/DuplicatedHamiltonian.lean): Pihajoki's extended phase space Hamiltonian flows (`hamiltonianVectorField`, `extendedPhaseFlowA`, `extendedPhaseFlowB`, `extendedPhaseLeapfrog`), linear coordinate equivalence `phaseToDuplicated`, duplicated ODE system $(\dot{z}, \dot{\hat{z}}) = (f(\hat{z}), f(z))$ (`duplicatedVectorField`, `duplicatedFlowA`, `duplicatedFlowB`, `duplicatedLeapfrog`), swap conjugation, time-symmetry, second-order accuracy (`hasSmoothLocalOrderFor_duplicatedLeapfrog`), and preservation of the doubled symplectic form (`doubledSymplecticForm`, `doubledSymplecticForm_fderiv_duplicatedLeapfrog`).
- [`MidpointProjection.lean`](Papers/arxiv_2308_06516/MidpointProjection.lean): Midpoint projection $\pi(z, \hat{z}) = \frac{1}{2}(z + \hat{z})$ (`midpointProj`, `extendedPhaseMidpointProj`, `midpointProjectedStep`, `midpointRemainderStep`), explicit $(2s+1)$-stage Runge–Kutta equivalence (`midpointProjectedTableau`, `isExplicit_midpointProjectedTableau`, `midpointProjectedStep_eq_stageOut`), explicit $3 \times 3$ ($s = 1$) and $7 \times 7$ ($s = 3$) tableaus (`midpointProjectedTableau_one_entries`, `midpointProjectedTableau_three_entries`), classical orders $2, 4, 4$ (`hasSmoothLocalOrderFor_midpointProjectedStep_one`, `hasSmoothLocalOrderFor_midpointProjectedStep_yoshidaTriple`, `hasSmoothLocalOrderFor_midpointProjectedStep_suzukiFive`), and the planar harmonic oscillator order-$5$ sharpness witness (`harmonicOscillator_midpointProjectedStep_one_symplectic_defect`).
- [`MidpointPseudosymplectic.lean`](Papers/arxiv_2308_06516/MidpointPseudosymplectic.lean): Proposition 1 parts 2–3 establishing pseudosymplecticity of order $2p + 1$ (`isBigO_omega_fderiv_midpointProjectedStep`, specifically orders $k = 5, 9, 9$ for $s = 1, 3, 5$) and pseudosymmetry of order $2p + 1$ (`isBigO_midpointProjectedStep_comp_neg`, specifically orders $k = 5, 9, 9$ for $s = 1, 3, 5$).
- [`SymmetricProjection.lean`](Papers/arxiv_2308_06516/SymmetricProjection.lean): Ohsawa's symmetric projection in $(q, x, p, y)$ and $(z, \hat{z})$ coordinates (`IsExtendedPhaseSymmetricProjectionStep`, `IsDuplicatedSymmetricProjectionStep`, `isExtendedPhaseSymmetricProjectionStep_iff_duplicated`), the $s = 3$ leapfrog $(3, 4)$ extended tableau and $3 \times 3$ monoimplicit symplectic tableau (`symmetricProjectionLeapfrogExtendedTableau`, `symmetricProjectionLeapfrogReducedTableau_entries`), and Proposition 4 reducing any $s$-stage alternating composition to an $s$-stage monoimplicit symplectic Runge–Kutta tableau (`symmetricProjectionExtendedTableau`, `symmetricProjectionReducedTableau`, `isDuplicatedSymmetricProjectionStep_alternatingDuplicatedStep_iff`, `symmetricProjectionReducedTableau_weights_mul_matrix`, `symmetricProjectionReducedTableau_isMonoimplicit`, `symmetricProjectionReducedTableau_isSymplecticTableau`).
- [`SymmetricProjectionOrder.lean`](Papers/arxiv_2308_06516/SymmetricProjectionOrder.lean): Corollary 1 establishing affine symmetry preservation, quadratic invariant preservation, smooth local symplectic step existence (`symmetricProjection_preserves_affine_and_quadratic_and_symplectic`), leapfrog-to-alternating weight merging (`leapfrogToAlternatingWeights`, `alternatingDuplicatedStep_leapfrogToAlternatingWeights`), order transfer (`symmetricProjectionReducedTableau_order_of_composeStep`), and existence of monoimplicit symplectic Runge–Kutta methods of every even order $2(m + 1)$ (`exists_monoimplicit_symplectic_arbitrary_order`).

### Reusable Library Modules (`PaperLib/NumericalAnalysis/`)

- [`PaperLib/NumericalAnalysis/ButcherSeries/Monoimplicit.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/TimeIntegration/Monoimplicit.lean): Cash's monoimplicit Runge–Kutta tableaus (`ButcherTableau.IsMonoimplicit`), nilpotency and vanishing complex spectral radius of strictly lower-triangular matrices, single-stage forward-substitution reduction (`ButcherTableau.monoStageProfile`, `ButcherTableau.isStageSolution_strictLower_add_smul_vecMulVec_iff`), Banach-space smooth local stage solvability (`ButcherTableau.exists_contDiffAt_localStages`), and local symplecticity (`ButcherTableau.IsSymplecticTableau.eventually_omega_fderiv_localStep`).
- [`PaperLib/NumericalAnalysis/TimeIntegration/SymmetricComposition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/TimeIntegration/SymmetricComposition.lean): Smooth local order calculus for one-step integrators (`SymmetricComposition.HasSmoothLocalOrderFor`), even-order theorem for time-symmetric methods (`even_order_of_symmetric`), multi-stage composition (`composeStep`), Yoshida triple-jump, Suzuki five-stage, and arbitrary-order iterated Yoshida compositions (`iteratedYoshidaWeights`, `composeStep_iteratedYoshidaWeights`), and Fréchet-derivative order transfer (`isBigO_fderiv_of_isBigO_smooth`).

## Source Correspondence

| Paper Location (`extendedrk.tex`, `arXiv:2308.06516v1`) | Lean Declaration(s) |
|:--- |:--- |
| Section 1–2, Eqs. (1)–(2) (lines 55–84, 112–126) | `hamiltonianVectorField`, `extendedPhaseLeapfrog`, `phaseToDuplicated`, `duplicatedVectorField`, `duplicatedLeapfrog`, `hasSmoothLocalOrderFor_duplicatedLeapfrog`, `doubledSymplecticForm_fderiv_duplicatedLeapfrog` |
| Section 2, Proposition 1 part 1 (lines 99–106, 128–137) | `midpointProjectedTableau`, `isExplicit_midpointProjectedTableau`, `midpointProjectedStep_eq_stageOut`, `hasSmoothLocalOrderFor_midpointProjectedStep_one`, `hasSmoothLocalOrderFor_midpointProjectedStep_yoshidaTriple`, `hasSmoothLocalOrderFor_midpointProjectedStep_suzukiFive` |
| Section 2, Explicit tableaus & sharpness (lines 139–178) | `midpointProjectedTableau_one_entries`, `midpointProjectedTableau_three_entries`, `harmonicOscillator_midpointProjectedStep_one_symplectic_defect` |
| Section 2, Proposition 1 parts 2–3 (lines 107–110) | `isBigO_omega_fderiv_midpointProjectedStep`, `isBigO_omega_fderiv_midpointProjectedStep_one`, `isBigO_omega_fderiv_midpointProjectedStep_yoshidaTriple`, `isBigO_omega_fderiv_midpointProjectedStep_suzukiFive`, `isBigO_midpointProjectedStep_comp_neg`, `isBigO_midpointProjectedStep_comp_neg_one`, `isBigO_midpointProjectedStep_comp_neg_yoshidaTriple`, `isBigO_midpointProjectedStep_comp_neg_suzukiFive` |
| Section 3, Symmetric projection (lines 188–200, 256–264) | `IsExtendedPhaseSymmetricProjectionStep`, `IsDuplicatedSymmetricProjectionStep`, `isExtendedPhaseSymmetricProjectionStep_iff_duplicated` |
| Section 3, Definition 1 (lines 206–215) | `ExtendedRKTableau`, `ExtendedRKTableau.HasFullRankConstraints`, `ExtendedRKTableau.isStageSlopeSolution_iff`, `ExtendedRKTableau.isExtendedStep_iff` |
| Section 3, Proposition 2 (lines 217–225) | `ExtendedRKTableau.IsStageSlopeSolution.map_affine`, `ExtendedRKTableau.IsExtendedStep.map_affine`, `ExtendedRKTableau.toButcherTableau_rkStep_map_affine` |
| Section 3, Proposition 3 (lines 227–241) | `ExtendedRKTableau.symplecticMatrix`, `ExtendedRKTableau.preserves_quadratic_of_nullspace_symplecticMatrix`, `ExtendedRKTableau.omega_fderiv_stepOut_of_nullspace_symplecticMatrix`, `ExtendedRKTableau.toButcherTableau_isSymplecticTableau_iff_nullspace_symplecticMatrix` |
| Section 3, $s = 3$ leapfrog construction (lines 266–309) | `symmetricProjectionLeapfrogExtendedTableau`, `isDuplicatedSymmetricProjectionStep_duplicatedLeapfrog_iff`, `symmetricProjectionLeapfrogExtendedTableau_isNullspaceBasis`, `symmetricProjectionLeapfrogExtendedTableau_symplecticMatrix`, `symmetricProjectionLeapfrogReducedTableau_entries` |
| Section 3, Proposition 4 (lines 243–245, 311–339) | `symmetricProjectionExtendedTableau`, `symmetricProjectionReducedTableau`, `toButcherTableau_symmetricProjectionExtendedTableau`, `isDuplicatedSymmetricProjectionStep_alternatingDuplicatedStep_iff`, `symmetricProjectionReducedTableau_weights_mul_matrix`, `symmetricProjectionReducedTableau_isMonoimplicit`, `symmetricProjectionReducedTableau_isSymplecticTableau` |
| Section 3, Corollary 1 (lines 247–253) | `symmetricProjection_preserves_affine_and_quadratic_and_symplectic`, `symmetricProjectionReducedTableau_order_of_composeStep`, `exists_monoimplicit_symplectic_arbitrary_order` |

## Formalization Notes

The notes below record three minor typographical slips in the compiled LaTeX source `extendedrk.tex` (`arXiv:2308.06516v1`, Robert I McLachlan, *"Runge--Kutta methods determined from extended phase space methods for Hamiltonian systems"*) and records how each is handled in the formalization.

### 1. Hamiltonian Splitting Notation (`extendedrk.tex` line 69)

- **Source text**: Line 69 writes $\hat{H} = \hat{H}_A + \hat{B}_B$, whereas line 71 defines $\hat{H}_B(q, x, p, y) = H(q, y)$.
- **Clarification**: $\hat{B}_B$ is a typographical slip for $\hat{H}_B$.
- **Lean formalization**: [`DuplicatedHamiltonian.lean`](Papers/arxiv_2308_06516/DuplicatedHamiltonian.lean) formalizes the two split flows directly as `extendedPhaseFlowA` ($\exp(t X_{\hat{H}_A})$) and `extendedPhaseFlowB` ($\exp(t X_{\hat{H}_B})$).

### 2. Shift Map $S_\mu$ in Duplicated Coordinates (`extendedrk.tex` line 261)

- **Source text**: Line 261 defines $S_\mu \colon (z, \hat{z}) \mapsto (z + \mu, z - \mu)$ and writes the symmetric projection composition as $\pi \circ S_\mu \circ \Psi \circ S_\mu \circ \Delta$ (line 263).
- **Clarification**: On general off-diagonal states $(z, \hat{z}) \in \mathbb{R}^{2n}$ (needed in the second application $S_\mu \circ \Psi_h$, corresponding to step 5 $\zeta_1 := \hat{\zeta}_1 + D^\top \mu$ on line 197), the second component must be $\hat{z} - \mu$ rather than $z - \mu$, i.e., $S_\mu \colon (z, \hat{z}) \mapsto (z + \mu, \hat{z} - \mu)$. Evaluating the literal formula $(z + \mu, z - \mu)$ on the output $(z^*, \hat{z}^*)$ of $\Psi_h$ ignores $\hat{z}^*$ and yields $(z^* + \mu, z^* - \mu)$, which cannot lie on the diagonal $\Delta(\mathbb{R}^n)$ unless $\mu = 0$ (and disagrees with equation (281), $z^{**} + \mu = \hat{z}^* - \mu$).
- **Lean formalization**: [`SymmetricProjection.lean`](Papers/arxiv_2308_06516/SymmetricProjection.lean) defines `duplicatedShift μ (z, zHat) = (z + μ, zHat - μ)` and proves in `isExtendedPhaseSymmetricProjectionStep_iff_duplicated` that this agrees identically with Ohsawa's extended phase space projection (lines 191–199) under `phaseToDuplicated`.

### 3. Parity of the Last Splitting Factor in Proposition 4 (`extendedrk.tex` line 312)

- **Source text**: Line 312 writes the $s$-stage alternating composition as
  $$\Psi_h = \exp(a_s h X_{\hat{H}_B}) \exp(a_{s-1} h X_{\hat{H}_A}) \cdots \exp(a_2 h X_{\hat{H}_B}) \exp(a_1 h X_{\hat{H}_A})$$
  for general $s$.
- **Clarification**: Writing $X_{\hat{H}_B}$ on the $a_s$ factor applies only when $s$ is even; when $s$ is odd (such as the $s = 3$ leapfrog case on lines 266–272, whose third substep is $\exp(\frac{1}{2} h X_{\hat{H}_A})$), the $s$-th factor uses $X_{\hat{H}_A}$. The rest of the proof (lines 316–325) uses the strictly alternating parity (`X_{\hat{H}_A}` at odd 1-based stage indices, `X_{\hat{H}_B}` at even 1-based stage indices).
- **Lean formalization**: [`SymmetricProjection.lean`](Papers/arxiv_2308_06516/SymmetricProjection.lean) defines `alternatingFlowStep f r` using `duplicatedFlowA` for even 0-based stage indices $r$ (1-based odd stages) and `duplicatedFlowB` for odd 0-based stage indices $r$ (1-based even stages), recovering both the $s = 3$ example and the general Proposition 4 matrix $A = L + \frac{1}{4} u v^\top$ for all $s \in \mathbb{N}$.

## Source & Attribution

- **Title**: *Runge--Kutta methods determined from extended phase space methods for Hamiltonian systems*
- **Author(s)**: Robert I McLachlan
- **Copyright**: Copyright © 2023 Robert I McLachlan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06516 (`arXiv:2308.06516v1`, 2023-08-12); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), full legal text at https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`extendedrk.tex`). No endorsement by or affiliation with the original author or copyright holder is implied.
