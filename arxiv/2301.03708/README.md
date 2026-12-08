# Descriptional Complexity of Finite Automata -- Selected Highlights (`arXiv:2301.03708`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A `sorry`-free Lean 4 formalization of every compiled definition and theorem in Arto Salomaa,
Kai Salomaa, and Taylor J. Smith, *"Descriptional Complexity of Finite Automata -- Selected
Highlights"* (`arXiv:2301.03708`), verified completely under standard Lean axioms.

## Source & Attribution

- **Title**: *Descriptional Complexity of Finite Automata -- Selected Highlights*
- **Author(s)**: Arto Salomaa, Kai Salomaa, Taylor J. Smith
- **Copyright**: Copyright © 2023 Arto Salomaa, Kai Salomaa, Taylor J. Smith (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.03708 (`arXiv:2301.03708`); DOI: https://doi.org/10.46298/fi.10876
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Formalized Results

All public declarations live in `namespace Papers.arxiv_2301_03708` and are exported by
`Papers/arxiv_2301_03708/`. Every compiled theorem and definition in
`main.tex` (lines 1–483, up to `\end{document}`) is formalized
with 1:1 mathematical fidelity and paired with an unconditional non-vacuity witness:

| Paper Item (`main.tex`) | Lean Declaration (`Papers.arxiv_2301_03708.*`) | Module | Summary |
| :--- | :--- | :--- | :--- |
| **Theorem 1** (`tatta1`, lines 285–301; Hartmanis 1983, Kutrib 2005) | `nonRecursiveTradeoff_of_nonSemiDecidable` (+ witness `nonRecursiveTradeoff_nonvacuous`) | `NonRecursiveTradeoff.lean` | Sufficient criterion for a non-recursive trade-off between effective descriptional systems for recursive languages via a non-semi-decidable property. |
| **Theorem 2** (lines 354–358; Leung 1998) | `leung_nfa_vs_pnfa` (+ witness `leung_nfa_vs_pnfa_nonvacuous`) | `AmbiguityPNFA.lean` | For every `n : ℕ`, there exists an `n`-state NFA over `Fin 3` whose equivalent PNFAs all require at least `2 ^ n - 1` states. |
| **Theorem 3** (lines 374–379; Hromkovič & Schnitger 2011) | `hromkovic_schnitger_pnfa_vs_fnfa` (via `hromkovic_schnitger_pnfa_vs_fnfa_exp`; + witness `hromkovic_schnitger_pnfa_vs_fnfa_nonvacuous`) | `AmbiguityFNFA.lean` | There exist a polynomial `p : Polynomial ℕ` and constant `c > 0` such that for all `n : ℕ`, some PNFA over `Fin 4` with `≤ p.eval n` states has every equivalent FNFA of size `≥ 2 ^ (c * n ^ (1 / 3))` (proved via a stronger `≥ 2 ^ n` separation). |
| **Definition 1** (`datta1`, lines 407–416) | `IsStateComplexityUpperBound`, `IsPreciseWorstCaseStateComplexity`, `CapSharpComp`, `PosIntPoly` | `Defs.lean` | Deterministic state complexity upper bound, precise worst-case state complexity, `(∩, ♯)`-compositions, and positive-integer-coefficient polynomials. |
| **Theorem 4** (lines 469–479; Salomaa, Salomaa, Yu 2013) | `salomaa_undecidable_state_complexity_upper_bound` (using `capSharpComp_preciseWorstCaseStateComplexity`; + witness `salomaa_undecidable_state_complexity_upper_bound_nonvacuous`) | `OperationalStateComplexity.lean` | There exists a primitive recursive sequence `C_i` of `(∩, ♯)`-compositions for which deciding whether a matched positive-integer polynomial `P` is a state complexity upper bound of `C_i` is undecidable (`¬ ComputablePred`). |

## Module Structure

- **`Papers/arxiv_2301_03708/`**: Top-level export module importing all 13 submodules.
- **`Papers/arxiv_2301_03708/Defs.lean`**: Core definitions and API for descriptional systems (`DescriptionalSystem`, `IsComplexityMeasure`, `HasNonRecursiveTradeoff`), NFA computation-path counts (`pathCount`, `ambiguity`, `IsUFA`, `IsFNFA`, `IsPNFA`, `trimNFA`), deterministic state complexity (`stateComplexity` bridged to `Cslib` Myhill–Nerode), Definition 1 (`IsStateComplexityUpperBound`, `IsPreciseWorstCaseStateComplexity`), marked concatenation (`markedConcat`), `(∩, ♯)`-compositions (`CapSharpComp`), positive-integer polynomials (`PosIntPoly` bridged to `MvPolynomial`), and `Primcodable` instances.
- **`Papers/arxiv_2301_03708/NonRecursiveTradeoff.lean`**: Proof of Theorem 1 (`nonRecursiveTradeoff_of_nonSemiDecidable`) and a halting-threshold non-vacuity witness (`nonRecursiveTradeoff_nonvacuous`).
- **`Papers/arxiv_2301_03708/MatrixSemigroup.lean`**: NFA ambiguity characterizations (IDA criterion for FNFAs, self-loop path bound for PNFAs), SCC decomposition and topological ordering, killer-chain lemma, idempotent existence and 0–1 matrix rank/trace/permutation-matrix theory.
- **`Papers/arxiv_2301_03708/AmbiguityPNFA.lean`**: Leung's 3-letter `n`-state witness NFA (`leungNFA`), `2^n - 1` linear-algebraic lower bound via the inclusion-intersection Gram matrix over `ℚ`, proof of Theorem 2 (`leung_nfa_vs_pnfa`), and non-vacuity witness.
- **`Papers/arxiv_2301_03708/AmbiguityFNFAConstruction.lean`**: Block-disjointness language `hsLanguage m k` over `Fin 4` and explicit polynomial-size PNFA `hsPNFA m k` with exact state count, language correctness (`hsPNFA_accepts`), and polynomial ambiguity (`hsPNFA_isPNFA`).
- **`Papers/arxiv_2301_03708/AmbiguityFNFAOrbits.lean`**: Finite-group/idempotent orbit analysis on the SCC transition matrices of any FNFA recognizing `hsLanguage m k`, producing an orbit family of bad blocks (`exists_hs_orbit_family`).
- **`Papers/arxiv_2301_03708/AmbiguityFNFA.lean`**: Reduction from any FNFA for `hsLanguage m k` to Razborov's monochromatic rectangle bound (`CslibFrontier.Computability.Communication.Disjointness`), yielding `hromkovic_schnitger_pnfa_vs_fnfa_exp`, Theorem 3 (`hromkovic_schnitger_pnfa_vs_fnfa`), and non-vacuity witness.
- **`Papers/arxiv_2301_03708/DiophantineCircuit.lean`**: Elementary `ℕ`-equation circuits (`NatEq`), general compilation of `Mathlib.NumberTheory.Dioph` predicates into finite `NatEq` circuits, and constant circuits `powCircuit` (`z = x ^ y`) and `maskCircuit` (bitwise inclusion `MaskRel` via Lucas's theorem mod 2 and base-`(2^b + 1)` binomial extraction).
- **`Papers/arxiv_2301_03708/BaseBMask.lean`**: Injective primitive recursive base-4 bitstring coding (`encBits`), base-`B` digit decomposition and uniqueness, and bitwise block-mask characterizations (`maskRel_two_pow_sub_one_iff`, `maskRel_geomSum_iff`, `maskRel_mul_cMask_iff`).
- **`Papers/arxiv_2301_03708/DiophantinePCPCircuit.lean`**: Primitive recursive `NatEq` circuit `mpcpCircuit` encoding Modified Post Correspondence Problem instances (`MInstance Bool`), soundness (`mpcpCircuit_sound`), and primitive recursiveness (`primrec_mpcpCircuit`).
- **`Papers/arxiv_2301_03708/SquarefreeCompiler.lean`**: Exact state-complexity formula `capSharpMaxSC` and primitive recursive squarefree compiler `compileNatEqs : List NatEq → CapSharpComp × PosIntPoly` translating `ℕ`-satisfiability into failure of pointwise polynomial domination on `ℕ_+^M`.
- **`Papers/arxiv_2301_03708/DiophantinePCP.lean`**: Completeness (`mpcpCircuit_complete`), equivalence (`mpcpCircuit_solvable_iff`), and end-to-end primitive recursive reduction (`codeToCapSharp`, `codeToPosIntPoly`, `codeToCapSharp_le_iff_not_dom`) from `Nat.Partrec.Code` non-halting via `Cslib.PostCorrespondence.mReduction`.
- **`Papers/arxiv_2301_03708/OperationalStateComplexity.lean`**: Exact product-chain DFA upper bound (`capSharpComp_isStateComplexityUpperBound`), modulo-counter Myhill–Nerode lower bound (`capSharpComp_preciseWorstCaseStateComplexity`), pointwise domination characterization (`isStateComplexityUpperBound_capSharpComp_iff`), proof of Theorem 4 (`salomaa_undecidable_state_complexity_upper_bound`), and non-vacuity witness.

## Upstream Libraries Reused

- **`Mathlib`**: `DFA`, `NFA`, `Language`, `ComputablePred`, `REPred`, `ComputablePred.halting_problem`, `Nat.Partrec.Code`, `Primrec`, `Dioph` (`Dioph.pow_dioph`, `Dioph.div_dioph`, `Dioph.mod_dioph`), `Choose.choose_modEq_prod_range_choose_nat` (Lucas's theorem), `Matrix`, `MvPolynomial`, `Polynomial`, `Real.rpow`.
- **`Cslib`**: `Cslib.Computability.Languages.MyhillNerode` (`Language.dfa_num_state_ge`, `Language.NerodeCongruence`).
- **`CslibFrontier`**:
  - `CslibFrontier.Foundations.Computability.ComputablePred` (`ComputablePred.comp`, `ComputablePred.exists_lt`, `ComputablePred.exists_mem_list`, `ComputablePred.rePred_exists`);
  - `CslibFrontier.Computability.Communication.Disjointness` (Razborov's disjointness rectangle bound on `disjDistribution`);
  - `CslibFrontier.Computability.PostCorrespondence.{Basic,Undecidable}` (`MInstance`, `Domino`, `mReduction`, `primrec_mReduction`, `eval_dom_iff_mReduction_solvable`).
