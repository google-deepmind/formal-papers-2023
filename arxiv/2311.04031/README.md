# Ramsey Quantifiers in Linear Arithmetics (`arXiv:2311.04031`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Pascal Bergsträßer, Moses Ganardi, Anthony W. Lin, and Georg
Zetzsche, *Ramsey Quantifiers in Linear Arithmetics* (`arXiv:2311.04031`).

All definitions, lemmas, propositions, theorems, and corollaries live in
`namespace Papers.arxiv_2311_04031` and are proved unconditionally under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, reusing infinite Ramsey's theorem
from `Cslib` (`Cslib.Foundations.Combinatorics.InfiniteGraphRamsey`), multi-tape polynomial-time
computability, `NP`/`coNP`-completeness, Cook–Levin `SAT` hardness, and small integer/rational
solution bounds from `CslibFrontier`, together with `Mathlib`.

## Source & Attribution

- **Title**: *Ramsey Quantifiers in Linear Arithmetics*
- **Author(s)**: Pascal Bergsträßer, Moses Ganardi, Anthony W. Lin, Georg Zetzsche
- **Copyright**: Copyright © 2023 Pascal Bergsträßer, Moses Ganardi, Anthony W. Lin, Georg Zetzsche (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.04031 (`arXiv:2311.04031v1`); arXiv:2311.04031
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

Top-level entry point: `Papers/arxiv_2311_04031/` (`Papers.arxiv_2311_04031`).

| Module | Contents |
| :--- | :--- |
| `DefsBase.lean` | Infinite cliques (`HasInfiniteClique`), Ramsey subsequences (`infinite_graph_ramsey`, `ramsey_subseq`), Boolean formulas (`BoolFormula`), `conjList`/`disjList`, `toNNF`, `mapAtomsIdx` |
| `Defs.lean` | `LinExpr`, `LinAtom`, `LIAModAtom`, `FOFormula`, `LIRATerm`, `LIRAAtom`, `DecompAtom`, existential & Ramsey inputs |
| `Encodings.lean` | Polynomial-time-compatible binary/unary encodings (`encBoolFormula`, `encLinExpr`, `encLinAtom`, `encExLinFormula`, `encRamseyLinInput`, `encLIRATerm`, `encLIRAAtom`, `encExLIRAFormula`, `encRamseyLIRAInput`, `encExDecompFormula`) and basic poly-time constructors/evaluators |
| `EncodingsOps.lean` | Polynomial-time Boolean formula transformations (`atoms`, `conjList`, `disjList`, `toNNF`, `mapAtomsIdx`) |
| `QE/RealQE.lean` | Fourier–Motzkin quantifier elimination for LRA over `ℝ` and `ℚ` (`qe_reals`, `qe_rationals`, `elementary_equiv_real_rat`) |
| `QE/PresburgerQE.lean` | Cooper quantifier elimination for Presburger arithmetic (`qe_presburger`) |
| `LIRA/Decomposition.lean` | Linear-size decomposition of existential LIRA formulas (`decomposeLIRA`, `decomposeLIRA_spec`, `size_decomposeLIRA_le`) |
| `LIRA/DecompositionPolyTime.lean` | Multi-tape Turing-machine polynomial-time computability of `decomposeLIRA` |
| `Complexity/LIASat.lean` | `NP`-completeness of existential LIA satisfiability (`existentialLIASat_npComplete`) |
| `Complexity/LRASat.lean` | `NP`-completeness of existential LRA / LRA_ℚ satisfiability (`existentialLRASat_npComplete`, `existentialLRAQSat_npComplete`) |
| `Complexity/LIRASat.lean` | `NP`-completeness of existential LIRA / LIRA_ℚ satisfiability (`existentialLIRASat_npComplete`, `existentialLIRAQSat_npComplete`) |
| `QE/RamseyExistsLIA.lean` | Eliminating existential quantifiers under Ramsey quantifiers in Presburger arithmetic (`ramsey_exists_presburger_simple`, `ramsey_exists_presburger_single`, `ramsey_exists_presburger`, `ramsey_exists_presburger_ex`) |
| `QE/RamseyExistsLRA.lean` | Eliminating existential quantifiers under Ramsey quantifiers in LRA (`ramsey_exists_real_single`, `ramsey_exists_real`, `ramsey_exists_real_ex`) |
| `QE/RamseyExistsMixed.lean` | Eliminating existential quantifiers under Ramsey quantifiers in LIRA (`ramsey_exists_mixed`) |
| `Ramsey/PresburgerProfiles.lean` | Admissible/compatible profiles, matrix characterization, and arithmetic-progression characterization in Presburger arithmetic |
| `Ramsey/PresburgerMain.lean` | Polynomial-size existential Presburger translation `elimRamseyLIA`, semantic equivalence (`elimRamseyLIA_sat_iff`), and size bound |
| `Ramsey/PresburgerMainPolyTime.lean` | Polynomial-time computability of `elimRamseyLIA` and **Theorem `main-presburger`** (`thm_main_presburger`) |
| `Ramsey/RealProfiles.lean` | Convergence profiles, direction extraction (`existence_d_infty`), and vector compatibility in LRA |
| `Ramsey/RealMain.lean` | Polynomial-size existential LRA translation `elimRamseyLRA` and soundness/completeness over `ℝ` (`elimRamseyLRA_sat_iff_real`) |
| `Ramsey/RealMainPolyTime.lean` | Size bound, polynomial-time computability, equivalence over `ℚ`, **Theorem `thm:real-main`** (`thm_real_main`), and **Theorem `thm:rational-main`** (`thm_rational_main`) |
| `Ramsey/MixedUnitCoeffs.lean` | Unit-coefficient preservation, LIRA Ramsey translation `elimRamseyLIRA`, and polynomial size bound |
| `Ramsey/MixedMain.lean` | Semantic equivalence of `elimRamseyLIRA` over `ℝ` and `ℚ` (`elimRamseyLIRA_sat_iff_real`, `elimRamseyLIRA_sat_iff_rat`) |
| `Ramsey/MixedMainPolyTime.lean` | Polynomial-time computability of `elimRamseyLIRA`, **Theorem `thm:mixed-main`** (`thm_mixed_main`), **Theorem `thm:mixed-rational-main`** (`thm_mixed_rational_main`), and **Corollary `lira-infinite-clique-np`** (`infiniteCliqueLIRA_npComplete`, `infiniteCliqueLIRAQ_npComplete`, plus LIA/LRA/LRA_ℚ) |
| `Applications/WQO.lean` | Well-quasi-ordering (`IsWQO`), infinite antichain/descending-chain characterization, and `coNP`-completeness of `QFPresburgerWQO` (`qfPresburgerWQO_coNPComplete`) |
| `Applications/MonadicDecompBase.lean` | Quantifier-free LIA/LRA/LIRA monadic decomposability definitions and finite-index characterizations for LIA and LRA |
| `Applications/MonadicDecompChar.lean` | Finite-index and unary-FO monadic decomposability characterizations for LIRA (`isMonadicDecomposableLIRA_iff`, `isMonadicDecomposableLIRA_iff_unaryFO`) |
| `Applications/MonadicDecomp.lean` | `coNP`-completeness of monadic decomposability in LIA, LRA, and LIRA (**Corollary `corollary-mon-dec`**) |
| `Applications/Termination.lean` | Section 1 termination proof rule & separating example, Section 2 program clique and Ramsey QE counterexample/repair, Section 7 linear-liveness equivalence & loop counterexample, and non-vacuity witnesses |

## Theorem Mapping (`main.tex`)

All Lean identifiers below live in `namespace Papers.arxiv_2311_04031`.

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Sec. 1 Termination Proof Rule (`main.tex:308-325`, eq. `proof-rule-re`) | `termination_proof_rule_of_ramsey`, `wellFounded_flip_of_ramsey` | `Applications/Termination.lean` |
| Sec. 1 Separating Example (`main.tex:326-330`) | `exTermR_covered_by_exTermT` | `Applications/Termination.lean` |
| Sec. 2 Program Clique (`main.tex:666-674`) | `progReachStep_hasInfiniteClique` | `Applications/Termination.lean` |
| Sec. 2 Ramsey QE Illustration (`main.tex:678-681`) | `exRamseyQE_claimed_false_at_one_one`, `exRamseyQE_claimed_not_equiv`, `exRamseyQE_repaired_iff`, `exRamseyQE_repaired_witness` | `Applications/Termination.lean` |
| Prop. `prop:sat-presburger` (`main.tex:727-729`) | `existentialLIASat_npComplete` | `Complexity/LIASat.lean` |
| Prop. `prop:qe-presburger` (`main.tex:734-736`) | `qe_presburger` | `QE/PresburgerQE.lean` |
| Prop. `prop:sat-reals` (`main.tex:742-744`) | `existentialLRASat_npComplete`, `existentialLRAQSat_npComplete` | `Complexity/LRASat.lean` |
| Prop. `prop:qe-reals` (`main.tex:746-748`) | `qe_reals`, `qe_rationals`, `elementary_equiv_real_rat` | `QE/RealQE.lean` |
| Lemma `lem:decomposition` (`main.tex:771-773`) | `decomposeLIRA_spec`, `decomposeLIRA_isSat_iff`, `size_decomposeLIRA_le`, `computableInPolyTime_decomposeLIRA` | `LIRA/Decomposition*.lean` |
| Prop. `prop:sat-mixed` (`main.tex:802-804`) | `existentialLIRASat_npComplete`, `existentialLIRAQSat_npComplete` | `Complexity/LIRASat.lean` |
| Ramsey's Theorem (`main.tex:825-827`) | `infinite_graph_ramsey`, `ramsey_subseq` | `DefsBase.lean` |
| Thm. `thm:qe-mixed` (`main.tex:840-848`) | `ramsey_exists_mixed` | `QE/RamseyExistsMixed.lean` |
| Thm. `thm:qe-presburger` (`main.tex:866-871`) | `ramsey_exists_presburger`, `ramsey_exists_presburger_ex` | `QE/RamseyExistsLIA.lean` |
| Lemma `lem:qe-presburger-single` (`main.tex:874-882`) | `ramsey_exists_presburger_single` | `QE/RamseyExistsLIA.lean` |
| Lemma `lem:qe-simple` (`main.tex:890-899`) | `ramsey_exists_presburger_simple` | `QE/RamseyExistsLIA.lean` |
| Thm. `thm:qe-real` (`main.tex:971-976`) | `ramsey_exists_real`, `ramsey_exists_real_ex` | `QE/RamseyExistsLRA.lean` |
| Lemma `lem:qe-real-single` (`main.tex:979-987`) | `ramsey_exists_real_single` | `QE/RamseyExistsLRA.lean` |
| Thm. `main-presburger` (`main.tex:1073-1078`) | `thm_main_presburger`, `elimRamseyLIA_sat_iff`, `computableInPolyTime_elimRamseyLIA` | `Ramsey/PresburgerMain*.lean` |
| Lemma `lem:admissible-compatible` (`main.tex:1118-1123`) | `presburger_clique_iff_admissible_compatible` | `Ramsey/PresburgerProfiles.lean` |
| Lemma `presburger-compatibility-matrices` (`main.tex:1205-1214`) | `presburger_compatible_iff_matrices` | `Ramsey/PresburgerProfiles.lean` |
| Lemma `lem:compatible` (`main.tex:1222-1230`) | `presburger_compatible_iff_arith_prog` | `Ramsey/PresburgerProfiles.lean` |
| Thm. `thm:real-main` (`main.tex:1332-1335`) | `thm_real_main`, `elimRamseyLRA_sat_iff_real`, `computableInPolyTime_elimRamseyLRA` | `Ramsey/RealMain*.lean` |
| Lemma `lem:ramsey-compatible` (`main.tex:1373-1376`) | `real_clique_iff_admissible_compatible` | `Ramsey/RealProfiles.lean` |
| Lemma `existence-d-infty` (`main.tex:1452-1461`) | `existence_d_infty` | `Ramsey/RealProfiles.lean` |
| Lemma `lem:compatible-vectors` (`main.tex:1549-1560`) | `real_compatible_iff_vectors` | `Ramsey/RealProfiles.lean` |
| Thm. `thm:rational-main` (`main.tex:1693-1699`) | `thm_rational_main`, `elimRamseyLRA_sat_iff_rat` | `Ramsey/RealMainPolyTime.lean` |
| Thm. `thm:mixed-main` (`main.tex:1743-1746`) | `thm_mixed_main`, `elimRamseyLIRA_sat_iff_real`, `computableInPolyTime_elimRamseyLIRA` | `Ramsey/MixedMain*.lean` |
| Cor. `lira-infinite-clique-np` (`main.tex:1786-1788`) | `infiniteCliqueLIRA_npComplete`, `infiniteCliqueLIRAQ_npComplete`, `infiniteCliqueLIA_npComplete`, `infiniteCliqueLRA_npComplete`, `infiniteCliqueLRAQ_npComplete` | `Ramsey/MixedMainPolyTime.lean` |
| Thm. `thm:mixed-rational-main` (`main.tex:1800-1803`) | `thm_mixed_rational_main`, `elimRamseyLIRA_sat_iff_rat` | `Ramsey/MixedMain*.lean` |
| Cor. `corollary-mon-dec` (`main.tex:1822-1824`) | `monadicDecompLIA_coNPComplete`, `monadicDecompLRA_coNPComplete`, `monadicDecompLIRA_coNPComplete` | `Applications/MonadicDecomp.lean` |
| Sec. 7 Linear Liveness (`main.tex:1873-1886`, eq. `linear-liveness-formula`) | `linear_liveness_distinct_iff`, `linear_liveness_iff`, `linear_liveness_loop_counterexample` | `Applications/Termination.lean` |
| Sec. 7 Deciding WQO (`main.tex:1979-2025`) | `not_isWQO_iff`, `qfPresburgerWQO_coNPComplete` | `Applications/WQO.lean` |

## Formalization Notes

1. **Section 2 Ramsey quantifier-elimination illustration (`main.tex:678-681`, `arXiv:2311.04031`)**:
   In the motivating example
   $\varphi(\bm{x}, \bm{y}, \bm{z}) \equiv (x_1 + \tfrac{z_1 - x_1}{2} \le y_1 \le z_1) \land (x_2 + \tfrac{z_2 - x_2}{2} \le y_2 \le z_2) \land (y_2 = \lfloor y_1 \rfloor)$,
   the displayed equivalent formula
   $z_2 = \lfloor z_1 \rfloor \lor (z_1 = \lfloor z_1 \rfloor \land z_2 = z_1 - 1)$
   holds at $(z_1, z_2) = (1, 1)$ via the first disjunct, whereas no infinite sequence of pairwise
   distinct points in $\mathbb{R}^2$ satisfies $\varphi(\bm{a}_i, \bm{a}_j, (1, 1))$ for all
   $i < j$: at most one point can have first coordinate equal to $1$, so infinitely many points must
   satisfy $a_{j,1} < 1$ and hence $a_{j,2} = \lfloor a_{j,1} \rfloor \le 0$, preventing convergence
   to $z_2 = 1$. The counterexample is formalized in
   `Papers.arxiv_2311_04031.exRamseyQE_claimed_false_at_one_one` and
   `Papers.arxiv_2311_04031.exRamseyQE_claimed_not_equiv`. Adding the non-integer guard
   $\lfloor z_1 \rfloor < z_1$ to the first disjunct yields the sharp equivalence
   $(\lfloor z_1 \rfloor < z_1 \land z_2 = \lfloor z_1 \rfloor) \lor (z_1 = \lfloor z_1 \rfloor \land z_2 = z_1 - 1)$,
   proved in `Papers.arxiv_2311_04031.exRamseyQE_repaired_iff` (with both branches witnessed by
   `Papers.arxiv_2311_04031.exRamseyQE_repaired_witness`).

2. **Section 7 linear-liveness formula (`main.tex:1873-1886`, eq. `linear-liveness-formula`, `arXiv:2311.04031`)**:
   Because the Ramsey quantifier $\exists^{\mathrm{ram}} (\bm{x}, \bm{y})$ quantifies over an
   infinite sequence of pairwise distinct vectors, eq. `linear-liveness-formula`
   ($\exists \bm{z} \colon \exists^{\mathrm{ram}} (\bm{x}, \bm{y}) \colon \varphi_{q,q}(\bm{x}, \bm{y}) \land \psi(\bm{x}, \bm{y}, \bm{z})$)
   characterizes infinite runs visiting control state $q$ at infinitely many pairwise distinct data
   configurations (`Papers.arxiv_2311_04031.linear_liveness_distinct_iff`). If repeated visits to
   the same configuration $(q, \bm{x})$ are permitted as in the prose statement at `main.tex:1876`,
   a self-loop on a single configuration can satisfy linear liveness while admitting no infinite
   clique (`Papers.arxiv_2311_04031.linear_liveness_loop_counterexample`); adding the explicit
   non-empty loop disjunct $\exists \bm{v}, \bm{x} \colon (q, \bm{x}) \xrightarrow{+} (q, \bm{x}) \land \psi(\bm{x}, \bm{x}, \bm{v})$
   recovers the full equivalence (`Papers.arxiv_2311_04031.linear_liveness_iff`).
