# Formalization of *Self-adjointness of a simplified Dirac interaction operator without any cutoffs*

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Mads J. Damgaard, *Self-adjointness of a simplified Dirac interaction operator without any cutoffs* (`arXiv:2311.12870v4`), strictly inside `namespace Papers.arxiv_2311_12870`.

All compiled mathematical statements in the paper (Sections 2–8, Proposition 1, and Appendix A) are proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external axiomatic assumptions. Five local proof/equation discrepancies in `arXiv:2311.12870v4` were identified during formalization; each has a genuine-carrier counterexample theorem and a verified repair recorded in [Formalization Notes](#formalization-notes). Appendices B and C of `main.tex` are informal outlook discussions on future extensions (adding free energy $\hat H_0$ and handling perturbed QED vacua) containing no formal definitions or numbered theorems/propositions/lemmas.

## Source & Attribution

- **Title**: *Self-adjointness of a simplified Dirac interaction operator without any cutoffs*
- **Author(s)**: Mads J. Damgaard
- **Copyright**: Copyright © 2023 Mads J. Damgaard (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12870 (`arXiv:2311.12870v4`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results & Source Correspondence

| Paper Reference | Description | Lean Declaration(s) (`Papers.arxiv_2311_12870.*`) |
| :--- | :--- | :--- |
| Section 2 (Eqs. (6), (7)) | Fock space $\mathbf{H}$, creation/annihilation operators $\hat A^+_{n-1}$, $\hat A^-_n$, $\hat A$ | `FockHilbert`, `aPlusSector`, `aMinusSector`, `aOpSector` |
| Section 3 (Eqs. (11)–(16)) | Weights $p_n$, shells $E_n$, sets $F_n$, projections $\hat 1_T, \hat 1_{T^\complement}$, domains $V, U, \mathrm{Dom}(\hat H_\mathrm{I})$ | `pWeight`, `shellE`, `setF`, `projT`, `projTCompl`, `inDomainV`, `inDomainU`, `inDomainH`, `diracInteractionOp` |
| Proposition 1 | $\mathrm{Dom}(\hat H_\mathrm{I})$ is dense in $\mathbf{H}$ and $\hat H_\mathrm{I}$ is self-adjoint | `proposition_1`, `dense_domain_diracInteractionOp`, `isSelfAdjoint_diracInteractionOp` |
| Section 4 (Eqs. (20), (24)) | Disjointness $F_{n-1}\times\mathbb{R}^3 \subseteq F_n^\complement$, recursive candidate tower $\ket{\chi}$, $W \subseteq V$ | `extendPhotonSet_setF_subset_compl`, `mkCandidateChi`, `candidateSetW`, `candidateSetW_subset_inDomainV` |
| Section 5 (Eqs. (35), (59)) | Last-coordinate cancellation, off-last $L^2$ bounds, $W \subseteq U$ and $W \subseteq \mathrm{Dom}(\hat H_\mathrm{I})$ | `aMinusTerm_last_chiStep_add_aPlusSector`, `norm_offLastAMinusKet_le_half`, `candidateSetW_subset_inDomainH` |
| Section 6 | Smooth compact-support candidate construction (`repairedSetD`) and density of $\mathrm{Dom}(\hat H_\mathrm{I})$ | `repairedSetD`, `tendsto_mkCandidateChi_repairedSetD`, `dense_domain_diracInteractionOp` |
| Section 7 (Eq. (79)) | Shell lower bound, fiber integrability, uncutoff Fubini pairing, and symmetry of $\hat H_\mathrm{I}$ | `exists_shell_lower_bound`, `ae_integrable_inv_sqrt_norm_mul_insertCoord_of_inDomainV`, `integral_conj_aPlusSector_mul_eq_mul_aMinusSector`, `isFormalAdjoint_diracInteractionOp` |
| Section 8 | Master pairing on $W_\Sigma$, inclusions $\mathrm{Dom}(\hat H_\mathrm{I}^*) \subseteq V$ and $\subseteq U$, self-adjointness | `norm_sum_inner_adjoint_candidate_le`, `adjoint_domain_le_inDomainV`, `adjoint_domain_le_inDomainU`, `adjoint_domain_eq_domain`, `diracInteractionOp_adjoint_eq` |
| Appendix A | Boson symmetrization projection $\hat{\mathcal{S}}$, reducing subspace $\mathbf{H}_{\mathrm{sym}}$, self-adjoint restriction | `symmetrizeFock`, `symFockSubmodule`, `isReducing_symFockSubmodule`, `symDiracInteractionOp`, `proposition_1_symmetrized` |
| Non-vacuity witnesses | Explicit nonzero vectors in $\mathrm{Dom}(\hat H_\mathrm{I})$ and $\mathrm{Dom}(\hat H_\mathrm{I}\!\upharpoonright_{\mathbf{H}_{\mathrm{sym}}})$ | `exists_nonzero_mem_diracInteractionOp_domain`, `exists_nonzero_mem_symDiracInteractionOp_domain` |

## Module Structure

- `Papers/arxiv_2311_12870/`: Root export module importing all 21 formalization modules.
- `Papers/arxiv-2311.12870/RadialIntegrals.lean`: 3D radial integration formulas in `Vec3` (`ℝ³`), finite-sum norm inequalities, and super-exponential product decay constants (`constC1`, `constC2`).
- `Papers/arxiv-2311.12870/FockSpace.lean`: Hilbert space `FockHilbert := lp SectorHilbert 2`, pointwise operators `aPlusSector`, `aMinusSector`, `aOpSector`, sets $E_n, F_n$, disjointness $F_{n-1}\times\mathbb{R}^3 \subseteq F_n^\complement$, projections $\hat 1_T, \hat 1_{T^\complement}$, and domains $V, U, \mathrm{Dom}$.
- `Papers/arxiv-2311.12870/SupportBoxes.lean`: Linearity of sector operators and domains, radial boxes, permutation-invariant repair `repairedSetD`, and counterexample `not_setF_subset_ballBox`.
- `Papers/arxiv-2311.12870/CandidateSetW.lean`: Section 4–6 recursive tower `chiTowerLp`, candidate vector `mkCandidateChi`, `candidateSetW`, and proof of $W \subseteq V$.
- `Papers/arxiv-2311.12870/OffLastFiberBounds.lean`: Section 5 diagonal and off-diagonal off-last annihilation fiber integrability and squared-$L^2$ bounds.
- `Papers/arxiv-2311.12870/AnnihilationCancellation.lean`: Last-coordinate cancellation and `constC1` off-last geometric remainder bounds.
- `Papers/arxiv-2311.12870/CandidateAction.lean`: Three-vector action decomposition of $\hat A\chi$, proof of $W \subseteq U$, and $R' \to \infty$ tail convergence.
- `Papers/arxiv-2311.12870/ShellGeometry.lean`: Unit-shell partition `shellBox`, orthogonal `shellPiece` decomposition, and coordinate shells $E'_{N+1,r}, F_{N+1,r}$.
- `Papers/arxiv-2311.12870/ShellDiagBounds.lean`: Diagonal shell creation lower bounds (`diag_sum_norm_sq_ge`).
- `Papers/arxiv-2311.12870/ShellOffDiagBounds.lean`: Off-diagonal shell upper bounds, counterexample `not_offDiag_shell_norm_sq_le_linear`, and uniform $\varepsilon_3$ dominance.
- `Papers/arxiv-2311.12870/CutoffOperators.lean`: Bounded UV/IR cutoff operators `cutoffAPlusLp`, `cutoffAMinusLp`, cutoff symmetry, telescoping identity `cutoff_inner_telescoping_sub`, and counterexample `exists_cutoff_inner_telescoping_add_ne`.
- `Papers/arxiv-2311.12870/CutoffLimits.lean`: Support absorption, infrared creation strip vanishing, and smooth compact-support $L^2$ density in each sector.
- `Papers/arxiv-2311.12870/ShellLowerBound.lean`: Main Section 7 super-exponential shell lower bound `exists_shell_lower_bound` and all-sector decay on $V$.
- `Papers/arxiv-2311.12870/UnitShellUpperBounds.lean`: Repaired uniform unit-shell upper bound (`norm_shellPiece_cutoffAPlusLp_sq_le`), constant `constC4`, and termwise $L^2$ membership on $F_{n+1}$.
- `Papers/arxiv-2311.12870/AnnihilationIntegrability.lean`: Global $L^2$ annihilation bound on $\hat 1_{T^\complement}\psi$, unconditional almost-everywhere fiber integrability, and local ball-box $R' \to \infty$ convergence on $V$.
- `Papers/arxiv-2311.12870/SectorFubini.lean`: Joint integrability and uncutoff Fubini-Tonelli pairing between $\hat A^+_n\phi_n$ and $\psi_{n+1}$ on $V$.
- `Papers/arxiv-2311.12870/BosonSymmetrization.lean`: Appendix A boson symmetrization projection `symmetrizeFock`, closed subspace `symFockSubmodule`, and invariance of $V, U, \mathrm{Dom}(\hat H_\mathrm{I})$.
- `Papers/arxiv-2311.12870/DiracInteractionOp.lean`: Linear domain `domainSubmodule`, unbounded operator `diracInteractionOp`, density `dense_domain_diracInteractionOp`, and symmetry `isFormalAdjoint_diracInteractionOp`.
- `Papers/arxiv-2311.12870/AdjointPairing.lean`: Finite-sum sectorwise orthogonality on $W_\Sigma$, master adjoint pairing inequality `norm_sum_inner_adjoint_candidate_le`, and counterexamples `not_norm_shellPiece_aPlusSector_sq_le_at_index` and `exists_sum_base_norm_gt_norm_sum_mkCandidateChi`.
- `Papers/arxiv-2311.12870/AdjointInclusion.lean`: Monotone ball-box exhaustion proving $\mathrm{Dom}(\hat H_\mathrm{I}^*) \subseteq V$, $\mathrm{Dom}(\hat H_\mathrm{I}^*) \subseteq U$, and $\mathrm{Dom}(\hat H_\mathrm{I}^*) \le \mathrm{Dom}(\hat H_\mathrm{I})$.
- `Papers/arxiv-2311.12870/SelfAdjoint.lean`: Self-adjointness of $\hat H_\mathrm{I}$ (`proposition_1`), reducing-subspace restriction `symDiracInteractionOp` (`proposition_1_symmetrized`), and standing non-vacuity witnesses.

## Formalization Notes

Five discrepancies between intermediate arguments in `arXiv:2311.12870v4` and their exact mathematical formulations are proved false by counterexamples in Lean and repaired without altering Proposition 1; see [Formalization Notes](#formalization-notes) for details:

1. `not_setF_subset_ballBox` (`SupportBoxes.lean`): $F_{m+1} \not\subseteq B_{R',3}^{m+1}$ for $m \ge 1$; repaired by `repairedSetD` ($F_{m+1} \cup B_{R',3}^{m+1}$).
2. `exists_cutoff_inner_telescoping_add_ne` (`CutoffOperators.lean`): `+` instead of `-` in the cutoff telescoping boundary difference; repaired by `cutoff_inner_telescoping_sub`.
3. `not_norm_shellPiece_aPlusSector_sq_le_at_index` (`AdjointPairing.lean`): unmaximized index $(2i_l + 1)$ in Eq. (88); repaired via `Finset.univ.sup i`.
4. `not_offDiag_shell_norm_sq_le_linear` (`ShellOffDiagBounds.lean`): linear $(i_n + 1)$ instead of quadratic $(i_n^2 + 1)$ in Eq. (105); repaired by `offDiag_shell_norm_sq_le`.
5. `exists_sum_base_norm_gt_norm_sum_mkCandidateChi` (`AdjointPairing.lean`): $\ell^1$ vs. $\ell^2$ denominator bound on $W_\Sigma$; repaired via fixed-step sectorwise orthogonality in `norm_sum_mkCandidateChi_le`, `norm_sum_offLastAMinusKet_le`, and `norm_sum_inner_adjoint_candidate_le`.

This document records five mathematical discrepancies encountered while formalizing Mads J. Damgaard, *Self-adjointness of a simplified Dirac interaction operator without any cutoffs* (`arXiv:2311.12870v4`, `main.tex`). Each item is paired with a verified genuine-carrier counterexample theorem proved under standard Lean axioms inside `namespace Papers.arxiv_2311_12870` and a repair that preserves all downstream arguments and Proposition 1.

---

### 1. Unboundedness of $F_{m+1}$ for $m \ge 1$ (Sections 6 & 8)

- **Source location**: `main.tex`, Section 6 (paragraph after Eq. (59)) and Section 8 (paragraph after Eq. (119)) (`arXiv:2311.12870v4`).
- **Discrepancy**: For a compactly supported base sector $\chi_m$ (or cutoff-truncated $\chi^{(m)}_m$) bounded in photon norm by $R > 0$, the text states that there exists $R' > 0$ such that $F_{m+1} \subseteq B_{R',3}^{m+1}$ and sets $D_{m+1} = B_{R',3}^{m+1} \supset F_{m+1}$.
- **Counterexample** (`Papers/arxiv-2311.12870/SupportBoxes.lean`): `Papers.arxiv_2311_12870.not_setF_subset_ballBox` proves that for every $m \ge 1$ and $R' > 0$, $F_{m+1} \not\subseteq B_{R',3}^{m+1}$. Specifically, taking $\mathbf{k}_1 = \dots = \mathbf{k}_m = R' \mathbf{e}_1$ forces $(\mathbf{k}_1, \dots, \mathbf{k}_m) \notin F_m$, and choosing $\mathbf{k}_{m+1}$ in the open shell $\exp(p_{m+1}/2) < |\mathbf{k}_{m+1}| < \exp(p_{m+1})$ produces an element of $((F_m^\complement \times \mathbb{R}^3) \cap E_{m+1}) \subseteq F_{m+1}$ whose last coordinate has norm $> \exp(p_{m+1}/2) > R'$.
- **Repair**: Although $F_{m+1}$ itself is unbounded for $m \ge 1$, the intersection of $F_{m+1} \times \mathbb{R}^3$ with the support of $\hat A^+_m g$ is contained in $B_{R_0,3}^{m+1} \times \mathbb{R}^3$ (`indicator_setF_aPlusSector_eq_zero_of_notMem_ballBox`) for $R_0 = \exp(\exp(m+1)(R^2+1)^{2m})$. Setting $D_{m+1} = F_{m+1} \cup B_{R',3}^{m+1}$ (`repairedSetD`) for any $R' \ge R_0$ satisfies $F_{m+1} \subseteq D_{m+1}$, permutation invariance $\mathcal{S} D_{m+1} = D_{m+1}$, and $1_{D_{m+1} \times \mathbb{R}^3} \hat A^+_m g = 1_{B_{R',3}^{m+1} \times \mathbb{R}^3} \hat A^+_m g$ (`indicator_repairedSetD_aPlusSector_eq_ballBox`).

---

### 2. Sign in the Finite-Sector Cutoff Telescoping Identity (Section 7)

- **Source location**: `main.tex`, Section 7, Eqs. (71)–(72) (`arXiv:2311.12870v4`).
- **Discrepancy**: The partial-sum difference $\langle \hat A^R \phi \mid \psi \rangle_N - \langle \phi \mid \hat A^R \psi \rangle_N$ is written as the sum $+\langle \hat A^{R-}_{N+1}\phi_{N+1} \mid \psi_N \rangle + \langle \phi_N \mid \hat A^{R-}_{N+1}\psi_{N+1} \rangle$ rather than the difference of the two boundary terms.
- **Counterexample** (`Papers/arxiv-2311.12870/CutoffOperators.lean`): `Papers.arxiv_2311_12870.exists_cutoff_inner_telescoping_add_ne` proves that for every $R > 1$ (with $r = 1/R$) and every $N \in \mathbb{N}$, there exist states $\phi, \psi \in \mathbf{H}$ where the displayed `+` identity fails strictly.
- **Repair**: Expanding both partial sums and cancelling interior pairs via cutoff symmetry (`inner_cutoffAPlusLp_eq_inner_cutoffAMinusLp`) leaves the exact difference (`cutoff_inner_telescoping_sub`):
  $$\langle \hat A^{r,R} \phi \mid \psi \rangle_N - \langle \phi \mid \hat A^{r,R} \psi \rangle_N = \langle \hat A^{r,R-}_{N+1} \phi_{N+1} \mid \psi_N \rangle - \langle \phi_N \mid \hat A^{r,R-}_{N+1} \psi_{N+1} \rangle.$$
  Because both boundary terms converge to $0$ as $N \to \infty$ (Section 7, Eq. (91)), symmetry (`isFormalAdjoint_diracInteractionOp`) is unaffected.

---

### 3. Unmaximized Coordinate Index in the Unit-Shell Upper Bound (Section 7)

- **Source location**: `main.tex`, Section 7, Eq. (88) (`arXiv:2311.12870v4`).
- **Discrepancy**: After summing the $l$-th creation-term shell estimates over $l = 1, \dots, N$, the displayed right-hand side retains a single index factor $(2i_l + 1)$ instead of maximizing over $l \in \{1, \dots, N\}$.
- **Counterexample** (`Papers/arxiv-2311.12870/AdjointPairing.lean`): `Papers.arxiv_2311_12870.not_norm_shellPiece_aPlusSector_sq_le_at_index` proves that for every $R \ge 11$ (with symmetric lower cutoff $r = 1/R$), taking $g \in \mathrm{SectorHilbert}\, 1$ supported on $\{\mathbf{k} \mid \frac{1}{2} < |\mathbf{k}_0| < 1\} \times B_{1,3}$ and shell index $\mathbf{i} = (0, 10)$ violates the fixed-$l = 0$ bound strictly ($4\pi \|g\|^2 < 21\pi \|g\|^2 \le \|\mathbf{1}_{X_{2,\mathbf{i}}\times\mathbb{R}^3}\hat A^{1/R,R+}_1 g\|^2$).
- **Repair**: Replacing $(2i_l + 1)$ by $\max_l (2 i_l + 1)$ (`2 * (Finset.univ.sup i : ℝ) + 1`) yields the true uniform bound (`memLp_shellBox_aPlusSector` and `norm_shellPiece_cutoffAPlusLp_sq_le` in `Papers/arxiv-2311.12870/UnitShellUpperBounds.lean`), and the resulting shell series over $\mathbf{i} \in \mathbb{N}_0^N$ still converges (`constC4`, `tsum_shell_sqrt_exp_neg_pWeightNat_le`).

---

### 4. Linear vs. Quadratic Factor in the Off-Diagonal Shell Upper Bound (Section 7)

- **Source location**: `main.tex`, Section 7, Eq. (105) (`arXiv:2311.12870v4`).
- **Discrepancy**: Passing from $\prod_{j=1, j \ne n}^N (i_j^2 + 1)$ in the denominator to $\sqrt{p'_{N+1}(i_1,\dots,i_N)} = e^{(N+1)/2}\prod_{j=1}^N (i_j^2 + 1)$ omits the square on $i_n$, displaying $(i_n + 1)$ instead of $(i_n^2 + 1)$ in the numerator of Eq. (105) (and similarly in Eqs. (106) and (107)).
- **Counterexample** (`Papers/arxiv-2311.12870/ShellOffDiagBounds.lean`): `Papers.arxiv_2311_12870.not_offDiag_shell_norm_sq_le_linear` disproves the displayed linear-$(i_n + 1)$ inequality on a genuine state in `SectorHilbert 1` supported on the shell $i_0 = 20000$.
- **Repair**: Restoring the quadratic factor $(i_n^2 + 1)$ gives the exact algebraic identity (`offDiag_shell_norm_sq_le` in `Papers/arxiv-2311.12870/ShellOffDiagBounds.lean`). Since $(i_n^2 + 1)/\sqrt{p'_{N+1}(\mathbf{i})} \le 1$, the dominance inequality Eq. (107) against $\varepsilon_3 \cdot 2\pi e^{p'_{N+1}(\mathbf{i})}$ (`offDiag_coeff_le_eps_of_pWeightNat_ge`) and the main Section 7 lower bound (`exists_shell_lower_bound`) hold unchanged.

---

### 5. $\ell^1$ vs. $\ell^2$ Denominator Comparison in the $W_\Sigma$ Remainder Estimate (Section 8)

- **Source location**: `main.tex`, Section 8, Eq. (115) (`arXiv:2311.12870v4`).
- **Discrepancy**: In bounding $\frac{1}{\|\psi\|} \sum_{m=0}^M \sum_{n=m+2}^\infty \sum_{l=1}^{n-1} \langle \phi \mid \hat A^-_{n,l}\chi^{(m)}_n \rangle$ for $\psi = \sum_{m=0}^M \ket{\chi^{(m)}} \in W_\Sigma$, the text replaces $\|\psi\|^{-1}$ above by $(\sum_{m=0}^M \|\chi^{(m)}_m\|)^{-1}$, which presupposes $\sum_{m=0}^M \|\chi^{(m)}_m\| \le \|\psi\|$ rather than the $\ell^2$ estimate proved in Eq. (61).
- **Counterexample** (`Papers/arxiv-2311.12870/AdjointPairing.lean`): `Papers.arxiv_2311_12870.exists_sum_base_norm_gt_norm_sum_mkCandidateChi` exhibits an explicit state $\psi = \sum_{m=0}^3 \ket{\chi^{(m)}} \in W_\Sigma$ with four unit-norm base sectors ($\|\chi_m\| = 1$) satisfying $\|\psi\| \le \frac{12}{5} < 4 = \sum_{m=0}^3 \|\chi_m\|$.
- **Repair**: Regrouping both $\psi$ and the off-last annihilation remainder by fixed recursive tower index $k \in \mathbb{N}$ makes the distinct $m$-summands lie in distinct Fock sectors $m + 2k$ and $m + 2k + 1$, respectively (`norm_sum_ketSector_idx_sq`). Sectorwise orthogonality yields both $\|\psi\| \le \frac{6}{5}\|\sum_{m=0}^M \ket{\chi_m}\|$ (`norm_sum_mkCandidateChi_le`) and $\|\sum_{m=0}^M \mathrm{offLastAMinusKet}\, m\, D_m\, \chi_m\| \le \frac{1}{2}\|\sum_{m=0}^M \ket{\chi_m}\|$ (`norm_sum_offLastAMinusKet_le`), directly establishing the master pairing inequality (`norm_sum_inner_adjoint_candidate_le`) against $\sqrt{\sum_{m=0}^M \|\chi_m\|^2}$ without passing through an $\ell^1$ sum.
