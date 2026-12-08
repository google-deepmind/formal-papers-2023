# Do We Become Wiser with Time? On Causal Equivalence with Tiered Background Knowledge

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Christine W. Bang and Vanessa Didelez, *Do we become wiser with time? On
causal equivalence with tiered background knowledge* (`arXiv:2306.01638v1`, UAI 2023), verified
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All sound definitions, algorithms, lemmas, theorems, corollaries, and illustrative examples in the
compiled source (`arXiv:2306.01638v1`, Sections 2–4 and Supplement Sections A, B, D, and E) are
formalized under standard Lean axioms, **except** that the literal sufficiency (`⇐`) direction of
Theorem 2 (`main.tex:363-370`) and literal Corollary 4.1 (`main.tex:418-429`) do not hold as stated
under the paper's standing assumptions and are formally negated under standard Lean axioms (see
`## Formalization Notes`). No downstream results depend on those two literal sufficiency
statements; the necessity (`⇒`) direction of Theorem 2 holds as stated, and sharp repaired
sufficiency characterizations under Meek-1-initial covering are proved alongside finite-graph
counterexamples.

## Formalization Notes

All notes below refer to the compiled source `main.tex` of
`arXiv:2306.01638v1` (Christine W. Bang and Vanessa Didelez, *Do we become wiser with time? On
causal equivalence with tiered background knowledge*).

1. **Sufficiency ("if") direction of Theorem 2 (`main.tex:363-370`; proof at
   `main.tex:1057-1062`)**:
   - *Compiled statement*: For a CPDAG $\mathcal{C}$ and distinct compatible consistent tiered
     orderings $\tau_1, \tau_2$, the tiered MPDAGs $\mathcal{G}_1$ and $\mathcal{G}_2$ are equal if
     and only if (i) $\mathcal{C}_u^{\tau_1}$ and $\mathcal{C}_u^{\tau_2}$ agree on the first
     cross-tier edge on any earliest unshielded path (Definition 5, `main.tex:354-356`), and (ii)
     $\mathcal{C}_u^{\tau_1}$ and $\mathcal{C}_u^{\tau_2}$ agree on any fully shielded cross-tier
     edge ($\mathrm{adj}(A) \setminus \{B\} = \mathrm{adj}(B) \setminus \{A\}$, `main.tex:358`).
   - *Note*: The necessity ("only if") direction holds as stated (formalized in
     `Papers.arxiv_2306_01638.theorem2_necessity` in `Papers/arxiv_2306_01638/Comparison.lean`).
     In the sufficiency ("if") proof at `main.tex:1059-1061`, however, agreement on the first
     cross-tier edge is invoked on an arbitrary unshielded path $\pi$ rather than an *earliest*
     unshielded path. An undirected edge $A - B$ in $\mathcal{C}_u$ can fail to be fully shielded
     because it extends on one side to an unshielded path $\langle A, B, C \rangle$, while every
     neighbor $W$ of $A$ other than $B$ is also adjacent to $B$ (so $A \to B$ is shielded upstream
     and cannot be oriented by Meek's 1st rule) and an earlier unshielded path
     $\langle W, B, C \rangle$ shares the subpath $\langle B, C \rangle$, rendering
     $\langle A, B, C \rangle$ non-earliest.
   - *Counterexample, formal negation, and sharp characterization*: On the 4-vertex DAG
     $\mathcal{D}$ with arcs $W \to A$, $W \to B$, $A \to B$, $B \to C$ (whose CPDAG
     $\mathcal{C} = \mathcal{C}_u$ is connected, chordal, and completely undirected), the two
     surjective tiered orderings $\tau_1 = (1, 2, 2, 2)$ and $\tau_2 = (1, 2, 3, 3)$ on
     $(W, A, B, C)$ both encode $\mathcal{D}$ ($\tau_2$ refines $\tau_1$) and satisfy both (i) and
     (ii), yet $A - B$ remains undirected in $\mathcal{G}_1$ while $A \to B$ is oriented in
     $\mathcal{G}_2$. This 4-vertex witness is proved in
     `Papers.arxiv_2306_01638.theorem_2_sufficiency_counterexample`
     (`Papers/arxiv_2306_01638/Errata.lean`), and the standing-hypothesis non-vacuity and
     universe-polymorphic negation under all standing assumptions of Sections 2 and 4 (finite
     nonempty vertex type `Type u`, connected chordal CPDAG, distinct normalized compatible tiered
     orderings jointly encoding a common true DAG) under standard Lean axioms are proved in
     `Papers.arxiv_2306_01638.errata4_joint_witness`,
     `Papers.arxiv_2306_01638.theorem2_standing_hypotheses_nonvacuous`, and
     `Papers.arxiv_2306_01638.theorem2_sufficiency_false`
     (`Papers/arxiv_2306_01638/Refutations.lean`). Replacing (i)–(ii) by agreement on
     *Meek-1-initial* cross-tier edges of $\mathcal{C}_u^\tau$ (cross-tier edges $X \to Y$ not
     preceded by any unshielded path in $\mathcal{C}_u$ starting with a cross-tier edge), or adding
     the Meek-1-initial covering hypothesis, yields an exact necessary and sufficient graphical
     criterion (`Papers.arxiv_2306_01638.knowledgeEquiv_tiered_iff_meek1Initial` in
     `Meek1Initial.lean` and `Papers.arxiv_2306_01638.theorem2_repaired_sufficiency` in
     `Comparison.lean`; Examples 3–5 in `Papers/arxiv_2306_01638/Examples.lean` satisfy this
     covering condition).

2. **Corollary 4.1 (`main.tex:418-429`; proof at `main.tex:1066-1074`)**:
   - *Compiled statement*: Under hypotheses (i) every first cross-tier edge on an earliest
     unshielded path in $\mathcal{C}_u^{\tau_2}$ is a cross-tier edge in $\mathcal{C}_u^{\tau_1}$
     and (ii) every fully shielded cross-tier edge in $\mathcal{C}_u^{\tau_2}$ is a cross-tier edge
     in $\mathcal{C}_u^{\tau_1}$, $\tau_1$ is more informative than $\tau_2$ given $\mathcal{C}$ if
     either (iii) $\mathcal{C}_u^{\tau_1}$ has an additional first cross-tier edge on an earliest
     unshielded path or (iv) $\mathcal{C}_u^{\tau_1}$ has more fully shielded cross-tier edges than
     $\mathcal{C}_u^{\tau_2}$.
   - *Counterexample, formal negation, and sharp characterization*: By the same upstream-shielded
     edge mechanism as in Theorem 2, conditions (i) and (ii) do not prevent
     $\mathcal{C}_u^{\tau_2}$ from orienting a half-shielded cross-tier edge $A \to B$ on a
     non-earliest unshielded path $\langle A, B, C \rangle$ that remains undirected in
     $\mathcal{G}_1$. Two connected 5-vertex chordal CPDAG witnesses—both jointly encoding a common
     true DAG—satisfy (i), (ii), and (iv) (`errataDag5a`,
     `Papers.arxiv_2306_01638.errata5a_joint_witness`,
     `Papers.arxiv_2306_01638.corollary_4_case_iv_counterexample`) as well as (i), (ii), and
     (iii) (`errataDag5b`, `Papers.arxiv_2306_01638.errata5b_joint_witness`,
     `Papers.arxiv_2306_01638.corollary_4_case_iii_counterexample`) while
     $\mathcal{G}_2$ orients $A \to B$ and $\mathcal{G}_1$ leaves $A - B$ undirected, so
     $\mathcal{G}_1$ is not contained in $\mathcal{G}_2$. Universe-polymorphic formal negations
     under standard Lean axioms for both `(i) ∧ (ii) ∧ (iv)` and `(i) ∧ (ii) ∧ (iii)` are proved
     in `Papers.arxiv_2306_01638.corollary4_literal_false_iv` and
     `Papers.arxiv_2306_01638.corollary4_literal_false_iii`
     (`Papers/arxiv_2306_01638/Refutations.lean`). Adding the Meek-1-initial covering hypothesis
     restores Corollary 4.1 (`Papers.arxiv_2306_01638.corollary4_repaired_sufficiency` in
     `Comparison.lean`, along with `Papers.arxiv_2306_01638.isMoreInformative_tiered_iff_meek1Initial`
     and `Papers.arxiv_2306_01638.isStrictlyMoreInformative_tiered_iff_meek1Initial` in
     `Meek1Initial.lean`).

3. **Downstream results**: None — no subsequent lemmas, theorems, corollaries, or examples in
   `arXiv:2306.01638v1` depend on the literal sufficiency direction of Theorem 2 or literal
   Corollary 4.1 (Examples 1–5 and the Section 4.4 cohort-study example are proved in
   `Papers/arxiv_2306_01638/Examples.lean`).

## Source & Attribution

- **Title**: *Do we become wiser with time? On causal equivalence with tiered background knowledge*
- **Author(s)**: Christine W. Bang, Vanessa Didelez
- **Copyright**: Copyright © 2023 Christine W. Bang, Vanessa Didelez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.01638 (`arXiv:2306.01638v1`); arXiv stat.ML (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization is verified entirely under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with no additional axioms or external hypotheses, using shared canonical graph and
graphical-model carriers (`MixedGraph`, `Digraph`, and `SimpleGraph`). Empirical simulation plots
(Section 4.3, Figure 5, and Supplement Section C, Figures C.1, C.2, and C.3) and the narrative
discussion of the cohort study (Section 4.4) contain no additional theorem statements beyond the
graphical orientation mechanisms proved in Sections 3–4 (the 9-vertex cohort graph in Figure 6
is formally verified in `Papers/arxiv_2306_01638/Examples.lean`).

## Module Map

- **Shared `PaperLib` foundations** (proved under standard Lean axioms):
  - `PaperLib.Combinatorics.SimpleGraph.Chordal.MoralOrientation`: acyclic moral
    (v-structure-free) orientations of chordal graphs, simplicial-sink extensions, and the
    Dirac–Meek–Maathuis clique-root parent-set realization theorem.
  - `PaperLib.Probability.GraphicalModel.PartiallyDirectedGraph`: PDAGs, partially directed
    cycles, Lauritzen–Wermuth–Frydenberg chain graphs, and chain-component decomposition.
  - `PaperLib.Probability.GraphicalModel.MeekRules`: Meek's orientation rules 1–4, closures,
    and preservation of DAG extensions and v-structures.
  - `PaperLib.Probability.GraphicalModel.MarkovEquivalence`: Chickering's covered-arc reversal
    lemma and the Verma–Pearl characterization of Markov equivalence of directed acyclic graphs via
    skeleton and immoralities.
  - `PaperLib.Probability.GraphicalModel.EssentialGraph`: pattern graphs, essential graphs
    (CPDAGs), and the Andersson–Madigan–Perlman / Meek characterization of CPDAGs.
- **Paper formalization** (`namespace Papers.arxiv_2306_01638`):
  - `Papers/arxiv_2306_01638/`: root umbrella module exporting all formalized paper modules.
  - `Papers/arxiv_2306_01638/Defs.lean`: background knowledge encoding and consistency
    (Definitions 1–2, Assumptions 1–2, Algorithm 1), tiered orderings and cross-tier edges
    (Definitions 3–4), operational and semantic MPDAGs, and informativeness/equivalence relations.
  - `Papers/arxiv_2306_01638/PathDefs.lean`: PDAG $d$-separation (Definition A.1), possibly causal
    and $b$-possibly causal paths (Definition B.1), generalized and $b$-adjustment criteria, local
    and joint IDA parent-set multisets (Algorithms B.1–B.2), earlier/earliest paths (Definition 5),
    fully shielded edges, and Meek-1-initial cross-tier edges.
  - `Papers/arxiv_2306_01638/Properties.lean`: sufficiency of Meek's 1st rule for tiered MPDAGs and
    equivalence of operational and semantic tiered MPDAGs (Lemma 3.1), absence of partially directed
    cycles (Theorem 1), chordal chain-graph structure (Corollary 3.1), and bidirectional ancestor
    realizability along undirected paths (Section 3.1).
  - `Papers/arxiv_2306_01638/AdjustmentAndIda.lean`: equivalence of $b$-possibly causal and
    possibly causal paths in tiered MPDAGs (Corollary D.1), equivalence of the generalized
    adjustment and $b$-adjustment criteria (Corollary 3.2), independence of intra-component moral
    orientations from directed arcs (Lemma D.1), and exact validity and multiplicity-ratio
    preservation of local and joint IDA (Corollary 3.3).
  - `Papers/arxiv_2306_01638/Meek1Initial.lean`: first-cross-tier predicates, unimodality along
    unshielded undirected paths, fully shielded edge characterizations, and exact graphical
    criteria for tiered MPDAG equivalence and informativeness via Meek-1-initial cross-tier edges.
  - `Papers/arxiv_2306_01638/Comparison.lean`: unconditional proof of the necessity direction of
    Theorem 2 (`theorem2_necessity`) and sharp repaired sufficiency characterizations for Theorem 2
    and Corollary 4.1 under Meek-1-initial covering (`theorem2_repaired_sufficiency`,
    `corollary4_repaired_sufficiency`).
  - `Papers/arxiv_2306_01638/Examples.lean`: complete verification of Examples 1–5 (including
    Figures 1, 2, 3, and 4) and the 9-vertex cohort-study graph from Section 4.4 (Figure 6).
  - `Papers/arxiv_2306_01638/Errata.lean`: explicit 4-vertex and 5-vertex connected chordal CPDAG
    counterexamples (`theorem_2_sufficiency_counterexample`, `corollary_4_case_iv_counterexample`,
    `corollary_4_case_iii_counterexample`).
  - `Papers/arxiv_2306_01638/Refutations.lean`: joint single-DAG consistency witnesses,
    standing-hypothesis non-vacuity (`theorem2_standing_hypotheses_nonvacuous`), and
    universe-polymorphic formal refutations (`theorem2_sufficiency_false`,
    `corollary4_literal_false_iv`, `corollary4_literal_false_iii`).
