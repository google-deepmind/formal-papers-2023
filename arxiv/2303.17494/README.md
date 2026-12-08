# Formalization of *Wavelet representation of hardcore bosons* (`arXiv:2303.17494v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This section records mathematical discrepancies identified in the compiled LaTeX source
`main.tex` of Etienne Granet, *"Wavelet representation of hardcore
bosons"*, `arXiv:2303.17494v2` (*J. Stat. Mech.* (2023) 123102). Every discrepancy below is
accompanied by a formally proved counterexample and an amended statement under standard Lean axioms
inside `namespace Papers.arxiv_2303_17494`.

---

### 1. Cross-box Girardeau sign in Lemma 1 (`main.tex:403, 426`)

- **Compiled statement**: Lemma 1 (`main.tex:403`) states
  $\langle\pmb{\lambda}|\pmb{\bar{\alpha}}\rangle = \det_{j,k}\varphi(\lambda_j, \bar{\alpha}_k)$
  with no cross-box sign factor, using $\prod_{i<j}\mathrm{sgn}(x_i - x_j)$ at `main.tex:234` and
  `main.tex:263`.
- **Note**: For any pair $p < q$ with $b(\bar{\alpha}_p) < b(\bar{\alpha}_q)$ on the box
  support $x_p \in \mathrm{box}(b(\bar{\alpha}_p))$, $x_q \in \mathrm{box}(b(\bar{\alpha}_q))$, we
  have $x_p < x_q$ and hence $\mathrm{sgn}(x_p - x_q) = -1$ at `main.tex:426`. Thus the exact
  overlap carries $(-1)^{\mathrm{crossBoxPairCount}(\bar{\alpha})}$.
- **Formalized counterexample & repair**:
  - Counterexample: `Papers.arxiv_2303_17494.lemma1_unsigned_counterexample` (`Overlaps.lean`,
    $N = 2$, $n = 2$, $L = 1$).
  - Repair: `Papers.arxiv_2303_17494.bosonInner_eigenstateWave_waveletStateWave` and
    `Papers.arxiv_2303_17494.inner_fockEigenstate_fockSignedWaveletState`.

### 2. Ordering sign in the cumulative reduced density matrix (`main.tex:587` vs `main.tex:649`)

- **Compiled statement**: The definition at `main.tex:587` writes
  $\rho_b^{\mathrm{cumul}}$ as an unsigned sum over subsets $\pmb{\bar{\beta}} \setminus \pmb{\bar{x}} = \pmb{\bar{\gamma}} \setminus \pmb{\bar{y}}$, whereas the proof of Theorem 2 at
  `main.tex:649` places $\pmb{\bar{x}}$ and $\pmb{\bar{y}}$ in the first $M$ slots of the
  determinant.
- **Note**: In the canonical sorted Slater basis, moving $\pmb{\bar{x}}$ and $\pmb{\bar{y}}$
  into sorted order introduces a relative permutation sign whenever $\pmb{\bar{x}} \neq \pmb{\bar{y}}$
  and an ambient mode in box $b$ lies strictly between them.
- **Formalized counterexample & repair**:
  - Counterexample: `Papers.arxiv_2303_17494.cumulativeRDM_unsigned_sorted_counterexample`
    (`Theorem2Errata.lean`, $N = 2$, $M = 1$, $n = 2$, giving $-1/2 \neq +1/2$).
  - Repair: ordered-slot `Papers.arxiv_2303_17494.cumulativeRDMState` (`CumulativeRDM.lean`),
    which satisfies both the mode-contraction relations (`ModeContraction.lean`) and Theorem 2
    (`Theorem2RDM.lean`); for the ordinary reduced density matrix $\rho_b$, the two conventions
    coincide (`reducedDensityMatState_singleton_eq_sorted`).

### 3. Transposed arguments of $\psi_t$ and $G_t$ in Theorem 2 and downstream formulas (`main.tex:633, 722, 892, 896, 938, 973, 978, 1007`)

- **Compiled statement**: Theorem 2 (`main.tex:633`) states
  $\langle\pmb{\bar{x}}|\rho_b^{\mathrm{cumul}}|\pmb{\bar{y}}\rangle = \sum_{q_1,\dots,q_M=1}^N \det_{i,j}[\psi_t(\bar{\alpha}_{q_i},\bar{x}_i)\psi_t(\bar{\alpha}_{q_j},\bar{y}_i)^*]$, and this
  transposed argument order is repeated at `main.tex:722, 892, 896, 938, 973, 978, 1007` (writing
  initial modes first and final modes second, and consequently $b(\bar{\alpha}) - b$ rather than
  $b - b(\bar{\alpha})$ at `main.tex:938, 1007`).
- **Note**: The proof at `main.tex:682` derives the reversed order
  $\psi_t(\bar{x}_i,\bar{\alpha}_{q_i})\psi_t(\bar{y}_i,\bar{\alpha}_{q_j})^*$, and $\psi_t$ (as well
  as $G_t$ and $G_t^{\mathrm{hydro}}$ between distinct boxes) is not symmetric in its two wavelet
  arguments. Because $G_t^{\mathrm{hydro}}(\bar{u}, \bar{w})$ peaks at
  $b(\bar{u}) - b(\bar{w}) \approx +2t\kappa\alpha$, the transposed order at `main.tex:892, 896, 938, 1007`
  time-reverses $t \mapsto -t$ and flips the ballistic transport velocity from $+2\alpha$
  ($b \approx b(\bar{\alpha}) + 2t\kappa\alpha$, matching GHD at `main.tex:776` and `main.tex:940`) to
  $-2\alpha$ ($b \approx b(\bar{\alpha}) - 2t\kappa\alpha$).
- **Formalized counterexamples & repairs**:
  - Counterexamples:
    - `Papers.arxiv_2303_17494.theorem2_transposed_arg_counterexample` (`Theorem2Errata.lean`,
      $v = 0$, $L = 2\pi$, $n = 3$, $t = \pi/2$, $N = 2$ even, $M = 1$),
    - `Papers.arxiv_2303_17494.hydroParticle_transposed_arg_counterexample`
      (`HydrodynamicRelaxation.lean`, $L = 1$, $n = 4$, $N = 2$ even, giving a counterexample to the transposed
      formulas at `main.tex:892, 896, 938` and $-2\alpha$ transport),
    - `Papers.arxiv_2303_17494.hydroOffDiag_transposed_arg_counterexample`
      (`OffDiagRelaxation.lean`, $L = 1$, $n = 4$, giving a counterexample to the transposed formula at `main.tex:1007`).
  - Repairs: `Papers.arxiv_2303_17494.theorem2_evolvedCumulativeRDM` (`Theorem2RDM.lean`),
    `effectiveRootDensity` and `boundaryGreenFromPsi` (`LocalObservables.lean`),
    `obsBoxExpectation`, `boxObsExpectationState_zero_potential_eq_obsBoxExpectation`,
    `hydroParticleContent`, `tendsto_hydroParticleContent_sub_periodicTriangle`, and
    `tendsto_hydroParticleContent_sub_eq938` (`HydrodynamicRelaxation.lean`), and
    `hydroOffDiagContent` and `tendsto_hydroOffDiagContent_sub_limit` (`OffDiagRelaxation.lean`).

### 4. Box wavelet normalization in density two-point and boundary Green's functions (`main.tex:611, 708–722, 978–998`)

- **Compiled statement**: The displays at `main.tex:611, 978, 988, 998` carry a prefactor $1/L^2$, `main.tex:711, 718, 722` carry $1/L$, `main.tex:708` writes $x = (b_1 - 1)n/L$ and $y = (b_2 - 1)n/L$, and `main.tex:722` sums $q = 1,\dots,M$.
- **Note**: Each single-particle wavelet mode on box $b$ (`main.tex:263`) has amplitude
  $\sqrt{n/L}$ rather than $1/\sqrt{L}$, so the one-point density and boundary Green's function
  carry $n/L$ and the two-point density carries $(n/L)^2$. The left endpoint of box $b$ is
  $(b - 1)L/n$ (matching `main.tex:251`), and the initial-state particle sum at `main.tex:722` runs
  over $q = 1,\dots,N$.
- **Formalized counterexamples & repairs**:
  - Counterexamples: `Papers.arxiv_2303_17494.twoPointDensity_eq611_counterexample` ($N = 2$ even,
    $n = 2$, $L = 1$, giving $16 \neq 4$) and
    `Papers.arxiv_2303_17494.boundaryGreen_eq711_counterexample` ($N = 2$ even, $n = 2$, $L = 1$,
    giving $1 \neq 1/2$ on `waveletModeFun` and `cumulativeRDMState`) in `LocalObservables.lean`.
  - Repairs: `onePointDensity_singleParticle`, `twoPointDensity_twoParticle_eq_wavefunction_normSq`,
    `twoPointDensity_det_factorization`, `exp_boxLeftBoundary_mul_boxMomentum`, and
    `boundaryGreenFromCumul_eq_fromPsi` (`LocalObservables.lean`).

### 5. Integer-resonance non-uniformity in Lemma 3 (`main.tex:791–796`)

- **Compiled statement**: Lemma 3 (`main.tex:791–796`) asserts a uniform
  error bound $|G_t(\bar{\alpha},\bar{\beta}) - G_t^{\mathrm{hydro}}(\bar{\alpha},\bar{\beta})| = O(\kappa^2\sqrt{\tau}/|\alpha - \beta|)$ for all $\alpha \neq \beta$ of order $\Lambda$.
- **Note**: Whenever $2t\kappa\alpha \in \mathbb{Z}$ or $2t\kappa\beta \in \mathbb{Z}$, the
  floor function in $G_t^{\mathrm{hydro}}$ jumps by $2\kappa / |\alpha - \beta|$, whereas $G_t$ is
  continuous in $t$. The off-diagonal bound therefore requires a non-resonance margin
  $\mathrm{dist}(2t\kappa\alpha,\mathbb{Z}), \mathrm{dist}(2t\kappa\beta,\mathbb{Z}) \ge \delta > 0$,
  contributing a $1/\delta$ factor together with Weyl logarithmic factors
  $\sqrt{1 + \log(1 + (\kappa\sqrt{t})^{-1})}(1 + \log(1 + (t\kappa(|\alpha| + |\beta|) + |\alpha - \beta|\sqrt{t})/\delta))$.
- **Formalized counterexample & repair**:
  - Counterexample:
    `Papers.arxiv_2303_17494.exists_smoothHydrodynamicLimit_resonance_counterexample`
    (`HydrodynamicGreen.lean`).
  - Repair: `norm_freeGreen_sub_hydroGreen_of_freq_ne_le`, `exists_hydroGreen_offdiag_bound`, and
    `norm_freeGreen_sub_hydroGreen_le` (`HydrodynamicGreenOffDiag.lean`), together with the
    unconditional diagonal bounds `norm_freeGreen_sub_hydroGreen_of_freq_eq_le` and
    `exists_hydroGreen_diag_bound` (`HydrodynamicGreen.lean`).

### 6. Modulo-$n$ periodicity in $P_w^{\mathrm{hydro}}(\bar{\alpha}; 0)$ (`main.tex:938`)

- **Compiled statement**: The formula at `main.tex:938` writes
  $P_w^{\mathrm{hydro}}(\bar{\alpha}; 0) = w(\alpha)(1 - |b(\bar{\alpha}) - b - 2t\kappa\alpha|)\mathbf{1}_{|b(\bar{\alpha}) - b - 2t\kappa\alpha| < 1}$ without reducing modulo $n$.
- **Note**: Because the $n$-box ring is periodic modulo $n$, the hydrodynamic limit (in the
  physical untransposed order $d = b - b(\bar{\alpha})$, see item 3) is the $n$-periodic triangle sum
  `periodicTriangle n (b - b(ᾱ)) (2 t κ α)`. The single-passage triangle form holds on
  $|b - b(\bar{\alpha}) - 2t\kappa\alpha| < n - 1$ and fails at wraparound $2t\kappa\alpha = n$.
- **Formalized witness & repair**:
  - Wraparound witness: `Papers.arxiv_2303_17494.hydroParticleContent_wraparound_witness`
    (`HydrodynamicRelaxation.lean`).
  - Repair: `tendsto_hydroParticleContent_sub_periodicTriangle` and
    `tendsto_hydroParticleContent_sub_eq938` (`HydrodynamicRelaxation.lean`).

### 7. Non-vanishing $O(1)$ tail sum $S$ in off-diagonal relaxation $P_w^{\mathrm{hydro}}(\bar{\alpha}; \delta)$ (`main.tex:1031–1044`)

- **Compiled statement**: The derivation at `main.tex:1031–1044` drops the phase
  $e^{4\pi i t\kappa\delta\alpha}$ at `main.tex:1031`, concludes $S = o(1)$ (`main.tex:1039`), and deduces a
  formula with prefactor $1/(i\pi\delta)$ and an uncancelled $|2t\kappa\alpha - \lfloor 2t\kappa\alpha + 1/2\rfloor|$ term (`main.tex:1044`).
- **Note**: In the smooth hydrodynamic regime, $S$ is $O(1)$ rather than $o(1)$ (e.g.
  converging to $(1 + i)/(4\pi) \neq 0$). Including the true $O(1)$ tail cancels the $|z|$ term and
  yields (using physical $d = b - b(\bar{\alpha})$, item 3, and cancelling the $(-1)^k$ signs of
  $\tilde{\delta}$ into an unsigned modulo-$n$ indicator difference) the simplified limit
  $w(\alpha)\frac{1 - e^{4\pi i t\kappa\delta\alpha}}{2\pi i\delta}\left(\delta_{(b - b(\bar{\alpha}) - \lfloor 2t\kappa\alpha\rfloor)\bmod n} - \delta_{(b - b(\bar{\alpha}) - \lfloor 2t\kappa\alpha\rfloor - 1)\bmod n}\right)$,
  where $\delta_{m \bmod n} = \mathbf{1}_{n \mid m}$, which still has zero integral over $\alpha$
  (`main.tex:1048`), preserving the paper's destructive interference conclusion.
- **Formalized counterexample & repair**:
  - Counterexample:
    `Papers.arxiv_2303_17494.exists_smoothHydrodynamicLimit_offDiag_counterexample`
    (`OffDiagInterference.lean`) and `offDiagTailSum_one_pi_div_two` (`OffDiagRelaxation.lean`).
  - Repair: `tendsto_hydroOffDiagContent_sub_limit` (`OffDiagRelaxation.lean`),
    `integral_hydroOffDiagSinglePassage_eq_zero`, and `integral_hydroOffDiagLimit_period_eq_zero`
    (`OffDiagInterference.lean`).

### 8. Hydrodynamic scaling in §6.3 (`main.tex:1256–1262`)

- **Compiled statement**: The discussion at `main.tex:1256–1262` states that rescaling $t \propto 1/n$ at fixed $L$
  approaches the hydrodynamic limit (`main.tex:754`).
- **Note**: At fixed $L$, $\kappa = n/L$ and $\tau_n = c/n$ give
  $\tau_n \kappa_n^2 = c n / L^2 \to \infty$, violating condition `(i)` $\tau\kappa^2 \to 0$ at
  `main.tex:754`. Achieving the smooth hydrodynamic limit requires faster time/system scaling (such as
  $L_m = (m+1)^2, n_m = (m+1)^3$ or fixed-$L$ $\tau_n = 1/n^3$).
- **Formalized counterexample & repair**:
  - Counterexample: `Papers.arxiv_2303_17494.not_isHydrodynamicLimit_fixedL_linearInv`
    (`QuenchProtocols.lean`).
  - Repair witnesses: `exists_newtonCradle_shortTime_smoothHydrodynamicLimit` and
    `exists_fixedL_shortTime_smoothHydrodynamicLimit` (`QuenchProtocols.lean`).

### Minor display typos noted in passing

- `main.tex:509`: intermediate bra written $\langle\pmb{\bar{\alpha}}|$ instead of
  $\langle\pmb{\bar{\gamma}}|$; `main.tex:521, 529`: reversed argument order in
  $\varphi(\lambda, \bar{\alpha})$ relative to `main.tex:410`.
- `main.tex:989`: $\delta, \delta' \in K$ written instead of $K_{\mathrm{box}}$.
- `main.tex:1204`: $x^{2t/t_0}$ interpreted as $(x^2)^{t/t_0} = |x|^{2t/t_0}$ for $x < 0$
  (`adiabaticWellPotential` in `QuenchProtocols.lean`).

## Source & Attribution

- **Title**: *Wavelet representation of hardcore bosons*
- **Author(s)**: Etienne Granet
- **Copyright**: Copyright © 2023 Etienne Granet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17494 (`arXiv:2303.17494v2`); DOI: https://doi.org/10.1088/1742-5468/ad082c; J. Stat. Mech. (2023) 123102
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory formalizes the mathematical definitions, lemmas, theorems, identities, and
algorithmic properties of Etienne Granet, *"Wavelet representation of hardcore bosons"*
(`arXiv:2303.17494v2`, `main.tex`), inside
`namespace Papers.arxiv_2303_17494`, exported via `Papers/arxiv_2303_17494/`.

- **Axioms**: Every theorem in `Papers/arxiv_2303_17494/` and in the two supporting `PaperLib/`
  leaf modules (`PaperLib/Analysis/Fourier/TwistedLattice.lean` and
  `PaperLib/LinearAlgebra/Determinant/Andreief.lean`) is proved completely under standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Scope**: All compiled mathematical statements in §§1–6 of `main.tex` (Lemmas 1–3, Theorems 1–2,
  all local-observable, hydrodynamic-relaxation, destructive-interference, QR-algorithm, and
  protocol/scaling statements) are formalized, together with verified counterexamples and sharp
  repairs for the minor source discrepancies logged in `## Formalization Notes`. Empirical numerical simulation
  figures (`Figs. 3–7` in §§6.2–6.4) and prose-only discussion in §7 carry no formal proof
  obligations.

## Module Map

| Module | Source sections | Main formalized content |
| --- | --- | --- |
| `Defs.lean` | §2, §3, §5 | Ring/box momentum lattices (`K`, `K_box`), wavelet index `WaveletMode` (`K_⊗`), Girardeau eigenstates & wavelet states, `overlapKernel`, `freeGreen`, `boxPotentialOp`, `tildeDelta`, `discreteDeriv`, `hydroGreen`. |
| `SingleParticleBasis.lean` | §2.1–§2.2, §3.1–§3.2 | `L²((0, L], ℂ)` `ringHilbertBasis` and `waveletHilbertBasis`, inner product `overlapKernel`, Parseval identities, `freeGreen_zero`, unitary `overlapIsometryEquiv`. |
| `Overlaps.lean` | §2, §3.1 (Lemma 1) | Bosonic symmetry, orthonormality, **Lemma 1** (`bosonInner_eigenstateWave_waveletStateWave`) with cross-box Girardeau sign, Fock-space mismatch vanishing, and `lemma1_unsigned_counterexample`. |
| `FormFactors.lean` | §2.3, §3.2 | Unitarity of `freeGreenOp`, boundedness/self-adjointness of `interactionOp`, Dyson propagator `tildePsiOp`, dressed propagator `dressedPsiOp`, `m`-step Trotter operators and strong convergence, antisymmetric `SlaterSector` and `slaterMapEquiv`. |
| `ExactDynamics.lean` | §3.1–§3.2 (Theorem 1, Lemma 2) | **Lemma 2** (`andreief_finset`, `andreief_wavelet`, `andreief_ring`), Trotter `N`-particle Andréief recurrence, **Theorem 1** (`theorem_formFactor_evolution`, `theorem_bosonWaveletEvolution_eq_det`), wavelet expectation expansion (`main.tex:396`), `v = 0` consistency, and non-differentiability remark (`not_differentiableAt_freeGreen_zero`). |
| `CumulativeRDM.lean` | §4.1, §4.4.1 | `reducedDensityMatState`, `cumulativeRDMState`, `evolvedReducedDensityMat`, `evolvedCumulativeRDM`, particle-number mismatch vanishing, and singleton sorted-basis equivalence for `ρ_b`. |
| `ModeContraction.lean` | §4.1, §4.4.1 | Mode-contraction superoperator `modeContractOp` (`T[ρ]`, `main.tex:592`) and exact exponential (`main.tex:596`) and alternating inversion (`main.tex:600`) series identities. |
| `Theorem2RDM.lean` | §4.3, §4.4.1 (Theorem 2) | **Theorem 2** (`cumulativeRDM_eq_det`, `theorem2_evolvedCumulativeRDM`, `main.tex:682`) for arbitrary box subsets `S`, with single-box and two-box specializations. |
| `Theorem2Errata.lean` | §4.1, §4.3 | Genuine-carrier counterexamples `theorem2_transposed_arg_counterexample` (`main.tex:633` vs `main.tex:682`) and `cumulativeRDM_unsigned_sorted_counterexample` (`main.tex:587` vs `main.tex:649`). |
| `LocalObservables.lean` | §4.2, §4.4, §5.4.2 | Box observable `O_b(w)` (`main.tex:618, 622`), `effectiveRootDensity` (`main.tex:973`), two-box product `⟨O_{b₁}(w₁) O_{b₂}(w₂)⟩` (`main.tex:699`), density two-point function (`main.tex:607, 611, 978, 988`) with `(n/L)^2` normalization & counterexample, and inter-box boundary Green's function (`main.tex:706–722`) with `n/L` normalization & counterexample. |
| `HydrodynamicGreen.lean` | §1, §5.1–§5.3 (Lemma 3 diag.) | Hydrodynamic scaling predicates `IsHydrodynamicLimit` / `IsSmoothHydrodynamicLimit`, GHD transport PDEs (`main.tex:188, 772, 780`), `tildeDelta`/`discreteDeriv` algebra, diagonal **Lemma 3** `O(κ √t)` bound, and integer-resonance counterexample `exists_smoothHydrodynamicLimit_resonance_counterexample`. |
| `HydrodynamicGreenOffDiag.lean` | §5.3 (Lemma 3 off-diag.) | Off-diagonal (`α ≠ β`) non-resonant **Lemma 3** error bounds (`norm_freeGreen_sub_hydroGreen_of_freq_ne_le`, `exists_hydroGreen_offdiag_bound`, `norm_freeGreen_sub_hydroGreen_le`) and joint non-degenerate witness. |
| `HydrodynamicRelaxation.lean` | §5.4.1 | Free-evolution particle content `obsBoxExpectation` (`main.tex:892`, bridged via `boxObsExpectationState_zero_potential_eq_obsBoxExpectation`), `hydroParticleContent` (`main.tex:896`), exact modulo-`n` limit `periodicTriangle`, single-passage window (`main.tex:938`), wraparound witness `hydroParticleContent_wraparound_witness`, and `hydroParticle_transposed_arg_counterexample`. |
| `OffDiagRelaxation.lean` | §5.4.2 | Off-diagonal amplitude `hydroOffDiagContent` (`main.tex:1007`), exact `O(1)` tail sum `offDiagTailSum`, repaired hydrodynamic limit `tendsto_hydroOffDiagContent_sub_limit`, and `hydroOffDiag_transposed_arg_counterexample`. |
| `OffDiagInterference.lean` | §5.4.2 | Smooth-hydrodynamic counterexample `exists_smoothHydrodynamicLimit_offDiag_counterexample` refuting `S = o(1)` (`main.tex:1039, 1044`) and destructive-interference zero-integral theorems `integral_hydroOffDiagSinglePassage_eq_zero` and `integral_hydroOffDiagLimit_period_eq_zero` (`main.tex:1048`). |
| `Algorithm.lean` | §6.1 | Truncated basis `K_⊗^{(P)}`, `K^{(P)}`, QR orthogonalization `truncPhiQR`, unitarity of `truncStepMatrix`/`truncPsiIter`, diagonal-phase gauge invariance (`main.tex:1184`), exact parity invariance without QR, and parity-breaking witness `truncStepMatrix_qr_breaks_parity` (`main.tex:1185`). |
| `QuenchProtocols.lean` | §6.2–§6.4 | Harmonic trap, Bragg pulse, adiabatic preparation potential, Newton-cradle and double-well initial states, failure of fixed-`L` `1/n` scaling (`not_isHydrodynamicLimit_fixedL_linearInv`), and valid smooth-hydrodynamic scaling witnesses. |

## Supporting `PaperLib/` Leaf Modules

- `PaperLib/Analysis/Fourier/TwistedLattice.lean`: exact linear and quadratic twisted-lattice
  Fourier sums $\sum_{m \in \mathbb{Z}} e^{ix(m+\theta)}/(m+\theta)^k$ ($k \in \{1, 2\}$) and
  untwisted sawtooth/quadratic limits.
- `PaperLib/LinearAlgebra/Determinant/Andreief.lean`: finite and absolutely summable $\ell^2$
  Andréief determinant identities over linearly ordered index types.
