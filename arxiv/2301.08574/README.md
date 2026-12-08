# Poincaré–Birkhoff–Witt Basis of Quantum General Linear Superalgebra (`arXiv:2301.08574v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of A. V. Razumov's *"On Poincaré–Birkhoff–Witt basis of
quantum general linear superalgebra"* (`arXiv:2301.08574v1`). All statements and proofs are
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
`sorry`s and no custom axioms.

## Formalization Notes

All items below refer to the compiled LaTeX source `arXiv.tex`
of A. V. Razumov, *"On Poincaré-Birkhoff-Witt basis of quantum general linear superalgebra"*
(`arXiv:2301.08574v1`, submitted 2023-01-20). Every discrepancy holds under all standing assumptions
of the paper (`M, N ≥ 1`, `M ≠ N`, and generic deformation parameter `q = exp ħ`), and each has a
compiling formal counterexample on canonical carriers in [`ErrataExamples.lean`](Papers/arxiv_2301_08574/ErrataExamples.lean).

1. **Odd basis-index upper bound (`arXiv.tex`, Section 2, line 96)**
   - **Printed text**: `[v_i] = \oo, i = M + 1, ..., N`.
   - **Note**: For `M ≥ N` (for example `M = 3, N = 2`), the interval `M + 1 ≤ i ≤ N` is
     empty (`4 ≤ i ≤ 2`), omitting the odd basis vectors `v_{M+1}, ..., v_{M+N}` of `ℂ_{M|N}`. The
     intended upper bound is `M + N`.
   - **Formalization & counterexample**: [`Basic.lean`](Papers/arxiv_2301_08574/Basic.lean) defines `parityIdx M` on
     `Fin (M + N)` (`0` for `i < M`, `1` for `M ≤ i`); [`erratum_line96_upper_bound`](Papers/arxiv_2301_08574/ErrataExamples.lean)
     verifies for `M = 3, N = 2` that `3 + 1 ≤ i ≤ 2` is uninhabited while basis vector `v_3`
     (1-based `v_4`) lies in `superspaceGrading 3 2 1`.

2. **Lower summation limit in `\alpha_{ij}` (`arXiv.tex`, Section 2, line 137)**
   - **Printed text**: `\alpha_{ij} = \sum_{k=1}^{j-1} \alpha_k` for `1 ≤ i < j ≤ M + N`.
   - **Note**: When `i > 1`, starting the sum at `k = 1` instead of `k = i` produces
     `\alpha_{1j} ≠ \alpha_{ij}`. For `M = 2, N = 3`, `(i, j) = (2, 3)` (0-based `(1, 2)`),
     `\alpha_{2,3} = \alpha_2` whereas `\sum_{k=1}^{2} \alpha_k = \alpha_1 + \alpha_2`.
   - **Formalization & counterexample**: [`rootVec_eq_sum_simpleRoot`](Papers/arxiv_2301_08574/RootSystem.lean) proves the
     amended identity with lower bound `i ≤ k`; [`erratum_line137_root_sum`](Papers/arxiv_2301_08574/ErrataExamples.lean)
     disproves the printed `k = 1` sum for `M = 2, N = 3` at `(i, j) = (1, 2)`.

3. **Factor order in the `q`-supercommutator for negative roots (`arXiv.tex`, Section 3, line 186)**
   - **Printed text**: `\ldbr X, Y \rdbr = X Y - (-1)^{[X][Y]} q^{\bil{\alpha}{\beta}} Y X = X Y - (-1)^{[\alpha][\beta]} q^{\bil{\alpha}{\beta}} X Y`
     for `\alpha, \beta ≺ 0`.
   - **Note**: The rightmost expression prints `X Y` instead of `Y X` in the second term.
     For `M = 2, N = 3`, `ħ = 1`, `X = F_1` (0-based index `1`), and `Y = F_0` (0-based index `0`),
     the true `q`-supercommutator `⟦F_1, F_0⟧ = F_{0,2}` evaluates in `fundRep` to `\mathbb{E}_{2,0}`
     (with entry `1` at `(2, 0)`), whereas the printed formula `F_1 F_0 - q^{-1} F_1 F_0` evaluates
     in `fundRep` to `(1 - q^{-1}) \mathbb{E}_{2,0}`, whose `(2, 0)` entry is `1 - q^{-1} ≠ 1`.
   - **Formalization & counterexample**: [`qSupercommAt`](Papers/arxiv_2301_08574/Presentation.lean) implements the standard
     commutator `X * Y - coeff • (Y * X)`; [`erratum_line186_neg_comm`](Papers/arxiv_2301_08574/ErrataExamples.lean) refutes
     the printed rightmost formula on `(F_1, F_0)` in `U_q(gl_{2|3})`.

4. **Missing boundary `j = M` in the parity condition for `[E_{ij}] = \oz` (`arXiv.tex`, Section 4, line 255)**
   - **Printed text**: `[E_{ij}] = \oz` iff `j < M` or `i > M`.
   - **Note**: For `1 ≤ i < j = M`, both `v_i` and `v_j` are even (`[i] = [j] = \oz`), so
     `[E_{iM}] = \oz`, yet `j < M` and `i > M` both fail. The accurate condition is `j ≤ M` or
     `i > M` (consistent with `[E_{ij}] = \oo` iff `i ≤ M < j` on line 259).
   - **Formalization & counterexample**: [`rootParity_latticePosRoot_all`](Papers/arxiv_2301_08574/RootVectors.lean) proves
     `[E_{ij}] = [i] + [j]` unconditionally; [`erratum_line255_even_parity`](Papers/arxiv_2301_08574/ErrataExamples.lean)
     verifies for `M = 2, N = 3` and 0-based `(i, j) = (0, 1)` (1-based `(1, 2)`, `j = M`) that
     `E_{01}` is even while `¬(j + 1 < 2 ∨ 2 < i + 1)`.

5. **Proposition 4.1 right-hand sides (`arXiv.tex`, Section 4, line 272, Eq. (4.4))**
   - **Printed text**:
     `q^{\nu K_i} E_{jn} q^{-\nu K_i} = (q^\nu \delta_{ij} + q^{-\nu} \delta_{in}) E_{jn}` and
     `q^{\nu K_i} F_{jn} q^{-\nu K_i} = (q^{-\nu} \delta_{ij} + q^\nu \delta_{ik}) E_{jn}`.
   - **Note**: In the first equation, when `i ∉ {j, n}` the printed scalar coefficient
     `q^\nu \delta_{ij} + q^{-\nu} \delta_{in}` is `0` whereas the true conjugation scalar
     `q^{\nu (\delta_{ij} - \delta_{in})}` equals `1`. In the second equation, the RHS additionally
     prints `E_{jn}` instead of `F_{jn}` (and indexes `δ_{ik}` rather than `δ_{in}`).
   - **Formalization & counterexample**: [`prop4_1_e`](Papers/arxiv_2301_08574/RootVectors.lean) and
     [`prop4_1_f`](Papers/arxiv_2301_08574/RootVectors.lean) prove the amended identities `q^{\nu (\delta_{ij} - \delta_{in})} E_{jn}`
     and `q^{-\nu (\delta_{ij} - \delta_{in})} F_{jn}`; [`erratum_prop4_1_rhs`](Papers/arxiv_2301_08574/ErrataExamples.lean)
     refutes both printed equations for `M = 2, N = 3`, `ħ = 1`, `ν = 1`, `(j, n) = (0, 1)`.

6. **Parity typo in the nonvanishing square remark (`arXiv.tex`, Section 4, line 477)**
   - **Printed text**: *"In other words, if `[i] + [j] = \oo` then `E_{ij}^2 ≠ 0`."*
   - **Note**: The preceding sentences on line 477 establish `E_{ij}^2 ≠ 0` when
     `[i] + [j] = \oz` (even root vectors in `U_q(gl_M) × U_q(gl_N)`), whereas Proposition 4.6
     immediately following on lines 481–486 proves `E_{ij}^2 = 0` whenever `[i] + [j] = \oo`. Thus
     `\oo` is a print swap for `\oz` on line 477.
   - **Formalization & counterexample**: [`rootE_even_sq_ne_zero`](Papers/arxiv_2301_08574/TensorRep.lean) proves `E_{ij}^2 ≠ 0`
     under `[i] + [j] = 0` via the graded tensor-square representation `rhoSqRep`;
     [`erratum_line477_odd_sq`](Papers/arxiv_2301_08574/ErrataExamples.lean) exhibits `M = 2, N = 3`, `(i, j) = (0, 2)`
     satisfying `[0] + [2] = 1` with `E_{0,2}^2 = 0`.

7. **Negated signs on both right-hand sides of Proposition 4.12 (`arXiv.tex`, Section 4, lines 769–770)**
   - **Printed text**:
     `\ldbr E_{ij}, F_{mn} \rdbr = -(q_j - q_j^{-1}) q^{-d_m K_m + d_j K_j} F_{jn} E_{im}` and
     `\ldbr E_{mn}, F_{ij} \rdbr = (q_j - q_j^{-1}) F_{im} E_{jn} q^{d_m K_m - d_j K_j}`
     for `((i, j), (m, n)) ∈ \calC_{IV}`.
   - **Note**: In the proof of Proposition 4.12, line 781 correctly derives
     `\ldbr E_{ij}, F_{mn} \rdbr = (-1)^{[m]+[j]} (q_m - q_m^{-1}) q^{-h_{mj}} F_{jn} E_{im}`,
     where `h_{mj} = d_m K_m - d_j K_j`. By Eq. (3.4), `q_m - q_m^{-1} = d_m (q - q^{-1})`
     and `q_j - q_j^{-1} = d_j (q - q^{-1})`, so `(-1)^{[m]+[j]} (q_m - q_m^{-1}) = d_m d_j (q_m - q_m^{-1}) = +(q_j - q_j^{-1})`
     (without a minus sign), whereas `E_{ij} F_{mn}` and `E_{mn} F_{ij}` require opposite signs:
     `+(q_j - q_j^{-1}) q^{-h_{mj}} F_{jn} E_{im}` and
     `-(q_j - q_j^{-1}) F_{im} E_{jn} q^{h_{mj}}`. Both equations in lines 769–770 print the negated
     sign `-1`.
   - **Formalization & counterexample**: [`prop4_12_ef`](Papers/arxiv_2301_08574/MixedCommutation.lean) and
     [`prop4_12_fe`](Papers/arxiv_2301_08574/MixedCommutation.lean) prove the amended signs `+(q_j - q_j^{-1})` and
     `-(q_j - q_j^{-1})`; [`erratum_prop4_12_signs`](Papers/arxiv_2301_08574/ErrataExamples.lean) disproves both printed
     RHSs for `M = 2, N = 3`, `ħ = 1`, `(i, j, m, n) = (0, 2, 1, 3)` by evaluating at nonzero matrix
     entries `(0, 3), (1, 2)` and `(1, 2), (0, 3)` of `rhoSqRep` (note that `fundRep` annihilates
     both `F_{23} E_{01}` and `F_{01} E_{23}`, so a tensor representation is essential to distinguish
     the signs).

## Source & Attribution

- **Title**: *On Poincar\'e-Birkhoff-Witt basis of quantum general linear superalgebra*
- **Author(s)**: A. V. Razumov
- **Copyright**: Copyright © 2023 A. V. Razumov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08574 (`arXiv:2301.08574v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

- **Package modules**: [`Papers/arxiv_2301_08574/`](Papers/arxiv_2301_08574/) (exporting all modules in
  `namespace Papers.arxiv_2301_08574`).
- **What is proved**:
  - Sections 1–2 (`Basic.lean`, `RootSystem.lean`): complex powers `q^ν`, symmetric `q`-numbers
    `[ν]_q`, index parities `[i]` and signs `d_i = (-1)^{[i]}`, the `ZMod 2`-graded superspace
    `ℂ_{M|N}`, the Lie superalgebra `gl_{M|N}` (`glMN`) via `Superalgebra.prodGrading` and
    `LieSuperalgebra.ofGradedAlgebra` with matrix-unit basis `matUnitBasis`, the diagonal Cartan
    subalgebra `TauCeti.diagonalCartan ℂ (Fin (M + N))`, dual basis `(Ξ_i)`, root vectors
    `α_{ij} = Ξ_i - Ξ_j`, simple/positive root sets, strict partial order `≺`, and symmetric
    nondegenerate bilinear form `(· | ·)` satisfying equations `(2.1)`–`(2.2)`.
  - Section 3 (`FreeAlgebraGrading.lean`, `Presentation.lean`, `SerreRelations.lean`): root lattice
    `Q = ℤ^{M+N-1}`, `q`-supercommutator `⟦X, Y⟧`, defining presentation `UqGlMN ħ M N` as a
    `RingQuot` of `FreeAlgebra ℂ (UqGen M N)` by `(3.1)`–`(3.7)`, induced `Q`-grading and
    `ZMod 2`-supergrading, universal property (`lift`/`hom_ext`/`uqGlMN_induction`), and full
    equivalence of the Serre relations `(3.4)`–`(3.6)` with `(3.8)`–`(3.10)`.
  - Section 4 (`RootVectors.lean`, `ElementaryBranches.lean`, `SameTypeRelations.lean`,
    `MixedCommutation.lean`, `PbwOrdering.lean`): Jimbo-style Cartan–Weyl generators `E_{ij}, F_{ij}`,
    the six-branch Table 1 partition `C_I`–`C_{VI}`, Propositions 4.1–4.12 (including the
    odd-root square vanishing `E_{ij}^2 = 0`, `F_{ij}^2 = 0` in Proposition 4.6 and the repaired
    `C_{IV}` signs in Proposition 4.12), and the PBW ordering spanning theorem showing that the
    lexicographically ordered (and odd-square-free) monomials
    `F_{i_1 j_1} ⋯ F_{i_r j_r} q^X E_{m_1 n_1} ⋯ E_{m_s n_s}` `(4.3)` span `U_q(gl_{M|N})` over
    `ℂ` at any generic parameter `q = exp ħ`.
  - Representations, non-vacuity, and formalization notes disproofs (`FundamentalRep.lean`,
    `GradedTensorSquare.lean`, `TensorRep.lean`, `ErrataExamples.lean`): the fundamental vector
    representation `fundRep` on `ℂ_{M|N}` proving nontriviality of `U_q(gl_{M|N})` (`1 ≤ M + N`)
    and `ℂ`-linear independence of `{E_{ij}, F_{ij} | i < j}`, the graded tensor-square
    representation `rhoSqRep` on `ℂ_{M|N} ⊗ ℂ_{M|N}` proving `E_{ij}^2 ≠ 0` for all even positive
    roots (`[i] + [j] = 0`), non-vacuity witnesses for `U_q(gl_{2|3})` and `U_q(gl_{3|2})`, and
    explicit counterexamples for the seven compiled-source discrepancies recorded in
    `## Formalization Notes`.
- **Scope note on full PBW linear independence**: Consistent with Section 4 of the preprint
  (`arXiv.tex` lines 265–266: *"In the present paper we only show that any monomial can be written
  as a finite sum of monomials of the form (4.3)"*), the source paper itself defers linear
  independence of all ordered monomials `(4.3)` to Yamane's method and only proves the spanning
  theorem; linear independence of the single Cartan–Weyl root vectors `{E_{ij}, F_{ij}}` stated at
  line 261 is proved via `fundRep`.

## Module Map

| Module | Source section(s) | Main contents |
|:--- |:--- |:--- |
| [`Basic.lean`](Papers/arxiv_2301_08574/Basic.lean) | §§1–2 | `qPow`, `qNum`, `qParam`, `parityIdx`, `dIdx`, `ℂ_{M\|N}`, `glMN`, `matUnitBasis`, Cartan `k`, `dualBasis`, `rootVec` |
| [`RootSystem.lean`](Papers/arxiv_2301_08574/RootSystem.lean) | §2 | `simpleRoot`, `posRoots`, `simpleRoots`, `rootSystem`, `ltWeight`, `bilinForm`, `(2.1)`–`(2.2)` |
| [`FreeAlgebraGrading.lean`](Papers/arxiv_2301_08574/FreeAlgebraGrading.lean) | §§2–3 | Root lattice `Q`, `rootBilin`, `rootParity`, `rootLt`, `FreeAlgebra` `Q`-grading |
| [`Presentation.lean`](Papers/arxiv_2301_08574/Presentation.lean) | §3 | `cartanCoroot`, `qSupercommAt`, `UqRel`, `UqGlMN`, `lift`, `hom_ext`, `uqGlMN_induction`, gradings |
| [`SerreRelations.lean`](Papers/arxiv_2301_08574/SerreRelations.lean) | §3 | Equivalence of `(3.4)`–`(3.6)` and `(3.8)`–`(3.10)` |
| [`RootVectors.lean`](Papers/arxiv_2301_08574/RootVectors.lean) | §4 (`(4.1)`–`(4.2)`, Prop. 4.1) | `rootE`, `rootF`, `Q`-/`ZMod 2`-grades, explicit steps, amended Proposition 4.1 |
| [`ElementaryBranches.lean`](Papers/arxiv_2301_08574/ElementaryBranches.lean) | §4 (Table 1, Props. 4.2, 4.3, 4.8) | Lexicographic `pairLt`, branches `BranchI`–`BranchVI`, Propositions 4.2, 4.3, 4.8 |
| [`SameTypeRelations.lean`](Papers/arxiv_2301_08574/SameTypeRelations.lean) | §4 (Props. 4.4–4.7) | `C_{II}`, `C_I`/`C_{III}`, higher Serre `(4.8)`–`(4.9)`, Prop. 4.6, Prop. 4.7 |
| [`MixedCommutation.lean`](Papers/arxiv_2301_08574/MixedCommutation.lean) | §4 (Props. 4.9–4.12) | `C_{II}`, `C_I`/`C_{III}`, `E_{ij}`/`F_{ij}` relation, amended Proposition 4.12 |
| [`PbwOrdering.lean`](Papers/arxiv_2301_08574/PbwOrdering.lean) | §4 (`(4.3)`, line 786) | `PosRootIdx`, ordered & odd-square-free monomials, `pbw_span_eq_top`, `pbw_oddSquareFree_span_eq_top` |
| [`FundamentalRep.lean`](Papers/arxiv_2301_08574/FundamentalRep.lean) | §4 (line 261) | `fundRep`, `nontrivial_uqGlMN`, `linearIndependent_rootE_rootF` |
| [`GradedTensorSquare.lean`](Papers/arxiv_2301_08574/GradedTensorSquare.lean) | §§3–4 | `gradedKron`, `superTensorToMatrix` bridge to `SuperTensorProduct`, tensor-square Serre helpers |
| [`TensorRep.lean`](Papers/arxiv_2301_08574/TensorRep.lean) | §§3–4 (line 477) | `rhoSqRep`, `rhoSqRep_rootE_sq_diag`, `rootE_even_sq_ne_zero`, `eGen_even_sq_ne_zero` |
| [`ErrataExamples.lean`](Papers/arxiv_2301_08574/ErrataExamples.lean) | §§2–4 (formalization notes & witnesses) | Non-vacuity witnesses (`U_q(gl_{2\|3})`, `U_q(gl_{3\|2})`) and 7 formalization notes counterexamples |
