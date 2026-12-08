# Linearly-scalable learning of smooth low-dimensional patterns with permutation-aided entropic dimension reduction

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theorems, and algorithmic convergence guarantees from `arXiv:2306.10287v1`.

## Source & Attribution

- **Title**: *Linearly-scalable learning of smooth low-dimensional patterns with permutation-aided entropic dimension reduction*
- **Author(s)**: Illia Horenko, Lukas Pospisil
- **Copyright**: Copyright © 2023 Illia Horenko, Lukas Pospisil (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10287 (`arXiv:2306.10287v1`); DOI: https://doi.org/10.2140/camcos.2024.19.87; Commun. Appl. Math. Comput. Sci. 19 (2024) 87-102
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, theorem, and algorithmic property in Sections 2 and 3 of `arXiv:2306.10287v1` is formalized and proved unconditionally under standard Lean axioms:

- **Problem formulation (Section 2, equations `(1)`–`(3)`)**: probability simplex $\mathbb{P}^{(D)}$, permutation matrices $\mathbb{P}^{(T \times T)}$ (and their equivalence with `Equiv.Perm.permMatrix`), periodic finite-differencing operator $\Delta$, identity $\Delta^\dagger \Delta = L(C_T)$ with the cycle graph Laplacian for $T \ge 3$, positive semidefiniteness of $\Delta^\dagger \Delta$, direct $O(T)$ periodic permutation evaluation formula, Euclidean pattern non-smoothness $S_d$, and the Shannon entropy-regularized objective $F^\epsilon_W[S^\epsilon](W, P)$.
- **Theorem 1 (`theorem:theone`, parts (1)–(5))**:
  1. Closure of permutation matrices under matrix multiplication.
  2. Data-permutation equivariance $(W^\epsilon, P^\epsilon Q^\dagger)$ (including the `↔` characterization) for general permutation matrices $Q$, and invariance $(W^\epsilon, Q P^\epsilon)$ under cyclic shifts and order-inverting reflections when $\Delta$ satisfies periodic boundary conditions.
  3. Convexity of the Birkhoff polytope of doubly-stochastic matrices and convexity of both $P \mapsto \mathbb{E}_W[S](W, P)$ and $P \mapsto F^\epsilon_W[S^\epsilon](W, P)$ on doubly-stochastic matrices for $W \ge 0$.
  4. Existence, uniqueness, and $O(DT)$ periodic closed-form Gibbs/softmax expression for the optimal feature weights $W^{(\epsilon)}$ when $\epsilon > 0$.
  5. Existence of an optimal pairwise transposition $\pi_{i^*, j^*}$, the rank-2 cyclic 4-index boundary update formula for $T \ge 2$ underlying the $O(DT^2)$ pairwise search cost, uniform lower bound $-\epsilon \log D$, monotonic non-increase, finite-step stabilization, and convergence of $F^\epsilon_W[S^\epsilon](W, P)$ along alternating Algorithm 1 iterates, plus general existence of joint minimizers and alternating trajectories.
- **Algorithm 1 $W$-step index (`SER.tex:409`)**: Evaluating the $W$-step at the stale iterate $P^{(I)}$ as printed in Algorithm 1 line 409 breaks monotonicity (counterexample proved in `algorithm1_stale_P_breaks_monotonicity`); evaluating at the updated $P^{(I+1)}$ as stated in the proof (`SER.tex:388`) restores full monotonicity and finite-step stabilization (see [Formalization Notes](#formalization-notes)).
- **Monotonic sorting & graph-matching equivalence (Section 3, equations `(11)`–`(12)`)**: equivalence between $L^2$ vector matching $\min_{P \in \mathbb{P}^{(T \times T)}} \|A - PB\|_2^2$ and linear trace/inner-product minimization $\min_{P \in \mathbb{P}^{(T \times T)}} (-\mathrm{trace}[A^\dagger PB])$ for crisp permutation matrices, concrete $2 \times 2$ counterexamples showing failure of both the expansion identity and the $\arg\min$ equality for doubly-stochastic matrices, ascending and descending 1D monotone sorting equivalences via Mathlib's rearrangement inequality and `Tuple.sort`/`Tuple.sortDesc`, and closed-form $W$-step optimality with monotonic finite-step stabilization for the modified Algorithm 1 on $M^\epsilon_W$.

Empirical numerical experiments in Section 4 (synthetic dataset timings and Taiwanese company bankruptcy data analysis) are outside the scope of this formalization.

## Module Structure

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| [`Papers/arxiv_2306_10287/`](Papers/arxiv_2306_10287/) | Umbrella | Re-exports all formalized modules for `arXiv:2306.10287v1` |
| [`Defs.lean`](Papers/arxiv_2306_10287/Defs.lean) | Section 2 (`eq:functional_orig`–`eq:functionalT2`) | `isProbSimplex`, `isProbSimplex_iff_exists_stdSimplex`, `isPermutationMatrix`, `isPermutationMatrix_iff_exists_permMatrix`, `isPermutationMatrix_iff_matrix_isPermutationMatrix`, `periodicDiffMatrix`, `transpose_mul_periodicDiffMatrix_eq_cycleGraph_lapMatrix`, `patternNonSmoothness`, `patternNonSmoothness_periodic_permMatrix`, `entropicRegularizedFunctional`, `IsJointMinimizer` |
| [`SymmetryAndConvexity.lean`](Papers/arxiv_2306_10287/SymmetryAndConvexity.lean) | Section 2 (`theorem:theone` (1)–(3)) | `theorem_1_1_product_property`, `theorem_1_2a_data_permutation_equivariance`, `theorem_1_2a_data_permutation_equivariance_iff`, `periodicShiftMatrix_conj_laplacian`, `exchangeMatrix_conj_laplacian`, `theorem_1_2b_periodic_shift_solution`, `theorem_1_2b_exchange_solution`, `theorem_1_3_convex_doublyStochastic`, `theorem_1_3_convexOn_expectedNonSmoothness`, `theorem_1_3_convexOn_functional` |
| [`AlternatingMinimization.lean`](Papers/arxiv_2306_10287/AlternatingMinimization.lean) | Sections 2–3 (`theorem:theone` (4)–(5), `alg:eSPAgeneric`) | `closedFormWeights`, `closedFormWeights_periodic_permMatrix`, `theorem_1_4_closedFormWeights_optimal`, `theorem_1_4_closedFormWeights_unique`, `pairwisePermMatrix`, `patternNonSmoothness_periodic_swap_sub`, `expectedNonSmoothness_periodic_swap_sub`, `entropicRegularizedFunctional_ge_neg_eps_mul_log`, `theorem_1_5_exists_optimal_pairwise_swap`, `theorem_1_5_pairwise_swap_monotone`, `theorem_1_5_iterate_monotone`, `theorem_1_5_iterate_stabilizes`, `theorem_1_5_iterate_converges`, `theorem_1_5_while_terminates`, `exists_jointMinimizer`, `exists_espa_trajectory`, `algorithm1_stale_P_breaks_monotonicity`, `jointMinimizer_and_alternatingStep_nonvacuity` |
| [`MonotonicSorting.lean`](Papers/arxiv_2306_10287/MonotonicSorting.lean) | Section 3 (`eq:functionalM1`) | `monotonicityFunctional`, `trace_colVec_eq_dotProduct`, `theorem_sec3_crisp_l2_matching_equiv`, `theorem_sec3_crisp_l2_matching_trace_equiv`, `theorem_sec3_monotonicityFunctional_zero_eps_l2_equiv`, `soft_doublyStochastic_l2_matching_fails`, `soft_doublyStochastic_l2_matching_argmin_fails`, `theorem_sec3_rearrangement_optimal`, `theorem_sec3_rearrangement_optimal_antitone`, `theorem_sec3_sorting_equiv_strictMono`, `theorem_sec3_sorting_equiv_strictAnti`, `theorem_sec3_exists_sorting_minimizer_monotone`, `theorem_sec3_exists_sorting_minimizer_antitone`, `monotonicityClosedFormWeights`, `exists_monotonicSorting_trajectory`, `exists_monotonicity_jointMinimizer`, `theorem_sec3_modified_alg1_monotone_and_stabilizes`, `intended_domain_nonvacuity` |

## Formalization Notes

1. **Algorithm 1 (`alg:eSPAgeneric`), $W$-step index (`SER.tex:409`, `arXiv:2306.10287v1`)**:
   - **Printed statement**: In Algorithm 1, line 407 updates $P^{(I+1)} = \pi_{i^*, j^*} P^{(I)}$,
     and line 409 then states:
     *"$W$-step: find $W^{(I+1)}$ evaluating the explicit solution (4) for a fixed $P^{(I)}$."*
     Section 3 (`SER.tex:396`) states that Algorithm 1 achieves monotonic iterative minimization of
     the regularized objective $F^\epsilon_W[S^\epsilon](W, P)$ in (2)–(3).
   - **Issue**: Evaluating the closed-form $W$-step (4) at the stale iterate $P^{(I)}$ instead of
     the updated iterate $P^{(I+1)}$ violates monotonicity of $F^\epsilon_W[S^\epsilon]$. On the
     concrete $4 \times 2$ dataset
     $X = \begin{pmatrix} 0 & 0 \\ 0 & 8 \\ 10 & 0 \\ 10 & 8 \end{pmatrix}$
     with periodic differencing $\Delta = \mathrm{periodicDiffMatrix}\; 4$, regularization
     $\epsilon = 1$, initial feasible weights $W^{(1)} = (0, 1) \in \mathbb{P}^{(2)}$, and
     $P^{(1)} = I \in \mathbb{P}^{(4 \times 4)}$, the 1-based transposition $\pi_{2,3}$ (swapping rows 2
     and 3, i.e., `i_opt = 1, j_opt = 2` in 0-based `Fin 4`) is a global minimizer of the pairwise
     swap problem (5) at $(W^{(1)}, P^{(1)})$, yet evaluating (4) at $P^{(1)}$ yields
     $W_{\mathrm{stale}} = W^{(1)}(P^{(1)})$ with
     $F^1_W(W_{\mathrm{stale}}, \pi_{2,3} P^{(1)}) > 344 > 256 = F^1_W(W^{(1)}, P^{(1)})$.
     This counterexample is formalized under standard Lean axioms in
     `Papers.arxiv_2306_10287.algorithm1_stale_P_breaks_monotonicity`
     (`Papers/arxiv_2306_10287/AlternatingMinimization.lean`).
   - **Repair**: As indicated in the proof of Theorem 1(5) (`SER.tex:388`: *"Values of
     non-smoothness with new permutations are reused in the following $W$-step (4)"*), line 409
     must evaluate (4) at the newly updated permutation $P^{(I+1)}$. Under this repaired step
     (`Papers.arxiv_2306_10287.IsESPAAlternatingStep`), feasibility, monotonic descent,
     finite-step stabilization, and convergence of $F^\epsilon_W[S^\epsilon](W^{(k)}, P^{(k)})$
     all hold unconditionally (`theorem_1_5_alternating_step_monotone`,
     `theorem_1_5_iterate_monotone`, `theorem_1_5_iterate_stabilizes`,
     `theorem_1_5_iterate_converges`).
