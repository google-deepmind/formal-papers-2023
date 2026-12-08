# A binary invariant of matrix mutation (`arXiv:2311.03601v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing Roger Casals, *A binary invariant of matrix mutation* (`arXiv:2311.03601v1`, `v1`, submitted `2023-11-06`, compiled source `main.tex`).

### 1. Closed-Form Formula for $t_{ii}$ in Lemma 2.2

- **Source location**: `arXiv:2311.03601v1`, Section 2.1, `\label{lem:3}` (`main.tex:612–657`).
- **Printed statement**: Defining $\tau_{ii}$ as the $i$-th diagonal entry of $M_k \mathfrak{S}(B) M_k^t - \mathfrak{S}(\mu_k(B))$, the statement writes $\tau_{ii} = 2 t_{ii}$ where (`main.tex:616–620`):
  - $t_{ii} := (b_{ik} + \max(0, b_{ik})) \max(0, b_{ik})$ for $i < k$,
  - $t_{ii} := 0$ for $i = k$,
  - $t_{ii} := (b_{ik} + \max(0, -b_{ik})) \max(0, -b_{ik})$ for $i > k$,
  and concludes $t_{ii} \equiv 0 \pmod 2$ and $\tau_{ii} \equiv 0 \pmod 4$.
- **Note**: For a general skew-symmetric matrix $B$, the printed closed forms for both $i < k$ and $i > k$ disagree with the actual diagonal entries of $M_k V(B) M_k^t - V(\mu_k(B))$:
  - When $i < k$, $V(B)_{ik} = b_{ik}$ and $V(B)_{ki} = 0$, so $(V(B) M_k^t)_{ii} = 1 + b_{ik} \max(0, -b_{ik})$ and $(V(B) M_k^t)_{ki} = \max(0, -b_{ik})$. Consequently,
    $$(M_k V(B) M_k^t)_{ii} = 1 + b_{ik} \max(0, -b_{ik}) + \max(0, -b_{ik})^2 = 1$$
    for every sign of $b_{ik}$, yielding $t_{ii} = 0$ identically for $i \le k$ (rather than $2 b_{ik}^2$ when $b_{ik} > 0$).
  - When $i > k$, $V(B)_{ik} = 0$ and $V(B)_{ki} = b_{ki} = -b_{ik}$, so $(V(B) M_k^t)_{ii} = 1$ and $(V(B) M_k^t)_{ki} = -b_{ik} + \max(0, -b_{ik})$. Consequently,
    $$(M_k V(B) M_k^t)_{ii} = 1 + (-b_{ik} + \max(0, -b_{ik})) \max(0, -b_{ik}) = 1 + 2 \max(0, -b_{ik})^2,$$
    giving $t_{ii} = 2 \max(0, -b_{ik})^2$ (which equals $2 b_{ik}^2$ when $b_{ik} < 0$, whereas the printed formula evaluates to $0$).
  - In the proof (`main.tex:628, 633, 635, 637, 642, 644`), the calculation of $A_{ii} = (V(B) M_k^t)_{ii}$ for $i < k$ used $\max(0, b_{ik})$ instead of $\max(0, -b_{ik})$, and the expression $A_{ki} = \max(0, -b_{ik})$ omitted the $V(B)_{ki}$ contribution (nonzero when $k < i$, i.e. $i > k$).
- **Formalized counterexamples (`Papers/arxiv_2311_03601/Invariance.lean`)**:
  - `not_lem3_paper_formula_lt`: for $B = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$ at $k = 1, i = 0$, the actual difference $\tau_{00}$ is $0$ whereas $2((b_{01} + \max(0, b_{01}))\max(0, b_{01})) = 4$.
  - `not_lem3_paper_formula_gt`: for the same $B$ at $k = 0, i = 1$, the actual difference $\tau_{11}$ is $4$ whereas $2((b_{10} + \max(0, -b_{10}))\max(0, -b_{10})) = 0$.
- **Amended formalization (`Papers/arxiv_2311_03601/Invariance.lean`)**:
  - `quasiCartanCompanion_mutated_diag_diff` proves the exact identity $\tau_{ii} = 2 t_{ii}$ with $t_{ii} = 0$ for $i \le k$ and $t_{ii} = 2 \max(0, -B_{ik})^2$ for $i > k$.
  - `two_dvd_quasiCartanCompanion_mutated_diag_half` and `four_dvd_quasiCartanCompanion_mutated_diag_diff` establish the lemma's target parity conclusions $2 \mid t_{ii}$ and $4 \mid \tau_{ii}$ unconditionally, so all downstream proofs of `lem:perm_invariance` and `thm:main` hold intact.

### 2. Sign of $pqr$ in the Rank-$3$ Markov Constant

- **Source location**: `arXiv:2311.03601v1`, Section 3.3, `\label{sssec:compare_Markov}` (`main.tex:841–849`).
- **Printed statement**: Writing a $3 \times 3$ skew-symmetric matrix as
  $$B = \begin{pmatrix} 0 & p & q \\ -p & 0 & r \\ -q & -r & 0 \end{pmatrix}$$
  and $C(p, q, r) := p^2 + q^2 + r^2 - pqr$, `main.tex:847` defines $C(B) := C(p, q, -r) = p^2 + q^2 + r^2 + pqr$ if the quiver $Q(B)$ is acyclic and $C(B) := C(p, q, r) = p^2 + q^2 + r^2 - pqr$ if $Q(B)$ contains a cycle, and states that $C(B)$ is a mutation invariant satisfying $\delta(B) \equiv 2 \cdot C(B) \pmod 4$.
- **Note**: The cited references `[ABB08, FT19]` state the Markov constant in terms of the unsigned edge weights $(|p|, |q|, |r|)$ (so the cubic term is $+|pqr|$ in the acyclic case and $-|pqr|$ in the cyclic case). Using signed entries $(p, q, r)$ directly (`paperMarkovInvariant`) fails both mutation invariance and simultaneous row/column permutation invariance whenever $pqr$ changes sign.
- **Formalized counterexamples (`Papers/arxiv_2311_03601/MarkovAndArf.lean`)**:
  - `not_paperMarkovInvariant_mutate_markovExchangeMatrix`: on the standard $3 \times 3$ cyclic Markov quiver `TauCeti.markovExchangeMatrix` ($p = 2, q = -2, r = 2$, $pqr = -8$), `paperMarkovInvariant` equals $20$, whereas mutating at vertex $0$ yields `-TauCeti.markovExchangeMatrix` (also cyclic, with $pqr = +8$), where `paperMarkovInvariant` equals $4$.
  - `not_paperMarkovInvariant_perm_rankThree`: on the acyclic matrix `rankThreeMatrix 2 2 2` ($p = q = r = 2$), `paperMarkovInvariant` equals $20$, whereas conjugating by the transposition swapping indices $0$ and $2$ yields `rankThreeMatrix (-2) (-2) (-2)` (still acyclic, with $pqr = -8$), where `paperMarkovInvariant` equals $4$.
- **Amended formalization (`Papers/arxiv_2311_03601/MarkovAndArf.lean`)**:
  - `markovConstant` defines $C(B) := b_{01}^2 + b_{02}^2 + b_{12}^2 + |b_{01} b_{02} b_{12}|$ when $Q(B)$ is acyclic and $b_{01}^2 + b_{02}^2 + b_{12}^2 - |b_{01} b_{02} b_{12}|$ when $Q(B)$ contains a directed cycle.
  - `markovConstant_permCongr`, `markovConstant_matrixMutate`, and `markovConstant_eq_of_mutationEquiv` prove full permutation and mutation invariance, and `deltaInvariant_eq_two_mul_markovConstant` proves $\delta(B) \equiv 2 \cdot C(B) \pmod 4$ unconditionally.

## Source & Attribution

- **Title**: *A binary invariant of matrix mutation*
- **Author(s)**: Roger Casals
- **Copyright**: Copyright © 2023 Roger Casals (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03601 (`arXiv:2311.03601v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory formalizes Roger Casals's preprint *A binary invariant of matrix mutation* (`arXiv:2311.03601v1`, `v1`, submitted `2023-11-06`, compiled source `main.tex` lines 1–1016).

- **Compiled-source coverage**: Every compiled mathematical definition, lemma, proposition, theorem, remark, and explicit matrix example in `main.tex` up to `\end{document}` is formalized. Two minor source formula discrepancies are documented in `## Formalization Notes` together with formal counterexamples and amended theorems.
- **Excluded draft / script material**: In accordance with compiled LaTeX semantics, the three `\begin{comment}...\end{comment}` blocks in `main.tex` (lines 563–593, 807–839, and 996–1008) are excluded from formalization. The SageMath 9.0 Python listing `Non_MutationEquivalent_but_congruent` in Section 4 (`main.tex:961–992`) is non-theorem generator code and is not formalized as a Lean program, while all explicit matrices it illustrates (`n = 5`, `n = 9`, `n = 13`) are verified in Lean.

## Module Map

| Module | Paper Source (`main.tex`) | Contents & Principal Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2311_03601/`](Papers/arxiv_2311_03601/) | Top-level export | Umbrella module exporting all seven formalization modules |
| [`Defs.lean`](Papers/arxiv_2311_03601/Defs.lean) | Section 1 | Replicating matrices (`repJ`, `repE`, `replicatingMatrix`), mutation (`matrixMutate`, `matrixMutate_eq_matrixMutation`, `matrixMutate_matrixMutate`, `matrixMutate_fin_two`, `exists_matrixMutate_ne`, `exists_matrixMutate_comm_ne`), `MutationEquiv`, `CongruentOverZ`, `MutationEquiv.congruentOverZ`, `unipotentCompanion`, `quasiCartanCompanion`, `isQuasiCartanCompanion_quasiCartanCompanion`, `deltaInvariant`, `deltaInvariant_odd`, `deltaInvariant_even`, `deltaInvariant_mod_four_zero`, `deltaInvariant_mod_four_two`, `deltaInvariant_neg` |
| [`Invariance.lean`](Papers/arxiv_2311_03601/Invariance.lean) | Section 1 (`sec:intro`), Section 2 (`sec:invariance`, `lem:1`, `lem:3`, `lem:2`, `lem:perm1`, `lem:perm_invariance`, `thm:main`) | Congruence and mutation invariance of determinant, rational rank, Smith normal form invariant factors, and column entry gcds (`colEntryGcd*`); `isSymm_sub_of_sub_transpose_eq`; repaired `quasiCartanCompanion_mutated_diag_diff` (+ `not_lem3_paper_formula_lt`/`gt`); `trace_mul_zmod_two_eq_zero`, `det_add_two_mul_zmod_four`, `det_add_two_elementary_symm_zmod_four`; `simpleSwapPermMatrix_quasiCartanCompanion_sub`, `deltaInvariant_permCongr`, `deltaInvariant_eq_of_mutationEquiv`, `isMutationInvariant_of_symmetric_perturbation`, `not_snf_mod_four_perturbation_invariant` |
| [`FiveByFiveExample.lean`](Papers/arxiv_2311_03601/FiveByFiveExample.lean) | Section 3.1 | Explicit $5 \times 5$ congruent pair `exB5`, `exB5'`, `exX5` sharing determinant `0`, rational rank `4`, Smith normal form `(1, 1, 1, 1, 0)`, and column gcds `(1, 1, 1, 1, 1)`, distinguished by `deltaInvariant exB5 = 0` vs `deltaInvariant exB5' = 2` (`not_mutationEquiv_exB5_exB5'`) |
| [`OddSizeCounterexamples.lean`](Papers/arxiv_2311_03601/OddSizeCounterexamples.lean) | Section 1, Section 3.2 | Infinite family `linearA n`, `shearX n` showing `deltaInvariant` distinguishes congruent odd-size skew-symmetric matrices for every odd $n \ge 3$ (`prop_not_cong`) |
| [`MarkovAndArf.lean`](Papers/arxiv_2311_03601/MarkovAndArf.lean) | Sections 3.3–3.4 | Rank-$3$ Markov constant comparison (`rankThreeMatrix`, `paperMarkovInvariant` counterexamples, repaired `markovConstant` invariance and `deltaInvariant_eq_two_mul_markovConstant`); Section 3.4 Arf refinement comparison on $5 \times 5$ rank-$4$ subspaces (`HasArfQuadraticRefinement`, `unique_hasArfQuadraticRefinement`, `arfExB_arfExB'_arf_eq_one_delta_ne`) |
| [`PlabicAndReddening.lean`](Papers/arxiv_2311_03601/PlabicAndReddening.lean) | Section 3.5 & Remark | Positive-braid plabic fence matrix `plabicFenceMatrix`, agreement with `w.integralSeifertMatrix` (`plabicFenceMatrix_eq_transpose_sub`), `deltaInvariant_plabicFenceMatrix_eq_eval₂_neg_one_alexanderMatrix`, Levine–Robertello Arf dichotomy (`trefoil_vs_torus_two_seven_plabic_same_delta_diff_arf`), and reddening sequences (`hasMaximalGreenSeq_linearA`, `not_hasReddeningSeq_markovExchangeMatrix`, `reddeningSeq_vs_deltaInvariant`) |
| [`AppendixExamples.lean`](Papers/arxiv_2311_03601/AppendixExamples.lean) | Section 4 | Explicit $9 \times 9$ (`exB9`, `exX9`) and $13 \times 13$ (`exB13`, `exX13`) congruent non-mutation-equivalent matrix pairs |
