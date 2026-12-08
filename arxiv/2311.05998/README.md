# Topologically Protected Modes in Dispersive Materials: The Case of Undamped Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Konstantinos Alexopoulos and Bryn Davies, *"Topologically protected modes in dispersive materials: the case of undamped systems"* (`arXiv:2311.05998v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no custom axioms.

## Formalization Notes

### Mathematical Notes and Statement Discrepancies (`arXiv:2311.05998v1`)

All references below refer to `main.tex` (`arXiv:2311.05998v1`, source license record dated `2023-11-10`). Each item below identifies a claim or proof step that does not hold as written under the paper's standing assumptions, together with the compiling Lean 4 counterexample and amended theorem under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Band-Edge Boundary Vanishing Without Same-Parity Assumption (Lemma 3.9 & Appendix B)

- **Source location**: Lemma 3.9 (`main.tex:462-469`) and Appendix B (`main.tex:1598-1655`).
- **Source statement**: For $\kappa \in \{0, \pi\}$, either $u_n^{[\pi]}(0) = 0$ and $(u_n^{[0]})'(0) = 0$, or $u_n^{[0]}(0) = 0$ and $(u_n^{[\pi]})'(0) = 0$.
- **Note**: The proof in Appendix B treats $u_n^{[0]}$ and $u_n^{[\pi]}$ as having the same mirror parity (both symmetric with anti-symmetric derivatives, or both anti-symmetric with symmetric derivatives). When a band undergoes a parity inversion between $\kappa = 0$ and $\kappa = \pi$—so that $u_n^{[0]}$ is symmetric while $u_n^{[\pi]}$ is anti-symmetric, or vice versa—the parity symmetry forces both derivatives to vanish at $x = 0$ (or both values to vanish at $x = 0$), rather than one value at one band edge and the derivative at the other.
- **Counterexamples (`Papers/arxiv_2311_05998/MirrorSymmetry.lean`)**:
  - `counterexample_lemma_u_u_deriv_without_same_parity`: Constant permittivity $\varepsilon \equiv 1$ with $\kappa = 0$ symmetric mode $u_0(x) = 1$ and $\kappa = \pi$ anti-symmetric mode $u_\pi(x) = \cos(\pi x)$, giving $u_0(0) = 1 \neq 0$ and $u_\pi(0) = 1 \neq 0$.
  - `counterexample_lemma_u_u_deriv_nondegenerate`: Smooth, strictly positive, $1$-periodic, mirror-symmetric permittivity `cePermittivity` ($\varepsilon(x,\omega) > 0$, $\partial_\omega\varepsilon = 0 \ge 0$) for which both the $\kappa = 0$ eigenvalue $\lambda = 0$ and the $\kappa = \pi$ eigenvalue $\lambda = \pi^2$ are formally proved non-degenerate (`ce_kappa_zero_nondegenerate`, `ce_kappa_pi_nondegenerate`), yet the $\kappa = 0$ eigenmode `ceModeZero` is symmetric with `ceModeZero 0 = 1 ≠ 0` and the $\kappa = \pi$ eigenmode `ceModePi` is anti-symmetric with `ceModePi 0 = 9/10 ≠ 0` (while both derivatives vanish at $x = 0$).
- **Formalized statement**: `Papers.arxiv_2311_05998.edge_boundary_vanishing_of_same_parity` proves Lemma 3.9 under the explicit hypothesis that $u_n^{[0]}$ and $u_n^{[\pi]}$ share the same mirror parity (both symmetric or both anti-symmetric), which is the setting across a band gap or non-inverted band used downstream in Section 3.5.

### 2. Missing Band-Gap Hypothesis for Real Hyperbolic Transfer Eigenvalues (Lemma 5.1)

- **Source location**: Section 5.1.1, Lemma 5.1 (`main.tex:927-929`).
- **Source statement**: For any $\omega \in \mathbb{R} \setminus \{\omega_p^{(\pm)}\}$, the unit-cell transfer matrix $T_p^{[j]}$ has real eigenvalues $\lambda_1^{[j]}, \lambda_2^{[j]}$ satisfying $|\lambda_1^{[j]}| < 1$ and $|\lambda_2^{[j]}| > 1$ for $j \in \{A, B\}$.
- **Note**: Excluding the permittivity resonance poles $\omega_p^{(\pm)}$ alone does not place $\omega$ in a spectral band gap. At any passband frequency away from the poles, $|\operatorname{tr}(T_p^{[j]}(\omega))| \le 2$, so $\det(T_p^{[j]}(\omega) - e^{i\kappa} I) = 0$ for some $\kappa \in \mathbb{R}$ and the Floquet multipliers lie on the unit circle ($|\lambda_1^{[j]}| = |\lambda_2^{[j]}| = 1$). Indeed, the paper's own proof at `main.tex:939` contradicts $\det(T_p^{[j]}(\omega) - e^{i\kappa} I) = 0$, implicitly assuming that $\omega$ lies inside a band gap rather than merely away from $\omega_p^{(\pm)}$.
- **Counterexample (`Papers/arxiv_2311_05998/TransferAsymptotics.lean`)**:
  - `counterexample_lemma5_1_passband`: Constructs a mirror-symmetric, unit-length five-particle Drude unit cell (`fiveParticleCellA (1/16) (1/8) (5/16)`) with undamped Drude permittivities ($\partial_\omega \varepsilon_i \ge 0$) at frequency $\omega = 4\pi \notin \{\omega_{i,p}^{(\pm)}\}$, and proves $\det(T) = 1$, $T = \mathrm{mat2}(0, 1/(4\pi), -4\pi, 0)$, $|\operatorname{tr}(T)| = 0 < 2$, $\det(T - e^{i\pi/2} I) = 0$, and $\det(T - \lambda I) = \lambda^2 + 1 > 0$ for every $\lambda \in \mathbb{R}$, so no real eigenvalues exist.
- **Formalized statement**: `abs_trace_gt_two_of_det_sub_exp_ne_zero`, `exists_hyperbolic_eigenvalues`, and `localized_mode_secular_eq_of_band_gap` add the explicit band-gap condition $\forall \kappa \in \mathbb{R},\ \det(T - e^{i\kappa} I) \neq 0$ (equivalently $|\operatorname{tr}(T)| > 2$ when $\det(T) = 1$).

### 3. Chain-Rule Sign Reversal in the Proof of Zak-Phase Quantization (Theorem 4.3 Proof)

- **Source location**: Section 4, proof of Theorem 4.3 (`main.tex:768-795`).
- **Source statement / steps**: The stated conclusion $\Theta_n \bmod (2\pi) \in \{0, \pi\}$ (`main.tex:755`) is correct, but its derivation writes $\frac{\mathrm{d}}{\mathrm{d}\kappa} u_n^{[-\kappa]}$ without the chain-rule minus sign when substituting $\kappa \mapsto -\kappa$ in the Berry connection $A_n(-\kappa)$, yielding the sign-reversed intermediate identities $i A_n(-\kappa) = -i A_n(\kappa) + i \frac{\mathrm{d}\delta}{\mathrm{d}\kappa}$ (`main.tex:782`) and $\Theta_n = \delta(\pi) - \delta(0)$ (`main.tex:794`).
- **Note**: Differentiating $\kappa \mapsto u_n^{[-\kappa]}(x) = e^{i\delta(\kappa)} u_n^{[\kappa]}(1 - x)$ gives $-\partial_\kappa u_n^{[-\kappa]}(x) = i\delta'(\kappa) e^{i\delta(\kappa)} u_n^{[\kappa]}(1-x) + e^{i\delta(\kappa)} \partial_\kappa u_n^{[\kappa]}(1-x)$, so the Berry connection satisfies $A_n(-\kappa) + A_n(\kappa) = -\delta'(\kappa)$ and integrating over $[0, \pi]$ gives $\Theta_n = \delta(0) - \delta(\pi)$ (the opposite sign to `main.tex:794`).
- **Counterexample (`Papers/arxiv_2311_05998/ZakPhase.lean`)**:
  - `nonvacuity_zakPhase_quantized`: Exhibits an explicit smooth, unit-normalized mirror-symmetric Bloch branch `ceZakBranch` on the crystal `cePermittivity` satisfying $u(-\kappa, x) = e^{i\delta(\kappa)} u(\kappa, 1 - x)$ with $\delta(\kappa) = -\kappa$ and periodic endpoint $u(-\pi) = u(\pi)$, proving $\Theta = \pi = \delta(0) - \delta(\pi)$ whereas $\delta(\pi) - \delta(0) = -\pi \neq \Theta$.
- **Formalized statement**: `berryConnection_neg_add`, `zakPhase_eq_sub_phase`, `zakPhase_quantized`, and `zakPhase_quantized_of_mirror_bloch` establish $A_n(-\kappa) + A_n(\kappa) = -\delta'(\kappa)$, $\Theta_n = \delta(0) - \delta(\pi)$, and the theorem's conclusion $\Theta_n \in \pi\mathbb{Z}$.

## Source & Attribution

- **Title**: *Topologically protected modes in dispersive materials: the case of undamped systems*
- **Author(s)**: Konstantinos Alexopoulos, Bryn Davies
- **Copyright**: Copyright © 2023 Konstantinos Alexopoulos, Bryn Davies (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05998 (`arXiv:2311.05998v1`, source license record dated `2023-11-10`); arXiv math.AP
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) above are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Axiom footprint**: Every theorem and lemma is proved unconditionally from `Mathlib` and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.
- **Covered mathematical content**: All definitions, lemmas, propositions, theorems, and corollaries compiled in `main.tex` (Sections 2–6 and Appendices A–B), together with the analytic geometry and dispersion definitions illustrated in Figures 1 and 4 (five-particle unit cells, position perturbations, undamped Drude permittivities, and monotonicity-preserving vs. monotonicity-violating perturbation functions).
- **Bulk–edge correspondence (Theorem 3.13)**: Formalized end-to-end in `BulkEdgeTheorem.lean` both for flux-continuous piecewise-`C¹` wavefields (`flux_no_interface_mode_of_bulkIndex_sum_ne_zero`, `flux_existsUnique_interface_mode_of_bulkIndex_sum_eq_zero`) and for `(u, u')` gluing (`no_interface_mode_of_bulkIndex_sum_ne_zero`, `existsUnique_interface_mode_of_bulkIndex_sum_eq_zero`, `no_interface_gluing_of_bulkIndex_sum_ne_zero`, `existsUnique_interface_gluing_of_bulkIndex_sum_eq_zero`), deriving surface-impedance anti-monotonicity and gap-endpoint limits directly from the Helmholtz ODE, `0 ≤ ∂_ω ε`, asymptotic decay, and nondegenerate band-edge Floquet–Bloch modes under the explicit spectral-edge convergence hypothesis (`h*_conv_low` / `h*_conv_high`, bridging the transition between spatial band-edge limits in Lemma 3.11 and frequency band-gap endpoint limits in Theorem 3.13); all hypotheses are unconditionally discharged in the 3-layer piecewise-constant witnesses in `BulkEdgeWitness.lean`.
- **Repaired source statements**: Three mathematical discrepancies in `main.tex` (omitted same-parity hypothesis in Lemma 3.9 / Appendix B, omitted band-gap hypothesis in Lemma 5.1, and a chain-rule sign reversal in the proof of Theorem 4.3) are documented in `## Formalization Notes` with compiling counterexamples and sharp amended theorems.
- **Boundary of non-theorem material**: The numerical band-structure and eigenvalue curves plotted in Figures 2, 3, and 5 of Section 6.2 are outside theorem-proving scope and are not numerically simulated; the underlying analytic Drude permittivity model, perturbation formulas, cell-geometry bounds, and convergence hypotheses are formalized and instantiated by joint non-vacuity witnesses.

## Module Map

| Module | Paper Coverage | Main Contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_05998/` | Root export | Public re-export of the paper formalization modules |
| `Papers/arxiv_2311_05998/Defs.lean` | Sections 2–6, Figs. 1 & 4 | Parity operator, quasiperiodic conditions, Helmholtz operator, surface impedances (using `ConservationLaw.leftLimit`/`rightLimit`), bulk index, Floquet inner product, Berry connection, Zak phase, segment/flux/cell transfer matrices, Drude permittivity, layered and five-particle unit cells |
| `Papers/arxiv_2311_05998/MirrorSymmetry.lean` | Sections 3.1–3.3, App. B | Interface impedance gluing (Lemma 3.3), dispersion frequency monotonicity (Lemma 3.4), parity intertwining and band-edge commutation (Lemmas 3.5–3.8), edge boundary vanishing under same parity, and non-degenerate band-edge counterexample to Lemma 3.9 |
| `Papers/arxiv_2311_05998/InterfaceExistence.lean` | Sections 3.4–3.5, App. A.1 | Bulk index (`±1`), band-edge surface impedance limits (Lemma 3.11), strict frequency decrease of surface impedances via Wronskian integration (Theorem 3.12) for classical and piecewise-`C¹` flux systems, and band-gap sign/IVT helpers |
| `Papers/arxiv_2311_05998/BulkEdgeTheorem.lean` | Section 3.5.3 (Theorem 3.13) | Flux interface gluing, piecewise Gronwall uniqueness, band-edge endpoint limit bridge from Helmholtz + `IsFluxBlochEigenmode`, and end-to-end Theorem 3.13 existence/uniqueness and non-existence theorems |
| `Papers/arxiv_2311_05998/BulkEdgeWitnessFloquet.lean` | Section 3.5.3 witnesses | Piecewise-constant 3-layer periodic cell geometry, Floquet extensions, Wronskian decay, and band-edge parity via energy conservation |
| `Papers/arxiv_2311_05998/BulkEdgeWitness.lean` | Section 3.5.3 witnesses | Explicit transfer-matrix analysis for `cellA` (`1, 4, 1`) and `cellB` (`4, 1, 4`) and unconditional joint non-vacuity witnesses for Theorem 3.13 |
| `Papers/arxiv_2311_05998/ZakPhase.lean` | Section 4 | Floquet inner product conjugation symmetry, reality of Berry connection, `2π` gauge invariance under `e^{iζκ}`, Zak phase quantization `Θ_n ∈ π ℤ` under mirror symmetry (Theorem 4.3), and smooth Bloch branch witness with `Θ = π` |
| `Papers/arxiv_2311_05998/TransferAsymptotics.lean` | Section 5 | Unit determinants, spatial reflection symmetry `S T S = T⁻¹`, hyperbolic spectrum `\|λ₁\| < 1 < \|λ₂\|` in band gaps, secular equation (Theorem 5.2), exponential decay (Corollary 5.2.1), and passband counterexample to Lemma 5.1 |
| `Papers/arxiv_2311_05998/PermittivityPerturbation.lean` | Section 6.1.1, App. A.2 | Symmetry preservation under `ε + δ f`, perturbed Wronskian monotonicity (Theorem 6.2) for finite `δ` and `δ → 0⁺`, interface-mode root and spatial convergence (Lemma 6.3), and analytic dispersive witnesses |
| `Papers/arxiv_2311_05998/Robustness.lean` | Sections 6.1.2, 6.2, Fig. 4 | Position perturbations preserving cell length, joint `(σ, ω)` continuity of layered flux transfer matrices, interface-mode convergence (Lemma 6.4), Drude permittivity derivative analysis, and five-particle Drude non-vacuity witnesses |
