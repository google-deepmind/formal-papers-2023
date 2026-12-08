# Formalization of `arXiv:2302.05691`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Methods of generating soft topologies and soft separation axioms** by Zanyar A. Ameen, Baravan A. Asaad, and Ramadhan A Mohammed.

## Formalization Notes

### Statement and Proof Discrepancies (`arXiv:2302.05691`)

Formalization notes for Zanyar A. Ameen, Baravan A. Asaad, and Ramadhan A Mohammed, *Methods of generating soft topologies and soft separation axioms* (`arXiv:2302.05691`, `main.tex`). All items below refer exclusively to the compiled source text and are accompanied by compiling Lean witnesses and amended statements in [`Errata.lean`](Papers/arxiv_2302_05691/Errata.lean).

### 1. Spurious 17th Set Listed in Example 5.3 (`main.tex`, lines 312–337)

- **Source location:** `main.tex` (`arXiv:2302.05691`), Section 5, Example 5.3, lines 315 and 329.
- **Discrepancy:** With $X = \{x_1, x_2, x_3\}$, $E = \{e_1, e_2\}$, $\Sigma_{e_1} = \{\emptyset, \{x_1\}, \{x_2, x_3\}, X\}$, and $\Sigma_{e_2} = \{\emptyset, \{x_3\}, \{x_1, x_2\}, X\}$, the text lists 17 sets in $\mathcal{T}(\mathbf{\Sigma}) = \{\widetilde{\Phi}, (H_1, E), \dots, (H_{15}, E), \widetilde{X}\}$, including
  $$(H_{10}, E) = \{(e_1, \{x_1\}), (e_2, \{x_2\})\}.$$
  However, $\{x_2\} \notin \Sigma_{e_2}$, so $(H_{10}, E) \notin \mathcal{T}(\mathbf{\Sigma})$, and the true Formula 1 soft topology has cardinality $|\Sigma_{e_1}| \cdot |\Sigma_{e_2}| = 4 \cdot 4 = 16$.
- **Lean witness and amended statement:**
  - `Papers.arxiv_2302_05691.ex1_H10_notMem_formula1` proves `¬ (formula1 ex1Tau).IsSoftOpen ex1H10`.
  - `Papers.arxiv_2302_05691.ex1_printed_enumeration_ne` proves that `{F : SoftSet (Fin 3) Bool | (formula1 ex1Tau).IsSoftOpen F}` differs from the printed 17-element set containing `ex1H10`.
  - `Papers.arxiv_2302_05691.ex1_formula1_card_eq_16` proves `Nat.card {F : SoftSet (Fin 3) Bool // (formula1 ex1Tau).IsSoftOpen F} = 16`.
  - `Papers.arxiv_2302_05691.ex1_repaired_statement` (and `Papers.arxiv_2302_05691.ex1_formula1_mem_iff`, `Papers.arxiv_2302_05691.ex1_softT0Space` in [`Examples.lean`](Papers/arxiv_2302_05691/Examples.lean)) establishes the exact 16-element enumeration (omitting $(H_{10}, E)$) and confirms that the mathematical conclusion of Example 5.3 ($\mathcal{T}(\mathbf{\Sigma})$ is soft $T_0$ while neither $\Sigma_{e_1}$ nor $\Sigma_{e_2}$ is $T_0$) holds cleanly.

### 2. Proof Deduction of Corollary 5.10 via Lemma 3.3 and Theorem 5.9 (`main.tex`, lines 397–402)

- **Source location:** `main.tex` (`arXiv:2302.05691`), Section 5, Corollary 5.10 proof, lines 400–402.
- **Discrepancy:** Corollary 5.10 states that if $(X, \Sigma, E)$ is soft regular, then $\Sigma_e$ is regular for each $e \in E$. The proof writes *"It can be concluded from Lemma 3.3 and Theorem 5.9."* Because Theorem 5.9 requires $\mathcal{T}(\mathbf{\Sigma})$ (the associated soft topology) to be soft regular, this deduction presupposes that soft regularity passes from $\Sigma$ to the finer topology $\mathcal{T}(\mathbf{\Sigma})$ given by Lemma 3.3. That implication does not hold in general: even for the soft indiscrete topology $\Sigma = \{\widetilde{\Phi}, \widetilde{X}\}$ on a singleton $X = \{x\}$ with two parameters $E = \{e_1, e_2\}$, $\Sigma$ is soft regular while $\mathcal{T}(\mathbf{\Sigma})$ fails soft regularity (as shown in Example 5.12 at lines 409–411).
- **Lean witness and repaired proof:**
  - `Papers.arxiv_2302_05691.corthm4_proof_step_counterexample` proves that `indiscrete Unit Bool` is soft regular and satisfies `indiscrete Unit Bool ⊆ associated (indiscrete Unit Bool)`, yet `¬ @SoftRegularSpace Unit Bool (associated (indiscrete Unit Bool))`.
  - `Papers.arxiv_2302_05691.corthm4_repaired_via_constantness` (and `Papers.arxiv_2302_05691.regularSpace_crispTopology_of_softRegular` in [`Separation.lean`](Papers/arxiv_2302_05691/Separation.lean)) confirms that the statement of Corollary 5.10 itself holds unconditionally, proved directly via Min's constant-slice theorem (Lemma 2.8).

### 3. Concluding Prose Remark on the Converse of Theorem 5.2 (`main.tex`, line 480)

- **Source location:** `main.tex` (`arXiv:2302.05691`), Conclusion, line 480.
- **Discrepancy:** The concluding prose summary states *"If one of the crisp topologies is respectively $T_0$, $T_1$, then it guarantees that the resulting soft soft topology is soft $T_0$, $T_1$. The converse is also true for $T_0$."* The final sentence contradicts Section 5, Example 5.3 (`main.tex`, line 311: *"The following example shows that the converse of Theorem 5.2 is not true in general"*).
- **Lean witness:**
  - `Papers.arxiv_2302_05691.thm1_converse_false` proves `¬ (∀ (X E : Type) (τ : E → TopologicalSpace X), @SoftT0Space X E (formula1 τ) → ∃ e : E, @T0Space X (τ e))`, witnessed by `ex1Tau` from Example 5.3.

## Source & Attribution

- **Title:** Methods of generating soft topologies and soft separation axioms
- **Authors:** Zanyar A. Ameen, Baravan A. Asaad, and Ramadhan A Mohammed
- **Copyright:** Copyright © 2023 the authors (retained under the source license)
- **Source:** [https://arxiv.org/abs/2302.05691](https://arxiv.org/abs/2302.05691) (`arXiv:2302.05691v2`, 2023-10-12)
- **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** The source work and this adapted formalization are provided without warranties as set forth in Section 5 of the CC BY 4.0 license.
- **Modifications / Adaptation Notice:** The Lean 4 modules in `Papers/arxiv_2302_05691/` and `Papers/arxiv_2302_05691/`, together with `README.md`, are an AI-generated Lean 4 formalization adapted from the source preprint: mathematical definitions, theorems, proofs, and concrete counterexamples were translated and formalized in Lean 4, and three source discrepancies found during formalization are documented in `## Formalization Notes` and verified in `Papers/arxiv_2302_05691/Errata.lean`.
- **Non-Endorsement:** No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Completeness

This formalization covers 100% of the compiled definitions, lemmas, theorems, corollaries, examples, Diagram 1 identities, and mathematical remarks in Sections 2–5 of `main.tex` (`arXiv:2302.05691`), built on top of the reusable soft topology leaf modules `PaperLib/Topology/SoftTopology/{Basic,Generation,Separation}.lean` and `PaperLib/Topology/Order/SorgenfreyLine.lean`, with zero `sorry`s, using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero open-conjecture assumptions.

- **Routine standing-assumption explicitness:** The remark on soft-point disjointness in Section 2 (`main.tex`, line 87) takes an explicit `[Nonempty E]` typeclass assumption (needed because soft membership `∀ e : E, x ∈ F e` is vacuously true when `E` is empty), and all main theorems in Sections 2–5 hold unconditionally for arbitrary universe `X` and parameter type `E`.
- **Source discrepancies (repairs and witnesses):** Three minor discrepancies in `main.tex` (a spurious 17th set listed in Example 5.3, an invalid intermediate deduction in the proof of Corollary 5.10 via Lemma 3.3 and Theorem 5.9, and a concluding prose slip on the converse of Theorem 5.2) are formally witnessed and repaired in [`Errata.lean`](Papers/arxiv_2302_05691/Errata.lean) and detailed in [Formalization Notes](#formalization-notes). Every numbered lemma, theorem, and corollary in the paper holds as stated.

## Module Overview

- [`Papers/arxiv_2302_05691/`](Papers/arxiv_2302_05691/) — root umbrella exporting all modules of the formalization.
- [`Papers/arxiv_2302_05691/Generation.lean`](Papers/arxiv_2302_05691/Generation.lean) — Sections 2–4: soft-point disjointness, parameterized crisp topologies (`crispTopology_eq_image`), union generation (`generateFrom_union_eq_inter`, `generateFrom_iUnion_eq_finiteInter`), Min's constant-crisp-topology lemma, inclusion into the associated soft topology (`subset_associated_paper`), Alcantud's Formula 1 soft base (`isSoftBase_formula1Base_of_isTopologicalBasis`), Formula 2 commutation (`generateFrom_iUnion_formula2_eq_formula2_generateFrom`), Example 3.7 & Diagram 1 (`exam1Sigma`, `exam1UnionFormula2`, `exam1_ssubset_associated`, `exam1_diagram1_formula2_eq`, `exam1_diagram1_incomparable`), and Example 4.1 non-uniqueness (`exam3Sigma'`, `exam3SigmaHat`, `exam3_hat_eq_generateFrom_union`).
- [`Papers/arxiv_2302_05691/Separation.lean`](Papers/arxiv_2302_05691/Separation.lean) — Section 5 general results: slice complement duality (`compl_coSingleAt_eq_singleAt_iff`), crisp-to-soft preservation of $T_0$ and $T_1$ via Formula 1 (`softT0Space_formula1_of_exists`, `softT1Space_formula1_of_exists`), two-way preservation of $T_2$ and normality (`softT2Space_formula1_iff`, `softNormalSpace_formula1_iff`), downward inheritance of $T_2$, regularity, and $T_3$ to parameterized crisp topologies (`t2Space_crispTopology_of_softT2`, `regularSpace_of_softRegular_formula1`, `regularSpace_crispTopology_of_softRegular`, `t3Space_crispTopology_of_softT3`), and direct slice refutation of soft normality (`not_softNormalSpace_formula1_of_exists_not_normalSpace`).
- [`Papers/arxiv_2302_05691/Examples.lean`](Papers/arxiv_2302_05691/Examples.lean) — Section 5 concrete counterexamples: soft $T_0$ without crisp $T_0$ (`ex1Tau`), soft $T_1$ without crisp $T_1$ (`exam2Tau`), crisp regularity without soft regularity on a singleton (`examRegUnitTau`) and on $\mathbb{R}$ with Euclidean and Sorgenfrey slices (`realSorgenfreyTopology`, `isOpen_realSorgenfreyTopology_Ico`, `isOpen_realSorgenfreyTopology_iff_Ico`, `examRegSorgenfreyTau`), soft normality without crisp normality (`examSoftNormalSigma`, `exists_softNormalSpace_not_normalSpace_crispTopology`), and failure of Formula 1 soft normality from a single non-normal slice (`milan2Tau`).
- [`Papers/arxiv_2302_05691/Errata.lean`](Papers/arxiv_2302_05691/Errata.lean) — formal Lean witnesses and amended statements for the discrepancies recorded in [Formalization Notes](#formalization-notes).
- Reusable foundations live in `PaperLib/Topology/SoftTopology/` (`Basic.lean`, `Generation.lean`, `Separation.lean`) and `PaperLib/Topology/Order/SorgenfreyLine.lean`.

## LaTeX-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration(s) |
| --- | --- |
| Section 2 soft-point remark (L87) | `Papers.arxiv_2302_05691.point_inter_empty_notMem` |
| Definitions 2.1–2.3 and 2.5 (soft topology, soft base, finer, $T(\mathcal{F})$) | `SoftTopologicalSpace`, `SoftTopologicalSpace.IsSoftClosed`, `SoftTopologicalSpace.IsSoftBase`, `SoftTopologicalSpace.generateFrom` |
| Lemma 2.4 (L113–115) | `SoftTopologicalSpace.crispTopology`, `Papers.arxiv_2302_05691.crispTopology_eq_image` |
| Lemma 2.6 (L122–124) | `Papers.arxiv_2302_05691.generateFrom_union_eq_inter` |
| Definition 2.7 (L127–138) | `SoftT0Space`, `SoftT1Space`, `SoftT2Space`, `SoftRegularSpace`, `SoftNormalSpace`, `SoftT3Space`, `SoftT4Space` |
| Lemma 2.8 (L140–142) | `Papers.arxiv_2302_05691.crispTopology_eq_of_softRegular_paper` |
| Definitions 3.1 & 3.2 (L147–166) | `SoftTopologicalSpace.formula1`, `SoftTopologicalSpace.constFormula1`, `SoftTopologicalSpace.formula2`, `SoftTopologicalSpace.associated` |
| Lemma 3.3 (L170–175) | `Papers.arxiv_2302_05691.subset_associated_paper` |
| Lemma 3.4 (L177–182) | `Papers.arxiv_2302_05691.isSoftBase_formula1Base_of_isTopologicalBasis`, `Papers.arxiv_2302_05691.formula1_eq_generateFrom_formula1Base_of_isTopologicalBasis` |
| Lemma 3.5 (L185–187) | `Papers.arxiv_2302_05691.generateFrom_iUnion_eq_finiteInter` |
| Lemma 3.6 (L189–197) | `Papers.arxiv_2302_05691.generateFrom_iUnion_formula2_eq_formula2_generateFrom`, `Papers.arxiv_2302_05691.generateFrom_iUnion_formula2_over` |
| Example 3.7 & Diagram 1 (L200–272) | `Papers.arxiv_2302_05691.exam1Sigma`, `Papers.arxiv_2302_05691.exam1UnionFormula2`, `Papers.arxiv_2302_05691.exam1_associated_mem_iff`, `Papers.arxiv_2302_05691.exam1_ssubset_associated`, `Papers.arxiv_2302_05691.exam1_diagram1_formula2_eq`, `Papers.arxiv_2302_05691.exam1_diagram1_incomparable`, `Papers.arxiv_2302_05691.exam1_incomparable_union_formula2`, `Papers.arxiv_2302_05691.exam1_union_formula2_incomparable_associated` |
| Example 4.1 (L278–287) | `Papers.arxiv_2302_05691.exam3Sigma'`, `Papers.arxiv_2302_05691.exam3SigmaHat`, `Papers.arxiv_2302_05691.exam3_hat_eq_generateFrom_union`, `Papers.arxiv_2302_05691.exam3_incomparable`, `Papers.arxiv_2302_05691.exam3_hat_finer`, `Papers.arxiv_2302_05691.exam3_same_crisp`, `Papers.arxiv_2302_05691.exam3_same_associated` |
| Definition 5.1 (L294–302) | `SoftSet.coSingleAt`, `SoftSet.singleAt`, `Papers.arxiv_2302_05691.compl_coSingleAt_eq_singleAt_iff`, `Papers.arxiv_2302_05691.compl_singleAt_eq_coSingleAt_iff` |
| Theorem 5.2 (L304–309) | `Papers.arxiv_2302_05691.softT0Space_formula1_of_exists` |
| Example 5.3 (L312–337) | `Papers.arxiv_2302_05691.ex1Tau`, `Papers.arxiv_2302_05691.ex1_not_t0_false`, `Papers.arxiv_2302_05691.ex1_not_t0_true`, `Papers.arxiv_2302_05691.ex1_formula1_mem_iff`, `Papers.arxiv_2302_05691.ex1_softT0Space`, `Papers.arxiv_2302_05691.ex1_H10_notMem_formula1`, `Papers.arxiv_2302_05691.ex1_formula1_card_eq_16`, `Papers.arxiv_2302_05691.ex1_repaired_statement`, `Papers.arxiv_2302_05691.ex1_printed_enumeration_ne` |
| Theorem 5.4 (L340–345) | `Papers.arxiv_2302_05691.softT1Space_formula1_of_exists` |
| Example 5.5 (L348–365) | `Papers.arxiv_2302_05691.exam2Tau`, `Papers.arxiv_2302_05691.exam2_not_t1_false`, `Papers.arxiv_2302_05691.exam2_not_t1_true`, `Papers.arxiv_2302_05691.exam2_formula1_mem_iff`, `Papers.arxiv_2302_05691.exam2_softT1Space` |
| Theorem 5.6 (L367–374) | `Papers.arxiv_2302_05691.softT2Space_formula1_iff` |
| Corollary 5.7 (L376–381) | `Papers.arxiv_2302_05691.t2Space_crispTopology_of_softT2` |
| Lemma 5.8 (L385–387) | `Papers.arxiv_2302_05691.isSoftClosed_constFormula1_iff_paper` |
| Theorem 5.9 (L389–394) | `Papers.arxiv_2302_05691.regularSpace_of_softRegular_formula1` |
| Corollary 5.10 (L397–402) | `Papers.arxiv_2302_05691.regularSpace_crispTopology_of_softRegular`, `Papers.arxiv_2302_05691.corthm4_proof_step_counterexample`, `Papers.arxiv_2302_05691.corthm4_repaired_via_constantness` |
| Remark 5.11 (soft-$T_3$, L404–406) | `Papers.arxiv_2302_05691.t3Space_crispTopology_of_softT3` |
| Example 5.12 (singleton regularity, L409–411) | `Papers.arxiv_2302_05691.examRegUnitTau`, `Papers.arxiv_2302_05691.examRegUnit_crisp_regular`, `Papers.arxiv_2302_05691.examRegUnit_formula1_mem_iff`, `Papers.arxiv_2302_05691.examRegUnit_not_softRegular` |
| Example 5.13 (Euclidean–Sorgenfrey, L415–417) | `Papers.arxiv_2302_05691.realSorgenfreyTopology`, `Papers.arxiv_2302_05691.isOpen_realSorgenfreyTopology_Ico`, `Papers.arxiv_2302_05691.isOpen_realSorgenfreyTopology_iff_Ico`, `Papers.arxiv_2302_05691.examRegSorgenfreyTau`, `Papers.arxiv_2302_05691.examRegSorgenfrey_crisp_regular`, `Papers.arxiv_2302_05691.examRegSorgenfrey_cannot_separate`, `Papers.arxiv_2302_05691.examRegSorgenfrey_not_softRegular` |
| Theorem 5.14 (L423–430) | `Papers.arxiv_2302_05691.softNormalSpace_formula1_iff` |
| Example 5.15 (soft-normal / non-crisp-normal, L432–449) | `Papers.arxiv_2302_05691.examSoftNormalSigma`, `Papers.arxiv_2302_05691.examSoftNormal_softNormalSpace`, `Papers.arxiv_2302_05691.examSoftNormal_not_crispNormal_false`, `Papers.arxiv_2302_05691.exists_softNormalSpace_not_normalSpace_crispTopology` |
| Example 5.16 (L453–468) | `Papers.arxiv_2302_05691.milan2Tau`, `Papers.arxiv_2302_05691.milan2_normal_false`, `Papers.arxiv_2302_05691.milan2_not_normal_true`, `Papers.arxiv_2302_05691.milan2_formula1_mem_iff`, `Papers.arxiv_2302_05691.milan2_not_softNormal` |
| Remark 5.17 (non-normal slice, L470–474) | `Papers.arxiv_2302_05691.not_softNormalSpace_formula1_of_exists_not_normalSpace` |
| Conclusion converse remark (L480) | `Papers.arxiv_2302_05691.thm1_converse_false` |
