# A Sharp Ramsey Theorem for Ordered Hypergraph Matchings (`arXiv:2309.04813`)

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A Sharp Ramsey Theorem for Ordered Hypergraph Matchings* by Lisa Sauermann and Dmitrii Zakharov.

## Formalization Notes

All references below are to the compiled journal source `journal_version.tex` (*Advances in Combinatorics* 2025:6, `arXiv:2309.04813v4`, `DOI: 10.19086/aic.2025.6`).

### 1. Integer-shift threshold condition in Definition 4.2 (Section 4)

#### Source Statement Discrepancy

In Section 4, Definition 4.2, the second paragraph models $\mathcal{H}$ and an $r$-partite matching $\mathcal{H}_r$ as collections of pairwise disjoint size-$r$ subsets of $\mathbb{Z}$, chooses thresholds $x_0 < x_1 < \dots < x_r$ in $\mathbb{R}$ with $|e \cap (x_{i-1}, x_i)| = 1$ for all $i = 1, \dots, r$ and $e \in \mathcal{H}_r$, and states:

> Take a large integer $N$ such that $N > x_i - x_{i-1}$ for $i = 1, \dots, r$, and define the blow-up $\mathcal{H}[\mathcal{H}_r]$ to be the collection of size-$r$ subsets of $\mathbb{Z}$ of the form $\{N x_1 + y_1, N x_2 + y_2, \dots, N x_r + y_r\}$ for all edges $\{x_1, \dots, x_r\} \in \mathcal{H}$ with $x_1 < \dots < x_r$ and all edges $\{y_1, \dots, y_r\} \in \mathcal{H}_r$ with $y_1 < \dots < y_r$.

Requiring only the adjacent part-width condition $N > x_i - x_{i-1}$ ($i = 1, \dots, r$) does not ensure that distinct blocks of shifted vertices $N x + y$ remain separated when $x$ increases by $1$ and the index of $y \in (x_0, x_r)$ jumps across multiple parts. Specifically, comparing $N x + y_r$ against $N(x + 1) + y_1$ requires $y_r - y_1 < N$; when only $N > x_i - x_{i-1}$ holds for each $i$, $y_r - y_1$ can reach or exceed $N$. As a result, the shifted sets $\{N x_1 + y_1, \dots, N x_r + y_r\}$ can fail to be pairwise disjoint, and even when they are pairwise disjoint they need not be isomorphic to $\mathcal{H}[\mathcal{H}_r]$ and can violate Eq. (4.1) ($L_P(\mathcal{H}[\mathcal{H}_r]) \le L_P(\mathcal{H}) L_P(\mathcal{H}_r)$).

#### Amended Formulation

The order-theoretic construction in the first paragraph of Definition 4.2 corresponds cleanly to the lexicographic blow-up on $V(\mathcal{H}) \times_{\mathrm{lex}} V(\mathcal{H}_r)$ (`Papers.arxiv_2309_04813.blowUp`), which satisfies `(blowUp H Hr).size = H.size * Hr.size` and Eq. (4.1) (`maxCliqueSize_blowUp_le`) without any integer shift parameter.

For the integer-shift model on $\mathbb{Z}$, replacing the adjacent-step hypothesis $N > x_i - x_{i-1}$ by the global width condition $N > x_r - x_0$ (or directly $\forall y_1, y_2 \in V(\mathcal{H}_r),\ y_1 - y_2 < N$) restores both disjointness and order isomorphism with `blowUp H Hr`:

- `Papers.arxiv_2309_04813.forall_sub_lt_of_hasPartiteThresholds` (`Papers/arxiv_2309_04813/BlowUp.lean`): proves that $(N : \mathbb{R}) > x_r - x_0$ implies $y_1 - y_2 < N$ for all $y_1, y_2 \in V(\mathcal{H}_r)$.
- `Papers.arxiv_2309_04813.intBlowUp` and `Papers.arxiv_2309_04813.intBlowUp_maxCliqueSize_eq` (`Papers/arxiv_2309_04813/BlowUp.lean`): prove under $\forall y_1, y_2 \in V(\mathcal{H}_r),\ y_1 - y_2 < N$ that the shifted sets form a valid ordered $r$-uniform matching of size $|\mathcal{H}| \cdot |\mathcal{H}_r|$ with `maxCliqueSize (intBlowUp N H Hr hN) P = maxCliqueSize (blowUp H Hr) P` for every $r$-pattern $P$.

#### Verified Lean Counterexamples

Both counterexamples in [`Papers/arxiv_2309_04813/BlowUp.lean`](Papers/arxiv_2309_04813/BlowUp.lean) satisfy all standing and local hypotheses of Definition 4.2 ($r = 2$, $2$-uniform matchings $\mathcal{H}, \mathcal{H}_r$ on $\mathbb{Z}$, `IsRPartite Hr`, `HasPartiteThresholds Hr (Composition.ones 2) x`, and $N > x_i - x_{i-1}$ for every $i \in \{1, 2\}$):

1. `blowUp_local_bound_not_disjoint`: take $\mathcal{H} = \{\{1, 2\}, \{3, 4\}\}$, $\mathcal{H}_r = \{\{1, 4\}\}$ with $x = (1/2, 5/2, 9/2)$, and $N = 3$ (so $N = 3 > x_i - x_{i-1} = 2$ for $i = 1, 2$, while $N < x_2 - x_0 = 4$). The shifted sets from $\{1, 2\}$ and $\{3, 4\}$ are $\{4, 10\}$ and $\{10, 16\}$, which intersect at vertex $10$ and fail to form a matching.
2. `blowUp_local_bound_wrong_pattern`: take $\mathcal{H} = \{\{1, 2\}, \{3, 4\}\}$, $\mathcal{H}_r = \{\{1, 6\}\}$ with $x = (1/2, 7/2, 13/2)$, and $N = 4$ (so $N = 4 > x_i - x_{i-1} = 3$ for $i = 1, 2$). The shifted sets $\{5, 14\}$ and $\{13, 22\}$ are pairwise disjoint and form a valid $2$-uniform matching $\mathcal{H}_{\mathrm{bad}}$ of size $2 = |\mathcal{H}| \cdot |\mathcal{H}_r|$, yet they realize pattern $\mathrm{ABAB}$ rather than $\mathrm{AABB}$, giving $L_{\mathrm{ABAB}}(\mathcal{H}_{\mathrm{bad}}) = 2 > 1 \cdot 1 = L_{\mathrm{ABAB}}(\mathcal{H}) L_{\mathrm{ABAB}}(\mathcal{H}_r)$, contradicting Eq. (4.1) and isomorphism with `blowUp H Hr`.

## Source & Attribution

- **Title**: *A Sharp Ramsey Theorem for Ordered Hypergraph Matchings*
- **Authors**: Lisa Sauermann and Dmitrii Zakharov
- **Copyright**: Copyright © 2023 Lisa Sauermann and Dmitrii Zakharov (retained by the author(s) under CC BY 4.0)
- **Source**: [arXiv:2309.04813v4](https://arxiv.org/abs/2309.04813v4) (`journal_version.tex`), published in *Advances in Combinatorics* 2025:6, 18 pp., DOI: [`10.19086/aic.2025.6`](https://doi.org/10.19086/aic.2025.6)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Both the source work and this formalization are provided without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2309_04813/`, `Papers/arxiv_2309_04813/**/*.lean`, and `README.md`) is an AI-generated adaptation derived from the source paper above, translating and formalizing its mathematical definitions, constructions, statements, and proofs into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, constructions, lemmas, propositions, theorems, and illustrative figures in Sections 1–4 of the compiled journal source (`journal_version.tex`). All theorems are proved unconditionally in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.

- The multi-dimensional Erdős–Szekeres theorem (upper bound and sharp base-$N$ positive-coordinate extremal construction) is formalized in full generality in `PaperLib.Order.Monotone.SignMonotone`.
- A minor threshold discrepancy in the coordinate formulation of blow-ups in Section 4 (Definition 4.2: local step bound $N > x_i - x_{i-1}$ vs. the global width bound $N > x_r - x_0$) is documented with compiling counterexamples and repaired integer-shift theorems in [Formalization Notes](#formalization-notes).

## Module Structure

| Module | Contents |
|:--- |:--- |
| `PaperLib.Order.Monotone.SignMonotone` | Multi-dimensional Erdős–Szekeres theorem (`Order.card_le_prod_of_hasDistinctCoords`) and positive real extremal construction (`Order.exists_finset_real_pos_card_eq_prod`). |
| [`Papers/arxiv_2309_04813/Defs.lean`](Papers/arxiv_2309_04813/Defs.lean) | `OrderedMatching` (extending `TauCeti.UniformHypergraph`), `Pattern`, `edgePairPattern`, `IsPatternClique`, `maxCliqueSize`, `maxAnyCliqueSize`, `ramseyMatchingNumber`, and integer realization (`OrderedMatching.exists_int_realization`). |
| [`Papers/arxiv_2309_04813/Patterns.lean`](Papers/arxiv_2309_04813/Patterns.lean) | Refinement poset `CompRefines` / `CompCovers` on `Composition r`, maximal chains (`CompTailChain`, `CompMaximalChain`), collectable patterns (`patternOfCompSign`, `patternClass`, `IsCollectable`), and chain/class cardinalities. |
| [`Papers/arxiv_2309_04813/UpperBound.lean`](Papers/arxiv_2309_04813/UpperBound.lean) | `IsCompPartite`, `IsIntervalWiseCompPartite`, refinement monotonicity, and the interval-wise upper bound (`card_le_prod_of_isIntervalWiseCompPartite`). |
| [`Papers/arxiv_2309_04813/MainUpper.lean`](Papers/arxiv_2309_04813/MainUpper.lean) | Caro–Wei theorem (`exists_indepSet_sum_inv_degree_le`), dichotomy (`exists_intervalWise_or_refines_partite`), inductive upper bound (`size_le_of_isCompPartite`), multiparameter and uniform upper bounds, and $L_r(n)$ / subcollection asymptotic bounds. |
| [`Papers/arxiv_2309_04813/ChainContraction.lean`](Papers/arxiv_2309_04813/ChainContraction.lean) | Boundary contraction (`shrinkBoundary`, `contractIndex`, `contractComp`, `contractChain`) along maximal refinement chains. |
| [`Papers/arxiv_2309_04813/DoublePattern.lean`](Papers/arxiv_2309_04813/DoublePattern.lean) | Pattern-doubling injection (`doublePattern`), class bijection, and product reindexing along maximal chains. |
| [`Papers/arxiv_2309_04813/DoubleMatching.lean`](Papers/arxiv_2309_04813/DoubleMatching.lean) | Vertex doubling on ordered integer matchings (`doubleMatching`) and clique preservation bounds. |
| [`Papers/arxiv_2309_04813/BlowUp.lean`](Papers/arxiv_2309_04813/BlowUp.lean) | `IsRPartite`, lexicographic blow-up (`blowUp`), clique bound `maxCliqueSize_blowUp_le`, repaired integer-shift realization (`intBlowUp`), and Definition 4.2 local-bound counterexamples. |
| [`Papers/arxiv_2309_04813/LowerBound.lean`](Papers/arxiv_2309_04813/LowerBound.lean) | $r$-partite construction (`exists_rPartite_matching_maxCliqueSize_le`), chain-indexed construction (`exists_matching_chain_lower_bound`), maximizing construction (`exists_matching_max_chain_prod`), upper–lower comparison, and `ramseyMatchingNumber_sandwich`. |
| [`Papers/arxiv_2309_04813/Examples.lean`](Papers/arxiv_2309_04813/Examples.lean) | Concrete matching realizations from Figures 3.1, 4.1, and 4.2 and joint intended-domain witnesses (`exists_nonvacuity_witness_r2`, `exists_nonvacuity_witness_r3`). |
| [`Papers/arxiv_2309_04813/`](Papers/arxiv_2309_04813/) | Umbrella module re-exporting the entire formalization. |

## Source-to-Lean Correspondence

| Source Reference (`journal_version.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Abstract & Section 1 ($L_r(n)$ estimates & $C_r^{-1/(2^r-1)} \to 1$) | `Papers.arxiv_2309_04813.ramseyMatchingNumber_ge_const_rpow`, `ramseyMatchingNumber_gt_half_rpow`, `floor_half_rpow_le_maxAnyCliqueSize`, `exists_isPatternClique_card_eq_floor_half_rpow`, `tendsto_ramseyConstant_rpow_atTop`, `exists_asymptotic_const_ramseyMatchingNumber`, `exists_isPatternClique_card_eq_asymptotic_const`, `ramseyMatchingNumber_sandwich` |
| Theorem 1.1 | `Papers.arxiv_2309_04813.size_le_two_pow_mul_factorial_mul_pow` |
| Theorem 1.2, Eq. (1.1) | `Papers.arxiv_2309_04813.size_le_sum_chains_prod` |
| Theorem 1.3, Eq. (1.2) | `Papers.arxiv_2309_04813.exists_matching_max_chain_prod`, `maxChainProd_le_two_pow_mul_sum`, `two_pow_mul_sum_le_const_mul_maxChainProd` |
| Theorem 2.1 (Multi-dimensional Erdős–Szekeres) | `Order.card_le_prod_of_hasDistinctCoords`, `Order.exists_finset_int_card_eq_prod`, `Order.exists_finset_real_pos_card_eq_prod` |
| Definition 3.1 | `Papers.arxiv_2309_04813.IsCompPartite`, `IsIntervalWiseCompPartite` |
| Lemma 3.2 | `Papers.arxiv_2309_04813.card_le_prod_of_isIntervalWiseCompPartite` |
| Proposition 3.3 & Caro–Wei | `Papers.arxiv_2309_04813.exists_intervalWise_or_refines_partite`, `exists_indepSet_sum_inv_degree_le` |
| Theorem 3.4 | `Papers.arxiv_2309_04813.size_le_of_isCompPartite` |
| Theorem 4.1 | `Papers.arxiv_2309_04813.exists_matching_chain_lower_bound`, `exists_matching_chain_lower_bound_maxCliqueSize` |
| Definition 4.2 & Eq. (4.1) | `Papers.arxiv_2309_04813.blowUp`, `blowUp_size`, `maxCliqueSize_blowUp_le`, `intBlowUp`, `intBlowUp_maxCliqueSize_eq` |
| Lemma 4.3 | `Papers.arxiv_2309_04813.exists_rPartite_matching_maxCliqueSize_le` |
| Figures 3.1, 4.1, and 4.2 | `Papers.arxiv_2309_04813.figPartiteExample_isCompPartite`, `figPartiteExample_not_isIntervalWiseCompPartite`, `figIntervalWiseExample_isIntervalWiseCompPartite`, `figRPartiteExample_isRPartite`, `figBlowUpExample_size`, `figBlowUpTikzExample`, `figBlowUpTikzExample_size`, `figBlowUpTikzExample_maxCliqueSize_eq` |

## Verification

All declarations build cleanly under Lean `v4.36.0` (`lake build --no-ansi -q PaperLib.Order.Monotone.SignMonotone Papers.arxiv_2309_04813`) with zero warnings, zero `sorry`s, passing linter checks (`lake exe runLinter --no-build PaperLib.Order.Monotone.SignMonotone`), scoped module-system checks (`lake exe module-system Papers.arxiv_2309_04813 PaperLib.Order.Monotone.SignMonotone`), and standard Lean axiom footprints (`lake exe axioms --module Papers.arxiv_2309_04813` and `lake exe axioms --module PaperLib.Order.Monotone.SignMonotone`).
