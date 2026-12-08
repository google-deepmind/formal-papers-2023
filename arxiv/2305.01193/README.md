# Formalization of arXiv:2305.01193v1 — *Wickets in 3-uniform Hypergraphs*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Wickets in 3-uniform hypergraphs*
- **Author(s)**: Jozsef Solymosi
- **Copyright**: Copyright © 2024 Jozsef Solymosi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01193 (`arXiv:2305.01193v1`); DOI: https://doi.org/10.1016/j.disc.2024.114029; Discrete Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None in any proved theorem; the Brown–Erdős–Sós conjecture (Section 1, Conjecture 1.1; `main.tex:74–77`) is formalized solely as a canonical `Prop` definition (`TauCeti.UniformHypergraph.BrownErdosSosConjecture`, recalled as `Papers.arxiv_2305_01193.BrownErdosSosConjecture`).

## Module Summary

- **Package modules**: `Papers/arxiv_2305_01193/` (`Papers.arxiv_2305_01193`)
- **`PaperLib` prerequisites authored/extended**:
  - `PaperLib.Combinatorics.Hypergraph.Linear`
  - `PaperLib.Combinatorics.ExtremalGraphTheory.InducedMatching`
  - `PaperLib.Combinatorics.ExtremalGraphTheory.SixThreeDensity`
- **Reused foundations**:
  - `TauCeti.UniformHypergraph`, `PaperLib.Combinatorics.Hypergraph.{Girth,LinearBerge,TuranDensity,Uniform}`, `PaperLib.Combinatorics.HypergraphRegularity.HypergraphRemoval` (`r`-uniform hypergraph removal lemma under standard Lean axioms), `PaperLib.Combinatorics.SimpleGraph.InducedMatching`, `PaperLib.Combinatorics.TrianglePacking.Basic`, and `PaperLib.Probability.Combinatorics.ExtremalGraph.MaxCut`.
- **Verification**: `0` errors, `0` warnings, `0` `sorry`s, standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).

## Mathematical Overview & Highlights

1. **Linear Hypergraphs, Linear Turán Numbers & Auxiliary Theorems under standard Lean axioms (`PaperLib` + `Recalls.lean`)**:
   - Extends `TauCeti.UniformHypergraph.IsLinear` with Steiner pair-packing (`3 * #H.edges ≤ |V|.choose 2`), greedy maximal linear subhypergraph extraction under bounded codegree, and `linearTuranNumber` / `linearExtremalNumber` in `PaperLib.Combinatorics.Hypergraph.Linear`.
   - Proves the Ruzsa–Szemerédi induced-matching theorem and Solymosi's `2n`-vertex bipartite bound `SimpleGraph.bipartite_double_union_isInducedMatching_bound` (Theorem 2.3) unconditionally under standard Lean axioms via `triangle_removal_of_hypergraph_removal` in `PaperLib.Combinatorics.ExtremalGraphTheory.InducedMatching`.
   - Proves the quantitative `(6, 3)`-supersaturation theorem `exists_six_three_supersaturation` (repaired Theorem 2.2, with disproof `not_six_three_supersaturation_all_n` of the unguarded statement), edge-disjoint $K_4^{(3)}$-supersaturation `exists_tetrahedron3_supersaturation_of_edgeDisjoint` (Theorem 2.4, proved via `simplex_removal`), and the canonical Brown–Erdős–Sós conjecture `BrownErdosSosConjecture` (with Ruzsa–Szemerédi $\ell = 3$ base case `brownErdosSosConjectureAt_three` and linear reduction `brownErdosSosConjectureAt_iff_linear`) in `PaperLib.Combinatorics.ExtremalGraphTheory.SixThreeDensity`.
   - Recalls all of these compiled definitions, conjectures, auxiliary theorems, and the disproof 1-to-1 inside `namespace Papers.arxiv_2305_01193` (`Recalls.lean`), together with the `=o(n^2)` formulations `isLittleO_linearTuranNumber_firstUnavoidable_sq` and `isLittleO_linearTuranNumber_secondUnavoidable_sq`.
2. **Core Configurations & Equipartite Six-Part Extraction (`Defs.lean`, `Patterns.lean`, `Partition.lean`)**:
   - Inside `namespace Papers.arxiv_2305_01193`, defines `wicket` ($W$), `grid` ($GR$), `tripartiteWicket` (with explicit isomorphism `wicketIsoTripartiteWicket`), `IsSixThreeQuad` with linearity-uniqueness lemmas, and all eight seven-edge and nine-edge unavoidable patterns (`firstSevenEdge`, `firstSevenEdgeMerged`, `firstUnavoidable`, `firstUnavoidableMerged`, `secondSevenEdge`, `secondSevenEdgeMerged`, `secondUnavoidable`, `secondUnavoidableMerged`).
   - Proves permutation-averaging six-part equipartite extraction `exists_sixPart_many_isSixThreeQuad` / `exists_sixPart_many_isSixThreeQuad_of_dense` for arbitrary vertex counts `|V| ≥ 30` (without requiring `6 ∣ |V|`).
3. **First Proof via Induced Matchings (`FirstProof.lean`)**:
   - Proves the two-term Bonferroni permutation-matching bound `card_matching_mul_factorial_le_two_mul_hits`, constructs the auxiliary bipartite graph on `↥(V'' 0) ⊕ ↥(V'' 2)` covered by `s` matchings, applies `bipartite_double_union_isInducedMatching_bound`, and extracts `firstUnavoidable` (`14` vertices, `9` edges) or `firstUnavoidableMerged` (`13` vertices, `9` edges), deducing `firstSevenEdge` / `firstSevenEdgeMerged`, `wicket.Embeds H`, `tendsto_linearExtremalNumber_wicket_div_sq_first`, `isLittleO_linearExtremalNumber_wicket_sq_first`, and `tendsto_linearTuranNumber_firstUnavoidable_div_sq`.
4. **Second Proof via Tetrahedron Supersaturation (`SecondProof.lean`)**:
   - Builds the `4`-partite auxiliary `3`-uniform hypergraph on `V' 0, V' 2, V'' 0, V'' 2` with `Ω(|V|^3)` pairwise edge-disjoint base $K_4^{(3)}$ cliques, applies `exists_tetrahedron3_supersaturation_of_edgeDisjoint` to obtain `c₄ * |V|^4` non-base cliques, and extracts `secondUnavoidable` (`13` vertices, `9` edges) or `secondUnavoidableMerged` (`12` vertices, `9` edges) on each (`exists_many_secondUnavoidable_or_merged_of_dense`), yielding a second independent proof of `exists_wicket_of_dense_second`, `tendsto_linearExtremalNumber_wicket_div_sq_second`, `isLittleO_linearExtremalNumber_wicket_sq_second`, and `tendsto_linearTuranNumber_secondUnavoidable_div_sq`.
5. **Intended-Domain Joint Non-Vacuity & Sharpness (`Witnesses.lean`, `FirstProof.lean`, `SecondProof.lean`)**:
   - Verifies that the modular `3`-partite linear hypergraph `sumZeroHypergraph m` jointly satisfies `IsLinear`, `N₀ ≤ |V|`, and `(1 / 9) * |V|^2 ≤ #edges` for both proofs, while `fanoUnion k` (`7 * k` edges, linear, `wicket`-free) and `starHypergraph n` (quadratic density, non-linear, `wicket`-free) demonstrate sharpness of quadratic density and linearity.

## Source-to-Lean Correspondence

| Paper Item (`main.tex`, `arXiv:2305.01193v1`) | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- |
| Sec. 1, Defn of linear hypergraph (lines 63–65) | `PaperLib...Hypergraph.Linear`, `Recalls.lean` | `TauCeti.UniformHypergraph.IsLinear`, `IsLinearHypergraph` |
| Sec. 1, Conj. 1.1 & remarks (lines 74–81) | `PaperLib...SixThreeDensity`, `Recalls.lean` | `BrownErdosSosConjecture`, `BrownErdosSosConjectureAt`, `brownErdosSosConjectureAt_three`, `brownErdosSosConjectureAt_iff_linear`, `brownErdosSosConjecture_iff_forall_linear` |
| Sec. 1, Defn of $ex_L(n, F)$ (lines 85–87) | `PaperLib...Hypergraph.Linear`, `Recalls.lean` | `linearExtremalNumber`, `linearTuranNumber`, `card_edges_le_linearExtremalNumber` |
| Sec. 1, Wicket $W$, Grid $GR$, Fig. 1 (lines 89–105) | `Defs.lean` | `wicket`, `grid`, `isLinear_wicket`, `isLinear_grid`, `wicket_embeds_grid` |
| Sec. 2, Thm. 2.1 (lines 110–112) | `FirstProof.lean`, `SecondProof.lean` | `exists_wicket_of_dense_first`, `tendsto_linearExtremalNumber_wicket_div_sq_first`, `isLittleO_linearExtremalNumber_wicket_sq_first`, `exists_wicket_of_dense_second`, `tendsto_linearExtremalNumber_wicket_div_sq_second`, `isLittleO_linearExtremalNumber_wicket_sq_second` |
| Sec. 2, Thm. 2.2 (lines 121–124, see [Formalization Notes](#formalization-notes)) | `PaperLib...SixThreeDensity`, `Recalls.lean` | `exists_six_three_supersaturation`, `exists_six_three_supersaturation_of_isLinear`, `not_six_three_supersaturation_all_n` |
| Sec. 2, Thm. 2.3 (lines 130–132) | `PaperLib...InducedMatching`, `Recalls.lean` | `bipartite_double_union_isInducedMatching_bound` |
| Sec. 2.1, Steps 1–2, Figs. 2, 3 (lines 143–162) | `Defs.lean`, `Partition.lean` | `tripartiteWicket`, `wicketIsoTripartiteWicket`, `IsSixThreeQuad`, `exists_sixPart_many_isSixThreeQuad_of_dense` |
| Sec. 2.1, Steps 3–6 & Fig. 4 (lines 164–207) | `Patterns.lean`, `FirstProof.lean` | `firstSevenEdge`, `firstSevenEdgeMerged`, `exists_firstSevenEdge_or_merged_of_dense`, `exists_wicket_of_dense_first` |
| Sec. 2.2, Thm. 2.4 (lines 215–217) | `PaperLib...SixThreeDensity`, `Recalls.lean` | `exists_tetrahedron3_supersaturation_of_edgeDisjoint` |
| Sec. 2.2, Second Proof & Fig. 5 (lines 219–231) | `Patterns.lean`, `SecondProof.lean` | `secondSevenEdge`, `secondSevenEdgeMerged`, `exists_many_secondUnavoidable_or_merged_of_dense`, `exists_secondSevenEdge_or_merged_of_dense`, `exists_wicket_of_dense_second` |
| Abstract & Sec. 3, Figs. 6, 7 (lines 45, 235–250) | `Patterns.lean`, `FirstProof.lean`, `SecondProof.lean`, `Recalls.lean` | `firstUnavoidable`, `firstUnavoidableMerged`, `secondUnavoidable`, `secondUnavoidableMerged`, `exists_firstUnavoidable_or_merged_of_dense`, `tendsto_linearTuranNumber_firstUnavoidable_div_sq`, `isLittleO_linearTuranNumber_firstUnavoidable_sq`, `exists_secondUnavoidable_or_merged_of_dense`, `tendsto_linearTuranNumber_secondUnavoidable_div_sq`, `isLittleO_linearTuranNumber_secondUnavoidable_sq` |

## Formalization Notes

One missing large-$n$ threshold hypothesis ($N_0 \le n$) in Theorem 2.2 (`main.tex:121–124`, `arXiv:2305.01193v1`) is documented with a compiling Lean 4 counterexample (`Papers.arxiv_2305_01193.not_six_three_supersaturation_all_n` / `TauCeti.UniformHypergraph.not_six_three_supersaturation_all_n`) and sharp repaired theorem (`Papers.arxiv_2305_01193.exists_six_three_supersaturation` / `TauCeti.UniformHypergraph.exists_six_three_supersaturation`) below, alongside a non-theorem caption typo note for Figure 7 (`main.tex:248`).

Statement discrepancies and typographical notes identified during the Lean 4 formalization of
`main.tex` (`arXiv:2305.01193v1`, József Solymosi, *Wickets in
3-uniform Hypergraphs*) are recorded below with (1) exact compiled source location, (2)
mathematical explanation of the counterexample, (3) compiling Lean 4 disproof under standard Lean
axioms satisfying all remaining hypotheses, and (4) sharp repaired theorem(s).

---

### 1. Missing vertex-count threshold $N_0 \le n$ in Quantitative Ruzsa–Szemerédi `(6, 3)`-Supersaturation (Section 2, Theorem 2.2, lines 121–124)

1. **Source location**: `main.tex` (`arXiv:2305.01193v1`), Section 2, Theorem 2.2 (lines 121–124):
   > *For every $c > 0$ there exists a $\delta > 0$ such that if the number of edges in a 3-uniform hypergraph $H_n^3$ is at least $c n^2$ then there exists $\delta n^3$ subgraphs $F_6^3 \subseteq H_n^3$ such that $e(F_6^3) \ge 3$.*
2. **Counterexample explanation**: As printed, Theorem 2.2 quantifies $\delta > 0$ before $H_n^3$ without requiring $n \ge N_0(c)$ (in contrast to Conjecture 1.1 on lines 74–77, Theorem 2.3 on lines 130–132, and Theorem 2.4 on lines 215–217, each of which includes a threshold in $n$). For $c = 1/9$ and $n = 3$, the complete $3$-uniform hypergraph $K_3^{(3)}$ (`complete 3 (Fin 3)`) has
   $$e(K_3^{(3)}) \;=\; \binom{3}{3} \;=\; 1 \;=\; \frac{1}{9} \cdot 3^2 \;\ge\; c n^2,$$
   yet has $0$ vertex subsets of size $6$ (and only $1 < 3$ hyperedges in total), whereas the conclusion requires at least $\delta n^3 = 27\delta > 0$ subgraphs on $6$ vertices spanning at least $3$ edges. Adding the large-$n$ threshold hypothesis $N_0 \le n$ (depending only on $c$) yields the standard quantitative Ruzsa–Szemerédi supersaturation theorem.
3. **Compiling Lean counterexample** (`Papers/arxiv_2305_01193/Recalls.lean` and `PaperLib/Combinatorics/ExtremalGraphTheory/SixThreeDensity.lean`):
   - `Papers.arxiv_2305_01193.not_six_three_supersaturation_all_n` (recalling `TauCeti.UniformHypergraph.not_six_three_supersaturation_all_n`)
4. **Sharp repaired theorems** (`Papers/arxiv_2305_01193/Recalls.lean` and `PaperLib/Combinatorics/ExtremalGraphTheory/SixThreeDensity.lean`):
   - `Papers.arxiv_2305_01193.exists_six_three_supersaturation` (recalling `TauCeti.UniformHypergraph.exists_six_three_supersaturation`) and its linear-hypergraph specialization `Papers.arxiv_2305_01193.exists_six_three_supersaturation_of_isLinear` (`TauCeti.UniformHypergraph.exists_six_three_supersaturation_of_isLinear`)

---

### Typographical Note (Non-Theorem Caption)

- **Figure 7 caption (`main.tex`, `arXiv:2305.01193v1`, line 248)**: prints *"has 13 vertices and 9 edges, or 13 vertices and 9 edges if $N$ and $P$ are the same vertices"*; when $N$ and $P$ coincide, the merged hypergraph has **$12$** vertices and $9$ edges (as correctly noted in compiled Section 2.1, line 207, and formalized as `Papers.arxiv_2305_01193.secondUnavoidableMerged` on `Fin 12` in `Papers/arxiv_2305_01193/Patterns.lean`).

## Module Breakdown

| Module | Lines |
| :--- | ---: |
| `PaperLib/Combinatorics/Hypergraph/Linear.lean` | 491 |
| `PaperLib/Combinatorics/ExtremalGraphTheory/InducedMatching.lean` | 779 |
| `PaperLib/Combinatorics/ExtremalGraphTheory/SixThreeDensity.lean` | 1,463 |
| `Papers/arxiv_2305_01193/Defs.lean` | 560 |
| `Papers/arxiv_2305_01193/Partition.lean` | 479 |
| `Papers/arxiv_2305_01193/Patterns.lean` | 691 |
| `Papers/arxiv_2305_01193/Witnesses.lean` | 514 |
| `Papers/arxiv_2305_01193/FirstProof.lean` | 934 |
| `Papers/arxiv_2305_01193/SecondProof.lean` | 901 |
| `Papers/arxiv_2305_01193/Recalls.lean` | 233 |
| `Papers/arxiv_2305_01193/` | 120 |
| **Total (`Papers/arxiv_2305_01193*`)** | **4,432** |
| **Total including `PaperLib` modules** | **7,165** |
