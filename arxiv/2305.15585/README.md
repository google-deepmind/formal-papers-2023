# Chromatic Number Is Not Tournament-Local (`arXiv:2305.15585v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`, with zero custom axioms or imported megatheorems) of every definition, theorem,
corollary, proposition, lemma, optimality remark, open question, and conjecture in
`arXiv:2305.15585v2`.

## Formalization Notes

Every numbered theorem, corollary, proposition, and lemma statement in *Chromatic number is not
tournament-local* (`arXiv:2305.15585v2`, `arXiv20231204.tex`) holds as stated. During formalization
we recorded two minor technical discrepancies in Section 2 — one in an inline remark preceding the
proof of Theorem 2 and one in an intermediate step of the proof of Corollary 3 — together with
compiling Lean witnesses and sharp completions.

### 1. Recovery from $\mathrm{gap}(S)$ and the $n > 2k$ Boundary (Section 2, `arXiv20231204.tex`, line 184)

- **Compiled source location (`arXiv:2305.15585v2`)**: Section 2, paragraph preceding the proof of
  Theorem 2, `arXiv20231204.tex`, line 184:
  > *"Every $S \in \binom{[n]}{k}$ can be recovered from $\mathrm{gap}(S)$ and so
  > $\lvert V(\mathsf{SG}(n, k)) \rvert \le \binom{n}{n - 2k}$."*
- **Note**: Under Definition 7's standing hypotheses $k \ge 1$ and $n \ge 2k$:
  1. On arbitrary (not necessarily cyclically stable) $k$-subsets $S \in \binom{[n]}{k}$, the map
     $S \mapsto \mathrm{gap}(S)$ is not injective even when $n > 2k$: for $n = 7$ and $k = 3$, the
     distinct $3$-element subsets $\{0, 1, 3\}$ and $\{0, 2, 3\}$ of $\mathrm{Fin}\,7$ share the
     same cyclic gap set $\{4, 5\}$.
  2. At the boundary $n = 2k$, even cyclically stable $k$-subsets $S \in V(\mathsf{SG}(n, k))$ are
     not uniquely determined by $\mathrm{gap}(S)$ and violate $\lvert V(\mathsf{SG}(n, k)) \rvert
     \le \binom{n}{n - 2k}$: for $n = 4$ and $k = 2$, both $\{0, 2\}$ and $\{1, 3\}$ are cyclically
     stable $2$-subsets with $\mathrm{gap}(S) = \emptyset$, giving
     $\lvert V(\mathsf{SG}(4, 2)) \rvert = 2 > 1 = \binom{4}{4 - 4}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2305_15585.exists_powersetCard_ne_and_cyclicGap_eq`
    (`Papers/arxiv_2305_15585/Counterexample.lean`)
  - `Papers.arxiv_2305_15585.exists_cyclicallyStable_two_mul_cyclicGap_eq_and_card_gt_choose`
    (`Papers/arxiv_2305_15585/Counterexample.lean`)
- **Sharp amended statement**: For all $k \ge 1$ and $n > 2k$, $\mathrm{gap}$ is injective on the
  family of cyclically stable $k$-subsets
  (`Papers.arxiv_2305_15585.injOn_cyclicGap_cyclicallyStableFinsets`), hence
  $\lvert V(\mathsf{SG}(n, k)) \rvert \le \binom{n}{n - 2k}$
  (`Papers.arxiv_2305_15585.card_cyclicallyStableFinsets_le_choose_sub_two_mul`). Since the proof
  of Theorem 2 sets $n = 2k + t$ with $t = \chi - 2 \ge 1$ (so $n > 2k$), Theorem 2 holds verbatim
  (`Papers.arxiv_2305_15585.exists_chromaticNumber_eq_and_outImage_le_two`).

### 2. Achieving Exact Equality $\chi(T_1) = \chi$ in the Proof of Corollary 3 (Section 2, `arXiv20231204.tex`, lines 198–208)

- **Compiled source location (`arXiv:2305.15585v2`)**: Section 2, proof of Corollary 3, `arXiv20231204.tex`, lines 198–208.
- **Note**: Corollary 3 asserts the existence of tournaments $T_1, T_2$ with exact equality
  $\chi(T_1) = \chi$. In lines 198–205, $T_1$ is defined directly as the back-edge tournament of a
  triangle-free graph $G$ satisfying $\chi(G) = 2\chi$ with respect to an arbitrary linear order
  $\prec$, and line 205 establishes only the lower bound $\chi(T_1) \ge \chi(G)/2 = \chi$. For an
  arbitrary triangle-free graph $G$ with $\chi(G) = 2\chi$ and linear order $\prec$ satisfying all
  hypotheses of that step, $\chi(T_1)$ can strictly exceed $\chi$: for $\chi = 1$ ($K = 2\chi = 2$)
  and any $N \ge 3$, the single-edge graph on $\mathrm{Fin}\,N$ with edge $\{0, 2\}$ is
  triangle-free with $\chi(G) = 2$ and bipartite out-neighborhoods in every tournament, yet its
  back-edge tournament under the standard linear order contains the cyclic triangle
  $0 \to 1 \to 2 \to 0$ and has $\chi(T_1) = 2 > 1 = \chi$.
- **Lean counterexample**:
  `Papers.arxiv_2305_15585.exists_triangleFree_chromaticNumber_two_mul_backedgeTournament_gt`
  (`Papers/arxiv_2305_15585/Counterexample.lean`).
- **Completed proof of Corollary 3**: Deleting edges of $G$ one at a time changes the chromatic
  number of the back-edge tournament by at most $1$ down to $\chi(\bot.\mathrm{backedgeTournament})
  = 1$ (`SimpleGraph.exists_le_chromaticNumber_backedgeTournament_eq`), yielding a spanning
  subgraph $H \le G$ whose back-edge tournament $T_1$ satisfies exact equality $\chi(T_1) = \chi$
  while inheriting bipartiteness of $H[N_{T_2}^+(U)] \le G[N_{T_2}^+(U)]$. Thus Corollary 3 holds verbatim
  (`Papers.arxiv_2305_15585.exists_tournaments_chromaticNumber_eq_and_outImage_le_two`).

## Source & Attribution

- **Title**: *Chromatic number is not tournament-local*
- **Authors / Creators**: António Girão, Kevin Hendrey, Freddie Illingworth, Florian Lehner,
  Lukas Michel, Michael Savery, and Raphael Steiner
- **Source**: [https://arxiv.org/abs/2305.15585](https://arxiv.org/abs/2305.15585)
  (`arXiv:2305.15585v2`, TeX source `arXiv20231204.tex`); published in *Journal of Combinatorial
  Theory, Series B* (2024), DOI
  [https://doi.org/10.1016/j.jctb.2024.04.005](https://doi.org/10.1016/j.jctb.2024.04.005)
- **Copyright**: Copyright © 2023–2024 António Girão, Kevin Hendrey, Freddie Illingworth,
  Florian Lehner, Lukas Michel, Michael Savery, and Raphael Steiner, retained under the Creative
  Commons Attribution 4.0 International license
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (full legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Provided without warranties of any kind as set forth in Section 5
  (Disclaimer of Warranties and Limitation of Liability) of `CC BY 4.0`
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2305_15585/` and
  `Papers/arxiv_2305_15585/*.lean`) and accompanying `README.md` files are an
  AI-generated formalization adapted from the `arXiv:2305.15585v2` preprint
- **Non-Endorsement**: Nothing in this adaptation constitutes or implies endorsement by the
  original authors or licensor

## Mathematical Scope

All five sections of `arXiv:2305.15585v2` are formalized unconditionally in Lean under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Schrijver and Lovász chromatic numbers**: $\chi(\mathsf{SG}(n, k)) = \chi(\mathsf{KG}(n, k)) =
  n - 2k + 2$ (`SimpleGraph.chromaticNumber_schrijverGraph` and
  `SimpleGraph.chromaticNumber_kneserGraph`, proved via Gale's hemisphere lemma and Borsuk–Ulam,
  recalled in `Papers.arxiv_2305_15585.chromaticNumber_schrijverGraph_eq_kneserGraph`).
- **Erdős paradoxical tournaments**: existence of $\lfloor \frac{1}{2}\log n \rfloor$-paradoxical
  tournaments on $n$ vertices for sufficiently large $n$ (`Digraph.exists_paradoxical_floor_half_log`).
- **Fisher–Ryan dominating tournament weights**: existence of a vertex probability distribution on
  any finite nonempty tournament placing mass at least $1/2$ on every closed in-neighborhood
  (`Digraph.IsTournament.exists_prob_closedInNeighborhood_ge_half`, proved via von Neumann's
  minimax theorem on the skew-symmetric tournament game).
- **Open problems from Section 5**: formalized as canonical `Prop` definitions in
  `ClosingConjectures.lean` alongside universe-polymorphic equivalences and proved base cases; none
  are assumed as axioms or hypotheses of the paper's theorems.

## Section-to-Module Mapping

| Paper section (`arXiv20231204.tex`) | Module | Key declarations |
|:--- |:--- |:--- |
| Umbrella re-export | `Papers/arxiv_2305_15585/` | Re-exports all four paper modules |
| Sections 1 & 2: Scott–Seymour conjecture, optimality bounds, Definition 7 (Kneser/Schrijver graphs), paradoxical set-system lemma, Schrijver gap construction & main theorem, two-tournament corollary, bipartite tournament corollary | `Papers/arxiv_2305_15585/Counterexample.lean` | `Papers.arxiv_2305_15585.ScottSeymourConjecture`, `Papers.arxiv_2305_15585.not_scottSeymourConjecture`, `Papers.arxiv_2305_15585.scottSeymourConjectureAt_one`, `Papers.arxiv_2305_15585.scottSeymourConjectureAt_two`, `Papers.arxiv_2305_15585.exists_dominating_and_subset_lt_chromaticNumber_induce_outImage`, `Papers.arxiv_2305_15585.chromaticNumber_schrijverGraph_eq_kneserGraph`, `Papers.arxiv_2305_15585.exists_powersetCard_disjoint_cross_and_nonempty_inter`, `Papers.arxiv_2305_15585.cyclicGap`, `Papers.arxiv_2305_15585.exists_triangleFree_chromaticNumber_eq_and_outImage_le_two`, `Papers.arxiv_2305_15585.exists_chromaticNumber_eq_and_outImage_le_two`, `Papers.arxiv_2305_15585.exists_tournaments_chromaticNumber_eq_and_outImage_le_two`, `Papers.arxiv_2305_15585.exists_tournament_disjoint_parts_chromaticNumber_ge_and_outImage_le_two` |
| Section 3: hypercube closed-neighborhood forest tournament and two-vertex high-degeneracy out-neighborhood theorem | `Papers/arxiv_2305_15585/Degeneracy.lean` | `Papers.arxiv_2305_15585.hypercubeForestTournament`, `Papers.arxiv_2305_15585.isAcyclic_induce_closedNeighborhood_hypercubeForestTournament`, `Papers.arxiv_2305_15585.exists_regular_and_tournament_forall_outNeighborSet_isAcyclic`, `Papers.arxiv_2305_15585.exists_pair_degeneracy_induce_outImage_ge` |
| Section 4: probabilistic characterization of $\chi_f$ and Scott–Seymour fractional tournament-locality theorem | `Papers/arxiv_2305_15585/FractionalChromatic.lean` | `Papers.arxiv_2305_15585.fractionalChromaticNumber_le_iff_exists_indepSet_prob`, `Papers.arxiv_2305_15585.fractionalChromaticNumber_le_two_mul_add_one_of_outNeighborSet` |
| Section 5 (Closing remarks): out-neighborhood degeneracy question and cycle, random-tournament, and sublogarithmic-threshold conjectures | `Papers/arxiv_2305_15585/ClosingConjectures.lean` | `Papers.arxiv_2305_15585.TournamentLocalDegeneracyQuestion`, `Papers.arxiv_2305_15585.TournamentLocalCycleConjecture`, `Papers.arxiv_2305_15585.tournamentLocalCycleConjecture_iff_degeneracy_two`, `Papers.arxiv_2305_15585.RandomTournamentLocalChromaticConjecture`, `Papers.arxiv_2305_15585.SublogarithmicTournamentLocalChromaticConjecture` |
