# Lifting to Parity Decision Trees via Stifling (`lipics-itcs-2023-33`)

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.ITCS.2023.33`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Arkadev Chattopadhyay, Nikhil S. Mande, Swagato Sanyal, and Suhail Sherif's ITCS 2023 paper *"Lifting to Parity Decision Trees via Stifling"* (`doi:10.4230/LIPIcs.ITCS.2023.33`), carried out in `namespace Papers.lipics_itcs_2023_33` unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Lifting to Parity Decision Trees via Stifling*
- **Author(s)**: Arkadev Chattopadhyay, Nikhil S. Mande, Swagato Sanyal, and Suhail Sherif
- **Copyright**: Copyright © Arkadev Chattopadhyay, Nikhil S. Mande, Swagato Sanyal, and Suhail Sherif (retained under CC BY 4.0).
- **Source**: `lipics-itcs-2023-33`; DOI: https://doi.org/10.4230/LIPIcs.ITCS.2023.33; LIPIcs ITCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalized Results

All public declarations live in `namespace Papers.lipics_itcs_2023_33` under `Papers/lipics_itcs_2023_33/`:

| Paper Item | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Definition 1 (`k`-stifled) | `Stifled`, `stifled_iff_partialAssignment` | `Defs.lean` |
| Definitions 5 & 6 (`IND_m`, `IP_m`, `MAJ_n`) | `indGadget`, `ipGadget`, `majGadget` | `Defs.lean` |
| Decision / Parity / Subspace / Non-Adaptive DTs | `dtDepth`, `dtSize`, `ParityDecisionTree`, `pdtDepth`, `pdtSize`, `SubspaceDecisionTree`, `sdtDepth`, `NonAdaptiveDT`, `NonAdaptivePDT`, `nadtDepth`, `napdtDepth` | `Defs.lean` |
| Theorem 2 (`PDTsize(f ∘ g) ≥ 2^(DT(f)·k)`) | `theorem2`, `theorem2_fin` | `MainTheorems.lean` |
| Theorem 3 (`sDT(f ∘ g) ≥ DT(f)·k`) | `theorem3`, `theorem3_fin` | `MainTheorems.lean` |
| Theorem 4 (`PDT(f ∘ g) ≥ DT(f)·k`) | `theorem4`, `theorem4_fin` | `MainTheorems.lean` |
| Remark 20 (`PDT(f ∘ g) ≥ DT(f)·k + 1` for `DT(f) > 0`) | `remark20`, `remark20_fin`, `remark20_constant_counterexample` | `MainTheorems.lean` |
| Theorem 21 (`NAPDT(f ∘ g) ≥ NADT(f)·k`) | `theorem21`, `theorem21_fin` | `MainTheorems.lean` |
| Claims 7 & 8, Remark 25 | `claim7_indGadget`, `claim8_ipGadget`, `remark25_indGadget`, `remark25_ipGadget` | `MainTheorems.lean` |
| Claim 26 (Majority is stiflest) | `claim26_not_stifled`, `claim26_majGadget` | `MainTheorems.lean` |
| Corollaries 10 & 11, Tightness (`⊕_n ∘ IND_m`) | `corollary10`, `corollary11`, `dtDepth_parity`, `pdtDepth_parity_ind_le` | `MainTheorems.lean` |
| Claim 9 (Random gadget stifling) | `claim9_prob_not_stifled`, `claim9_random_stifled` | `RandomGadget.lean` |
| Section 1.1 (Proof complexity lifting) | `cnfSearchRel`, `composeCNF`, `length_composeCNF_le`, `width_mem_composeCNF_le`, `proofComplexity_pdtSize_lifting`, `proofComplexity_sdtDepth_lifting`, `proofComplexity_pdtDepth_lifting` | `ProofComplexity.lean` |
| Definition 12 (`Stifle`), Definition 13 (`FindVars`), Definition 14 (`RowReduce`), Claims 17–18, Observation 19 | `stifle`, `findVars`, `solveLinearSystem`, `rowReduce`, `evalOnPa`, `ValidState` | `Defs.lean`, `LinearAlgebra.lean`, `Simulation.lean`, `SimulationAlg.lean` |
| Claim 22 (Equivalence of Theorems 2 & 3) | `claim22_thm2_from_thm3`, `claim22_thm3_from_thm2` | `AppendixRelations.lean` |
| Claim 23 (`sDT` vs `log₂(PDTsize)`) | `claim23_counterexample`, `claim23_lower_repaired`, `claim23_lower_two_log`, `claim23_upper` | `AppendixRelations.lean` |
| Claim 24 (`R_{1/3}^{cc}(F) = O(log s · log log s)`) | `claim24_publicCoin_upper` | `AppendixRelations.lean` |

### Upstream Declarations Reused

- `Cslib.DecisionTree`, `Cslib.DecisionTree.eval`, `Cslib.DecisionTree.depth`, `Cslib.DecisionTree.complexity`, `Cslib.DecisionTree.leafCount`, `Cslib.DecisionTree.mapQueries`, `Cslib.DecisionTree.map`, `Cslib.DecisionTree.complexity_parity` (`CslibFrontier.Computability.DecisionTree.*`)
- `Cslib.BitString`, `Cslib.BitString.block`, `Cslib.BitString.PartialAssignment`, `Cslib.parity`, `Cslib.majority`, `Cslib.threshold`, `Cslib.BitString.toZModSpace`, `Cslib.BitString.orthogonal`, `Cslib.BitString.finrank_orthogonal_add_finrank` (`Cslib.Foundations.Data.BitString`, `CslibFrontier.Foundations.Data.BitString.*`)
- `Cslib.Communication.Protocol`, `Cslib.Communication.PublicCoin`, `Cslib.Communication.PublicCoin.ecomplexity` (`CslibFrontier.Computability.Communication.*`)
- `Cslib.Logic.PL.CNF`, `Cslib.Logic.PL.CNF.Derivation.findsFalsifiedClause_toDecisionTree` (`CslibFrontier.Logics.Propositional.*`)
- `Cslib.Probability.PMF.uniformOfFintype`, `Cslib.Probability.PMF.toOuterMeasure_bind_le`, `Cslib.Probability.PMF.toOuterMeasure_bind_failure_le`, `Cslib.Probability.PMF.toOuterMeasure_bind_failure_toReal_le` (`Cslib.Probability.PMF`, `CslibFrontier.Probability.PMF.*`)

## Formalization Notes

1. **Lower bound in Claim 23 (`log₂(PDTsize(F)) / log₂(n)` vs `log₂(PDTsize(F)) / log₂(n + 1)`)**:
   Appendix A (`Claim 23`) states `log₂(PDTsize(F)) / log₂ n ≤ sDT(F)` for total functions/relations on `n` bits. On `n = 2`, the 2-bit conjunction `AND₂(x₀, x₁) = x₀ ∧ x₁` can be computed by a single affine-subspace query checking whether `(x₀, x₁) ∈ {(1, 1)}`, giving `sDT(AND₂) ≤ 1`, whereas every parity decision tree for `AND₂` has at least `3` leaves, so `log₂(PDTsize(AND₂)) / log₂ 2 ≥ log₂ 3 > 1 ≥ sDT(AND₂)`. Formally verified in `Papers.lipics_itcs_2023_33.claim23_counterexample`. The exact count of parity constraints defining an affine subspace in `𝔽₂ⁿ` is at most `n` (with one additional branch per parity check, yielding `(n + 1)^d` leaves for depth `d`), which establishes the sharp inequality `log₂(PDTsize(F)) / log₂(n + 1) ≤ sDT(F)` for all `n ≥ 1` (`Papers.lipics_itcs_2023_33.claim23_lower_repaired`), and `log₂(PDTsize(F)) / (2 · log₂ n) ≤ sDT(F)` for all `n ≥ 2` (`Papers.lipics_itcs_2023_33.claim23_lower_two_log`). Correspondingly, `Claim 22` (`Papers.lipics_itcs_2023_33.claim22_thm3_from_thm2`) derives Theorem 3 from Theorem 2 with the `2 · log₂(n · m)` denominator factor.

2. **Non-triviality hypothesis in Remark 20 (`0 < DT(f)`)**:
   `Remark 20` states `PDT(f ∘ g) ≥ DT(f) · k + 1`, which implicitly requires `f` to be non-constant (`0 < DT(f)`): for a constant function `f(x) = false` (`DT(f) = 0`), `PDT(f ∘ g) = 0 < 1 = DT(f) · k + 1`. We include the explicit hypothesis `0 < dtDepth f` in `Papers.lipics_itcs_2023_33.remark20` and `Papers.lipics_itcs_2023_33.remark20_fin`, and verify the boundary case in `Papers.lipics_itcs_2023_33.remark20_constant_counterexample`.

3. **Explicit finite threshold in Claim 9 (`m ≥ 64`)**:
   The asymptotic constant-probability bound `"at least 9/10"` for a uniformly random `g : BitString m → Bool` to be `⌊log₂ m / 2⌋`-stifled holds concretely for all `m ≥ 64` (verified explicitly in `Papers.lipics_itcs_2023_33.claim9_prob_not_stifled` and `Papers.lipics_itcs_2023_33.claim9_random_stifled`).
