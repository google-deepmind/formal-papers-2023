# Variations on Keeler's Theorem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Variations on Keeler's Theorem* by Alexandra Bartas, Danny Lara,
Bruce Leavitt, and Ben Vessely ([arXiv:2311.18080](https://arxiv.org/abs/2311.18080)).

## Overview

In the classic *Futurama* episode "The Prisoner of Benda", Professor Farnsworth and Amy Wong invent
a mind-swapping machine subject to the constraint that no pair of bodies may use the machine more
than once. Writer Ken Keeler proved that any permutation $\sigma \in S_n$ can be inverted by a
product of distinct transpositions in $S_{n+2}$ using two auxiliary "outsiders" $x, y$ outside
$\{1, \dots, n\}$.

This package formalizes the entirety of Bartas, Lara, Leavitt, and Vessely's generalizations of
Keeler's Theorem on concrete Mathlib / TauCeti permutation groups (`Equiv.Perm (Fin (n + d))`,
`alternatingGroup`, `Equiv.Perm.IsCycleNotation`, and `Equiv.Perm.finitary`) under standard Lean
axioms:

1. **Classic 2-person machine (Section 2)**: Keeler's explicit $\widehat{\tau}$ transposition
   product for single cycles (`Theorem 2.1`, `Definition 1`, and accompanying remarks) and arbitrary
   permutations $\sigma \in S_n$ using two outsiders in $S_{n+2}$ (`Theorem 2.21`), together with
   the 5-swap transposition identity (Eq. (1.1)).
2. **Larger finite machines (Section 3)**: Classification of the subgroup $H_m \le S_n$ generated
   by $m$-cycles (`Lemma 3.2`, `Lemma 3.3`, `Lemma 3.4`, `Lemma 3.6`), inversion of any
   $\sigma \in H_m$ by repeating-free $m$-cycles using $d = m - 2$ outsiders for odd $m \ge 3$
   (`Theorem 3.5`, where $H_m = A_n$) and $d = 3(m/2 - 1)$ outsiders for even $m \ge 4$ (`Lemma 3.7`,
   `Theorem 3.8`, `Example 3.9`, where $H_m = S_n$), unified in `Theorem 1.2` / `Theorem 3.1`.
3. **Optimal 3-person machine (Section 4 & Section 6)**: Formalization of the set $\phi$ of
   original elements, the set $X$ of outsiders, and $\phi$-appearance counts (`Definition 2`,
   `Definition 3`, `Definition 4`), counting and lower-bound identities (`Lemma 4.2`, `Lemma 4.5`),
   the explicit optimal 3-cycle constructions $F(\tau_u)$ and $G(\tau_v, \tau_w)$ achieving
   $(n + r)/2$ steps (`Theorem 1.3`, `Remark 4.3`, `Theorem 4.4`), the $(n + r)/2$ step-count
   lower bound for $d \ge 2$ (`Corollary 4.6`), and the triangle 3-cycle factorizations of Eq. (6.1).
4. **Countably infinite machine (Section 5)**: Formalization of forgetful and sink-valid retentive
   infinite swaps (`forgetfulSwap`, `retentiveSwap`, `ValidRetentiveAt`), three-step left-inversion
   of the right shift on $\mathbb{N}$ and arbitrary finite collections of disjoint infinite shifts
   using outsider `none : Option X` (`Lemma 5.1`, `Lemma 5.8`, `Corollary 5.9`), finite-step
   invertibility with unique swap domains for any finitary permutation $\sigma \in S_{\mathrm{fin}}(X)$
   and its inverse using one outsider `none : Option X` (`Lemma 5.10`, `Lemma 5.11`,
   `Proposition 5.2`, `Proposition 5.12`), and two-step inversion of every nontrivial finitary
   permutation $\sigma \in S_{\mathrm{fin}}(X) \setminus \{1\}$ (`Theorem 1.4`, `Theorem 5.3`,
   `Theorem 5.13`).

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2311_18080/` | Umbrella module importing and re-exporting all submodules |
| `Papers/arxiv_2311_18080/Basic.lean` | Section 1.3 preliminaries (`Theorem 1.7`, `Theorem 1.8`, `Lemma 1.9`), `embedPerm`, `mCycleSubgroup`, introductory examples |
| `Papers/arxiv_2311_18080/KeelerTranspositions.lean` | Eq. (1.1) and Section 2 (`Theorem 2.1`, `Definition 1`, `Theorem 2.21`, non-vacuity witness) |
| `Papers/arxiv_2311_18080/LargerMachinesOdd.lean` | Section 3.1 odd-$m$ machines (`Lemma 3.2`, `Lemma 3.3`, `Lemma 3.4`, `Theorem 3.5`) |
| `Papers/arxiv_2311_18080/LargerMachines.lean` | Section 3.2 even-$m$ machines (`Lemma 3.6`, `Lemma 3.7`, `Theorem 3.8`, `Example 3.9`) and unified `Theorem 1.2` / `Theorem 3.1` + witnesses |
| `Papers/arxiv_2311_18080/ThreeMachineOptimality.lean` | Section 4 & Eq. (6.1) (`Definition 2`, `Definition 3`, `Definition 4`, `Lemma 4.2`, `Remark 4.3`, `Theorem 4.4`, `Theorem 1.3`, `Lemma 4.5`, `Corollary 4.6`, witness) |
| `Papers/arxiv_2311_18080/InfiniteMachineShifts.lean` | Section 5.0–5.1 infinite-swap model (`forgetfulSwap`, `retentiveSwap`, `ValidRetentiveAt`) and infinite shifts (`Lemma 5.1`, `Lemma 5.8`, `Corollary 5.9`) |
| `Papers/arxiv_2311_18080/InfiniteMachine.lean` | Section 5.2 finitary permutations (`Lemma 5.10`, `Lemma 5.11`, `Proposition 5.2`, `Proposition 5.12`, `Theorem 1.4`, `Theorem 5.3`, `Theorem 5.13`, examples, witness) |
| `Papers/arxiv_2311_18080/Counterexamples.lean` | Concrete counterexamples for all source discrepancies paired with the sharp repaired theorems |

## Main Results

| Paper Reference | Lean Declaration(s) | Description |
| --- | --- | --- |
| Theorem 1.2 | `Papers.arxiv_2311_18080.main_n_theorem` | Repeating-free $m$-cycle inversion of $\sigma \in H_m$ using $d = m - 2$ (odd $m$) or $d = 3(m/2 - 1)$ (even $m$) outsiders |
| Theorem 1.3 | `Papers.arxiv_2311_18080.optimal_three_machine` | Optimal $(n + r)/2$ step count for 3-person outsider-per-step schedules on full-support $\sigma \in A_n$ |
| Theorem 1.4 | `Papers.arxiv_2311_18080.finitary_inv_two_step` | Two-step inversion of every nontrivial $\sigma \in S_{\mathrm{fin}}(X)$ using one outsider `none : Option X` |
| Eq. (1.1) | `Papers.arxiv_2311_18080.example_eq_1_1_swap_inv` | Verification of the 5-swap identity $(0\; 1)^{-1} = (2\; 3)(1\; 2)(0\; 3)(1\; 3)(0\; 2)$ in $S_4$ |
| Section 1.3 Example | `Papers.arxiv_2311_18080.example_section_1_3_perm_table`, `Papers.arxiv_2311_18080.example_amy_bender_fry` | Introductory permutation table and 3-person Amy–Bender–Fry mind-swap example |
| Theorem 1.7 | `Papers.arxiv_2311_18080.perm_disjoint_cycles_exists`, `Papers.arxiv_2311_18080.perm_disjoint_cycles_unique` | Existence and uniqueness (up to cycle order) of disjoint cycle decompositions |
| Theorem 1.8 | `Papers.arxiv_2311_18080.alternating_index_and_closure_three_cycles` | $[S_n : A_n] = 2$ for $n \ge 2$ and generation of $A_n$ by 3-cycles |
| Lemma 1.9 | `Papers.arxiv_2311_18080.normal_subgroup_eq_alternating_or_top`, `Papers.arxiv_2311_18080.normal_subgroup_eq_alternating` | Nontrivial proper normal subgroups of $S_n$ ($n \ge 5$) equal $A_n$ |
| Theorem 2.1 | `Papers.arxiv_2311_18080.solve_single_cycle_m_2`, `Papers.arxiv_2311_18080.solve_single_cycle_m_2_isCycle` | Single-cycle formula $(x\; y)\widehat{\tau} = \tau^{-1}$ with $k + 3$ distinct transpositions |
| Definition 1 | `Papers.arxiv_2311_18080.keelerHat`, `Papers.arxiv_2311_18080.keelerHatList` | Keeler's $\widehat{\tau}$ transposition list and product for a $k$-cycle $\tau$ and outsiders $x, y$ |
| Section 2 Remark | `Papers.arxiv_2311_18080.keelerHat_eq_swap_mul_inv`, `Papers.arxiv_2311_18080.keelerHat_mul_cycle` | Identities $\widehat{\tau} = (x\; y)\tau^{-1}$ and $\widehat{\tau}\tau = (x\; y)$ |
| Theorem 2.21 | `Papers.arxiv_2311_18080.keeler_general_perm`, `Papers.arxiv_2311_18080.keeler_general_perm_of_cycleNotation` | Classic Keeler's Theorem for general $\sigma \in S_n$ in $S_{n+2}$ |
| Theorem 3.1 | `Papers.arxiv_2311_18080.main_n_theorem` | Main theorem for $m$-person machines ($m \ge 3$) restated in Section 3 |
| Lemma 3.2 | `Papers.arxiv_2311_18080.three_cycle_lemma` | Every 3-cycle in $S_n$ ($n \ge m \ge 3$) has its inverse factored as two $m$-cycles in $S_{n+(m-2)} \setminus S_n$ |
| Lemma 3.3 | `Papers.arxiv_2311_18080.mCycleSubgroup_normal` | Normality of `mCycleSubgroup n m` in $S_n$ |
| Lemma 3.4 | `Papers.arxiv_2311_18080.mCycleSubgroup_eq_alternating_iff_odd` | For $3 \le m \le n$, `mCycleSubgroup n m = alternatingGroup (Fin n)` iff $m$ is odd |
| Theorem 3.5 | `Papers.arxiv_2311_18080.odd_thm` | Odd-$m$ machine inversion of $\sigma \in H_m$ using distinct $m$-cycles in $S_{n+(m-2)} \setminus S_n$ |
| Lemma 3.6 | `Papers.arxiv_2311_18080.mCycleSubgroup_eq_top_of_even` | For even $m \ge 2$ and $n \ge m$, $m$-cycles generate $S_n$ |
| Lemma 3.7 | `Papers.arxiv_2311_18080.even_fix_transposition`, `Papers.arxiv_2311_18080.formPerm_even_fix_swap_identity` | Every transposition $(a\; b)$ is a product of $3$ distinct even-$m$ cycles in $S_{n+3(m/2-1)} \setminus S_n$ |
| Theorem 3.8 | `Papers.arxiv_2311_18080.even_thm` | Even-$m$ machine inversion ($m \ge 4$) of any $\sigma \in S_n$ in $S_{n+3(m/2-1)} \setminus S_n$ |
| Example 3.9 | `Papers.arxiv_2311_18080.example_even_three_and_four_cycle` | Explicit 4-cycle factorization inverting $(0\; 1\; 2)(3\; 4\; 5\; 6) \in S_7$ in $S_{10}$ |
| Definition 2 | `Papers.arxiv_2311_18080.phiFinset` | Set $\phi = \{a_1, \dots, a_n\}$ of original elements acted upon by $S_n$ inside `Fin (n + d)` |
| Definition 3 | `Papers.arxiv_2311_18080.outsidersFinset` | Set $X = \{x_1, \dots, x_d\}$ of $d$ outsiders inside `Fin (n + d)` |
| Definition 4 | `Papers.arxiv_2311_18080.permPhiCount`, `Papers.arxiv_2311_18080.factorPhiCount`, `Papers.arxiv_2311_18080.permPhiCount_eq_sum_cycleNotation` | Single-permutation and factor-list $\phi$-appearance counts $C(\alpha)$ and $C(L)$ |
| Lemma 4.2 | `Papers.arxiv_2311_18080.three_machine_count` | Exact identity `factorPhiCount n 1 L = 2 * L.length` for outsider 3-cycles in $S_{n+1} \setminus S_n$ |
| Remark 4.3 | `Papers.arxiv_2311_18080.three_machine_optimal_general_support` | Optimal bound $(|\mathrm{supp}(\sigma)| + r)/2$ allowing fixed points ($|\mathrm{supp}(\sigma)| \le n$) |
| Theorem 4.4 | `Papers.arxiv_2311_18080.three_machine_optimal`, `Papers.arxiv_2311_18080.F_oddCycle`, `Papers.arxiv_2311_18080.G_evenCyclePair` | Explicit $F$/$G$ 3-cycle schedules and exact step-count optimality $(n + r)/2$ |
| Lemma 4.5 | `Papers.arxiv_2311_18080.three_C_count`, `Papers.arxiv_2311_18080.three_C_count_general` | Lower bound $n + r \le C(L)$ (and $|\mathrm{supp}(\sigma)| + r \le C(L)$) for outsider cycle products |
| Corollary 4.6 | `Papers.arxiv_2311_18080.three_optimal_people` | Step-count lower bound $(n + r)/2 \le |L|$ (with $n + r \le 2|L|$) for all $d \ge 2$ outsiders |
| Lemma 5.1 | `Papers.arxiv_2311_18080.nat_succ_three_step_left_inv` | Three-step left-inversion of $\mathrm{succ} : \mathbb{N} \to \mathbb{N}$ via distinct domains using outsider `none : Option ℕ` |
| Proposition 5.2 | `Papers.arxiv_2311_18080.finitary_and_inv_comp_unique_domains` | Every $\sigma \in S_{\mathrm{fin}}(X)$ and $\sigma^{-1}$ factor into valid swaps with unique domains using outsider `none` |
| Theorem 5.3 | `Papers.arxiv_2311_18080.finitary_inv_two_step` | Two-step inversion of nontrivial $\sigma \in S_{\mathrm{fin}}(X)$ previewed in Section 5 |
| Lemma 5.8 | `Papers.arxiv_2311_18080.nat_succ_three_step_left_inv`, `Papers.arxiv_2311_18080.general_shift_three_step_left_inv` | Explicit 3-step construction $\widehat{f}$ left-inverting any countably infinite shift using outsider `none` |
| Corollary 5.9 | `Papers.arxiv_2311_18080.disjoint_shifts_left_inv` | $3m$-step left-inversion of a composition of $m$ pairwise-disjoint infinite shifts using outsider `none` |
| Lemma 5.10 | `Papers.arxiv_2311_18080.cycle_eq_retentive_comp_forgetful` | Every nontrivial finite cycle on infinite $X$ factors as $f_2 \circ f_1$ without outsiders |
| Lemma 5.11 | `Papers.arxiv_2311_18080.cycle_inv_with_outsider`, `Papers.arxiv_2311_18080.example_infinite_swap_inv` | Two-step inversion of any nontrivial cycle on infinite $X$ using outsider `none : Option X` |
| Proposition 5.12 | `Papers.arxiv_2311_18080.finitary_and_inv_comp_unique_domains` | Section 5.2 restatement of valid-swap invertibility for $\sigma \in S_{\mathrm{fin}}(X)$ and $\sigma^{-1}$ |
| Theorem 5.13 | `Papers.arxiv_2311_18080.finitary_inv_two_step`, `Papers.arxiv_2311_18080.example_two_and_three_cycle_two_step` | Full Section 5.2 proof of two-step finitary inversion + concrete $(0\; 1)(2\; 3\; 4)$ example |
| Eq. (6.1) | `Papers.arxiv_2311_18080.example_eq_6_1_triangle_three_cycles` | Triangle 3-cycle factorizations of $(0\; 1\; 2)$ in $S_4$ |
| Non-vacuity witnesses | `Papers.arxiv_2311_18080.witness_keeler_general_perm`, `Papers.arxiv_2311_18080.witness_main_n_theorem_odd`, `Papers.arxiv_2311_18080.witness_main_n_theorem_even`, `Papers.arxiv_2311_18080.witness_three_machine_optimal`, `Papers.arxiv_2311_18080.witness_finitary_inv_two_step` | Concrete instantiations witnessing satisfiability of all hypotheses of the main theorems |

## Formalization Notes

### Properness Hypothesis in Lemma 1.9

Lemma 1.9 (`keeler.tex` lines 527–529) states that for $n \ge 5$, if $H \le S_n$ is normal and
$H \neq \{1\}$, then $H = A_n$, omitting properness $H \neq S_n$. Its downstream call in Lemma 3.4
(`mCycleSubgroup_eq_alternating_iff_odd`) does not check properness in the paper's proof, whereas
our Lean proof of `mCycleSubgroup_eq_alternating_iff_odd` explicitly establishes
`mCycleSubgroup n m ≠ ⊤` before applying `normal_subgroup_eq_alternating`. We prove the concrete
refutation of the literal wording on `Fin 5` in
`Papers.arxiv_2311_18080.counterexample_no_other_normals` (via $H = \top = S_5$ and
`Papers.arxiv_2311_18080.no_other_normals_counterexample`) and prove both sharp forms
`Papers.arxiv_2311_18080.normal_subgroup_eq_alternating_or_top` and
`Papers.arxiv_2311_18080.normal_subgroup_eq_alternating`.

### Alternating Parity and Outsider-Per-Step Hypotheses in Theorem 1.3 and Theorem 4.4

In the introduction, Theorem 1.3 (`keeler.tex` lines 471–475) writes $\sigma \in S_n$ where
Section 4's restatement Theorem 4.4 (`keeler.tex` lines 1028–1032) has the intended hypothesis
$\sigma \in A_n$: odd permutations have no 3-cycle factorization in $S_{n+1}$, witnessed on `Fin 2`
by `Papers.arxiv_2311_18080.counterexample_optimal_odd_perm`. In addition, the $(n + r)/2$ lower
bound applies to 3-cycle schedules in which every step involves the outsider $x$
(`μ ∉ (embedPerm n 1).range`), matching Lemma 4.2 ($\alpha \in S_{n+1} \setminus S_n$) and Lemma 4.5;
without the outsider-per-step rule, $(0\; 1\; 2) \in A_3$ is inverted in $1 < (3+1)/2 = 2$ step,
witnessed in `Papers.arxiv_2311_18080.counterexample_optimal_without_outsider`. Both
`Papers.arxiv_2311_18080.optimal_three_machine` and
`Papers.arxiv_2311_18080.three_machine_optimal` (along with the general-support version
`Papers.arxiv_2311_18080.three_machine_optimal_general_support`) establish exact existence and
optimality under these hypotheses.

### Single-Permutation vs. Factor-List Count in Definition 4, Lemma 4.2, and Lemma 4.5

Definition 4 (`keeler.tex` lines 994–1006) defines $C(\alpha)$ via the disjoint-cycle decomposition
of a single permutation $\alpha \in S_{n+r}$, whereas Lemma 4.2 and Lemma 4.5 apply $C$ to a
non-disjoint product $L$ of $m$ outsider 3-cycles to assert $C = 2m$ and $n + r \le C$. For a
collapsed single permutation $\alpha = \prod L$, `permPhiCount n 1 L.prod` can be strictly less than
$2m$ even when $L.prod \notin S_n$, as witnessed by $L = [(0\; 1\; 3), (1\; 2\; 3), (2\; 0\; 3)]$
in `Papers.arxiv_2311_18080.counterexample_sumSn_disjoint_vs_factors`. We formalize both Definition
4's single-permutation invariant `Papers.arxiv_2311_18080.permPhiCount` (proving its disjoint-cycle
sum characterization `Papers.arxiv_2311_18080.permPhiCount_eq_sum_cycleNotation`) and the
factor-list invariant `Papers.arxiv_2311_18080.factorPhiCount`, proving Lemma 4.2
(`Papers.arxiv_2311_18080.three_machine_count`) and Lemma 4.5
(`Papers.arxiv_2311_18080.three_C_count`) for `factorPhiCount`.

### Sink-Validity in Lemma 5.10 and Nontriviality in Theorem 1.4 / 5.3 / 5.13

In Section 5 (`keeler.tex` line 1176), a retentive swap $(\cdots\; a_3\; a_2\; a_1)$ is well-defined
as an injection on occupied bodies iff its terminal seat $a_1$ is unoccupied when the swap executes
(`Papers.arxiv_2311_18080.ValidRetentiveAt`). Two small source discrepancies arise in Section 5.2:

1. In Lemma 5.10 (`keeler.tex` lines 1297–1304), the cycle must have length $n \ge 2$, and the
   proof display at `keeler.tex` line 1303 prints $(\cdots\; a_{n+2}\; a_{n+1}\; a_n)$ with
   terminal sink $a_n$ instead of $a_1$ (which occupies the sink and maps $a_n \mapsto a_n$,
   witnessed on $\mathbb{N}$ by `Papers.arxiv_2311_18080.counterexample_lemma_5_6_proof_sink`).
   Using terminal sink $a_1$ vacated by the preceding forgetful swap yields the valid factorization
   proved in `Papers.arxiv_2311_18080.cycle_eq_retentive_comp_forgetful`.
2. In Theorem 1.4, Theorem 5.3, and Theorem 5.13 (`keeler.tex` lines 478, 1195, 1409), the identity
   permutation $\sigma = 1 \in S_{\mathrm{fin}}(X)$ has $k = 0$ nontrivial disjoint cycles, and no
   forgetful swap $f_1$ and sink-valid retentive swap $f_2$ with $\mathrm{dom}(f_1) \neq
   \mathrm{dom}(f_2)$ can satisfy $f_2 \circ f_1 = \mathrm{id}$ (proved in full generality in
   `Papers.arxiv_2311_18080.counterexample_finitary_two_step_one`). For $\sigma = 1$, a 4-step
   unique-domain schedule still exists (used inside Proposition 5.2 / 5.12,
   `Papers.arxiv_2311_18080.finitary_and_inv_comp_unique_domains`), and for every nontrivial
   $\sigma \in S_{\mathrm{fin}}(X)$ ($\sigma \neq 1$), the exact 2-step unique-domain inversion holds
   as proved in `Papers.arxiv_2311_18080.finitary_inv_two_step`.

### Factor Orientation Typo in Equation (6.1)

In Section 6 (`keeler.tex` line 1425), Equation (6.1) writes
$(1\; 2\; 3) = (3\; 1\; x_1)(2\; 3\; x_1)(1\; 2\; x_1)$, whose literal right-to-left product
evaluates to the identity $1$ rather than $(1\; 2\; 3)$
(`Papers.arxiv_2311_18080.counterexample_eq_6_1_literal`). Reversing the two non-$x_1$ entries in
the first and third factors gives the intended 3-factor identity
$(1\; 2\; 3) = (1\; 3\; x_1)(2\; 3\; x_1)(2\; 1\; x_1)$, proved alongside the 2-factor identity
$(1\; 2\; 3) = (1\; 2\; x_1)(2\; 3\; x_1)$ in
`Papers.arxiv_2311_18080.example_eq_6_1_triangle_three_cycles`.

## Source & Attribution

- **Title**: Variations on Keeler's Theorem
- **Authors**: Alexandra Bartas, Danny Lara, Bruce Leavitt, Ben Vessely
- **Copyright**: Copyright (c) 2023 Alexandra Bartas, Danny Lara, Bruce Leavitt, Ben Vessely
- **arXiv**: [arXiv:2311.18080v1](https://arxiv.org/abs/2311.18080)
- **Source Paper License**: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (provided without warranties)
- **Changes / Modifications**: Adapted and formalized in Lean 4 as part of Formal Papers; no endorsement by the original authors is implied.
