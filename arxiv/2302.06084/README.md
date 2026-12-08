# Concise and Efficient Quantum Algorithms for Distribution Closeness Testing (`arXiv:2302.06084`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Unconditional Lean 4 (`v4.36.0`) formalization of Lvzhou Li and Jingquan Luo, *Concise and Efficient Quantum Algorithms for Distribution Closeness Testing* (`arXiv:2302.06084`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Concise and Efficient Quantum Algorithms for Distribution Closeness Testing*
- **Author(s)**: Lvzhou Li, Jingquan Luo
- **Copyright**: Copyright © 2023 Lvzhou Li and Jingquan Luo (`\Copyright{Lvzhou Li and Jingquan Luo}`)
- **Source**: https://arxiv.org/abs/2302.06084 (`arXiv:2302.06084v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Upstream Reuse

All declarations live in `namespace Papers.arxiv_2302_06084`, built directly on canonical upstream types from `Mathlib`, `Cslib`, and `CslibFrontier`:

- Classical distributions on `[n]` are represented by Mathlib's `PMF (Fin n)`, with $l^1$-distance linked directly to `Cslib.Probability.PMF.dist` (`Cslib.Probability.StatisticalDistance`).
- Finite-dimensional quantum states, computational-basis measurements, unitary actions, the quantum Fourier transform, register embeddings, and Pauli/Hadamard gates reuse `Cslib.Quantum.ket`, `Cslib.Quantum.measure`, `Cslib.Quantum.measureProb`, `Cslib.Quantum.unitaryEquiv`, `Cslib.Quantum.qft`, `Cslib.Quantum.onFirst`, `Cslib.Quantum.onSecond`, `Cslib.Quantum.pauliX`, and `Cslib.Quantum.Gate.hadamardMatrix` from `CslibFrontier`.
- Orthogonal projectors use Mathlib's `IsStarProjection` and `Matrix.toEuclideanCLM`.
- Oracle query complexity is tracked structurally via inductive oracle programs (`AEProgram` and `PairOracleCircuit`), so query bounds count literal oracle gate invocations in an oracle-independent quantum circuit rather than auxiliary numeric fields.

### Modules

- [`Papers/arxiv_2302_06084/Defs.lean`](Papers/arxiv_2302_06084/Defs.lean): $l^\alpha$-distance (`lpDist`), Cauchy-Schwarz (`lpDist_one_le_sqrt_mul_lpDist_two`), classical i.i.d. sampling (`iidSamplePMF`), purified quantum query-access oracles (`PurifiedQueryOracle` and constructive Householder existence `PurifiedQueryOracle.exists_of_pmf`), structural oracle circuits (`PairOracleCircuit`), and closeness-testing predicates (`QuantumPairTester.DecidesLpCloseness`, `QuantumPairTester.DecidesRobustLpCloseness`).
- [`Papers/arxiv_2302_06084/DirichletBounds.lean`](Papers/arxiv_2302_06084/DirichletBounds.lean): elementary Dirichlet-kernel (`dirichletKernel`, `eight_div_pi_sq_le_dirichletKernel_pair`) and trigonometric (`sin_sq_error_bound`) bounds for phase estimation.
- [`Papers/arxiv_2302_06084/AmplitudeEstimation.lean`](Papers/arxiv_2302_06084/AmplitudeEstimation.lean): unconditional proof of Brassard–Høyer–Mosca–Tapp quantum amplitude estimation (`aeProgram`, `amplitudeEstimation_correct`, `amplitudeEstimation_theorem`) via QFT phase estimation on the Grover iterate.
- [`Papers/arxiv_2302_06084/Algorithm.lean`](Papers/arxiv_2302_06084/Algorithm.lean): copying unitary `copyUnitary`, `\tilde{U}_p` (`tildeUnitary`), Lemma 1 (`lemma_one`), Algorithm 1's state-preparation unitary (`alg1Unitary`), state decomposition (`alg1_state_decomp`), projection norm `‖p - q‖₂² / 4` (`alg1_proj_norm_sq`), compiled circuit (`compileAE`), and `algorithm1`.
- [`Papers/arxiv_2302_06084/MainResults.lean`](Papers/arxiv_2302_06084/MainResults.lean): Theorem 1 (`theorem_one_of_steps`, `theorem_one`), Corollary 1 (`corollary_one`), Corollary 2 (`corollary_two`), and concrete intended-domain non-vacuity witness (`main_results_nonvacuous`).
- [`Papers/arxiv_2302_06084/`](Papers/arxiv_2302_06084/): public root module exporting all five submodules.

## Main Results Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_06084.*`) | Summary |
| :--- | :--- | :--- |
| Definition 1 (Sampling, `main.tex:111-113`) | `iidSamplePMF`, `iidSamplePMF_one_apply` | Classical i.i.d. sampling distribution from `p : PMF (Fin n)` |
| Definition 2 (, `main.tex:117-123`) | `PurifiedQueryOracle`, `PurifiedQueryOracle.exists_of_pmf` | Unitary oracle `U_p` with orthonormal ancillas `⟨φ_i \mid φ_j⟩ = δ_{ij}` |
| Definition 3 ($l^\alpha$-closeness testing, `main.tex:129-131`) | `lpDist`, `QuantumPairTester.DecidesLpCloseness`, `DecidesRobustLpCloseness` | Exact and robust $l^\alpha$-closeness testing decision predicates |
| Theorem (Amplitude estimation, , `main.tex:196-204`) | `aeProgram`, `amplitudeEstimation_correct`, `amplitudeEstimation_theorem` | Unconditional BHMT amplitude estimation (`8 / π²` probability, `≤ t` calls) |
| Algorithm 1 (, `main.tex:212-230`) | `algorithm1`, `algorithm1WithSteps`, `algorithm1WithSteps_queryCount` | Compiled quantum tester with exact structural query count `8 * t - 4` |
| Lemma 1 (, `main.tex:239-256`) | `lemma_one_entry`, `lemma_one` | `\tilde{U}_p \lvert 0, 0, 0⟩ = ∑_i p_i \lvert 0, 0, i⟩ + \lvert 0^⊥⟩` |
| Theorem 1 (, `main.tex:138-140`, `259-281`) | `theorem_one_of_steps`, `theorem_one` | Robust $l^2$-closeness testing (`≥ 2 / 3`, `≤ 260 / (ν * ε)` calls) |
| Corollary 1 (, `main.tex:142-148`) | `corollary_one` | $l^2$-closeness testing (`ν = 1`, `≥ 2 / 3`, `≤ 260 / ε` calls) |
| Corollary 2 (, `main.tex:150-157`) | `corollary_two` | $l^1$-closeness testing (`≥ 2 / 3`, `≤ 260 √n / ε` calls) |

## Implementation Notes

- **Precision parameter `t` in Algorithm 1 vs. the proof of Theorem 1 (`arXiv:2302.06084`, `main.tex:226` vs. `main.tex:271`)**: Algorithm 1 specifies $t := \frac{10\pi}{\nu\epsilon}$ (`main.tex:226`), whereas the proof of Theorem 1 writes $t := \frac{20\pi}{\nu\epsilon}$ (`main.tex:271`) and leaves integer rounding implicit. In Lean, `alg1Steps ν ε := max 1 ⌈10 * Real.pi / (ν * ε)⌉₊` rounds $t$ up to a positive integer, and `theorem_one_of_steps` proves correctness for every positive integer $t \ge \frac{10\pi}{\nu\epsilon}$ by exploiting monotonicity of $\Delta \mapsto \Delta - \frac{2\pi\sqrt{\Delta}}{t} - \frac{\pi^2}{t^2}$ on $[\epsilon^2 / 4, \infty)$. Thus Algorithm 1 is verified as stated (with $10\pi / (\nu\epsilon)$), and the proof's choice $20\pi / (\nu\epsilon)$ also follows immediately as a special case.
- **Indexing convention**: The paper indexes distributions by $[n] = \{1, \dots, n\}$ and takes $|0\rangle_B$ as the initial basis state of $B = \mathbb{C}^n$. The formalization uses 0-indexed `Fin n` with `[NeZero n]` (automatically inhabited whenever a `PMF (Fin n)` exists), taking `0 : Fin n` as the initial basis state and realizing `U_copy` via modular addition `|i, j⟩ ↦ |i, j + i⟩`, which satisfies `U_copy |i, 0⟩ = |i, i⟩` for all `i : Fin n`.
- **Unconditional amplitude estimation**: Rather than assuming Brassard–Høyer–Mosca–Tapp (2002) amplitude estimation (, `main.tex:196-204`) as an external axiom, `AmplitudeEstimation.lean` constructs the full QFT phase-estimation circuit on the Grover iterate and proves its accuracy bound and $8 / \pi^2$ success probability unconditionally under standard Lean axioms.
