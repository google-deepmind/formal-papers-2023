# Formalization of `arXiv:2312.16991v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Extracting Error Thresholds through the Framework of Approximate Quantum Error Correction Condition* (`arXiv:2312.16991v2`, *Phys. Rev. Research* 6, 043258 (2024), staged source `main_PRXQ.tex`) in `namespace Papers.arxiv_2312_16991`, built on `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Extracting Error Thresholds through the Framework of Approximate Quantum Error Correction Condition*
- **Author(s)**: Yuanchen Zhao, Dong E. Liu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.16991 (`arXiv:2312.16991v2`); DOI: https://doi.org/10.1103/PhysRevResearch.6.043258; Phys. Rev. Research 6, 043258 (2024)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source manuscript (`main_PRXQ.tex`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized coverage (`arXiv:2312.16991v2`, `main_PRXQ.tex`)**:
  - General AQEC relative entropy framework: CPTP channels and Schumacher entanglement fidelity, generalized Knill–Laflamme matrices `Λ` and `Λ + B`, coherent information identity (`Lemma 1`, Main Text Eq. (10) and Appendix A), range `0 ≤ S(Λ + B ‖ Λ) ≤ 2 log K` (Eq. (4)), Barnum–Knill / Petz transpose recovery lower bound (Eq. (13)), quantum Fano upper bound (Eq. (14)), exact Knill–Laflamme equivalence, `Theorem 1` parts (1)–(3), `Ω(1 / log K)` scaling, and concrete bit-flip QEC family witnesses.
  - Prime-dimension qudit stabilizer codes under stochastic Weyl noise: phase-space Weyl operators and stabilizer subspaces for all primes `d ≥ 2`, integer replica traces `Tr(Λ^R)` and `Tr((Λ + B)^R)` (Eq. (37)), Carlson analytic continuation on `{z : ℂ | 1 ≤ z.re}` and `R → 1` differentiation (Appendix B), MLD conditional entropy bridge `H(L | S)` and homological-difference identity (`Lemma 2`, Eq. (35) and Appendix B), symplectic Fourier couplings (Appendix B), finite-size MLD success-probability bounds (Eq. (42)), `Theorem 2`, `Ω(1 / k)` scaling, and a concrete 3-qubit bit-flip stabilizer witness.
  - Imperfectly POVM-prepared 2D toric code under single-qubit bit-flip noise: periodic `L × L` torus geometry (`2 ≤ L`), ancilla measurement POVM and 2D `ℤ₂` gauge partition sum, exact gKL matrix elements and non-vanishing distance-independent local error, exact replica spin-model Hamiltonian and Rényi AQEC relative entropy (`2 ≤ R`), zero-temperature `β → +∞` RBIM limit, paramagnetic `β = 0` closed form and `2 log 2` thermodynamic limit, `h = 0` 1D Ising Hamiltonian, truncated `n → ∞` GKS monotonicity, and first-order low-noise `e^{-2h - 4β}` asymptotics with `L → ∞` divergence (Section V–VI and Appendix C).
- **Boundary of informal heuristics**: Non-rigorous qualitative remarks in the manuscript — the unproved simultaneous non-commuting limit `R → 1` with `n → ∞` discussed in Section VI, external numerical RBIM threshold estimates `p_th ≈ 0.11`, and speculative remarks on general non-stabilizer LDPC/ETH codes — are heuristic physics commentary rather than formal mathematical claims; every theorem, lemma, derivation, and asymptotic limit proved at fixed `R ≥ 2` or via Carlson continuation is formalized in full.
- **Statement notes**: Four mathematical discrepancies in `main_PRXQ.tex` (Appendix C paramagnetic `Z(0, h)`, Appendix C paramagnetic `S^(R)`, Appendix C GKS monotonicity sign, and Section VI vs. Appendix C low-noise expansion) plus one `arXiv:2312.16991v1`-only note (SI Eq. (S18), already corrected in `main_PRXQ.tex` Eq. (14)) are repaired in the formalization and accompanied by explicit Lean 4 counterexamples documented under `## Formalization Notes` below.

## Module Map

| Module | Main Contents | Source Coverage (`main_PRXQ.tex`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2312_16991/` | Umbrella module re-exporting all 18 leaves | `arXiv:2312.16991v2` |
| `Channel.lean` | `QuantumChannel`, Stinespring dilation, `bellState`, `entanglementFidelity` | Main Text Sec. III, Appendix A |
| `Defs.lean` | `QECSystem`, `aqecLambdaScalar`, `aqecErrorOp`, `aqecLambdaMatrix`, `aqecTotalMatrix`, `aqecRelativeEntropy`, `binaryQuantumFano` | Main Text Secs. I–II (Eqs. (1)–(5)), Appendix A |
| `RecoveryBounds.lean` | `Lemma 1` (`S = -I_c + log K`), CPTP monotonicity, `petzRecoveryChannel` lower bound | Main Text Sec. III (Eqs. (9)–(13)), Appendix A |
| `AsymptoticRecovery.lean` | Quantum Fano upper bound (`≤ 2 f`), exact QEC equivalence, `Theorem 1` (1)–(3), `Ω(1 / log K)` scaling, family witnesses, `counterexample_si_eq_S18` | Main Text Eq. (14), Thm. 1, Appendix A (plus `v1` SI Eq. (S18) note) |
| `StabilizerWeyl.lean` | `PhaseSpace`, `symplecticForm`, `weylOp`, `stabilizerProj`, `StabilizerQECSystem` | Main Text Sec. IV.A (Eqs. (15)–(22)), Appendix B |
| `StabilizerReplica.lean` | `aqecLambdaMatrix_vonNeumannEntropy`, `partitionZ`, `syndromeProbZ`, integer replica traces | Main Text Eq. (37), Appendix B |
| `StabilizerReplicaCarlson.lean` | `spectralTracePow`, Carlson continuation on `Re z ≥ 1`, `R = 1` derivative | Main Text Eq. (36), Appendix B |
| `StabilizerThreshold.lean` | MLD distributions, `H(L ∣ S)` bridge, `Lemma 2`, Fourier couplings, Eq. (42), `Theorem 2`, `Ω(1 / k)`, 3-qubit witness | Main Text Lemma 2 (Eq. (35)), Eq. (42), Thm. 2, Appendix B |
| `ToricLattice.lean` | `ToricSite`, `ToricEdge`, `ToricConfig`, `coboundary`, `logicalZLoop1`, `logicalZLoop2`, `logicalClass`, `commSign` | Main Text Secs. V–VI, Appendix C |
| `ToricPOVM.lean` | `pauliXString`, `pauliZString`, `ancillaMeasKraus`, `toricPOVMKraus`, `toricDefectZ`, `toricGaugeZ` | Main Text Secs. V–VI, Appendix C |
| `ToricPreparation.lean` | `toricLogicalVec`, `toricEncodeIso`, `toricImperfectQEC`, exact gKL matrices, distance-independent single-edge violation | Main Text Secs. V–VI, Appendix C |
| `ToricReplica.lean` | Spin-set bijection `toricSpinEquiv`, `toricReplicaH`, `toricReplicaZ`, `toricLogicalMatchFactor`, `toricReplicaExpect` | Main Text Sec. VI, Appendix C |
| `ToricReplicaTraces.lean` | Exact `Tr((Λ + B)^R)` and `Tr(Λ^R)`, `toricRenyiAqecRelEnt_eq_log_expect` | Main Text Sec. VI, Appendix C |
| `ToricReplicaLimits.lean` | `β → +∞` RBIM limit, `β = 0` closed form & `2 log 2` limit, `h = 0` 1D Ising form, `counterexample_si_eq_S89`, `counterexample_si_eq_S90` | Appendix C |
| `ToricGKSMonotonicity.lean` | Truncated `n → ∞` spin model via `MultiBodyGKS`, GKS I/II derivatives, repaired monotonicity wrt `J, h, β, 1 / β` | Main Text Sec. VI, Appendix C |
| `ToricTruncatedLimits.lean` | Truncated `β → +∞` RBIM limit, `counterexample_si_eq_S98_h`, `counterexample_si_eq_S98_beta` | Appendix C |
| `ToricLowNoiseWeights.lean` | Ground/1-flip configs, exact 1-flip excitation energy, `toricNormZ`, `u = e^{-2h} → 0⁺` derivative & `L → ∞` divergence | Appendix C |
| `ToricAsymptotics.lean` | Defect `0` or `≥ 4` dichotomy, `e^{-4β}` asymptotics, `8 L R / (R - 1)` `u → 0⁺` limit, `main_eq_15_vs_si_eq_S102_discrepancy` | Main Text Sec. VI, Appendix C |

## Formalization Notes

1. **Missing factor of `2` in `arXiv:2312.16991v1` SI Eq. (S18) (resolved in `main_PRXQ.tex` Eq. (14))**:
   - *Scope (`v1`-only)*: In the initial preprint (`arXiv:2312.16991v1`, `SI.pdf` Sec. SI Eq. (S18)), the printed display stated `0 ≤ S(Λ_n + B_n ‖ Λ_n) ≤ f(r(R_n ∘ N_n ∘ E_n))` without the factor of `2`. In the staged `arXiv:2312.16991v2` manuscript (`main_PRXQ.tex`, Eq. (14)), the factor of `2` is already present (`0 ≤ S(Λ_n + B_n ‖ Λ_n) ≤ 2 f(r(R_n ∘ N_n ∘ E_n))`).
   - Repaired statements: `Papers.arxiv_2312_16991.QECSystem.aqecRelativeEntropy_le_two_mul_binaryQuantumFano` and `Papers.arxiv_2312_16991.QECSystem.aqecRelativeEntropy_le_two_mul_binaryQuantumFano_logical` in `Papers/arxiv_2312_16991/AsymptoticRecovery.lean`.
   - Historical `v1` counterexample: `Papers.arxiv_2312_16991.counterexample_si_eq_S18` constructs a `K = 2` code in `Q = Fin 3` under replacement noise and orthogonal recovery giving `S(Λ + B ‖ Λ) = 2 log 2 = log 4` while `h_2(1) = log 3 < 2 log 2`.

2. **Missing replica exponent `R` in paramagnetic partition function (`main_PRXQ.tex`, Appendix C)**:
   - At `β = 0`, the sum ranges over `n R` independent Ising spins (`α ∈ {1, …, R}` and `n = 2 L^2` edges), yielding `(2 cosh h)^{n R}` rather than `2^n cosh^n h` as printed in `main_PRXQ.tex` Appendix C (corresponding to `v1` SI Eq. (S89)).
   - Repaired formula: `Papers.arxiv_2312_16991.toricReplicaZ_zero` (`2^(2 * L^2 * R) * cosh(h)^(2 * L^2 * R)`) in `Papers/arxiv_2312_16991/ToricReplicaLimits.lean`.
   - Counterexample: `Papers.arxiv_2312_16991.counterexample_si_eq_S89` evaluates `L = 2, R = 2, h = 0` (`n = 8`), showing `toricReplicaZ 2 2 0 0 = 2¹⁶ ≠ 2⁸`.

3. **Omitted `(1 - R)⁻¹ log(...)` prefactor in paramagnetic `S^(R)` (`main_PRXQ.tex`, Appendix C)**:
   - In `main_PRXQ.tex` Appendix C (corresponding to `v1` SI Eq. (S90)), the paramagnetic Rényi relative entropy display equates `S^(R)(Λ + B ‖ Λ)` directly to the expectation `⟨toricLogicalMatchFactor⟩` without `(1 - R)⁻¹ log(...)`, whereas the subsequent `2 log 2` thermodynamic limit holds for `(1 - R)⁻¹ log(...)`.
   - Repaired formula and limit: `Papers.arxiv_2312_16991.toricRenyiAqecRelEnt_zero` and `Papers.arxiv_2312_16991.tendsto_toricRenyiAqecRelEnt_zero_atTop` in `Papers/arxiv_2312_16991/ToricReplicaLimits.lean`.
   - Counterexample: `Papers.arxiv_2312_16991.counterexample_si_eq_S90` at `L = 2, R = 2, p = 1/2` (`h = 0`) proves `toricRenyiAqecRelEnt = 2 log 2` whereas the RHS without `(1 - R)⁻¹ log(...)` is `1 / 4`.

4. **Reversed monotonicity sign in Appendix C (`main_PRXQ.tex`, Appendix C)**:
   - In the `n → ∞` truncated ferromagnetic replica model (`main_PRXQ.tex` Appendix C, corresponding to `v1` SI Eq. (S98)), GKS II gives `d/dJ ⟨Π⟩ ≥ 0` and `d/dh ⟨Π⟩ ≥ 0`, and multiplying by `(1 - R)⁻¹ < 0` for `R ≥ 2` reverses the signs: `d/dβ S^(R) ≤ 0` and `d/dh S^(R) ≤ 0` (matching Section VI of `main_PRXQ.tex`, which notes `S^(R)` increases monotonically with `1 / β`).
   - Repaired statements: `hasDerivAt_toricTruncatedRenyiRelEnt_J`, `hasDerivAt_toricTruncatedRenyiRelEnt_h`, `hasDerivAt_toricTruncatedRenyiRelEnt_beta`, `antitoneOn_toricTruncatedRenyiRelEnt_h`, `antitoneOn_toricTruncatedRenyiRelEnt_beta`, and `monotoneOn_toricTruncatedRenyiRelEnt_invBeta` in `Papers/arxiv_2312_16991/ToricGKSMonotonicity.lean`.
   - Counterexamples: `Papers.arxiv_2312_16991.counterexample_si_eq_S98_h` (`L = 2, R = 2, β = 0`) and `Papers.arxiv_2312_16991.counterexample_si_eq_S98_beta` (`L = 2, R = 2, p = (1 + exp 20)⁻¹`) in `Papers/arxiv_2312_16991/ToricTruncatedLimits.lean`.

5. **Missing factor of `8` in Section VI low-noise expansion relative to Appendix C (`main_PRXQ.tex`, Section VI vs. Appendix C)**:
   - Section VI of `main_PRXQ.tex` writes `S^(R)(Λ + B ‖ Λ) ~ (√(n / 2) / (1 - 1 / R)) exp(-2h - 4β)` (which equals `(L R / (R - 1)) exp(-2h - 4β)` for `n = 2 L²`), missing a factor of `8` compared to Appendix C's exact first-order coefficient `8 L R / (R - 1)` (corresponding to `v1` Main Text Eq. (15) vs. SI Eq. (S102)).
   - Verified asymptotics and witness: `tendsto_exp_mul_renyi_sub_rbim_atTop`, `tendsto_toricFirstOrderBetaCoeff_div_u_nhdsWithin`, and `Papers.arxiv_2312_16991.main_eq_15_vs_si_eq_S102_discrepancy` in `Papers/arxiv_2312_16991/ToricAsymptotics.lean`.

## Reused Foundations

- **`PaperLib.InformationTheory.QuantumEntropy.{ArakiLiebBhattacharyya,DataProcessing,Gibbs,Multipartite,StrongSubadditivity}`**: Kronecker scalar-identity trace formulas, Araki–Lieb triangle inequality, Quantum Bhattacharyya lower bound, quantum data processing inequality, Klein's inequality, strong subadditivity, and von Neumann entropy identities.
- **`PaperLib.InformationTheory.UnitaryDesign.WeylHeisenberg`**: prime-order roots of unity and Heisenberg–Weyl phase infrastructure.
- **`PaperLib.InformationTheory.Entropy.Conditional`**: discrete Shannon conditional entropy and classical Fano inequality (`condEntropyRVReal_le_binEntropy_add_mul_log`).
- **`PaperLib.Analysis.Complex.Carlson`**: Carlson's uniqueness theorem on the half-plane `{z : ℂ | 1 ≤ z.re}` (`Complex.eqOn_of_polyGrowth_halfPlane_of_eq_shift`).
- **`PaperLib.Probability.StatisticalMechanics.{IsingModel,MultiBodyGKS}`**: Ising spin products and ferromagnetic multi-body GKS I/II covariance inequalities.
- **`TauCeti.Analysis.Matrix.{Entropy,Spectrum}`** and **`TauCeti.LinearAlgebra.Matrix.{PosSemidef,Trace.Partial,Trace.Pow}`**: matrix functional calculus, von Neumann / Umegaki relative entropy, partial traces, and cyclic trace formulas.
