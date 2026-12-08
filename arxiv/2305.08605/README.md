# The Finite Model Property of Some Non-normal Modal Logics with the Transitivity Axiom (`arXiv:2305.08605v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Kirill Kopnev, *The Finite Model Property of Some
Non-normal Modal Logics with the Transitivity Axiom* (`arXiv:2305.08605v1`,
`main.tex`).

## Formalization Notes

This document records mathematical discrepancies found during formalization of Kirill Kopnev,
*The Finite Model Property of Some Non-normal Modal Logics with the Transitivity Axiom*
(`main.tex`, `arXiv:2305.08605v1`).

### 1. Relationship between $\mathrm{EMC4}$ and $\mathrm{EK4}$ (Section 1, line 129)

- **Source statement (`arXiv:2305.08605v1`, Section 1, line 129)**:
  The text states that $\mathrm{EMC4} = \mathrm{E4} + \mathrm{M} + \mathrm{C}$ coincides with
  $\mathrm{EK4} = \mathrm{E4} + (\Box(p \to q) \to (\Box p \to \Box q))$.
- **Note**: In classical (non-normal) modal logic closed under modus ponens, uniform
  substitution, and congruence `(RE)` ($\varphi \leftrightarrow \psi \vdash \Box\varphi
  \leftrightarrow \Box\psi$) without necessitation `(RN)`, the inclusion
  $\mathrm{EK4} \subseteq \mathrm{EMC4}$ holds, whereas neither $(\mathrm{M})$ nor
  $(\mathrm{C})$ is provable in $\mathrm{EK4}$.
  - Deriving $(\mathrm{M})$ from $(\mathrm{K})$ in textbook accounts (such as Pacuit,
    *Neighborhood Semantics for Modal Logic*) uses monotonicity `(RM)` or necessitation `(RN)`
    to pass from the classical tautology $(p \land q) \to p$ to $\Box((p \land q) \to p)$ and
    then apply $(\mathrm{K})$. Under congruence `(RE)` alone, $(\mathrm{K})$ does not force
    either monotonicity or regularity.
- **Formalized counterexamples and amended statement**:
  - `ModalLogic.not_axM_mem_logicEK4` (`PaperLib/Logic/NeighborhoodModal/Canonical.lean`):
    the two-world neighborhood frame on `Bool` with $\bm{\Box} X = \{\mathrm{true}\}$ if
    $X = \{\mathrm{true}\}$ and $\varnothing$ otherwise validates $(4)$ and $(\mathrm{K})$
    while giving a counterexample to $(\mathrm{M})$.
  - `ModalLogic.not_axC_mem_logicEK4` (`PaperLib/Logic/NeighborhoodModal/Canonical.lean`):
    the three-world neighborhood frame on `Fin 3` with $\bm{\Box} X = \{0\}$ iff $|X| = 1$ and
    $\varnothing$ otherwise validates $(4)$ and $(\mathrm{K})$ while giving a counterexample to $(\mathrm{C})$.
  - `Papers.arxiv_2305_08605.ek4_subset_emc4_and_strict` and
    `Papers.arxiv_2305_08605.ek4_ne_emc4`
    (`Papers/arxiv-2305.08605/Completeness.lean`): proves the sharp one-way inclusion
    $\mathrm{EK4} \subsetneq \mathrm{EMC4}$ and refutes $\mathrm{EK4} = \mathrm{EMC4}$.

### 2. Scope of Lemma A.1 vs. Lemma A.2 in Lewis's proof analysis (Appendix A, lines 758–764)

- **Source statement (`arXiv:2305.08605v1`, Appendix A, lines 758–764)**:
  In examining Lewis's Lemma A.2, lines 761–764 write that after deriving
  $\mathrm{L} \vdash \Box\psi \leftrightarrow \Box\lambda_{|\psi|_\varphi}$ via `(RE)`, Lewis
  applies Lemma A.1 to obtain $\Box\psi \leftrightarrow \Box\lambda_{|\psi|_\varphi}
  \in \Gamma_D$ for every $\Gamma_D \in W_\varphi$, and concludes that this step is invalid
  because $\Box\psi$ and $\Box\lambda_{|\psi|_\varphi}$ need not be subformulas of $\varphi$.
- **Note**: While the `(∀ Γ_D ∈ W_φ, γ ∈ Γ_D) ⇒ ⊢_L γ` direction of Lemma A.1 indeed fails
  for formulas $\gamma$ outside Boolean combinations of $\mathrm{Sub}(\varphi)$ (and Lemma 11's
  second application of Lemma A.2 in Lewis's paper is problematic), the converse direction
  `⊢_L γ ⇒ ∀ Γ_D ∈ W_φ, γ ∈ Γ_D` holds **unconditionally for every formula $\gamma$** because
  every $\Gamma_D$ is a maximal $L$-consistent set (`ModalLogic.IsMCS.mem_of_mem_logic`).
  Consequently, the final step of Lemma A.2 does not depend on Lemma A.1, and Lemma A.2 itself
  holds for all Boolean combinations $\psi$ of $\mathrm{Sub}(\varphi)$ on $M_\varphi$.
- **Formalization**:
  - `Papers.arxiv_2305_08605.lewis_lemma7` and
    `Papers.arxiv_2305_08605.lewis_lemma7_subformulas`
    (`Papers/arxiv-2305.08605/LewisAppendix.lean`): proves Lemma A.2 unconditionally for every
    Boolean combination $\psi$ of formulas in $S$ (and specifically $S = \mathrm{Sub}(\varphi)$)
    via `lewis_lemma4`, `IsClosed.re`, and `IsMCS.mem_of_mem_logic`.
  - `Papers.arxiv_2305_08605.not_lewis_lemma4_outside_subformula`
    (`Papers/arxiv-2305.08605/LewisAppendix.lean`): demonstrates the genuine scope boundary of
    the `(∀ Γ_D ∈ W_φ, γ ∈ Γ_D) ⇒ ⊢_L γ` direction using $\gamma = \Box\top \notin \mathrm{E}$.

## Source & Attribution

- **Title**: *The Finite Model Property of Some Non-normal Modal Logics with the Transitivity Axiom*
- **Author**: Kirill Kopnev
- **Copyright**: Copyright © 2023 Kirill Kopnev (retained under the Creative Commons license below).
- **Source**: [`https://arxiv.org/abs/2305.08605`](https://arxiv.org/abs/2305.08605) (`arXiv:2305.08605v1`, `math.LO`, 2023-05-15)
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work is provided without warranties of any kind (see Section 5 of CC BY 4.0, [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2305.08605/`, `Papers/arxiv_2305_08605/`, and the accompanying documentation (`README.md`) are an AI-generated Lean 4 formalization adapted from the source preprint. No endorsement by or affiliation with the original author is implied.

## Scope & Coverage

- **Zero-axiom verification**: Every declaration in `Papers.arxiv_2305_08605` and its supporting modules in `PaperLib.Logic.NeighborhoodModal` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero custom axioms, zero `megatheorem`s, and zero open-conjecture hypotheses.
- **Exact source coverage**: All definitions, lemmas, propositions, theorems, and corollaries in Sections 1–5 and Appendix A of `main.tex` (`arXiv:2305.08605v1`) are formalized:
  - **Reusable neighborhood modal theory (`PaperLib.Logic.NeighborhoodModal`)**:
    - `PaperLib.Logic.NeighborhoodModal.Defs`: Scott–Montague global and local neighborhood frames (`NeighborhoodFrame`, `NeighborhoodFrame.equivLocal`), truth sets and substitution, reflexivity/regularity/monotonicity/transitivity and correspondence for axioms $\mathrm{T}, \mathrm{C}, \mathrm{M}, 4$, supplementation, intersection closure, and rm-closure with property preservation.
    - `PaperLib.Logic.NeighborhoodModal.Canonical`: classical modal logics closed under tautologies, `(MP)`, `(Sub)`, and `(RE)`, syntactic consequence `ModalLogic.Derives`, Lindenbaum's extension lemma, canonical frames, Truth Lemma, strong completeness, minimal canonical frames and their supplementations, and standard systems $\mathrm{E}, \mathrm{E4}, \mathrm{EMC4}, \mathrm{EK4}, \mathrm{S04}$.
    - `Papers.arxiv_2305_08605.Prerequisites.Logic.NeighborhoodModal.Filtration`: neighborhood filtration quotients, Filtration Theorem, $2^{|\Sigma|}$ cardinality bound, and minimal filtrations.
  - **Paper formalization (`Papers.arxiv_2305_08605`)**:

| Module | Source section (`main.tex`) | Key Lean declarations (`Papers.arxiv_2305_08605.*`) |
|:--- |:--- |:--- |
| [`Completeness.lean`](Papers/arxiv_2305_08605/Completeness.lean) | Sections 1–4 (`lines 73–434`) | `exists_nontrivial_s04_emc4_frame`, `isConsistentLogic_logicE4`, `isConsistentLogic_logicEMC4`, `isConsistentLogic_logicS04`, `sound_logicE4`, `sound_logicEMC4`, `sound_logicS04`, `isCanonical_logicE4`, `isCanonical_logicEMC4`, `isCanonical_logicS04`, `stronglyComplete_logicE4`, `stronglyComplete_logicEMC4`, `stronglyComplete_logicS04`, `ek4_subset_emc4_and_strict`, `ek4_ne_emc4` |
| [`Filtrations.lean`](Papers/arxiv_2305_08605/Filtrations.lean) | Section 5 (`lines 435–718`) | `boxImageClosure`, `transFiltration`, `isFiltration_transFiltration`, `isTransitive_transFiltration`, `isFiltration_supplement_transFiltration`, `isReflexive_transFiltration`, `isFiltration_rmClosure_transFiltration`, `hasFMP_logicE4`, `hasFMP_logicS04`, `hasFMP_logicEMC4`, `admitsFiltration_add_varFree_logicE4`, `admitsFiltration_add_varFree_logicS04`, `admitsFiltration_add_varFree_logicEMC4`, `hasFMP_add_varFree_logicE4`, `hasFMP_add_varFree_logicS04`, `hasFMP_add_varFree_logicEMC4` |
| [`LewisAppendix.lean`](Papers/arxiv_2305_08605/LewisAppendix.lean) | Appendix A (`lines 727–765`) | `descriptionOf`, `LabelWorld`, `restrictedProofSet`, `unique_description_of_mem_labelWorld`, `descConj`, `labelOfSet`, `labelFrame`, `labelVal`, `lewis_lemma4`, `lewis_lemma7`, `lewis_lemma4_subformulas`, `lewis_lemma7_subformulas`, `not_lewis_lemma4_outside_subformula` |

- **Formalization notes**: Two mathematical discrepancies in `arXiv:2305.08605v1` (the strictness of $\mathrm{EK4} \subsetneq \mathrm{EMC4}$ under congruence `(RE)` without necessitation, and the distinction between Lemma A.1's forward scope restriction and $L$-MCS closure in Appendix A's critique of Lemma A.2) are documented with formal witnesses in [Formalization Notes](#formalization-notes).

## Verification Commands

```bash
lake build --no-ansi -q PaperLib.Logic.NeighborhoodModal 'Papers.arxiv_2305_08605'
lake exe runLinter --no-build PaperLib.Logic.NeighborhoodModal 'Papers.arxiv_2305_08605'
lake env .lake/build/bin/module-system PaperLib.Logic.NeighborhoodModal 'Papers.arxiv_2305_08605'
```
