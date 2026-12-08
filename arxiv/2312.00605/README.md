# Formalization of `arXiv:2312.00605v4` — Edge Modes, Extended TQFT, and Measurement-Based Quantum Computation

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Edge modes, extended TQFT, and measurement based quantum computation*
- **Author(s)**: Gabriel Wong
- **Copyright**: Copyright © 2023 Gabriel Wong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00605 (`arXiv:2312.00605v4`); DOI: https://doi.org/10.1007/JHEP06(2025)205
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This package formalizes all mathematical constructions, identities, and theorems of Gabriel Wong's
`arXiv:2312.00605v4` (`main.tex`, Sections 2–7 and Appendices A–B) under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), documenting six minor repairable typographical or
normalization slips under `## Formalization Notes` below with explicit genuine-carrier
counterexamples in [`ErrataWitnesses.lean`](Papers/arxiv_2312_00605/ErrataWitnesses.lean).

General paper-independent foundations authored for this formalization live in `PaperLib/`:
- `PaperLib/RepresentationTheory/SU2/EulerDecomposition.lean`: `rotZ`, `rotX`, `rotY`,
  `hadamardSU2`, `ZXZ`/`ZYZ`/`XZXZ` Euler decompositions, and `eulerXZProd` chains.
- `PaperLib/AlgebraicTopology/HomotopyFieldTheory/TwistedFrobeniusCoproduct.lean`: left/right
  projective regular actions, `gaugeAction`, `casimirElem`, Frobenius normalized coproduct,
  iterated `tensorChain` coproduct/bond gauge symmetry, projective Peter–Weyl matrix-coefficient
  intertwiners, and `kleinMatrixAlgEquivTwisted`.

## Module Structure

- [`TuraevAlgebra.lean`](Papers/arxiv_2312_00605/TuraevAlgebra.lean) (Sec. 3.1–3.3): $\mathbb{Z}_n$ matter-field
  commutative Frobenius algebra on `AddMonoidAlgebra ℂ (ZMod n)`, closed $G$-equivariant Turaev
  algebra on `twistedMonoidAlgebra`, projective Pauli realization (`turaevEquivMatrix`), active
  vs. passive Born equivalence (`active_passive_bornProb_eq`), and commutative-cocycle no-go
  theorems (`not_exists_algHom_kleinTuraev_to_trivial`, `abelian_simulation_no_go`).
- [`OpenClosedMPS.lean`](Papers/arxiv_2312_00605/OpenClosedMPS.lean) (Sec. 4.1–4.3): dagger boundary category
  `BoundarySpace`, open interval fusion `openFusion`, projective Peter–Weyl matrix-coefficient
  intertwiners (`mpsIntertwiner_left`, `mpsIntertwiner_right`, `mpsTensorKet`), 3-qubit Bell
  teleportation (`teleportProject_eq`), 1D zigzag (`zigzag_1D`), and closed-to-open `zipperIso`.
- [`CoproductEncoding.lean`](Papers/arxiv_2312_00605/CoproductEncoding.lean) (Sec. 5.1): normalized `coproduct_capKet`,
  $e$-brane shrinkability (`ebraneaxiom_coproduct`), iterated isometric encoding
  `encodingLinearIsometry` (`i† i = 1`, `encodingMap_isometry`), bond-gauge invariance
  (`bondGaugeOp_comp_encodingMap`), and `KleinFour` chain/circle discretizations
  (`kleinChainAState_eq_sum_prod`, `kleinChainFluxState_eq_encodingMap`).
- [`LocalClusterGates.lean`](Papers/arxiv_2312_00605/LocalClusterGates.lean) (Sec. 5.2, Part I): multi-qubit $X$-basis
  `xBasisKet`, `hadamardOp`, `cphaseOp`, Bell prep/measurement (`bellPrep_eq`, `bellMeas_eq`),
  3-qubit MPS circuit tensor (`mpsCircuitTensor_eq`), and local `l̃`/`r̃` actions (`siteBlockLeftRep`,
  `siteBlockRightRep`, `kleinLatEquiv`).
- [`QubitClusterCircuit.lean`](Papers/arxiv_2312_00605/QubitClusterCircuit.lean) (Sec. 5.2, Part II): finite-depth
  `clusterRingCZ`, layered decomposition `oddLayerCZ ∘ evenLayerCZ`, exact MPS trace formula
  (`clusterRingState_eq_sum_mpsTrace`), flux sectors (`fluxSectorSubmodule`), repaired symmetry
  charges `chargeQ1`/`chargeQ2`, and stabilizers (`clusterStabilizer_clusterRingState`).
- [`GaugeHolonomy.lean`](Papers/arxiv_2312_00605/GaugeHolonomy.lean) (Sec. 6.1–6.2): bulk bond-gauge invariance
  (`qubitAState_bulkGauge`, `qubitFluxState_bulkGauge`), boundary twist law (`qubitFluxState_twistGauge`),
  stabilizer eigenvalues (`clusterStabilizer_qubitFluxState`), deterministic entanglement holonomy
  (`entanglementHolonomy_of_latticeFlux`), and stabilizer orbit transitivity
  (`fluxSector_stabilizer_transitive`).
- [`AdaptiveBasis.lean`](Papers/arxiv_2312_00605/AdaptiveBasis.lean) (Sec. 2.1, Sec. 7.2, App. B): alternating `ZX`
  Euler chains (`exists_eulerZXProd_eq`), $XY$ observable/basis (`xyObs_xyKet`), single-block
  gate teleportation (`xyBlockGate_eq`, `mpsBraEval_xyRef`), global adapted basis (`adaptedBasis`),
  conjugated MPS tensor (`adaptedBlockMPSMat_eq`), and stabilizer gauge action
  (`adaptedBasis_stabilizerGauge`).
- [`ProbabilisticMBQC.lean`](Papers/arxiv_2312_00605/ProbabilisticMBQC.lean) (Sec. 2.1, Sec. 7.1–7.2): state-preparation
  vs. rotated-flux programming (`symmetryBasisFluxProb_programmedLatticeState`,
  `clusterRingState_eq_sum_rotatedLatticeFluxState`), open-chain universality
  (`openClusterChain_bornProb_eq`), closed-circle adapted flux sectors, Born probability extraction
  (`adaptedFluxProb_clusterRingState`, `exists_adapted_angles_simulating_su2`), and non-vacuity
  witnesses.
- [`AppendixTeleportation.lean`](Papers/arxiv_2312_00605/AppendixTeleportation.lean) (App. A): superdense coding
  (`superdense_deterministic_decode`) and 6-qubit closed-loop teleportation equivalence
  (`clusterRingState_three_eq_bellLoop`, `bellLoop_ne_zero_iff`, `loop_twisted_holonomy_eq`).
- [`ErrataWitnesses.lean`](Papers/arxiv_2312_00605/ErrataWitnesses.lean): genuine-carrier counterexamples for the six
  minor source discrepancies recorded under `## Formalization Notes` below.
- [`Papers/arxiv_2312_00605/`](Papers/arxiv_2312_00605/): root barrel module.

## Scope & Notes

- Diagrams and figures (`cphase.pdf`, `BellPrep.pdf`, `BellMeas.pdf`, `MPSt.pdf`, `finitedep.pdf`,
  `encode.pdf`, `superdense1.pdf`, `IDloopcirc.pdf`, `loopcircuit2.pdf`, `adaptskn.pdf`, etc.)
  were inspected directly and formalized as concrete linear maps, basis states, and unitary
  circuits on `QubitSpace n` and `tensorChain`.
- In `OpenClosedMPS.lean`, `BoundarySpace` formalizes the paper's finite-dimensional Hilbert
  boundary category $\mathcal{B}$ using `CategoryTheory.DaggerCategory` from `PaperLib/`;
  because it is a thin finite-basis index wrapper (`ι : Type u` with `[Fintype ι] [DecidableEq ι]`)
  specific to this paper's Section 4.1 exposition, it lives directly in
  `Papers.arxiv_2312_00605`.

## Formalization Notes

All discrepancies below are relative to the compiled LaTeX source of Gabriel Wong,
*"Edge modes, extended TQFT, and measurement based quantum computation"*,
[`arXiv:2312.00605v4`](https://arxiv.org/abs/2312.00605) (DOI `10.1007/JHEP06(2025)205`).
Each item is a minor repairable typographical or normalization slip: the literal compiled formula
is refuted on its genuine mathematical carrier in [`ErrataWitnesses.lean`](Papers/arxiv_2312_00605/ErrataWitnesses.lean),
and its sharp repaired form together with all downstream consequences are proved under standard
Lean axioms.

1. **Comultiplication sign in $\mathbb{Z}_n$ matter Frobenius algebra (`main.tex:612`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`|q⟩ ↦ ∑ r, |q+r⟩ ⊗ |r⟩`)**: For $n \ge 3$, the literal `+` formula fails
     both the counit axiom $(\epsilon \otimes \mathrm{id}) \circ \delta = \mathrm{id}$ and the
     Frobenius relation $(\mathrm{id} \otimes \mu) \circ (\delta \otimes \mathrm{id}) = \delta \circ \mu$,
     although both coincide at $n = 2$ (`naiveMatterComul_eq_matterComul_two`).
   - **Counterexample**: `Papers.arxiv_2312_00605.naiveMatterComul_three_fails_counit_and_frobenius`
     and `Papers.arxiv_2312_00605.erratum_eq612_naive_matterComul` on `AddMonoidAlgebra ℂ (ZMod 3)`.
   - **Sharp repair**: Replacing `q + r` by `q - r` in `matterComul` yields a valid Frobenius
     coalgebra and `ExtendedFrobeniusAlgebra` for every $n \ge 1$ (`znMatter_isFrobenius`,
     `znMatterExtendedFrobenius`).

2. **Repeated-subscript typo in projective representation law (`main.tex:672`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`V_{g₁} V_{g₁} = b(g₁, g₂) V_{g₁ g₂}`)**: Setting both left-hand factors
     to $V_{g_1}$ gives $V_{g_1}^2$ instead of $V_{g_1} V_{g_2}$.
   - **Counterexample**: `Papers.arxiv_2312_00605.erratum_eq672_repeated_subscript` for
     $g_1 = (1, 0)$ and $g_2 = (0, 1)$ in `KleinFour` (`X^2 = 1 ≠ X Z`).
   - **Sharp repair**: `V_{g₁} V_{g₂} = b(g₁, g₂) V_{g₁ g₂}` (`pauliBasisMat_mul`, `capKet_mul`).

3. **Upper-index typos in the global SPT symmetry charges $Q_1, Q_2$ (`main.tex:1163–1164`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`Q₁ = ∏_{a=1}^{N-1} X_{2a-1}`, `Q₂ = ∏_{a=1}^{2N} X_{2a}`)**: On a $2N$-qubit
     ring (indexed $1, \dots, 2N$), $Q_1$ omits the final odd-indexed qubit $X_{2N-1}$ while $Q_2$
     runs up to site $4N$ beyond the $2N$-qubit Hilbert space.
   - **Counterexample**: `Papers.arxiv_2312_00605.erratum_eq1163_truncated_chargeQ1` shows that
     on `QubitSpace (2 * 2)` ($N = 2$), the truncated product omits the boundary $X$ factor and
     fails to commute with `clusterStabilizer 2 ⟨3, _⟩`, and at $N = 1$ fails to give eigenvalue
     `-1` on the `(0, 1)` flux sector.
   - **Sharp repair**: Full $N$-site sublattice products `chargeQ1` ($\prod_{k=0}^{N-1} X_{2k}$)
     and `chargeQ2` ($\prod_{k=0}^{N-1} X_{2k+1}$) satisfy `commute_chargeQ1_clusterStabilizer`,
     `commute_chargeQ2_clusterStabilizer`, `chargeQ1_qubitFluxState`, and `chargeQ2_qubitFluxState`.

4. **Missing cocycle factor $b(h, h^{-1})^{-1}$ in right regular / two-site gauge action (`main.tex:938` & `main.tex:1206`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`r(h)|g⟩ = b(g, h)|gh⁻¹⟩` and `b(h, g_{i+1}) b(g_i, h⁻¹) |g_i h⁻¹⟩ |h g_{i+1}⟩`)**:
     Using the unnormalized scalar `b(g, h⁻¹)` / `b(g, h)` fails to match `(rightInvMul)`
     multiplication by `dualOf b h = b(h, h⁻¹)⁻¹ |h⁻¹⟩` and fails to preserve the normalized
     coproduct when `b(h, h⁻¹) ≠ 1` (e.g., $h = (1, 1) \in \mathbb{Z}_2 \times \mathbb{Z}_2$ where
     $b(h, h) = -1$).
   - **Counterexample**: `Papers.arxiv_2312_00605.erratum_eq1206_unnormalized_right_action`
     shows `naiveBondAction h (coproduct 1) = -coproduct 1 ≠ coproduct 1` at $h = (1, 1)$.
   - **Sharp repair**: Including the inverse normalization `b(h, h⁻¹)⁻¹` (via `dualOf`, realized by
     `rightInvMul` in `TwistedFrobeniusCoproduct.lean` and `siteBlockRightRep` in
     `LocalClusterGates.lean`) restores `bondGaugeOp_comp_encodingMap` and
     `qubitFluxState_bulkGauge` for all $h \in \mathrm{KleinFour}$.

5. **Omitted overall $\pm 1$ phase in closed-loop teleportation operator equality (`main.tex:1520`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`U_{s₄ s₃ s₂ s₁} = Z^{s₅} X^{s₆}`)**: Under $s_5 = s_1 \oplus s_3$ and
     $s_6 = s_2 \oplus s_4$, $U_{s_4 s_3 s_2 s_1} = X^{s_4} Z^{s_3} X^{s_2} Z^{s_1}$ equals
     $Z^{s_5} X^{s_6}$ only up to a projective sign $(-1)^{s_3 s_2 \oplus s_5 s_6}$ coming from
     commuting Pauli $X$ and $Z$.
   - **Counterexample**: `Papers.arxiv_2312_00605.erratum_eq1520_omitted_pauli_sign` exhibits
     $(s_1, s_2, s_3, s_4) = (\mathrm{true}, \mathrm{false}, \mathrm{false}, \mathrm{true})$.
   - **Sharp repair**: `mpsGateOp_comp_of_xor`, `mpsGateOp_eq_smul_z_comp_x`, and
     `loop_twisted_gate_eq` make the exact projective sign explicit.

6. **Index typo in adapted-basis stabilizer update (`main.tex:1599`, `arXiv:2312.00605v4`)**
   - **Compiled formula (`h'_{i-1} = g h_i`)**: Writing $h'_i = h_i g^{-1}$ together with
     $h'_{i-1} = g h_i$ breaks conservation of the local pair product $h'_i h'_{i-1}$.
   - **Counterexample**: `Papers.arxiv_2312_00605.erratum_eq1599_stabilizer_index_typo` with
     $h_{i-1} = 1$, $h_i = (1, 0)$, $g = (0, 1)$.
   - **Sharp repair**: `h'_{i-1} = g h_{i-1}`, proved in full in `adaptedBasis_stabilizerGauge`
     (which also preserves all cumulative-flux dependencies `cumFlux`).
