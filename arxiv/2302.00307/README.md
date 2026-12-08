# Topological Invariant of Multilayer Haldane Models with Irregular Stackings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Topological invariant of multilayer Haldane models with irregular stackings*
- **Author(s)**: Xi Wu
- **Copyright**: Copyright © 2023 Xi Wu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00307 (`arXiv:2302.00307v1`); DOI: https://doi.org/10.1088/1361-648X/acdbf6; arXiv cond-mat.mes-hall (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete Lean 4 formalization of Xi Wu's paper `arXiv:2302.00307v1`, proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

The main theorem establishes that the `(2+1)`-dimensional Matsubara Green's-function topological invariant $N_3[\mathbb{H}^H_n]$ of an $n$-layer Haldane model with arbitrary irregular chiral nearest-layer stacking (`AB` or `BA` at each interface) and arbitrary real interlayer hopping amplitudes $c_k \in \mathbb{R}$ (and even layer-dependent $C^2$ $2\pi$-periodic gapped monolayer parameters $(h_1^i, h_2^i, h_3)$) equals the sum of the monolayer invariants $\sum_{i=1}^n N_3[H_1^i]$ (reducing to $n \cdot N_3[H_1^H]$ in the uniform-layer case).

## Module Map

### Paper Formalization (`Papers/arxiv_2302_00307/`)

- [Papers/arxiv_2302_00307/](Papers/arxiv_2302_00307/): Top-level public export of the formalization.
- [Models.lean](Papers/arxiv_2302_00307/Models.lean): Tight-binding monolayer and multilayer graphene/Haldane Hamiltonians (`monolayerGraphene`, `monolayerHaldane`, `interlayerHopping`, `stackingHopping`, `multilayerGrapheneGen`, `multilayerHaldaneGen`, `multilayerGraphene`, `multilayerHaldane`), AA/ABAB/ABC graphene realizations (`aaMultilayerGraphene`, `ababMultilayerGraphene`, `abcMultilayerGraphene`), sublattice-chiral anticommutation relations (`h3_anticomm_multilayerGrapheneGen`), exact AA/ABAB graphene spectra (`det_aaMultilayerGraphene_sub_smul_one`, `det_ababMultilayerGraphene_sub_smul_one`), and longest-chain chiral decomposition of arbitrary stacking sequences (`chiralDecomposition`).
- [Correspondence.lean](Papers/arxiv_2302_00307/Correspondence.lean): One-to-one spectral and eigenstate correspondence between anticommuting Hamiltonians `H_G` and `H_H = H_G + H_3` (`signedEnergy`, `forward_correspondence_ne_zero`, `reverse_correspondence`, `spectrum_real_correspondence_iff`, plus the `ker H_G` splitting `zero_energy_ker_splitting_repair`), exact determinant `∏ i, -(h₁ i ^ 2 + h₂ i ^ 2)` of `n`-layer graphene for arbitrary chiral interlayer hoppings (`det_multilayerGrapheneGen`), and absence of half-filling gap closing for gapped multilayer Haldane models (`zero_notMem_spectrum_real_multilayerHaldaneGen`).
- [PhaseTransitions.lean](Papers/arxiv_2302_00307/PhaseTransitions.lean): Bilayer counterexample models violating chiral/gap protection — AA-stacked (`aaBilayerHaldane`, similarity block-diagonalization via `aaSimilarityMatrix`, exact dispersion `± t ± √(h₁² + h₂² + h₃²)`, gap-closing locus `|t| = √(h₁² + h₂² + h₃²)`) and `αβ&βα`-stacked (`abbaBilayerHaldane`, quartic spectrum, discriminant `abbaDiscriminant`, gap-closing locus `u v = h₁² - h₂² ∧ h₁ h₂ = 0 ∧ h₃ = 0`), Wilson fermion realization (`wilsonFermion`, `exists_wilson_abba_gap_close_iff`), and large-`t_⊥` effective ABC eigenvalues and general irregular-stacking low-energy asymptotics (`abcEffectiveHam`, `tendsto_abcEffectiveEigenvalue_atTop`, `exists_unit_vec_multilayerGraphene_norm_le`).
- [MainTheorem.lean](Papers/arxiv_2302_00307/MainTheorem.lean): Zero-hopping additivity (`greenTopologicalInvariant_multilayerHaldaneGen_zero`, `greenTopologicalInvariant_multilayerHaldane_zero`), main topological invariance theorems (`greenTopologicalInvariant_multilayerHaldaneGen_chiral`, `greenTopologicalInvariant_multilayerHaldaneGen`, `greenTopologicalInvariant_multilayerHaldane`), and concrete `m = 1` Wilson/QWZ multilayer Chern-insulator witnesses (`greenTopologicalInvariant_wilson_multilayer_one`, `exists_multilayer_haldane_nontrivial`).
- [PhaseDiagram.lean](Papers/arxiv_2302_00307/PhaseDiagram.lean): Complete bilayer Wilson phase diagrams (`exists_aaBilayer_wilson_gap_close_iff` showing `1 ≤ |t| ≤ 3`, AA bilayer `N₃ = 2` vs `N₃ = 0`, monolayer `m = -1` evaluation `greenTopologicalInvariant_wilson_monolayer_neg_one`, and the full `(m, u, v)` `αβ&βα` phase classification `exists_wilson_abba_gap_close_iff_abs`, `N₃ = 2`, `N₃ = -2`, and `N₃ = 0` across all gapped regions of Figure 1).
- [ErrataCounterexamples.lean](Papers/arxiv_2302_00307/ErrataCounterexamples.lean): Explicit genuine-carrier counterexamples and sharp repairs for the four statement discrepancies identified in `arXiv:2302.00307v1` (detailed in [Formalization Notes](#formalization-notes)).

### Shared Mathematical Infrastructure (`PaperLib/`)

- `PaperLib.Analysis.Matrix.GreenTopologicalInvariant`: `(2+1)`-dimensional Matsubara Green's-function topological invariant `Matrix.greenTopologicalInvariant`, integrability on the Euclidean Brillouin–Matsubara cylinder, unitary conjugation, reindexing, constant vanishing, and block-diagonal additivity.
- `PaperLib.Analysis.Matrix.GreenInvariantHomotopy`: homotopy invariance `Matrix.greenTopologicalInvariant_homotopy` under $C^2$ $2\pi$-periodic gapped Hermitian deformations, the two-band Pauli Brouwer degree formula `Matrix.greenTopologicalInvariant_pauli`, and evaluation `Matrix.greenTopologicalInvariant_wilsonDirac_one` on the `m = 1` Wilson–Dirac model.

## Scope

- Every theorem and lemma in `Papers/arxiv_2302_00307/` and its supporting `PaperLib` modules compiles with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) only.
- All mathematical definitions, constructions, spectral identities, phase boundaries, Figure 1 topological/trivial phase evaluations, and large-coupling asymptotics in Sections 2–5 of `arXiv:2302.00307v1` are formalized; Section 1 (`Introduction`) is motivational background prose.
- Four minor sign/factor/boundary discrepancies in `arXiv:2302.00307v1` are documented with counterexamples and repaired statements in [Formalization Notes](#formalization-notes).

## Formalization Notes

This note records mathematical discrepancies between exact statements in Xi Wu, *"Topological invariant of multilayer Haldane models with irregular stackings"* (`arXiv:2302.00307v1`, `V4Multilayer_Haldane_model_generalized.tex`), and what holds mathematically on the corresponding matrices and operators. All counterexamples and sharp repairs below are formalized under standard Lean axioms in [ErrataCounterexamples.lean](Papers/arxiv_2302_00307/ErrataCounterexamples.lean).

### 1. Missing Factor `1 / 2` in Chiral Interlayer Hopping Pauli Expansion

- **Source location**: `arXiv:2302.00307v1`, Section 2.2 (*Multilayer Haldane model*),  (compiled Eq. (13)).
- **Source statement**: Writes
  $$\mathfrak{t}_{i,i+1} = \begin{pmatrix} 0 & t_{i,i+1} \\ 0 & 0 \end{pmatrix} \text{ or } \begin{pmatrix} 0 & 0 \\ t_{i,i+1} & 0 \end{pmatrix} = t_{i,i+1}(\sigma_1 \pm i\sigma_2).$$
- **Discrepancy**: With standard Pauli matrices $\sigma_1 = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix}$ and $\sigma_2 = \begin{pmatrix} 0 & -i \\ i & 0 \end{pmatrix}$, the matrices $\sigma_1 \pm i\sigma_2$ have off-diagonal entry $2$ (not $1$), so $t(\sigma_1 + i\sigma_2)$ differs from $\begin{pmatrix} 0 & t \\ 0 & 0 \end{pmatrix}$ by a factor of $2$ whenever $t \neq 0$.
- **Counterexample & Sharp Repair**:
  - Counterexample (`erratum_matht_factor_half`): at $t = 1$, `(1 : ℂ) • (sigma1 + I • sigma2) ≠ stackingHopping true 1`.
  - Sharp repair (`erratum_matht_factor_half_repair`, `stackingHopping_true_eq`, `stackingHopping_false_eq`): $\mathfrak{t}_{i,i+1} = \frac{t_{i,i+1}}{2}(\sigma_1 \pm i\sigma_2)$.

### 2. Zero-Energy Eigenstate Correspondence Breakdown (`E_i^G = 0`, `h_3 ≠ 0`)

- **Source location**: `arXiv:2302.00307v1`, Section 3.2 (*One-to-one correspondence*, ), – (compiled Eqs. (33)–(34) and p. 10).
- **Source statement**: Defines
  $$E_i^H := \mathrm{sgn}(E_i^G)\sqrt{h_3^2 + (E_i^G)^2}, \qquad \psi_i^H := \Bigl(H_H + \mathrm{sgn}(E_i^G)\sqrt{h_3^2 + (E_i^G)^2}\Bigr)\psi_i^G,$$
  and claims $(E_i^H)^2 = h_3^2 + (E_i^G)^2$ and $\psi_i^H \neq 0$ unconditionally.
- **Discrepancy**: When $E_i^G = 0$ and $h_3 \neq 0$:
  1. Under the standard sign function $\mathrm{sgn}(0) = 0$, $E_i^H = 0$, violating $(E_i^H)^2 = h_3^2 + (E_i^G)^2 = h_3^2$, and $0 \notin \mathrm{spec}(H_H)$ when $H_G = 0, H_3 = \sigma_3$.
  2. Even if $\mathrm{sgn}(0)$ is assigned $+1$ (or $-1$), $\psi_i^H = (H_G + H_3 \pm h_3 I)\psi_i^G$ vanishes identically whenever $\psi_i^G \in \ker H_G$ lies in the $\mp h_3$-eigenspace of $H_3$.
- **Counterexample & Sharp Repair**:
  - Counterexample (`erratum_zero_energy_correspondence`): exhibits $2 \times 2$ Hermitian matrices $H_G = 0$, $H_3 = \sigma_3$ ($h_3 = 1$) and $\psi_G = (0, 1)^\top \neq 0$ satisfying all anticommutation and $H_3^2 = h_3^2 I$ hypotheses, where $\mathrm{sgn}(0)$ fails the energy identity and choosing $+1$ gives $(H_G + H_3 + I)\psi_G = 0$.
  - Sharp repair (`erratum_zero_energy_correspondence_repair`, `zero_energy_ker_splitting_repair`): decompose $\ker H_G$ via the $H_3$-chiral projections $\psi_\pm := (H_3 \pm h_3 I)\psi_G$; at least one of $\psi_+, \psi_-$ is nonzero whenever $\psi_G \neq 0$ and $h_3 \neq 0$, yielding an eigenvector of $H_H$ with eigenvalue $+h_3$ or $-h_3$. (Outside $E_i^G = 0$, the original formula holds verbatim: `forward_correspondence_ne_zero`.)

### 3. Conjugation Sign Swap in AA-Stacked Bilayer Diagonalization

- **Source location**: `arXiv:2302.00307v1`, Section 4.1 (*AA stacking*, ), compiled Eq. (48) immediately following $S = \frac{1}{\sqrt{2}}(\mathbb{1} - i\sigma_2)\otimes \mathbb{1}$.
- **Source statement**: Writes
  $$S H^2_{AA} S^{-1} = \begin{pmatrix} H_1 + t I_2 & 0 \\ 0 & H_1 - t I_2 \end{pmatrix}.$$
- **Discrepancy**: Because $S(\sigma_1 \otimes I_2)S^{-1} = -\sigma_3 \otimes I_2$ whereas $S^{-1}(\sigma_1 \otimes I_2)S = +\sigma_3 \otimes I_2$, the signs on the two diagonal blocks are swapped: $S H^2_{AA} S^{-1} = \mathrm{diag}(H_1 - t I_2, H_1 + t I_2)$, while $S^{-1} H^2_{AA} S = S^\dagger H^2_{AA} S = \mathrm{diag}(H_1 + t I_2, H_1 - t I_2)$. (The eigenvalues $\pm t \pm \sqrt{h_1^2+h_2^2+h_3^2}$ and gap-closing condition $|t| = \sqrt{h_1^2+h_2^2+h_3^2}$ are unaffected.)
- **Counterexample & Sharp Repair**:
  - Counterexample (`erratum_aa_similarity_sign`): at $(h_1, h_2, h_3, t) = (0, 0, 1, 1)$, the top-left entry of $S H^2_{AA} S^{-1}$ is $0$ whereas that of $\mathrm{diag}(H_1 + I_2, H_1 - I_2)$ is $2$.
  - Sharp repair (`erratum_aa_similarity_sign_repair`, `conjTranspose_mul_aaBilayerHaldane_mul_aaSimilarityMatrix`, `aaSimilarityMatrix_mul_aaBilayerHaldane_mul_conjTranspose`): proves both exact conjugation identities with the corrected signs.

### 4. Limit Variable Typo in Effective ABC Eigenvalues (`t_⊥ → 0` vs `t_⊥ → ∞`)

- **Source location**: `arXiv:2302.00307v1`, Section 5 (*Discussion*, ), compiled Eq. (63) for $E_{J_i}$.
- **Source statement**: Writes
  $$E_{J_i} = \pm \frac{\sqrt{h_1^2 + h_2^2}^{J_i}}{t_\perp^{J_i - 1}} \to 0 \quad \text{as } t_\perp \to 0$$
  for $J_i \ge 2$.
- **Discrepancy**: In the large-interlayer-hopping regime discussed in Section 5 ($t_\perp \gg \sqrt{h_1^2 + h_2^2}$), the quotient vanishes as $t_\perp \to \infty$, whereas as $t_\perp \to 0^+$ it diverges to $+\infty$ whenever $h_1^2 + h_2^2 > 0$.
- **Counterexample & Sharp Repair**:
  - Counterexample (`erratum_abc_limit_atZero`): for $J \ge 2$ and $h_1^2 + h_2^2 > 0$, $\sqrt{h_1^2 + h_2^2}^J / t_\perp^{J - 1} \to +\infty$ in $\mathcal{N}_>(0)$.
  - Sharp repair (`erratum_abc_limit_atTop_repair`, `tendsto_abcEffectiveEigenvalue_atTop`): proves convergence to $0$ as $t_\perp \to \infty$ for $J \ge 2$.
