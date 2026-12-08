# KD-Club: An Efficient Exact Algorithm with New Coloring-based Upper Bound for the Maximum $k$-Defective Clique Problem

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.07235`, proving Lemma 1, the soundness, invariance, monotonicity, and KDBB dominance of the Coloring-based Upper Bound (CLUB), the exactness of the `Extract` and `ColorBound` algorithms (with an explicit $D |C|^2$ coloring-operation bound), the soundness of Reduction Rules 1–4 and `Preprocessing`, and the exactness of `BnB` and `KD-Club` unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *KD-Club: An Efficient Exact Algorithm with New Coloring-based Upper Bound for the Maximum k-Defective Clique Problem*
- **Author(s)**: Mingming Jin, Jiongzhi Zheng, Kun He
- **Copyright**: Copyright © 2023 Mingming Jin, Jiongzhi Zheng, Kun He (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07235 (`arXiv:2308.07235v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, claims, upper bounds, reduction rules, algorithms, and the Section 3.3 illustrative example in Sections 1–4 of `arXiv:2308.07235` (`main.tex`, lines 218–648). Section 5 (*Empirical Evaluation*, lines 651–725) reports experimental C++ runtime benchmarks on external graph collections and is outside the mathematical scope.

- The external figure file `figs/example.pdf` referenced in Section 3.3 (`main.tex:437-454`) is not staged in the source archive; `Papers.arxiv_2308_07235.exampleGraph` realizes every adjacency and independent-set property stated in `main.tex:438-445` and reproduces $UB_{\mathrm{KDBB}} = 7$ and $CLUB = 5$.
- All declarative definitions and theorems (`Defs`, `KDBB`, `ClubBound`) require no vertex ordering; executable algorithms (`ColorBound`, `KDClub`) use `[LinearOrder V]` to deterministically order sequential greedy coloring, queue initialization, and minimum-degree tie-breaking.

## Module Structure

All declarations live in `namespace Papers.arxiv_2308_07235` under `Papers/arxiv_2308_07235/`.

| Module | Source section (`main.tex`) | Main contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2308_07235/Defs.lean` | Sections 1 & 2.1 (`L230-311`) | `inducedEdgeCount`, `missingEdgeCount`, `graphDensity`, `IsKDefectiveClique`, `IsKPlex`, `maxDefectiveCliqueSizeOn`, `maxDefectiveCliqueSizeContaining`, `maxDefectiveCliqueSize`, clique/$k$-defective-clique/$(k+1)$-plex hierarchy, binary branching split |
| `Papers/arxiv_2308_07235/KDBB.lean` | Section 2.2 (`L313-338`) | `kdbbRemVertex`, `kdbbResVertex`, `kdbbUBVertex`, `kdbbRemEdge`, `kdbbResEdge`, `kdbbUBEdge`, soundness of KDBB upper bounds, soundness of Rules 1 and 2 |
| `Papers/arxiv_2308_07235/ClubBound.lean` | Sections 3.1, 3.2 & 4.2 (`L346-416`, `L604-606`) | `nonAdjPartition` ($C_i$), `clubMissingLowerBound` ($\mathcal{N}(t)$), Lemma 1 (`lemma1_indepPartition`, `lemma1_colorable`), finite differences and monotonicity of $\mathcal{N}$, `IsClubSub`, `IsSubOrdered`, `lbInc`, Eq. (1) `clubFromOrd`, invariance, soundness, monotonicity in color counts, dominance over KDBB vertex/edge bounds, Rules 3 and 4 |
| `Papers/arxiv_2308_07235/ColorBound.lean` | Section 3.4 (`L457-518`) | Sequential greedy coloring (`greedyColorAssoc`, `greedyColorCount`, `greedyColorCount_colorable`), $D |C|^2$ operation bound (`extractColorOps_le`), Algorithm 2 (`extractBuckets`), Algorithm 1 (`colorBound`), exact equivalence with Eq. (1) (`colorBound_eq_clubFromOrd`), soundness, KDBB dominance |
| `Papers/arxiv_2308_07235/KDClub.lean` | Section 4 (`L522-648`) | Algorithm 4 (`preprocessing`, `preprocessing_preserves_max`), KDBB local reduction (`bnbReduction`, `bnbReduction_spec`), Algorithm 5 (`selectMinDeg`, `bnb`, `bnb_eq_max_omega`), `fastLB` (`fastLB_le_omega`), Algorithm 3 (`kdClubWithLB`, `kdClub`, `kdClub_eq_omega`) |
| `Papers/arxiv_2308_07235/Examples.lean` | Section 3.3 (`L437-445`) & Note witness (`L634-639`) | 7-vertex strict-separation illustration (`example_kdbbUBVertex`, `example_clubFromOrd`, `example_colorBound`, `example_club_strictly_tighter_than_kdbb`), Lemma 1 tightness (`example_lemma1_tight`), end-to-end `kdClub` witnesses (`example_kdClub_one`, `example_kdClub_two`), Algorithm 5 empty-candidate branch witness (`bnb_empty_candidate_branch_witness`) |

## Main Results Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2308_07235.*`) | Statement summary |
| :--- | :--- | :--- |
| Clique $\subseteq k$-defective $\subseteq (k+1)$-plex (`L230`) | `isKDefectiveClique_of_isClique`, `isKPlex_of_isKDefectiveClique` | Every clique is a $k$-defective clique, and every $k$-defective clique is a $(k+1)$-plex. |
| KDBB vertex & edge bounds (`L315, 324`) | `card_le_kdbbUBVertex`, `card_le_kdbbUBEdge` | Soundness of $UB_{G,k}(S, v)$ and $UB_{G,k}(S, u, v)$. |
| Rules 1 & 2 (`L335, 337`) | `rule1_preserves_max`, `rule2_preserves_max` | Vertex/edge removal under KDBB bounds preserves $\max(LB, \omega_{G,k}(\emptyset))$. |
| Lemma 1 (`lemma-1`, `L352-355`) | `lemma1_indepPartition`, `lemma1_colorable` | Adding $t$ vertices from an $r_i$-colorable $C_i$ induces at least $\mathcal{N}(r_i, t)$ missing edges among them. |
| Monotonicity & differences of $\mathcal{N}$ (`L365, 381`) | `clubMissingLowerBound_anti_left`, `clubMissingLowerBound_eq_zero_of_le`, `clubMissingLowerBound_block_diff` | Smaller $r_i$ gives a tighter missing-edge lower bound; block differences equal $j$. |
| Eq. (1) `CLUB` (`L387-415`) | `clubFromOrd_invariance`, `card_le_clubFromOrd`, `clubFromOrd_mono_colorCount` | `CLUB` is invariant under block re-partition and tie-breaking, upper-bounds $\omega_{G,k}(S)$, and is monotone in color counts. |
| Dominance over KDBB (`L255, 365`) | `clubFromOrd_le_kdbbUBVertex`, `clubFromOrd_le_kdbbUBEdge`, `colorBound_le_kdbbUBVertex`, `colorBound_le_kdbbUBEdge` | `CLUB` and `ColorBound` are never looser than KDBB's vertex and edge bounds. |
| Section 3.3 example (`L438-445`) | `example_kdbbUBVertex`, `example_colorBound`, `example_club_strictly_tighter_than_kdbb` | Concrete 7-vertex graph with $UB_{\mathrm{KDBB}} = 7 > 6 > 5 = CLUB$. |
| Coloring complexity (`L466`) | `greedyColorOps_le`, `extractColorOps_le` | Neighbor-color comparison cost across $C_0, \dots, C_k$ is at most $D |C|^2$. |
| Algorithm 1 (`ColorBound`, `L470-487`) & Algorithm 2 (`Extract`, `L489-518`) | `extractBuckets_eq_filter_sub`, `colorBound_eq_clubFromOrd`, `card_le_colorBound` | `Extract` matches the $P_l$ partition and `ColorBound` equals Eq. (1) exactly. |
| Rules 3 & 4 (`L604, 606`) | `rule3_preserves_max`, `rule4_preserves_max`, `rule3_colorBound_preserves_max`, `rule4_colorBound_preserves_max` | Vertex/edge removal under `CLUB` / `ColorBound` preserves $\max(LB, \omega_{G,k}(\emptyset))$. |
| Algorithm 4 (`Preprocessing`, `L545-598`) | `preprocessing`, `preprocessing_preserves_max` | Iterative Rules 1–4 preprocessing terminates and preserves $\max(LB, \omega_{G,k}(\emptyset))$. |
| Algorithm 5 (`BnB`, `L626-647`) | `bnbReduction_spec`, `bnb`, `bnb_eq_max_omega` | CLUB-pruned binary branch-and-bound terminates and returns $\max(LB, \omega_{G[U],k}(S))$. |
| Algorithm 3 (`KD-Club`, `L531-542`) | `fastLB_le_omega`, `kdClubWithLB_eq_omega`, `kdClub_eq_omega` | `KD-Club` returns the exact maximum $k$-defective clique size $\omega_{G,k}(\emptyset)$. |

## Formalization Notes

1. **Algorithm 5 (`BnB`, `main.tex:634-639`, `arXiv:2308.07235`) leaf base case and return invariant**:
   In the compiled LaTeX of Algorithm 5, the leaf guard `if V \ S = ∅ then return |S|` is commented out (`main.tex:634`: `%\lIf{$V\backslash S=\emptyset$}{\textbf{return} $|S|$}`). Consequently, when `V = S` and `|S| > LB`, both `|V| > LB` (`main.tex:635`) and `ub = |S| > LB` (`main.tex:638`) hold while `C = V \ S = ∅`, leaving line 639 (`select a vertex u in C`) with an empty candidate set; this situation is witnessed under standard Lean axioms by `Papers.arxiv_2308_07235.bnb_empty_candidate_branch_witness` on $K_2$ with $k = 1$, $S = V$, and $LB = 1$. Restoring the `V \ S = ∅` return of `|S|` in `Papers.arxiv_2308_07235.bnb` yields a terminating exact procedure. In addition, although line 631 lists $\omega_{G,k}(S)$ as the output of `BnB`, pruned branches (`main.tex:635, 638`) return `LB`; the exact inductive invariant proved in `Papers.arxiv_2308_07235.bnb_eq_max_omega` is $\max(LB, \omega_{G[U],k}(S))$, which yields exact $\omega_{G,k}(\emptyset)$ in Algorithm 3 (`Papers.arxiv_2308_07235.kdClub_eq_omega`) because `FastLB` satisfies $LB \le \omega_{G,k}(\emptyset)$.
