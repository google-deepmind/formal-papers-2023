# Violation of Ferromagnetic Ordering of Energy Levels in Spin Rings for the Singlet

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: David Heson, Shannon Starr, Jacob Thornton
- **Title**: *Violation of Ferromagnetic Ordering of Energy Levels in Spin Rings for the Singlet*
- **Source version**: `arXiv:2307.12773v5` (submitted 2023-07-24; LaTeX source `SingletStabilityY25M01D07.tex` updated 2025-01-07)
- **URL**: https://arxiv.org/abs/2307.12773

## Scope

This formalization covers all rigorous mathematical definitions, propositions, lemmas, corollaries, algebraic commutator identities, and proofs in the compiled source `SingletStabilityY25M01D07.tex` of `arXiv:2307.12773v5`, including:

- the spin-$1/2$ ferromagnetic Heisenberg Hamiltonians on spin rings $T_L$, open chains $C_L$, finite simple graphs $\mathcal{G}$, and the anisotropic XXZ spin ring $H^{(q)}_{[1,L]}$;
- $\mathrm{SU}(2)$ and lattice symmetries ($\mathcal{T}$, $\mathcal{R}$, $\mathcal{F} = \exp(i\pi S^{(1)}_{\mathrm{tot}})$, and $U = \mathcal{T}\mathcal{R}\mathcal{F}$), Rayleigh–Ritz variational characterization of $E_{\min}^{\mathrm{FM}}(S; \cdot)$, and highest-weight reduction;
- the Hulthén bracket basis on non-crossing half-diagrams (`TauCeti.HalfDiagram L k`) and planar matchings (`TauCeti.PlanarMatching L`), Temperley–Lieb matrix representation (including the wrap-around bond in Appendix C), and strong-connectivity irreducibility (`Matrix.IsIrreducible`);
- **Lemma 2.3**: existence, strict Hulthén-basis positivity, non-degeneracy, and symmetry eigenvalues ($\mathcal{T}\Theta_L = -\Theta_L$, $\mathcal{R}\Theta_L = (-1)^{L/2}\Theta_L$, $\mathcal{F}\Theta_L = \Theta_L$) of the spin-singlet ground state $\Theta_L$ on $T_L$ for every even $L$;
- **Proposition 2.2** (Nachtergaele–Spitzer–Starr, with amended inequality direction): complete proof of strict ferromagnetic ordering of energy levels $E_{\min}^{\mathrm{FM}}(S+1; C_L) < E_{\min}^{\mathrm{FM}}(S; C_L)$ for even $L$ and $0 \le S < L/2$, and `SatisfiesFOEL` for open chains;
- **Corollary 2.5** and **Corollary 2.4**: the double-commutator perturbation identity, exact SMA numerator identity, denominator-guarded SMA quotient formula, spin-$1$ variational upper bound, and a concrete $L = 6, \ell = 1$ witness ($E_{\min}^{\mathrm{FM}}(0; T_6) = (5 - \sqrt{13})/2 < 3/2$, $Z_6(1) > 0$, $\mathcal{E}^{\mathrm{SMA}}_6(1) > 0$);
- the open singlet FOEL-violation conjecture (**Conjecture 2.1**, `SingletFOELViolationConjecture`) formulated as a `Prop`, exact $L = 2$ and $L = 4$ spectra (verifying the equality boundary $E_{\min}^{\mathrm{FM}}(0; T_4) = E_{\min}^{\mathrm{FM}}(1; T_4) = 1$), Bloch-wall commutator and spin-wave dispersion identities, and five documented discrepancies in `## Formalization Notes`.

Numerical exact-diagonalization data/plots (up to $L = 20$), heuristic perturbation discussions, and external literature summaries (Sutherland's elliptic-integral dispersion and higher-spin remarks) are outside the scope of formal proof.

Every theorem is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Section-to-Module Map

| Paper section / result | Module | Key declarations |
| --- | --- | --- |
| Sec. 1 (Eq. (1)): spin-$1/2$ algebra & Casimir | `Papers/arxiv_2307_12773/SpinAlgebra.lean` | `spinX`, `spinY`, `spinZ`, `spinPlus`, `spinMinus`, `totalSpin*`, `casimirOp`, `casimirOp_eq_z_sq_add_z_add_minus_plus`, `norm_sq_totalSpinMinus_sub_totalSpinPlus` |
| Sec. 2 (L461–486, L706): $\mathcal{T}, \mathcal{R}, \mathcal{F}, U$ | `Papers/arxiv_2307_12773/Symmetries.lean` | `permOp`, `translationOp`, `reflectionOp`, `spinFlipOp`, `spinFlipOp_eq_exp`, `shiftedReflectFlipOp` |
| Sec. 1–3 (Eq. (1), L358, L377, L839): Hamiltonians & TL bridge | `Papers/arxiv_2307_12773/Hamiltonians.lean` | `heisenbergBond`, `heisenbergBond_eq_ladder`, `heisenbergBond_eq_spinGenerator`, `ringHamiltonian`, `openChainHamiltonian`, `graphHamiltonian`, `xxzRingHamiltonian` |
| Sec. 1–2 (Eq. (2), Conjecture 2.1, L342–388): sectors, Rayleigh–Ritz, conjecture | `Papers/arxiv_2307_12773/Spectrum.lean` | `spinSector`, `highestWeightSector`, `rayleighQuotient`, `minEnergy`, `ringMinEnergy`, `openChainMinEnergy`, `exists_minEnergy_eigenvector`, `minEnergy_spinSectorHalf_eq_highestWeightSector`, `SingletFOELViolationConjecture`, `SatisfiesFOEL`, `singlet_sum_spinZ_ring` |
| Sec. 2 (L405–432, L487–492): Hulthén bracket basis | `Papers/arxiv_2307_12773/HulthenBasis.lean` | `hulthenHalfVec`, `hulthenSingletVec`, `hulthenHalfBasis`, `hulthenSingletBasis`, `translationOp_hulthenSingletVec`, `reflectionOp_hulthenSingletVec`, `spinFlipOp_hulthenSingletVec` |
| Sec. 2–4 (L499, L704–786, L820, L1323–1366): momentum operators & commutators | `Papers/arxiv_2307_12773/MomentumCommutators.lean` | `widehatSpinPlus`, `widehatSpinMinus`, `adjoint_widehatSpinPlus`, `shiftedReflectFlipOp_conj_widehatSpinPlus`, `commutatorOp_widehatSpinPlus_ringHamiltonian`, `doubleCommutator_widehatSpinMinus_widehatSpinPlus_ringHamiltonian`, `doubleCommutator_widehatSpinPlus_ringHamiltonian_fourier`, `blochWallState`, `commutatorOp_ringHamiltonian_widehatSpinMinus_allUp`, `hamiltonian_pow_expansion` |
| App. C (L1637–1681): TL matrix action & irreducibility | `Papers/arxiv_2307_12773/TemperleyLiebAction.lean` | `tlAdjStep`, `tlWrapStep`, `heisenbergBond_hulthenHalfVec`, `heisenbergBond_wrap_hulthenSingletVec`, `openChainHulthenMatrix`, `ringSingletMatrix`, `openChainShiftMatrix_isIrreducible`, `ringSingletShiftMatrix_isIrreducible` |
| Sec. 2 (Lemma 2.3, L434–445, L487–492): Perron–Frobenius & $L = 6$ | `Papers/arxiv_2307_12773/PerronFrobenius.lean` | `exists_unique_singlet_ground_state`, `singletGroundState`, `singlet_ground_eigenspace_eq_span`, `translationOp_singletGroundState`, `reflectionOp_singletGroundState`, `spinFlipOp_singletGroundState`, `ringMinEnergy_six_zero`, `widehatSpinPlus_one_singletGroundState_six_ne_zero` |
| Sec. 2 (Proposition 2.2, L361–389): open-chain FOEL | `Papers/arxiv_2307_12773/OpenChainFOEL.lean` | `openChainGraph`, `openChain_ferromagnetic_ordering_half`, `openChain_ferromagnetic_ordering`, `openChainGraph_satisfiesFOEL` |
| Sec. 2 & 4 (Corollary 2.4, Corollary 2.5, L511–555, L712–791, L1279): SMA | `Papers/arxiv_2307_12773/SingleModeApprox.lean` | `singlet_perturbation_doubleCommutator`, `smaStructureFactor`, `smaTrialEnergy`, `sma_numerator_formula`, `sma_trial_energy_formula`, `sma_trial_energy_pos`, `widehatSpinPlus_singlet_mem_spinSector_one`, `ringMinEnergy_one_sub_zero_le_smaTrialEnergy`, `sma_six_one_witness` |
| Sec. 2–4: exact $L = 2, 4$ spectra & formalization notes counterexamples | `Papers/arxiv_2307_12773/Counterexamples.lean` | `openChainMinEnergy_two_zero`, `ringMinEnergy_four_zero`, `ringMinEnergy_four_one`, `erratum_nssfoel_direction_counterexample`, `erratum_sma_denominator_zero_counterexample`, `erratum_rf_conj_counterexample`, `erratum_fourier_double_commutator_counterexample`, `blochWallState_four_not_mem_spinSector`, `erratum_bloch_wall_peak_counterexample`, `blochWallState_structureFactor` |
| Umbrella entrypoint | `Papers/arxiv_2307_12773/` | Re-exports all 11 modules above |

## Formalization Notes

Five mathematical discrepancies found in the compiled source of `arXiv:2307.12773v5` (with compiling counterexamples on the genuine spin-chain carriers and proved amended statements) are detailed below.

All line references below refer to the compiled LaTeX source
`SingletStabilityY25M01D07.tex` of `arXiv:2307.12773v5`
(David Heson, Shannon Starr, Jacob Thornton, *Violation of Ferromagnetic Ordering of Energy Levels
in Spin Rings for the Singlet*, submitted 2023-07-24; source updated 2025-01-07).

Every item below is accompanied by a compiling Lean 4 counterexample on the paper's actual
spin-$1/2$ Heisenberg Hilbert space and Hamiltonian operators in
`Papers/arxiv_2307_12773/Counterexamples.lean`, together with the proved amended theorem.

---

### 1. Reversed inequality direction in Proposition 2.2 and FOEL-$n$

- **Source location**: Section 2, Proposition 2.2 (line 367) and the FOEL-$n$ definition
  (lines 386–387) of `arXiv:2307.12773v5`.
- **Note**: Line 367 prints
  $E_{\min}^{\mathrm{FM}}(S; C_L) < E_{\min}^{\mathrm{FM}}(S+1; C_L)$ for $S = 0, \dots, (L/2)-1$,
  and lines 386–387 print
  $E_{\min}^{\mathrm{FM}}(\tfrac{1}{2}|\mathcal{V}| - n; \mathcal{G}) < E_{\min}^{\mathrm{FM}}(\tfrac{1}{2}|\mathcal{V}| - n + 1; \mathcal{G})$.
  For the ferromagnetic Heisenberg Hamiltonian (Equation (1)), higher total spin has *lower*
  energy ($E_{\min}^{\mathrm{FM}}(L/2; C_L) = 0$ is the absolute minimum, while lower-spin sectors
  have strictly positive energies), so the inequality direction is reversed relative to the intended
  ferromagnetic ordering (and relative to the singlet-violation conjecture, Conjecture 2.1, on line 343).
- **Counterexample**: At $L = 2, S = 0$ on the open chain $C_2$,
  $E_{\min}^{\mathrm{FM}}(0; C_2) = 1 > 0 = E_{\min}^{\mathrm{FM}}(1; C_2)$.
  Verified in `Papers.arxiv_2307_12773.openChainMinEnergy_two_zero`,
  `openChainMinEnergy_two_one`, and `erratum_nssfoel_direction_counterexample`.
- **Formalized statement**:
  $E_{\min}^{\mathrm{FM}}(S+1; C_L) < E_{\min}^{\mathrm{FM}}(S; C_L)$ for even $L$ and
  $0 \le S < L/2$, and `SatisfiesFOEL G n` defined as
  $E_{\min}^{\mathrm{FM}}(L/2 - n + 1; \mathcal{G}) < E_{\min}^{\mathrm{FM}}(L/2 - n; \mathcal{G})$.
  Proved in full in `Papers.arxiv_2307_12773.openChain_ferromagnetic_ordering_half`,
  `openChain_ferromagnetic_ordering`, and `openChainGraph_satisfiesFOEL`.

---

### 2. Vanishing of the SMA denominator $Z_L(\ell)$ at $L = 4, \ell = 2$

- **Source location**: Section 2, line 556 (following Corollary 2.4, lines 511–555) of
  `arXiv:2307.12773v5`.
- **Note**: Line 556 asserts *"From its definition, $Z_L(\ell) > 0$"* for even $L$ and
  $\ell \in \{1, \dots, L - 1\}$, where $Z_L(\ell) = \|\widehat{S}^+_\ell \Theta_L\|^2$.
  At $L = 4$, the unique unit-norm singlet ground state is
  $\Theta_4 = \frac{1}{2}(S^-_1 - S^-_3)(S^-_2 - S^-_4)|\uparrow\uparrow\uparrow\uparrow\rangle$
  (sum of the two Hulthén planar-matching states), which is annihilated by
  $\widehat{S}^+_2 = -S^+_1 + S^+_2 - S^+_3 + S^+_4 = -(S^+_1 + S^+_3) + (S^+_2 + S^+_4)$,
  giving $Z_4(2) = 0$.
- **Counterexample**: Verified on $T_4$ at $\ell = 2$ in
  `Papers.arxiv_2307_12773.widehatSpinPlus_two_singletGroundState4` and
  `erratum_sma_denominator_zero_counterexample` (together with `ringMinEnergy_four_zero`,
  `ringMinEnergy_four_one`, and `ringMinEnergy_four_zero_eq_one` confirming
  $E_{\min}^{\mathrm{FM}}(0; T_4) = E_{\min}^{\mathrm{FM}}(1; T_4) = 1$).
- **Formalized statement**: The SMA numerator identity holds unconditionally for all even $L \ge 2$
  and $\ell \in \mathbb{Z}$ (`Papers.arxiv_2307_12773.sma_numerator_formula`), while the
  normalized quotient identity (`sma_trial_energy_formula`) and positivity (`sma_trial_energy_pos`)
  include the explicit nonvanishing hypothesis $\widehat{S}^+_\ell \Theta_L \ne 0$
  (equivalently $Z_L(\ell) > 0$), witnessed concretely at $L = 6, \ell = 1$ in
  `sma_six_one_witness`.

---

### 3. Phase factor in $\mathcal{R}\mathcal{F}$ conjugation of $\widehat{S}^+_\ell$

- **Source location**: Section 2, lines 708–709 and line 774 of `arXiv:2307.12773v5`.
- **Note**: Lines 708–709 state
  $\widehat{S}^-_{-\ell} = \mathcal{R}\mathcal{F}\widehat{S}^+_\ell \mathcal{F}\mathcal{R}$
  (and line 774 applies Corollary 2.5 with $U = \mathcal{R}\mathcal{F}$).
  With the paper's 1-based Fourier definition
  $\widehat{S}^\pm_\ell = \sum_{\alpha=1}^L e^{2\pi i \ell \alpha / L} S^\pm_\alpha$ (line 499)
  and reflection $\mathcal{R}$ mapping site $\alpha \mapsto L + 1 - \alpha$ (lines 484–485),
  conjugation yields an extra phase factor:
  $\mathcal{R}\mathcal{F}\widehat{S}^+_\ell\mathcal{F}\mathcal{R} = e^{2\pi i \ell / L}\widehat{S}^-_{-\ell}$.
- **Counterexample**: At $L = 2, \ell = 1$, $e^{2\pi i / 2} = -1$, so
  $\mathcal{R}\mathcal{F}\widehat{S}^+_1\mathcal{F}\mathcal{R} = -\widehat{S}^-_{-1} \ne \widehat{S}^-_{-1}$.
  Verified in `Papers.arxiv_2307_12773.erratum_rf_conj_counterexample`.
- **Formalized statement**: The exact phase identity is proved in
  `Papers.arxiv_2307_12773.reflectionOp_spinFlipOp_conj_widehatSpinPlus`, and composing with
  lattice translation to form the self-adjoint symmetry unitary $U = \mathcal{T}\mathcal{R}\mathcal{F}$
  (`shiftedReflectFlipOp L`) gives the exact intertwining relation
  $U^* \widehat{S}^+_\ell U = \widehat{S}^-_{-\ell}$
  (`shiftedReflectFlipOp_conj_widehatSpinPlus`), which satisfies all hypotheses of Corollary 2.5
  and yields Corollary 2.4 verbatim (`sma_numerator_formula`).

---

### 4. Missing $1/L$ factor and imaginary unit $i$ in the Fourier double raising commutator

- **Source location**: Section 4, lines 1341–1342 of `arXiv:2307.12773v5`.
- **Note**: Lines 1341–1342 print
  $$[\widehat{S}^+_\ell, [\widehat{S}^+_k, H_L^{\mathrm{FM}}]]
  = (1 - e^{2\pi i k/L})(1 - e^{2\pi i \ell/L}) \sum_{m=0}^{L-1} e^{-2\pi m/L} \widehat{S}^+_m \widehat{S}^+_{k+\ell-m},$$
  omitting both the discrete Fourier normalization factor $1/L$ and the imaginary unit $i$ in the
  phase $e^{-2\pi i m/L}$.
- **Counterexample**: At $L = 2, k = 1, \ell = 1$, acting on $|\downarrow\downarrow\rangle$ gives
  coordinate $8$ on $|\uparrow\uparrow\rangle$ for the left-hand side, whereas the printed
  right-hand side gives $8(1 - e^{-\pi}) \ne 8$.
  Verified in `Papers.arxiv_2307_12773.erratum_fourier_double_commutator_counterexample`.
- **Formalized statement**:
  $$[\widehat{S}^+_\ell, [\widehat{S}^+_k, H_L^{\mathrm{FM}}]]
  = \frac{(1 - e^{2\pi i k/L})(1 - e^{2\pi i \ell/L})}{L}
    \sum_{m=0}^{L-1} e^{-2\pi i m/L} \widehat{S}^+_m \widehat{S}^+_{k+\ell-m}$$
  for all $L \ge 2$ and $k, \ell \in \mathbb{Z}$, proved in
  `Papers.arxiv_2307_12773.doubleCommutator_widehatSpinPlus_ringHamiltonian_fourier`.

---

### 5. Peak momentum index in the Bloch-wall structure-factor calculation

- **Source location**: Section 3, line 863 of `arXiv:2307.12773v5`.
- **Note**: Line 863 states that substituting $\Xi_L^{\mathrm{Bloch}}(0) =
  (\widehat{S}^-_1)^{L/2}|\uparrow\cdots\uparrow\rangle$ (line 820) for $\Theta_L$ gives
  $Z_L(1) = (L/2)((L/2)+1)$ and $Z_L(\ell) = (L/2)((L/2)-1)/(L-1)$ for $\ell \ne 1$.
  Because both $\widehat{S}^-_1$ and $\widehat{S}^+_\ell$ use the phase $e^{+2\pi i \ell\alpha/L}$
  (line 499), constructive interference in $\widehat{S}^+_\ell \Xi_L^{\mathrm{Bloch}}(0)$ occurs
  at $\ell \equiv -1 \pmod{L}$ (i.e. $\ell = L - 1$) rather than $\ell = 1$ (while the reflected
  Bloch wall $\mathcal{R}\Xi_L^{\mathrm{Bloch}}(0)$ peaks at $\ell = 1$).
- **Counterexample**: At $L = 4$,
  $\|\widehat{S}^+_1 \Xi_4^{\mathrm{Bloch}}(0)\|^2 / \|\Xi_4^{\mathrm{Bloch}}(0)\|^2 = 2/3 \ne 6$,
  whereas at $\ell = 3 \equiv -1 \pmod{4}$ the normalized structure factor equals
  $6 = (4/2)((4/2) + 1)$.
  Verified in `Papers.arxiv_2307_12773.blochWallState_four_structureFactor_one`,
  `blochWallState_four_structureFactor_three`, and `erratum_bloch_wall_peak_counterexample`.
- **Formalized statement**: For every even $L \ge 2$ and $\ell \in \mathbb{Z}$,
  $$\|\widehat{S}^+_\ell \Xi_L^{\mathrm{Bloch}}(0)\|^2 / \|\Xi_L^{\mathrm{Bloch}}(0)\|^2$$
  equals $(L/2)((L/2)+1)$ when $L \mid (\ell + 1)$ and $(L/2)((L/2)-1)/(L-1)$ otherwise,
  proved in `Papers.arxiv_2307_12773.blochWallState_structureFactor`.

## Source & Attribution

- **Title**: *Violation of Ferromagnetic Ordering of Energy Levels in Spin Rings for the Singlet*
- **Author(s)**: David Heson, Shannon Starr, Jacob Thornton
- **Copyright**: Copyright © 2023 David Heson, Shannon Starr, Jacob Thornton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12773 (`arXiv:2307.12773v5`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) section above are an AI-generated mathematical formalization adapted from the source preprint, with five documented repairs recorded in [Formalization Notes](#formalization-notes). No endorsement by or affiliation with the original authors or copyright holders is implied.
