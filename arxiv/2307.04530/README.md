# Formalization of *"On information content in certain objects"* (`arXiv:2307.04530v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nikolay Vereshchagin's paper *"On information content in certain objects"* (`arXiv:2307.04530v1`, `main-eng.tex`), built on top of `Mathlib` and the reusable total Kolmogorov complexity foundations in [`PaperLib/Computability/KolmogorovComplexity/TotalComplexity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Computability/KolmogorovComplexity/TotalComplexity.lean).

All theorems, lemmas, definitions, and constructions in the paper are formalized constructively and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero megatheorem axioms.

## Source & Attribution

- **Title**: *On information content in certain objects*
- **Author(s)**: Nikolay Vereshchagin
- **Copyright**: Copyright © 2023 Nikolay Vereshchagin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04530 (`arXiv:2307.04530v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **TeX label vs. compiled theorem numbering (`main-eng.tex:567-572, 681-684, 789`, `arXiv:2307.04530v1`)**: In `main-eng.tex`,  (`main-eng.tex:567-572`, $\CT(H^U_n \mid N^U_{n+c}) \ge (n - 7)/3$) precedes  (`main-eng.tex:681-684`, $\CT(N^U_n \mid H^U_{n+c}) \ge (n - 7)/3$), so LaTeX compiles  as **Theorem 4**,  as **Theorem 5**, and Polushkin's Theorem (, `main-eng.tex:789`) as **Theorem 6**. In [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean), the Lean identifiers `theorem_5` / `theorem_5_on` and `theorem_4` / `theorem_4_all_nat` / `theorem_4_on` preserve the source `.tex` label numbering ( and ) while documenting both the compiled theorem number and TeX label.
- **Section 4 Open Problem 4 (`main-eng.tex:715`, `arXiv:2307.04530v1`)**: Open Problem 4 (*"Provide a complete analysis for the games of Lemmas 1 and 2"*) is an informal open-ended research prompt asking for an explicit structural/closed-form characterization of the winning parameter sets $(m_v, m_h, k_v, k_h, r, p)$ and $(m_v, m_h, k_d, k_h, r, p)$ analogous to Polushkin's Theorem (, compiled Theorem 6) for the 3-parameter $(r, a, b)$-game, rather than a formal mathematical proposition. Because the token cannot leave the finite reachable box $[0, m_h + k_h] \times [0, m_v + k_v]$ (respectively $[0, m_h + k_h + k_d] \times [0, m_v + k_d]$), mere computability/decidability of the finite-horizon game winner (`BobWinsRedGame` / `BobWinsDiagRedGame`) is provably true by brute-force search and does not capture the open problem; accordingly, Open Problem 4 is intentionally left informal rather than given a decidability proxy (note also that `BobWinsRedGame` in `StaircaseGames.lean` encodes Lemma 1's sufficient condition using $\le p$ rather than $< p$ red announcements and finite-state strategies, which strictly strengthens Lemma 1 as a sufficient condition). Open Problems 1–3 (`main-eng.tex:699-713`) are formalized as explicit `Prop` definitions `OpenProblem1`–`OpenProblem3`.
- **Remark 1 (`main-eng.tex:994-995`, `arXiv:2307.04530v1`)**: In the informal prose of Remark 1 describing Alice's winning strategies, the case labels `$a \le b$` and `$a \ge b$` are transposed between the two sentences (whereas the preceding proof and Figure 1(a) use the kite with tail length $a$ and subtriangle $T_{a+b}(a, a)$ when $a \le b$, degenerating to the diagonal for $a > b$). All formal theorems and strategies in `Papers.arxiv_2307_04530.polushkin_theorem` and `Papers.arxiv_2307_04530.polushkin_explicit_strategies` follow the proof and Figure 1(a) (`b < a` vs `a ≤ b`).
- Every other compiled definition, lemma, theorem, remark, and formal open problem in `main-eng.tex` holds as stated and is formalized in full generality (Section 4 Open Problems 1–3 are formalized as explicit `Prop` definitions rather than axioms).

## Paper-to-Lean Correspondence

| Source Item | Source Location | Lean Declaration(s) | Module |
| :--- | :--- | :--- | :--- |
| 10 objects $B^U_n, BB^c_n, T^c_n, LC^U_n, L^U_n, \tilde{L}^U_n, G^U_n, H^U_n, N^U_n, \tilde{N}^U_n$ | Section 1 (`main-eng.tex:95-123`) | `maxSimpleNat`, `busyBeaverTime`, `longestRunningProg`, `simpleWordsWithComplexity`, `simpleWordList`, `haltingProgList`, `complexityGraphOnLength`, `lexFirstIncompressible`, `simpleWordCount`, `haltingProgCount`, `InfoObject`, `infoObjectEnc`, `infoObjectMachineEnc` | [`Objects.lean`](Papers/arxiv_2307_04530/Objects.lean) |
| Theorem 1 | Section 1 (`main-eng.tex:136-139`) | `plainComplexityCond_infoObject_le`, `plainComplexityCondOn_infoObject_le`, `plainComplexityCond_infoObject_machine_le` | [`ObjectReductions.lean`](Papers/arxiv_2307_04530/ObjectReductions.lean) |
| Figure 1 & Q1/Q2 positive $CT$ bounds | Section 1 (`main-eng.tex:179-206`) | `totalComplexityCond_large_cross_le`, `totalComplexityCond_large_cross_machine_le`, `totalComplexityCond_infoObject_large_le`, `totalComplexityCond_encG_encBB_le`, `totalComplexityCond_encBB_encB_le`, `totalComplexityCond_encBB_encLC_le`, `totalComplexityCond_encN_encL_le`, `totalComplexityCond_encNtilde_encLtilde_le`, `totalComplexityCond_encH_encL_le`, `totalComplexityCond_encH_encG_le` | [`ObjectReductions.lean`](Papers/arxiv_2307_04530/ObjectReductions.lean) |
| Total conditional Kolmogorov complexity $\CT_F(x \mid y)$ & optimal machines | Section 2 (`main-eng.tex:231-289`) | `Computability.totalComplexityCondOn`, `Computability.totalComplexityCond`, `Computability.IsOptimalPlainMachine`, `Computability.IsTotalOptimalMachine` | [`TotalComplexity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Computability/KolmogorovComplexity/TotalComplexity.lean) |
| Theorem 2 | Section 3 (`main-eng.tex:335-339`) | `theorem_2`, `theorem_2_on` | [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean) |
| Sparse pair family $S$ | Section 3 (`main-eng.tex:343-357`) | `sparseFirst`, `sparseOffset`, `sparsePair`, `sparsePair_sep`, `sparseFirst_infinite_of_offset` | [`SparsePairFamily.lean`](Papers/arxiv_2307_04530/SparsePairFamily.lean) |
| Lemma 1 | Section 3 (`main-eng.tex:451-458`) | `RedGameParams`, `BobWinsRedGame`, `redBobStrategy`, `redBobStrategy_computable`, `bobWinsRedGame_of_le` | [`StaircaseGames.lean`](Papers/arxiv_2307_04530/StaircaseGames.lean) |
| Theorem 3 | Section 3 (`main-eng.tex:538-544`) | `theorem_3`, `theorem_3_all_nat`, `theorem_3_on` | [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean) |
| Theorem 4 | Section 3 (`main-eng.tex:567-572`) | `theorem_5`, `theorem_5_on` (Lean identifiers follow ) | [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean) |
| Lemma 2 | Section 3 (`main-eng.tex:594-607`) | `DiagRedGameParams`, `BobWinsDiagRedGame`, `diagBobStrategy`, `diagBobStrategy_computable`, `bobWinsDiagRedGame_of_le` | [`StaircaseGames.lean`](Papers/arxiv_2307_04530/StaircaseGames.lean) |
| Theorem 5 | Section 3 (`main-eng.tex:681-684`) | `theorem_4`, `theorem_4_all_nat`, `theorem_4_on` (Lean identifiers follow ) | [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean) |
| Open Problems 1–3 | Section 4 (`main-eng.tex:697-713`) | `OpenProblem1`, `OpenProblem2`, `OpenProblem3` (Open Problem 4 at `main-eng.tex:715` is an informal prompt; see `## Formalization Notes`) | [`MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean) |
| Polushkin's Theorem (Theorem 6, , ), Inductive Step Lemma, Remark 1 | Appendix A (`main-eng.tex:789-1004`) | `polushkin_theorem`, `bobWinsGame_iff`, `aliceWinsGame_iff`, `aliceWinsGame_succ`, `bobWinsGame_succ`, `polushkin_explicit_strategies` | [`PolushkinGame.lean`](Papers/arxiv_2307_04530/PolushkinGame.lean) |

## Module Structure

- [`Papers/arxiv_2307_04530/`](Papers/arxiv_2307_04530/): Umbrella re-exporting all paper modules.
- [`Papers/arxiv_2307_04530/Objects.lean`](Papers/arxiv_2307_04530/Objects.lean): Canonical binary-string pairing `encodeObj`, decoders, primitive-recursive list combinators, and the 10 algorithmic-information objects.
- [`Papers/arxiv_2307_04530/ObjectReductions.lean`](Papers/arxiv_2307_04530/ObjectReductions.lean): Figure 1 reductions, bounded-step approximations, Theorem 1, and positive Q1/Q2 complexity bounds.
- [`Papers/arxiv_2307_04530/StaircaseGameEngine.lean`](Papers/arxiv_2307_04530/StaircaseGameEngine.lean): Parameterized board geometry, staircase red-cell counting, budget rounding inequalities, and primitive-recursive avoidance strategy.
- [`Papers/arxiv_2307_04530/StaircaseGames.lean`](Papers/arxiv_2307_04530/StaircaseGames.lean): Axis-parallel and diagonal staircase games and computable winning strategies (Lemmas 1 and 2).
- [`Papers/arxiv_2307_04530/SparsePairFamily.lean`](Papers/arxiv_2307_04530/SparsePairFamily.lean): Primitive-recursive sparse pair family $S$ and power-of-2 slack bounds across all four regimes.
- [`Papers/arxiv_2307_04530/GameSimPrimrec.lean`](Papers/arxiv_2307_04530/GameSimPrimrec.lean): Joint primitive recursiveness of `genBobStrategy` and generic enumerator machines `simMachine`.
- [`Papers/arxiv_2307_04530/GameSimEngine.lean`](Papers/arxiv_2307_04530/GameSimEngine.lean): Unified interruptible parallel multi-game simulation engine (`runSim`, `simEmitU`, `simEmitV`).
- [`Papers/arxiv_2307_04530/GameSimEnginePrimrec.lean`](Papers/arxiv_2307_04530/GameSimEnginePrimrec.lean): Primitive recursiveness of `simEmitU` and `simEmitV`.
- [`Papers/arxiv_2307_04530/GameSimGlobal.lean`](Papers/arxiv_2307_04530/GameSimGlobal.lean): Per-game simulation indexing, regime budget verification, and staircase potential helpers.
- [`Papers/arxiv_2307_04530/GameSimInvariant.lean`](Papers/arxiv_2307_04530/GameSimInvariant.lean): Global simulation invariants (`SimStateInv`) and emission freshness/prefix properties.
- [`Papers/arxiv_2307_04530/GameSimStepInv.lean`](Papers/arxiv_2307_04530/GameSimStepInv.lean): Per-step preservation (`stepGameAtom_inv`) and optimality foundations.
- [`Papers/arxiv_2307_04530/GameSimMachines.lean`](Papers/arxiv_2307_04530/GameSimMachines.lean): Optimal plain universal machines `simMachineU`/`simMachineV`, valid emission pair characterization, and `simGameInvData_at`.
- [`Papers/arxiv_2307_04530/GameSimStabilize.lean`](Papers/arxiv_2307_04530/GameSimStabilize.lean): Monotonicity, game stabilization (`simGame_stabilizes`), and C-scanner scheduling/round-robin progress.
- [`Papers/arxiv_2307_04530/GameSimWords.lean`](Papers/arxiv_2307_04530/GameSimWords.lean): Emission-cursor invariants and universal soundness of tracked simple words `g.yWords` and `g.xWords`.
- [`Papers/arxiv_2307_04530/GameSimConvergence.lean`](Papers/arxiv_2307_04530/GameSimConvergence.lean): Completeness of tracked words at stabilization, limit characterization of object coordinates, and diagonalization against short total programs.
- [`Papers/arxiv_2307_04530/MainTheorems.lean`](Papers/arxiv_2307_04530/MainTheorems.lean): Formal proofs of compiled Theorems 2, 3, 4 (, Lean `theorem_5`), and 5 (, Lean `theorem_4`), and Section 4 Open Problems 1–3.
- [`Papers/arxiv_2307_04530/PolushkinGame.lean`](Papers/arxiv_2307_04530/PolushkinGame.lean): Complete analysis of Polushkin's `(r, a, b)`-game (Appendix A).
