# Formalization of `arXiv:2303.17308v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of François-Marie Le Régent and Pierre Rouchon,
*Heisenberg formulation of adiabatic elimination for open quantum systems with two time-scales*,
[`arXiv:2303.17308v2`](https://arxiv.org/abs/2303.17308).

## Formalization Notes

The notes below record source discrepancies identified while formalizing François-Marie Le Régent and Pierre Rouchon, *Heisenberg formulation of adiabatic elimination for open quantum systems with two time-scales* (`main.tex`, `arXiv:2303.17308v2`).

### 1. Subscript Ordering in Section 4

- **Source location**: `main.tex`, Section 4, lines 353 and 362–366, compared with Eqs. (12) and (13) (lines 376–384) and Lemma 2 (lines 387–391).
- **Note**:
  - Line 353 writes the perturbed Heisenberg adjoint invariance equation with row-indexed matrix entries $G_{d,d'}(\epsilon)$:
    $$(\mathcal{L}_0^* + \epsilon\mathcal{L}_1^*)(\mathbf{J}_d(\epsilon)) = \sum_{d'} G_{d, d'}(\epsilon)\,\mathbf{J}_{d'}(\epsilon),$$
    and lines 362–366 correspondingly write for order $n = 1$:
    $$\mathcal{L}_0^*(\mathbf{J}_d^{(1)}) + \mathcal{L}_1^*(\mathbf{J}_d) = \sum_{d'} G_{d, d'}^{(1)}\,\mathbf{J}_{d'}, \qquad G_{d, d'}^{(1)} = \mathrm{Tr}(\mathbf{S}_{d'}\,\mathcal{L}_1^*(\mathbf{J}_d)).$$
  - For $n \ge 2$, Eqs. (12) and (13) (lines 376 and 381) reverse the subscript order to column-indexed entries (matching the convention $F^{(n)}_{d',d}$ of Section 3, Eq. (8)):
    $$G_{d', d}^{(n)} = \mathrm{Tr}(\mathbf{S}_{d'}\,\mathcal{L}_1^*(\mathbf{J}_d^{(n-1)})), \qquad \mathbf{J}_d^{(n)} = \overline{\mathcal{R}}_0^*\!\left(\mathcal{L}_1^*(\mathbf{J}_d^{(n-1)}) - \sum_{d''=1}^{\bar{d}} \sum_{r=1}^n G_{d'', d}^{(r)}\,\mathbf{J}_{d''}^{(n-r)}\right).$$
  - Because $G^{(1)}$ is in general asymmetric, mixing the row-indexed formula $G^{(1)}_{\mathrm{row}}(d, d') = \mathrm{Tr}(\mathbf{S}_{d'}\mathcal{L}_1^*(\mathbf{J}_d))$ from line 364 directly into the column-indexed sum $\sum_{d''} \sum_{r=1}^n G^{(r)}_{d'', d}\,\mathbf{J}_{d''}^{(n-r)}$ of Eq. (13) at $n = 2$ (or matching line 353 directly with Eq. (12)) violates the order-$\epsilon^2$ Heisenberg adjoint invariance condition.
- **Compiling counterexample (`Papers/arxiv-2303.17308/FastManifold.lean`)**:
  - `qubitTwoScaleGKSL` and `qubitQuasiBasis` construct a concrete 2-level (`Fin 2`) open quantum system satisfying every standing hypothesis of `TwoScaleGKSL` and `HermitianQuasiBasis`, with pure $\sigma_z$-dephasing $\mathcal{L}_0$ ($\gamma_0 = 2$, $M_0 = 1$), perturbation Hamiltonian $\mathbf{H}_1 = \sigma_x$, jump operator $\mathbf{L}_{1,0} = |0\rangle\langle 1|$, and quasi-equilibrium basis $\mathbf{S}_d = \mathbf{J}_d = |d\rangle\langle d|$ ($d \in \{0, 1\}$).
  - Theorem `Papers.arxiv_2303_17308.qubit_sec4_mixed_index_counterexample` proves that $G^{(1)}_{\mathrm{row}}(0, 1) = 1 \neq 0 = G^{(1)}_{\mathrm{row}}(1, 0)$ and that substituting $G^{(1)}_{\mathrm{row}}$ into the second-order operator formula for $d = 0$ fails the order-$\epsilon^2$ invariance identity:
    $$\mathcal{L}_0^*(\mathbf{J}_{0,\mathrm{mixed}}^{(2)}) + \mathcal{L}_1^*(\mathbf{J}_0^{(1)}) \neq \sum_{d''} \left(G^{(1)}_{\mathrm{row}}(0, d'')\,\mathbf{J}_{d''}^{(1)} + \mathrm{Tr}(\mathbf{S}_{d''}\,\mathcal{L}_1^*(\mathbf{J}_0^{(1)}))\,\mathbf{J}_{d''}\right).$$
- **Resolution in the formalization**:
  - `FastManifold.lean` defines `HermitianQuasiBasis.fastGenCoeff` uniformly via column indexing $G^{(n)}_{d', d} = \mathrm{Re}\,\mathrm{Tr}(\mathbf{S}_{d'}\,\mathcal{L}_1^*(\mathbf{J}_d^{(n-1)}))$ for all $n \ge 1$ (`fastGenCoeff_eq_trace_of_pos`), so Eqs. (12) and (13) hold verbatim (`fastOpCoeff_eq_of_pos`, `fastOpCoeff_invariance_of_pos`), and exact perturbed adjoint invariance (`lEpsAdj_fastOp`) reads $(\mathcal{L}_0^* + \epsilon \mathcal{L}_1^*)(\mathbf{J}_d(\epsilon)) = \sum_{d'} G_{d', d}(\epsilon)\,\mathbf{J}_{d'}(\epsilon)$ (equivalently with $(G(\epsilon))^{\mathsf{T}}$ in line 353). Under this consistent convention, Lemma 2 (`lemma_fastInv`) holds in full generality.

## Source & Attribution

- **Title**: *Heisenberg formulation of adiabatic elimination for open quantum systems with two time-scales*
- **Author(s)**: François-Marie Le Régent, Pierre Rouchon
- **Copyright**: Copyright © 2023 François-Marie Le Régent, Pierre Rouchon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17308 (`arXiv:2303.17308v2`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, and proofs in Sections 2–5 of `main.tex` (`arXiv:2303.17308v2`) are formalized in `Papers.arxiv_2303_17308` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms or megatheorems.

- Sections 1 and 6 of the paper consist of introductory overview, infinite-dimensional open discussion, and numerical outlook remarks without numbered mathematical claims.
- Section 4 contains a subscript-transposition discrepancy between lines 353/362–366 and Eqs. (12)–(13). Consistent column-indexed coefficients $G^{(n)}_{d',d}$ are adopted throughout `FastManifold.lean`, and a concrete 2-level qubit GKSL counterexample to mixing the two conventions is proved in `qubit_sec4_mixed_index_counterexample` (see `## Formalization Notes`).

## Module Map

| Module | Paper Section | Key Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_17308/` | Umbrella | Publicly re-exports all paper modules |
| `SemigroupBounds.lean` | Analytical tools | Duhamel–Grönwall stability persistence, exponential Lipschitz bound, Neumann inverse `(1 + A)⁻¹` |
| `PowerSeries.lean` | Analytical tools | Catalan-majorant geometric bounds, vector `AnalyticAt ℝ`, Cauchy products, truncation estimates |
| `FrobeniusAdjoint.lean` | Section 2.2 | `frobeniusAdjoint`, `gklsAdjoint`, `frobeniusAdjoint_gklsGenerator`, `superopExp_frobeniusAdjoint` |
| `TwoScaleGKSL.lean` | Section 2.2 | `TwoScaleGKSL`, CPTP propagation, `k0Bar`, `range_k0Bar_eq_ker_l0`, `exp_conv_adjoint` |
| `QuasiEquilibria.lean` | Section 2.2 | `HermitianQuasiBasis`, `canonicalBasis`, invariant operators `J`, `k0Bar_eq_sum`, `fastSubspace0` |
| `ReducedResolvent.lean` | Sections 3–4 | Improper-integral reduced resolvents `r0Bar` and `r0BarAdj`, resolvent identities, uniqueness |
| `LinearPerturbation.lean` | Section 2.1 | `exists_analytic_slow_fast_blockDiag`, Hurwitz persistence, `slow_fast_ode_trajectory_evolution`, `Fin 1 ⊕ Fin 1` witness |
| `SlowManifold.lean` | Section 3 | `slowBasisCoeff`, `slowGenCoeff`, `slowBasis`, `slowGen`, `slowPropagator`, `lemma_slowdyn` (Lemma 1) |
| `FastManifold.lean` | Section 4 | `fastOpCoeff`, `fastGenCoeff`, `fastOp`, `fastSubspace`, `lemma_fastInv` (Lemma 2), `qubitTwoScaleGKSL`, `qubit_sec4_mixed_index_counterexample` |
| `SlowPropagator.lean` | Section 5 | `kEpsT`, `overlapMatrix`, `isCompl_slowSubspace_fastSubspace`, `slowSubspace_unique_of_invariant`, `lemma_approx` (Lemma 3) |
| `SecondOrderApprox.lean` | Section 5 | `slowGenCoeff_two_coe`, `slowGen2`, `slowPropagator2`, `approxSlowMap2`, `lemma_approx2` (Lemma 4), `qubit_joint_slow_fast_nonvacuity` |

## Key Formalized Results

- **Section 2.1 (Linear singular perturbations)**: `exists_analytic_slow_fast_blockDiag` and `slow_fast_ode_trajectory_evolution` construct real-analytic `P(ε)`, `Δ(ε)`, `Γ(ε)` block-diagonalizing $A_0 + \epsilon A_1$, prove Hurwitz stability persistence for $\Gamma(\epsilon)$, and decompose ODE trajectories into slow and fast invariant subspaces.
- **Section 2.2 (Two-time-scale GKSL systems)**: `TwoScaleGKSL` and `HermitianQuasiBasis` establish CPTP propagation (`isCPTP_superopExp_lEps`, `isCPTP_k0Bar`), existence of a positive-dimensional orthonormal Hermitian basis of $\mathcal{D}_0$ (`canonicalBasis`), biorthogonal invariant operators $\mathbf{J}_d$, and the channel formula $\overline{\mathcal{K}}_0(\rho_0) = \sum_d \mathrm{Tr}(\mathbf{J}_d \rho_0)\mathbf{S}_d$.
- **Section 3 (Slow manifold, Lemma 1)**: `lemma_slowdyn` constructs real-analytic $\mathbf{S}_d(\epsilon)$ and $F(\epsilon)$, proves exact invariance $(\mathcal{L}_0 + \epsilon \mathcal{L}_1)(\mathbf{S}_d(\epsilon)) = \sum_{d'} F_{d',d}(\epsilon)\mathbf{S}_{d'}(\epsilon)$, intertwines the full semigroup with $\exp(t F(\epsilon))$, and proves coordinate uniqueness.
- **Section 4 (Fast manifold, Lemma 2)**: `lemma_fastInv` constructs real-analytic linearly independent Hermitian operators $\mathbf{J}_d(\epsilon)$ satisfying $\mathrm{Tr}(\mathbf{J}_d(\epsilon)\mathbf{S}_{d'}) = \delta_{d,d'}$, invariance of $\mathcal{F}_\epsilon = \bigcap_d \ker \mathrm{Tr}(\mathbf{J}_d(\epsilon)\cdot)$, and uniform $\epsilon$-independent exponential decay at rate $\gamma_0 / 2$.
- **Section 5 (Slow propagator & second-order TPCP approximation, Lemmas 3–4)**: `isCompl_slowSubspace_fastSubspace` and `slowSubspace_unique_of_invariant` establish $\mathcal{D}_\epsilon \oplus \mathcal{F}_\epsilon = M_n(\mathbb{C})$ and dynamical/geometric uniqueness of $\mathcal{D}_\epsilon$; `lemma_approx` proves exponential shadowing precision for $\mathcal{K}_{\epsilon,T}(\rho_0)$; `slowGenCoeff_two_coe` proves $F^{(2)}_{d',d} = \mathrm{Tr}(\mathcal{L}_1^*(\mathbf{J}_{d'})\,\overline{\mathcal{R}}_0(\mathcal{L}_1(\mathbf{S}_d)))$; `lemma_approx2` proves $O(\epsilon^2)$ proximity to $\mathcal{K}_{\epsilon,\bar{T}/\epsilon}$ on the slow timescale $\bar{T}/\epsilon$; and `qubit_joint_slow_fast_nonvacuity` verifies all assumptions and nontrivial slow dynamics jointly on `qubitTwoScaleGKSL`.
