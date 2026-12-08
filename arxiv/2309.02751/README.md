# Weighted Automata over Vector Spaces (`arXiv:2309.02751`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *Weighted Automata over Vector Spaces* by Nada Damljanović, Miroslav Ćirić, and Jelena Ignjatović, proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Weighted Automata over Vector Spaces*
- **Author(s)**: Nada Damljanović, Miroslav Ćirić, Jelena Ignjatović
- **Copyright**: Copyright © 2023 Nada Damljanović, Miroslav Ćirić, Jelena Ignjatović (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.02751 (`arXiv:2309.02751v1`); DOI: https://doi.org/10.4204/EPTCS.386.7
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Upstream Reuse

All declarations live in `namespace Papers.arxiv_2309_02751` under `Papers/arxiv_2309_02751/`. The formalization directly reuses upstream carriers and machinery:

- `Cslib.Automata.Weighted.Series` and `Cslib.Automata.Weighted.Rep` (`CslibFrontier.Computability.Automata.Weighted.Rep`) for word functions and weighted finite automata.
- `TauCeti.DFAO` and `TauCeti.DFAO.reindex` (`TauCeti.Computability.DFAO`) for crisp-deterministic weighted automata and the state-set transfer of Theorem 4.1.
- `TauCeti.rowReduceMatrix`, `TauCeti.isReducedRowEchelon_rowReduceMatrix`, and `TauCeti.span_rowReduce` (`TauCeti.LinearAlgebra.Matrix.Echelon.RowReduce`) together with `Mathlib.LinearAlgebra.Matrix.Rank` and `Mathlib.LinearAlgebra.Matrix.Echelon.Basic` for canonical reduced row echelon form (`rref`) and the rank criterion of Theorem 4.3 and Example 4.4.
- `lp (fun _ : List X ↦ ℝ) ⊤` (`Mathlib.Analysis.Normed.Lp.lpSpace`) for the real-valued supremum-normed function space $\ell^\infty(X^*, \mathbb{R})$ in Theorem 4.5.

## Module Structure

- `Papers/arxiv_2309_02751/Defs.lean`: Section 3 definitions of weighted finite automata, crisp-deterministic weighted automata, and weighted automata over a vector space; depth-first path-sum vs. breadth-first linear-representation semantics equivalence; finite CDWA-to-WFA embedding; linearity, minimality, and (complete) language equivalence.
- `Papers/arxiv_2309_02751/Equivalence.lean`: Theorem 4.1 (`exists_vectorSpaceAutomaton_of_crispDet`), matrix/vector characterization of linearity on subspaces $V \le \mathbb{R}^n$, nonlinear extension remark on $S \subset \mathbb{R}^n$ with $\mathrm{span}(S) \neq \mathbb{R}^n$, and both directions of Theorem 4.2 via the Nerode automaton (`exists_wfa_of_linear_finiteDimensional`, `exists_linear_vectorSpaceAutomaton_of_wfa`).
- `Papers/arxiv_2309_02751/LinearityTest.lean`: Canonical reduced row echelon form (`rref`) and uniqueness, Rouché–Capelli rank criterion, RREF zero-row test, Theorem 4.3 (`isLinear_iff_rank_augmentedMatrix_eq`, `isLinear_submodule_iff_rank_augmentedMatrix_eq`, `isLinear_iff_rref_zero_rows`), full-row-rank corollary, and complete verification of Example 4.4 (`exampleAutomaton_rref_augmentedMatrix`, `exampleAutomaton_not_isLinear`, `exampleAutomaton_equations_unsolvable`).
- `Papers/arxiv_2309_02751/DerivativeAutomaton.lean`: Word derivatives, prefix closure, Theorem 4.5 (`theorem_derivativeAutomaton` over $\mathbb{R}^{X^*}$ with $[0, \infty]$ supremum norm and `theorem_derivativeAutomatonLp` over $\ell^\infty(X^*, \mathbb{R})$ with real supremum norm), unboundedness witness (`not_bddAbove_derivative_abs_length`), and joint non-vacuity witnesses (`nonvacuity_theorems_4_1_to_4_3`, `nonvacuity_theorem_4_5`).

## Statement Correspondence

| Paper item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| §3.1, Eqs. (4)–(7) (`eq:behA`–`eq:behAel`) | `WeightedFiniteAutomaton.pathSumBehavior_eq_behavior`, `WeightedFiniteAutomaton.behavior_eq_stateVec_dotProduct`, `WeightedFiniteAutomaton.behavior_eq_init_dotProduct_wordMatrix` |
| §3.1, Eqs. (8)–(9) (`eq:genA`, `eq:max.norm`) | `WeightedFiniteAutomaton.generated`, `WeightedFiniteAutomaton.generated_eq_sup'_abs` |
| §3.2, finite CDWA as WFA (`main.tex:227`) | `CrispDetWeightedAutomaton.toWeightedFiniteAutomaton_behavior` |
| Theorem 4.1 (`main.tex:273-277`) | `exists_vectorSpaceAutomaton_of_crispDet`, `exists_vectorSpaceAutomaton_of_crispDet_lift` |
| §4, linearity on $V \subseteq \mathbb{R}^n$ (`main.tex:317`) | `VectorSpaceAutomaton.isLinear_iff_exists_matrix_vec`, `VectorSpaceAutomaton.isLinear_submodule_iff_exists_matrix_vec` |
| §4, nonlinear extension remark (`main.tex:319-324`) | `VectorSpaceAutomaton.exists_nonlinear_extension_of_span_ne_top` |
| Theorem 4.2 (`\label{th:lwavs.wfa}`, `main.tex:329-333`) | `exists_wfa_of_linear_fin`, `exists_nonempty_wfa_of_linear_fin`, `exists_wfa_of_linear_finiteDimensional`, `exists_wfa_of_linear_basis`, `exists_linear_vectorSpaceAutomaton_of_wfa`, `exists_linear_fin_vectorSpaceAutomaton_of_wfa` |
| Theorem 4.3 (`\label{th:lin}`, `main.tex:388-393`) | `VectorSpaceAutomaton.isLinear_iff_rank_augmentedMatrix_eq`, `VectorSpaceAutomaton.isLinear_submodule_iff_rank_augmentedMatrix_eq`, `VectorSpaceAutomaton.isLinear_iff_rank_finAugmentedMatrix_eq`, `VectorSpaceAutomaton.isLinear_iff_rref_zero_rows`, `VectorSpaceAutomaton.isLinear_of_rank_stateMatrix_eq_card` |
| Example 4.4 (`\label{ex:non.lin}`, `main.tex:450-517`) | `exampleAutomaton_augmentedMatrix_eq`, `exampleAutomaton_rref_augmentedMatrix`, `exampleAutomaton_rank_stateMatrix`, `exampleAutomaton_rank_augmentedMatrix`, `exampleAutomaton_not_isLinear`, `exampleAutomaton_equations_unsolvable` |
| Theorem 4.5 (`\label{th:der.aut}`, `main.tex:540-544`) | `theorem_derivativeAutomaton`, `theorem_derivativeAutomatonLp`, `derivativeAutomaton_minimal_lift` |

## Formalization Notes

1. **Supremum norm and prefix closure for unbounded word functions (`main.tex:261-265`, `534-544`, `arXiv:2309.02751`)**: The source defines $\Vert f \Vert_\infty = \sup_{t \in T} |f(t)|$ on an arbitrary function space $\mathbb{R}^T$ and defines the prefix closure $\overbar{f} : X^* \to \mathbb{R}$ by $\overbar{f}(u) = \sup_{v \in X^*} |f(uv)| = \Vert f_u \Vert_\infty$ for arbitrary $f \in \mathbb{R}^{X^*}$. When $X$ is nonempty and $f$ is unbounded, the set $\{|f(uv)| : v \in X^*\}$ has no finite upper bound in $\mathbb{R}$, so $\overbar{f}(u) = +\infty \notin \mathbb{R}$ and $\Vert \cdot \Vert_\infty$ is not a finite real-valued norm on all of $\mathbb{R}^{X^*}$. This is witnessed by `Papers.arxiv_2309_02751.not_bddAbove_derivative_abs_length` (using the length function $f(u) = |u|$ on `List Unit`, showing both unboundedness in $\mathbb{R}$ and $\overbar{f}(u) = \infty$ in $\mathbb{R}_{\ge 0}^\infty$). To preserve complete generality without totalization artifacts, Theorem 4.5 is formalized in two complementary forms:
   - `Papers.arxiv_2309_02751.theorem_derivativeAutomaton` works for *every* word function $f : X^* \to \mathbb{R}$ over the full vector space $\mathbb{R}^{X^*}$ using the extended supremum norm in $\mathbb{R}_{\ge 0}^\infty$ (`supENorm`, `prefixClosureENorm`), where all four conclusions hold unconditionally.
   - `Papers.arxiv_2309_02751.theorem_derivativeAutomatonLp` works for bounded word functions $f \in \ell^\infty(X^*, \mathbb{R})$ (`lp (fun _ : List X ↦ ℝ) ⊤`), where the supremum norm is a genuine real-valued norm and `prefixClosure` is a genuine least upper bound in $\mathbb{R}$ (`isLUB_prefixClosure_of_bddAbove`).
2. **Coordinate maximum norm and dimension zero in Theorem 4.2 (`main.tex:120, 182, 261, 329-333`)**: Following Section 2–3, a finite-dimensional real vector space $V$ of dimension $n$ is identified with $\mathbb{R}^n$ via a linear isomorphism `e : V ≃ₗ[ℝ] (Fin n → ℝ)` (or basis `b`), equipping $V$ with the maximum norm `v ↦ ‖e v‖`. Since $\mathbb{N}$ in Lean includes $0$ whereas Section 2 takes $\mathbb{N} = \{1, 2, \dots\}$ and requires nonempty WFA state sets, `exists_nonempty_wfa_of_linear_fin` additionally provides a guaranteed-nonempty WFA on `Fin (max n 1)` for all $n \in \mathbb{N}$.
