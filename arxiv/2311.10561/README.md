# A Universal Framework for Multiport Network Analysis of Reconfigurable Intelligent Surfaces (`arXiv:2311.10561v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Matteo Nerini, Shanpu Shen, Hongyu Li, Marco Di Renzo, and Bruno Clerckx,
*A Universal Framework for Multiport Network Analysis of Reconfigurable Intelligent Surfaces*
(`arXiv:2311.10561v2`).

All definitions, intermediate lemmas, main theorems, non-vacuity witnesses, and counterexamples
and repairs for minor typographical/indexing discrepancies live inside
`namespace Papers.arxiv_2311_10561` and are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and no external axiom dependencies.

## Source & Attribution

- **Title**: *A Universal Framework for Multiport Network Analysis of Reconfigurable Intelligent Surfaces*
- **Author(s)**: Matteo Nerini, Shanpu Shen, Hongyu Li, Marco Di Renzo, Bruno Clerckx
- **Copyright**: Copyright © 2023 Matteo Nerini, Shanpu Shen, Hongyu Li, Marco Di Renzo, Bruno Clerckx (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10561 (`arXiv:2311.10561v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The formalization covers every mathematical definition, derivation, proposition, table
characterization, asymptotic scaling law, circuit-architecture equivalence, and optimization
convergence claim across Sections II–VI (`main.tex`,
`arXiv:2311.10561v2`), including non-vacuity witnesses and sharp repairs for two minor
typographical/indexing discrepancies documented in [Formalization Notes](#formalization-notes).
Section VII (`main.tex:1282–1312`) presents empirical
Monte-Carlo simulation parameters and performance plots (while its parameter-equivalence
observations at `main.tex:1307, 1310` are algebraically verified in `Optimization.lean` and
`Architectures.lean`), and Section VIII (`main.tex:1314–1338`) is a prose conclusion; neither
introduces additional mathematical theorems.

## Module Map

- **`Papers/arxiv_2311_10561/`**: Root module re-exporting the seven submodules below.
- **`Papers/arxiv_2311_10561/Defs.lean`**: Section II multiport network definitions
  (`SatisfiesImpedanceModel`, `SatisfiesAdmittanceModel`, `SatisfiesScatteringModel`), $3 \times 3$
  block-matrix utilities (`PortIdx`, `block3Mat`, `blkTT`–`blkRR`, `blockDiag3`), reciprocal
  wireless-channel symmetry (`block3Mat_transpose`, `transpose_eq_self_iff_blocks`,
  `impedanceToScattering_transpose`), Cayley transforms (`impedanceToScattering`,
  `scatteringToImpedance`), and full $Z \leftrightarrow Y \leftrightarrow S$ model equivalence
  (`impedance_iff_admittance_model`, `impedance_iff_scattering_model`).
- **`Papers/arxiv_2311_10561/GeneralModel.lean`**: Section III universal framework
  (`SatisfiesUniversalFramework`, `aTilde`, Table I `tab:universal-mapping`), general channel
  models (`hGenZ`, `hGenY`, `hGenS`), bidirectional equivalences for Propositions 1–2
  (`hGenY_eq_hGenZ`, `hGenZ_inv_eq_hGenY`, `hGenS_eq_hGenZ`,
  `hGenZ_scatteringToImpedance_eq_hGenS`, `hGenS_eq_hGenY`,
  `wave_b_eq_inv_scattering_inv_add_one_mulVec`), and `generalModel_nonvacuity_witness`.
- **`Papers/arxiv_2311_10561/UnilateralModel.lean`**: Section IV block lower-triangular unilateral
  approximation (`IsUnilateralBlock`, Table II row A1, `isUnilateralBlock_scatteringToImpedance`),
  simplified channel models (`hUniZ`, `hUniY`, `hUniS`), reductions from `hGen*`, $Z \to Y$ and
  $Z \to S$ block mappings, equivalences (`hUniY_eq_hUniZ`, `hUniS_eq_hUniZ`, `hUniS_eq_hUniY`),
  and `unilateralModel_nonvacuity_witness`.
- **`Papers/arxiv_2311_10561/SimplifiedModel.lean`**: Table II (`tab:summary`, assumptions A2–A4)
  and Section V matched/uncoupled channel models (`hSimpZMc`, `hSimpZ`, `hSimpYMc`, `hSimpY`,
  `hSimpSMc`, `hSimpS`), open-circuit limit (`hSimpZ_openCircuit_tendsto`), simplified $Z \to Y, S$
  mappings, channel equivalences, widely used channel bridge (`widelyUsedChannel`,
  `hSimpS_eq_widelyUsedChannel`), first-order Neumann series Frobenius-norm error bounds and
  $S \to 0$ limit (`frobenius_norm_inv_one_sub_sub_one_add_le`,
  `tendsto_inv_one_sub_sub_one_add_zero`), structural scattering (`blkRT_scattering_of_obstructed`,
  `structuralScattering_nonzero_witness`), and SISO bridges.
- **`Papers/arxiv_2311_10561/SisoScaling.lean`**: Section V-E SISO channel comparison
  (`sisoChannel`, `sisoApproxChannel`, `sisoMaxPower`, `sisoApproxMaxPower`, `sisoRelDiff`),
  constructive/destructive structural-scattering interference (`sisoChannel_neg_one`,
  `sisoChannel_one`), unit-modulus co-phasing optimality (`exists_unitPhase_sisoChannel_sq_eq`,
  `exists_unitPhase_sisoApproxChannel_sq_eq`), LoS typo counterexample (`losChannelTypo_counterexample`,
  `exists_losChannelTypo_counterexample`), repaired LoS identities (`sisoApproxMaxPower_los`,
  `sisoMaxPower_los`), zero-mean i.i.d. uniform-phase covariance
  (`integral_norm_sq_losDotProduct_of_indep`), and CLT $\mathcal{CN}(0, N_I)$ expectation scaling
  and $\delta \to 0$ limit (`expectedPower_cltSumLaw`, `relDiff_expectedPower_cltSumLaw`,
  `tendsto_relDiff_expectedPower_cltSumLaw`).
- **`Papers/arxiv_2311_10561/Architectures.lean`**: Section VI-A Table III (`tab:architectures`) RIS
  circuit architectures (`IsSingleConnected{Z,Y,S}`, `IsFullyConnected{Z,Y,S}`,
  `IsGroupConnected{Z,Y,S}`, `IsTreeConnectedY`, `IsForestConnectedY`), graph admittance matrix
  (`graphAdmittanceMatrix`, `eq:Yij`, bridged to `ElectricalNetwork.admittanceMatrix`),
  Cayley/inverse equivalences, hierarchy inclusions, constructive proof supporting Table III
  footnote `^\star` (`tridiagonal_footnote_counterexample`), and the group-size counterexample and
  repair (`groupSize_erratum_counterexample`, `groupSize_eq_div`).
- **`Papers/arxiv_2311_10561/Optimization.lean`**: Sections VI-B–D MIMO received-power
  maximization (`mimoPower`), dominant singular-vector global optimality
  (`mimoPower_le_mimoPower_dominantSingularVec`, `mimoPower_unit_sup_eq`), effective-channel
  reductions (`effectiveChannel{Z,Y,S}`), Section VII zero-coupling parameter-mapping equivalences
  (`effectiveChannelY_eq_effectiveChannelZ_of_mappings`,
  `effectiveChannelS_eq_effectiveChannelZ_of_mappings`), strict passivity / unitarity uniform upper
  bounds, monotone-bounded alternating optimization convergence (`alternatingOpt{Z,Y,S}_tendsto`),
  and `optimization_nonvacuity_witness`.

## Formalization Notes

Two minor typographical/indexing discrepancies in `main.tex`
(`arXiv:2311.10561v2`) are refuted by formal counterexamples and repaired with complete downstream
proofs:

### 1. Line-of-Sight Channel Exponents in Section V-E (`main.tex:1028`, `arXiv:2311.10561v2`)

- **Discrepancy**: At `main.tex:1028`, the line-of-sight (LoS) channel vectors are written with
  real exponents as $\mathbf{h}_{RI} = [e^{\phi_1}, \ldots, e^{\phi_{N_I}}]$ and
  $\mathbf{h}_{IT} = [e^{\psi_1}, \ldots, e^{\psi_{N_I}}]^T$, omitting the imaginary unit $j$ in
  the exponents. Without $j$, entries $e^{\phi_k}$ and $e^{\psi_k}$ for real phases
  $\phi_k, \psi_k \in [0, 2\pi)$ do not have unit modulus in general, so the approximated LoS
  received signal power identity $P_R' = N_I^2$ (`main.tex:1042`, `eq:PRprime-los`) and
  the subsequent asymptotic scaling formulas (`main.tex:1028–1048`) fail.
- **Formal Counterexample**: `Papers.arxiv_2311_10561.losChannelTypo_counterexample` and
  `Papers.arxiv_2311_10561.exists_losChannelTypo_counterexample`
  (`Papers/arxiv_2311_10561/SisoScaling.lean`) instantiate the literal real-exponent channels
  `losTypoRI` and `losTypoIT` for $N_I = 1$ with $\phi_1 = 1 \in [0, 2\pi)$ and
  $\psi_1 = 0 \in [0, 2\pi)$, proving that `sisoApproxMaxPower` evaluates to $e^2 \neq 1^2$.
- **Repair & Downstream Proofs**: Defining the LoS channels with imaginary exponents
  `losRI φ k = Complex.exp (Complex.I * φ k)` and `losIT ψ k = Complex.exp (Complex.I * ψ k)`
  restores unit modulus (`norm_losRI_apply`, `norm_losIT_apply`) and yields complete proofs of the
  exact deterministic LoS identities (`sisoApproxMaxPower_los`, `sisoMaxPower_los`), zero-mean
  covariance scaling (`integral_norm_sq_losDotProduct_of_indep`), and the CLT expectation and
  $\delta \to 0$ asymptotic limit (`expectedPower_cltSumLaw`, `relDiff_expectedPower_cltSumLaw`,
  `tendsto_relDiff_expectedPower_cltSumLaw`).

### 2. Group-Size Formula in Section VI-A (`main.tex:1142` vs. `main.tex:174`, `arXiv:2311.10561v2`)

- **Discrepancy**: At `main.tex:174`, $N = N_T + N_I + N_R$ denotes the total number of ports
  across the transmitter, RIS, and receiver. At `main.tex:1142`, the text states that in group- and
  forest-connected RIS the elements are partitioned into $G$ groups of size $N_G = N / G$,
  whereas the RIS circuit has $N_I$ ports (`main.tex:1070–1099`, `1112`, `1143`). Since
  $N_T, N_R > 0$ in any RIS-aided communication system, $N / G = (N_T + N_I + N_R) / G$ differs
  from the RIS group size $N_I / G$.
- **Formal Counterexample**: `Papers.arxiv_2311_10561.groupSize_erratum_witness` and
  `Papers.arxiv_2311_10561.groupSize_erratum_counterexample`
  (`Papers/arxiv_2311_10561/Architectures.lean`) verify that for $N_T = 1$, $N_I = 2$, $N_R = 1$,
  and $G = 1$, all positivity and divisibility hypotheses hold jointly, yet
  $(N_T + N_I + N_R) / G = 4 \neq 2 = N_I / G$.
- **Repair & Downstream Proofs**: Partitioning the $N_I$ RIS elements into $G > 0$ equal groups
  gives $N_G = N_I / G$ (`Papers.arxiv_2311_10561.groupSize_eq_div`), which is used via the
  block index type `Fin N_G × Fin G` throughout `Architectures.lean` and `Optimization.lean`.
