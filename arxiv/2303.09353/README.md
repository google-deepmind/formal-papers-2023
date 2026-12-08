# A Quantum SMT Solver for Bit-Vector Theory (`arXiv:2303.09353`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the quantum bit-vector ($\mathcal{BV}$) SMT oracle architecture and all
five theorems of Shang-Wei Lin, Si-Han Chen, Tzu-Fan Wang, and Yean-Ru Chen, *"A Quantum SMT
Solver for Bit-Vector Theory"* (`arXiv:2303.09353`), verified unconditionally under standard Lean
axioms.

## Source & Attribution

- **Title**: *A Quantum SMT Solver for Bit-Vector Theory*
- **Author(s)**: Shang-Wei Lin, Si-Han Chen, Tzu-Fan Wang, Yean-Ru Chen
- **Copyright**: Copyright © 2023 Shang-Wei Lin, Si-Han Chen, Tzu-Fan Wang, Yean-Ru Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09353 (`arXiv:2303.09353v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Carriers Reused

- **Quantum circuits & gates** (`CslibFrontier.Computability.Circuit.Quantum.{Basic,PhaseGates}`):
  `Cslib.Quantum.Qubits`, `Cslib.Quantum.Gate`, `Cslib.Quantum.PlacedGate`,
  `Cslib.Quantum.Circuit`, `Cslib.Quantum.ket`, `Cslib.Quantum.Gate.{not,cnot,toffoli,ofInvolutive,pauliZ,controlled}`.
- **Propositional CNF** (`CslibFrontier.Logics.Propositional.CNF`):
  `Cslib.Logic.PL.Literal`, `Cslib.Logic.PL.Clause`, `Cslib.Logic.PL.CNF`.
- **Bit-vector word bridge** (`CslibFrontier.Foundations.Data.BitString.BitVec`):
  `Cslib.BitString.equivBitVec`.
- **Grover amplitude amplification** (`CslibFrontier.Computability.QueryComplexity.Quantum.Grover`):
  `Cslib.Quantum.grover`, `Cslib.Quantum.uniform`, `Cslib.Quantum.run`,
  `Cslib.Quantum.searchAngle`, `Cslib.Quantum.regProb`, `Cslib.Quantum.run_grover_of_weight`.

## Theorem & Component Mapping

All declarations live in `namespace Papers.arxiv_2303_09353`.

| Paper Reference (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Section 3.1, Theorem 1 (`thm:SAT-Clause`, L322–324) | `theorem_sat_clause_correctness`, `clauseCircuit`, `literalQGate` | `SatCircuit.lean` |
| Section 3.1, Theorem 2 (`thm:SAT-Formula`, L366–369) | `theorem_sat_formula_correctness`, `formulaCircuit`, `Formula3.eval_eq_cnf_eval` | `SatCircuit.lean` |
| Section 3.2, Arithmetic circuits (`fig:BV-Syntax`, L275–283, 394–418) | `bvCopyCircuit`, `bvConstCircuit`, `bvAndCircuit`, `bvOrCircuit`, `bvXorCircuit`, `bvAddCircuit`, `bvMulCircuit`, `bvShlCircuit`, `bvShrCircuit`, `bvExprCircuit`, `eval_bvExprCircuit_ket` | `BVBasic.lean`, `BVArithmetic.lean` |
| Section 3.2, Theorem 3 (`thm:Atom-correctness`, L433–435) & Comparator (`fig:arithmetic-comparator` (b)) | `theorem_atom_correctness`, `ComparatorSpec`, `atomCircuit`, `bvComparatorCircuit`, `eval_bvComparatorCircuit_ket`, `bvAtomCircuit`, `theorem_bv_atom_circuit_correctness` | `TheoryCircuit.lean` |
| Section 3.3, Theorem 4 (`thm:Consistency_Extractor_Correctness`, L536–539) | `theorem_consistency_extractor_correctness`, `consistencyExtractorCircuit`, `allConsistencyExtractors`, `eval_allConsistencyExtractors_ket` | `Oracle.lean` |
| Section 3.4, Theorem 5 (`thm:Solution_Inverter_Correctness`, L612–616) | `theorem_solution_inverter_correctness`, `theorem_solution_inverter_superposition`, `solutionInverterMark`, `solutionInverterPhase`, `solutionInverterCircuit`, `eval_solutionInverterMark_eq_mcnotCascade` | `Oracle.lean` |
| Section 3.5, Reverse circuit & full Oracle $\Psi$ (L167–176, L690–694) | `eval_reverse_cancel`, `BVSMTInstance.oracleCircuit`, `theorem_smt_oracle_correctness`, `theorem_smt_oracle_superposition`, `BVSMTInstance.oracleCircuitDoubled`, `theorem_smt_oracle_doubled_correctness` | `Gates.lean`, `Oracle.lean` |
| Section 2 & Section 4, Grover amplification & `q_addition` halving (L259–265, L762, L811) | `theorem_smt_grover_amplification`, `theorem_smt_grover_optimal_iterations`, `theorem_smt_grover_doubled_half_bound` | `Oracle.lean` |
| Section 1 Example $F$ (L108–177) & Section 4 Example $\mathcal{F}$ / Table 2 (L732–841) | `introInstance`, `introInstance_solutionCount`, `introInstance_oracle_a2_b2`, `introInstance_inconsistent_011`, `evalInstance`, `evalInstance_solutions_iff`, `evalInstance_solutionCount`, `evalInstance_oracle_table2_witness`, `fullOpsInstance_oracle_sat` | `Examples.lean` |

## Module Structure

- `Papers/arxiv_2303_09353/`: Top-level umbrella re-exporting all seven submodules.
- `Papers/arxiv_2303_09353/Gates.lean`: Multi-controlled `NOT`, `X`/`CNOT`/`CCNOT`/`Z`/`CZ` gates, self-inverse reverse-circuit cancellation, compute–phase–uncompute kickback, and `CCNOT`-cascade decomposition (`mcnotCascade`).
- `Papers/arxiv_2303_09353/SatCircuit.lean`: Exact 3-SAT CNF grammar (`l ≃ v | ¬v | 0`), `Cslib.Logic.PL.CNF` bridge, and Theorems 1 and 2.
- `Papers/arxiv_2303_09353/BVBasic.lean`: Wire-slicing combinators, fixed-width unsigned `BitVec w` AST (`BVExpr`, `BVAtom`), and copy/constant/bitwise/ripple-carry modulo-adder circuits.
- `Papers/arxiv_2303_09353/BVArithmetic.lean`: Shift-and-add modulo-multiplier, bidirectional quantum barrel shifters (`<<<`, `>>>`), and recursive `bvExprCircuit` evaluation.
- `Papers/arxiv_2303_09353/TheoryCircuit.lean`: Theorem 3 (`atomCircuit`), concrete `w`-bit MSB-to-LSB `bvComparatorCircuit`, and end-to-end `bvAtomCircuit`.
- `Papers/arxiv_2303_09353/Oracle.lean`: Theorems 4 and 5, full end-to-end SMT oracle $\Psi$ with reverse uncomputation, doubled-space `CZ` oracle with `q_addition`, and Grover amplification bounds.
- `Papers/arxiv_2303_09353/Examples.lean`: Verified Section 1 (`16`/`128` solutions) and Section 4 Table 2 (exact `6` solutions) instances plus full-operator non-vacuity witness.

## Scope Notes

- **Fixed-width bit-vector semantics**: Bit-vector variables are modeled as unsigned `w`-bit words `BitVec w` with modulo addition (`+`), modulo multiplication (`*`), bitwise `AND`/`OR`/`XOR`, logical left/right shifts (`<<<`, `>>>`), and unsigned order comparisons (`<, >, =, ≥, ≤, ≠`), matching both worked examples in Section 1 (`16`/`128` solutions) and Section 4 Table 2 (exact 6 solutions for `a + b < a ⊕ b`, `a + b > a ⊕ b`, `a + b = 1`).
- **Distinct clause wires**: As depicted in Fig. 2 (`fig:SAT_clause_circuit`), `Clause3.DistinctVars` records the standing convention that non-constant literals within a single 3-SAT clause act on distinct Boolean variable wires; constant-`0` literals (`Literal3.zero`) use dedicated clean ancilla wires.
- **Concrete arithmetic and comparator realization**: While Section 3.2 cites modular reversible adders, multipliers, barrel shifters, and comparators, this formalization proves both the paper's abstract comparator-output theorem (`theorem_atom_correctness`) and complete, concrete `X`/`CNOT`/`CCNOT` circuit realizations (`bvAddCircuit`, `bvMulCircuit`, `bvShlCircuit`, `bvShrCircuit`, `bvComparatorCircuit`, `bvAtomCircuit`) wired end-to-end into `BVSMTInstance.oracleCircuit`.
