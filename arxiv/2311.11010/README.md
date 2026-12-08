# Full Waveform Inversion and Lagrange Multipliers (`arXiv:2311.11010v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ali Gholami**, *Full Waveform Inversion and Lagrange Multipliers*, `arXiv:2311.11010v1`, inside `namespace Papers.arxiv_2311_11010`.

## Formalization Notes

- **Author**: Ali Gholami
- **Preprint**: `arXiv:2311.11010v1` (https://arxiv.org/abs/2311.11010; published as A. Gholami and K. Aghazade, *Geophysical Journal International*, 2024, DOI: https://doi.org/10.1093/gji/ggae148)
- **Compiled TeX source**: `2023_multiplier.tex`

### 1. Appendix C, Equation `\eqref{IRWRI_m}` (`2023_multiplier.tex`, line 906): Un-updated Wavefield `u` in the Linear Inner-Product Term of the IR-WRI Model Subproblem

#### Source statement
Appendix C introduces the augmented Lagrangian functional (`\eqref{AL_obj}`, line 900)
$$\mathcal{L}_\mu(\mathbf{m}, \mathbf{u}, \mathbf{w}) = \frac{1}{2}\|\mathbf{P}\mathbf{u} - \mathbf{d}\|_2^2 + \frac{\mu}{2}\|\mathbf{A}(\mathbf{m})\mathbf{u} - \mathbf{b}\|_2^2 + \langle \mathbf{w}, \mathbf{A}(\mathbf{m})\mathbf{u} - \mathbf{b}\rangle$$
and states (lines 902–908) that minimizing $\mathcal{L}_\mu$ by the alternating direction method of multipliers (ADMM) yields the iteratively refined wavefield reconstruction inversion (IR-WRI) iteration of Aghamiry, Gholami, and Operto (*Geophysics* **84**(1), R139–R162, 2019), which Section 3.3.1 (line 470) identifies with the wavefield-oriented augmented Lagrangian iteration `\eqref{IRWRIa}`–`\eqref{IRWRId}` at step length $\alpha = 1/\mu$. However, in the model-update subproblem `\eqref{IRWRI_m}` (`2023_multiplier.tex`, line 906),
$$\mathbf{m}^+ = \arg\min_{\mathbf{m}} \frac{\mu}{2}\|\mathbf{A}(\mathbf{m})\mathbf{u}^+ - \mathbf{b}\|_2^2 + \langle \mathbf{w}, \mathbf{A}(\mathbf{m})\mathbf{u} - \mathbf{b}^*\rangle,$$
the penalty term evaluates $\mathbf{A}(\mathbf{m})$ on the updated wavefield $\mathbf{u}^+$ from `\eqref{IRWRI_w}` whereas the inner-product term prints the un-updated wavefield $\mathbf{u}$ (`\up`, macro `#67 \newcommand{\up}{\bold{u}}`) instead of $\mathbf{u}^+$ (`\up^+`).

#### Mathematical discrepancy and Lean counterexample
When $\mathbf{u} \neq \mathbf{u}^+$ and $\mathbf{w} \neq \mathbf{0}$, minimizing the literal printed objective (`Papers.arxiv_2311_11010.irwriPrintedModelObj`) with respect to $\mathbf{m}'$ produces gradient $\mu \langle \mathbf{A}(\mathbf{m}')\mathbf{u}^+ - \mathbf{b}^*, \mathbf{D}_{tt}\mathbf{u}^+\rangle_t + \langle \mathbf{w}, \mathbf{D}_{tt}\mathbf{u}\rangle_t$ rather than the ADMM partial gradient $\mu \langle \mathbf{A}(\mathbf{m}')\mathbf{u}^+ - \mathbf{b}^*, \mathbf{D}_{tt}\mathbf{u}^+\rangle_t + \langle \mathbf{w}, \mathbf{D}_{tt}\mathbf{u}^+\rangle_t$ of $\mathbf{m}' \mapsto \mathcal{L}_\mu(\mathbf{m}', \mathbf{u}^+, \mathbf{w})$.

In `Papers/arxiv_2311_11010/AugmentedLagrangian.lean`, theorem `Papers.arxiv_2311_11010.exists_printed_irwri_m_subproblem_discrepancy` (proved under standard Lean axioms) exhibits a concrete heterogeneous 2-grid-point, 2-time-step, sparse-receiver causal 1D acoustic wave instance (`causalWaveMatrix 2 2 1 1`) with $\mu = 1 > 0$, strictly positive squared slowness $m = (1, 2)$, nonsingular $\mathbf{A}(\mathbf{m})$, nonzero prior wavefield $\mathbf{u} \neq \mathbf{0}$, nonzero multiplier $\mathbf{w} \neq \mathbf{0}$, and strictly positive temporal illumination energy $\langle \mathbf{D}_{tt}\mathbf{u}^+, \mathbf{D}_{tt}\mathbf{u}^+\rangle_t(x) > 0$ at every spatial grid point $x$, for which:
1. `mAdmm := irwriModelNext Dtt L0 P bStar dStar μ⁻¹ μ m w` is the strict unique global minimizer of $\mathbf{m}' \mapsto \mathcal{L}_\mu(\mathbf{m}', \mathbf{u}^+, \mathbf{w})$ (`augmentedLagrangian` and `irwriAdmmModelObj`),
2. `mTypo` is the strict unique global minimizer of the literal printed functional `irwriPrintedModelObj`, and
3. `mTypo ≠ mAdmm`.

#### Amended formulation
Replacing $\mathbf{u}$ with the updated wavefield $\mathbf{u}^+$ in the inner-product term of `\eqref{IRWRI_m}`,
$$\mathbf{m}^+ = \arg\min_{\mathbf{m}'} \frac{\mu}{2}\|\mathbf{A}(\mathbf{m}')\mathbf{u}^+ - \mathbf{b}^*\|_2^2 + \langle \mathbf{w}, \mathbf{A}(\mathbf{m}')\mathbf{u}^+ - \mathbf{b}^*\rangle,$$
matches the standard ADMM minimization of `\eqref{AL_obj}` over $\mathbf{m}'$ at $\mathbf{u}^+$ (Aghamiry, Gholami, and Operto, 2019) and agrees identically with `\eqref{IRWRIc}` and `\eqref{MOALMc}` at $\alpha = 1/\mu$, as proved in `Papers.arxiv_2311_11010.isAdmmIrwriStep_irwriWavefield_irwriModelNext_irwriDualNext`, `Papers.arxiv_2311_11010.isAdmmIrwriStep_iff_eq_irwri`, and `Papers.arxiv_2311_11010.isAdmmIrwriStep_tfae`.

## Source & Attribution

- **Title**: *Full Waveform Inversion and Lagrange Multipliers*
- **Author(s)**: Ali Gholami
- **Copyright**: Copyright © 2023 Ali Gholami (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11010 (`arXiv:2311.11010v1`, formalized version `arXiv:2311.11010v1`, submitted 2023-11-18); DOI: https://doi.org/10.1093/gji/ggae148; Gholami, A. and Aghazade, K., 2024. Full waveform inversion and Lagrange multipliers. *Geophysical Journal International*.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, equations, algorithmic equivalences, asymptotic limits, and concrete acoustic wave benchmarks in `2023_multiplier.tex` (`arXiv:2311.11010v1`, Sections 1–5, Figure 1 `\label{chart}`, and Appendices A–C) are formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized megatheorems and no conditional open-conjecture hypotheses.

One statement discrepancy in Appendix C, equation `\eqref{IRWRI_m}` (`2023_multiplier.tex`, line 906) — where the linear inner-product term prints the un-updated wavefield `u` rather than `u^+` — is documented in `## Formalization Notes` alongside a compiling heterogeneous causal wave counterexample (`exists_printed_irwri_m_subproblem_discrepancy`) and the repaired ADMM equivalence theorems (`isAdmmIrwriStep_iff_eq_irwri`, `isAdmmIrwriStep_tfae`).

## Module Map

| Module | Paper sections & labels | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_11010/WaveOperator.lean` | Section 3 | Continuous $C^2$ acoustic wave PDE (`IsAcousticWavePDESol`), Euclidean space–time operators (`spaceDiag`, `spaceMul`, `timeInner`, `inner_spaceMul_right`, `waveMatrix`, `acousticWaveMatrix`, `receiverSamplingMatrix`), coupled FWI system (`IsFwiSolution`), constrained least squares (`IsConstrainedFwiMin`), standard Lagrangian (`fwiLagrangian`), Fréchet gradients and KKT conditions (`IsFwiKKTPoint`), preconditioned model update and Born secondary-source recovery (`fwiModelUpdate`, `fwiModelUpdate_neg_spaceMul`), regularized normal/Schur matrices and Guttman's push-through identity (`waveDualSchur_inv_mul_eq_dataSchurMatrix_inv`, `schur_waveNormalMatrix_solution`, `schur_waveNormalMatrix_unique`), and unconditional invertibility of the causal 1D finite-difference wave operator (`causalWaveMatrix`, `isUnit_causalWaveMatrix`). |
| `Papers/arxiv_2311_11010/AdjointState.lean` | Section 3.1 & Appendix A | Standard $2 \times 2$ block saddle-point system (`fwiSaddleMatrix`, `IsStandardSaddleSol`), global min-max saddle-point characterization (`isSaddlePointOn_fwiLagrangian_iff`, `existsUnique_isSaddlePointOn_fwiLagrangian`), forward/adjoint iteration (`adjointStateWavefield`, `adjointStateMultiplier`, `adjointStateModelNext`), reduced-space FWI objective (`reducedFwiObjective`), and Fréchet gradient derivation via the adjoint-state method (`hasFDerivAt_adjointStateWavefield`, `hasGradientAt_reducedFwiObjective`, `gradient_reducedFwiObjective`). |
| `Papers/arxiv_2311_11010/PenaltyMethod.lean` | Section 3.2 & Appendix B | Tikhonov-damped Lagrangian (`penaltyDampedLagrangian`) and quadratic penalty functional (`penaltyObjective`), $2 \times 2$ penalty saddle-point system (`penaltySaddleMatrix`, `IsPenaltySaddleSol`), primal/dual Schur solutions, exact equivalence of wavefield-oriented (`WMI_penalty`), multiplier-oriented (`MWI_penalty`), scaled multiplier-oriented (`MWI_penalty2`), and alternating WRI (`IsWriStep`, `isWriStep_tfae`), and asymptotic limits as $\mu \to 0^+$ and $\mu \to +\infty$. |
| `Papers/arxiv_2311_11010/AugmentedLagrangian.lean` | Section 3.3 & Appendix C | Proximal Lagrangian (`alProximalLagrangian`), dual ascent (`alDualUpdate`), standard augmented Lagrangian (`augmentedLagrangian`), extended-source $2 \times 2$ saddle-point system (`IsAlSaddleSol`), exact four-component equivalence of wavefield-oriented AL (`IRWRI`) and multiplier-oriented AL (`MOALM`), three-source wavefield decomposition (`moalmWavefield_eq_three_source`), zero-prior reduction to the penalty method, ADMM equivalence (`IsAdmmIrwriStep`), and Appendix C `\eqref{IRWRI_m}` counterexample + repair. |
| `Papers/arxiv_2311_11010/LippmannSchwinger.lean` | Section 4 | Bilinear Born/contrast scattering operator (`scatteringSourceBilin`), Lippmann–Schwinger splitting and coupled equivalence (`isFwiSolution_iff_isLippmannSchwingerPair`), Gauss–Seidel, Gauss–Newton, and Split Gauss–Newton iterations, constitutive least-squares projection (`constitutiveMisfit`), Split Gauss–Seidel and single-iteration exact convergence (`splitGaussSeidel_single_iteration_convergence`), two-scale multiscattering decomposition, exact scattering-error update identity (`scatteringSourceError_next_eq`), and four-step error-variable iteration equivalence (`isErrorRefinedLSTrajectory_iff_isRearrangedRefinedLSTrajectory`). |
| `Papers/arxiv_2311_11010/ScatteringEquivalence.lean` | Sections 3–4 & Figure 1 | Unification of Lagrangian optimization and iterative inverse scattering: $\mu \to +\infty$ convergence of penalty iterations to standard adjoint-state FWI, adjoint-approximated Split Gauss–Newton equivalence to standard FWI (`splitGaussNewton_adjoint_eq_adjointState`), Tikhonov damped-LS Split Gauss–Seidel equivalence to WRI/MWI/WMI (`sgsDamped_penalty_wri_tfae`), Tikhonov damped-LS four-step error iteration equivalence to MOALM and IR-WRI across single steps and $\mathbb{N}$-indexed trajectories (`errorDamped_trajectory_eq_moalm_and_irwri`, `figure1_scattering_lagrangian_unification`), and joint non-vacuity on the heterogeneous causal 1D wave benchmark (`exists_joint_causal_fwi_unification_benchmark`). |
| `Papers/arxiv_2311_11010/` | Umbrella | Re-exports all six modules of `Papers.arxiv_2311_11010`. |
