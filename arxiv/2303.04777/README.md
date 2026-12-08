# LMI-based Data-Driven Robust Model Predictive Control (`arXiv:2303.04777v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *LMI-based Data-Driven Robust Model Predictive Control* by Hoang Hai Nguyen, Maurice Friedel, and Rolf Findeisen (`arXiv:2303.04777v1`).

## Formalization Notes

- **Title**: *LMI-based Data-Driven Robust Model Predictive Control*
- **Authors**: Hoang Hai Nguyen, Maurice Friedel, Rolf Findeisen
- **Source Version**: `arXiv:2303.04777v1`

None.

## Source & Attribution

- **Title**: *LMI-based Data-Driven Robust Model Predictive Control*
- **Author(s)**: Hoang Hai Nguyen, Maurice Friedel, Rolf Findeisen
- **Copyright**: Copyright © 2023 Hoang Hai Nguyen, Maurice Friedel, Rolf Findeisen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04777 (`arXiv:2303.04777v1`); arXiv eess.SY (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

Every declaration in `Papers/arxiv_2303_04777/` lives inside `namespace Papers.arxiv_2303_04777` and is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproved conjecture or preprint hypotheses.

- **Sections 2–5 (`Sec2.tex`, `Sec3.tex`, `Sec4.tex`, `Sec4B.tex`)**: All compiled definitions (Definition 1, Definition 2), standing constraint and vertex-data assumptions (Assumption 1, Assumption 2), background conic optimization lemmas (Lemma 2.3, Lemma 3.1), main synthesis theorems (Theorem 3.2, Theorem 4.1, Theorem 5.1), and horizon-independence / online receding-horizon and measurement-append properties (Remark 1, Remark 2) are formalized with full proofs.
- **Section 6 (`Sec5.tex`, numerical examples)**: The numerical CVX/SDPT3 solver runs and empirical time-series plots (`Figures/plotpolytop.png`, `Figures/robotarm.png`, `Figures/plotlure.png`) are represented mathematically by the exact Section 6.1 angular positioning LPV model and Section 6.2 flexible link robotic arm Lur'e model, sharp proof of the trigonometric sector bound $\gamma(z) = \sin z + z$ for $\beta \ge 2$, Schur-stability proofs for both reported feedback gains, and explicit single-trajectory SDP feasibility certificates instantiating `theorem1_nominal`, `theorem2_varying`, and `theorem3_lure_scalar` end-to-end.

## Module Map

### Paper Modules (`Papers/arxiv_2303_04777/`)

- `Papers/arxiv_2303_04777/Basic.lean`: Abstract data informativity (`IsInformativeFor`), shifted input-state data matrices and consistent LTI models (`ltiConsistentSystems`), van Waarde–Camlibel matrix Finsler bridge (`lemma_waarde`, Lemma 2.3), quadratic data-consistency equation (`mem_ltiConsistentSystems_iff_quad_eq_zero`), polyhedral state/input constraints (`stateConstraintSet`, `inputConstraintSet`, `coupledConstraintSet`), infinite-horizon quadratic cost (`infiniteHorizonCost`), and ellipsoid-in-polyhedron containment (`lemma_ellipsoid`, Lemma 3.1; `closedLoop_constraints_of_lmi`).
- `Papers/arxiv_2303_04777/NominalMPC.lean`: Nominal LMI-based data-driven MPC (`IsNominalSdpFeasible`, `theorem1_nominal`, Theorem 3.2), square-root-free block Schur complement equivalences, matrix Finsler characterization (`nominal_finsler_iff`), online recursive state feasibility (`IsNominalSdpFeasible.along_trajectory`), and online data-append monotonicity (`IsNominalSdpFeasible.append_data`).
- `Papers/arxiv_2303_04777/PolytopicMPC.lean`: Polytopic plant hull (`polytopicPlantHull`), time-varying LPV closed-loop rollouts (`lpvClosedLoopTrajectory`), vertex data consistency (`IsVertexDataConsistent`), Schur-block convexity across the polytope (`convex_lyapunovSchurBlock_posDef`), and robust polytopic MPC synthesis (`IsPolytopicSdpFeasible`, `theorem2_varying`, Theorem 4.1).
- `Papers/arxiv_2303_04777/LureMPC.lean`: Uncertain Lur'e systems (`lureTrajectory`, `lureClosedLoopTrajectory`, `lureConsistentSystems`), multi-channel and scalar sector-bounded nonlinearities (`IsSectorBounded`, `IsScalarSectorBounded`, `sectorBoundMatrix`), $7 \times 7$ and $3 \times 3$ Lur'e LMI block scaling and S-procedure reductions, and robust Lur'e MPC synthesis (`IsLureSdpFeasible`, `theorem3_lure`, `theorem3_lure_scalar`, Theorem 5.1).
- `Papers/arxiv_2303_04777/AngularPositioningExample.lean`: Section 6.1 angular positioning LPV system on `Fin 2`, polytope membership for $\delta \in [0.1, 10]$, Schur stability of the reported feedback gain, and end-to-end rational SDP certificate instantiating `theorem1_nominal` and `theorem2_varying` (`angular_closedLoop_guarantees`).
- `Papers/arxiv_2303_04777/RoboticArmExample.lean`: Section 6.2 flexible link robotic arm Lur'e system on `Fin 4`, sharp trigonometric sector bound `IsScalarSectorBounded β robotArmGamma ↔ 2 ≤ β`, Schur stability of the reported feedback gain, and single-trajectory SDP certificate instantiating `theorem3_lure_scalar` directly on the 4-state robotic arm (`robotArm_closedLoop_guarantees`).

### Reusable Conic Optimization Prerequisites (`PaperLib/`)

- `PaperLib/Optimization/Conic/EllipsoidContainment.lean`: Support-function and Schur-LMI characterizations of ellipsoid containment in closed and open halfspaces and polyhedra.
- `PaperLib/Optimization/Conic/MatrixFinsler.lean`: Strict `PosDef` block Schur complements and the van Waarde–Camlibel matrix Finsler theorem over `Matrix.pinv`.
