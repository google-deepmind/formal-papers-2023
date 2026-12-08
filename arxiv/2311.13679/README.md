# Parity vs. AC⁰ with Simple Quantum Preprocessing (`arXiv:2311.13679`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Joseph Slote, *Parity vs. AC0 with simple quantum preprocessing* (`arXiv:2311.13679v2`). All compiled theorems, lemmas, propositions, corollaries, examples, and cited background theorems used in the paper's proofs (including Håstad's switching lemma, Razborov's multi-switching lemma, Tal's `AC0` Fourier tail bound, Bogdanov–Ishai–Viola–Williamson's `k`-wise indistinguishability LP duality, and Bun–Kothari–Thaler's approximate degree bound for linear-wire-size `AC0`) are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *Parity vs. AC0 with simple quantum preprocessing*
- **Author(s)**: Joseph Slote
- **Copyright**: Copyright © 2023 Joseph Slote (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13679v2 (`arXiv:2311.13679v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2311_13679` under `Papers/arxiv_2311_13679/`:

- `Papers/arxiv_2311_13679/Defs.lean` — Layered 2-qubit `QNC0` circuits (`QuantumLayer`, `LayeredQCircuit`, `QNC0Circuit`), quantum observables, nonlocal and no-signaling channels, parity games, `k`-wise and blockwise approximate degree, `wireSize`, `MainConjecture` (Conjecture 1), `BlockwiseQuestion` (Question 1), and `LMNFourierDecayQuestion`.
- `Papers/arxiv_2311_13679/AncillaFree.lean` — Section 1 correlation symmetry (Lemma 6, `lem:correlation`), lightcone orthogonality (Lemma 7, `lem:lightcone`), ancilla-free correlation bound (Theorem 4, `thm:ancilla-free`), Trojan horse example (Example 1), and Section 1 non-vacuity witness.
- `Papers/arxiv_2311_13679/BernoulliSwitching.lean` — Bernoulli random restrictions and Håstad's switching lemma (`hastad_switching_lemma`).
- `Papers/arxiv_2311_13679/MultiSwitching.lean` — Razborov's Multi-Switching Lemma (`multiSwitching_bernoulli_le`).
- `Papers/arxiv_2311_13679/FourierTailAC0.lean` — Tal's tight `AC0` Fourier tail bound (`tal_fourier_tail_bound`), Corollary 5 (`ancilla_free_ac0_correlation_bound`), and Theorem 1 (`ancilla_free_ac0_intro`).
- `Papers/arxiv_2311_13679/Indistinguishability.lean` — Finite-dimensional subspace LP duality via Farkas' lemma, Theorem 9 / Bogdanov et al. (2016) Theorem 1.2 (`bogdanov_approx_degree_iff`), blockwise LP duality (`blockwise_bogdanov_approx_degree_iff`), approximate-degree error reduction, and blockwise degree comparisons (`main.tex:636-662`).
- `Papers/arxiv_2311_13679/NonlocalChannel.lean` — Exact forward/backward lightcones, conflict-graph degree bound (`≤ 2^d(2^d - 1)`) and counterexample to `≤ 2^d`, Heisenberg reduction from `QNC0` with disjoint lightcones to `VarNonlocalChannel`, and parity correlation averaging.
- `Papers/arxiv_2311_13679/NonlocalGames.lean` — Lemma 8 (`lemma3_to_var_nonlocal_game`, `lemma3_to_nonlocal_game`), referee conditioning, even/odd pushforward indistinguishability, Theorem 10 (`thm_approx_deg`), and Corollary 11 (`cor_deg_of_sublinear_approxDeg`).
- `Papers/arxiv_2311_13679/BlockwiseAmplification.lean` — Unbounded-fan-in circuit gadgets (`restrictUnboundedCircuit`, `wireSize_restrictUnboundedCircuit`, negation, parallel fan-out, threshold DNF), interleaved product indistinguishability, Chebyshev amplification, Proposition 1 (`main.tex:640`), and Section 2 non-vacuity witness.
- `Papers/arxiv_2311_13679/QuantumQueryComposition.lean` — Measurement Lipschitz continuity, unitary inversion (`runRev`), sequential chaining, Householder state preparation, coherent phase-kickback oracle composition (`composeOracle_spec`), and classical-register sequential composition (`pairCtrlAlg`).
- `Papers/arxiv_2311_13679/QuantumOrSearch.lean` — Amplified 1-sided quantum `OR` and `AND` search built on `Cslib.Quantum.orStage` and `Cslib.Quantum.twice`, literal remapping, query-budget padding, and subroutine uniformization.
- `Papers/arxiv_2311_13679/CircuitPeeling.lean` — Iterated integer square roots, logarithmic amplification bounds, depth-1 gate peeling (`peelCircuit`), single depth-1 gate query algorithms, and sequential multi-gate quantum evaluation (`evalListAlg`).
- `Papers/arxiv_2311_13679/LinearSizeAC0.lean` — Bun–Kothari–Thaler (2019) Theorem 5 (`bkt_linear_size_ac0_approxDegree`, `bkt_theorem5_sublinear`), Theorem 3 / Corollary 12 (`cor_qnc0lin`), and non-vacuity witness.
- `Papers/arxiv_2311_13679/DecisionTrees.lean` — Section 3 no-signaling conditioning (Proposition 2, Corollary 14), randomized decision tree decomposition (Theorem 13: `nsc_decision_tree_decomp`, `nonlocal_decision_tree_decomp`), degree bound (`totalDegree_expect_nsc_le`), and Section 3 non-vacuity witness.

## Summary of Main Formalized Results

| Source item (`main.tex`) | Lean declaration(s) | Status |
| :--- | :--- | :--- |
| Conjecture 1 (`conj:main`, L176) | `MainConjecture`, `MainConjectureWithAdvice` | Formalized statement |
| Theorem 1 (`thm:ancilla-free-intro`, L191) | `ancilla_free_ac0_intro` | Proved unconditionally |
| Theorem 2 (`thm:cordeg`, L215) & Corollary 11 (`cor:deg`, L586) | `cor_deg_of_sublinear_approxDeg` | Proved unconditionally |
| Theorem 3 (L224) & Corollary 12 (`cor:qnc0lin`, L609) | `cor_qnc0lin` | Proved unconditionally |
| Theorem 4 (`thm:ancilla-free`, L338) | `ancilla_free_abs_correlation_bound`, `ancilla_free_correlation_bound` | Proved unconditionally |
| Corollary 5 (`cor:afq-gac`, L347) | `ancilla_free_ac0_correlation_bound` | Proved unconditionally |
| Lemma 6 (`lem:correlation`, L356) | `symmetry_of_correlation`, `trace_vonNeumannObs_conj` | Proved unconditionally |
| Lemma 7 (`lem:lightcone`, L380) | `lightcone_lemma` | Proved unconditionally |
| Example 1 (Trojan horse, L413) | `fourierCoeff_trojanHorse`, `fourierTail_trojanHorse_le`, `trojanHorse_ancilla_free_corr_le`, `trojanHorse_comp_qnc0_eq_parity`, `trojanHorse_literal_formula_counterexample` | Repaired (see Notes) |
| Lemma 8 (`lem:to-nlgs`, L485) | `lemma3_to_var_nonlocal_game`, `lemma3_to_nonlocal_game`, `conflict_graph_degree_counterexample` | Repaired (see Notes) |
| Theorem 9 (`thm:theapproxdeg`, Bogdanov et al. 2016 Thm 1.2, L555) | `bogdanov_approx_degree_iff` | Proved unconditionally |
| Theorem 10 (`thm:approx-deg`, L567) | `thm_approx_deg`, `thm_approx_deg_eps_one_counterexample` | Repaired (see Notes) |
| Theorem* (unnumbered; Bun–Kothari–Thaler 2019 Thm 5, L595) | `bkt_linear_size_ac0_approxDegree`, `bkt_theorem5_sublinear` | Proved unconditionally |
| Question 1 (`q:blockwise`, L628) | `BlockwiseQuestion` | Formalized statement |
| Blockwise comparison chain (L636) | `blockwise_implication_chain`, `blockwise_literal_strict_lt_counterexample` | Repaired (see Notes) |
| Proposition 1 (L640) | `blockwiseQuestion_implies_mainConjectureWithAdvice`, `blockwiseQuestion_implies_mainConjecture` | Proved unconditionally |
| Blockwise permutation characterization (L660) | `mem_lowDegree_pred_iff_forall_perm_lowBlockDegree`, `blockwise_perm_char_literal_counterexample` | Repaired (see Notes) |
| Theorem* (unnumbered; Håstad switching lemma, L672) | `hastad_switching_lemma` | Proved unconditionally |
| Theorem 13 (`thm:tree-decomp`), Proposition 2, Corollary 14 (`cor:restrictions-are-fine`), Claims 1–3 (L746–930) | `cond_reduced_channel_eq`, `NoSignalingChannel.conditionAt`, `cor_restrictions_are_fine_none`, `cor_restrictions_are_fine_some`, `hybrid_expectation_unwrap`, `hybrid_tree_comp`, `vertex_decomp`, `nsc_decision_tree_decomp`, `nonlocal_decision_tree_decomp` | Proved unconditionally |
| Degree bound (`cor:tree-degree`, L934) | `totalDegree_expect_nsc_le` | Proved unconditionally |
| Section 4 Open Question (L952) | `LMNFourierDecayQuestion` | Formalized statement |

## Formalization Notes

During formalization of `arXiv:2311.13679v2`, five minor discrepancies in the compiled preprint text were identified, witnessed by compiling counterexamples under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and repaired sharply while preserving all downstream results:

1. **Example 1 (`main.tex:423-428`, Trojan horse Fourier spectrum)**: In the piecewise Fourier formula for `h : {±1}^{2m} → {±1}`, the subsets `[m]` and `[m+1, 2m]` are swapped relative to the definition of `h` at `main.tex:417-420`. The sharp spectrum is proved in `Papers.arxiv_2311_13679.fourierCoeff_trojanHorse`, with `Papers.arxiv_2311_13679.trojanHorse_literal_formula_counterexample` witnessing that at `m = 1` the literal formula disagrees on `S = {0}` and `S = {1}`. The tail bound `O(2^{-n/2})` and downstream conclusions hold unchanged.
2. **Lemma 8 (`lem:to-nlgs`, `main.tex:489, 495`, conflict-graph degree)**: Each input qubit of a depth-`d` circuit of 2-qubit gates has forward lightcone size at most `2^d`, and each output qubit has backward lightcone size at most `2^d`, giving maximum degree at most `2^d (2^d - 1)` in the overlapping-lightcone conflict graph rather than `2^d`. `Papers.arxiv_2311_13679.conflict_graph_degree_counterexample` exhibits a depth-`2` circuit on `6` qubits where an input qubit's lightcone intersects `5 > 2^2 = 4` other input lightcones. The sharp independent-set size `n' ≥ n / (2^d(2^d - 1) + 1)` is proved in `Papers.arxiv_2311_13679.lemma3_to_var_nonlocal_game` and `Papers.arxiv_2311_13679.lemma3_to_nonlocal_game`, which suffices unchanged for Theorem 10, Corollary 11, Corollary 12, and Proposition 1.
3. **Theorem 10 (`thm:approx-deg`, `main.tex:571`, boundary `ε = 1` and variable count)**: At `ε = 1`, the approximate degree `deg̃_{1/2}[g]` is always `0` (witnessed by the constant polynomial `1/2`, proved in `Papers.arxiv_2311_13679.thm_approx_deg_eps_one_counterexample`), and the surviving variable count after Lemma 8 scales as `m / (2^d(2^d - 1) + 1)` rather than `m / 2`. `Papers.arxiv_2311_13679.thm_approx_deg` proves the sharp bound `m' ≤ deg̃_δ[g]` (and `m' ≤ bdeg̃_{2^d, δ}[g]`) for every `0 ≤ δ < ε / 2` with `m ≤ m' (2^d(2^d - 1) + 1)`.
4. **Blockwise degree implication (`main.tex:636`, right-hand strict inequality)**: The right-hand implication `bdeg̃_k[f] < n / k → deg̃[f] < n - k` fails strictly when `f` is parity on the first `m - 1` blocks (`(m - 1) k = n - k` bits), which has `bdeg̃_k[f] = m - 1 < m` and `deg̃[f] = n - k` (`Papers.arxiv_2311_13679.blockwise_literal_strict_lt_counterexample`). The sharp bound `deg̃[f] ≤ n - k` is proved in `Papers.arxiv_2311_13679.blockwise_implication_chain`.
5. **Blockwise permutation characterization (`main.tex:660-661`)**: On the right-hand side of both equivalences, `bdeg_P[g] ≤ n / k` holds vacuously for every function on `n` bits (`Papers.arxiv_2311_13679.blockwise_perm_char_literal_counterexample` for parity on `m = 2, k = 1`). Replacing `≤ n / k` by strict `< n / k` yields the exact equivalence proved in `Papers.arxiv_2311_13679.mem_lowDegree_pred_iff_forall_perm_lowBlockDegree`.

**Modeling notes**:
- Following Bun–Kothari–Thaler (2019), linear-size `AC0` (`LC^0`) is formalized via linear wire count (`wireSize C = ∑_g arity(g) ≤ c · n`), which is preserved exactly under coordinate restriction (`wireSize_restrictUnboundedCircuit`).
- The background remark citing Sherstov (2022) (`main.tex:600-603`, existence of `AC0` functions with approximate degree `Ω(n^{1-δ})`) is mentioned only for motivation and is not used in any proof of the paper.
