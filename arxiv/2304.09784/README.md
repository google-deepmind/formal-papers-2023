# Zero-Knowledge MIPs using Homomorphic Commitment Schemes (`arXiv:2304.09784`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Claude Crépeau and John Stuart, *Zero-Knowledge MIPs using Homomorphic Commitment Schemes* (`arXiv:2304.09784`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Zero-Knowledge MIPs using Homomorphic Commitment Schemes*
- **Author(s)**: Claude Crépeau, John Stuart
- **Copyright**: Copyright © 2023 Claude Crépeau, John Stuart (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09784 (`arXiv:2304.09784v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions and mathematical propositions in Sections 2–5 of `main.tex`:

- **Section 2 (Relativistic Bit Commitment)**: algebraic hiding, binding, and linear homomorphism of the two-prover commitment $w = a b + c$ over a field.
- **Section 3 (Tools)**: uniform two-prover games (`defin:game`), coupled games $G_{\mathrm{coup}}$ (`defin:gamecoup`), $S$-projectivity (`defin:proj`), quantum no-signalling, an unconditional proof of Proposition 1 (`prop:bound1`, cited from Chailloux–Leverrier 2017) via Naimark dilation, sequential projective measurements, Cauchy–Schwarz, and Jensen's inequality (first establishing the sharp $1/S$ bound and deducing the paper's $1/(64 S)$ bound), and Proposition 2 (`prop:bound`) for classical rewinding when $|I_B| = 2$.
- **Section 4 (ZKP for Subset Sum)**: the two-prover Subset Sum protocol over $\mathbb{F}_Q$, bridged to `Cslib.Complexity.SubsetSum`, with perfect completeness (Proposition 3, `prop:SSPComp`), single-round quantum soundness $\omega^*(G^{SS}) \le \frac{1}{2} + (64 \cdot 2^n / Q)^{1/3}$ and exponential specialization $\frac{1}{2} + 2^{-K}$ (Proposition 4), and perfect zero knowledge against arbitrary adaptive finite-dimensional malicious quantum verifiers in both query orders — P1 before P2 and P2 before P1 (Proposition 5).
- **Section 5 (ZKP for 3-SAT)**: cyclic 3-CNF permutations $CP$ (Definition 4), the two-prover 3-SAT protocol over any finite field $\mathbb{F}_Q$ (including characteristic $2$), bridged to `Cslib.Complexity.ThreeSAT`, with perfect completeness (Proposition 6), single-round quantum soundness $\omega^*(G^{3SAT}) \le \frac{1}{2} + (64 \cdot 3^m / Q)^{1/3}$ and exponential specialization $\frac{1}{2} + 2^{-k}$ (Proposition 7), and perfect zero knowledge against arbitrary adaptive malicious quantum verifiers in both query orders (Proposition 8).
- **Intended-domain witnesses**: concrete non-degenerate instantiations reproducing the paper's running Subset Sum example $\{1, 4, 5, 7, 8\}, k = 14$ and running 5-variable 4-clause 3-CNF example $\phi'$ (including $\Pi(e') = (2, 1, 2, 1)$), concrete unsatisfiable instances establishing $\omega^*(G) \le 3/4 < 1$, and an adaptive qubit malicious quantum verifier acting on $|+\rangle\langle +|$.

The empirical Python/NumPy multiplication timing comparisons and physical experimental-setup commentary in Section 4.4 (`main.tex:513-563`) are empirical discussion rather than mathematical theorems and are outside the formal scope.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_09784/` | Public package entry point re-exporting all submodules |
| `Papers/arxiv_2304_09784/Commitment.lean` | Section 2 relativistic commitment scheme (`relCommit`, hiding, binding, homomorphism) |
| `Papers/arxiv_2304_09784/CoupledGame.lean` | Section 3 game tools, quantum no-signalling, Proposition 1 (`prop_bound1`), Proposition 2 (`prop_bound`) |
| `Papers/arxiv_2304_09784/QuantumZK.lean` | Finite-dimensional CPTP quantum instruments, adaptive malicious quantum verifiers, and exact density-matrix zero-knowledge bijection principle |
| `Papers/arxiv_2304_09784/SubsetSum.lean` | Section 4 Subset Sum ZKP, bridge to `Cslib.Complexity.SubsetSum`, Propositions 3–5 |
| `Papers/arxiv_2304_09784/ThreeSAT.lean` | Section 5 cyclic CNF permutations, 3-SAT ZKP, bridge to `Cslib.Complexity.ThreeSAT`, Propositions 6–8 |
| `Papers/arxiv_2304_09784/Witnesses.lean` | Concrete running examples and joint non-vacuity witnesses on intended-domain instances |

## Correspondence with Source Paper (`main.tex`)

| Paper item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2304_09784` |
| :--- | :--- |
| Section 2.1–2.4 (Commitment scheme, hiding, binding, homomorphism; `L111-166`) | `relCommit`, `relCommit_hiding`, `relCommit_binding`, `relCommit_add`, `relCommit_sub`, `relCommit_linear_comb` |
| Definition 1 (`defin:game`, `L171-178`) | `uniformGame` (on `Cslib.PCP.TwoProverGame`) |
| Definition 2 (`defin:gamecoup`, `L181-188`) | `DistinctPair`, `coupledGame` |
| Proposition 1 (`prop:bound1`, `L192-194`) | `coupledGame_quantumValue_ge_sharp`, `prop_bound1`, `quantumValue_le_of_coupled_le` |
| Definition 3 (`defin:proj`, `L198-203`) | `IsProjectiveGame` |
| Proposition 2 (`prop:bound`, `L206-243`) | `prop_bound`, `prop_bound_bool` |
| Subset Sum protocol (Tables 1–2, `L273-331`) | `IsSubsetSumSolution`, `HasSubsetSumSolution`, `hasSubsetSumSolution_iff_mem_cslib`, `SSPBobOutput`, `sspP1`, `sspP2`, `sspVerify`, `sspGame` |
| Proposition 3 (`prop:SSPComp`, `L335-352`) | `ssp_honest_accepts`, `ssp_perfect_completeness`, `ssp_perfect_completeness_quantum` |
| Proposition 4 (Subset Sum soundness, `L355-413`) | `sspGame_isProjective`, `sspCoupled_extract_challenge`, `sspCoupled_quantumValue_le`, `ssp_quantum_soundness`, `ssp_quantum_soundness_exp` |
| Proposition 5 (Subset Sum perfect ZK, `L415-511`) | `sspHonestViewCase1`, `sspSimViewCase1`, `ssp_perfect_zk_case1`, `sspHonestViewCase2`, `sspSimViewCase2`, `ssp_perfect_zk_case2` |
| Definition 4 (Cyclic CNF permutation, `L580-582`) | `ThreeCNF`, `CyclicCNFPerm`, `card_cyclicCNFPerm`, `applyCyclicPerm`, `applyCyclicPermWitness`, `isThreeCNFSatisfiable_applyCyclicPerm_iff` |
| 3-SAT protocol (Tables 3–4, `L616-680`) | `IsSatisfyingAssignment`, `IsThreeCNFSatisfiable`, `IsClauseWitness`, `isThreeCNFSatisfiable_iff_mem_ThreeSAT`, `ThreeSATBobOutput`, `threeSATP1`, `threeSATP2`, `threeSATVerify`, `threeSATGame` |
| Proposition 6 (3-SAT completeness, `L687-711`) | `threeSAT_honest_accepts`, `threeSAT_perfect_completeness`, `threeSAT_perfect_completeness_quantum` |
| Proposition 7 (3-SAT soundness, `L713-765`) | `threeSATGame_isProjective`, `exists_conflicting_clauses_of_unsat`, `threeSATCoupled_extract_challenge`, `threeSATCoupled_quantumValue_le`, `threeSAT_quantum_soundness`, `threeSAT_quantum_soundness_exp` |
| Proposition 8 (3-SAT perfect ZK, `L767-886`) | `threeSATHonestViewCase1`, `threeSATSimViewCase1`, `threeSAT_perfect_zk_case1`, `threeSATHonestViewCase2`, `threeSATSimViewCase2`, `threeSAT_perfect_zk_case2` |

## Upstream Carriers Reused

- **Two-prover games & entangled strategies (`CslibFrontier`)**: `Cslib.PCP.TwoProverGame`, `Cslib.PCP.TwoProverGame.value`, `Cslib.PCP.QuantumStrategy`, `Cslib.PCP.TwoProverGame.quantumWinProb`, `Cslib.PCP.TwoProverGame.quantumValue`, `Cslib.PCP.QuantumStrategy.dilate`, `Cslib.PCP.TwoProverGame.quantumWinProb_dilate`.
- **Quantum states & measurements (`CslibFrontier`)**: `Cslib.Quantum.POVM`, `Cslib.Quantum.Measurement.IsProjective`, `Cslib.Quantum.IsDensityMatrix`, `Cslib.Quantum.pureState`, `Cslib.Quantum.isDensityMatrix_pureState`.
- **Uniform distributions (`Cslib`)**: `Cslib.Probability.PMF.uniformOfFintype`.
- **NP-complete problems (`CslibFrontier`)**: `Cslib.Complexity.SubsetSumInstance`, `Cslib.Complexity.SubsetSum`, `Cslib.Logic.PL.Literal`, `Cslib.Logic.PL.CNF`, `Cslib.Complexity.ThreeSAT`.

## Modeling Notes

- **Unconditional proof of Proposition 1**: Rather than assuming Chailloux–Leverrier (2017) as an external postulate, `CoupledGame.lean` proves the sharper bound $\omega^*(G_{\mathrm{coup}}) \ge \frac{1}{S}(\omega^*(G) - \frac{1}{|I_B|})^3$ (with standard domain hypotheses $S > 0$, $|I_A| \ge 1$, $|I_B| \ge 2$) directly on `Cslib.PCP.TwoProverGame.quantumValue` using Naimark dilation to projective strategies, sequential projective measurements, Hilbert-space Cauchy–Schwarz, and convexity of $t \mapsto \max(t - 1/|I_B|, 0)^3$, from which Proposition 1 follows immediately.
- **Malicious quantum verifiers**: Verifier circuit families $(V_1^*, V_2^*)$ are formalized as arbitrary finite-dimensional Kraus quantum instruments (`QuantumInstrument`, `MaliciousQuantumVerifier`) acting on private quantum registers of arbitrary finite dimension and allowing `V₂*` to depend arbitrarily on both the query and first prover's response (strictly generalizing fixed-probability $p_{a, \mathrm{chall}}$ notation in `main.tex:448, 803`). Both query orderings (Case 1 and Case 2) are proved with exact density-matrix equality.
- **Field generality**: For 3-SAT, the protocol and all three security propositions are stated over an arbitrary finite field `F` (`[Field F] [Fintype F]`), covering every prime power $Q = |F|$ including characteristic $2$. For Subset Sum, prime modulus `Q` (`Fact (Nat.Prime Q)`) with $\sum_i s_i < Q$ and $k < Q$ guarantees faithful embedding of subset sums and target $k$ into $\mathbb{F}_Q = \mathrm{ZMod}\ Q$.
