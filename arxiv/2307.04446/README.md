# Formalization of `arXiv:2307.04446`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of:

> Felix Klingelhoefer and Alantha Newman, *Bounding the Chromatic Number of Dense Digraphs by Arc Neighborhoods*, `arXiv:2307.04446` (`main.tex`).

## Formalization Notes

All formalization notes below refer to `main.tex` (Felix Klingelhoefer and Alantha Newman, *Bounding the Chromatic Number of Dense Digraphs by Arc Neighborhoods*). Every main theorem of the paper (Theorem 1.1, Theorem 1.2, Theorem 1.3, Theorem 1.4, Theorem 3.1, Corollary 2.2, Corollary 3.2, Lemma 4.2, and the equivalence of Conjectures 1.5 and 1.6) holds unconditionally as stated; the notes below document missing edge-case hypotheses in intermediate Section 2 lemmas, an unguarded intermediate domination-subtraction step in Appendix A, and two minor proof clarifications in Section 3.

---

### Note 1: Missing `t ≥ 1` hypothesis in Section 2 local coloring lemmas (Lemma 2.4, Lemma 2.5, Lemma 2.6)

1. **Source location**:
   - `main.tex`, lines 341–346 (Lemma 2.4): claims $\vec\chi(T[S]) \le 5t$ for $S = (N^-(v_0) \cap N^+(v_k)) \cup V(P)$.
   - `main.tex`, lines 367–372 (Lemma 2.5): claims $\vec\chi(T) \le 2 g(t) + 5t$ when $\vec\chi(T[N^+(u)]), \vec\chi(T[N^-(v)]) \le g(t)$.
   - `main.tex`, lines 384–388 (Lemma 2.6): claims $\vec\chi(T) \le 5t \cdot |\gamma^-(T)| \cdot |\gamma^+(T)|$.
2. **Counterexample explanation**:
   When $t = 0$, a $0$-arc-bounded tournament is precisely a transitive tournament (no directed triangles). Any nonempty transitive tournament has chromatic number $1$, whereas $5t = 0$, $2g(0) + 5 \cdot 0 = 0$ (for $g \equiv 0$ on the 1-vertex tournament where $N^+(0) = N^-(0) = \emptyset$), and $5 \cdot 0 \cdot |\gamma^-(T)| \cdot |\gamma^+(T)| = 0$. In Lemma 2.4, the proof's short-path bounds $2t + 1$ ($k = 2$) and $t + 2$ ($k = 1$) exceed $5t$ when $t = 0$ (and $k = 0$ gives $|S| = 1 > 0$).
3. **Compiling Lean counterexamples** (`Papers/arxiv_2307_04446/TournamentLocalToGlobal.lean`):
   - `Papers.arxiv_2307_04446.exists_fin_two_counterexample_lem_color5_zero`: transitive tournament on `Fin 2` with shortest path `p = id` ($k = 1$), `IsArcBounded T 0`, and `5 * 0 < (T.induce S).chromaticNumber` (`0 < 1`).
   - `Papers.arxiv_2307_04446.exists_fin_one_counterexample_lem_KN23_zero`: strongly connected transitive tournament on `Fin 1` with `u = v = 0`, `g := fun _ ↦ 0`, `IsArcBounded T 0`, and `2 * g 0 + 5 * 0 < T.chromaticNumber` (`0 < 1`).
   - `Papers.arxiv_2307_04446.exists_fin_one_counterexample_lem_dom_bounded_zero`: strongly connected transitive tournament on `Fin 1` with `S_dom = S_abs = Set.univ`, `IsArcBounded T 0`, and `5 * 0 * S_abs.ncard * S_dom.ncard < T.chromaticNumber` (`0 < 1`).
4. **Sharp amended theorems** (`Papers/arxiv_2307_04446/TournamentLocalToGlobal.lean`):
   - Under the sharp hypothesis `1 ≤ t`, the exact paper bounds hold:
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_shortestPath_slice_le` ($\le 5t$),
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_le_of_out_in_neighborhood_bound` ($\le 2 g(t) + 5t$),
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_le_of_dom_absorb` ($\le 5t \cdot |S_{\mathrm{abs}}| \cdot |S_{\mathrm{dom}}|$).
   - For all `t : ℕ` (including `t = 0`), unconditional bounds hold with `max (5 * t) 1`:
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_shortestPath_slice_le_max`,
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_le_of_out_in_neighborhood_bound_max`,
     - `Papers.arxiv_2307_04446.isTournament_chromaticNumber_le_of_dom_absorb_max`,
     and the main theorem `Papers.arxiv_2307_04446.exists_chromaticNumber_bound_of_isArcBounded_tournament` (Theorem 1.2 / Theorem 1.3) holds for all `t : ℕ` with `tournamentArcBound 0 = 1`.

---

### Note 2: Unguarded domination subtraction in Appendix A (Equation (A.1) and line 1148)

1. **Source location**:
   - `main.tex`, lines 1058–1063 (Equation (A.1)): asserts for arbitrary subsets $X, Y \subseteq V(D)$ that
     $$\gamma(D[Y]) \le \gamma(D[X]) + \gamma(D[Y \setminus X]).$$
   - `main.tex`, lines 1145–1150: sets $N' = N^+(S) \setminus (N^+(A) \cup N^o(A))$ and asserts
     $$\gamma(D[N']) \ge \gamma(D[N^+(S)]) - \gamma(D[N^+(A)]) - \gamma(D[N^o(A)]) \ge \gamma(D[N^+(S)]) - |A| (K(\alpha - 1, k) + 1),$$
     applying Equation (A.1) without $N^+(A), N^o(A) \subseteq N^+(S)$ and bounding the open out-neighborhood $\gamma(D[N^+(A)]) \le |A|$ rather than the closed out-neighborhood $\gamma(D[N^+[A]]) \le |A|$.
2. **Counterexample explanation**:
   - Let $D_4$ be the 4-vertex tournament on $\mathrm{Fin}\,4$ where $0$ beats $\{1, 2, 3\}$ and $\{1, 2, 3\}$ induces a cyclic triangle $1 \to 2 \to 3 \to 1$. Taking $X = V(D_4)$ and $Y = \{1, 2, 3\}$ gives $\gamma(D_4[X]) = 1$ (dominated by $\{0\}$), $\gamma(D_4[Y \setminus X]) = \gamma(\emptyset) = 0$, and $\gamma(D_4[Y]) = 2 > 1 + 0$, giving a counterexample to unguarded Equation (A.1). Taking $A = \{0\}$ gives $N^+(A) = \{1, 2, 3\}$ with $\gamma(D_4[N^+(A)]) = 2 > 1 = |A|$, giving a counterexample to $\gamma(D[N^+(A)]) \le |A|$.
   - Let $D_5$ be the 5-vertex tournament on $\mathrm{Fin}\,5$ where $0$ beats $\{1, 2, 3, 4\}$, $1$ beats $\{2, 3, 4\}$, and $\{2, 3, 4\}$ induces a cyclic triangle $2 \to 3 \to 4 \to 2$. Setting $A = \{0\}$ and $S = \{1\}$ satisfies $A \Rightarrow S$ (complete pair in $D_5$), with $N^+(S) = \{2, 3, 4\}$ ($\gamma = 2$), $N^+(A) = \{1, 2, 3, 4\}$ ($\gamma = 1$, dominated by $\{1\}$), $N^o(A) = \emptyset$ ($\gamma = 0$), and $N' = N^+(S) \setminus (N^+(A) \cup N^o(A)) = \emptyset$ ($\gamma = 0$). Thus both $\gamma(D_5[N']) + \gamma(D_5[N^+(A)]) + \gamma(D_5[N^o(A)]) = 1 < 2 = \gamma(D_5[N^+(S)])$ and $\gamma(D_5[N']) + |A| = 1 < 2 = \gamma(D_5[N^+(S)])$ fail strictly.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2307_04446/DigraphLocalToGlobal.lean`):
   - `Papers.arxiv_2307_04446.exists_fin_four_counterexample_domination_sdiff` (counterexample to unguarded Equation (A.1)).
   - `Papers.arxiv_2307_04446.exists_fin_four_counterexample_domination_openOut` (counterexample to $\gamma^+(D[N^+(A)]) \le |A|$).
   - `Papers.arxiv_2307_04446.exists_fin_five_counterexample_appendix_line1148` (counterexample to both inequalities on Appendix A line 1148 on a 5-vertex tournament with complete pair $(A, S)$).
4. **Sharp amended theorems**:
   - Under the sharp inclusion hypothesis `X ⊆ Y`, Equation (A.1) holds unconditionally: `Digraph.outDominationNumber_induce_le_add_sdiff` (`PaperLib/Combinatorics/Digraph/Domination.lean`).
   - The closed out-neighborhood inequality $\gamma^+(D[N^+[X]]) \le |X|$ holds unconditionally: `Digraph.outDominationNumber_induce_setClosedOutNeighborSet_le` (`PaperLib/Combinatorics/Digraph/Domination.lean`).
   - Appendix A Equation (A.2) itself holds unconditionally: `Papers.arxiv_2307_04446.outDominationNumber_induce_setOutNeighborSet_ge` (`Papers/arxiv_2307_04446/DigraphLocalToGlobal.lean`).
   - Theorem 3.1 itself holds unconditionally as stated (`Digraph.exists_isCluster_of_outDominationNumber_ge` in `PaperLib/Combinatorics/Digraph/Domination.lean`): the proof replaces $S \subseteq W$ directly inside the ambient minimum dominating set $B$ by $A \cup \bigcup_{a \in A} R(a) \cup S_1$, where $R(a)$ dominates $D[N^o(a)]$ and $S_1$ dominates $D[N']$, yielding $\gamma^+(D[N']) \ge K(\alpha, k - 1)$ without passing through the unguarded intermediate inequality at line 1148.

---

### Note 3: Section 3 ambient-`T` shortest paths and `d = 0` jewel-size boundary case (Proof of Theorem 1.4)

1. **Ambient-`T` shortest paths in Claim 3 applied to `D[Y]`**:
   In the proof of Theorem 1.4 (`main.tex`, Section 3), Section 3 Claim 3 bounds $\vec\chi(D)$ using a dominating set and an absorbing set of $T$, relying on the standing assumption that $D$ (and hence $T$) is strongly connected. Later in the proof, Claim 3 is applied to the induced subdigraph $D[Y]$ (where $Y \Rightarrow X_1$ in $T$), even though the induced subtournament $T[Y]$ need not itself be strongly connected. In `Papers/arxiv_2307_04446/DigraphLocalToGlobal.lean`, `Papers.arxiv_2307_04446.isTournament_chromaticNumber_induce_le_of_dom_absorb_subdigraph` generalizes Claim 3 directly to an arbitrary subset $Y \subseteq V(T)$ by routing shortest paths in the ambient strongly connected tournament $T$, avoiding any strong-connectivity requirement on $T[Y]$.
2. **`d = 0` jewel-size boundary case**:
   In Section 3, $d = 3 \cdot \mathrm{dense}(t, \alpha - 1) + 2t$ and a jewel is a $(d + 1, \ell(\alpha, d + 1))$-cluster in $D$. When $d = 0$, a $(1, \ell(\alpha, 1))$-cluster can be a singleton $|X_1| = 1$ (so $T[X_1]$ has no Hamilton cycle of length $\ge 3$); in this boundary case $N_T^\pm(X_1) = \emptyset$, so $\vec\chi(D[N_T^\pm(X_1)]) = 0 \le \ell(\alpha, d + 1) \cdot d$ still holds directly without invoking a Hamilton cycle. The formalization handles all `d : ℕ` (including `d = 0`) uniformly and uses a consistent argument order `(α, k)` for `domClusterK` and `domClusterL`.

## Source & Attribution

- **Title**: *Bounding the Chromatic Number of Dense Digraphs by Arc Neighborhoods*
- **Author(s)**: Felix Klingelhoefer, Alantha Newman
- **Copyright**: Copyright © 2024 Felix Klingelhoefer, Alantha Newman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04446 (`arXiv:2307.04446v3`); DOI: https://doi.org/10.1007/s00493-024-00098-z; Combinatorica
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

General digraph domination and conjecture definitions live in `PaperLib/`, while paper-specific proofs and formalization notes counterexamples live in `Papers/arxiv_2307_04446/` (inside `namespace Papers.arxiv_2307_04446`):

### General Digraph Foundations (`PaperLib/Combinatorics/Digraph/`)
- `PaperLib/Combinatorics/Digraph/Domination.lean`:
  set and arc neighborhoods, independence number `Digraph.indepNum`, dominating and absorbing sets and numbers (`Digraph.outDominationNumber`, `Digraph.absorbingNumber`), strongly connected component chromatic reductions, `(k, l)`-clusters `Digraph.IsCluster`, and the oriented-graph domination–cluster theorem (`Digraph.exists_isCluster_of_outDominationNumber_ge`, Theorem 3.1, Theorem 2.1).
- `PaperLib/Combinatorics/Digraph/ElZaharErdos.lean`:
  anticomplete/complete pairs, ordered subadditive splitting (`Digraph.exists_ordered_split_of_subadditive`), backedge pair transfers, canonical open-conjecture predicates `SimpleGraph.ElZaharErdosConjecture` and `Digraph.NguyenScottSeymourConjecture`, unconditional base cases, and the conditional reduction `Digraph.elZaharErdosConjecture_of_nguyenScottSeymourConjecture`.

### Paper Modules (`Papers/arxiv_2307_04446/`)
- `Papers/arxiv_2307_04446/TournamentLocalToGlobal.lean`:
  Sections 1–2 (Theorem 1.1, Theorem 1.2, Theorem 1.3, Lemma 2.3, Lemma 2.4, Lemma 2.5, Lemma 2.6, Observation 2.8, Section 3 Claim 4, Section 3 Claim 2, Lemma 2.9), plus `t = 0` formalization note counterexamples.
- `Papers/arxiv_2307_04446/DigraphLocalToGlobal.lean`:
  Section 3 and Appendix A (Corollary 2.2, Corollary 3.2, Appendix A Claim 1, Equation (A.2), Section 3 Claim 1, Section 3 Claim 3, Theorem 1.4), plus compiling Appendix A domination counterexamples.
- `Papers/arxiv_2307_04446/ClusterReduction.lean`:
  Section 4 cluster reduction and heavy–light arc dichotomy (Lemma 4.2, Conjecture 4.4, Conjecture 4.5, three-way `TFAE`, Section 4 Claim 1, Section 4 Claim 2, Section 4 Claim 3).
- `Papers/arxiv_2307_04446/ConjectureEquivalence.lean`:
  Section 4 main induction proving `Papers.arxiv_2307_04446.nguyenScottSeymourConjecture_of_elZaharErdosConjecture` and full equivalence `Papers.arxiv_2307_04446.elZaharErdosConjecture_iff_nguyenScottSeymourConjecture`.
- `Papers/arxiv_2307_04446/`:
  umbrella module exporting all paper declarations and documenting complete source correspondence.
- `## Formalization Notes`:
  documentation of source statement discrepancies with compiling Lean counterexamples and sharp amended bounds.

## Source Correspondence Summary

All unqualified paper declarations in the table below reside in `namespace Papers.arxiv_2307_04446`.

| Source item (`main.tex`) | Primary Lean declaration(s) | Status |
|:--- |:--- |:--- |
| Theorem 1.1 | `exists_chromaticNumber_bound_of_outNeighborhood_bound_tournament` | Faithful |
| Theorem 1.2, Theorem 1.3 | `isTournament_chromaticNumber_le_tournamentArcBound`, `exists_chromaticNumber_bound_of_isArcBounded_tournament` | Faithful |
| Theorem 1.4 | `isOriented_chromaticNumber_le_denseArcBound`, `exists_chromaticNumber_bound_of_isArcBounded_indepNum_le` | Generalizes (`indepNum ≤ α`, all `t, α : ℕ`) |
| Conjecture 1.5, Conjecture 4.3 | `SimpleGraph.ElZaharErdosConjecture`, `SimpleGraph.elZaharErdosConjecture_iff_exists_fun_toNat` | Faithful (canonical `Prop`) |
| Conjecture 1.6 | `Digraph.NguyenScottSeymourConjecture` | Faithful (canonical `Prop`) |
| Theorem 2.1 | `Digraph.IsTournament.exists_subset_ncard_eq_of_outDominationNumber_ge` | Faithful |
| Corollary 2.2, Corollary 3.2 | `exists_dom_and_absorb_le_or_isCluster`, `exists_dom_absorb_or_isCluster_functions` | Generalizes (`indepNum ≤ α`, all `α, k : ℕ`) |
| Lemma 2.3 | `isTournament_dom_by_path` | Faithful |
| Lemma 2.4, Lemma 2.5, Lemma 2.6 | `isTournament_chromaticNumber_shortestPath_slice_le`, `isTournament_chromaticNumber_le_of_out_in_neighborhood_bound`, `isTournament_chromaticNumber_le_of_dom_absorb` (`_max` for all `t`) | Formalization notes repaired (`1 ≤ t` + `t = 0` counterexamples) |
| Observation 2.8, Section 3 Claim 4 | `IsJewelChain.isCompletePair_of_lt` | Generalizes (`D ≤ T`) |
| Lemma 2.9 | `isTournament_exists_out_in_neighborhood_bound_of_hasJewel` | Faithful |
| Theorem 3.1 | `Digraph.exists_isCluster_of_outDominationNumber_ge` | Generalizes (all `α, k : ℕ`) |
| Section 3 Claim 1 | `isOriented_chromaticNumber_induce_orientedCompletion_arcNeighborSet_le` | Faithful |
| Section 3 Claim 2 | `isTournament_chromaticNumber_induce_in_inter_out_le_five_mul` | Generalizes (`D ≤ T`) |
| Section 3 Claim 3 | `isTournament_chromaticNumber_le_of_dom_absorb_subdigraph` | Generalizes (induced subset `Y` via ambient `T`) |
| Lemma 4.2 | `isTournament_exists_completePair_of_cluster_and_chromaticNumber_ge` | Faithful |
| Conjecture 4.4, Conjecture 4.5 | `NoClusterNguyenScottSeymour`, `NoClusterNguyenScottSeymourContrapositive`, `tfae_nguyenScottSeymour_noCluster` | Faithful |
| Section 4 Claims 1, 2, 3 | `isTournament_heavyGraph_cliqueFree`, `isTournament_heavyGraph_cliqueNum_le`, `isTournament_lightDigraph_indepNum_le`, `isTournament_lightDigraph_arcNeighborSet_chromaticNumber_le` | Faithful |
| Section 4 (main theorem) | `nguyenScottSeymourConjecture_of_elZaharErdosConjecture`, `elZaharErdosConjecture_iff_nguyenScottSeymourConjecture` | Faithful |
| Equation (A.1), Appendix A Claim 1, Equation (A.2) | `Digraph.outDominationNumber_induce_le_add_sdiff`, `outDominationNumber_induce_nonNeighborSet_le_of_not_exists_isCluster`, `outDominationNumber_induce_setOutNeighborSet_ge` | Formalization notes repaired (`X ⊆ Y` + counterexamples) |

## Verification

- **Axioms**: standard Lean axioms (`[propext, Classical.choice, Quot.sound]`), zero `sorry`, zero custom axioms.
- **Verification commands**:
  ```bash
  lake build
  lake exe runLinter --no-build \
    Papers.arxiv_2307_04446.TournamentLocalToGlobal \
    Papers.arxiv_2307_04446.DigraphLocalToGlobal \
    Papers.arxiv_2307_04446.ClusterReduction \
    Papers.arxiv_2307_04446.ConjectureEquivalence
  lake exe module-system PaperLib Papers
  lake exe axioms --module Papers.arxiv_2307_04446
  ```
