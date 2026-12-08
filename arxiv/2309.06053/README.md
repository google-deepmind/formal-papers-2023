# Formalization of `arXiv:2309.06053v3`: Confounder Selection via Iterative Graph Expansion

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of F. Richard Guo and Qingyuan Zhao, *Confounder selection via iterative
graph expansion* (`arXiv:2309.06053v3`), built on canonical directed mixed graph, $m$-separation,
and latent-projection carriers under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`; zero extra axioms).

## Source & Attribution

- **Title**: *Confounder selection via iterative graph expansion*
- **Author(s)**: F. Richard Guo, Qingyuan Zhao
- **Copyright**: Copyright © 2023–2026 F. Richard Guo, Qingyuan Zhao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.06053 (`arXiv:2309.06053v3`; initial preprint 2023,
  updated 2026-03-24); DOI: https://doi.org/10.1214/25-aos2577; *The Annals of Statistics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes)
  are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Statement Notes

- **Axioms and scope**: All modules compile with zero `sorry` under standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`) with zero external axiomatized pillars. Every
  mathematical definition, lemma, proposition, theorem, corollary, algorithm, graphoid property,
  and worked graphical example in the compiled source `main.tex`
  (`arXiv:2309.06053v3`) is formalized.
- **Source discrepancies and repairs**: Three mathematical statement discrepancies in
  `arXiv:2309.06053v3`—concerning Eq. (5) and the second part of Theorem 3,
  the conditioning set and admissibility condition in Theorem 4 / Algorithm 1 / Algorithm 3,
  and the Section 5.4 common-cause formula plus `if IsObserved(C)` branching in Algorithm 2—are
  logged in [Formalization Notes](#formalization-notes), witnessed by compiling finite DAG/ADMG counterexamples under
  standard Lean axioms, and proved in sharply repaired form with full downstream completeness and
  soundness.
- **Non-theorem commentary**: Empirical/applied motivation, statistical efficiency heuristics
  (such as tie-breaking preferences in Section 5.3), and narrative remarks in Sections 1, 5.3, 6, 7,
  and Appendices A/D beyond the mathematical definitions, `minCut` characterization, and expansion
  traces carry no separate formal theorem obligations.

## Shared Mathematical Libraries

The paper formalization builds directly on canonical universe-polymorphic carriers and reusable
graphical theory across:

- `PaperLib/Statistics/Causal/DirectedMixedGraph.lean` — `Statistics.DirectedMixedGraph`,
  Boolean lattice structure, `pureDirected`, `pureBidirected`, `induce`, `deleteOutEdges`,
  `reverse`, `IsADMG`, `IsDAG`, familial ancestry/descendant sets, `SameDistrict`, and finite
  ADMG/DAG witnesses.
- `PaperLib/Statistics/Causal/MSeparation.lean` — polarized steps (`Step`), mixed walks
  (`Walk`), interior colliders/non-colliders, ancestral unblocking, `MConnected`, `IsMSeparated`,
  walk-to-path reduction, $d$-separation equivalence, and Pearl's back-door criteria
  (`IsBackDoorSet`, `IsPairBackDoorSet`).
- `PaperLib/Statistics/Causal/LatentProjection.lean` — collider-free subwalk polarity,
  Verma–Pearl–Evans `latentProjection`, ADMG closure, ancestry preservation, iterated-projection
  functoriality, `forkDAGFinThree`, and `chainDAGFinThree`.
- `PaperLib/Probability/GraphicalModel/Graphoid.lean` — `ProbabilityTheory.IsSemiGraphoid`,
  `IsGraphoid`, and `IsCompositionalGraphoid`.

## Module Structure

All paper declarations live in `namespace Papers.arxiv_2309_06053` and are re-exported by the
root module `Papers/arxiv_2309_06053/`:

- `Papers/arxiv_2309_06053/Defs.lean` — path classes (Definitions 1–2, Remarks 1–2), refined
  connection and setwise separation relations (Definition 3), symmetric/sufficient/minimal
  sufficient adjustment sets (Definition 4), non-ancestral walk blocking (Definition 5),
  endpoint-simple walks (Definition 6), bidirected/collider connectivity, and primary /
  target-admissible primary adjustment sets (Definition 7).
- `Papers/arxiv_2309_06053/AdjustmentSet.lean` — confounding-arc trek decomposition (Remark 1),
  arc monotonicity (Lemma 1 and M-bias DAG counterexample), and the symmetric back-door
  criterion (Theorem 1, Remark 2, Appendix B.1).
- `Papers/arxiv_2309_06053/WalkPath.lean` — Section 4.1 examples (Figure 3, Remark 4),
  endpoint-simple walk reduction, and walk-path equivalences (Lemma 2, Appendix B.2).
- `Papers/arxiv_2309_06053/MarginalWalk.lean` — latent-projection preservation of unblocked
  simple walks via latent self-loop excision (Lemma 3, Appendix B.3).
- `Papers/arxiv_2309_06053/Preservation.lean` — marginalization invariance of refined connections
  and $m$-separation (Theorem 2, Corollary 1), minimal marginal characterizations
  (Corollary 2), and the Section 4.2 District Criterion.
- `Papers/arxiv_2309_06053/ArrowheadPreservation.lean` — walk transport lemmas and positive
  tail-head preservation (Remark 3).
- `Papers/arxiv_2309_06053/NonPreservationExamples.lean` — finite ADMGs (Figure 2, Remark 3)
  refuting preservation of `unblockedTailTailPaths`, `unblockedTailHeadPaths`, and
  `unblockedMultiArcConfoundingPaths`.
- `Papers/arxiv_2309_06053/Graphoid.lean` — disjoint graphoid calculi (Definition 8) and
  positive/negative axioms for `SetConfArcSep` and `SetConfPathSep` (Theorem 5, Appendix C).
- `Papers/arxiv_2309_06053/PrimaryAdjustment.lean` — Section 5.1 primary adjustment lemma
  (Lemma 4), Theorem 3 part 1, Erratum 1 counterexamples and sharp repair
  `thm3_completeness_repaired`, and the Section 1.1 butterfly-bias DAG (Figure 1).
- `Papers/arxiv_2309_06053/CommonCauses.lean` — Section 5.4 common-cause characterization
  (`hasConfArcConn_iff_commonCauses_or_bidir`, `not_hasConfArcConn_latentProjection_iff_commonCauses_eq_empty`),
  Erratum 3 DAG/ADMG counterexamples, and admissibility helpers.
- `Papers/arxiv_2309_06053/FindPrimary.lean` — Algorithm 2 (`findPrimaryAlg2`), complete
  branching `findPrimaryComplete`, concrete finite implementations, and the completeness gap witness
  `findPrimaryAlg2_incomplete_witness`.
- `Papers/arxiv_2309_06053/GraphExpansion.lean` — `ExpansionState`, working graphs (`byGraph`,
  `unblockedPairGraph`, `uncertainEdges`), recursive Algorithm 3 (`graphExpandRec`), and
  priority-queue Algorithm 1 (`confounderSelectQueue`) with priority invariance.
- `Papers/arxiv_2309_06053/GraphExpansionTheorems.lean` — Erratum 2 disproofs (`erratum2_refute_H`,
  `erratum2_refute_K''`), repaired Theorem 4 (`thm4_soundness_repaired`,
  `thm4_completeness_repaired`, `thm4_allMinimalTargetPrimarySets`), and Section 5.3 `minCut`
  guarantees (`minCut_eq_top_iff`, `minCut_eq_zero_iff`, `exists_edge_on_minCut`).
- `Papers/arxiv_2309_06053/Examples.lean` — Section 6 13-vertex DAG (`figWarmupDAG`), exact
  classification of all seven minimal sufficient adjustment sets and seven initial minimal primary
  sets, expansion milestones, and `figWarmupDAG_confounderSelectQueue`.
- `Papers/arxiv_2309_06053/UnobservedExample.lean` — Appendix D 7-vertex DAG (`figUnobservedDAG`)
  and 5-vertex latent projection (`figUnobservedObsGraph`), exact adjustment-set classification,
  expansion trace, and `figUnobservedObsGraph_confounderSelectQueue`.

## Formalization Notes

Below is a summary of the mathematical statement discrepancies encountered while formalizing
F. Richard Guo and Qingyuan Zhao, *Confounder selection via iterative graph expansion*
(`arXiv:2309.06053v3`, source file `main.tex`), followed by detailed analyses, counterexamples,
and sharp repairs. Every counterexample, refutation, and sharp repair below is formally proved in
Lean 4 inside `namespace Papers.arxiv_2309_06053` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`):

1. **Erratum 1 (`PrimaryAdjustment.lean`)**: `refute_eqs_completeness2_erratum1ADMG_H'`,
   `no_primaryAdjustmentSet_erratum1ADMG_G`, `refute_literal_thm3_second_part_erratum1DAG_GBar`,
   and `not_literal_thm3_second_part_even_for_DAGs` refute Eq. (5) and the literal second part of
   Theorem 3; repaired by `thm3_completeness_repaired` using conditioning set
   `((S' ∪ {X, Y}) \ {Z₁, Z₂})` and `IsMinimalTargetPrimaryAdjustmentSet`.
2. **Erratum 2 (`GraphExpansionTheorems.lean`, `Examples.lean`, `UnobservedExample.lean`)**:
   `erratum2_refute_H` and `erratum2_refute_K''` refute literal Algorithm 1 / Algorithm 3 /
   Theorem 4 (with trace discrepancies in `figWarmupDAG_step3` and `figUnobservedObsGraph_step4`);
   repaired by `graphExpandRec`, `confounderSelectQueue`, `thm4_soundness_repaired`, and
   `thm4_completeness_repaired`.
3. **Erratum 3 (`CommonCauses.lean`, `FindPrimary.lean`)**:
   `erratum3_commonCause_dag_counterexample` and `erratum3_commonCause_admg_counterexample` refute
   the literal Section 5.4 common-cause formula (repaired by `commonCauses`,
   `hasConfArcConn_iff_commonCauses_or_bidir`, and
   `not_hasConfArcConn_latentProjection_iff_commonCauses_eq_empty`), and
   `findPrimaryAlg2_incomplete_witness` exhibits incompleteness of the `if IsObserved(C)` branch in
   Algorithm 2 (repaired by `findPrimaryComplete`).

---

### Erratum 1: Equation (5) and the Second Part of Theorem 3

- **Source locations (`arXiv:2309.06053v3`)**:
  - Theorem 3 (Section 5.1, `main.tex:1585–1598`, especially lines `1595–1598`).
  - Eq. (5) and the preceding justification (Section 5.1, `main.tex:1607–1615`).

#### 1a. Dropping `{X, Y}` in Eq. (5) (Section 5.1, `main.tex:1607–1615`)

- **Statement as written**: After rewriting Eq. (4) via Corollary 2 as
  $$Z_1 \mathrel{\bowtie} Z_2 \mid (\tilde{S} \cup \{X,Y\}) \setminus \{Z_1, Z_2\} \quad \text{and} \quad \neg Z_1 \mathrel{\bowtie} Z_2 \mid (S \cup \{X,Y\}) \setminus \{Z_1, Z_2\},$$
  the text argues that since $Z_1, Z_2$ are not descendants of $X$ or $Y$, $\{X, Y\}$ can be dropped
  to obtain Eq. (5):
  $$Z_1 \mathrel{\bowtie} Z_2 \mid \tilde{S} \setminus \{Z_1, Z_2\} \quad \text{and} \quad \neg Z_1 \mathrel{\bowtie} Z_2 \mid S \setminus \{Z_1, Z_2\}.$$
- **Why this fails**: Although $Z_1, Z_2 \notin \mathrm{de}(X) \cup \mathrm{de}(Y)$, $X$ may still be
  an ancestor of $Y$ (when $X \to Y$ or $X \leadsto Y$) and can block a confounding arc
  $Z_1 \leftarrow \cdots \leftarrow X \to \cdots \to Y$ when $Z_2 = Y$ (so $X \notin \{Z_1, Z_2\}$).
  Removing $\{X, Y\}$ from the conditioning set leaves $X$ unconditioned and opens such paths even
  relative to $S \setminus \{Z_1, Z_2\}$.
- **Formal counterexample (`Papers/arxiv_2309_06053/PrimaryAdjustment.lean`)**:
  - `Papers.arxiv_2309_06053.erratum1ADMG_H'` (`Fin 4`: `0 = X, 1 = Y, 2 = Z₁, 3 = C`, directed
    edges `0 → 1, 2 → 1, 3 → 2, 3 → 1`, bidirected edge `0 ↔ 2`), proved acyclic by
    `isADMG_erratum1ADMG_H'`, with `isMinimalSufficientAdjustmentSet_erratum1ADMG_H'` ($S = \{2, 3\}$)
    and `ssubset_erratum1ADMG_H'` ($\tilde{S} = \{2\} \subset S$).
  - `Papers.arxiv_2309_06053.refute_eqs_completeness2_erratum1ADMG_H'` proves that no distinct pair
    $Z_1, Z_2 \in \tilde{S} \cup \{X, Y\}$ satisfies Eq. (5).

#### 1b. `(Z₁, Z₂)`-admissibility in the Second Part of Theorem 3 (Section 5.1, `main.tex:1595–1598`)

- **Statement as written**: Theorem 3 asserts the existence of a nonempty minimal primary
  adjustment set $C \subseteq S \setminus \tilde{S}$ for $(Z_1, Z_2)$ relative to
  $\tilde{S} \setminus \{Z_1, Z_2\}$.
- **Why this fails**: By definition of an adjustment set for $(Z_1, Z_2)$, $C$ must contain no
  descendants of $Z_1$ or $Z_2$. Yet vertices in $S \setminus \tilde{S}$ are only guaranteed to be
  non-descendants of $(X, Y)$: when $Z_1 \in \tilde{S}$ is an ancestor of some $C \in S \setminus \tilde{S}$,
  $C$ cannot be a $(Z_1, Z_2)$-adjustment set, regardless of whether one conditions on
  $\tilde{S} \setminus \{Z_1, Z_2\}$ or $(\tilde{S} \cup \{X, Y\}) \setminus \{Z_1, Z_2\}$.
- **Formal counterexamples (`Papers/arxiv_2309_06053/PrimaryAdjustment.lean`)**:
  - 4-vertex ADMG `Papers.arxiv_2309_06053.erratum1ADMG_G` (`isADMG_erratum1ADMG_G`,
    `isMinimalSufficientAdjustmentSet_erratum1ADMG_G`):
    `Papers.arxiv_2309_06053.no_primaryAdjustmentSet_erratum1ADMG_G` proves no
    $C \subseteq S \setminus \tilde{S}$ is primary for $(Z_1, Z_2)$ under either conditioning set,
    whereas `isMinimalTargetPrimaryAdjustmentSet_erratum1ADMG_G` confirms $\{3\}$ is minimal
    target-admissible primary.
  - 6-vertex pure DAG `Papers.arxiv_2309_06053.erratum1DAG_GBar` (`isDAG_erratum1DAG_GBar`,
    `isMinimalSufficientAdjustmentSet_erratum1DAG_GBar`, `ssubset_erratum1DAG_GBar`):
    `Papers.arxiv_2309_06053.no_primaryAdjustmentSet_erratum1DAG_GBar`,
    `Papers.arxiv_2309_06053.refute_literal_thm3_second_part_erratum1DAG_GBar`, and
    `Papers.arxiv_2309_06053.not_literal_thm3_second_part_even_for_DAGs` prove the literal second
    part of Theorem 3 fails universally even when restricted to pure DAGs.

#### 1c. Sharp Repair of Theorem 3

- Retain $\{X, Y\}$ in the conditioning set $T = (\tilde{S} \cup \{X, Y\}) \setminus \{Z_1, Z_2\}$, and
  replace `(Z₁, Z₂)`-admissibility of $C$ with **target-admissibility** relative to $(X, Y)$
  (`IsTargetPrimaryAdjustmentSet` and `IsMinimalTargetPrimaryAdjustmentSet` in
  `Papers/arxiv_2309_06053/Defs.lean`): $C \subseteq \{Z_1, Z_2\}^c$ is an adjustment set for
  $(X, Y)$ blocking all confounding arcs between $Z_1$ and $Z_2$ relative to $T$.
- Proved in full generality in `Papers.arxiv_2309_06053.thm3_completeness_repaired` and
  `Papers.arxiv_2309_06053.thm3_completeness_repaired_of_finite` (`PrimaryAdjustment.lean`), while
  the first part, Eq. (4), holds unconditionally (`thm3_completeness_latentProjection`
  and `thm3_completeness_confArc_sdiff`).

---

### Erratum 2: Theorem 4, Algorithm 1, and Algorithm 3 Conditioning Set and Admissibility

- **Source locations (`arXiv:2309.06053v3`)**:
  - Theorem 4 (Section 5, `main.tex:1710–1722`).
  - Algorithm 1 (Section 5, line 15, `main.tex:1755–1756`).
  - Algorithm 3 (lines 12–13, `main.tex:3197–3198`).
  - Worked example steps in Section 6 (`main.tex:2058`) and Appendix D (`main.tex:3700`).

#### Discrepancy

Both Algorithm 1 and Algorithm 3 call `FindPrimary((A, B); S \ {A, B})`, passing `S \ {A, B}`
instead of `\bar{S} \ {A, B} = (S ∪ {X, Y}) \ {A, B}`, and Theorem 4 hypothesizes `(A, B)`-primary
adjustment sets instead of `(X, Y)`-admissible primary adjustment sets. As a consequence of
Erratum 1:
1. Omitting $\{X, Y\}$ from the conditioning set allows `FindPrimary((A, B); S \ {A, B})` to return a
   vertex in $\{X, Y\}$, producing non-adjustment outputs that violate soundness and missing true
   minimal sufficient adjustment sets (violating completeness).
2. Requiring `(A, B)`-admissibility instead of `(X, Y)`-admissibility permits mediators in
   $\mathrm{de}(X) \cup \mathrm{de}(Y)$ to enter $S$, again violating soundness and completeness.

#### Formal Counterexamples and Worked-Trace Discrepancies

- **Counterexample 2a (`Papers/arxiv_2309_06053/GraphExpansionTheorems.lean`)**: 3-vertex ADMG
  `Papers.arxiv_2309_06053.erratum2ADMG_H` (`0 = X, 1 = Y, 2 = Z₁` with `0 → 1, 2 → 1, 0 ↔ 2`;
  `isADMG_erratum2ADMG_H`, minimal sufficient adjustment set
  `isMinimalSufficientAdjustmentSet_erratum2ADMG_H` for `{2}`).
  `Papers.arxiv_2309_06053.erratum2_refute_H` proves that the literal recursion
  `graphExpandRecLiteral` outputs `{2, 0}` (containing treatment `0`, so
  `¬ IsAdjustmentSet erratum2ADMG_H 0 1 {2, 0}`) and omits `{2}`.
- **Counterexample 2b (`Papers/arxiv_2309_06053/GraphExpansionTheorems.lean`)**: 4-vertex ADMG
  `Papers.arxiv_2309_06053.erratum2ADMG_K''` (`0 = X, 1 = Y, 2 = Z₁, 3 = M` with
  `0 → 3 → 1, 2 → 1, 0 ↔ 2`; `isADMG_erratum2ADMG_K''`,
  `isMinimalSufficientAdjustmentSet_erratum2ADMG_K''` for `{2}`).
  `Papers.arxiv_2309_06053.erratum2_refute_K''` proves that `graphExpandRecLiteral` outputs
  `{2, 3}` (containing mediator `3 ∈ strictDescendants 0`, so `¬ IsAdjustmentSet ... {2, 3}`) and
  omits `{2}`.
- **Worked-trace instances (`Examples.lean`, `UnobservedExample.lean`)**:
  - In Section 6 (`main.tex:2058`, `Papers.arxiv_2309_06053.figWarmupDAG_step3`), the text calls
    `FindPrimary((F, Y); ∅)` and obtains `{E}`; literally `{E}` (`{10}`) is not primary for `(F, Y)`
    relative to `∅` (leaving `F ← O → T → X → I → Y` unblocked), whereas `{E}` is minimal
    target-admissible primary for `(F, Y)` relative to `\bar{S} \ {F, Y} = {X}`.
  - In Appendix D (`main.tex:3700`, `Papers.arxiv_2309_06053.figUnobservedObsGraph_step4`), the text
    calls `FindPrimary((C, X); {B})` and obtains `{D}`; literally `{D}` is not a `(C, X)`-adjustment
    set because `C → D`, whereas `{D}` is minimal target-admissible primary for `(C, X)` relative to
    `\bar{S} \ {C, X} = {B, Y}` with respect to target `(X, Y)`.

#### Sharp Repair of Theorem 4 and Algorithms 1, 3

- Condition `FindPrimary` on `\bar{S} \ {A, B} = (S ∪ {X, Y}) \ {A, B}` and require target-admissible
  primary adjustment sets (`IsTargetPrimaryAdjustmentSet` / `IsMinimalTargetPrimaryAdjustmentSet`)
  in `graphExpandRec` and `confounderSelectQueue` (`Papers/arxiv_2309_06053/GraphExpansion.lean`).
- Full soundness, completeness, and priority invariance are proved for all finite ADMGs in
  `thm4_soundness_repaired_rec`, `thm4_soundness_repaired`, `thm4_completeness_repaired_rec`,
  `thm4_completeness_repaired`, `thm4_allMinimalTargetPrimarySets`
  (`GraphExpansionTheorems.lean`), and `confounderSelectQueue_eq_graphExpandRec` (`GraphExpansion.lean`).

---

### Erratum 3: Section 5.4 Common-Cause Characterization and `if IsObserved(C)` in Algorithm 2

- **Source locations (`arXiv:2309.06053v3`)**:
  - Common-cause characterization display (Section 5.4, `main.tex:1849–1853`).
  - Algorithm 2 (Section 5.4, lines 18–26, `main.tex:1828–1839`).

#### 3a. Common-Cause Characterization (Section 5.4, `main.tex:1849–1853`)

- **Statement as written**: For the latent projection $\mathcal{G}$ of an underlying causal ADMG
  $\bar{\mathcal{G}}$ with vertex set $\bar{\mathrm{V}}$, the text states
  $\neg A \mathrel{\leftrightsquigarrow} B \mid S \cup S'$ if and only if
  $$\mathcal{C}(A, B; S \cup S') := \{C \in \bar{\mathrm{V}} : C \rightsquigarrow A \mid S, S' \text{ and } C \rightsquigarrow B \mid S, S' \text{ in } \bar{\mathcal{G}}\} = \emptyset.$$
- **Why this requires refinement**:
  1. Even in a pure DAG $\bar{\mathcal{G}}$, the directed-path condition to $A$ must prohibit paths
     passing through $B$ (condition on $T \cup \{B\}$) and vice versa (condition on $T \cup \{A\}$),
     and must exclude $C \in T \cup \{A, B\}$. Without excluding $A$ and $B$ on the opposite directed
     paths, in a chain $C \to A \to B$ with $T = \emptyset$, we have $C \rightsquigarrow A \mid \emptyset$
     and $C \rightsquigarrow B \mid \emptyset$ (via $A$), yet $\neg A \mathrel{\leftrightsquigarrow} B \mid \emptyset$.
  2. When the underlying graph $\bar{\mathcal{G}}$ is an ADMG containing bidirected edges rather than
     a pure DAG, a confounding arc $A \mathrel{\leftrightsquigarrow} B \mid T$ can arise from an
     unblocked bidirected edge $U_1 \leftrightarrow U_2$ (with $U_1 = A$ or $U_1 \rightsquigarrow A \mid T \cup \{B\}$
     and $U_2 = B$ or $U_2 \rightsquigarrow B \mid T \cup \{A\}$) even when the common-cause set is empty.
- **Formal counterexamples and sharp repairs (`Papers/arxiv_2309_06053/CommonCauses.lean`)**:
  - `Papers.arxiv_2309_06053.literalCommonCauses` vs. repaired
    `Papers.arxiv_2309_06053.commonCauses`.
  - Pure DAG witness `erratum3_commonCause_dag_counterexample` on `chainDAGFinThree`
    (`0 → 2 → 1`): `0 ∈ literalCommonCauses chainDAGFinThree 2 1 ∅`, whereas
    `commonCauses chainDAGFinThree 2 1 ∅ = ∅` and `¬ HasConfArcConn chainDAGFinThree 2 1 ∅`.
  - ADMG witness `erratum3_commonCause_admg_counterexample` on `bowADMGFinTwo` (`0 → 1, 0 ↔ 1`):
    both `literalCommonCauses` and `commonCauses` are empty while
    `HasConfArcConn bowADMGFinTwo 0 1 ∅` holds via `0 ↔ 1`.
  - Exact repaired characterizations: `hasConfArcConn_iff_commonCauses_or_bidir` (general ADMGs),
    `hasConfArcConn_iff_nonempty_commonCauses_of_isDAG`,
    `not_hasConfArcConn_iff_commonCauses_eq_empty_of_isDAG` (pure DAGs), and
    `not_hasConfArcConn_latentProjection_iff_commonCauses_eq_empty` (latent projections of DAGs).

#### 3b. Incompleteness of `if IsObserved(C)` in Algorithm 2 (Section 5.4, `main.tex:1828–1839`)

- **Statement / pseudocode**: In Algorithm 2, when $\textsc{CommonCause}(A, B; T)$ returns an
  observed vertex $C$, the `if IsObserved(C)` branch pushes only $T \cup \{C\}$ and skips calling
  $\textsc{FindMediator}(A, B; C, S)$ (only the `else` branch for unobserved $C$ explores mediators).
- **Discrepancy**: As a result, Algorithm 2 is sound (`findPrimaryAlg2_sound`,
  `findPrimaryAlg2_sound_target`, `findPrimaryAlg2_minimal`, `findPrimaryAlg2_minimal_target`)
  but not complete for finding all minimal primary adjustment sets, even when all vertices are
  observed in a pure DAG, because a minimal primary adjustment set may replace an observed common
  cause $C$ by a mediator $M$ on $C \rightsquigarrow A$ or $C \rightsquigarrow B$.
- **Formal witness and complete branching repair (`Papers/arxiv_2309_06053/FindPrimary.lean`)**:
  - 4-vertex pure DAG `Papers.arxiv_2309_06053.alg2IncompleteDAG` (`2 → 3 → 0`, `2 → 1`;
    `isDAG_alg2IncompleteDAG`).
  - `Papers.arxiv_2309_06053.findPrimaryAlg2_incomplete_witness` proves that `{3}` (`{M}`) is a
    minimal primary (and minimal target-admissible primary) adjustment set for `(0, 1)` relative to
    `∅`, yet for every valid `IsCommonCauseOracle`, `findMediator`, `pop`, and `minimalOnly : Bool`,
    `{3} ∉ findPrimaryAlg2 ...`, whereas branching on both `C` (when observed) and mediators in
    `findPrimaryComplete` / `concreteFindPrimaryComplete` is sound, minimal, and complete
    (`findPrimaryComplete_sound`, `findPrimaryComplete_complete`, `findPrimaryComplete_complete_target`,
    `mem_concreteFindPrimaryCompleteTarget_true_iff`).

## Verification

```bash
lake build
lake exe runLinter --no-build \
  PaperLib.Statistics.Causal.DirectedMixedGraph \
  PaperLib.Statistics.Causal.MSeparation \
  PaperLib.Statistics.Causal.LatentProjection
lake exe module-system Papers.arxiv_2309_06053 \
  PaperLib.Statistics.Causal.DirectedMixedGraph \
  PaperLib.Statistics.Causal.MSeparation \
  PaperLib.Statistics.Causal.LatentProjection
lake exe axioms --module Papers.arxiv_2309_06053
```
