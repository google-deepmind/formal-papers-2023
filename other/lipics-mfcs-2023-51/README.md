# Depth-3 Circuits for Inner Product (`lipics-mfcs-2023-51`)

> This formalization is of the published version of the paper (DOI `10.4230/LIPIcs.MFCS.2023.51`) — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then, e.g. in a subsequent revision or extended publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Depth-3 Circuits for Inner Product* (LIPIcs MFCS 2023), proved
unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Depth-3 Circuits for Inner Product*
- **Author(s)**: Mika Göös, Ziyi Guan, and Tiberiu Mosnoi
- **Copyright**: Copyright © Mika Göös, Ziyi Guan, and Tiberiu Mosnoi (retained under CC BY 4.0).
- **Source**: `lipics-mfcs-2023-51`; DOI: https://doi.org/10.4230/LIPIcs.MFCS.2023.51; LIPIcs MFCS 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

For the $2n$-bit inner product function
$\mathrm{IP}_n(x, y) = \sum_{i=1}^n x_i y_i \bmod 2$, let $\Sigma_3^2(\mathrm{IP}_n)$ denote
the minimum top fan-in (equivalently, up to a polynomial $O(n^2)$ factor, the minimum total gate
count) of a depth-3 $\mathrm{OR}\text{-}\mathrm{AND}\text{-}\mathrm{OR}$ circuit of bottom
fan-in at most $2$ computing $\mathrm{IP}_n$. Define the normalized asymptotic exponent
$\alpha_n = \log_2(\Sigma_3^2(\mathrm{IP}_n)) / n$.

This formalization establishes the paper's full upper and lower bounds (Theorem 1):
$$0.847 < \log_2(9/5) \le \liminf_{n \to \infty} \alpha_n \le \limsup_{n \to \infty} \alpha_n \le \max\!\bigl(H(p_0),\, \tfrac{1}{2} H(X_{p_0})\bigr) < 0.9655$$
at $p_0 = 3909 / 10000$, for both top fan-in (`sigmaThreeSize 2 (ipFun n)`) and total gate count
(`sigmaThreeGateSize 2 (ipFun n)`), together with all intermediate sections: the covering LP and
Lovász integrality gap (Section 1.2), the random matching collision upper bound (Section 2), the
2-CNF implication-graph structure theorem and dual distribution lower bound (Section 3), and the
irredundancy analysis of Remark 9.

## Module Structure

- `Papers/lipics_mfcs_2023_51/`: root re-export module.
- `Papers/lipics_mfcs_2023_51/Defs.lean`: core definitions (`ipFun`, `IsTwoCNF`, `SmallClause`,
  `CanonTwoCNF`, `sigmaThreeGateSize`, `IsFracCover`, `IsIntCover`, `IsDualDist`, `patternCount`,
  `patternFrac`, `binEntropy2`, `xPatternEntropy2`, `phiColl`, `binomDist`, `cnfProb`,
  `ConsistentSigned2CNF`, `IPSymmetry`, `StructuredTemplate`, `StructuredFormula`).
- `Papers/lipics_mfcs_2023_51/CoveringLP.lean`: Section 1.2 weighted greedy set cover, Lemma 2
  (`Opt ≤ Opt^ℤ ≤ (1 + N log 2) Opt`), dual LP weak duality, and exact / polynomial equivalences
  between `sigmaThreeSize 2`, `intCoverOpt`, and `sigmaThreeGateSize 2`.
- `Papers/lipics_mfcs_2023_51/UpperBound.lean`: Section 2.1–2.2 low-weight cover (Lemma 3),
  warm-up random matching analysis, and Claim 5 collision probability lower bound.
- `Papers/lipics_mfcs_2023_51/UpperBoundLemma4.lean`: Section 2.3 high-weight cover (Lemma 4)
  via dyadic coordinate reduction and combined upper bound `sigmaThreeSize_ipFun_upper`.
- `Papers/lipics_mfcs_2023_51/Structure.lean`: Section 3.2–3.3 implication-graph analysis,
  Lemma 10 (`singleton_scc_implies`), and the 2-CNF structure theorem (Lemma 7, `structure_lemma`).
- `Papers/lipics_mfcs_2023_51/Remark9.lean`: exact irredundancy analysis of the three structured
  families (`.nand`, `.ladder`, `.matching`) referenced in Remark 9.
- `Papers/lipics_mfcs_2023_51/LowerBoundBlocks.lean`: binomial product distribution `D_p` at
  $p^* = 2/3$, small-block probability evaluations, Equation (4) (`maxProbFormula_pStar`), and
  block coordinate decomposition for structured templates.
- `Papers/lipics_mfcs_2023_51/LowerBound.lean`: Section 3.1 and 3.4 probability upper bounds for
  structured formulas (Lemma 8, `prob_structuredFormula_le`), all consistent 2-CNFs (Lemma 6,
  `prob_consistent_le`), dual mass of $\mathrm{IP}_n$ at $p^* = 2/3$, and lower bound
  `sigmaThreeSize_ipFun_lower`.
- `Papers/lipics_mfcs_2023_51/Main.lean`: Theorem 1 (analytic and numerical forms for both top
  fan-in and total gate count) plus concrete small-$n$ witnesses (`sigmaThreeSize_ipFun_one`,
  `sigmaThreeSize_ipFun_two_le`).

## Source-to-Lean Correspondence

| Paper Result | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Theorem 1 (top fan-in, analytic) | `Papers.lipics_mfcs_2023_51.theorem1_alpha_bounds` | `Main.lean` |
| Theorem 1 (top fan-in, numerical) | `Papers.lipics_mfcs_2023_51.theorem1_numeric` | `Main.lean` |
| Theorem 1 (gate count, analytic) | `Papers.lipics_mfcs_2023_51.theorem1_gateSize_alpha_bounds` | `Main.lean` |
| Theorem 1 (gate count, numerical) | `Papers.lipics_mfcs_2023_51.theorem1_gateSize_numeric` | `Main.lean` |
| Numerical witness `0.847 < log₂(9/5)` | `Papers.lipics_mfcs_2023_51.lowerAlpha_gt` | `Main.lean` |
| Numerical witness `max(H(p₀), H(X_{p₀})/2) < 0.9655` | `Papers.lipics_mfcs_2023_51.upperAlpha_lt` | `Main.lean` |
| Lemma 2 (covering LP integrality gap) | `Papers.lipics_mfcs_2023_51.fracCoverOpt_le_intCoverOpt`, `intCoverOpt_le_mul_fracCoverOpt` | `CoveringLP.lean` |
| Dual LP weak duality | `Papers.lipics_mfcs_2023_51.one_le_mul_fracCoverCost_of_isDualDist`, `Papers.lipics_mfcs_2023_51.inv_le_intCoverOpt_of_isDualDist` | `CoveringLP.lean` |
| $\Sigma_3^2$ size vs LP & gate count | `Papers.lipics_mfcs_2023_51.sigmaThreeSize_eq_intCoverOpt`, `sigmaThreeGateSize_le_mul_sigmaThreeSize` | `CoveringLP.lean` |
| Lemma 3 (low-weight inputs) | `Papers.lipics_mfcs_2023_51.lemma3_cover` | `UpperBound.lean` |
| Claim 5 (random matching collision) | `Papers.lipics_mfcs_2023_51.claim5_phiColl_prob` | `UpperBound.lean` |
| Lemma 4 (high-weight inputs) | `Papers.lipics_mfcs_2023_51.lemma4_cover` | `UpperBoundLemma4.lean` |
| Combined upper bound | `Papers.lipics_mfcs_2023_51.sigmaThreeSize_ipFun_upper` | `UpperBoundLemma4.lean` |
| Equation (4) (`p^* = 2/3` formulas) | `Papers.lipics_mfcs_2023_51.cnfProb_maxFormulaNand`, `cnfProb_maxFormulaColl`, `maxProbFormula_pStar` | `LowerBoundBlocks.lean` |
| Lemma 6 (consistent 2-CNF probability) | `Papers.lipics_mfcs_2023_51.prob_consistent_le` | `LowerBound.lean` |
| Lemma 7 (structure theorem) | `Papers.lipics_mfcs_2023_51.structure_lemma` | `Structure.lean` |
| Lemma 8 (structured formula probability) | `Papers.lipics_mfcs_2023_51.prob_structuredFormula_le` | `LowerBound.lean` |
| Lemma 10 (singleton SCC implication) | `Papers.lipics_mfcs_2023_51.singleton_scc_implies` | `Structure.lean` |
| Combined lower bound | `Papers.lipics_mfcs_2023_51.sigmaThreeSize_ipFun_lower` | `LowerBound.lean` |
| Remark 9 (template irredundancy) | `Papers.lipics_mfcs_2023_51.nand_irredundant`, `ladder_irredundant_two`, `match_witness_one`, `match_redundant_ge_two` | `Remark9.lean` |
| Small-$n$ circuit witnesses | `Papers.lipics_mfcs_2023_51.sigmaThreeSize_ipFun_one`, `sigmaThreeSize_ipFun_two_le` | `Main.lean` |

## Upstream Libraries Reused

- **CslibFrontier**: `CslibFrontier.Logics.Propositional.SigmaThree` (`IsSigmaThree`,
  `sigmaThreeSize`), `CslibFrontier.Logics.Propositional.CNF.TwoCNF` (`CNF.Implies`,
  implication-graph reachability and consistency),
  `CslibFrontier.Foundations.Data.BitString.Basic` (`BitString`),
  `CslibFrontier.Foundations.Data.BitString.Parity.DotProduct` (`dotProduct`),
  `CslibFrontier.Foundations.Data.Nat.Choose.Entropy`, `CslibFrontier.Probability.PMF.Coin`,
  `CslibFrontier.Probability.IID`, `CslibFrontier.Probability.Entropy`.
- **TauCeti**: `TauCeti.Combinatorics.Enumerative.PerfectMatching` (perfect matchings on
  `Fin (2 * m)` and their cardinality).
- **Mathlib**: `Real.binEntropy`, `Real.qaryEntropy`, `Filter.liminf`, `Filter.limsup`, finite
  combinatorics, and real analysis.

## Formalization Notes

1. **Remark 9 (irredundancy of the three structured template families)**:
   In Section 3.2 (Remark 9), the paper notes informally that all three template families in
   Lemma 7 (NAND, ladder, and matching) are irredundant, in the sense that a formula in each family
   need not imply any formula from the other two. Formalizing this exactly in `Remark9.lean`
   reveals a subtle boundary at $n \ge 2$ for the matching family:
   - The **NAND** template is irredundant for every $n \ge 1$
     (`Papers.lipics_mfcs_2023_51.nand_irredundant`): `maxFormulaNand n` is consistent with
     $\mathrm{IP}_n$ (`consistentSigned2CNF_maxFormulaNand`) and implies no structured formula of
     type `.ladder` or `.matching` (in fact it has no binary implications at all).
   - The **ladder** template is irredundant at $n = 2$
     (`Papers.lipics_mfcs_2023_51.ladder_irredundant_two`): a width-2 ladder formula is
     consistent with $\mathrm{IP}_2$ and implies neither a `.nand` nor a `.matching` formula.
   - The **matching** template is irredundant at $n = 1$
     (`Papers.lipics_mfcs_2023_51.match_witness_one`, witnessed by the formula $x_0 \wedge y_0$,
     which implies no `.nand` or `.ladder` formula), whereas for every $n \ge 2$ every consistent
     signed 2-CNF that implies a `.matching` formula (under any $\mathrm{IP}_n$ symmetry) also
     implies a `.ladder` formula (`Papers.lipics_mfcs_2023_51.match_redundant_ge_two`).
     The proof of Lemma 7 (`structure_lemma`) and the lower bound (`prob_structuredFormula_le`,
     `prob_consistent_le`, and Theorem 1) are completely unaffected: Lemma 7 holds as stated with
     all three cases, and the `.matching` case remains genuinely needed at $n = 1$ (and for the
     base of the induction in Lemma 8).

2. **Explicit numerical balancing parameter in Theorem 1**:
   The paper states the upper bound $0.9655$ by balancing $H(p) = \tfrac{1}{2} H(X_p)$ numerically
   at $p \approx 0.391$. In `Main.lean`, we certify the strict inequality `< 0.9655` using the
   explicit rational witness `pOpt := 3909 / 10000`, proving both
   `H(3909/10000) < 0.9655` (`binEntropy2_pOpt_lt`) and
   `(1 / 2) * H(X_{3909/10000}) < 0.9655` (`half_xPatternEntropy2_pOpt_lt`) via certified integer
   power comparisons (`norm_num`), alongside `0.847 < log₂(9 / 5)` (`lowerAlpha_gt`).
