# Shared SAT Solvers and SAT Memory in Distributed Business Applications (`arXiv:2302.00635`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Sergejs Kozlovičs, *Shared SAT Solvers and SAT Memory in Distributed Business Applications* (`arXiv:2302.00635`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical propositional logic, CNF, DIMACS, Tseitin, model-counting, and Boolean circuit carriers from `Mathlib`, `Cslib`, and `CslibFrontier`.

## Source & Attribution

- **Title**: *Shared SAT Solvers and SAT Memory in Distributed Business Applications*
- **Author(s)**: Sergejs Kozlovičs
- **Copyright**: Copyright © 2023 Sergejs Kozlovičs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00635 (`arXiv:2302.00635v1`); DOI: https://doi.org/10.1007/978-3-031-09850-5_14
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

The paper introduces a distributed software architecture in which shared SAT solvers and shared CNF SAT memory (`SatCnf`) act as virtual web I/O devices brokered by the webAppOS web kernel, and demonstrates the architecture by compiling the integer factorization problem into SAT via recursive Karatsuba multiplication in two's-complement arithmetic.

This formalization covers all formal mathematical definitions, algorithmic constructions, and claims in the compiled LaTeX source (`main.tex`, Sections 2–5):

1. **WebAppOS duck typing, per-solver concurrency, diversification, and parallel join (Sections 2–3)**:
   - Formalizes the duck-typing `implements` relation under multiple inheritance (`main.tex:117-118`, Footnote 6).
   - Formalizes single-instance SAT solver lifecycle transitions (`solve`, `pause`, `resume`, `cancel`) with `BUSY` rejection, `webPid` caller ownership checks, and `cancel`-to-`UNKNOWN` guarantees (`main.tex:133-155`).
   - Formalizes HordeSAT-style `(rank, size, phases)` diversification and the `parallelize`/`join` barrier counter together with soundness of portfolio and search-space-partition outcome joining (`main.tex:156-170`).
2. **Shared CNF SAT memory `SatCnf` and forking semantics (Section 4)**:
   - Built directly on `Cslib.Logic.PL.Literal`, `Clause`, `CNF`, and DIMACS conversion (`Literal.ofDIMACS` / `Literal.toDIMACS`), using 0-based variable indices `0, ..., n - 1` corresponding bijectively via `Literal.toDIMACS` to 1-based DIMACS literals `±1, ..., ±n`.
   - Proves semantic invariance of literal sorting and duplicate-clause avoidance (`addClause`), batch variable allocation under locking (`addVariables`), learned-clause exchange soundness (`eval_addClause_of_entails`), detached vs. attached fork isolation/sharing (`fork(detach)`), and search-space splitting via single-literal forks (`branchOnVar`).
3. **Karatsuba multiplication, Tseitin 3-CNF encoding, and integer factorization to SAT (Section 5)**:
   - Proves a concrete counterexample (`karatsuba_eq_literal_false`) to the exponent typo in literal Equation (1) (`main.tex:245`), characterizes its exact domain of validity (`karatsuba_eq_literal_iff`), and proves the repaired Karatsuba identity (`karatsuba_identity`) and its `BitVec` unsigned and signed two's-complement forms.
   - Formalizes auxiliary Boolean connectives (`Xor`, `Majority`, `Equivalence`) from `And`, `Or`, and `Not`, De Morgan laws, truth-table 3-CNF equivalence clauses, multi-ary conjunction binarization, and bridges to upstream `Cslib.Logic.PL.Proposition.tseitinCNF` and `Cslib.Circuits.Boolean.complexity_mulBits_le_rpow`.
   - Implements the paper's exact literal-word transformation functions (`emitNegation`, `emitSumWith`, `emitSubWith`, `emitUnsignedKaratsuba`, `emitProductWith`) and the full integer-factorization SAT generator `factorizationSat k N` (for `l = 2^k` bits per factor, allocating `2l = 2^(k+1)` initial variables `0, ..., l - 1` and `l, ..., 2l - 1`).
   - Proves complete reduction equivalence (`factorizationSat_satisfiable_iff`), `O(3^k)` (`O(l ^ log₂ 3)`) variable and clause bounds (`factorizationSat_numVars_le`, `factorizationSat_clauses_le`), unique satisfying assignment and exact `modelCount = 1` for products of two primes (`factorizationSat_unique_of_primes`, `factorizationSat_modelCount_eq_one_of_primes`), and an unconditional concrete witness for `k = 2` (`l = 4`), `N = 15 = 5 * 3` (`factorizationSat_witness_15`).

## Module Structure

All declarations live inside `namespace Papers.arxiv_2302_00635` under `Papers/arxiv_2302_00635/`.

| Module | Source section (`main.tex`) | Key declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2302_00635/Architecture.lean` | Sections 2–3 (`L85–170`) | `Implements`, `SolveOutcome.SoundFor`, `solveStart_busy_of_ne_idle`, `pauseSolver_unauthorized`, `cancelSolver_solving_self`, `Diversification`, `JoinBarrier.counter_eq_iff_all_some`, `portfolioJoin_sound`, `partitionJoin_sound`, `architecture_nonvacuity` |
| `Papers/arxiv_2302_00635/SatMemory.lean` | Section 4 (`L172–224`) | `DimacsLitValid`, `toDIMACS_ofDIMACS_eq`, `SatCnf`, `eval_sortClause`, `SatCnf.eval_addClause_of_entails`, `SatFork.detached_immune_to_origin_update`, `SatFork.attached_eval_iff`, `SatCnf.satisfiable_branchOnVar_iff`, `satMemory_nonvacuity` |
| `Papers/arxiv_2302_00635/Karatsuba.lean` | Section 5.1 & 5.3 (`L235–247, 266–293`) | `karatsuba_eq_literal_false`, `karatsuba_eq_literal_iff`, `karatsuba_identity`, `bitvec_karatsuba_unsigned`, `bitvec_signed_mul_from_unsigned`, `toInt_signed_mul`, `bitvec_sub_msb_eq_false_iff`, `bitvec_exists_pos_bit_iff`, `prime_factorization_unique_pair`, `karatsuba_circuit_complexity_bound` |
| `Papers/arxiv_2302_00635/TseitinBuilder.lean` | Section 5.3 (`L251–285, 318`) | `propXor`, `propMaj`, `propEquiv`, `eval_fullAdder_arith`, `prop_tseitin_equisatisfiable`, `prop_tseitin_unique_extension`, `prop_tseitin_three_cnf`, `equivAndClauses`, `ValidStep`, `emitHalfAdder_spec`, `emitFullAdder_spec`, `binarizeConj_spec`, `LitWord` |
| `Papers/arxiv_2302_00635/WordArithmetic.lean` | Section 5.3 (`L262–275`) | `pow2`, `emitNegation_spec`, `emitSumWith_spec`, `emitSubWith_spec`, `emitUnsignedKaratsuba_spec`, `emitProductWith_spec` |
| `Papers/arxiv_2302_00635/Factorization.lean` | Section 5 (`L225–298`) | `factorizationSat`, `factorizationSat_wellFormed`, `factorizationSat_numVars_le`, `factorizationSat_clauses_le`, `factorizationSat_sound`, `factorizationSat_complete`, `factorizationSat_satisfiable_iff`, `factorizationSat_unique_of_primes`, `factorizationSat_modelCount_eq_one_of_primes`, `factorizationSat_witness_15` |

## Upstream Libraries Reused

- `Cslib.Logics.Propositional.Defs` (`Cslib.Logic.PL.Proposition`)
- `CslibFrontier.Logics.Propositional.Semantics` (`Proposition.eval`)
- `CslibFrontier.Logics.Propositional.CNF` (`Literal`, `Clause`, `CNF`, `eval`, `Satisfiable`, `vars`)
- `CslibFrontier.Logics.Propositional.CNF.LRAT` (`Literal.ofDIMACS`, `Literal.toDIMACS`, `Literal.natAbs_toDIMACS`)
- `CslibFrontier.Logics.Propositional.CNF.ModelCount` (`CNF.modelCount`, `CNF.modelCount_eq_one_iff`)
- `CslibFrontier.Logics.Propositional.TseitinCNF` (`Proposition.tseitinCNF`, `satisfiable_tseitinCNF_iff`, `eq_of_eval_tseitinCNF`, `length_le_three_of_mem_tseitinCNF`)
- `CslibFrontier.Computability.Circuit.Boolean.CarrySave` (`maj3`, `toNat_xor_add_two_mul_toNat_maj3`)
- `CslibFrontier.Computability.Circuit.Boolean.Karatsuba` (`mulBits`, `complexity_mulBits_le_rpow`)
- `CslibFrontier.Foundations.Data.BitString.BitVec` (`Cslib.BitString.equivBitVec`)
- `Mathlib.Data.Nat.Prime.Basic`, `Mathlib.Data.Finset.Card`, `Mathlib.Data.Fintype.Fin`

## Formalization Notes

- **Equation (1) (, `main.tex:245`, `arXiv:2302.00635`)**: The displayed Karatsuba multiplication identity prints the coefficient of the middle term as $2^2$:
  $$uv = (2^{2n} + 2^n) U_1 V_1 + 2^2 (U_1 - U_0)(V_0 - V_1) + (2^n + 1) U_0 V_0.$$
  As literally stated, this identity does not hold for $n \neq 2$ when $(U_1 - U_0)(V_0 - V_1) \neq 0$. In `Papers/arxiv_2302_00635/Karatsuba.lean`, we prove the counterexample `Papers.arxiv_2302_00635.karatsuba_eq_literal_false` with valid $1$-bit halves $n = 1$, $U_1 = 1$, $U_0 = 0$, $V_1 = 0$, $V_0 = 1$ (representing $u = 2$ and $v = 1$, where $uv = 2$ while the literal right-hand side evaluates to $4$), characterize the exact condition under which the literal equation holds in `Papers.arxiv_2302_00635.karatsuba_eq_literal_iff` ($n = 2 \lor U_1 = U_0 \lor V_0 = V_1$), and prove the intended Karatsuba identity with $2^n$ in `Papers.arxiv_2302_00635.karatsuba_identity`, which is then used throughout `bitvec_karatsuba_unsigned`, `emitUnsignedKaratsuba_spec`, `emitProductWith_spec`, and `factorizationSat`.
