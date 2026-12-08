# Formalization of `arXiv:2303.16481v5` — *Quantum-Wajsberg algebras*

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Every numbered definition, lemma, proposition, theorem, and corollary in Lavinia Corina Ciungu,
*Quantum-Wajsberg algebras* (`arXiv:2303.16481v5`, `2025-09-07` revision,
`Quantum-Wajsberg_algebras.tex`) holds as stated.

During formal verification of the worked finite models in Sections 3 and 5 under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), a few minor typographical discrepancies were
identified in auxiliary derived Cayley tables, one instantiated expression, and one axiom citation.
All declarations cited below live inside `namespace Papers.arxiv_2303_16481`. None of these
discrepancies affect the validity of the surrounding examples or any theorem in the paper:

1. **Derived $\wedge$ table on the $7$-element involutive BE algebra (Section 3, Remark 3.5,
   line 502; `arXiv:2303.16481v5`, `2025-09-07` revision)**:
   - *Source text*: For the involutive BE algebra $(X, \to, ^*, 1)$ on $X = \{0, 1, 2, 3, 4, 5, 6\}$
     defined by the $\to$ table in lines 486–495 and $x^* = x \to 0$, row $3$ of the derived table
     for $x \wedge y = ((x^* \to y^*) \to y^*)^*$ is printed as `(0, 3, 2, 0, 4, 0, 6)` (listing
     $3 \wedge 3 = 0$ and $3 \wedge 5 = 0$).
   - *Formal verification*: On the genuine involutive BE algebra
     `Papers.arxiv_2303_16481.SevenElemInvolutiveBE` defined by that $\to$ table, $3^* = 4$ and
     $5^* = 6$, so $3 \wedge 3 = ((4 \to 4) \to 4)^* = (1 \to 4)^* = 4^* = 3 \ne 0$ (consistent
     with $\le_Q$ reflexivity $x = x \wedge x$ in Proposition 3.3(2)) and
     $3 \wedge 5 = ((4 \to 6) \to 6)^* = (1 \to 6)^* = 6^* = 5 \ne 0$.
   - *Lean declarations* ([`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean), inside
     `namespace Papers.arxiv_2303_16481`):
     `SevenElemInvolutiveBE.cap_three_three`, `SevenElemInvolutiveBE.cap_three_three_ne_zero`,
     `SevenElemInvolutiveBE.cap_three_five`, `SevenElemInvolutiveBE.cap_three_five_ne_zero`, and the
     complete verified table `SevenElemInvolutiveBE.cap_eq_capTable`. All conclusions of Remark 3.5
     ($3 \le 2$ with $3 \not\le_Q 2$, and $4 \le_Q 6$, $6 \le_Q 3$ with $4 \not\le_Q 3$) hold
     unchanged (`SevenElemInvolutiveBE.three_le_two`, `SevenElemInvolutiveBE.not_three_leQ_two`,
     `SevenElemInvolutiveBE.not_four_leQ_three`).
   - *Note on Example 3.15 (line 747)*: When instantiating `(QW)`
     $x \to ((x \wedge y) \wedge (z \wedge x)) = (x \to y) \wedge (x \to z)$ at $(x, y, z) = (2, 0, 6)$,
     line 747 writes $2 \to ((2 \wedge 0) \wedge (6 \wedge 0))$ in place of
     $2 \to ((2 \wedge 0) \wedge (6 \wedge 2))$. Because $0 \wedge u = 0$ in every involutive BE
     algebra, both expressions evaluate to $2 \ne 3 = (2 \to 0) \wedge (2 \to 6)$, and both are
     verified in `SevenElemInvolutiveBE.imp_two_cap_two_zero_cap_six_two` and
     `SevenElemInvolutiveBE.imp_two_cap_two_zero_cap_six_zero`.

2. **Axiom citation in the $5$-element quantum-Wajsberg algebra (Section 3, Example 3.17;
   `arXiv:2303.16481v5`, `2025-09-07` revision)**:
   - *Source text*: After observing $c \le b$ and $a \to c = 1 \not\le a = a \to b$ on the
     $5$-element quantum-Wajsberg algebra $X = \{0, a, b, c, 1\}$, Example 3.17 cites axiom
     $(QB_2)$ as failing. In Definition 2.4, right monotonicity of $\to$
     ($y \le z \Rightarrow x \to y \le x \to z$) is axiom $(QB_3)$, whereas $(QB_2)$ is
     $y \rightsquigarrow z \le (x \rightsquigarrow y) \rightsquigarrow (x \rightsquigarrow z)$.
   - *Formal verification*: On `Papers.arxiv_2303_16481.FiveElemQW`, $c \le b$ with
     $a \to c \not\le a \to b$ directly witnesses the failure of $(QB_3)$
     (`FiveElemQW.not_imp_a_c_le_imp_a_b` in [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean)), and
     in fact no partial order on `FiveElemQW` makes its implication a commutative quantum-B algebra
     (`FiveElemQW.not_exists_commQuantumBAlgebra`, `qw_exists_not_commQuantumBAlgebra`). The
     conclusion of Example 3.17 holds unchanged.

3. **Derived $\oplus$ table on the $5$-element non-MV quantum-MV algebra (Section 5, Example 5.7,
   line 1129; `arXiv:2303.16481v5`, `2025-09-07` revision)**:
   - *Source text*: For the quantum-MV algebra $(X, \odot, ^*, 1)$ on $X = \{0, a, b, c, 1\}$
     induced by the quantum-Wajsberg algebra of Example 3.17, row $1$ of the derived $\oplus$ table
     is printed as `(0, a, b, c, 1)` (repeating row $1$ of the adjacent $\odot$ table).
   - *Formal verification*: Under the paper's derived operation $x \oplus y = (x^* \odot y^*)^* = x^* \to y$
     on `Papers.arxiv_2303_16481.FiveElemQW`, $1$ is absorbing for $\oplus$ ($1 \oplus y = 1$ for
     all $y \in X$), so row $1$ is `(1, 1, 1, 1, 1)`.
   - *Lean declarations* ([`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean), inside
     `namespace Papers.arxiv_2303_16481`):
     `FiveElemQW.mOplus_one_left`, `FiveElemQW.mOplus_one_zero_ne_zero`,
     `FiveElemQW.mOplus_one_a_ne_a`, `FiveElemQW.mOplus_one_b_ne_b`,
     `FiveElemQW.mOplus_one_c_ne_c`, and the complete verified table
     `FiveElemQW.mOplus_eq_oplusTable`. All entries of the $\odot$ table, rows `0, a, b, c` of
     $\oplus$, and the non-MV witness $(a^* \odot c)^* \odot c = c \ne a = (c^* \odot a)^* \odot a$
     hold unchanged (`FiveElemQW.mCap_a_c_ne_mCap_c_a`, `FiveElemQW.not_exists_leftMVAlgebra`).

4. **Derived $\oplus$ table on the $5$-element MV algebra (Section 5, Example 5.8, lines 1154 and
   1156; `arXiv:2303.16481v5`, `2025-09-07` revision)**:
   - *Source text*: For the MV algebra $(X, \odot, ^*, 1)$ on $X = \{0, a, b, c, 1\}$ induced by the
     Wajsberg algebra of Example 4.13, the printed $\oplus$ table lists $b \oplus c = 1$ in line
     1154 (whereas $c \oplus b = a$ in line 1155) and prints row $1$ as `(0, a, b, c, 1)` in line
     1156.
   - *Formal verification*: Under $x \oplus y = (x^* \odot y^*)^* = x^* \to y$ on
     `Papers.arxiv_2303_16481.FiveElemWajsberg`, $b \oplus c = a \to c = a \ne 1$ and $1 \oplus y = 1$
     for all $y \in X$.
   - *Lean declarations* ([`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean), inside
     `namespace Papers.arxiv_2303_16481`):
     `FiveElemWajsberg.mOplus_b_c`, `FiveElemWajsberg.mOplus_b_c_ne_one`,
     `FiveElemWajsberg.mOplus_one_left`, `FiveElemWajsberg.mOplus_one_zero_ne_zero`,
     `FiveElemWajsberg.mOplus_one_a_ne_a`, `FiveElemWajsberg.mOplus_one_b_ne_b`,
     `FiveElemWajsberg.mOplus_one_c_ne_c`, and the complete verified table
     `FiveElemWajsberg.mOplus_eq_oplusTable`, with `FiveElemWajsberg.instLeftMVAlgebra` confirming
     that $(X, \odot, ^*, 1)$ is an MV algebra.

## Source & Attribution

- **Title**: *Quantum-Wajsberg algebras*
- **Author**: Lavinia Corina Ciungu
- **Source**: [https://arxiv.org/abs/2303.16481](https://arxiv.org/abs/2303.16481) (`arXiv:2303.16481v5`, `2025-09-07` revision, `arXiv math.QA (2025)`, `Quantum-Wajsberg_algebras.tex`)
- **Copyright / Public-Domain Dedication**: Dedicated to the public domain by Lavinia Corina Ciungu under the CC0 1.0 Universal Public Domain Dedication (as recorded in `SOURCE_LICENSE.txt`).
- **Source Paper License**: CC0 1.0 Universal (`CC0 1.0`) — [https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/) ([legal code](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Disclaimer of Warranties**: The original preprint is provided "as-is", without warranties of any kind, as set forth in Section 4(b) of the CC0 1.0 Universal legal code ([https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2303_16481/` (re-exported via `Papers/arxiv_2303_16481/`), together with `README.md`, constitute an AI-generated formalization adapted from the source preprint. No endorsement by or affiliation with the original author is implied.

## Scope

- **Scope**: Complete formalization of all compiled definitions, lemmas, propositions, theorems, corollaries, remarks, worked finite examples, and Section 6 meander statements in `Quantum-Wajsberg_algebras.tex` (`arXiv:2303.16481v5`, `2025-09-07` revision). Every paper declaration is strictly contained in `namespace Papers.arxiv_2303_16481`.
- **Discrepancies**: Every numbered definition, lemma, proposition, theorem, and corollary holds as stated; minor typographical discrepancies in auxiliary derived Cayley tables and one axiom citation of finite examples are documented with compiling Lean counterexamples and repaired table evaluations in [Formalization Notes](#formalization-notes).

## Mathematical Overview & Module Mapping

| Module | Source Coverage | Mathematical Contents |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean) | Sections 2–6 definitions & carrier recalls | Paper-scoped carrier recalls (`LeftBCKAlgebra`, `BoundedLeftBCKAlgebra`, `LeftWajsbergAlgebra`, `QuantumBAlg`, `IntegralQuantumBAlg`, `SAlgebra`, `RightMVAlg`, `RightQMVAlg`, `LeftMBEAlg`, `InvolutiveLeftMBEAlg`, `LeftQMVAlg`, `RightMBEAlg`, `InvolutiveRightMBEAlg`, `LeftMVAlg`, `LeftBEAlg`, `BoundedLeftBEAlg`, `InvolutiveLeftBEAlg`, `QWAlg`, `IsJoinComm`, `IsSelfDistrib`), derived Wajsberg operations (`wSup`, `wInf`, `wLeQ`), predicates (`IsAntisymmLE`, `SatisfiesPmv`, `SatisfiesPq`, `SatisfiesPom`, `SatisfiesOM`, `SatisfiesMAn`, `IsMCapComm`), and `QMV.*` / `QW.*` ideals, p-ideals, filters, and first meanders |
| [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | Sections 2–5 upstream theorem recalls | 1-to-1 recalls inside `Papers.arxiv_2303_16481` of all BCK, Wajsberg, quantum-B, supplement, BE, involutive BE, quantum-Wajsberg, and orthomodular lattice theorems proved in `PaperLib.Logic.QuantumAlgebra` and `PaperLib.Algebra.MVAlgebra.Defs.Wajsberg` |
| [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean) | Section 3 (Remark 3.1–Example 3.17) | `bCompl_bCompl_imp_imp_left`, `(QW1)` identity `cap_cap_eq_of_satisfiesQW1`, $7$-element involutive BE counterexample `SevenElemInvolutiveBE` (`three_le_two`, `not_three_leQ_two`, `not_four_leQ_three`, `not_qw`, `not_exists_quantumWajsbergAlgebra`), and $5$-element QW model `FiveElemQW` (`satisfiesQW1_witness`, `not_exists_commQuantumBAlgebra`, `qw_exists_not_commQuantumBAlgebra`) |
| [`WajsbergConnection.lean`](Papers/arxiv_2303_16481/WajsbergConnection.lean) | Section 4 (Definition 4.1–Example 4.13) | $\le_Q \iff \le$ (`wLeQ_iff_wLe`), $12$-part Wajsberg meet/join/implication calculus (`wImp_wSup_left` through `wInf_wInf_wInf`), monotonicity (`wImp_wLeQ_of_wLeQ_right`–`wInf_wLeQ_wInf_right`), distributivity (`wImp_wInf`), characterizations of join-commutativity (`qw_isSupComm_iff_imp_cup_and_leQ_cup`, `qw_isSupComm_iff_le_imp_leQ`), quantum-B bridges (`wajsberg_toIntegralQuantumBAlgebra`, `qw_toIntegralQuantumBAlgebraOfIsSelfDistributive`), `FiveElemWajsberg`, and `Bool × Bool` |
| [`QuantumMVConnection.lean`](Papers/arxiv_2303_16481/QuantumMVConnection.lean) | Section 5 (Remarks 5.4–Remark 5.16) | Antisymmetry criteria (`involutiveBE_isSupComm_of_satisfiesQW1_of_isAntisymmLE`, `qw_isAntisymmLE_iff_isSupComm`), equivalences `(Pqmv) ↔ (Pmv) ∧ (Pq) ↔ (Pmv) ∧ (Pom)` and `(Pq) ↔ (Pom) ↔ (OM)`, self-distributivity & absorption criteria (`qw_isMCapComm_of_isSelfDistributive`, `qmv_isMCapComm_iff_leM_imp_leMM`, `qmv_isMCapComm_iff_mCap_mCup_and_mCup_mOdot`, `qmv_isMCapComm_of_mOdot_distrib`), QMV arithmetic & $\le_{mm}$-monotonicity, and bounded lattice structure (`leftMV_toLattice`, `leftMV_toBoundedOrder`) |
| [`MeandersAndBenchmarks.lean`](Papers/arxiv_2303_16481/MeandersAndBenchmarks.lean) | Section 6 (lines 1270–1283) & Sections 5–6 domain benchmarks | p-ideal properties (`qmv_isIdeal_of_isPIdeal`, `qmv_mem_mCap_of_mem_isPIdeal`, `qmv_isPIdeal_of_isIdeal_leftMV`, `qw_isIdeal_of_isPIdeal`, `qw_mem_cap_of_mem_isPIdeal`), ideal/filter duality under the first meander (`qmv_firstMeander_eq_univ_of_isIdeal`, `qmv_isFilter_firstMeander_of_isIdeal`, `qmv_isIdeal_firstMeander_of_isFilter`, `qw_firstMeander_eq_univ_of_isIdeal`, `qw_isFilter_firstMeander_of_isIdeal`, `qw_isIdeal_firstMeander_of_isFilter`), `Ł₃ = Set.Icc (0 : ℤ) 2` witness (`icc_two_int_mCap_mCup_and_mCup_mOdot`, `icc_two_int_not_mOdot_distrib`), and `ClosedSubmodule ℝ (EuclideanSpace ℝ (Fin 2))` witness |
| [`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean) | Section 5 (Corollary 5.2, Examples 5.7–5.8, Remark 5.9, Theorem 5.14) | `LeftQuantumMVAlgebra` and `RightQuantumMVAlgebra` instances on `FiveElemQW`, explicit $\odot$ and $\oplus$ tables, non-Quantum-B and non-MV/Wajsberg separation theorems (`leftQMV_exists_not_commQuantumBAlgebra`, `leftQMV_exists_not_leftMVAlgebra`, `qw_exists_not_wajsbergAlgebra`), Theorem 5.14 witness `FiveElemQW.mCap_mCup_witness`, `FiveElemWajsberg.instLeftMVAlgebra`, and verified derived-table repairs |

## Detailed Source-to-Lean Correspondence

All paper declarations below are in `namespace Papers.arxiv_2303_16481`:

| Source Item (`Quantum-Wajsberg_algebras.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2303_16481.*`) |
|:--- |:--- |:--- |
| Def. 2.1 & Prop. 2.2 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | `LeftBCKAlgebra`, `bck_imp_mono_right`, `bck_imp_anti_left`, `bck_le_imp`, `bck_imp_left_comm`, `bck_imp_imp_imp`, `bck_le_imp_comm` |
| Def. 2.3 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | `LeftWajsbergAlgebra`, `wajsberg_imp_self`, `wajsberg_imp_one`, `wajsberg_imp_swap`, `wajsberg_equiv_mv` |
| Def. 2.4 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | `QuantumBAlg`, `IntegralQuantumBAlg`, `quantumB_unit_unique`, `bck_equiv_commIntegralQuantumB` |
| Defs. 2.5–2.10 & Rems. 2.7, 2.11, 2.12 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | `SAlgebra`, `RightMVAlg`, `RightQMVAlg`, `LeftMBEAlg`, `InvolutiveLeftMBEAlg`, `LeftQMVAlg`, `RightMBEAlg`, `InvolutiveRightMBEAlg`, `LeftMVAlg`, `supplement_lukasiewicz_iff_sCap_comm`, `supplement_sCap_comm_iff_sCup_comm`, `involutiveLeftMBE_pqmv_iff_sqmv`, `leftQMV_equiv_rightQMV` |
| Rem. 3.1, Lemma 3.2, Prop. 3.3, Prop. 3.4 | [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean), [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean) | `bck_equiv_beSubtype`, `involutiveBE_equiv_involutiveLeftMBE`, `be_imp_imp_self`–`involutiveBE_bCompl_imp_bCompl`, `bCompl_bCompl_imp_imp_left`, `involutiveBE_leQ_imp_cap_comm_and_cup`–`involutiveBE_cap_cap_left`, `involutiveBE_cap_imp`–`involutiveBE_cup_comm_of_isSelfDistributive` |
| Rem. 3.5 & Ex. 3.15 | [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean) | `SevenElemInvolutiveBE`, `SevenElemInvolutiveBE.capTable`, `SevenElemInvolutiveBE.cap_eq_capTable`, `SevenElemInvolutiveBE.three_le_two`, `SevenElemInvolutiveBE.not_three_leQ_two`, `exists_le_and_not_leQ`, `SevenElemInvolutiveBE.four_leQ_six`, `SevenElemInvolutiveBE.six_leQ_three`, `SevenElemInvolutiveBE.not_four_leQ_three`, `exists_not_trans_leQ`, `SevenElemInvolutiveBE.not_qw`, `SevenElemInvolutiveBE.not_exists_quantumWajsbergAlgebra` |
| Def. 3.6, Prop. 3.7, Prop. 3.8, Cor. 3.9, Thm. 3.10 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean), [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean) | `QWAlg`, `qw_satisfiesQW1`, `cap_cap_eq_of_satisfiesQW1`, `FiveElemQW.satisfiesQW1_witness`, `qw_satisfiesQW2`, `involutiveBE_qw_iff_qw1_and_qw2` |
| Props. 3.11–3.13 & Cor. 3.14 | [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean) | `qw_imp_cap_right`–`qw_le_iff_cap_eq`, `qw_cup_eq_left_of_leQ`–`qw_cup_leQ_cup_right`, `qw_cap_cap_cap`–`qw_cap_imp_cap`, `qw_leQPartialOrder` |
| Rem. 3.16 & Ex. 3.17 | [`QuantumWajsberg.lean`](Papers/arxiv_2303_16481/QuantumWajsberg.lean) | `FiveElemQW`, `FiveElemQW.instQuantumWajsbergAlgebra`, `FiveElemQW.capTable`, `FiveElemQW.cap_eq_capTable`, `FiveElemQW.not_imp_a_c_le_imp_a_b`, `FiveElemQW.not_imp_c_b_le_imp_imp`, `FiveElemQW.not_antisymm_le`, `FiveElemQW.not_exists_commQuantumBAlgebra`, `qw_exists_not_commQuantumBAlgebra` |
| Def. 4.1, Rem. 4.2, Prop. 4.3, Cor. 4.4 | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean), [`WajsbergConnection.lean`](Papers/arxiv_2303_16481/WajsbergConnection.lean) | `IsJoinComm`, `be_toBCK_of_isSupComm`–`involutiveBE_toWajsberg_of_isSelfDistributive`, `wajsberg_toInvolutiveBEAlgebra`, `wInf_comm`, `wLeQ_of_wLe`, `wajsberg_wLe_trans`, `wLeQ_iff_wLe` |
| Prop. 4.5, Thm. 4.6, Prop. 4.7, Prop. 4.8 | [`WajsbergConnection.lean`](Papers/arxiv_2303_16481/WajsbergConnection.lean) | `wImp_wSup_left`–`wInf_wInf_wInf`, `qw_isSupComm_iff_imp_cup_and_leQ_cup`, `qw_isSupComm_iff_forall_imp_cup_and_leQ_cup`, `wImp_wLeQ_of_wLeQ_right`–`wInf_wLeQ_wInf_right`, `wImp_wInf` |
| Prop. 4.9, Thm. 4.10, Prop. 4.11, Cor. 4.12, Ex. 4.13 | [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean), [`WajsbergConnection.lean`](Papers/arxiv_2303_16481/WajsbergConnection.lean) | `wajsberg_toQW`, `qw_isSupComm_iff_le_imp_leQ`, `qw_toWajsbergAlgebraOfLeImpLeQ`, `qw_exists_wajsbergAlgebra_iff_le_imp_leQ`, `wajsberg_toIntegralQuantumBAlgebra`, `qw_toIntegralQuantumBAlgebraOfIsSelfDistributive`, `FiveElemWajsberg`, `FiveElemWajsberg.le_imp_leQ_witness`, `bool_prod_bool_incomparable_and_comm_quantumB` |
| Thm. 5.1, Cor. 5.2, Rems. 5.3 | [`Preliminaries.lean`](Papers/arxiv_2303_16481/Preliminaries.lean), [`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean) | `qw_equiv_leftQMV`, `leftQMV_exists_not_commQuantumBAlgebra`, `leftMV_toLeftQMV`, `orthomodular_toLeftQMV`, `orthomodular_toRightQMV`, `orthomodular_toQW`, `exists_infinite_qmv_and_qw_not_mv`, `not_exists_wajsberg_euclideanFin2` |
| Rems. 5.4, Prop. 5.5, Thm. 5.6 | [`QuantumMVConnection.lean`](Papers/arxiv_2303_16481/QuantumMVConnection.lean) | `satisfiesPmv_iff_satisfiesQW1`–`leftQMV_toLeftMVAlgebraOfSatisfiesMAn`, `involutiveBE_isSupComm_of_satisfiesQW1_of_isAntisymmLE`, `involutiveBE_qw_and_isAntisymmLE_iff_isSupComm`, `qw_isAntisymmLE_iff_isSupComm` |
| Exs. 5.7–5.8 & Rem. 5.9 | [`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean) | `FiveElemQW.mCap_a_c_ne_mCap_c_a`, `leftQMV_exists_not_leftMVAlgebra`, `qw_exists_not_wajsbergAlgebra`, `FiveElemWajsberg.instLeftMVAlgebra` |
| Props. 5.10–5.12, Thms. 5.13–5.15, Rem. 5.16 | [`QuantumMVConnection.lean`](Papers/arxiv_2303_16481/QuantumMVConnection.lean), [`MeandersAndBenchmarks.lean`](Papers/arxiv_2303_16481/MeandersAndBenchmarks.lean), [`FiniteExamples.lean`](Papers/arxiv_2303_16481/FiniteExamples.lean) | `qw_isMCapComm_of_isSelfDistributive`, `qw_toLeftMVAlgebraOfIsSelfDistributive`, `qmv_mOdot_mCup_mCompl_left`–`qmv_mOdot_leMM_mOdot_right`, `qmv_isMCapComm_iff_leM_imp_leMM`–`qmv_toLeftMVAlgebraOfMOdotDistrib`, `leftMV_toLattice`, `leftMV_toBoundedOrder`, `icc_two_int_mCap_mCup_and_mCup_mOdot`, `FiveElemQW.mCap_mCup_witness` |
| Sec. 6 (*Concluding remarks*, lines 1270–1283) | [`Defs.lean`](Papers/arxiv_2303_16481/Defs.lean), [`MeandersAndBenchmarks.lean`](Papers/arxiv_2303_16481/MeandersAndBenchmarks.lean) | `QMV.{IsIdeal,IsPIdeal,IsFilter,firstMeander}`, `QW.{IsIdeal,IsPIdeal,IsFilter,firstMeander}`, `qmv_isIdeal_of_isPIdeal`, `qmv_mem_mCap_of_mem_isPIdeal`, `qmv_isPIdeal_of_isIdeal_leftMV`, `qmv_firstMeander_eq_univ_of_isIdeal`, `qmv_isFilter_firstMeander_of_isIdeal`, `qmv_isIdeal_firstMeander_of_isFilter`, `qw_isIdeal_of_isPIdeal`, `qw_mem_cap_of_mem_isPIdeal`, `qw_firstMeander_eq_univ_of_isIdeal`, `qw_isFilter_firstMeander_of_isIdeal`, `qw_isIdeal_firstMeander_of_isFilter`, `closedSubmodule_euclideanFin2_firstMeander_and_pIdeal` |
