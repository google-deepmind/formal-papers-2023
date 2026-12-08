# Formalization of *On SAT Solvers and Ramsey-type Numbers* (`arXiv:2312.01159`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

1. **Section 5 (`ramseysat.tex`, line 245, `arXiv:2312.01159`, 2023-12-02) — Typographical reference `$R_2(VS) = 4$`**:
   - **Note**: In Section 5, line 245, the text states: *"It is easy to see that $R_2(VC) = 9$ in a proof parallel to that presented for $R_2(VS) = 4$."* Earlier in the same paper, Theorem 4.2 (`ramseysat.tex`, line 204) and Table 3 (`ramseysat.tex`, lines 238–240) state and prove $R_2(VS) = 5$. Here $4$ is the maximum length of a $2$-colored interval avoiding monochromatic square differences (`R, B, R, B` in Table 1), whereas the van der Square threshold $R_2(VS)$ is the least $n$ forcing a monochromatic square difference, which is $5$.
   - **Formalized Counterexample & Amended Statement** (`Papers/arxiv-2312.01159/PolyVanDerWaerden.lean`):
     - `Papers.arxiv_2312_01159.vanDerSquare_two_ne_four : vanDerSquare 2 ≠ 4` (with `not_hasMonoPowDiff_twoFourAltColoring` exhibiting the square-difference-free $2$-coloring on `[4]`).
     - `Papers.arxiv_2312_01159.vanDerSquare_two_eq_five : vanDerSquare 2 = 5` (Theorem 4.2).

## Source & Attribution

- **Title**: *On SAT Solvers and Ramsey-type Numbers*
- **Author(s)**: Burcu Canakci, Hannah Christenson, Robert Fleischman, William Gasarch, Nicole McNabb, Daniel Smolyak
- **Copyright**: Copyright © 2023 Burcu Canakci, Hannah Christenson, Robert Fleischman, William Gasarch, Nicole McNabb, Daniel Smolyak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01159 (`arXiv:2312.01159v1`, `ramseysat.tex`, 2023-12-02); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Scope

This formalization covers all definitions, theoretical theorems, corollaries, CNF encodings, and computational bounds in `ramseysat.tex` (`arXiv:2312.01159`, 2023-12-02), proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

The paper's procedural DPLL and WalkSAT search heuristics (Sections 3 and 5) are formalized via their exact propositional CNF encodings (`lNumberCnf` and `powDiffCnf`), complete equisatisfiability theorems (`lNumberCnf_satisfiable_iff` and `powDiffCnf_satisfiable_iff`), and kernel-checked constructive witnesses and binary-branching UNSAT refutation certificates (`checkRefuteFast_unsat`).

All declarations reside in `namespace Papers.arxiv_2312_01159` under `Papers/arxiv_2312_01159/`.

---

## Section-to-Module Mapping

| Paper Location | Statement / Object | Lean Module & Declarations |
| --- | --- | --- |
| Section 1 | Party problem ($R(3,3) = 6$) | `Introduction.lean`: `party_problem_six`, `party_problem_not_five`, `party_problem_iccOne_six`, `party_problem_iccOne_not_five` |
| Section 1, Theorem 1.1 | Ramsey's Theorem ($R(a,b)$) | `Introduction.lean`: `ramsey_theorem`, `ramsey_theorem_iccOne` |
| Section 1, Theorem 1.2 | Van der Waerden's Theorem ($W(c,k)$) | `Introduction.lean`: `vanDerWaerden_theorem`, `strictVdWNumber_eq_vanDerWaerden` |
| Section 2, Theorem 2.1 | $L$-Number Theorem ($R_c(L)$ existence) | `LNumber.lean`: `HasMonoL`, `HasMonoLIccOne`, `IsLRamsey`, `lNumber`, `exists_isLRamsey`, `lt_lNumber`, `isLRamsey_lNumber` |
| Section 2, Theorem 2.2 | $R_2(L) = 5$ | `LNumber.lean` (`lTwoGrid4`, `not_isLRamsey_four_two`), `LNumberTwo.lean` (`isLRamsey_five_two`, `lNumber_two_eq_five`) |
| Section 2, Theorem 2.3 | $R_3(L) \le 2593$ (and sharpened $2557$) | `LNumberUpper.lean`: `isLRamsey_2593_three`, `lNumber_three_le_2593`, `isLRamsey_2557_three`, `lNumber_three_le_2557` |
| Section 3 | $3$-CNF encoding of $R_c(L)$ | `LNumberSat.lean`: `lNumberCnf`, `lNumberCnf_three_card_le`, `lNumberCnf_three_mem_kCNFClass`, `lNumberCnf_satisfiable_iff`, `lNumber_le_iff_not_lNumberCnf_satisfiable` |
| Section 3, Figure 1 | Verified $20 \times 20$ $L$-free $3$-coloring witnessing $R_3(L) \ge 21$ (plus $14 \times 14$ and $19 \times 19$ restrictions) | `LNumberSat.lean`: `lThreeGrid20`, `not_hasMonoL_lThreeGrid20`, `twentyOne_le_lNumber_three`, `twenty_le_lNumber_three`, `fifteen_le_lNumber_three` |
| Section 3, Theorem 3.1 | $21 \le R_3(L) \le 2593$ | `LNumberSat.lean`: `lNumber_three_bounds`, `lNumber_three_bounds_sharp` |
| Section 4, Theorem 4.1 | General Polynomial van der Waerden Theorem | `PolyVanDerWaerden.lean`: `poly_vanDerWaerden_theorem` |
| Section 4, Corollaries 4.1 & 4.2 | Van der Square ($R_c(VS)$) and van der Cube ($R_c(VC)$) numbers | `PolyVanDerWaerden.lean`: `vanDerPow`, `vanDerSquare`, `vanDerCube`, `vanDerSquare_theorem`, `vanDerCube_theorem` |
| Section 4, Theorem 4.2 & Table 1 | $R_2(VS) = 5$ | `PolyVanDerWaerden.lean`: `twoFourAltColoring`, `isPowDiffRamsey_two_five_two`, `vanDerSquare_two_eq_five` |
| Section 4, Theorem 4.3 & Table 2 | $R_3(VS) \le 68$ | `PolyVanDerWaerden.lean`: `vanDerSquare_three_forced_seventeen`, `isPowDiffRamsey_two_68_three`, `vanDerSquare_three_le_68` |
| Section 5 | CNF encoding of $R_c(VS)$ and $R_c(VC)$ | `PolyVanDerWaerdenSat.lean`: `powDiffCnf`, `powDiffCnf_two_card_le`, `powDiffCnf_two_mem_kCNFClass`, `powDiffCnf_satisfiable_iff`, `vanDerPow_le_iff_not_powDiffCnf_satisfiable` |
| Section 5, Table 3 & Abstract | $R_1(VS) = 2$, $R_3(VS) = 29$, $R_4(VS) = 58$, $R_5(VS) > 180$, $R_6(VS) > 333$ | `PolyVanDerWaerdenSat.lean` (`vanDerSquare_one_eq_two`, `vsThreeSeq28`, `vsFourSeq57`, `vanDerSquare_five_gt_180`, `vanDerSquare_six_gt_333`), `PowDiffRefutation.lean` (`vanDerSquare_three_eq_29`), `VanDerSquare58CertA.lean`/`B.lean`/`C.lean` (`vs58Sub0_unsat`–`vs58Sub7_unsat`), `VanDerSquareRefutation.lean` (`vanDerSquare_four_eq_58`) |
| Section 5 & Abstract | $R_2(VC) = 9$ and $R_3(VC) > 521$ | `PolyVanDerWaerdenSat.lean` (`vcTwoSeq8`, `vanDerCube_three_gt_521`), `PowDiffRefutation.lean` (`vanDerCube_two_eq_nine`) |

---
