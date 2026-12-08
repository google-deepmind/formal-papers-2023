# High-order quasi-Helmholtz Projectors: Definition, Analyses, Algorithms (`arXiv:2308.15331v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, algebraic projector identities, invariance theorems, complex electric field integral equation (EFIE) preconditioning identities, and low-frequency spectral conditioning asymptotics from Johann Bourhis, Adrien Merlini, and Francesco P. Andriulli, *High-order quasi-Helmholtz Projectors: Definition, Analyses, Algorithms* (`arXiv:2308.15331v1`).

## Source & Attribution

- **Title**: *High-order quasi-Helmholtz Projectors: Definition, Analyses, Algorithms*
- **Author(s)**: Johann Bourhis, Adrien Merlini, Francesco P. Andriulli
- **Copyright**: Copyright © 2023 Johann Bourhis, Adrien Merlini, Francesco P. Andriulli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15331 (`arXiv:2308.15331v1`, `arXiv:2308.15331v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [`Papers/arxiv_2308_15331/`](Papers/arxiv_2308_15331/): Top-level umbrella module re-exporting all formalization modules.
- [`Papers/arxiv_2308_15331/ProjectorAlgebra.lean`](Papers/arxiv_2308_15331/ProjectorAlgebra.lean):
  - Normal-equation Moore–Penrose identity `mul_pinv_transpose_mul_self_mul_transpose` and orthogonal quasi-Helmholtz projectors `qhNonSolenoidalProj`, `qhSolenoidalProj` (Section III-A, Eqs. (20)–(22)).
  - Abstract high-order Star matrix `abstractStarMatrix` induced by an injective linear charge-space testing operator `L : P →ₗ[ℝ] (J → ℝ)`, explicit interpolatory point-evaluation (`pointEvalTestingOperator`) and $L^2(\Gamma)$ integral (`integralTestingOperator`) realizations, solenoidal nullspace and Loop–Star orthogonality, rank-nullity and $p$-th order GWP degree-of-freedom dimension formulas (`gwpBasisCard`, `cellPolyCard`), and Loop–Star decomposition completeness (Section II Eqs. (5)–(7); Section III-A Eqs. (14)–(19); Section III-B Eq. (31)).
  - Basis factorization (`divCoeffMatrix`, `operatorBasisMatrix`), right-equivalence `exists_isUnit_abstractStarMatrix_eq_mul` (Proposition 1), and invariance `qhNonSolenoidalProj_abstractStarMatrix_eq`, `qhSolenoidalProj_abstractStarMatrix_eq` across all injective charge-space testing operators (Corollary 1).
- [`Papers/arxiv_2308_15331/PreconditionedEFIE.lean`](Papers/arxiv_2308_15331/PreconditionedEFIE.lean):
  - Complex lifting `realMatToComplex` and scalar-potential annihilation identities `qhSolenoidalProj_complex_mul_th_eq_zero`, `th_mul_qhSolenoidalProj_complex_eq_zero` (Section III-B, Eq. (32)).
  - Discretized EFIE operator `efieMatrix`, quasi-Helmholtz preconditioner `qhPrecondMatrix`, explicit inverse `qhPrecondInvMatrix`, and preconditioned system equivalence `precond_system_iff` (Section II, Eq. (9); Section III-B, Eqs. (34)–(36)).
  - Cancellation-enforced 5-term expansion `qhPrecondMatrix_mul_efieMatrix_mul_eq`, static-subtracted right-hand-side evaluation `qhPrecondMatrix_mulVec_eq_of_sub_mem_ker`, and solenoidal/non-solenoidal current splitting `qhSolCurrent`, `qhNonSolCurrent` (Section IV, Eqs. (37)–(39)).
- [`Papers/arxiv_2308_15331/LowFrequencyConditioning.lean`](Papers/arxiv_2308_15331/LowFrequencyConditioning.lean):
  - Norm-balancing scaling factor `qhScalingConst`, static limit operator `qhLimitMatrix`, norm-balancing identity `norm_smul_sol_eq_norm_smul_th_of_qhScalingConst`, and nonsingularity `isUnit_qhLimitMatrix` (Section III-B, Eq. (35)).
  - Low-frequency convergence and $O(1)$ spectral condition-number stabilization of the preconditioned EFIE as $k \to 0^+$ (`tendsto_precond_efieMatrix_l2CondNumber_nhdsWithin_zero`, `isBigO_precond_efieMatrix_l2CondNumber_nhdsWithin_zero`).
  - Exact $\Theta(k^{-2})$ and $O(k^{-2})$ low-frequency conditioning breakdown of the unpreconditioned EFIE as $k \to 0^+$ (`tendsto_sq_mul_efieMatrix_l2CondNumber_nhdsWithin_zero`, `isTheta_efieMatrix_l2CondNumber_nhdsWithin_zero`, `isBigO_efieMatrix_l2CondNumber_nhdsWithin_zero`; Section II, Eq. (13)).
  - Concrete non-degenerate intended-domain witness `exists_efie_preconditioning_and_breakdown_witness_fin_two`.

## Scope

- **Scope**: Formalizes all mathematical definitions, algebraic identities, invariance theorems (Proposition 1 and Corollary 1), preconditioning equations, and spectral conditioning asymptotics in Sections II–IV of `arXiv:2308.15331v1`. Section V of the preprint reports empirical BEM numerical plots (unit sphere condition numbers and radar cross sections, interlocked Möbius rings, and airliner surface currents) rather than mathematical theorems, and is not part of the formalized mathematical claims.
