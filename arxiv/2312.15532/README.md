# Duality for the Multispecies Stirring Process with Open Boundaries (`arXiv:2312.15532v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Francesco Casini, Rouven Frassek, and Cristian Giardinà,
*Duality for the multispecies stirring process with open boundaries*
(`arXiv:2312.15532v1`, `main.tex`).

## Source & Attribution

- **Title**: *Duality for the multispecies stirring process with open boundaries*
- **Author(s)**: Francesco Casini, Rouven Frassek, Cristian Giardinà
- **Copyright**: Copyright © 2023 Francesco Casini, Rouven Frassek, Cristian Giardinà (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15532 (`arXiv:2312.15532v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all compiled definitions, constructions, theorems, propositions,
  corollaries, remarks, and explicit examples in `arXiv:2312.15532v1`
  (`main.tex`), from the open multispecies stirring generator and
  Lie algebraic formalism (§2) through absorbing duality (§3), DEHP matrix product ansatz and
  closed-form steady-state correlations/SSEP specialization (§4), and multi-occupancy,
  instantaneous thermalization, and reaction-diffusion extensions (§5 and Appendices A–D).
- **Discrepancy notes**: Five localized formula discrepancies in `arXiv:2312.15532v1` are repaired
  in the main statements and accompanied by compiling genuine-carrier counterexamples; see
  [Formalization Notes](#formalization-notes).

## Module Map

All modules live under `Papers/arxiv_2312_15532/` inside
`namespace Papers.arxiv_2312_15532`:

- `ProcessGenerator.lean` — §2.1–2.2: `SiteOccupation`, `StirringConfig`, edge/site/full Markov
  generators (`edgeGeneratorLinear`, `siteGeneratorLinear`, `stirringGeneratorLinear`), matrix
  generators, `Matrix.IsMarkovGenerator`, and configuration-space dimension formula.
- `ReversibleMeasures.lean` — §2.3 & Remark 1: total reservoir rates `totalReservoirRate`,
  normalized densities `reservoirDensity`, multinomial equilibrium product measure
  `reversibleMeasurePMF`, and detailed-balance reversibility conditions.
- `LieRepresentation.lean` — §2.4 & §4.1 Casimir symmetry: symmetric-representation
  $\mathfrak{gl}(N)$ generators (`siteGlGen`, `graphGlGen`), highest-weight bridge to
  `TauCeti.IsGlHighestWeightVector`, Hamiltonians (`edgeHamiltonian`, `siteHamiltonian`,
  `stirringHamiltonian`), and quadratic Casimir decomposition (`siteCasimir`,
  `edgeCoproductCasimir`, plus Formalization Notes Item 1 counterexamples).
- `MarkovErgodicity.lean` — §3.1, §3.4, §4.1, §5.1: generator-to-semigroup duality
  (`IsDualOperator`, `IsExpectationDual`), Doeblin contraction and unique NESS ergodicity
  (`existsUnique_stirringNESS`, `stirringNESS`, `tendsto_exp_stirringGeneratorMatrix_stirringNESS`),
  and finite-sector absorbing limit probabilities (`absorbingLimitProb`).
- `IntegrableChain.lean` — §2.5 & §4.4.1: integrable $\nu = 1$ open-chain state space
  `ChainConfig`, `chainHamiltonian = (stirringGeneratorMatrix)ᵀ`, and matrix-exponential
  similarity transformations `chainS1`, `chainS2`, `chainS`, `chainHPrime`, `chainHDoublePrime`.
- `DualStateSpace.lean` — §3.2, §3.4, §5: enlarged graphs `EnlargedVertex`, `DualConfig`,
  `ChainDualConfig`, finite conservation sectors `DualSector`/`ChainDualSector`/
  `ChainDualTotalSector`, falling-factorial duality kernels (`singleSiteDualityFactor`,
  `stirringDualityFunc`, `chainDualityFunc`), and `sectorJumpGenerator`.
- `AbsorbingDuality.lean` — §3.2–3.3 (Theorem 1, Remark 2): countable and finite-sector absorbing
  dual generators (`dualStirringGeneratorLinear`, `dualSectorGeneratorMatrix`), bosonic
  extra-site intertwining, `siteRevMatrix`/`siteBulkDualityMatrix`, generator/semigroup duality
  (`thm_absorbing_duality_generator`, `remark_reversible_expectation_duality`), and NESS
  absorption limit identity.
- `MatrixProductAnsatz.lean` — §4.1–4.2 & §4.4.2–4.4.3: abstract `DehpRepresentation`, linear
  dependence remark on boundary equations, explicit `Polynomial ℝ` DEHP realization
  (`polyDehpRepresentation`), closed-form ground-state vectors (`chainPsiDoublePrime`,
  `chainPsiPrime`, `chainPsi`), and `chainPsi_eq_stirringNESS`.
- `SteadyStateCorrelations.lean` — §4.3 (Theorem 2), §4.4.4–4.4.5, Equilibrium Remark, Appendix A:
  planted configurations, closed-form absorption probabilities `closedFormAbsorbProb`, Theorem 2
  correlation formula `thm_steady_state_correlations`, cylinder-marginal interpretation of
  `chainPsiPrime`, and reconstruction of `chainPsi` via `chainS1Inv`.
- `IntegrableChainDuality.lean` — §3.4 (Corollaries 1–2, $L = 2$ examples, Remark 3) & §4.4.1
  remark: $\nu = 1$ absorbing dual chain (`chainDualStirringGeneratorLinear`,
  `chainDualSectorGeneratorMatrix`), `labeledDualAbsorbProb_eq_closedFormAbsorbProb`,
  `cor_correlations_via_duality`, `cor_ness_from_correlations`, explicit $L = 2$ marginals,
  invertibility of bulk duality (`siteBulkDualityMatrixInv`,
  `remark_graph_ness_determined_by_falling_factorial_moments`), and boundary Hamiltonian remarks.
- `CorrelationExamples.lean` — §4.3.1: explicit 1-, 2-, and 3-point absorption probabilities
  (`closedFormAbsorbProb_one_*`, `closedFormAbsorbProb_two_*`, `closedFormAbsorbProb_three_*`),
  first, second, and third cumulants (`onePointDensity_eq`, `twoPointConnectedCorr_eq`,
  `threePointConnectedCorr_eq`), and Formalization Notes Item 2 counterexamples.
- `SingleSpeciesSSEP.lean` — §4.5: explicit $N = 2$ SSEP $2 \times 2$ similarity matrices,
  $m$-point correlations `ssep_correlations_eq`, closed forms for `chainPsiDoublePrime`,
  `chainPsiPrime_ssep_eq`, `chainPsi_ssep_eq`, and Formalization Notes Item 3 counterexamples.
- `MultiOccupancyChain.lean` — §5.1 & Appendix B: general $\nu \ge 1$ open-chain primal and
  absorbing dual generators, sector absorption reachability, planted correlation scaling $\nu^m$,
  single-particle Gambler's ruin system, closed-form 1-point density `multiOnePointDensity_eq`,
  integrable specialization, and Formalization Notes Item 4 counterexamples.
- `ThermalizedProcess.lean` — §5.2 & Appendix C (Proposition 1): conditional multinomial
  thermalization measure `thermalizationPMF`, `thermalizedGeneratorLinear`/matrix, absorbing dual
  `dualThermalizedGeneratorLinear`/`dualThermalizedSectorMatrix`, and Proposition 1 duality
  (`prop_thermalized_duality_generator`, `isExpectationDual_exp_thermalizedGeneratorMatrix`).
- `ReactionDiffusion.lean` — §5.3.1 & Appendix D: cyclic species shifts `speciesShiftPerm`,
  stirring-mutation/pure-mutation/full reaction-diffusion generators (`rdGeneratorLinear`,
  `rdGeneratorMatrix`), boundary density parameterization `rdBoundaryRates` and inverse
  `rdBoundaryDensityFromRates`, discrete Laplacian ODEs (`rdAverageDensity_hasDerivAt_nSpecies`,
  `rdAverageDensity_hasDerivAt_twoSpecies`), and Formalization Notes Item 5 parameter/generator counterexamples.
- `ReactionDiffusionEquilibrium.lean` — §5.3.2 & §5.3.3 bulk Lie proof: multinomial equilibrium
  reversibility (`isReversibleMeasure_rdGeneratorMatrix`), reaction-diffusion Hamiltonians
  (`rdHamiltonian_eq_transpose`), exponential coproduct symmetries, and bulk duality intertwining
  (`sum_stirringMutationEdgeHamiltonian_transpose_mul_graphBulkDualityMatrix`,
  `pureMutationSiteHamiltonian_transpose_mul_graphBulkDualityMatrix`).
- `ReactionDiffusionDuality.lean` — §5.3.3 (Proposition 2): absorbing dual generator
  `dualRdGeneratorLinear`, finite-sector matrix `dualRdSectorMatrix`, Proposition 2 generator and
  semigroup duality (`prop_rd_duality_generator`, `prop_rd_duality_generator_rdBoundaryRates`,
  `isExpectationDual_exp_rdGeneratorMatrix_dualRdSector`), $L = 2, N = 3, \nu = 2$ joint
  non-vacuity witness (`rd_joint_nonvacuity_witness`), and Formalization Notes Item 5 Proposition 2
  counterexamples.

## Verification

Verified on the frozen repository state using:
- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2312_15532`
- `lake exe axioms --module Papers.arxiv_2312_15532`

## Formalization Notes

All items below concern compiled text and formulas in `arXiv:2312.15532v1`
(`main.tex`). In every case, the main formalized statements use the
repaired identities, and compiling counterexamples on the genuine process carriers are proved under
standard Lean axioms.

### 1. Quadratic Casimir Eigenvalue and Edge Decomposition (§2.4)

- **Source location**: `main.tex:498` (prose after Eq. (2.4.15), the quadratic Casimir definition)
  and `main.tex:515` (Eq. (2.4.19), the edge Hamiltonian Casimir decomposition).
- **Printed statement**: $C |n\rangle = \nu(\nu + N) |n\rangle$ and
  $\mathcal{H}_{x,y} = \frac{1}{2}\Delta_{x,y}(C) - \nu(2\nu + N)$.
- **Mathematical discrepancy**: On a basis ket $|n\rangle$, the diagonal terms contribute
  $\sum_{A=1}^N E_{AA}^2 |n\rangle = \sum_{A=1}^N n_A^2 |n\rangle$ while the off-diagonal terms
  contribute $\sum_{A \neq B} E_{AB} E_{BA} |n\rangle = \sum_{A \neq B} n_B (n_A + 1) |n\rangle$,
  whose sum equals $\nu(\nu + N - 1)|n\rangle$ rather than $\nu(\nu + N)|n\rangle$. This $-1$
  offset propagates to $\mathcal{H}_{x,y} = \frac{1}{2}\Delta_{x,y}(C) - \nu(2\nu + N - 1)I$.
- **Lean repair & counterexamples (`LieRepresentation.lean`)**:
  - Repaired identities: `siteCasimir_eq_smul_one`, `edgeHamiltonian_eq_half_coproductCasimir_sub`.
  - Disproofs ($N = 2, \nu = 1$): `not_siteCasimir_paper_formula`,
    `not_edgeHamiltonian_paper_casimir_formula`.

### 2. Two- and Three-Point Absorption Probabilities (§4.3.1)

- **Source location**: `main.tex:1205`, `main.tex:1221`, and `main.tex:1224–1225` (with
  1-based coordinates $1 \le x_1 < x_2 < x_3 \le L$).
- **Printed statements vs. Theorem 2 (closed-form absorption probability formula in §4.3)**:
  1. `main.tex:1205` prints $\mathcal{P}_{x_1, x_2}(1, 0) = \frac{x_2(L + 1 - x_1)}{L(L + 1)}$;
     the Theorem 2 absorption probability formula evaluates to $\frac{x_2(L - x_1) + x_1}{L(L + 1)}$.
  2. `main.tex:1221` prints
     $\mathcal{P}_{x_1, x_2, x_3}(0, 1, 0) = \frac{x_1(L(1 - x_3) + x_2(x_3 - 2) + 1)}{L(L^2 - 1)}$;
     the inner signs are negated relative to $\frac{x_1(L(x_3 - 1) - x_2(x_3 - 2) - 1)}{L(L^2 - 1)}$.
  3. `main.tex:1224–1225` duplicates the $(1, 0, 0)$ formula for $\mathcal{P}_{x_1, x_2, x_3}(1, 1, 0)$
     instead of
     $\frac{(L - 1)(L - x_1)(L - x_2 + 1) - (L - x_1 - 1)(L - x_2)(L - x_3 + 1)}{L(L^2 - 1)}$.
  (The remaining two- and three-point absorption probabilities and all displayed cumulants at
  `main.tex:1212` and `main.tex:1237` match the Theorem 2 absorption probability formula verbatim.)
- **Lean repair & counterexamples (`CorrelationExamples.lean`)**:
  - Repaired identities: `closedFormAbsorbProb_two_10`, `closedFormAbsorbProb_three_010`,
    `closedFormAbsorbProb_three_110`, `sum_closedFormAbsorbProb_two_eq_one`,
    `sum_closedFormAbsorbProb_three_eq_one`.
  - Disproofs ($L = 2$, $L = 3$, $L = 4$): `not_closedFormAbsorbProb_two_10_paper`,
    `not_closedFormAbsorbProb_three_010_paper`, `not_closedFormAbsorbProb_three_110_paper`.

### 3. Single-Species SSEP ($N = 2$) Ground-State Coefficients (§4.5)

- **Source location**: `main.tex:1827` (the $\Psi'(\boldsymbol{\tau})$ formula in §4.5) and
  `main.tex:1849` (the NESS SSEP coefficient formula $\Psi(\boldsymbol{\tau})$ in §4.5).
- **Printed statement**:
  - the $\Psi'(\boldsymbol{\tau})$ formula at `main.tex:1827` prints $\beta_1^{L - q}$ (written
    $\beta^{L - q}$ for $\beta_1$) in $\Psi'(\boldsymbol{\tau})$;
  - `main.tex:1849` prints $\beta^{L - s}$, $\prod_{k=1}^q \delta_{\tau_{q_k}, 2}$ (with upper
    product limit $q$ rather than $b$), and $1 \le \ell_1 < \dots < \ell_s \le |\boldsymbol{\tau}|$
    in $\Psi(\boldsymbol{\tau})$.
- **Mathematical discrepancy**: In the general $\Psi'(\boldsymbol{\tau})$ expansion (§4.4.3)
  specialized to $N = 2$, the $\beta_1$ factor is raised to $|\boldsymbol{\tau}| - q$ in
  $\Psi'(\boldsymbol{\tau})$, and applying $S_1^{-1}$ yields $\Psi(\boldsymbol{\tau})$ with union
  size $|\boldsymbol{\tau}| + b$, factor $\prod_{k=1}^b \delta_{\tau_{q_k}, 2}$, exponent
  $\beta_1^{|\boldsymbol{\tau}| + b - s}$, and ordered subset sum
  $1 \le \ell_1 < \dots < \ell_s \le |\boldsymbol{\tau}| + b$ over the combined occupied and
  selected hole coordinates.
- **Lean repair & counterexamples (`SingleSpeciesSSEP.lean`)**:
  - Repaired identities: `chainPsiPrime_ssep_eq`, `chainPsi_ssep_eq`.
  - Disproofs ($L = 2$, strictly positive normalized rates):
    `not_chainPsiPrime_eq_ssepPsiPrimePaperFormula`, `not_chainPsi_eq_ssepPsiPaperFormula`.

### 4. Multi-Occupancy ($\nu \ge 1$) Gambler's Ruin and 1-Point NESS Density (Appendix B)

- **Source location**: `main.tex:2220–2229` (the Gambler's ruin boundary system in Appendix B and
  the resulting 1-point NESS density formula).
- **Printed statement**: Boundary equations
  $\mathcal{P}(1, \delta_a^1) = \frac{|\alpha|}{1 + |\alpha|} + \frac{1}{1 + |\alpha|}\mathcal{P}(1, \delta_a^2)$
  and $\mathcal{P}(1, \delta_a^L) = \frac{1}{1 + |\beta|}\mathcal{P}(1, \delta_a^{L-1})$, yielding
  constant $1$ instead of $\nu$ in the resulting 1-point density expression (`main.tex:2228`).
- **Mathematical discrepancy**: A single dual particle on a bulk edge swaps with any of the $\nu$
  holes at the neighboring site at total rate $\nu$ (not $1$), so the boundary absorption equations
  have transition weights $\frac{|\alpha|}{\nu + |\alpha|}$, $\frac{\nu}{\nu + |\alpha|}$, and
  $\frac{\nu}{\nu + |\beta|}$, giving
  $\mathbb{E}_{\mu_{\mathrm{NESS}}}[n_a^x] = \nu\frac{\alpha_a(|\beta|(L-x)+\nu) + \beta_a(|\alpha|(x-1)+\nu)}{|\alpha||\beta|(L-1) + \nu(|\alpha|+|\beta|)}$
  (reducing to the printed formula when $\nu = 1$).
- **Lean repair & counterexamples (`MultiOccupancyChain.lean`)**:
  - Repaired identities: `gamblersRuinSystem_multiOnePointAbsorbLeftProb`,
    `multiOnePointAbsorbLeftProb_eq`, `multiOnePointDensity_eq`.
  - Disproofs ($L = 2, N = 2, \nu = 2$): `not_gamblersRuin_left_boundary_paper`,
    `not_gamblersRuin_right_boundary_paper`, `not_multiOnePointDensity_paper_formula`.

### 5. Reaction-Diffusion Generator, Boundary Parameter Map, and Duality (§5.3)

- **Source locations**: `main.tex:2019` (the reaction-diffusion generator), `main.tex:2023` (the
  reaction-diffusion edge generator), `main.tex:2048`, `main.tex:2057, 2059`, `main.tex:2098` (the
  dual reaction-diffusion generator), `main.tex:2104`, `main.tex:2112`, `main.tex:2120`, and
  `main.tex:2124` (the cyclic-shift bulk duality relation).
- **Discrepancies and repairs**:
  1. **Generator normalization and sitewise pure mutation (`main.tex:2019, 2023, 2048`)**:
     the reaction-diffusion generator display (`main.tex:2019`) prints $\mathcal{L}_{\text{right}}^{rd}$
     on the left boundary (intended $\mathcal{L}_{\text{left}}^{rd}$); the reaction-diffusion edge
     generator display (`main.tex:2023`) includes a spurious additional $\nu$ factor on $\sigma_{11}$
     and $\sigma_{12}$ (which would produce $\nu^2$ in the average density evolution equation in
     §5.3.1), and defining pure mutation only over edges $1 \dots L - 1$ omits site $L$. The
     genuine generator uses rates $\sigma_{11}, \sigma_{12}$ on edges and sums
     $(\Upsilon - 2\nu\sigma_{12}) \mathcal{L}_x^m$ over all $x \in \{1, \dots, L\}$
     (`rdGeneratorLinear`, `rdAverageDensity_hasDerivAt_nSpecies`; counterexamples
     `not_rdPaperEdgeGen_differenceEquation`, `not_rdPaperBondMutation_rightBoundary` in
     `ReactionDiffusion.lean`).
  2. **Boundary parameter inversion and total rate (`main.tex:2057, 2059`)**: From the
     reaction-diffusion boundary parameter map (§5.3.1), the total reservoir rate is
     $\sum_{A=1}^N \alpha_A = \nu(\sigma_{11} + (N - 2)\sigma_{12})$ (not
     $\nu(\sigma_{11} + (N - 1)\sigma_{12})$), and inverting that boundary parameter map for
     $N \ge 2$ yields
     $\rho_a^{\text{left}} = \frac{(\sigma_{11} + (N - 3)\sigma_{12})\alpha_a - \sigma_{12}\sum_{b \neq a} \alpha_b}{(\sigma_{11} - \sigma_{12})(\sigma_{11} + (N - 2)\sigma_{12})}$,
     matching `main.tex:2057` at $N = 3$ (`rdBoundaryDensityFromRates_three_eq_paper`) but
     differing for $N \ge 4$ (`not_totalReservoirRate_rdBoundaryRates_paper`,
     `not_rdBoundaryDensity_paper_formula`; inverse proved in
     `rdBoundaryDensityFromRates_rdBoundaryRates` and `rdBoundaryRates_rdBoundaryDensityFromRates`
     in `ReactionDiffusion.lean`).
  3. **Proposition 2 duality weights, $H^{rd}$, and shift symmetry (`main.tex:2098, 2104, 2112,
     2120, 2124`)**: the dual reaction-diffusion generator display (`main.tex:2098`) reverses
     $\widetilde{\mathcal{L}}^{rd}$ and $\widetilde{\mathcal{L}}_{\text{left}}^{rd}$ on the LHS; the
     extra-site factors in `main.tex:2104` require normalized reservoir densities
     $\alpha_a / |\alpha|$ and $\beta_a / |\beta|$ (`reservoirDensity`) rather than raw
     $\rho_a^{\text{left}}, \rho_a^{\text{right}}$ (`not_prop_rd_duality_using_rhoLeft`; repaired
     in `prop_rd_duality_generator` and `prop_rd_duality_generator_rdBoundaryRates`); the
     pure-mutation Hamiltonian sums over particle species $a, b \in \{1, \dots, N - 1\}$ rather than
     all $A, B \in \{1, \dots, N\}$ (`not_paperPureMutationHamiltonian_eq_transpose_or_comm`),
     and `main.tex:2112` prints $H^{rd}$ with $(\Upsilon - 2\sigma_{12}) \mathcal{H}_{x,x+1}^m$ summed
     over bonds $1 \dots L - 1$ rather than $(\Upsilon - 2\nu\sigma_{12}) \mathcal{H}_x^m$ summed over
     all sites $1 \dots L$ (`not_paperRdHamiltonian_eq_transpose`, `rdHamiltonian_eq_transpose`);
     finally,
     transposition reverses the cyclic shift $h_c^{-1} = h_{N - 1 - c}$, so a single
     stirring-mutation summand satisfies
     $(\mathcal{H}_{x,y}^c)^T D_{\mathrm{bulk}} = D_{\mathrm{bulk}} \mathcal{H}_{x,y}^{N - 1 - c}$
     (`stirringMutationEdgeHamiltonian_transpose_mul_graphBulkDualityMatrix`) rather than
     preserving $c$ (`not_single_cDualityRelation`, `not_isReversibleMeasure_single_stirringMutationEdgeGeneratorMatrix`),
     yielding reversibility and the cyclic-shift bulk duality relation (`main.tex:2124`) after
     summing over $c \in \{1, \dots, N - 2\}$
     (`isReversibleMeasure_sum_stirringMutationEdgeGeneratorMatrix`,
     `sum_stirringMutationEdgeHamiltonian_transpose_mul_graphBulkDualityMatrix` in
     `ReactionDiffusionEquilibrium.lean` and `ReactionDiffusionDuality.lean`).
