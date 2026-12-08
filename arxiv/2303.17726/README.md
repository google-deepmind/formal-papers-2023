# Formalization of `arXiv:2303.17726v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sergey M. Sergeev, *"On difference equations with `$B$'-type solitons on
three dimensional lattice"* (`arXiv:2303.17726v1`, `main.tex`),
contained in `namespace Papers.arxiv_2303_17726` and exported via
[Papers/arxiv_2303_17726/](Papers/arxiv_2303_17726/).

## Source & Attribution

- **Title**: *On difference equations with `$B$'-type solitons on three dimensional lattice*
- **Author(s)**: Sergey Sergeev
- **Copyright**: Copyright © 2023 Sergey Sergeev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17726 (`arXiv:2303.17726v1`); arXiv nlin.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Formalization Notes

- **Axiom profile**: Every declaration across all modules in `Papers/arxiv_2303_17726/` is proved
  with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
  with no custom axioms.
- **Full compiled-paper coverage**: The formalization covers Sections 1–4 and Appendix A of
  `arXiv:2303.17726v1` in full generality over arbitrary fields `K` (and commutative rings `R` /
  `ℝ` where appropriate) for arbitrary soliton genus `g : ℕ` and mode count `N : ℕ`:
  - **Section 1 (`EulerLattice.lean`)**: Elementary rotation matrices $X_{12}, X_{13}, X_{23}$
    in `SO(3)` bridged to `Dynamics.rotMatZ`, `Dynamics.rotMatY`, `Dynamics.rotMatX`, global
    `SO(3)` surjectivity of both the `12-13-23` and opposite `23-13-12` Euler factorizations
    (`exists_euler121323_real_eq`, `exists_euler231312_real_eq`, `exists_isEulerFlip_real`),
    non-gimbal-lock uniqueness on the open locus `0 < cos θ` / `cos θ' ≠ 0`
    (`euler121323_real_unique`, `isEulerFlip_unique_of_cos_ne_zero`), and the rational `R`-map
    (`eulerRMap`, `isEulerFlip_eulerRMap`).
  - **Section 2 (`EulerLattice.lean`)**: 3D cubic lattice shifts `latShift*` on `ℤ × ℤ × ℤ`
    (clarifying the printed `ℤ²` domain typo at `main.tex:160` to the 3D coordinates
    `(n₁, n₂, n₃)` immediately defined in Eq. (2.1), `main.tex:162`), the repaired
    cosine-square parameterization `SatisfiesEulerCosSq`, the radical relation `IsEulerRadicalSq`,
    and derivation of the 3D Euler lattice equation `SatisfiesEulerLatticeEq`
    (`eulerFlip_implies_latticeEq`).
  - **Section 3 (`ThetaFunctions.lean`, `BKPFactorization.lean`, `AKPFayIdentities.lean`)**:
    Cayley cross-ratio `cayleyE`, shift exponents `solitonShiftOmega`, scattering phases
    `akpPhase`/`bkpPhase`/`kdvPhase`, general `g`-soliton AKP $\Theta$-function `thetaA`/`thetaAFin`
    (recursive contraction principle, subset-product sum, and Cauchy matrix determinant
    `det(I + D C)` via `Matrix.det_one_add_diagonal_mul_cauchy`), general `g`-soliton BKP
    $\tau$-function `tauB`/`tauBFin` (subset-product sum and Pfaffian formula via
    `Matrix.IsAlternating.pfaffian`), KdV $\Theta_{\mathrm{KDV}}$ reduction, and complete-square
    and bilinear shifted factorizations `thetaAFin_bkpPaired_eq_tauBFin_sq` ($\Theta_A = \tau_B^2$,
    Statement 3.1) and `thetaAFin_bkpShiftedPaired_eq_tauBFin_mul_shift`
    ($\Theta_A = \tau_B \tau_{B,k}$, Statement 3.2), plus master 4-parameter AKP Fay and bilinear
    shift identities (`akpFay4`, `akpBilinearShift`, `akpCrossShift_u`, `akpCrossShift_v`) via
    Desnanot–Jacobi condensation (`Matrix.det_interiorCore_mul_det`).
  - **Section 4 (`LatticeSolutions.lean`)**: Explicit `g`-soliton KdV solution (`Statement 4.1`:
    `kdvLatticeField_statement`, `kdvLatticeField_factor3`, `kdvLatticeField_isEulerRadicalSq`,
    `kdvLatticeField_satisfiesEulerLatticeEq`) and `2g`-soliton `B`-type paired solution
    (`Statement 4.2`: `bkpTypeALatticeField_statement`, `bkpTypeALatticeField_factor3`,
    `bkpTypeALatticeField_isEulerRadicalSq`, `bkpTypeALatticeField_satisfiesEulerLatticeEq`),
    together with rational non-vacuity witnesses (`kdvLatticeField_nonvacuity_witness`,
    `bkpTypeALatticeField_nonvacuity_witness`).
  - **Appendix A (`HirotaMiwaReduction.lean`)**: General `N`-soliton AKP triple solution
    (`Statement 4.3`, numbered sequentially in the compiled LaTeX of Appendix A:
    `akpTripleField_satisfiesAKPCubicSystem`) to the coupled cubic lattice
    system `SatisfiesAKPCubicSystem`, specialization under the `B`-type pairing
    (`akpTripleField_bkpPairedModes_eq`, `akpCubicSystem_bkpPaired_factor`), full reduction to the
    Hirota–Miwa bilinear equation `SatisfiesHirotaMiwaEq` (`tauBLatticeField_satisfiesHirotaMiwaEq`),
    and explicit 2-soliton rational witness `appendixA_nonvacuity_witness`.
- **Reused upstream infrastructure**: Reuses `PaperLib.Dynamics.RigidBody.EulerAngles`
  (`Dynamics.rotMatX`, `Dynamics.rotMatY`, `Dynamics.rotMatZ`),
  `TauCeti.Analysis.SpecialFunctions.Trigonometric.UnitInterval`
  (`TauCeti.exists_cos_sin_two_pi_mul_eq`), `PaperLib.Analysis.TotalPositivity.PosDefCriterion`,
  `PaperLib.LinearAlgebra.Determinant.Cauchy`, `PaperLib.LinearAlgebra.Determinant.Pfaffian`,
  `PaperLib.LinearAlgebra.Determinant.Condensation`, and `TauCeti.GroupTheory.Perm.Inversion`.

## Module Map

| File | Paper section(s) | Main formal content |
| :--- | :--- | :--- |
| [Papers/arxiv_2303_17726/](Papers/arxiv_2303_17726/) | Umbrella | Publicly imports and exports all six submodules |
| [EulerLattice.lean](Papers/arxiv_2303_17726/EulerLattice.lean) | Sec. 1–2 (Eqs. (1.1)–(2.5)) | `SO(3)` Euler decompositions, opposite-order flip, `R`-map, 3D lattice equation (2.4), source-typo counterexamples |
| [ThetaFunctions.lean](Papers/arxiv_2303_17726/ThetaFunctions.lean) | Sec. 3 (Eqs. (3.5)–(3.7)), Eq. (4.1) | Cross-ratios, shift exponents, AKP/BKP/KdV phases, recursive/sum/determinant/Pfaffian theta functions |
| [BKPFactorization.lean](Papers/arxiv_2303_17726/BKPFactorization.lean) | Sec. 3, Statements 3.1 & 3.2 (Eqs. (3.13), (3.16)–(3.17)) | Rank-one alternating determinant lemma and arbitrary-genus factorizations $\Theta_A = \tau_B^2$, $\Theta_A = \tau_B \tau_{B,k}$ |
| [AKPFayIdentities.lean](Papers/arxiv_2303_17726/AKPFayIdentities.lean) | Sec. 4 & App. A prerequisites | Permutation invariance, Miwa half/elementary shifts, 4-parameter Fay identity `akpFay4`, bilinear 2- and 3-shift identities |
| [LatticeSolutions.lean](Papers/arxiv_2303_17726/LatticeSolutions.lean) | Sec. 4, Statements 4.1 & 4.2 (Eqs. (4.4), (4.6), (2.4)) | KdV `g`-soliton and `B`-type `2g`-soliton solutions to Eq. (2.4) and non-vacuity witnesses |
| [HirotaMiwaReduction.lean](Papers/arxiv_2303_17726/HirotaMiwaReduction.lean) | Appendix A, Statement 4.3 (Eqs. (A.1), (A.4)) | AKP triple solution to Eq. (A.1), reduction to the Hirota–Miwa equation (A.4), non-vacuity witness |

## Formalization Notes

Two minor typographical discrepancies observed in the compiled source text of Sergey M. Sergeev,
*"On difference equations with `$B$'-type solitons on three dimensional lattice"*
(`main.tex`, `arXiv:2303.17726v1`)—at `main.tex:174` (Eq. (2.3)) and `main.tex:210` (Eq. (3.3))—are
documented below together with machine-checked counterexamples and repairs in
`Papers/arxiv_2303_17726/`.

All counterexamples and repairs are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

### 1. Denominator typo in the $\cos^2 \theta$ identification (Eq. (2.3), `main.tex:174`, Section 2)

- **Compiled source expression (`arXiv:2303.17726v1`, `main.tex:174`)**:
  $$\cos^2\theta = \eta_2^2\, \frac{\vartheta_2 \vartheta_{123}}{\vartheta_{12}\vartheta_{13}}$$
- **Mathematical discrepancy**:
  The denominator prints $\vartheta_{12}\vartheta_{13}$ rather than
  $\vartheta_{12}\vartheta_{23}$. In the opposite-order Euler flip
  $X_{12}(\phi) X_{13}(\theta) X_{23}(\psi) = X_{23}(\psi') X_{13}(\theta') X_{12}(\phi')$
  (Eq. (1.2)), equating the $(1, 1)$ matrix entries requires
  $\cos^2\phi \cos^2\theta = \cos^2\theta' \cos^2\phi'$. Combining the remaining five
  identifications of Eqs. (2.2)–(2.3) (`main.tex:166-175`) forces
  $\cos^2\theta = \eta_2^2 \frac{\vartheta_2 \vartheta_{123}}{\vartheta_{12}\vartheta_{23}}$
  whenever $\vartheta, \vartheta_1, \vartheta_2, \vartheta_3, \vartheta_{12}, \vartheta_{13}, \vartheta_{23} \neq 0$.
- **Machine-checked counterexample**:
  `Papers.arxiv_2303_17726.erratum_tau2_theta_counterexample`
  (`Papers/arxiv_2303_17726/EulerLattice.lean`) exhibits explicit real Euler parameters
  satisfying `IsEulerFlip` and `SatisfiesEulerCosSq` with $\eta_1 = \eta_2 = \eta_3 = 1$ and
  strictly positive lattice shifts ($\vartheta_{13} \neq \vartheta_{23}$) for which
  $\frac{\vartheta_2 \vartheta_{123}}{\vartheta_{12}\vartheta_{13}}$ differs from both
  $\cos^2\theta$ and $(\cos^2\theta' \cos^2\phi') / \cos^2\phi$.
- **Formalized repair**:
  `Papers.arxiv_2303_17726.SatisfiesEulerCosSq` (`Papers/arxiv_2303_17726/EulerLattice.lean`)
  uses the repaired denominator `latShift12 ϑ n * latShift23 ϑ n`, from which
  `Papers.arxiv_2303_17726.eulerFlip_implies_latticeEq` derives Eqs. (2.5) and (2.4).

### 2. Numerator factor typo in the AKP scattering phase (Eq. (3.3), `main.tex:210`, Section 3)

- **Compiled source expression (`arXiv:2303.17726v1`, `main.tex:210`)**:
  $$S_A = \frac{(x - x')(y - x')}{(x - y')(y - x')}$$
- **Mathematical discrepancy**:
  The second factor in the numerator prints $(y - x')$ instead of $(y - y')$, canceling with
  the denominator factor $(y - x')$ and reducing the printed formula to $(x - x') / (x - y')$.
  As written, the formula violates invariance under exchanging the two soliton modes
  $(x, y) \leftrightarrow (x', y')$ and fails to specialize at $y = -x, y' = -x'$ to the
  KdV scattering phase $S_{\mathrm{KDV}} = E(x, x')^2 = ((x - x') / (x + x'))^2$ (Eq. (3.19),
  `main.tex:321-324`).
- **Machine-checked counterexample**:
  `Papers.arxiv_2303_17726.erratum_akpPhase_counterexample`
  (`Papers/arxiv_2303_17726/EulerLattice.lean`) verifies at $(x, y, x', y') = (2, 3, 5, 7) \in \mathbb{Q}^4$
  that the literal expression violates two-soliton exchange symmetry and fails the KdV
  specialization $(y, y') = (-x, -x')$.
- **Formalized repair**:
  `Papers.arxiv_2303_17726.akpPhase` (`Papers/arxiv_2303_17726/ThetaFunctions.lean`) uses
  $((x - x')(y - y')) / ((x - y')(y - x'))$, restoring `akpPhase_symm`, `akpPhase_kdv`, the
  Cauchy determinant representation `thetaAFin_eq_det`, and all downstream factorization and
  lattice identities.
