# Formalization of *Banach-Saks Theorem for $L^1$ revisited* (`arXiv:2311.07319`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Banach-Saks Theorem for $L^1$ revisited*
- **Author(s)**: Guy Foghem
- **Copyright**: Copyright © 2023 Guy Foghem (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07319 (`arXiv:2311.07319v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This project formalizes Guy Foghem's *Banach-Saks Theorem for $L^1$ revisited* (`arXiv:2311.07319`) in Lean 4 (`v4.36.0`) completely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s and no additional axioms.

All eight numbered theorems of the paper—including the main uniform weak Banach--Saks theorem and Szlenk's weak Banach--Saks theorem for `L¹(μ)` on an arbitrary measure space `(α, μ)` (without finiteness or `σ`-finiteness hypotheses), the Hilbert-space uniform Banach--Saks theorem, the Dunford--Pettis weak compactness criterion, the `L²`-truncation theorem for weakly null `L¹` sequences, and the three appendix theorems of Kakutani, Okada, and Banach--Saks for `Lᵖ(μ)` (`1 < p < ∞`)—are proved in full.

## Module Structure

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [`Papers/arxiv_2311_07319/`](Papers/arxiv_2311_07319/) | Top-level module `Papers.arxiv_2311_07319` exporting all formalized sections. |
| [`Definitions.lean`](Papers/arxiv_2311_07319/Definitions.lean) | Banach--Saks, weak Banach--Saks, uniform Banach--Saks, and uniform weak Banach--Saks properties; structural implications and reflexive equivalence (Section 1); Hilbert-space uniform Banach--Saks theorem (`thm:banach-saks-hilbert`); Dunford--Pettis weak compactness theorem in `L¹(μ)` (`thm:dunford-petit`); and boundary examples `L¹(Fin d)` (Footnote 1) vs. `ℓ¹(ℕ)` (Section 1). |
| [`Truncation.lean`](Papers/arxiv_2311_07319/Truncation.lean) | Section 2 `L²`-truncation theorem (`thm:eps-uniform-cesaro`): uniform `ε`-Cesàro bounds for weakly null sequences in `L¹(μ)` via Dunford--Pettis tightness/equi-integrability, Markov level-set bounds, Hilbert uniform Banach--Saks in `L²(μ)`, and Riesz duality on finite-measure subsets. |
| [`MainTheorem.lean`](Papers/arxiv_2311_07319/MainTheorem.lean) | Diagonal subsequence argument proving the uniform weak Banach--Saks property (`thm:uniform-weak-banach-saks`) and Szlenk's weak Banach--Saks theorem (`thm:banach-saks-l1`) for `L¹(μ)` on an arbitrary measure space. |
| [`Appendix.lean`](Papers/arxiv_2311_07319/Appendix.lean) | Appendix (`sec:Appendix`): Kakutani's theorem (`thm:banach-saks-kakut`), Okada's theorem and normalized duality-map uniform continuity (`thm:banach-saks-Okada`), and the Banach--Saks theorem for `Lᵖ(μ)` with `1 < p < ∞` (`thm:banach-saks-lp`), including the elementary scalar Taylor power inequality and partial-sum remainder scaling bound. |

Reusable library prerequisites extracted during this formalization live in [`PaperLib/Analysis/NormedSpace/BanachSaks.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/NormedSpace/BanachSaks.lean) and [`PaperLib/MeasureTheory/Function/DunfordPettis.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/MeasureTheory/Function/DunfordPettis.lean).
