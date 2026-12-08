# Accuracy analysis for explicit-implicit finite volume schemes on cut cell meshes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sandra May and Fabian Laakmann, *"Accuracy analysis for explicit-implicit
finite volume schemes on cut cell meshes"* (`arXiv:2310.16101v1`, 2023-10-24).

## Formalization Notes

The notes below record source discrepancies identified during the formalization of Sandra May and
Fabian Laakmann, *"Accuracy analysis for explicit-implicit finite volume schemes on cut cell
meshes"* (`arXiv:2310.16101v1`, 2023-10-24).

### 1. Subscript typo in the 1D MPRKC predictor step (`paper.tex:1142`, Eq. `(15a)`)

- **Location**: `paper.tex:1142` (Eq. `(15a)`, first equation of Eq. `(15)` in Section 2.2.3 of
  `arXiv:2310.16101v1`).
- **Printed statement**:
  $$S^{(1)}_i = S^n_i - \frac{\Delta t}{\Delta x}\Big(F^{n+1/2,M}_{i+1/2} - F^{n+1/2,M}_{i+1/2}\Big).$$
  Literally read, the two MUSCL fluxes have identical index $i + 1/2$, so their difference vanishes
  identically and $S^{(1)}_i = S^n_i$.
- **Why the literal formula is false for the subsequent claims**:
  With $S^{(1)}_i = S^n_i$, the corrector step reduces to explicit forward Euler with a reconstructed
  right-edge state, losing both third-order one-step accuracy and linear von Neumann stability for
  every CFL number $\lambda > 0$:
  - `Papers.arxiv_2310_16101.mprkcOneStepErrorLiteralTypo1D_sq` (in `Mprkc1D.lean`): on the smooth
    quadratic exact advection solution $s_0(x) = x^2$, the literal-typo scheme has a non-vanishing
    $O(h^2)$ one-step truncation error equal to $-(\lambda h)^2 \neq 0$ (instead of $O(h^3)$).
  - `Papers.arxiv_2310_16101.exists_one_lt_norm_mprkcLiteralTypoAmpFactor` (in `Mprkc1D.lean`):
    for every $\lambda > 0$, there exists a Fourier wavenumber $\theta$ whose amplification factor
    satisfies $\|G_{\text{typo}}(\lambda, \theta)\| > 1$, contradicting Lemma 1 (`paper.tex:1156`).
- **Intended repair (verified in Lean)**:
  Replacing the second index $i + 1/2$ with $i - 1/2$ yields the MUSCL predictor described in the
  surrounding prose (`paper.tex:1135`) and used in the proof of Lemma 1 (`paper.tex:1160–1170`):
  $$S^{(1)}_i = S^n_i - \frac{\Delta t}{\Delta x}\Big(F^{n+1/2,M}_{i+1/2} - F^{n+1/2,M}_{i-1/2}\Big).$$
  With this repair (`Papers.arxiv_2310_16101.mprkcPredictor1D`), all downstream claims hold
  unconditionally: $O(h^3)$ one-step truncation error for 1D MPRKC and MPRKC-Trap
  (`Papers.arxiv_2310_16101.abs_mprkcOneStepError1D_le`,
  `Papers.arxiv_2310_16101.abs_mprkcTrapOneStepError1D_le`), and Lemma 1
  (`Papers.arxiv_2310_16101.mprkcAmpFactor_stable_iff`).

## Source & Attribution

- **Title**: *Accuracy analysis for explicit-implicit finite volume schemes on cut cell meshes*
- **Author(s)**: Sandra May, Fabian Laakmann
- **Copyright**: Copyright © 2023 Sandra May, Fabian Laakmann (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16101 (`arXiv:2310.16101v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, schemes, stability analyses, and convergence theorems in
`arXiv:2310.16101v1` are formalized inside `namespace Papers.arxiv_2310_16101` and proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Formalized results**:
  - **1D model problem & MUSCL-Trap one-step error (Sections 2.1.1–2.1.2)**: 1D linear advection
    PDE, cut-cell mesh geometry, explicit MUSCL / implicit trapezoidal fluxes, discrete
    conservation, exact leading $O(h^2)$ transition error terms at cells $i = \pm 1$ and $O(h^3)$
    truncation error elsewhere, plus single-cut-cell and periodic multi-cut-cell weighted $L^1$
    one-step bounds.
  - **Second-order global convergence in 1D (Section 2.1.3)**: invertibility and explicit resolvent
    of the $3 \times 3$ cut-cell implicit system, Wendroff–White modified grid function $\bar{w}$
    canceling the $O(h^2)$ transition error to $O(h^3)$ uniformly across all cells,
    **Assumption 2.1**, **Theorem 1** (second-order global convergence of 1D MUSCL-Trap in general
    norms, $L^\infty$, and weighted $L^1$), and an unconditional Lyapunov-norm non-vacuity witness
    on a genuine 1D cut-cell mesh with non-constant periodic data.
  - **Temporal quadrature analysis & 1D transition-error elimination (Sections 2.2.1–2.2.3)**:
    comparison of explicit midpoint vs. trapezoidal temporal quadrature (§2.2.1), matching-edge
    cancellation, transition mismatch, 1D `MUSCLmod` / `MUSCLmod-Trap` (§2.2.2, $O(h^3)$ truncation
    error and von Neumann stability under $0 < \lambda \le 1$), and 1D `MPRKC` / `MPRKC-Trap`
    (§2.2.3, $O(h^3)$ truncation error and **Lemma 1**, proved analytically for all
    $0 < \lambda \le 1$ via an exact Bernstein polynomial decomposition).
  - **2D cut-cell schemes & transition error analysis (Section 3)**: 2D linear advection PDE, 2D
    MUSCL and MPRKC CFL time steps, 2D cut-cell implicit trapezoidal update and conservation, 2D
    unsplit MUSCL scheme, exact $45^\circ$ MUSCL-Trap transition leading error
    $\frac{1}{4}(\Delta t^2 - \Delta t^3/h)(s_{xx} - s_{yy}) + O(h^3)$, and 2D `MUSCLmod-Trap` /
    `MPRKC-Trap` schemes with quadratic flux matching and $O(h^3)$ one-step truncation error
    bounds.
- **Note**: A subscript typo in the 1D MPRKC predictor formula (`paper.tex:1142`, Eq. `(15a)` in
  Section 2.2.3) is documented in `## Formalization Notes` together with formal counterexamples
  (`Papers.arxiv_2310_16101.mprkcOneStepErrorLiteralTypo1D_sq` and
  `Papers.arxiv_2310_16101.exists_one_lt_norm_mprkcLiteralTypoAmpFactor`) and the repaired
  predictor used for Lemma 1.
- **Numerical experiments**: Empirical convergence plots and numerical experiments (Sections 2.1,
  2.2, and 3) are illustrative computational tests rather than mathematical theorems and are not
  part of the formal proofs.

## Module Map

| Module | Paper Section | Key Declarations |
| --- | --- | --- |
| [`Papers/arxiv_2310_16101/`](Papers/arxiv_2310_16101/) | All | Top-level re-export of all 12 modules |
| [`Defs.lean`](Papers/arxiv_2310_16101/Defs.lean) | §2.1 | `IsLinearAdvectionSol1D`, `advectionSol1D`, `cutCellWidth`, `cutCellWidth_eq_singleSmallCellWidth`, `leastSquaresSlope1D`, `musclTrapPhi1D`, `musclTrapPhi1D_eq_nonuniformUpdate`, `oneStepError1D`, `sum_Icc_cutCellWidth_mul_musclTrapPhi1D`, `abs_intervalAverage_sub_cubicTaylorPoly_le` |
| [`BlockGrid.lean`](Papers/arxiv_2310_16101/BlockGrid.lean) | §2.1.2–2.1.3 | `BlockGrid`, `blockDomainLength`, `blockMusclTrapPhi`, `blockOneStepError`, `blockMusclTrap_error_decomp`, `sum_blockMusclTrapPhi_conservation`, `weightedL1Norm`, `weightedL1Seminorm` |
| [`OneStepError1D.lean`](Papers/arxiv_2310_16101/OneStepError1D.lean) | §2.1.1–2.1.2 | `leadingSecondOrderCoeff1D`, `abs_oneStepError1D_sub_leading_le`, `abs_oneStepError1D_uniform_le`, `abs_oneStepError1D_two_at_one_le`, `singleCutCell_weightedL1_le`, `blockGrid_weightedL1_le` |
| [`ImplicitSolve1D.lean`](Papers/arxiv_2310_16101/ImplicitSolve1D.lean) | §2.1.3 | `cutCellImplicitMatrix`, `det_cutCellImplicitMatrix`, `cutCellImplicitDet_pos`, `blockImplicitResolv`, `norm_blockImplicitResolv_le`, `blockMusclTrapStep`, `eq_blockMusclTrapPhi_iff_eq_blockMusclTrapStep` |
| [`WendroffWhite1D.lean`](Papers/arxiv_2310_16101/WendroffWhite1D.lean) | §2.1.3 | `blockExactAvg`, `blockOneStepError_exactAvg_{normal,K,zero,one}`, `wwGamma`, `wwGridFunc`, `wwGridFunc_sub_exactAvg_bound`, `wwGridFunc_oneStepError_bound` |
| [`SecondOrder1D.lean`](Papers/arxiv_2310_16101/SecondOrder1D.lean) | §2.1.3 (Ass. 2.1, Thm. 1) | `IsErrorPropagationStableWith`, `IsErrorPropagationStable`, `secondOrder_musclTrap_convergence_1D`, `secondOrder_musclTrap_convergence_1D_uniform`, `secondOrder_musclTrap_convergence_1D_linf`, `secondOrder_musclTrap_convergence_1D_l1`, `exists_secondOrder_musclTrap_witness_1D` |
| [`TemporalQuad1D.lean`](Papers/arxiv_2310_16101/TemporalQuad1D.lean) | §2.2.1 | `quadTaylorPoly`, `trueFlux1D`, `explicitMidpointFlux1D`, `trapezoidalTimeFlux1D`, `dt_mul_trapezoidalTimeFlux1D_eq_trapezoidalRule`, `abs_mixedTrapMidpoint_diff_error_le` |
| [`MusclMod1D.lean`](Papers/arxiv_2310_16101/MusclMod1D.lean) | §2.2.2 | `musclModFlux1D`, `musclModTrapOneStepError1D`, `abs_musclModOneStepError1D_le`, `abs_musclModTrapOneStepError1D_le`, `musclModAmpFactor`, `musclModAmpFactor_stable_iff_of_pos` |
| [`Mprkc1D.lean`](Papers/arxiv_2310_16101/Mprkc1D.lean) | §2.2.3 (Lemma 1) | `mprkcPredictor1D`, `mprkcFluxET1D`, `mprkcTrapOneStepError1D`, `abs_mprkcOneStepError1D_le`, `abs_mprkcTrapOneStepError1D_le`, `mprkcAmpFactor`, `mprkcAmpFactor_stable_iff`, `mprkcOneStepErrorLiteralTypo1D_sq`, `exists_one_lt_norm_mprkcLiteralTypoAmpFactor` |
| [`Schemes2D.lean`](Papers/arxiv_2310_16101/Schemes2D.lean) | §3 | `IsLinearAdvectionSol2D`, `cflTimeStepMUSCL2D`, `cflTimeStepMPRKC2D`, `cflTimeStepMPRKC2D_le_cflTimeStepMUSCL2D`, `CutCellMesh2D`, `trapPhi2D`, `sum_Icc_cellVolume_mul_trapPhi2D`, `quadTaylorPoly2D` |
| [`Muscl2D.lean`](Papers/arxiv_2310_16101/Muscl2D.lean) | §3 | `musclFluxX2D`, `musclFluxY2D`, `cartTrapFluxX2D`, `cartTrapFluxY2D`, `musclTrapTransition45OneStepError2D`, `abs_musclOneStepError2D_le`, `abs_cartTrapOneStepError2D_le`, `abs_musclTrapTransition45OneStepError2D_sub_leading_le`, `abs_musclTrapTransition45OneStepError2D_le_of_sxx_eq_syy` |
| [`Transition2D.lean`](Papers/arxiv_2310_16101/Transition2D.lean) | §3 | `musclModTrapOneStepError2D`, `mprkcTrapOneStepError2D`, `musclModFluxX2D_quad_eq_cartTrapFluxX2D`, `mprkcFluxETX2D_quad_eq_cartTrapFluxX2D`, `abs_musclModTrapOneStepError2D_le`, `abs_mprkcTrapOneStepError2D_le`, `abs_mprkcTrapOneStepError2D_ramp_le` |
