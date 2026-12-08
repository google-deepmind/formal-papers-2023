# Formalization of `arXiv:2301.09833v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Moshe Y. Vardi and Zhiwei Zhang, *"Solving Quantum-Inspired Perfect Matching Problems via Tutte's Theorem-Based Hybrid Boolean Constraints"* (`arXiv:2301.09833v2`).

## Source & Attribution

- **Title**: *Solving Quantum-Inspired Perfect Matching Problems via Tutte's Theorem-Based Hybrid Boolean Constraints*
- **Author(s)**: Moshe Y. Vardi, Zhiwei Zhang
- **Copyright**: Copyright © 2023 Moshe Y. Vardi, Zhiwei Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09833 (`arXiv:2301.09833v2`); arXiv cs.AI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Both discrepancies below concern literal formulas or statements in Moshe Y. Vardi and Zhiwei Zhang, *"Solving Quantum-Inspired Perfect Matching Problems via Tutte's Theorem-Based Hybrid Boolean Constraints"* (`arXiv:2301.09833v2`, `mainPaper.tex`). Each literal statement is disproved on genuine carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and the intended amended theorem is proved in full along with all downstream results. (In `v2`, the authors corrected the transposed vertex–color indices in Section 5.2 `RemainingEdges` at `mainPaper.tex:356`.)

---

### 1. Section 5.1 Equation (1): Omitted Edge-Color Compatibility in QBF Encoding

- **Source location**: `mainPaper.tex:314, 318–334`.
- **Literal claim**: `PM = { ExactOne({ edge_e }_{e ∈ adj(v)}) }_{v ∈ V}` (`mainPaper.tex:314`) is used verbatim inside the $\forall$-$\exists$ QBF
  $$\forall\{\texttt{vc}_v^i\}_{v\in V, 1\le i\le d}\; \exists\{\texttt{edge}_e\}_{e\in E},\; (\texttt{ValidColoring}\wedge \texttt{LegalColoring})\to \texttt{PM}$$
  (`mainPaper.tex:318–324`), with the claim that Equation (1) is satisfiable if and only if $G$ satisfies `FORALL-PMVC` (`mainPaper.tex:334`).
- **Note**: `PM` imposes no compatibility constraint linking `edge_e` to the endpoint vertex colors `vc_u^a` and `vc_v^b`. Consequently, whenever $\mathcal{C} \neq \emptyset$, literal Equation (1) ignores the vertex coloring completely and reduces to uncolored perfect matching existence in $G$ (`Papers.arxiv_2301_09833.rawQBFHolds_iff_exists_isPerfectMatching`).
- **Formal counterexample**: `Papers.arxiv_2301_09833.not_rawQBFHolds_iff_forallPMVC` in [`Encodings.lean`](Papers/arxiv_2301_09833/Encodings.lean):
  - Take $V = \mathrm{Fin}\ 2$, $d = 2$ colors, $\mathcal{C} = \texttt{GHZ}(2, 2)$, and the graph $G$ with a single monochromatic red edge `s((0, 0), (1, 0))`.
  - $G$ has an uncolored perfect matching using that single edge, so `rawQBFHolds G (ghzLegalFormula (Fin 2) 2)` holds.
  - However, $G$ fails `FORALL-PMVC` for `GHZ(2, 2)` because the all-blue coloring `fun _ ↦ 1` admits no compatible perfect matching.
- **Formalization**: Conjoin color-compatibility clauses `pmColorAgreement` (`edge_e → vc_v^{endpointColor e v}` for every incident endpoint `v` of `e`) with `pmEncoding G` inside the existential quantifier (`qbfHolds`). Equivalence with `G.SatisfiesForallPMVC C` is proved in `Papers.arxiv_2301_09833.qbfHolds_iff_forallPMVC`.

---

### 2. Appendix B Proposition 6: Swapped Colors on the Deleted Bi-Colored Edge of `DickeGraph(n, k)`

- **Source location**: `mainPaper.tex:571–576` (Proposition 6, Appendix B).
- **Literal claim**: Removing an edge `{(u, blue), (v, red)}` with $v \in V_1$, $u \in V_2$ from `DickeGraph(n, k)` yields a graph that violates the `FORALL-PMVC` condition for `Dicke(n, k)` (`mainPaper.tex:571–573`).
- **Note**: In the paper's proof (`mainPaper.tex:574–576`), the adversarial coloring colors $u \in V_2$ red (and all other vertices in $V_2$ blue) and colors $v \in V_1$ blue (and all other vertices in $V_1$ red). Under this coloring, $v$ has color blue and $u$ has color red, so $u$ and $v$ become isolated in $G_c$ only when the *red–blue* edge `{(u, red), (v, blue)}` ($v \in V_1, u \in V_2$) is deleted—not `{(u, blue), (v, red)}`. In fact, whenever $n$ is even and $2k < n$, deleting `{(u, blue), (v, red)}` always leaves a graph satisfying `FORALL-PMVC` for `Dicke(n, k)`: in any Dicke coloring $c$, the red subset $R_1 \subseteq V_1$ has $|R_1| \le k$ while $|B_2| = n - k - |R_2| = (n - 2k) + |R_1| \ge |R_1| + 1$ (since $2k < n$ and $n$ is even give $n - 2k \ge 2$), so $|B_2 \setminus \{u\}| \ge |R_1|$ and every red vertex in $V_1$ can still be matched to a distinct blue vertex in $V_2 \setminus \{u\}$, avoiding `{(u, blue), (v, red)}`.
- **Formal counterexamples**:
  - `Papers.arxiv_2301_09833.dickeGraph_erase_blue_red_satisfiesForallPMVC` in [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean): for all `Even n`, `2 * k < n`, `u v : Fin n` with `k ≤ u.1`, `(dickeGraphErase n k s((u, 1), (v, 0))).SatisfiesForallPMVC (dickeColorings (Fin n) k)`.
  - `Papers.arxiv_2301_09833.not_dickeGraph_erase_blue_red_violates_6_2` in [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean): explicit counterexample on `DickeGraph(6, 2)` from Figure 2 (`mainPaper.tex:555`), deleting `{(2, blue), (0, red)}`.
  - `Papers.arxiv_2301_09833.not_dickeGraph_erase_blue_red_violates` in [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean): formal refutation of the literal universal statement of Proposition 6.
- **Adjusted formulation and boundary analysis**:
  - `Papers.arxiv_2301_09833.dickeGraph_erase_red_blue_violates` in [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean): deleting `{(u, red), (v, blue)}` ($v \in V_1$, $u \in V_2$) from `DickeGraph(n, k)` violates `FORALL-PMVC` for `Dicke(n, k)` for every admissible $n, k, u, v$ (including $n = 2k$), matching the paper's proof (`mainPaper.tex:574–576`).
  - `Papers.arxiv_2301_09833.dickeGraph_erase_blue_red_violates_of_eq` in [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean): proves that at the exact boundary $n = 2k$, deleting `{(u, blue), (v, red)}` ($v \in V_1$, $u \in V_2$) also violates `FORALL-PMVC`.

## Scope & Coverage

- **Mathematical coverage**: All definitions, constructions, algorithms, propositions, theorems, figure examples, and complexity results from Sections 2–5 and Appendices A–B of `mainPaper.tex` (`arXiv:2301.09833v2`) are formalized on canonical shared `Mathlib` (`Graph`, `SimpleGraph.tutte`), `TauCeti` (`Graph.IsPerfectMatching`), and `PaperLib` (`PropositionalLogic.PropFormula`, `Computability.InCoNP`, `ArrayMachine`, `BitChunkList`) carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.
- **Open questions and non-theorem remarks (`v2`)**: Section 3 Open Questions 1–2 (`mainPaper.tex:234–239`), Section 4 quantum-optical circuit background (`mainPaper.tex:261–306`, Figure 3 `circuit.png` corresponding to `fig1Graph`), and the Section 5.2 future-work Remark on an alternative ILP formulation (`mainPaper.tex:392–393`) are prose motivation, open complexity questions, or future-work remarks rather than theorems.
- **Source discrepancies repaired**: Two literal statement discrepancies in `arXiv:2301.09833v2`—Equation (1) in Section 5.1 (`mainPaper.tex:314, 318–334`) and Proposition 6 in Appendix B (`mainPaper.tex:571–576`)—are shown not to hold as stated via concrete counterexamples under standard Lean axioms and proved in amended form (along with all downstream results) in [Formalization Notes](#formalization-notes).
- **Empirical sections**: Section 6 (`Experiment Results`, `mainPaper.tex:419–516`) and Appendix C (`Comprehensive Experiment Results of Experiment 1`, `mainPaper.tex:580–586`) report empirical solver runtimes and benchmark plots (`Table 1`, `Figures 4–7`) rather than mathematical theorems; the underlying mathematical problem families (`K_{m,m+2}`, `TutteEncoding`, `Tutte+Opt`, `Tutte+Opt+GS`, `Enum-Blossom`, and `DickeGraph(n, k)` edge deletion) are fully formalized.

## Module Structure

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2301_09833/`](Papers/arxiv_2301_09833/) | Top-level entry module re-exporting all 10 submodules |
| [`Defs.lean`](Papers/arxiv_2301_09833/Defs.lean) | `BicoloredGraph`, `colorCount`, `inheritedColor`, `inducedColorGraph`, `SatisfiesForallPMVC`, `GHZ`/`W`/`Dicke` legal sets, `enumBlossom`, `completeBicoloredGraph`, Figure 1 & 2 witnesses |
| [`TutteBridge.lean`](Papers/arxiv_2301_09833/TutteBridge.lean) | Multigraph↔`SimpleGraph` perfect matching equivalence, Theorem 1 (Tutte's Theorem on `Graph V β`), partition odd-component counting, `exists_components_deleteVerts`, `K_{m,m+2}` example |
| [`Encodings.lean`](Papers/arxiv_2301_09833/Encodings.lean) | Definition 1 (`HybridConstraint`, `HybridFormula`), variable reindexing, `pmEncoding`, legal-coloring formulas, Equation (1) counterexample & repaired `qbfHolds` |
| [`TutteEncoding.lean`](Papers/arxiv_2301_09833/TutteEncoding.lean) | `TutteVar` cardinality, Section 5.2 `TutteEncoding` constraints (`RemainingEdges` matching `v2`), Proposition 3 soundness & completeness |
| [`Optimizations.lean`](Papers/arxiv_2301_09833/Optimizations.lean) | Section 5.3.1 `TutteOptVar`, exact `n * (n - 1) / 2` variable reduction, `optConstraints`, soundness, completeness & equisatisfiability |
| [`SymmetryBreaking.lean`](Papers/arxiv_2301_09833/SymmetryBreaking.lean) | Section 5.3.2 `IsBicoloredAut`, `IsSymmetricVertexSet`, `GraphSymmetryBreaking`, equisatisfiability with `TutteEncoding` and `TutteEncoding + Opt` |
| [`DickeGraph.lean`](Papers/arxiv_2301_09833/DickeGraph.lean) | Appendix B `dickeGraph`, Propositions 4 & 5, Proposition 6 counterexample & adjusted formulation + boundary, `V₂` blue-edge removal remark, symmetry-breaking instantiation |
| [`ComplexityEncodings.lean`](Papers/arxiv_2301_09833/ComplexityEncodings.lean) | Finite multigraph carriers `FinBicoloredGraph`, `FinTwoColoredGraph`, bit-tensor/coloring encodings, polynomial-time unpackers & slice helpers |
| [`ComplexityVerifier.lean`](Papers/arxiv_2301_09833/ComplexityVerifier.lean) | Generic polynomial-time `ArrayMachine` Tutte-set counterexample verifier proving Proposition 2 (`FORALL-PMVC ∈ co-NP`) |
| [`Complexity.lean`](Papers/arxiv_2301_09833/Complexity.lean) | `InCoNP` proofs for `Dicke`, `W`, `GHZ`, and explicit-list `FORALL-PMVC` languages plus 2-vertex non-vacuity witnesses |

## Main Results Inventory

| Source Item (`mainPaper.tex` `v2`) | Lean Declaration (`Papers.arxiv_2301_09833`) | Notes |
|:--- |:--- |:--- |
| Def 1 (`mainPaper.tex:139–149`) | `HybridConstraint`, `HybridFormula`, `SatisfiesFormula`, `hybridConstraint_examples_satisfiable` | Hybrid Boolean constraints & satisfiability |
| Def 2–4 (`mainPaper.tex:152–169`) | `BicoloredGraph`, `IsMonochromatic`, `IsBicolored`, `colorCount`, `inheritedColor`, `HasPerfectMatchingWithColoring` | On `Graph V β` and `Graph.IsPerfectMatching` |
| Prob 1 (`mainPaper.tex:175–186`) | `SatisfiesForallPMVC`, `ghzColorings`, `wColorings`, `dickeColorings`, `ncard_ghzColorings`, `ncard_wColorings`, `ncard_dickeColorings` | `FORALL-PMVC` and exact legal-set cardinalities |
| Complete graph & Figs 1–3 (`187–194, 254–268`) | `completeBicoloredGraph_satisfiesForallPMVC`, `fig1Graph_realizes_figure_colorings`, `ghzC6Graph_satisfies_ghz` | Formalizes Figures 1–3 (`graphs.png`, `graphExamples.png`, `circuit.png`) |
| Def 5 & Prop 1 (`mainPaper.tex:198–209, 533–539`) | `BicoloredGraph.inducedColorGraph`, `BicoloredGraph.hasPerfectMatchingWithColoring_iff_inducedColorGraph` | Equivalence of inherited coloring and $G_c$ |
| Alg 1 (`mainPaper.tex:212–228`) | `enumBlossom`, `enumBlossom_eq_true_iff`, `enumBlossomDecidable_eq_true_iff` | Correctness of `Enum-Blossom` |
| Prop 2 (`mainPaper.tex:243–250`) | `forallPMVC_inCoNP_of_inP_legal`, `forallPMVC_dicke_inCoNP`, `forallPMVC_w_inCoNP`, `forallPMVC_ghz_inCoNP`, `forallPMVC_explicitList_inCoNP` | Explicit `ArrayMachine` Tutte verifier (`InCoNP`) |
| Sec 5.1 `PM` & Eq (1) (`312–337`) | `pmEncoding_isSatisfiable_iff`, `not_rawQBFHolds_iff_forallPMVC`, `qbfHolds_iff_forallPMVC` | Eq (1) disproved & repaired (`## Formalization Notes` §1) |
| Thm 1 & `K_{n-2,n}` (`344–347`) | `not_exists_isPerfectMatching_iff_exists_tutteSet`, `kSubTwoBipartiteGraph_tutteSet_and_no_pm`, `kSubTwoBipartiteGraph_unique_tutteSet` | Tutte's Theorem on `Graph V β` + unique $S$ |
| Sec 5.2 & Prop 3 (`351–390, 544–548`) | `tutteVar_card`, `remainingEdgesConstraints`, `tutteEncoding_isSatisfiable_iff_not_forallPMVC` | `RemainingEdges` fixed in `v2`; soundness & completeness |
| Sec 5.3.1 `OPT` (`399–408`) | `optSavedVars_card`, `tutteOptVar_card`, `tutteOptEncoding_isSatisfiable_iff_not_forallPMVC` | $n(n-1)/2$ variable elimination + equisatisfiability |
| Sec 5.3.2 `GS` (`410–418, 438`) | `IsSymmetricVertexSet`, `tutteEncoding_gs_isSatisfiable_iff_not_forallPMVC`, `tutteOptEncoding_gs_isSatisfiable_iff_not_forallPMVC` | `Tutte+GS` and `Tutte+Opt+GS` equisatisfiability |
| App B `DickeGraph` (`549–568`) | `dickeGraph`, `dickeGraph_satisfiesForallPMVC`, `dickeGraph_all_pms_legal` | Propositions 4 and 5 |
| App B Prop 6 & remark (`571–578`) | `dickeGraph_erase_blue_red_satisfiesForallPMVC`, `not_dickeGraph_erase_blue_red_violates_6_2`, `dickeGraph_erase_red_blue_violates`, `dickeGraph_erase_blue_red_violates_of_eq`, `dickeGraphNoBlue_satisfiesForallPMVC` | Prop 6 disproved & repaired (`## Formalization Notes` §2) |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2301_09833'
```
