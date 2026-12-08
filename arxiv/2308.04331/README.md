# Preserving Sparsity and Privacy in Straggler-Resilient Distributed Matrix Computations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Preserving Sparsity and Privacy in Straggler-Resilient Distributed Matrix Computations* (`arXiv:2308.04331v1`).

## Formalization Notes

The notes below record three statement and diagram discrepancies identified in the compiled LaTeX source of *Preserving Sparsity and Privacy in Straggler-Resilient Distributed Matrix Computations* (`arXiv:2308.04331v1`), together with their Lean 4 counterexamples and amended statements in [Errata.lean](Papers/arxiv_2308_04331/Errata.lean) and [SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean).

---

### 1. Cyclic Union Lower Bound in Eq. (2) and Lemma 1 (`Submission.tex`, lines 328–344)

- **Source location**: `Submission.tex`, Section IV-A (Lemma 1), Eq. (2) (line 331) and lines 340–344 (`arXiv:2308.04331v1`).
- **Statement discrepancies**:
  1. **Omitted $m_0 \ge 1$ condition in Eq. (2)**: Given a subset of $m \le k_A$ worker nodes split into $m_0$ nodes from $\mathcal{W}_0$ and $m_1$ nodes from $\mathcal{W}_1$, Eq. (2) states without a positivity hypothesis on $m_0$ that the union $\mathcal{A}_0$ of participating uncoded submatrices in $\mathcal{W}_0$ satisfies
     $$|\mathcal{A}_0| \ge \min(m_0 + \omega_A - 1, k_A).$$
     When $m_0 = 0$ and $\omega_A \ge 2$ (for instance, when $m = m_1 = 1$ and $k_A = 4, s = 2$, so $\omega_A = 2$), the left-hand side is $|\mathcal{A}_0| = 0$, whereas the right-hand side is $\min(2 - 1, 4) = 1$.
  2. **Equality written instead of inequality in the $m_1 \le \omega_A - 1$ case**: On line 342, the text writes $|\mathcal{A}_0 \cup \mathcal{A}_1| \ge |\mathcal{A}_0| = \min(m_0 + \omega_A - 1, k_A)$. When the $m_0$ selected nodes in $\mathcal{W}_0$ are not cyclically contiguous, $|\mathcal{A}_0|$ can strictly exceed $\min(m_0 + \omega_A - 1, k_A)$.
- **Lean counterexamples**:
  - `Papers.arxiv_2308_04331.eq_m1_counterexample_m0_zero` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)): instantiates $k_A = 4, s = 2$ ($\hat{\omega}_A = 2$) and $U_0 = \emptyset$ ($m_0 = 0$), proving `#(U₀.biUnion (w0CyclicSupport 4 2)) = 0` and `min (#U₀ + optWeight 4 2 - 1) 4 = 1`.
  - `Papers.arxiv_2308_04331.eq_m1_equality_counterexample_noncontiguous` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)): instantiates $k_A = 4, s = 2$ and $U_0 = \{0, 2\}$ ($m_0 = 2$), proving `#(U₀.biUnion (w0CyclicSupport 4 2)) = 4 ≠ 3 = min (#U₀ + optWeight 4 2 - 1) 4`.
- **Amended statements**:
  - Require $1 \le m_0$ in Eq. (2) (`Papers.arxiv_2308_04331.card_biUnion_W0_ge_of_pos` in [SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean)) and replace `=` by `≥` on line 342.
  - When $m_0 = 0$ and $1 \le m_1 \le \omega_A - 1$, $U_1$ is nonempty, so any single worker in $U_1$ contributes $\omega_A > m_1 = m$ distinct uncoded submatrices directly without invoking Eq. (2) (`Papers.arxiv_2308_04331.eq_m1_repaired_and_lemma1_m0_zero` in [Errata.lean](Papers/arxiv_2308_04331/Errata.lean) and `Papers.arxiv_2308_04331.alg1_hall_condition` in [SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean)).

---

### 2. Six-Worker Allocation in Figure 1 vs Algorithm 1 (`matrixvector_n_6_new.tex`, lines 16–24, 37–39)

- **Source location**: `matrixvector_n_6_new.tex`, lines 16–24 and caption (lines 37–39), included in `Submission.tex` line 276 (`arXiv:2308.04331v1`).
- **Note**: For $n = 6, k_A = 4, s = 2$ ($\omega_A = 2$), Figure 1 states in its caption that the allocation is constructed according to Algorithm 1, and depicts workers $W_4$ and $W_5$ receiving $\{\mathbf{A}_0, \mathbf{A}_2\}$ and $\{\mathbf{A}_1, \mathbf{A}_3\}$, respectively. Under Algorithm 1's second-partition formula $\{i\omega_A, i\omega_A + 1, \dots, (i+1)\omega_A - 1\} \bmod k_A$ for $i \ge k_A$, worker $i = 4$ receives $\{8, 9\} \bmod 4 = \{0, 1\}$ and worker $i = 5$ receives $\{10, 11\} \bmod 4 = \{2, 3\}$ (whereas $\{\mathbf{A}_0, \mathbf{A}_2\}$ and $\{\mathbf{A}_1, \mathbf{A}_3\}$ correspond to stride-$2$ cyclic shifts starting at $i - k_A$).
- **Lean verification and resolution**:
  - `Papers.arxiv_2308_04331.fig1_ne_alg1_at_w4_w5` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)) proves that `alg1Support 4 2` evaluates to `{0, 1}` at $W_4$ and `{2, 3}` at $W_5$, whereas `fig1WorkerSupport` assigns `{0, 2}` and `{1, 3}`.
  - `Papers.arxiv_2308_04331.alg1_and_fig1_both_hall_resilient` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)) and the explicit $6 \times 4$ rational/real constructions `example1Alg1Matrix` and `example1Fig1Matrix` in [ExamplesAndFigures.lean](Papers/arxiv_2308_04331/ExamplesAndFigures.lean) verify that both allocations satisfy Hall's marriage condition on every subset of at most $4$ workers and admit homogeneous weight-$2$ encoding matrices resilient to any $s = 2$ stragglers.

---

### 3. Intermediate Pigeonhole Step in Appendix A (`Submission.tex`, lines 481–485)

- **Source location**: `Submission.tex`, Appendix A, lines 481–485, in the proof of Claim 1 (`arXiv:2308.04331v1`).
- **Note**: In the case $k_A > s$, each uncoded submatrix appears in at least $\lfloor \rho \rfloor$ nodes of $\mathcal{W}_1$ ($\rho = s\omega_A / k_A$), hence is absent from at most $s - \lfloor \rho \rfloor$ nodes of $\mathcal{W}_1$. When choosing $m_1 \ge \omega_A$ nodes from $\mathcal{W}_1$ (leaving $s - m_1$ nodes unchosen), line 483 writes
  $$s - m_1 \le s - \omega_A < s - \lfloor \rho \rfloor$$
  and concludes from $s - m_1 < s - \lfloor \rho \rfloor$ alone that every submatrix participates in at least one of the $m_1$ chosen nodes. In general, for a subset $F_q \subseteq \{0, \dots, s-1\}$ with $|F_q| \ge \lfloor \rho \rfloor$ and an $m_1$-element subset $U_1 \subseteq \{0, \dots, s-1\}$, the inequality $s - m_1 < s - \lfloor \rho \rfloor$ is equivalent to $m_1 > \lfloor \rho \rfloor$ and does not imply $F_q \cap U_1 \neq \emptyset$; guaranteed intersection requires $s - m_1 < \lfloor \rho \rfloor$ (i.e., $m_1 + \lfloor \rho \rfloor > s$).
- **Lean counterexample**:
  - `Papers.arxiv_2308_04331.appendix_claim1_step_counterexample` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)) exhibits $s = 5$, $\lfloor \rho \rfloor = 2$, $m_1 = 3$, $F_q = \{0, 1\}$, and $U_1 = \{2, 3, 4\}$, where $s - m_1 = 2 < 3 = s - \lfloor \rho \rfloor$ holds, yet $\neg(s - m_1 < \lfloor \rho \rfloor)$ and `Disjoint F_q U₁` (`#(F_q ∩ U₁) = 0`).
- **Amended inequality**:
  - Claim 1 itself remains valid because $\omega_A = \lceil k_A(s+1)/(k_A+s) \rceil$ satisfies $k_A(s+1) \le \omega_A(k_A + s)$, which yields $s + 1 - \omega_A \le s\omega_A / k_A$. Therefore, whenever $m_1 \ge \omega_A$, we have $s - m_1 \le s - \omega_A < \lfloor s\omega_A / k_A \rfloor = \lfloor \rho \rfloor$, which forces $|F_q| + |U_1| > s$ and hence $F_q \cap U_1 \neq \emptyset$. This is proved in `Papers.arxiv_2308_04331.appendix_claim1_repaired_inequality` ([Errata.lean](Papers/arxiv_2308_04331/Errata.lean)) and used in `Papers.arxiv_2308_04331.card_biUnion_W1_eq_of_optWeight_le` ([SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean)).

## Source & Attribution

- **Title**: *Preserving Sparsity and Privacy in Straggler-Resilient Distributed Matrix Computations*
- **Author(s)**: Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love, Christopher G. Brinton
- **Copyright**: Copyright © 2023 Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love, Christopher G. Brinton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04331 (`arXiv:2308.04331v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization is verified in Lean 4 (`v4.36.0`, `module` system) using only the standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

It formalizes all compiled mathematical content in `Submission.tex` (`arXiv:2308.04331v1`, stopping at `\end{document}`, together with `\input`ed files `matrixvector_n_6_new.tex`, `bipartite_2.tex`, `matrixvector_opt_n_12.tex`, `num_exp_double.tex`, and `privacy.tex`):

- **Exact mathematical formalization**: all definitions, propositions, lemmas, theorems, corollaries, algorithms, explicit examples, bipartite graph/matching constructions, information-theoretic privacy identities, entrywise sparsity-privacy bounds, worst-case decoding condition numbers, and formalization notes counterexamples and repairs.
- **Numerical experiments boundary**: empirical AWS cluster execution times and measured decoding condition-number benchmarks in Section V (Tables I and II) are experimental measurements rather than mathematical theorems; the formalization verifies the exact analytical parameters, coding weights, LCM block counts, $99\%$-sparsity nonzero entry counts, and approximate leakage monotonicity properties underlying Section V and Figure 4.
- **Source discrepancies**: three discrepancies identified in `arXiv:2308.04331v1` (the omitted $m_0 \ge 1$ side condition and strict inequality case in Eq. (2), the worker $W_4, W_5$ allocation difference between Figure 1 and Algorithm 1, and an intermediate inequality in Appendix A's proof of Claim 1) are documented in `## Formalization Notes` and proved via Lean counterexamples and amended theorems in [Errata.lean](Papers/arxiv_2308_04331/Errata.lean).

## Section-to-Module Mapping

| Source Section / Item | Lean Module | Key Declarations (`Papers.arxiv_2308_04331`) |
|:--- |:--- |:--- |
| Root umbrella export | [Papers/arxiv_2308_04331/](Papers/arxiv_2308_04331/) | Re-exports all six submodules |
| Sec. II: Problem formulation & weight (Definition 1) | [WeightBound.lean](Papers/arxiv_2308_04331/WeightBound.lean) | `blockCol`, `encodedSubmatrix`, `workerSupport`, `submatrixWorkers`, `HasHomogeneousWeight`, `HasBoundedWeight`, `IsStragglerResilient`, `isStragglerResilient_of_submatrix_inv` |
| Sec. III: Prop. 1 & Cor. 1 | [WeightBound.lean](Papers/arxiv_2308_04331/WeightBound.lean) | `optWeight`, `min_weight_lower_bound`, `min_weight_lower_bound_of_homogeneous`, `optWeight_eq_add_one_of_sq_lt`, `ceil_half_le_optWeight_and_le_of_le_sq` |
| Sec. IV-A1 & IV-A2: Complexity & LCM comparisons | [WeightBound.lean](Papers/arxiv_2308_04331/WeightBound.lean), [PrivateScheme.lean](Papers/arxiv_2308_04331/PrivateScheme.lean) | `one_sub_pow_le_mul`, `optWeight_le_min_add_one`, `optWeight_lt_min_add_one_of_sq`, `blockCol_le_lcm`, `lcm_eq_mul_of_coprime`, `blockCol_lt_lcm_of_pos`, `matrixCondNum`, `worstCaseCondNum`, `matrixCondNum_le_worstCaseCondNum` |
| Sec. IV-A: Algorithm 1, Eq. (2), Claim 1, Appendix A | [SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean) | `alg1Support`, `card_alg1Support`, `card_biUnion_W0_ge_of_pos`, `card_biUnion_W1_eq_of_optWeight_le` |
| Sec. IV-A: Lemma 1 & Theorem 1 | [SparseScheme.lean](Papers/arxiv_2308_04331/SparseScheme.lean) | `alg1_hall_condition`, `SupportEdge`, `matrixOfSupport`, `detPolyOfSupport_ne_zero_of_hall`, `alg1_ae_isStragglerResilient_and_homogeneous`, `alg1_schwartzZippel_failure_bound`, `exists_alg1_isStragglerResilient` |
| Sec. IV-B: Algorithm 2 & Corollary 2 | [PrivateScheme.lean](Papers/arxiv_2308_04331/PrivateScheme.lean) | `privateEncodedSubmatrix`, `IsPrivateStragglerResilient`, `augMatrix`, `alg2BaseSupport`, `alg2AugSupport_hall_condition`, `alg2_ae_isPrivateStragglerResilient`, `alg2_schwartzZippel_failure_bound`, `exists_alg2_isPrivateStragglerResilient`, `exists_alg2_isPrivateStragglerResilient_const_one` |
| Sec. IV-B: Privacy leakage & trade-off (Eq. (3)) | [PrivacyLeakage.lean](Papers/arxiv_2308_04331/PrivacyLeakage.lean), [PrivateScheme.lean](Papers/arxiv_2308_04331/PrivateScheme.lean) | `condEntropyRVReal_maskedMatrix`, `mutualInfo_maskedMatrix_eq_sub`, `mutualInfo_maskedMatrix_eq_zero_of_uniform`, `approxJointSparsity`, `approxLeakage`, `approxLeakage_strictAnti`, `privateEncodedSubmatrix_perfect_privacy`, `privateEncodedSubmatrix_entry_prob_ne_zero_le_approxJointSparsity` |
| Examples 1–4, Figures 1–4, Sec. V parameters | [ExamplesAndFigures.lean](Papers/arxiv_2308_04331/ExamplesAndFigures.lean) | `example1Alg1Matrix`, `example1Fig1Matrix`, `example2_union_card`, `fig2BipartiteGraph_hall`, `fig2PerfectMatching_isPerfectMatching`, `alg1Support_eq_fig3Support`, `example3_exists_resilient`, `example4_weight_comparison`, `numExp_system1_params`, `numExp_system2_nonzero_counts`, `privacyPlot_tradeoff_system1`, `privacyPlot_tradeoff_system2` |
| Compiled source discrepancies & repairs | [Errata.lean](Papers/arxiv_2308_04331/Errata.lean), `## Formalization Notes` | `eq_m1_counterexample_m0_zero`, `eq_m1_equality_counterexample_noncontiguous`, `eq_m1_repaired_and_lemma1_m0_zero`, `fig1_ne_alg1_at_w4_w5`, `alg1_and_fig1_both_hall_resilient`, `appendix_claim1_step_counterexample`, `appendix_claim1_repaired_inequality` |

## Building & Verification

```bash
lake build
lake exe runLinter --no-build \
  'Papers.arxiv_2308_04331.WeightBound' \
  'Papers.arxiv_2308_04331.PrivacyLeakage' \
  'Papers.arxiv_2308_04331.SparseScheme' \
  'Papers.arxiv_2308_04331.PrivateScheme' \
  'Papers.arxiv_2308_04331.ExamplesAndFigures' \
  'Papers.arxiv_2308_04331.Errata'
lake exe module-system 'Papers.arxiv_2308_04331'
lake exe axioms --module 'Papers.arxiv_2308_04331'
```
