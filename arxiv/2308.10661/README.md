# Formalization of Ichishima & Muntaner-Batle (`arXiv:2308.10661`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Rikio Ichishima and Francesc A. Muntaner-Batle, *On the super edge-magicness of graphs with a specific degree sequence* (`arXiv:2308.10661`), built on `Mathlib` and canonical `PaperLib` graph theory modules under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On the super edge-magicness of graphs with a specific degree sequence*
- **Author(s)**: Rikio Ichishima, Francesc A. Muntaner-Batle
- **Copyright**: Copyright © 2023 Rikio Ichishima, Francesc A. Muntaner-Batle (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10661 (`arXiv:2308.10661v1`); arXiv math.CO (2023, submitted 2023-08-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized coverage**: All sound mathematical definitions, lemmas, theorems, corollaries, structural characterizations, partial solutions, and necessary conditions in Sections 1–3 of `main.tex` are formalized faithfully on canonical `SimpleGraph` carriers; the negative remark in Section 2 (`main.tex:207`) concerning $C(3, 5)$ is refuted directly (see the bullet below and [Formalization Notes](#formalization-notes)).
- **Open problems**: Open **Problems 1–4** in Sections 2–3 are open research questions rather than asserted theorems; we formalize the partial solution and reduction from Problem 1 to Problem 2, the necessary condition $4 \mid (m + n)$ for Problem 3, the cycle-block predicate `HasAllCycleBlocks` for Problem 4, the exact intervals $I_G$ along the degree sequence $4, 2, \dots, 2$, and positive/negative witnesses.
- **Section 2 remark on $C(3, 5)$ (`main.tex:207`, `arXiv:2308.10661`)**: The compiled text states *"An exhaustive computer search shows that $C(3,5)$ is not super edge-magic"*. Under all standing and local definitions (`IsSuperEdgeMagic`, `cycleOnePointUnion 3 5`, `IsTwoCycleOnePointUnion`), $C(3, 5)$ is super edge-magic (valences $19$ and $20$) and perfect super edge-magic ($I_{C(3,5)} = \sigma_{C(3,5)} = \{19, 20\}$), proved under standard Lean axioms by `Papers.arxiv_2308_10661.isSuperEdgeMagic_cycleOnePointUnion_three_five`, `Papers.arxiv_2308_10661.exists_labeling_nineteen_cycleOnePointUnion_three_five`, `Papers.arxiv_2308_10661.exists_labeling_twenty_cycleOnePointUnion_three_five`, `Papers.arxiv_2308_10661.IsTwoCycleOnePointUnion.isSuperEdgeMagic_of_three_five`, and `Papers.arxiv_2308_10661.isPerfectSuperEdgeMagic_cycleOnePointUnion_three_five` (with standing-hypothesis non-vacuity witness `Papers.arxiv_2308_10661.cycleOnePointUnion_three_five_satisfies_paper_hypotheses`); no formal lemma, theorem, or corollary in the paper depends on this remark (see [Formalization Notes](#formalization-notes)).

## Module Structure

- [`Papers/arxiv_2308_10661/`](Papers/arxiv_2308_10661/) — Entry module exporting all paper submodules.
- [`Papers/arxiv_2308_10661/Basic.lean`](Papers/arxiv_2308_10661/Basic.lean) — Degree sequence predicates (`HasDegreeSequence`, `HasSpecificDegreeSequence`), weighted degree sum and candidate valence identities (`sum_degree_mul_of_deg_four`, `candidateValence_of_deg_four`), consecutive edge-sum characterization (`lemma_trivial`, `lemma_trivial_extension`), parity obstruction (`lemma_not_SEM`), and even-order non-super-edge-magicness (`theorem_main_1`, `theorem_main_1_of_hasDegreeSequence`).
- [`Papers/arxiv_2308_10661/CycleUnion.lean`](Papers/arxiv_2308_10661/CycleUnion.lean) — Two-cycle one-point union $C(m, n)$ (`cycleOnePointUnion`, `IsTwoCycleOnePointUnion`) built on `SimpleGraph.onePointUnionPair`, computable `Fintype`/`DecidableEq`/`DecidableRel` instances, arbitrary-basepoint invariance (`isTwoCycleOnePointUnion_onePointUnionPair_cycleGraph`), degree and edge-count formulas, connectivity, and odd-sum obstruction (`not_isSuperEdgeMagic_cycleOnePointUnion_of_odd`, derived directly from `theorem_main_1`, plus the $C(3, 4)$ witness).
- [`Papers/arxiv_2308_10661/CactusStructure.lean`](Papers/arxiv_2308_10661/CactusStructure.lean) — Pointed path-attachment isomorphism (`cycleOnePointUnionIsoAttachGraph`), cactus and two-cycle-block structure (`isCactus_cycleOnePointUnion`, `isCycleBlock_of_isBlock_cycleOnePointUnion`, `blockCount_cycleOnePointUnion`), $m$-uniformity iff $m = n$ (`isUniformCactus_cycleOnePointUnion_iff`), and `HasAllCycleBlocks`.
- [`Papers/arxiv_2308_10661/ProblemsAndConclusions.lean`](Papers/arxiv_2308_10661/ProblemsAndConclusions.lean) — Partial solution to Problem 1 and reduction to Problem 2 (`mod_four_eq_zero_and_seven_le_of_odd_of_isSuperEdgeMagic`), necessary condition $4 \mid (m + n)$ for $C(m, n)$ with $C(3, 3)$ witness, exact formulas for `superEdgeMagicInterval` and `superEdgeMagicValences` on degree sequence $4, 2, \dots, 2$, explicit counterexamples and perfectness for $C(3, 5)$, and explicit super edge-magicness, perfectness, and $4$-uniformity of $C(4, 4)$.

## Source Correspondence

| Source (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2308_10661` | Notes |
| :--- | :--- | :--- |
| Sec. 1 (L86–89): Super edge-magic labeling & valence | `SimpleGraph.IsSuperEdgeMagicLabeling`, `SimpleGraph.IsSuperEdgeMagic` | Reused from `PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Basic` |
| Sec. 1 (`\label{trivial}`, L93–106) | `lemma_trivial`, `lemma_trivial_extension` | Consecutive edge-sum characterization and explicit valence extension |
| Sec. 1 (L115–116): Degree sequence $4, 2, \dots, 2$ | `HasDegreeSequence`, `HasSpecificDegreeSequence` | Equivalence proved in `hasSpecificDegreeSequence_iff_hasDegreeSequence` |
| Sec. 1 (L117–119): Family $C(m, n)$ | `cycleOnePointUnion`, `IsTwoCycleOnePointUnion` | Built on `SimpleGraph.onePointUnionPair`; two cycle blocks |
| Sec. 1 (`\label{not_SEM}`, L124–128) | `lemma_not_SEM` | Recalls `SimpleGraph.not_isSuperEdgeMagic_of_forall_even_degree_of_mod_four` (`PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Parity`) |
| Sec. 2 (`\label{main_1}`, L133–170) | `theorem_main_1`, `theorem_main_1_of_hasDegreeSequence` | Generalized by omitting redundant `6 ≤ n` hypothesis (forced by `HasSpecificDegreeSequence.six_le_card_of_even`) |
| Sec. 2 (`\label{main_2}`, L175–178) | `not_isSuperEdgeMagic_cycleOnePointUnion_of_odd`, `IsTwoCycleOnePointUnion.not_isSuperEdgeMagic_of_odd` | Derived directly from `theorem_main_1` |
| Sec. 2 (L187–197): Partial solution to Problem 1 & Problem 2 | `even_card_edgeFinset_of_odd_of_hasSpecificDegreeSequence`, `not_isSuperEdgeMagic_of_odd_of_mod_four_ne_zero`, `not_isSuperEdgeMagic_of_card_eq_five`, `mod_four_eq_zero_and_seven_le_of_odd_of_isSuperEdgeMagic` | Rules out $n = 5$ and $\lvert E\rvert \not\equiv 0 \pmod{4}$ |
| Sec. 2 (L199–205): Necessary condition & Problem 3 | `not_isSuperEdgeMagic_cycleOnePointUnion_of_mod_four_ne_zero`, `four_dvd_add_of_isSuperEdgeMagic_cycleOnePointUnion`, `IsTwoCycleOnePointUnion.four_dvd_add_of_isSuperEdgeMagic` | Shows $4 \mid (m + n)$; $C(3, 3)$ witnesses the $2 \pmod 4$ case |
| Sec. 2 (L207): Claim that $C(3, 5)$ is not SEM | `exists_labeling_nineteen_cycleOnePointUnion_three_five`, `isSuperEdgeMagic_cycleOnePointUnion_three_five`, `IsTwoCycleOnePointUnion.isSuperEdgeMagic_of_three_five`, `isPerfectSuperEdgeMagic_cycleOnePointUnion_three_five`, `cycleOnePointUnion_three_five_satisfies_paper_hypotheses` | Refuted; see [Formalization Notes](#formalization-notes) |
| Sec. 3 (`\label{Problem_4}`, L215–218): All-cycle-block graphs | `HasAllCycleBlocks`, `hasAllCycleBlocks_cycleOnePointUnion`, `isCactus_cycleOnePointUnion`, `isCycleBlock_of_isBlock_cycleOnePointUnion` | Connected graphs whose blocks are all cycle blocks |
| Sec. 3 (L221–241): $S_G$, $I_G$, $\sigma_G$, perfectness | `SimpleGraph.superEdgeMagicValenceCandidates`, `superEdgeMagicInterval`, `superEdgeMagicValences`, `IsPerfectSuperEdgeMagic`, plus exact degree-sequence formulas and $C(3, 5)$, $C(4, 4)$ witnesses | Reused from `PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Intervals` and `Perfect` |

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build --no-ansi -q PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Parity 'Papers.arxiv_2308_10661'
lake exe runLinter --no-build PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Parity 'Papers.arxiv_2308_10661'
lake exe module-system PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Parity 'Papers.arxiv_2308_10661'
lake exe axioms --module PaperLib.Combinatorics.SimpleGraph.EdgeMagic.Parity
lake exe axioms --module 'Papers.arxiv_2308_10661'
```

## Formalization Notes

This file records statement discrepancies observed during the Lean 4 formalization of Rikio Ichishima and Francesc A. Muntaner-Batle, *On the super edge-magicness of graphs with a specific degree sequence* (`arXiv:2308.10661`, `main.tex`).

### 1. $C(3, 5)$ is super edge-magic (Section 2, line 207)

- **Source location**: `main.tex`, Section 2, line 207 (`arXiv:2308.10661`).
- **Source statement**: Following Problem 3, the text states:
  > *"An exhaustive computer search shows that $C(3,5)$ is not super edge-magic but is this true in general?"*
- **Mathematical discrepancy**: Under the paper's exact definition of super edge-magicness (`IsSuperEdgeMagic`) and $C(3, 5)$ (`cycleOnePointUnion 3 5`, order $7$, size $8$, consisting of a $3$-cycle $C_3$ and a $5$-cycle $C_5$ sharing a single vertex $c$), $C(3, 5)$ **is** super edge-magic — and in fact **perfect super edge-magic** with $I_{C(3,5)} = \sigma_{C(3,5)} = \{19, 20\}$.
- **Explicit counterexample**: Label the $7$ vertices of $C(3, 5)$ bijectively with $\{1, \dots, 7\}$ by assigning:
  - shared center $c \mapsto 2$,
  - remaining $C_3$ vertices $(u_1, u_2) \mapsto (5, 6)$ (edges $c u_1, u_1 u_2, u_2 c$),
  - remaining $C_5$ vertices $(v_1, v_2, v_3, v_4) \mapsto (4, 1, 3, 7)$ (edges $c v_1, v_1 v_2, v_2 v_3, v_3 v_4, v_4 c$).

  The induced edge sums $g(x) + g(y)$ are:
  $$2 + 5 = 7, \quad 5 + 6 = 11, \quad 6 + 2 = 8, \quad 2 + 4 = 6, \quad 4 + 1 = 5, \quad 1 + 3 = 4, \quad 3 + 7 = 10, \quad 7 + 2 = 9,$$
  which equal $\{4, 5, 6, 7, 8, 9, 10, 11\}$ — eight consecutive integers. By Lemma 1.1 (`lemma_trivial_extension`), this extends to a super edge-magic labeling of $C(3, 5)$ with valence $7 + 8 + 4 = 19$ (assigning edge labels $k - (g(x) + g(y)) \in \{8, \dots, 15\}$). Its dual labeling ($v \mapsto 8 - g(v)$ on vertices and $e \mapsto 23 - f(e)$ on edges) is a super edge-magic labeling of valence $20$. Moreover, for any graph of order $7$ with degree sequence $4, 2, 2, 2, 2, 2, 2$, the candidate valence interval is $I_G = \{19, 20\}$, so $I_{C(3,5)} = \sigma_{C(3,5)} = \{19, 20\}$.
- **Formal verification in Lean**: Verified in `Papers/arxiv_2308_10661/ProblemsAndConclusions.lean` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):
  - `Papers.arxiv_2308_10661.exists_labeling_nineteen_cycleOnePointUnion_three_five`
  - `Papers.arxiv_2308_10661.exists_labeling_twenty_cycleOnePointUnion_three_five`
  - `Papers.arxiv_2308_10661.isSuperEdgeMagic_cycleOnePointUnion_three_five`
  - `Papers.arxiv_2308_10661.IsTwoCycleOnePointUnion.isSuperEdgeMagic_of_three_five`
  - `Papers.arxiv_2308_10661.cycleOnePointUnion_three_five_satisfies_paper_hypotheses`
  - `Papers.arxiv_2308_10661.superEdgeMagicInterval_cycleOnePointUnion_three_five`
  - `Papers.arxiv_2308_10661.superEdgeMagicValences_cycleOnePointUnion_three_five`
  - `Papers.arxiv_2308_10661.isPerfectSuperEdgeMagic_cycleOnePointUnion_three_five`
- **Impact on the paper**: Every formal theorem, lemma, and corollary in Sections 1–3 (`lemma_trivial`, `lemma_not_SEM`, `theorem_main_1`, Corollary 2.1, the partial solution to Problem 1, and the necessary condition $4 \mid (m + n)$ for $C(m, n)$) holds unconditionally as stated and no downstream result depends on the remark at line 207; $C(3, 5)$ provides a positive $k = 2$ ($4k - 3 = 5$) instance for Problems 2–4.

### 2. Minor scoping notes in formalized statements

- **Theorem 2.1**: The source statement includes $n \ge 6$ alongside even order $n$ and degree sequence $4, 2, \dots, 2$. Because any simple graph with a vertex of degree $4$ has order at least $5$ (`HasSpecificDegreeSequence.five_le_card`) and even order forces $n \ge 6$ (`HasSpecificDegreeSequence.six_le_card_of_even`), `theorem_main_1` is stated without the redundant `6 ≤ Fintype.card V` hypothesis and strictly generalizes the source statement.
- **Lemma 1.1**: When $E(G) = \emptyset$, $\min S$ is empty; `lemma_trivial_extension` guards the `IsLeast` and explicit-range clauses with `G.edgeSet.Nonempty`, while preserving the full labeling extension unconditionally.
