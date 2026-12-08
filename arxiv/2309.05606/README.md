# Distribution of Colours in Rainbow $H$-Free Colourings (`arXiv:2309.05606v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, intermediate lemma, corollary, and main theorem in Zhuo Wu and Jun Yan, *"Distribution of colours in rainbow $H$-free colourings"* (`arXiv:2309.05606v1`, 2023), verified without `sorry` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom or external megatheorem axioms.

## Source & Attribution

- **Title**: *Distribution of colours in rainbow H-free colourings*
- **Author(s)**: Zhuo Wu, Jun Yan
- **Copyright**: Copyright © 2023 Zhuo Wu, Jun Yan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05606 (`arXiv:2309.05606v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary & Formalization Scope

Given a pattern graph $H$ and a positive integer $k$, $g(H, k) \in \mathbb{N}_\infty$ (`rainbowColorThreshold H k`) is the smallest $N \in \mathbb{N}$ such that for every $n \ge N$ and every $n$-good colour distribution sequence $(e_1, \dots, e_k)$ with $\sum_{i=1}^k e_i = \binom{n}{2}$, the complete graph $K_n$ admits a rainbow-$H$-free $k$-edge-colouring using colour $i$ exactly $e_i$ times (or $\top$ if no such $N$ exists). Setting $H = K_3$ recovers the Gallai colour distribution threshold $g(k) = g(K_3, k)$ (`triangleColorThreshold k`) introduced by Gyárfás, Pálvölgyi, Patkós, and Wales (2020).

All results of `arXiv:2309.05606v1` are formalized inside `namespace Papers.arxiv_2309_05606` (exported via [`Papers/arxiv_2309_05606/`](Papers/arxiv_2309_05606/)), building on Gallai's modular decomposition theorem and the Feffer–Fu–Yan strong Gallai decomposition theorem proved under standard Lean axioms in [`PaperLib/Combinatorics/EdgeColoring/GallaiColoring.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/EdgeColoring/GallaiColoring.lean) and [`PaperLib/Combinatorics/SimpleGraph/GallaiDecomposition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/GallaiDecomposition.lean):

| Paper section & label | Module | Key Lean declarations |
| :--- | :--- | :--- |
| Section 1 (Definitions & `\label{subgraph}`) | [`Defs.lean`](Papers/arxiv_2309_05606/Defs.lean) | `IsNGoodSequence`, `HasColorDistribution`, `IsRainbowFree`, `posDegeneracy`, `rainbowColorThreshold`, `triangleColorThreshold`, `rainbowColorThreshold_mono_colors`, `rainbowColorThreshold_le_of_copy`, `rainbowColorThreshold_le_of_le` |
| Section 1 (`\cite{GPPW}`) | [`DegeneracyTwo.lean`](Papers/arxiv_2309_05606/DegeneracyTwo.lean) | `gppw_theorem` |
| Section 1 & Section 5 | [`Triangle.lean`](Papers/arxiv_2309_05606/Triangle.lean), [`GallaiDecomposition.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SimpleGraph/GallaiDecomposition.lean) | `SimpleGraph.TopEdgeLabeling.exists_strongGallaiPartition`, `triangle_threshold_lower`, `triangle_threshold_explicit_bounds`, `triangle_threshold_theta`, `forall_rainbowColorThreshold_ne_top_iff_not_isAcyclic` |
| Section 1 & Section 2 | [`Trees.lean`](Papers/arxiv_2309_05606/Trees.lean) | `incidentColors`, `smallcolour`, `exists_rainbowCopy_of_isTree`, `tree2`, `tree1`, `tree1_of_posDegeneracy_eq_one` |
| Section 1 & Section 3 | [`MinDegreeThree.lean`](Papers/arxiv_2309_05606/MinDegreeThree.lean) | `linear_lower_bound`, `general_lower`, `general_lower_real`, `exists_rainbowFree_of_three_le_minDegree`, `degen3_bounds` |
| Section 1 & Section 4 | [`StandardColoring.lean`](Papers/arxiv_2309_05606/StandardColoring.lean), [`DegeneracyTwo.lean`](Papers/arxiv_2309_05606/DegeneracyTwo.lean), [`Triangle.lean`](Papers/arxiv_2309_05606/Triangle.lean) | `ColoringState`, `StandardStep`, `SimpleStep`, `IsStandardColoring`, `isRainbowFree_of_isStandardColoring`, `sum_card_parts_choose_two_eq`, `exists_simpleStep_of_two_mul_le`, `exists_simpleSteps_of_cushion`, `exists_consecutive_standardSteps`, `degen2_threshold_upper`, `degen2_bounds` |

## Formalization Notes

- In Section 2 (`\label{tree2}` and `\label{smallcolour}`), the condition $n \ge 2$ noted in `main.tex:122` ($\frac{1}{D}\binom{n}{2} \ge 1$) is included explicitly so $E(K_n)$ is nonempty.
- In Section 3, `[Nonempty W]` ($m \ge 1$) is included to avoid division by $0^3$ on the empty vertex type, and in `\label{lemma:linearlowerbound}` the redundant hypothesis `IsNGoodSequence n k e` is omitted since `HasColorDistribution c e` already entails $\sum_{i=1}^k e_i = \binom{n}{2}$.
- One minor size-condition note on Lemma `\label{cr}` (`main.tex:324–326`, replacing $t m < n$ with $(m + 1) t \le n$ when $\sum_{i=1}^k e_i$ is unconstrained from above, verified sharp by `cr_strict_ineq_counterexample`) is documented in [Formalization Notes](#formalization-notes); all downstream uses in Section 4 satisfy $\sum_{i \in J} e_i \le \binom{n}{2}$ and are unaffected.

1. **Consecutive standard colouring steps (`main.tex`, Section 4, Lemma `\label{cr}`, lines 324–329; formalized in [`Papers/arxiv_2309_05606/StandardColoring.lean`](Papers/arxiv_2309_05606/StandardColoring.lean))**
   - **Statement note**: In `arXiv:2309.05606v1` (`main.tex:324–326`), Lemma `\label{cr}` assumes $n, m, t, k \ge 1$ and $e_1, \dots, e_k \ge 0$ with $n > t m$ and $\sum_{i=1}^k e_i > t n (m + k)$, and concludes that $m$ consecutive standard colouring steps of size $t$ can be performed on $K_n$. Under the Section 4 definition of a standard colouring step (`main.tex:236–240`), splitting a complete graph of order $N$ with step size $t$ requires $1 \le t \le \lfloor N / 2 \rfloor$, and the standing hypothesis in that definition imposes only the lower bound $\sum_{i=1}^k e_i \ge \binom{n}{2}$ (`main.tex:236, 246`). At the $m$-th step of Lemma `\label{cr}`, the remaining complete graph has order $n - (m - 1) t$, so $t \le \lfloor (n - (m - 1) t) / 2 \rfloor$ requires $(m + 1) t \le n$ rather than $t m < n$ when $\sum_{i=1}^k e_i$ is unconstrained from above.
   - **Counterexample**: Taking $(n, m, t, k) = (3, 1, 2, 1)$ and $e = (13)$ satisfies $n, m, t, k \ge 1$, $\sum_{i=1}^k e_i = 13 \ge \binom{3}{2}$, $n = 3 > 2 = t m$, and $\sum_{i=1}^k e_i = 13 > 12 = t n (m + k)$, yet $\lfloor n / 2 \rfloor = 1 < 2 = t$, so no standard colouring step of size $2$ exists on $K_3$. This is verified on the `ColoringState` carrier in `Papers.arxiv_2309_05606.cr_strict_ineq_counterexample` (`StandardColoring.lean`).
   - **Resolution and downstream impact**: `Papers.arxiv_2309_05606.exists_consecutive_standardSteps` (and its subset-restricted generalization `exists_consecutive_standardStepsOn`) replaces $t m < n$ with the sharp size condition $(m + 1) t \le n$. None of the paper's downstream results are affected: in every application of Lemma `\label{cr}` in Section 4 (`main.tex:363, 379–380`), the active colour quotas satisfy $\sum_{i \in J} e_i \le \binom{n}{2} < n^2 / 2$, so $t n (m + |J|) < \sum_{i \in J} e_i$ automatically implies $2 t (m + |J|) < n$ and hence $(m + 1) t < n$.
