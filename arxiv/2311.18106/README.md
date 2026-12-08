# Formalization of *Generic proving of replica symmetry breaking* (`arXiv:2311.18106v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Generic proving of replica symmetry breaking*
- **Author(s)**: Mihailo Stojnic
- **Copyright**: Copyright © 2023 Mihailo Stojnic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18106 (`arXiv:2311.18106v1`); arXiv cond-mat.stat-mech (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of Mihailo Stojnic, *Generic proving of replica symmetry breaking* (`arXiv:2311.18106v1`), inside `namespace Papers.arxiv_2311_18106` and exported via `Papers/arxiv_2311_18106/`. Every definition, observation, theorem, and corollary in `genprovrsb.tex` is proved from first principles under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no unproved obligations and no external axioms.

The paper connects replica-theoretic full replica symmetry breaking ($r$-RSB) free-energy predictions for random bilinear Hamiltonian models $\mathcal{H}(G) = \mathbf{y}^T G \mathbf{x}$ (`G` i.i.d. $\mathcal{N}(0, 1)$) with the stationarized fully lifted random duality theory (sfl RDT) Gaussian interpolation framework, proving that at $s = 1$ on unit-norm configuration families $(\mathcal{X}, \mathcal{Y})$ the stationarized interpolating functional $\psi_1$ matches the $r$-RSB Parisi ansatz functional $\bar{f}_{\mathrm{sq}}^{(r)}(\beta)$ at $t = 0$ and the quenched bilinear free energy $f_{\mathrm{sq}}(\beta)$ at $t = 1$.

## Module Structure

| Module | Lines | Scope |
| :--- | ---: | :--- |
| `BilinearModel.lean` | 1,318 | Sections 2.1, 2.2, 4: bilinear Hamiltonian, partition function, quenched free energy, ground-state limit, integer-replica MGF, overlap Gram matrices, saddle-point action, and SK / Hopfield / Little / perceptron specializations |
| `ParisiMatrices.lean` | 1,332 | Sections 2.2.1–2.2.3: $1$-RSB, $2$-RSB, and general $r$-RSB hierarchical Parisi matrices, exact spectra, trace sums, quadratic forms, and $n_r \to 0$ trace limits |
| `ParisiAnsatz.lean` | 1,286 | Sections 2.2.1–2.2.3: vector and scalar Gaussian Parisi cascades, integer-replica Hubbard–Stratonovich factorization, $n_r \to 0$ replica limits, and Observations 1–3 |
| `LiftedCascade.lean` | 1,070 | Two-level partition function $Z$, log-moment cascade `liftedCascade`, power-ratio recurrence `liftedZeta`, nested Gibbs expectations, Lipschitz bounds, and shift equivariance |
| `LiftedGibbs.lean` | 944 | Uniform bounds, joint continuity, linearity, and directional derivatives of nested lifted Gibbs expectations |
| `LiftedGaussianIBP.lean` | 1,291 | Multi-level coordinate-wise Gaussian integration by parts, multi-replica Gibbs derivative evaluations, and quenched parametric differentiation |
| `PerceptronSpecialization.lean` | 1,199 | Section 3.1 separable $s = 1$ cascade decoupling (`liftedCascade_separable_unitNorm_eq_parisiVecCascade`) and Section 4 closed-form SK / positive binary perceptron specializations |
| `FullyLiftedInterpolation.lean` | 1,462 | Section 3 four-channel disorder space $(G, u^{(4)}, \mathbf{u}^{(2)}, \mathbf{h})$, base energy $D_0$, partition cascade $\zeta_r$, interpolating functional $\psi$, and master Gaussian IBP derivative |
| `FullyLiftedDerivatives.lean` | 1,455 | Section 3 Theorem 1 ($\partial \psi / \partial \mathbf{p}_{k_1}$, $\partial \psi / \partial \mathbf{q}_{k_1}$), Theorem 2 ($\partial \psi / \partial t$), and counterexample witnesses |
| `LiftedParametricChain.lean` | 548 | Uniform compact-interval bounds in $(m, \sigma)$ and recursive Parisi exponent derivative kernel `liftedMDerivTerm` |
| `LiftedMVarChain.lean` | 1,045 | Joint $(m, \sigma, D)$ chain rule `hasDerivAt_liftedCascade_m_comp` and quenched parametric IBP `hasDerivAt_integral_liftedCascade_m_ibp` |
| `FullyLiftedMVarChain.lean` | 1,016 | Section 3 partial $\mathbf{m}$-derivative `hasDerivAt_flPsi_m_coord` and full joint $(p, q, m, t)$ chain rule `hasDerivAt_flPsi_comp` |
| `StationarizedFLRDT.lean` | 1,138 | Section 3 Nested Gibbs Cauchy–Schwarz inequality, single-channel overlap variances, stationarized functional $\psi_1$, trajectory continuity on $[0, 1]$, and partial derivatives in the stationarity system |
| `ScalarChannelDecoupling.lean` | 1,404 | Section 3 total $t$-derivative along stationary trajectories, Theorem 3, scalar-channel reduced functional $\psi_S$, $u^{(4)}$ MGF decoupling, and Corollary 1 |
| `ParisiMatching.lean` | 928 | Section 3.1 endpoint matching, stationarity transport between the $r$-RSB and sfl RDT stationarity systems, Theorem 4, and concrete non-vacuity instantiation |

## Section-by-Section and Theorem-by-Theorem Mapping

| Source item (`genprovrsb.tex`) | Lean declarations (`namespace Papers.arxiv_2311_18106`) |
| :--- | :--- |
| Section 1: Introduction | Prose motivation; no standalone mathematical claims |
| Section 2.1, Eqs. (1)–(4) | `bilinearHamiltonian`, `bilinearPartition`, `bilinearFreeEnergyN`, `bilinearFreeEnergy`, `bilinearGroundStateN`, `tendsto_bilinearFreeEnergyN_atTop` |
| Section 2.2, Eqs. (5)–(15) | `integerReplicaMGF_eq_expect_overlap`, `replicaOverlapP`, `replicaOverlapQ`, `saddleAction`, `saddleActionFull` |
| Section 2.2.1, Eqs. (16)–(40), Observation 1 | `parisiMatrix1RSB`, `parisiIqp1`, `obs_1rsb_freeEnergyN_eq`, `obs_1rsb_freeEnergy_eq`, `tendsto_parisiSaddleFreeEnergyNr_one_zero` |
| Section 2.2.2, Observation 2 | `parisiMatrix2RSB`, `parisiIqp2`, `obs_2rsb_freeEnergyN_eq`, `obs_2rsb_freeEnergy_eq`, `tendsto_parisiSaddleFreeEnergyNr_two_zero` |
| Section 2.2.3, Observation 3 | `parisiMatrixR`, `parisiMatrixRFin`, `parisiIqpR`, `parisiZetaVec`, `parisiVecCascade`, `parisiScalarCascade`, `parisiFreeEnergyExpanded`, `parisiFreeEnergyCompact`, `obs_rrsb_freeEnergyN_eq`, `obs_rrsb_freeEnergy_eq`, `parisiSaddleFreeEnergyNr_at_natHierarchy`, `tendsto_parisiSaddleFreeEnergyNr_zero` |
| Section 3, Theorem 1 | `flBaseEnergy`, `flZeta`, `flPsi`, `flPhiP`, `flPhiQ`, `hasDerivAt_flPsi_p`, `hasDerivAt_flPsi_q` |
| Section 3, Theorem 2 | `flPhi01`, `flPhi02`, `flPhiLevel`, `hasDerivAt_flPsi_t`, `hasDerivAt_flPsi_t_unitTop` |
| Section 3, Stationarized functional $\psi_1$ & Theorem 3 | `flPsi1`, `flPsi1DerivP`, `flPsi1DerivQ`, `flPsi1DerivM`, `hasDerivAt_flPsi1_p`, `hasDerivAt_flPsi1_q`, `hasDerivAt_flPsi1_m`, `hasDerivAt_flPsi1_of_stationary`, `thm3_stationarized_flPsi1_tendsto`, `thm3_stationarized_flPsi1_limUnder_eq` |
| Section 3, Corollary 1 | `flBaseEnergyS`, `flZetaS`, `flPsiS`, `flPsi_eq_flPsiS_add_of_unitNorm`, `flPsi1_one_eq_flPsiS_one_of_unitNorm`, `cor1_unitNorm_flPsiS_tendsto`, `cor1_unitNorm_flPsiS_limUnder_eq` |
| Section 3.1, Parisi-to-sfl-RDT matching & Theorem 4 | `flPsiS_one_eq_bilinearFreeEnergyN`, `rsbToFlOverlap`, `rsbToFlM`, `flPsiS_zero_rsbToFl_eq_parisiVecCascade`, `sum_rsbToFl_pq_diff_mul_m_eq_parisiTraceLimitCore`, `flPsi1_zero_rsbToFl_eq_parisiFreeEnergyExpandedN`, `hasDerivAt_parisiFreeEnergyExpandedN_p_eq_flPsi1DerivP`, `hasDerivAt_parisiFreeEnergyExpandedN_q_eq_flPsi1DerivQ`, `hasDerivAt_parisiFreeEnergyExpandedN_m_eq_flPsi1DerivM`, `thm4_parisi_matching_tendsto`, `thm4_parisi_matching_freeEnergy_eq`, `thm4_nonvacuity_posConstFamily` |
| Section 4: Generality of the model | Model taxonomy formalized via `IsSKSpecialization`, `IsHopfieldSpecialization`, `IsLittleModelSpecialization`, `IsSphericalPerceptronSpecialization`, `IsBinaryPerceptronSpecialization`, `IsPositiveBinaryPerceptronSpecialization`, plus closed-form SK and positive binary perceptron theorems in `PerceptronSpecialization.lean` |
| Section 5: Conclusion | Prose summary; no standalone mathematical claims |

## Formalization Notes

All mathematical claims of the paper hold after repairing minor typographical slips in intermediate display formulas (none of which affect the paper's main theorems). Details and formal counterexample witnesses on genuine model carriers are documented below:

1. Multiplier typo $\Gamma$ for $\Lambda$ in the fourth term of Eq. (11) (`genprovrsb.tex:817`), witnessed by `Papers.arxiv_2311_18106.saddleActionFull_printedGamma_ne_saddleAction`.
2. Extraneous factor $\beta$ on the top eigenvalue in Eqs. (42)–(43) (Section 2.2.2) and the corresponding $r$-RSB eigenvalue displays in Section 2.2.3 (`genprovrsb.tex:1134,1141,1468,1477`), witnessed by `Papers.arxiv_2311_18106.mulVec_parisiMatrix2RSB_ones_ne_printedBeta`.
3. Subscript/superscript typos $\|\mathbf{x}^{(i_2)}\|_2$ and $\mathbf{x}^{(i)}$ for $\|\mathbf{x}^{(i_1)}\|_2$ and $\mathbf{x}^{(i_1)}$ in $D_0^{(i_1, i_2)}$ (Theorem 1, `genprovrsb.tex:1642–1643`) and $D_{0, S}^{(i_1, i_2)}$ (Corollary 1, `genprovrsb.tex:1777`), witnessed by `Papers.arxiv_2311_18106.thm1_printed_D0_counterexample`.
4. Sign and within-row conditional Gibbs weight in $\phi_{02}^{(r)}$ (Theorem 2, `genprovrsb.tex:1693`, vanishing unconditionally at $s = 1$), witnessed by `Papers.arxiv_2311_18106.thm2_printed_phi02_counterexample`.
5. Omitted leading minus sign in the intermediate matching display of Section 3.1 (`genprovrsb.tex:1837`, restored ten lines later at `genprovrsb.tex:1851`), witnessed by `Papers.arxiv_2311_18106.eq_match5_printed_sign_counterexample`.

- **Paper**: Mihailo Stojnic, *Generic proving of replica symmetry breaking*, `arXiv:2311.18106v1` (https://arxiv.org/abs/2311.18106), CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).

During formalization in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), five minor typographical discrepancies in intermediate display formulas of `genprovrsb.tex` were identified and repaired. In each case, the paper's surrounding derivations and downstream main results confirm the intended formula, and both the repaired theorem and a formal counterexample to the literal printed display on genuine model carriers are verified in `namespace Papers.arxiv_2311_18106`.

---

### 1. Lagrange Multiplier Symbol in Eq. (11) (`genprovrsb.tex:817`)

- **Location**: Section 2.2, Eq. (11) (line 817).
- **Printed display**: The fourth term of $s_{\mathrm{sq}}(\beta, \{P, Q, \Gamma, \Lambda\})$ is printed as $\log(\sum_{X \in \mathcal{S}_X} e^{-\mathrm{tr}(\Gamma X^T X)})^{1/n}$ with $\Gamma$ in place of $\Lambda$.
- **Intended formula & repair**: Eq. (10) (line 809) uses $\Lambda$ in the $X$-channel and $\Gamma$ in the $Y$-channel, and Eq. (14) (line 834) uses the intended $\Lambda$-channel saddle reduction. Formalized in `Papers.arxiv_2311_18106.saddleActionFull` and `Papers.arxiv_2311_18106.saddleAction`, with literal-display counterexample `Papers.arxiv_2311_18106.saddleActionFull_printedGamma_ne_saddleAction`.

---

### 2. Top Eigenvalue Factor $\beta$ in $2$-RSB and $r$-RSB Eigenvalue Lists (`genprovrsb.tex:1134,1141,1468,1477`)

- **Location**: Section 2.2.2, Eqs. (42) (line 1134) and (43) (line 1141), and Section 2.2.3, the $r$-RSB eigenvalue displays for $P^{(r)}$ and $Q^{(r)}$ (lines 1468 and 1477).
- **Printed display**: The all-ones top eigenvalue of the unscaled overlap matrix $P^{(r)}$ (and $Q^{(r)}$) is printed with an extraneous leading factor $\beta$ (carrying over from the scaled $1$-RSB matrix $\bar{Q}$ in Section 2.2.1), e.g., $\lambda_4 = (1 - p_2) + m_2(p_2 - p_1) + m_1(p_1 - p_0) + n_r \beta p_0$, whereas the subsequent trace formulas (Eq. (46) for $I_{Q, P}^{(2)}$ and the corresponding $r$-RSB trace formula for $I_{Q, P}^{(r)}$ in Section 2.2.3) use the unscaled eigenvalue without $\beta$.
- **Intended formula & repair**: Formalized via `Papers.arxiv_2311_18106.parisiEig2_4`, `Papers.arxiv_2311_18106.parisiEigTop`, and `Papers.arxiv_2311_18106.parisiEigR` (proved to be exact eigenvalues of `parisiMatrix2RSB` and `parisiMatrixR`), with counterexample `Papers.arxiv_2311_18106.mulVec_parisiMatrix2RSB_ones_ne_printedBeta`.

---

### 3. Configuration Index Typos in $D_0^{(i_1, i_2)}$, $\phi^{(k_1, \mathbf{p})}$, and $D_{0, S}^{(i_1, i_2)}$ (`genprovrsb.tex:1642–1643,1669–1675,1777`)

- **Location**: Section 3, Theorem 1 ($D_0^{(i_1, i_2)}$ display at lines 1642–1643 and $\phi^{(k_1, \mathbf{p})}$ display at lines 1669–1675); Corollary 1 ($D_{0, S}^{(i_1, i_2)}$ display at line 1777).
- **Printed display**:
  1. In the displays for $D_0^{(i_1, i_2)}$ (Theorem 1) and $D_{0, S}^{(i_1, i_2)}$ (Corollary 1), the second summand prints $\|\mathbf{x}^{(i_2)}\|_2$ instead of $\|\mathbf{x}^{(i_1)}\|_2$ (undefined when $|\mathcal{X}| \neq |\mathcal{Y}|$) and the last summand prints $\mathbf{x}^{(i)}$ instead of $\mathbf{x}^{(i_1)}$.
  2. In the display for $\phi^{(k_1, \mathbf{p})}$ (Theorem 1), the Gibbs measure superscripts are printed as $\gamma_{k_1+1}^{(1)}$ instead of $\gamma_{k_1+1}^{(r)}$.
- **Intended formula & repair**: Gaussian integration by parts in Theorem 1 requires covariance $\|\mathbf{x}^{(i_1)}\|_2 \|\mathbf{x}^{(p_1)}\|_2 (\mathbf{y}^{(p_2)})^T \mathbf{y}^{(i_2)}$ on the $\mathbf{u}^{(2)}$ channel and $\|\mathbf{y}^{(i_2)}\|_2 \|\mathbf{y}^{(p_2)}\|_2 (\mathbf{x}^{(p_1)})^T \mathbf{x}^{(i_1)}$ on the $\mathbf{h}$ channel under $\gamma_{k_1+1}^{(r)}$ (and under Corollary 1's unit-norm assumption $\|\mathbf{x}\|_2 = \|\mathbf{y}\|_2 = 1$, all configuration norms equal $1$). Formalized in `Papers.arxiv_2311_18106.flBaseEnergy`, `Papers.arxiv_2311_18106.flBaseEnergyS`, `Papers.arxiv_2311_18106.hasDerivAt_flPsi_p`, and `Papers.arxiv_2311_18106.hasDerivAt_flPsi_q`, with counterexample `Papers.arxiv_2311_18106.thm1_printed_D0_counterexample`.

---

### 4. Sign and Conditional Same-Row Gibbs Weight in $\phi_{02}^{(r)}$ (`genprovrsb.tex:1693`)

- **Location**: Section 3, Theorem 2 ($\phi_{02}^{(r)}$ display at line 1693 and $\gamma_{02}^{(0)}$ display at line 1663).
- **Printed display**: The display for $\phi_{02}^{(r)}$ (line 1693) prints $\phi_{02}^{(r)} = -(1 - s) \mathbb{E}_{G, \mathcal{U}_{r+1}} \langle \dots \rangle_{\gamma_{02}^{(r)}}$ with a leading minus sign and defines $\gamma_{02}^{(0)}$ (line 1663) as the outer product $\gamma_{01}^{(0)}(i_1, i_2) \gamma_{01}^{(0)}(i_1, p_2)$ (sum of row weights $\sum_{i_1} (\gamma_{01}^{\mathrm{row}}(i_1))^2 < 1$) rather than the within-row conditional pair weight $\gamma_{01}^{\mathrm{row}}(i_1) \gamma_{01}^{\mathrm{col}|i_1}(i_2) \gamma_{01}^{\mathrm{col}|i_1}(p_2)$ produced by differentiating $(\sum_{i_2} e^{\beta D_0^{(i_1, i_2)}})^s$.
- **Intended formula & repair**: At the paper's replica-matching specialization $s = 1$ (Section 3.1, Theorem 4) and whenever $\mathbf{p}_0 = \mathbf{q}_0 = 1$ (Theorem 3, Corollary 1), the prefactor $(1 - s)$ or $(1 - \mathbf{p}_0 \mathbf{q}_0)$ vanishes identically so $\phi_{02}^{(r)} = 0$ (`hasDerivAt_flPsi_t_unitTop`). For general $s \neq 1$, the exact Gaussian IBP derivative is proved in `Papers.arxiv_2311_18106.hasDerivAt_flPsi_t` via `Papers.arxiv_2311_18106.flPhi02`, and the literal-display discrepancy at $s = 2$ is witnessed by `Papers.arxiv_2311_18106.thm2_printed_phi02_counterexample`.

---

### 5. Omitted Leading Minus Sign in Intermediate Matching Display of Section 3.1 (`genprovrsb.tex:1837`)

- **Location**: Section 3.1, intermediate matching display (line 1837).
- **Printed display**: Combining the preceding endpoint identities in Section 3.1, the intermediate display at line 1837 omits the leading minus sign in front of $\lim_{n \to \infty} \frac{\beta}{2\sqrt{n}} \sum_{k=1}^{r+1} (\bar{\mathbf{p}}_{k-1}(0)\bar{\mathbf{q}}_{k-1}(0) - \bar{\mathbf{p}}_k(0)\bar{\mathbf{q}}_k(0))\bar{\mathbf{m}}_k(0)$.
- **Intended formula & repair**: Ten lines later, the subsequent matching display (lines 1851 and 1857) restores the intended leading minus sign, matching both the $r$-RSB free-energy formula in Section 2.2.3 (line 1573) and the first display of Corollary 1 (line 1757). Formalized in `Papers.arxiv_2311_18106.flPsi1_zero_rsbToFl_eq_parisiFreeEnergyExpandedN`, with literal-display counterexample `Papers.arxiv_2311_18106.eq_match5_printed_sign_counterexample`.
