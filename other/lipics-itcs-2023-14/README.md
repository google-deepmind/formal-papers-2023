# On Disperser/Lifting Properties of the Index and Inner-Product Functions

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.ITCS.2023.14`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `lipics-itcs-2023-14` (*On Disperser／Lifting Properties of the Index and Inner－Product Functions*, LIPIcs ITCS 2023), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *On Disperser／Lifting Properties of the Index and Inner－Product Functions*
- **Author(s)**: Paul Beame, Sajin Koroth
- **Copyright**: Copyright © Paul Beame, Sajin Koroth (retained under CC BY 4.0).
- **Source**: `lipics-itcs-2023-14`; DOI: https://doi.org/10.4230/LIPIcs.ITCS.2023.14; LIPIcs ITCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.lipics_itcs_2023_14` under `Papers/lipics_itcs_2023_14/`:

| Module | Contents |
| :--- | :--- |
| `Papers/lipics_itcs_2023_14/BinomialMedian.lean` | Kaas–Buhrman median bounds on `ProbabilityTheory.binomial` (Proposition 2.4). |
| `Papers/lipics_itcs_2023_14/DisperserCounterexample.lean` | Deficiency, block min-entropy, Fact 2.3, Observation 3.1, Lemma 3.2, Theorem 1.2, Conjecture 1.1, Corollary 1.3, and Theorem 1.4. |
| `Papers/lipics_itcs_2023_14/RowReduction.lean` | Row-reduced linear systems over $\mathbb{F}_2$ (Definition 2.5), pivot reduction, unique extension, and exact solution-set cardinality. |
| `Papers/lipics_itcs_2023_14/SemiStructuredLifting.lean` | Constant-size index lifting for $(*, \oplus)$-protocols (Theorem 4.1, Lemma 4.2) and $(\oplus, \oplus)$-protocols (Theorem 4.3). |
| `Papers/lipics_itcs_2023_14/ParityDecisionTree.lean` | Parity decision trees, the $\mathbb{F}_2$ affine union lemma, semantic tree-like $\mathrm{Res}(\oplus)$ derivations, Proposition 2.8 (Itsykson–Sokolov equivalence), and Theorem 4.4. |
| `Papers/lipics_itcs_2023_14/ProofComplexityLifting.lean` | Sharpened leaf-count Ben-Sasson–Wigderson theorem (Proposition 2.6), tree-like resolution / DPLL correspondence (Proposition 2.7), CNF index lifting (`liftCNF`), Corollary 4.5, and joint non-vacuity witnesses. |

## Paper-to-Lean Correspondence

| Paper item | Lean declaration(s) in `Papers.lipics_itcs_2023_14` |
| :--- | :--- |
| Conjecture 1.1 | `Conjecture1_1` |
| Theorem 1.2 | `theorem_1_2` |
| Corollary 1.3 | `corollary_1_3_disproof`, `corollary_1_3_omega_bound` |
| Theorem 1.4 | `theorem_1_4` |
| Definition 2.1 (deficiency) | `deficiency`, `subsetDeficiency` |
| Definition 2.2 (blockwise min-entropy) | `blockMarginal`, `HasMinEntropyRate` |
| Fact 2.3 | `fact_2_3` |
| Proposition 2.4 (Kaas–Buhrman) | `IsBinomialMedian`, `exists_isBinomialMedian`, `proposition_2_4` |
| Definition 2.5 (row-reduced matrix/system) | `IsRowReduced`, `LinEq`, `RowReducedSystem`, `RowReducedSystem.isRowReduced_matrix` |
| Proposition 2.6 (Ben-Sasson–Wigderson) | `refutableInWidth_of_derivation_leafCount_lt`, `proposition_2_6` |
| Proposition 2.7 (tree-like resolution ↔ DPLL) | `proposition_2_7` |
| Proposition 2.8 (tree-like $\mathrm{Res}(\oplus)$ ↔ parity DT) | `ParityDecisionTree`, `ResXor.TreeDerivation`, `ResXor.proposition_2_8` |
| Observation 3.1 | `observation_3_1` |
| Lemma 3.2 | `lemma_3_2` |
| Theorem 4.1 (`(*, ⊕)`-protocol lifting) | `IsBobParity`, `theorem_4_1_rel`, `theorem_4_1_fun` |
| Lemma 4.2 (Algorithm 1 invariant & simulation) | `SemiStructuredState`, `lemma_4_2_leaf`, `lemma_4_2_simulation` |
| Theorem 4.3 (`(⊕, ⊕)`-protocol lifting) | `IsBothParity`, `BothParityState`, `bothParity_simulation`, `theorem_4_3_rel`, `theorem_4_3_fun` |
| Theorem 4.4 (parity decision tree lifting) | `ParityDTState`, `parityDT_simulation`, `theorem_4_4_rel`, `theorem_4_4_fun` |
| Corollary 4.5 (tree-like $\mathrm{Res}(\oplus)$ lower bounds) | `liftCNF`, `corollary_4_5`, `corollary_4_5_bound` |

## Upstream Reuse

The formalization builds directly on canonical `Mathlib`, `Cslib`, and `CslibFrontier` carriers:

- `ProbabilityTheory.binomial` (`Mathlib.Probability.Distributions.Binomial`) for Proposition 2.4.
- `Cslib.Probability.PMF.uniformOfFinset`, `Cslib.Probability.PMF.uniformOfFintype`, `Cslib.Probability.minEntropy` for Definitions 2.1–2.2 and Section 3.
- `Cslib.Communication.Protocol`, `Cslib.Communication.Lifting.ind`, `Cslib.Communication.Lifting.lift`, `Cslib.Communication.Lifting.IsDense`, and `Cslib.Communication.Lifting.exists_dense_agreeOn` for Section 4 lifting theorems.
- `Cslib.DecisionTree`, `Cslib.parityOn`, and `Cslib.BitString.equivFin` for decision trees, $\mathbb{F}_2$-parities, and binary index encodings.
- `Cslib.Logic.PL.CNF`, `Cslib.Logic.PL.CNF.Derivation`, `Cslib.Logic.PL.CNF.RefutableInWidth`, `Cslib.DecisionTree.FindsFalsifiedClause`, and `Cslib.Logic.PL.CNF.RefutableInWidth.of_restrict` for Propositions 2.6–2.7 and Corollary 4.5.

## Formalization Notes

- **Explicit parameter thresholds**: Where the source paper states asymptotic or implicit integer thresholds (such as $m \ge 4$ in Theorem 4.1, $\ell \ge 2$ i.e. $m = 2^\ell \ge 4$ in Theorem 4.4 and Corollary 4.5, and $\Delta \ge 1, b \ge 1$ in Theorem 1.4), the Lean statements make these explicit with sharp constants: in particular, `theorem_4_1_rel` establishes $(1/2) \cdot T.\mathrm{depth} \cdot \log_2 m \le P.\mathrm{depth}$ for all $m \ge 4$, `theorem_4_3_rel` establishes $T.\mathrm{depth} \le 2 \cdot \log_{2^\ell}(P.\mathrm{leafCount})$ for all $\ell \ge 1$, and `theorem_4_4_rel` establishes $T.\mathrm{depth} \le t.\mathrm{depth}$, $2^{T.\mathrm{depth}} \le t.\mathrm{leafCount}$, $T.\mathrm{leafCount} \le t.\mathrm{leafCount}$, and $T.\mathrm{nodeCount} \le t.\mathrm{nodeCount}$ for all $\ell \ge 2$.
- **Semantic tree-like $\mathrm{Res}(\oplus)$**: In `ParityDecisionTree.lean`, `ResXor.TreeDerivation` models tree-like $\mathrm{Res}(\oplus)$ semantically via affine falsifying subsets of $V \to \mathrm{Bool}$ over $\mathbb{F}_2$, following the characterization of Itsykson and Sokolov. The $\mathbb{F}_2$ affine union lemma (`isAffineSubset_subset_union_iff`) proves that every binary semantic inference between affine clauses splits along an $\mathbb{F}_2$-parity, yielding the exact leaf-count, node-count, and depth equivalence of Proposition 2.8 (`ResXor.proposition_2_8`).
- **Joint non-vacuity witnesses**: Compiling standard-axiom witnesses instantiating the main theorems on concrete non-degenerate finite inputs are provided in `Papers/lipics_itcs_2023_14/ProofComplexityLifting.lean` (`witness_proposition_2_4`, `witness_theorem_1_2`, `witness_theorem_1_4`, `witness_theorem_4_1`, `witness_theorem_4_3`, `witness_theorem_4_4`, `witness_corollary_4_5`).
