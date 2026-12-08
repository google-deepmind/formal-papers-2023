# Linear Eulerian Extensions of Inhomogeneous Random Graphs (`arxiv-2305.07137`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ghurumuruhan Ganesan, *Linear Eulerian Extensions of Inhomogenous Random Graphs* (`arXiv:2305.07137v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Linear Eulerian Extensions of Inhomogenous Random Graphs*
- **Author**: Ghurumuruhan Ganesan (IISER Bhopal)
- **Copyright**: Copyright © 2023 Ghurumuruhan Ganesan
- **Source**: <https://arxiv.org/abs/2305.07137> (`arXiv:2305.07137v1`, submitted 2023-05-11, `math.PR`; LaTeX source in `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided under CC BY 4.0 without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2305_07137/`, `Papers/arxiv_2305_07137/*.lean`, and `Papers/arxiv_2305_07137/README.md`) is an AI-generated formalization adapted from `arXiv:2305.07137v1`, translating and formally proving the mathematical definitions, constructions, and theorems in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Foundations

- Every definition, construction, example calculation, intermediate reduction, and main theorem in `main.tex` (Section 2, Theorem 1) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.
- Reusable graph-theoretic Eulerian extension foundations and inhomogeneous random graph concentration inequalities are formalized in `PaperLib/Combinatorics/SimpleGraph/EulerianExtension.lean` and `PaperLib/Probability/Combinatorics/BinomialRandomGraph/InhomogeneousConcentration.lean`.
- Three statement discrepancies in the preprint (Equations `(2.6)` and `(2.14)` and the example connectivity claim on line 355 of `main.tex`) are documented with formal counterexamples and sharp amended statements in `## Formalization Notes`.

## Module Map

| Module | Contents & Key Declarations (`Papers.arxiv_2305_07137.*`) |
|:--- |:--- |
| [`Papers/arxiv_2305_07137/`](Papers/arxiv_2305_07137/) | Public umbrella re-exporting all four paper modules |
| [`Papers/arxiv_2305_07137/Defs.lean`](Papers/arxiv_2305_07137/Defs.lean) | Average vertex-degree probabilities (`inhomogeneousAvgProb`, `alphaLow`, `alphaUp`) and global edge density (`alphaEdge`), degree-density identities (`sum_inhomogeneousAvgProb_eq_mul_alphaEdge`), sandwich inequalities (`alphaLow_le_alphaEdge`, `alphaEdge_le_alphaUp`), minimum order `65 ≤ n` (`sixty_five_le_of_alpha_cond`), deterministic probability-`1` core graph (`supportOneGraph`), and multiplicative Chernoff bounds (`iIndepFun_measureReal_abs_sum_sub_ge_le_two_mul_exp_div_four`) with counterexamples (`not_twoSided_bernoulli_chernoff_without_two_of_odd`) |
| [`Papers/arxiv_2305_07137/GraphReduction.lean`](Papers/arxiv_2305_07137/GraphReduction.lean) | Lower bound `t(G) ≤ N_ext(G)` (`halfOddDegreeCount_le_eulerianExtensionNumber`), two-phase odd-degree clique reduction `G ↦ G_mod` (`exists_nonAdj_odd_pairing`, `exists_commonNonAdj_clique_reduction`), iterative `3`-edge complement-path augmentation (`exists_threeEdgePath_step`, `exists_isEulerianExtension_of_good_bounds`), and the connected `13`-vertex forced counterexample `maxDegreeCounterexampleGraph` (`maxDegreeCounterexampleGraph_connected`, `not_maxDegree_gMod_le_add_one`, `forall_stepB_not_maxDegree_le_add_one`) |
| [`Papers/arxiv_2305_07137/Example.lean`](Papers/arxiv_2305_07137/Example.lean) | Section 2 explicit inhomogeneous random graph family (`exampleBlockSize`, `exampleEdgeProb`), last-vertex degree sum (`sum_exampleEdgeProb_last`, Equation `(2.4)`), clause-conflict refutation (`not_exists_edgeProb_cycle_and_last`), exact disconnection probability `(1 - a)^(n - 1)` (`inhomogeneousRandomMeasure_real_not_connected_exampleEdgeProb_eq`), asymptotic limits (`exampleEdgeProb_eventually_alphaUp_eq`, `tendsto_alphaLow_exampleEdgeProb`, `tendsto_alphaEdge_exampleEdgeProb`), Condition `(2.2)` verification (`exampleEdgeProb_eventually_satisfies_alpha_cond`), and concrete sparse and dense-regime finite witnesses (`exists_exampleEdgeProb_satisfies_alpha_cond`, `exists_exampleEdgeProb_satisfies_case_high_alphaUp`) |
| [`Papers/arxiv_2305_07137/MainTheorem.lean`](Papers/arxiv_2305_07137/MainTheorem.lean) | Small-maximum-degree regime (`linear_eulerianExtension_case_low_alphaUp`), dense regime (`linear_eulerianExtension_case_high_alphaUp`), Main Theorem 1 (`linear_eulerianExtension_inhomogeneousRandomGraph`), and Section 2 example instantiation (`exampleEdgeProb_linear_eulerianExtension`) |

## Formalization Notes

This section records three statement discrepancies identified during the Lean 4 formalization of Ghurumuruhan Ganesan, *Linear Eulerian Extensions of Inhomogenous Random Graphs* (`arXiv:2305.07137v1`, `main.tex`). None of the three affects the validity of Main Theorem 1 (formalized as `Papers.arxiv_2305_07137.linear_eulerianExtension_inhomogeneousRandomGraph`).

### 1. Missing Factor of `2` in the Two-Sided Multiplicative Chernoff Bound — Equation `(2.6)`

- **Source location**: `main.tex`, lines 369–373, Equation `(2.6)`.
- **Preprint statement**: For independent Bernoulli random variables $X_1, \ldots, X_m$ with $T_m := \sum_{j=1}^m X_j$, $\mu_m = \mathbb{E} T_m$, and $0 < \epsilon \le \frac{1}{2}$, Equation `(2.6)` writes
  $$\mathbb{P}\!\left(\lvert T_m - \mu_m \rvert \ge \epsilon \mu_m\right) \le \exp\!\left(-\frac{\epsilon^2}{4}\mu_m\right),$$
  citing Corollary A.1.14 of Alon and Spencer (2008).
- **Note**: Corollary A.1.14 of Alon and Spencer (2008) has a leading factor of $2$ on the right-hand side ($2 \exp(-\epsilon^2 \mu_m / 4)$) because it combines upper and lower tail bounds. Without the factor of $2$, Equation `(2.6)` is false for every odd integer $m \ge 1$ when $X_1, \ldots, X_m$ are i.i.d. $\mathrm{Bernoulli}(1/2)$ and $\epsilon = \min(1/2, 1/m)$ (so $0 < \epsilon \le 1/2$): then $\mu_m = m/2$, $\epsilon \mu_m \le 1/2$, and every integer-valued outcome satisfies $\lvert T_m - \mu_m \rvert \ge 1/2 \ge \epsilon \mu_m$, so $\mathbb{P}(\lvert T_m - \mu_m \rvert \ge \epsilon \mu_m) = 1 > \exp(-\epsilon^2 \mu_m / 4)$ (in particular, for every odd $m \ge 3$, $\epsilon = 1/m$ and the right-hand side is $\exp(-1/(8m))$).
- **Formal counterexample & resolution**:
  - `Papers.arxiv_2305_07137.not_twoSided_bernoulli_chernoff_without_two_of_odd` (in `Papers/arxiv_2305_07137/Defs.lean`) constructs the explicit counterexample on `Fin m → ℕ` for every odd `m` (specialized at `m = 3` in `not_twoSided_bernoulli_chernoff_without_two_fin_three`).
  - `Papers.arxiv_2305_07137.iIndepFun_measureReal_sum_sub_ge_le_exp_div_four` and `iIndepFun_measureReal_sum_sub_le_neg_le_exp_div_four` establish the sharp one-sided bounds $\le \exp(-\epsilon^2 \mu_s / 4)$, and `iIndepFun_measureReal_abs_sum_sub_ge_le_two_mul_exp_div_four` establishes the sharp two-sided bound $\le 2 \exp(-\epsilon^2 \mu_s / 4)$. Every application in the proof of Theorem 1 uses only a single tail (lower tail in Case 1, upper tail in Case 2), where the prefactor is $1$.

---

### 2. Maximum-Degree Bound for $G_{\mathrm{mod}}$ — Equation `(2.14)`

- **Source location**: `main.tex`, lines 430–434, Equation `(2.14)`.
- **Preprint statement**: After greedily pairing non-adjacent odd-degree vertices of $G$ into an unmarked odd-degree clique $\{a_i\}_{1 \le i \le 2s}$ and then iteratively routing pairs $\{a_i, a_j\}$ with a common non-neighbour $z \notin \{a_i\}$ in $G$ via the two edges $(a_i, z), (a_j, z)$ to form $G_{\mathrm{mod}}$, Equation `(2.14)` states
  $$\Delta(G_{\mathrm{mod}}) \le \Delta(G) + 1 \quad \text{and} \quad m(G_{\mathrm{mod}}) \le m(G) + 2n.$$
- **Note**: In the first greedy phase, each vertex receives at most one added edge, increasing its degree by at most $1$. In the second phase, however, a single vertex $z \notin \{a_i\}$ may serve as a common non-neighbour for $k \ge 2$ disjoint clique pairs, acquiring $2k \ge 4$ incident edges in $G_{\mathrm{mod}}$. Hence $\Delta(G_{\mathrm{mod}})$ can exceed $\Delta(G) + 1$.
- **Formal counterexample & resolution**:
  - `Papers.arxiv_2305_07137.maxDegreeCounterexampleGraph`, `maxDegreeCounterexampleGraph_connected`, `maxDegreeCounterexampleGraph_commonNonAdj_iff`, `not_maxDegree_gMod_le_add_one`, and `forall_stepB_not_maxDegree_le_add_one` (in `Papers/arxiv_2305_07137/GraphReduction.lean`) exhibit a **connected** $13$-vertex graph $G$ on `Fin 13` (satisfying the standing connectivity hypothesis $E_{\mathrm{con}}$ of line 426) consisting of a $K_4$ clique $A = \{0, 1, 2, 3\}$, eight intermediate vertices $W = \{4, \ldots, 11\}$ where each $w \in W$ is adjacent to vertex $12$ and to the three vertices of $A \setminus \{(w - 4)/2\}$, and vertex $12$ adjacent to all of $W$. Its degrees are $9$ on $A$, $4$ on $W$, and $8$ at $12$, so $\Delta(G) = 9$ and its odd-degree vertex set is already the clique $A$ (forcing Step A to add zero edges). Moreover, vertex $12$ is the **unique** common non-neighbour of every distinct pair in $A$, so **every** valid Step B execution is forced to adjoin all four edges $\{s(0, 12), s(1, 12), s(2, 12), s(3, 12)\}$, yielding $U = \emptyset$ and $\deg_{G_{\mathrm{mod}}}(12) = 12 > 10 = \Delta(G) + 1$.
  - The remainder of the proof of Theorem 1 (Equations `(2.15)`–`(2.18)`) never uses $\Delta(G_{\mathrm{mod}}) \le \Delta(G) + 1$: it requires only that the remaining odd-degree clique $\mathcal{U}$ has the exact same degrees in $G_{\mathrm{mod}}$ as in $G$ (since vertices in $\mathcal{U}$ were never marked) and that $\lvert E(G_{\mathrm{mod}}) \setminus E(G) \rvert \le 2 t(G) \le n$, both of which are proved in `Papers.arxiv_2305_07137.exists_commonNonAdj_clique_reduction`.

---

### 3. Connectivity and Disconnection Probability in the Section 2 Example

- **Source location**: `main.tex`, lines 342–357 (specifically line 355).
- **Preprint statement**: In the explicit example on $\{1, \ldots, n\}$ with constants $0 < b < a < 1$, edge probabilities are defined by $p(u, v) = 1$ for $1 \le u < v \le n / \log n$ or edges of the cycle $(1, 2, \ldots, n, 1)$, $p(u, v) = 0$ for $n / \log n + 1 \le u < v \le 2n / \log n$, $p(n, v) = a$ for all $1 \le v \le n - 1$, and $p(e) = b$ otherwise. Line 355 states that "by definition, the cycle $(1, 2, \ldots, n, 1)$ on $n$ vertices is a subgraph of $G$ almost surely and so $G$ is connected with probability one" (i.e. $\mathbb{P}(E_{\mathrm{disc}}) = 0$).
- **Note**: For every $n \ge 3$ and $a < 1$, the cycle clause ($p(1, n) = p(n - 1, n) = 1$) and the last-vertex clause ($p(n, v) = a$ for every $1 \le v \le n - 1$, used for Equation `(2.4)`) conflict on the edges $(1, n)$ and $(n - 1, n)$ (`not_exists_edgeProb_cycle_and_last`). Giving precedence to $p(n, v) = a$ so that Equation `(2.4)` holds verbatim overrides the two cycle edges incident to vertex $n$; consequently, only the path $(1, 2, \ldots, n - 1)$ on the first $n - 1$ vertices has probability $1$, whereas vertex $n$ is isolated with probability $(1 - a)^{n - 1} > 0$. Thus $\mathbb{P}(E_{\mathrm{disc}}) = (1 - a)^{n - 1} > 0$ (decaying exponentially in $n$, rather than vanishing identically).
- **Formal verification & resolution**:
  - `Papers.arxiv_2305_07137.not_exists_edgeProb_cycle_and_last` (in `Papers/arxiv_2305_07137/Example.lean`) proves that for every $n \ge 3$ and $a < 1$, no assignment $p : \mathrm{Sym}^2(\mathrm{Fin}\, n) \to [0, 1]$ can satisfy both the cycle-edge clause and the all-incident-$a$ clause simultaneously.
  - `Papers.arxiv_2305_07137.connected_of_inhomogeneousWeight_exampleEdgeProb_pos` (in `Papers/arxiv_2305_07137/Example.lean`) proves that every realization of positive probability weight is connected whenever vertex `n - 1` (`Fin n`, corresponding to vertex $n$) is non-isolated.
  - `Papers.arxiv_2305_07137.inhomogeneousRandomMeasure_real_not_connected_exampleEdgeProb_eq` and `inhomogeneousRandomMeasure_real_not_connected_exampleEdgeProb_pos` prove the exact identity $\mathbb{P}(E_{\mathrm{disc}}) = (1 - a)^{n - 1} > 0$.
  - `Papers.arxiv_2305_07137.exampleEdgeProb_linear_eulerianExtension` (in `Papers/arxiv_2305_07137/MainTheorem.lean`) establishes the Section 2 example conclusion with the exact bound $\mathbb{P}(N_{\mathrm{ext}}(G) \le 3 t(G)) \ge 1 - \exp(-D(\log n)^2) - (1 - a)^{n - 1} \to 1$ as $n \to \infty$.
