# Spectral extrema of graphs with bounded clique number and matching number (`arXiv:2302.04695v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hongyu Wang, Xinmin Hou, and Yue Ma, *Spectral extrema of graphs with bounded clique number and matching number* (`arXiv:2302.04695v1`).

## Source & Attribution

- **Title**: *Spectral extrema of graphs with bounded clique number and matching number*
- **Author(s)**: Hongyu Wang, Xinmin Hou, Yue Ma
- **Copyright**: Copyright © 2023 Hongyu Wang, Xinmin Hou, Yue Ma (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04695v1 (`arXiv:2302.04695v1`); DOI: https://doi.org/10.1016/j.laa.2023.03.026; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions and theorems live inside `namespace Papers.arxiv_2302_04695` and build on canonical `Mathlib` and `PaperLib` `SimpleGraph` and spectral graph theory APIs.
- Every theorem is proved strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero imported external megatheorems and zero open-conjecture axioms.
- Every formalizable compiled theorem, lemma, proposition, and claim in `main.tex` is formalized. One small-order hypothesis omission in Lemma 2.1 (Tutte–Berge characterization, missing $s \le |V(G)|$) is documented with a counterexample and repaired in [Formalization Notes](#formalization-notes); all downstream results hold unconditionally as stated in the paper.

## Main Results

- **Theorem 1.1 (Alon–Frankl)** — `Papers.arxiv_2302_04695.alon_frankl_ex`:
  for `2 ≤ k` and `2 * s + 1 ≤ n`,
  `exCliqueMatching n k s = max (turanNumber (2 * s + 1) k) (extremalGraph k n s).edgeFinset.card`.
- **Theorem 1.2 (Main Theorem)** — `Papers.arxiv_2302_04695.spex_clique_matching_eq`:
  for `2 ≤ k` and `4 * s ^ 2 + 9 * s ≤ n` (including `s = 0`),
  `spexCliqueMatching n k s = (extremalGraph k n s).adjSpectralRadius`,
  together with a non-vacuous joint witness `spex_clique_matching_nonvacuous` (`k = 2`, `s = 1`, `n = 13`).

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_04695/` | Root export module re-exporting the seven paper modules. |
| `Papers/arxiv_2302_04695/Defs.lean` | `{K_{k+1}, M_{s+1}}`-free predicates (`IsMatchingFree`, `IsForbiddenFree`), `exCliqueMatching`, `spexCliqueMatching`, `extremalGraph` ($G_k(n, s) = T_{k-1}(s) \vee \overline{K_{n-s}}$) and its multipartite isomorphism, `setSwitch`, and `vertexSwitch`. |
| `Papers/arxiv_2302_04695/Preliminaries.lean` | Non-cut vertex removal, `OddComponentPartition`, sharp Lemma 2.1 (`isMatchingFree_succ_iff_exists_oddComponentPartition`) and counterexample `lemma2_1_counterexample_small_n`, Lemma 2.4 (`equitable_quotient_spectralRadius`), and Proposition 2.5 (`setSwitch_adjSpectralRadius_ge_or`) plus simultaneous subset switching. |
| `Papers/arxiv_2302_04695/Multipartite.lean` | Lemma 2.2 (Esser–Harary characteristic polynomial and greatest-root characterization), Lemma 2.3 (`adjSpectralRadius_completeMultipartiteGraphFin_lt_balance`, including empty parts), spectral extremality of `extremalGraph`, and the `√(n - s)` Rayleigh lower bound. |
| `Papers/arxiv_2302_04695/ClaimThree.lean` | Comparison graph `tildeGraph`, quotient matrix `tildeQuotientMatrix`, rank-one characteristic polynomial factorization, `b = 0` case, and Claim 3 (`tildeGraph_adjSpectralRadius_lt_extremalGraph`). |
| `Papers/arxiv_2302_04695/AlonFrankl.lean` | Proof of Alon–Frankl's Theorem 1.1 (`alon_frankl_ex`) from edge counting and Tutte–Berge parity switching. |
| `Papers/arxiv_2302_04695/SpectralSwitching.lean` | Extremal selection (`exists_optimal_spectral_partition`), Claim 1 (`claim1_same_neighbor_of_optimal`), Claim 2 (`claim2_at_most_one_non_singleton_of_optimal`), and barrier class decomposition (`exists_barrierClasses_of_claim1`). |
| `Papers/arxiv_2302_04695/MainTheorem.lean` | Section 3 Cases 1 and 2 (including `b = 0` and the `ℓ = k` miss-part switch), Theorem 1.2 (`spex_clique_matching_eq`), and `spex_clique_matching_nonvacuous`. |

## Formalization Notes

- **Lemma 2.3 empty-part case**: The paper's proof of Lemma 2.3 (balancing complete multipartite graphs) implicitly treats all parts as nonempty (`n_j ≥ 1`). The statement remains valid when `p j = 0`, proved in `adjSpectralRadius_completeMultipartiteGraphFin_lt_balance` by strict subgraph monotonicity after moving a vertex into the empty part.
- **Section 3 Case 2 boundary details**: The paper assumes `b ≥ 1` (`ℓ ≥ 1`) and asserts that when `ℓ = k`, `A` misses `B_k` directly; `MainTheorem.lean` explicitly handles `ℓ = 0` (`b = 0`, `tildeGraph_empty_adjSpectralRadius_lt_extremalGraph`) and switches `A` onto the minimum-Perron-weight missing class `B_{j₀}` when `ℓ = k` (`switchMissGraph`).
- **Threshold in Section 4**: Section 4 (Concluding Remarks) writes $n > 4s^2 + 9s$ informally, whereas Theorem 1.2 (`main.tex:97`) states $n \ge 4s^2 + 9s$; `spex_clique_matching_eq` proves the full $n \ge 4s^2 + 9s$ range including $s = 0$.

### 1. Lemma 2.1 (`main.tex:106-111`)

- **Source statement**: Lemma 2.1 of `arXiv:2302.04695v1` states without any order constraint that a finite graph $G$ is $M_{s+1}$-free if and only if there exists $B \subset V(G)$ such that all components $G_1, \ldots, G_m$ of $G - B$ are odd and
  $$|B| + \sum_{i=1}^{m} \frac{|V(G_i)| - 1}{2} = s.$$
- **Discrepancy**: Because $|B| + \sum_{i=1}^m (|V(G_i)| - 1)/2 \le |B| + \sum_{i=1}^m |V(G_i)| = |V(G)|$, no such partition can exist when $s > |V(G)|$, even though every graph on $|V(G)| < s$ vertices is vacuously $M_{s+1}$-free. (The equality $|B| + \sum_{i=1}^m (|V(G_i)| - 1)/2 = s$ matches the Tutte–Berge characterization when the matching number equals $s$, which forces $2s \le |V(G)|$, rather than merely $\nu(G) \le s$.)
- **Counterexample in Lean**: `Papers.arxiv_2302_04695.lemma2_1_counterexample_small_n` (`Papers/arxiv_2302_04695/Preliminaries.lean`), proved under standard Lean axioms, constructs the 1-vertex empty graph `(⊥ : SimpleGraph (Fin 1))` with `s = 2`, which is `M_3`-free (`IsMatchingFree (⊥ : SimpleGraph (Fin 1)) (2 + 1)`) while admitting no `OddComponentPartition` with `B.card + ∑ i, ((A i).card - 1) / 2 = 2`.
- **Sharp repair and downstream impact**: `Papers.arxiv_2302_04695.isMatchingFree_succ_iff_exists_oddComponentPartition` proves the exact equivalence under the sharp hypothesis `s ≤ Fintype.card V` (when `s ≤ |V|`, the gap between $\nu(G)$ and $s$ is filled by moving singleton components and pairs of non-cut vertices from larger odd components into $B$). Since every downstream application satisfies $s \le n$ (`n ≥ 2s + 1` in Theorem 1.1 and `n ≥ 4s^2 + 9s` in Theorem 1.2), all downstream theorems (`alon_frankl_ex`, `spex_clique_matching_eq`) hold unconditionally as stated.
