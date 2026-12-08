# Edge Constrained Eulerian Extensions (`arXiv:2301.05383v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ghurumuruhan Ganesan, *"Edge Constrained Eulerian Extensions"* (`arXiv:2301.05383v1`).

## Source & Attribution

- **Title**: *Edge Constrained Eulerian Extensions*
- **Author**: Ghurumuruhan Ganesan (IISER Bhopal)
- **Copyright**: Copyright © 2023 Ghurumuruhan Ganesan (retained under CC BY 4.0)
- **Source**: <https://arxiv.org/abs/2301.05383> (formalized version: `arXiv:2301.05383v1`, submitted 12 January 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — <https://creativecommons.org/licenses/by/4.0/> (full legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original paper is provided on an "as-is" and "as-available" basis without warranties or representations of any kind, as set forth in Section 5 of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2301_05383/` and `Papers/arxiv_2301_05383/*.lean`) and companion documentation (`README.md`) constitute an AI-generated formalization adapted from the `arXiv:2301.05383v1` preprint by translating and formalizing its mathematical definitions, theorem statements, and proofs in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope & Foundations

Every formalizable definition, characterization, main theorem, and appendix concentration inequality in `arXiv:2301.05383v1` is formalized inside `namespace Papers.arxiv_2301_05383` and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorem axioms, and zero unproven conjecture assumptions:

1. **Eulerian circuits, Eulerian extensions, and $m$-Eulerian extendability**:
   - Models undirected loopless simple graphs on canonical `SimpleGraph V` carriers, defining Eulerian circuits (`Papers.arxiv_2301_05383.IsEulerianCircuit`), Eulerian simple graphs (`Papers.arxiv_2301_05383.IsEulerian`), spanning Eulerian extensions (`Papers.arxiv_2301_05383.IsEulerianExtension`), and edge-constrained $m$-Eulerian extendability (`Papers.arxiv_2301_05383.IsEulerianExtendable`, Definition 1).
   - Establishes the degree-parity characterizations for finite Eulerian graphs and spanning extensions of connected graphs (`Papers.arxiv_2301_05383.isEulerian_iff_connected_and_even_degree_of_forall_not_isIsolated`, `Papers.arxiv_2301_05383.isEulerian_iff_even_degree_of_connected`, `Papers.arxiv_2301_05383.isEulerianExtension_iff_le_and_even_degree_of_connected`, `Papers.arxiv_2301_05383.isEulerianExtendable_iff_exists_even_degree_of_connected`), together with concrete positive and negative benchmarks on `cycleGraph n`, `pathGraph 4` ($P_4$), and `⊤ : SimpleGraph (Fin 4)` ($K_4$).
2. **Stage A odd-degree matching reduction and Stage B trail augmentation (Theorem 1)**:
   - Proves `Papers.arxiv_2301_05383.exists_odd_reduction` (maximal non-edge matching of odd-degree vertices leaving a paired odd-degree clique of size $2z'$ satisfying $z'(2z' - 1) \le |E(G)|$, plus the zero-clique and even-degree cases) and `Papers.arxiv_2301_05383.sum_quot_rem_partition` in `OddReduction.lean`.
   - Proves `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable` (over arbitrary finite vertex types `V` with `Fintype.card V = n`) and `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable_fin` (over `SimpleGraph (Fin n)`): for every $\alpha, \beta \in (0, 1)$ with $\beta + 40\alpha^2 < 1/2$, there exists $N = N(\alpha, \beta) \ge 1$ such that for all $n \ge N$, every integer $m$ with $2n \le m \le \alpha n^{3/2}$, and every connected $n$-vertex simple graph $G$ satisfying $\Delta(G) \le \beta n$ and $|E(G)| \le m - n$, $G$ admits a spanning Eulerian extension $H$ with $|E(H)| = m$. The Stage B walk construction is carried out via deterministic minimum-added-degree edge-disjoint trail augmentation, which yields the sharper degree-threshold theorem `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable_of_lt_half` holding for all $\alpha > 0$ and $\beta \in (0, 1/2)$, together with an explicit infinite-family joint-satisfiability witness `Papers.arxiv_2301_05383.exists_pathGraph_three_mul_isEulerianExtendable` on `pathGraph n` with $m = 3n$ at $\alpha = 1/20$, $\beta = 1/4$.
3. **Heterogeneous Bernoulli multiplicative Chernoff bounds (Appendix)**:
   - Proves Alon–Spencer Corollary A.1.14 (`Papers.arxiv_2301_05383.measureReal_abs_bernoulli_sum_sub_ge_le_two_mul_exp`): for mutually independent heterogeneous Bernoulli random variables $Z_1, \dots, Z_t$ satisfying $\mathbb{P}(Z_i = 1) = p_i = 1 - \mathbb{P}(Z_i = 0)$ with $W_t = \sum_{i=1}^t Z_i$ and $\mu_t = \mathbb{E}W_t$, for every $0 < \varepsilon < 1/2$,
     $$\mathbb{P}(\lvert W_t - \mu_t \rvert \ge \varepsilon \mu_t) \le 2 \exp\!\left(-\frac{\varepsilon^2}{4}\mu_t\right),$$
     together with general $[0, 1]$-sum bounds, upper-tail $2\mu$ and $100 \log n$ Chernoff estimates, and a heterogeneous Bernoulli product-space witness (`Papers.arxiv_2301_05383.exists_heterogeneous_bernoulli_sum_deviation_witness`).

## Section-to-Module Mapping

| Source section (`ICMC_127_svproc.tex`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction) | — | Introductory literature survey (no formal definitions or theorems) |
| Section 2 (Edge Constrained Eulerian Extensions), Preliminaries & Definition 1 | `Papers/arxiv_2301_05383/Defs.lean` | `Papers.arxiv_2301_05383.IsEulerianCircuit`, `Papers.arxiv_2301_05383.IsEulerian`, `Papers.arxiv_2301_05383.IsEulerianExtension`, `Papers.arxiv_2301_05383.IsEulerianExtendable`, `Papers.arxiv_2301_05383.isEulerian_iff_even_degree_of_connected`, `Papers.arxiv_2301_05383.isEulerianExtendable_iff_exists_even_degree_of_connected`, `Papers.arxiv_2301_05383.isEulerian_cycleGraph`, `Papers.arxiv_2301_05383.isEulerianExtendable_pathGraph_four`, `Papers.arxiv_2301_05383.not_isEulerianExtendable_top_fin_four` |
| Section 2, Proof of Theorem 1, Stage A (bounds (2.3), partition (2.4), clique bound (2.26)) | `Papers/arxiv_2301_05383/OddReduction.lean` | `Papers.arxiv_2301_05383.exists_odd_reduction`, `Papers.arxiv_2301_05383.sum_quot_rem_partition` |
| Section 2, Theorem 1 (edge range (2.1), degree/sparsity conditions (2.2)) | `Papers/arxiv_2301_05383/EulerianExtension.lean` | `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable`, `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable_fin`, `Papers.arxiv_2301_05383.exists_threshold_isEulerianExtendable_of_lt_half`, `Papers.arxiv_2301_05383.exists_pathGraph_three_mul_isEulerianExtendable` |
| Appendix, concentration inequality (A.1) & Section 2 deviation estimates (2.6)–(2.8) | `Papers/arxiv_2301_05383/Concentration.lean` | `Papers.arxiv_2301_05383.measureReal_abs_bernoulli_sum_sub_ge_le_two_mul_exp`, `Papers.arxiv_2301_05383.measureReal_abs_sum_sub_ge_mul_le_two_mul_exp`, `Papers.arxiv_2301_05383.measureReal_sum_ge_two_mul_le_two_mul_exp`, `Papers.arxiv_2301_05383.measureReal_sum_ge_max_two_mul_hundred_log_le`, `Papers.arxiv_2301_05383.exists_heterogeneous_bernoulli_sum_deviation_witness` |
| Top-level paper umbrella | `Papers/arxiv_2301_05383/` | Re-exports `Defs`, `OddReduction`, `EulerianExtension`, and `Concentration` |
