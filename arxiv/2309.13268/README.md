# Formalization of *Derandomization of quantum algorithm for triangle finding* (`arXiv:2309.13268`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of Guanzhong Li and Lvzhou Li, *Derandomization of
quantum algorithm for triangle finding* (`arXiv:2309.13268`, DOI `10.1016/j.ic.2025.105295`),
proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s and zero megatheorem axioms. Every definition, lemma, and theorem in the compiled
paper — including all four concrete quantum-walk query subroutines, the explicit $O(n^{9/7})$ query
bound, Theorem 1 (`thm:main`), Corollary 1, and a verified odd-$t_1$ repair of Lemma 6
(`lem:layer_1_success`) — is formalized inside `namespace Papers.arxiv_2309_13268` on top of
Mathlib and `Cslib.Quantum` (`Cslib.Quantum.ValueState`, `Cslib.Quantum.runValue`,
`Cslib.Quantum.valueOracle`, `Cslib.Quantum.measure`, `Cslib.Quantum.ket`,
`Cslib.Quantum.phaseShift`).

## Source & Attribution

- **Title**: *Derandomization of quantum algorithm for triangle finding*
- **Author(s)**: Guanzhong Li, Lvzhou Li
- **Copyright**: Copyright © 2023 Guanzhong Li, Lvzhou Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13268 (`arXiv:2309.13268v1`); DOI: https://doi.org/10.1016/j.ic.2025.105295
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results & Source Mapping

All declarations live in `namespace Papers.arxiv_2309_13268` and are re-exported from
`Papers/arxiv_2309_13268/`.

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Eq. (1) XOR oracle & Def. 1 (`prob:triangle_sum`, L104–120) | `WeightedGraph`, `weightOracleStep`, `IsTargetTriangle`, `HasAtMostOneTargetTriangle`, `TriangleSumSolves` | `Defs.lean` |
| Theorem 1 (`thm:main`, L123–126) | `exists_deterministic_triangle_sum_algorithm`, `triangleSumLarge_solves` | `MainAlgorithm.lean` |
| Corollary 1 (L128–135) | `exists_deterministic_triangle_finding_algorithm`, `isTargetTriangle_adjWeightedGraph_iff` | `MainAlgorithm.lean`, `Defs.lean` |
| Condition 1 (`cond:five`, L248–250) & 5D subspace $\mathcal{H}_0$ | `Condition1`, `vw5Subspace`, `vertexWalkEmbed`, `vertexWalkStep_embed`, `witnessCondition1_nonvacuous` | `VertexWalkSubspace.lean`, `MainAlgorithm.lean` |
| Lemma 1 (`lem:eedp`, L319–326) & exact vertex-walk search | `vertexWalk_eedp_5d`, `vertexWalk_eedp`, `vertexWalk_exact_search`, `layer2_exact_search` | `VertexWalk.lean` |
| Lemma 2 (`lem:long`, L365–374) | `exists_long_angle`, `long_exact_search`, `exists_long_exact_search` | `ExactSearch.lean` |
| Lemma 3 (`lem:beta_fixed`, L378–388) | `fixed_beta_exact_search` | `ExactSearch.lean` |
| Lemma 4 (`lem:layer_4_success`, L660–688) & Layer-4 subroutine | `layer4_success_amplitude`, `layer4FiberProgBox`, `eval_layer4FiberProgBox_marked`, `eval_layer4FiberProgBox_unmarked` | `Layer4.lean`, `Layer4Embed.lean`, `Layer4Prog.lean` |
| Layer-3 exact search & Layer-2 checking phase oracle (L486–502, L732) | `layer3FiberProgBox`, `eval_layer3FiberProgBox_marked`, `eval_layer3FiberProgBox_unmarked`, `layer2PhaseOracleFiberBox`, `eval_layer2PhaseOracleFiberBox_marked`, `eval_layer2PhaseOracleFiberBox_unmarked` | `Layer3Prog.lean` |
| Layer-2 exact search & Layer-1 sub-checker $\bar{C}_1$ (L730–746, L781) | `layer2_exact_search_fixed_angles`, `layer2FiberProg`, `eval_layer2FiberProg_marked`, `eval_layer2FiberProg_unmarked`, `layer1BarCheckFiber`, `eval_layer1BarCheckFiber_marked`, `eval_layer1BarCheckFiber_unmarked` | `Layer2Walk.lean`, `Layer2Prog.lean` |
| Lemma 5 (`lem:layer_1_update`, L752–778) | `layer1DataUpdate`, `layer1_data_update` | `Layer1Update.lean` |
| Lemma 6 (`lem:layer_1_success`, L837–869) — even-$t_1$ witness & odd-$t_1$ repair | `layer1_even_t1_concrete_witness`, `layer1_literal_even_t1_counterexample`, `layer1_success_amplitude_odd_t1`, `layer1Prog`, `eval_layer1Prog_marked`, `eval_layer1Prog_unmarked` | `Layer1Subspace.lean`, `Layer1.lean`, `Layer1Embed.lean`, `Layer1Ops.lean`, `Layer1Prog.lean` |
| Non-vacuity witnesses (unique triangle & triangle-free `n = 4`) | `witnessUniqueTriangleGraph_nonvacuous`, `witnessTriangleFreeGraph_nonvacuous`, `witnessCondition1_nonvacuous` | `MainAlgorithm.lean` |

## Module Structure

- `Papers/arxiv_2309_13268/`: Top-level re-export module for the package.
- `Defs.lean`: Graph and XOR value-query oracle definitions (`Cslib.Quantum.runValue`), Definition 1, triangle-finding reduction, and compositional `QProg` API.
- `QProgCombinators.lean`: Unitary lifting, exact Long boosting (`QProg.eval_longBoost_exact`), phase-to-bit-flip conversion (`QProg.phaseToBitFlip`), and support-based deterministic readout (`measureOut_eq_pure_of_support`).
- `ExactSearch.lean`: Lemma 2 (Long's exact amplitude amplification) and Lemma 3 (fixed-$\beta$ exact quantum search via $SU(2)$ rotation analysis).
- `SpectralWalk.lean`, `SecularWalk.lean`, `VertexWalkSubspace.lean`, `VertexWalk.lean`: Spectral Szegedy/Hahn reduction, secular equation bounds, 5D Condition-1 invariant subspace, Lemma 1 (`lem:eedp`), and exact vertex-walk search.
- `Layer4.lean`, `Layer4Embed.lean`, `Layer4Prog.lean`: 9D product Johnson walk on $J(r_1, m) \times J(r_2, m)$, Lemma 4, and concrete boxed Layer-4 query subroutine.
- `Layer3Prog.lean`: Concrete boxed Layer-3 Long search and exact Layer-2 phase oracle.
- `Layer2Walk.lean`, `Layer2Prog.lean`: Graph-independent Layer-2 angles, $2r_1$-query walk step, concrete Layer-2 search, and clean bit-flip sub-checker $\bar{C}_1$.
- `Layer1Subspace.lean`, `Layer1.lean`, `Layer1Update.lean`, `Layer1Embed.lean`, `Layer1Ops.lean`, `Layer1Prog.lean`: 10D Layer-1 edge-walk subspace, even-$t_1$ counterexample and odd-$t_1$ repair of Lemma 6, Lemma 5 (`2(r_1 + r_2)`-query data update), 10D isometric embedding, Layer-1 phase checker $C_1(\alpha)$, and exact Layer-1 search.
- `MainAlgorithm.lean`: Full 4-layer program `triangleSumLargeProg`, small-$n$ brute-force solver, explicit $O(n^{9/7})$ query bound (`q = ⌊n^{1/7}⌋`, `m = q^3`, `r₁ = q^4`, `r₂ = q^5`), Theorem 1, Corollary 1, and non-vacuity witnesses.

## Formalization Notes

1. **Parity condition on $t_1$ in Lemma 6 (`lem:layer_1_success`, `main.tex:837-869`, `arXiv:2309.13268`)**:
   In `main.tex:838`, the inner edge-walk step count of Layer 1 is stated as the nearest integer $t_1 = \lfloor \frac{\pi}{2}\sqrt{2r_1} \rceil$. On the 10-dimensional invariant subspace of the Johnson edge-walk $W = S(2AA^\dagger - I)$, the operator $W$ has an antisymmetric $(-1)$-eigenvalue whose action under $W^{t_1}$ is $(-1)^{t_1}$, which is $-1$ when $t_1$ is odd and $+1$ when $t_1$ is even. When $t_1$ is even, the reflected diffusion fails to invert the $(-1)$-eigenspace and the resulting target amplitude $p = \lvert \langle t \mid (W^{t_1} C_1)^{t_2} \mid \psi_0 \rangle \rvert$ stays bounded away from $1$ regardless of $t_2$. Specifically, `Papers.arxiv_2309_13268.layer1_even_t1_concrete_witness` establishes under standard Lean axioms that at $r = 81$, $n = 81^3$, the literal nearest integer is $t_1 = 20$ (even) and $p \le 1/2$, and `Papers.arxiv_2309_13268.layer1_literal_even_t1_counterexample` proves that no constant $C$ and threshold $N_0$ satisfy $1 - C(1/r + r/n) \le p$ uniformly for all $r \ge N_0$ and $n \ge N_0 r$ under the literal nearest-integer formula.
   **Repair**: Taking the nearest odd integer $t_1 = 2\lfloor \frac{\pi}{4}\sqrt{2r_1} \rfloor + 1$ (`l1T1Odd r₁`) keeps $t_1 = O(\sqrt{r_1})$ while ensuring $(-1)^{t_1} = -1$. Under this choice, `Papers.arxiv_2309_13268.layer1_success_amplitude_odd_t1` proves $1 - 20000(1/r + r/n) \le p$ for all $4 \le r$ and $r + 4 \le n$, which feeds directly into `layer1Prog` and establishes Theorem 1 (`exists_deterministic_triangle_sum_algorithm`) and Corollary 1 (`exists_deterministic_triangle_finding_algorithm`) with the paper's exact $O(n^{9/7})$ query complexity.

2. **Global phase in Lemma 1 (`lem:eedp`, `main.tex:319-326`, `arXiv:2309.13268`)**:
   On the 5-dimensional Condition-1 subspace $\mathcal{H}_0$, the $t$-th power of the parameterized vertex-walk step $U = U_B(\theta_2) U_A(\theta_1)$ equals $e^{i\beta}(I - (1 - e^{i\beta}) \lvert \psi_0 \rangle\langle \psi_0 \rvert)$ (`Papers.arxiv_2309_13268.vertexWalk_eedp`), matching the operator in `main.tex:323` up to the unobservable global phase factor $e^{i\beta}$ (equivalently $(e^{-i\gamma} U)^t = I - (1 - e^{i\beta})\lvert \psi_0 \rangle\langle \psi_0 \rvert$). This global phase leaves all measurement amplitudes unchanged and is carried explicitly through `vertexWalk_exact_search`, `layer2_exact_search`, and `layer2FiberProg`.

## Verification

Verified inside this worktree with zero `sorry`s, zero warnings, and zero non-standard axioms:

```bash
lake build
lake exe module-system Papers.arxiv_2309_13268
lake exe axioms --module Papers.arxiv_2309_13268
lake exe runLinter --no-build
```
