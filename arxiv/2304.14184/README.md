# Compact Distance Oracles with Large Sensitivity and Low Stretch (`arXiv:2304.14184`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of every numbered theorem, lemma, and
corollary of *Compact Distance Oracles with Large Sensitivity and Low Stretch* (`arXiv:2304.14184`),
proved unconditionally under standard Lean axioms with zero megatheorem axioms.

## Source & Attribution

- **Title**: *Compact Distance Oracles with Large Sensitivity and Low Stretch*
- **Author(s)**: Davide Bilò, Keerti Choudhary, Sarel Cohen, Tobias Friedrich, Simon Krogmann, Martin Schirneck
- **Copyright**: Copyright © 2023 Davide Bilò, Keerti Choudhary, Sarel Cohen, Tobias Friedrich, Simon Krogmann, Martin Schirneck (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14184 (`arXiv:2304.14184v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results

All seven numbered claims in `main.tex` are formalized under
`namespace Papers.arxiv_2304_14184` and exported by `Papers/arxiv_2304_14184/`:

| Paper Item (`main.tex`) | Lean Declaration | Module | Summary |
| :--- | :--- | :--- | :--- |
| Lemma 1 (`lem:spanner_proxy`, L584–591) | `lemma_spanner_proxy` | `Defs.lean` | Compatible spanner proxy inequality $d(s, t, F) \le D_i(s, t) \le (2k - 1) d_{G_i}(s, t)$ when $F \cap E(S_i) = \emptyset$. |
| Lemma 2 (`lem:derand_pivots`, L768–783) | `lemma_derand_pivots` | `Pivots.lean` | Deterministic greedy pivot set $B$ of size $\widetilde{O}(fn/L)$ hitting a replacement path whenever all replacement paths have $\ge L/2$ edges, with exact $O(|\mathcal{G}| |B|^2)$ pivot distance table. |
| Theorem 1 (`thm:small_diameter`, L378–393) | `theorem_small_diameter` | `SmallDiameter.lean` | Part 1 (randomized, $D \ge 1$) and Part 2 (deterministic, $D \ge 2$) $(2k-1)$-stretch $f(n)$-DSOs for hop diameter $D$, $m = \Omega(n)$, and $f(n) = o(\log n / \log \log n)$. |
| Corollary 1 (`cor:polylog_diameter`, L397–402) | `corollary_polylog_diameter` | `SmallDiameter.lean` | Deterministic $(2k-1)$-stretch $f(n)$-DSO for polylogarithmic hop diameter $D \le C_D (\log n)^d$ with space $k n^{1 + 1/k + \varepsilon}$, preprocessing $k m n^{1/k + \varepsilon}$, and $\widetilde{O}(1)$ query time. |
| Lemma 4 (`lem:spanner_for_pivots`, L903–909) | `lemma_spanner_for_pivots` | `PivotSpanner.lean` | Auxiliary pivot-spanner graph $H^F$ satisfies $d(s, t, F) \le d_{H^F}(s, t)$ unconditionally and $d_{H^F}(s, t) \le (2k - 1) d(s, t, F)$ when every replacement path has $> L$ edges. |
| Lemma 3 (`lem:query_time_large_diameter`, L892–896) | `lemma_query_time_large_diameter` | `LargeDiameter.lean` | Stretch $2k - 1$ and worst-case query time $\widetilde{O}(n^{1 + 1/k} / L^{1/k}) = \widetilde{O}(n^{1 + 1/k - \alpha / (k(f+1))})$ for the deterministic large-diameter $f(n)$-DSO. |
| Theorem 2 (`thm:large_diameter`, L419–428) | `theorem_large_diameter` | `LargeDiameter.lean` | Deterministic $(2k-1)$-stretch $f(n)$-DSO for arbitrary hop diameter, $m = \Omega(n)$, $f(n) = o(\log n / \log \log n)$, and $0 < \alpha < 1$, with space $k n^{1 + \alpha + 1/k + \varepsilon}$, preprocessing $k m n^{1 + \alpha + 1/k + \varepsilon}$, and query time $\widetilde{O}(n^{1 + 1/k - \alpha / (k(f+1))})$. |

## Module Structure

- `Papers/arxiv_2304_14184/Defs.lean`: Positively weighted graphs (`IsPosWeight`, `HasPolyWeights`), weighted distances (`wdist`), shortest paths, hop diameter (`HasHopDiameter`), edge deletion (`deleteEdgeSet`), replacement distances/paths (`rdist`, `IsReplacementPath`), spanners, compatible distance oracles (`IsCompatibleSpannerOracle`), $(L, f)$-RPCs (`IsRPC`), $f$-DSOs (`IsFDSO`), and **Lemma 1**.
- `Papers/arxiv_2304_14184/PathConcatenation.lean`: Weighted subwalk API and full proof of Afek et al. (2002) Theorem 2 (`afek_path_concatenation`), giving the hop-diameter bound $(f + 1) D + f$ under $f$ edge failures and existence of a long original-graph shortest subpath.
- `Papers/arxiv_2304_14184/RTZSpanner.lean`: Deterministic Roditty–Thorup–Zwick (2005) hierarchy, bunches, clusters, cluster trees, and compatible $(2k - 1)$-spanner (`rtzSpanner`) using `Cslib.Algorithms.Lean.SetCover.greedy`.
- `Papers/arxiv_2304_14184/DistanceOracle.lean`: Precomputed jump table, executable step-counted $O(\log k)$-time binary-search oracle (`rtzQueryTimed`), and capped-$k'$ spanner/oracle (`cappedSpanner`, `cappedQueryTimed`, `cappedSpace`, `cappedPreprocCost`).
- `Papers/arxiv_2304_14184/RandomizedRPC.lean`: Weimann–Yuster (2013) randomized $(L, f)$-RPC (`randRPC_whp`) and static FKS perfect-hash dictionary for spanner edge queries (`spanner_fks_dictionary`).
- `Papers/arxiv_2304_14184/DeterministicRPC.lean`: Lin–Al-Naffouri–Han–Chung binary additive FFT over $\mathrm{GF}(2^r)$ (`lchEncodeTimed`) and Karthik–Parter (2021) deterministic $(L, f)$-RPC (`detRPCSubgraph`, `detRPCQueryIndices`, `detRPC_isRPC`).
- `Papers/arxiv_2304_14184/Asymptotics.lean`: Sub-logarithmic sensitivity predicate `IsSublogRatio` ($f(n) = o(\log n / \log \log n)$), subpolynomial absorption lemma, and elementary logarithmic bounds.
- `Papers/arxiv_2304_14184/SmallDiameter.lean`: Randomized and deterministic small-diameter $f$-DSOs, **Theorem 1**, and **Corollary 1**.
- `Papers/arxiv_2304_14184/Pivots.lean`: Rooted shortest-path trees, depth-$\lfloor K/2 \rfloor$ prefix pruning, greedy hitting set `detPivotSet`, exact `pivotDistTable`, and **Lemma 2**.
- `Papers/arxiv_2304_14184/PivotSpanner.lean`: Dense pivot graphs $H_{(j, S)}$, capped pivot spanners $T_{(j, S)}$, auxiliary graph $H^F$ on $B \cup \{s, t\}$, extended-pivot decomposition, and **Lemma 4**.
- `Papers/arxiv_2304_14184/LargeDiameter.lean`: Large-diameter $f$-DSO query/space/preprocessing definitions, **Lemma 3**, and **Theorem 2**.
- `Papers/arxiv_2304_14184/Witnesses.lean`: Non-degenerate weighted fan-graph family `(fanGraph n, fanWeight n)` and unconditional joint-hypothesis witnesses for all seven numbered results.
- `Papers/arxiv_2304_14184/`: Root umbrella module re-exporting all submodules.

## Upstream Library Reuse

- `CslibFrontier.Algorithms.Lean.SetCover.Greedy` (`Cslib.Algorithms.Lean.SetCover.greedy`, `greedy_covers`, `greedy_subset`, `nodup_greedy`, `sum_greedy_le_harmonic_mul_fractional`) in `RTZSpanner.lean` and `Pivots.lean`.
- `CslibFrontier.Foundations.NumberTheory.Harmonic` (`harmonic_mono`, `harmonic_nonneg`) in `RTZSpanner.lean` and `Pivots.lean`.
- `CslibFrontier.DataStructure.Dictionary.PerfectHashing.Table` (`size_le`, `isQueryBounded_lookup`, `runLookup_memory`) in `RandomizedRPC.lean`.
- `CslibFrontier.Foundations.Data.Code.ReedSolomon` (`Cslib.Code.card_filter_eval_eq_eval_le`) in `DeterministicRPC.lean`.
- `Mathlib` finite graphs (`SimpleGraph`), `GaloisField`, `PMF`, `ℝ≥0` / `ℝ≥0∞`, and `Filter.Tendsto`.

## Statement Conventions

- **Arbitrary positive edge weights**: Every theorem is proved for arbitrary symmetric positive edge weights (`IsPosWeight G w`), strictly generalizing the polynomial-weight assumption (`HasPolyWeights G w C c`, `main.tex:436-437`) which only justifies $O(1)$-word arithmetic in the word-RAM model.
- **Standing assumptions**: The standing assumption $m = \Omega(n)$ (`main.tex:438`) is passed explicitly as `c_m * (Fintype.card V : ℝ) ≤ (edgeCard G : ℝ)` (`0 < c_m`) in Theorems 1–2 and Corollary 1. Theorem 1 Part 2 includes `2 ≤ D` so `Real.log D > 0` in the query-time denominator `main.tex:391` (Part 1 holds for all `1 ≤ D`, and Corollary 1 uses `max 2 D` and holds for all `D : ℕ`). Lemma 2 includes `rdist G w s t F < ⊤` so a minimum-hop replacement path exists (`main.tex:1088`).
- **Spanner-oracle compatibility**: `IsCompatibleSpannerOracle` requires $d_{S_i}(s, t) \le D_i(s, t) \le (2k - 1) d_{G_i}(s, t)$, matching Thorup–Zwick (2005, Corollary 4.3) and `main.tex:596-597, 1046-1047`.
- **Operation-count model**: Preprocessing and query complexities are formalized as explicit worst-case operation counts (`*PreprocCost`, `*QueryTimed.2`) in the unit-cost RAM model, with $n^{o(1)}$ formalized universally over every $\varepsilon > 0$ (`∀ ε > 0, ∃ N₀, ...`).
