# Qubits as Hypermatrices and Entanglement (`arXiv:2312.06944v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Isaac Dobes and Naihuan Jing, *"Qubits as Hypermatrices and Entanglement"* (`arXiv:2312.06944v3`, DOI: `10.1088/1402-4896/ad3989`, *Phys. Scr.* 99 (2024) 055110).

## Formalization Notes

The notes below record two mathematical discrepancies identified during the formalization of Isaac Dobes and Naihuan Jing, *"Qubits as Hypermatrices and Entanglement"* (`arXiv:2312.06944v3`, DOI: `10.1088/1402-4896/ad3989`), together with compiling Lean 4 counterexamples and sharp amended theorems in [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean).

---

### 1. Mode-Permutation LU Invariance for $n \ge 3$ Qubits (Section 3, Theorem 3.2, lines 211–228)

- **Source location**: Section 3, Theorem 3.2 (lines 211–228) of `main.tex` (`arXiv:2312.06944v3`).
- **Source statement**: For any pure $n$-qubit state $\psi$ and any permutation $\pi \in S_n$, $\widehat{\psi}$ and $\widehat{\psi}^{\pi}$ are LU equivalent (related by $(U_1, \dots, U_n) \in SU(2)^n$).
- **Note**: In the proof (lines 217–227), substituting the HOSVD $\widehat{\psi} = (V_1, \dots, V_n) * \Sigma$ into the entrywise definition $(\widehat{\psi}^{\pi})_{i_1 \dots i_n} = \widehat{\psi}_{i_{\pi(1)} \dots i_{\pi(n)}}$ yields
  $$(\widehat{\psi}^{\pi})_{i_1 \dots i_n} = \sum_{j_1, \dots, j_n = 1}^{2} (V_1)_{(i_{\pi(1)} + 1), j_1} \cdots (V_n)_{(i_{\pi(n)} + 1), j_n} \Sigma_{j_1 \dots j_n}.$$
  First, the proof in line 221 writes $(V_k)_{\pi(i_k + 1), j_k}$ and treats $\pi \in S_n$ in line 225 as if it permuted the two row indices $\{1, 2\}$ of each $2 \times 2$ matrix $V_k$ via a $2 \times 2$ permutation matrix $P_k$, whereas $\pi \in S_n$ permutes the $n$ mode positions $\{1, \dots, n\}$ rather than the two local basis labels $\{0, 1\}$. Second, reindexing both the mode product $k \mapsto \pi^{-1}(k)$ and the dummy summation indices $(j_1, \dots, j_n) \mapsto (j_{\pi(1)}, \dots, j_{\pi(n)})$ gives
  $$(\widehat{\psi}^{\pi})_{i_1 \dots i_n} = \sum_{j_1, \dots, j_n = 1}^{2} (V_{\pi^{-1}(1)})_{(i_1 + 1), j_1} \cdots (V_{\pi^{-1}(n)})_{(i_n + 1), j_n} \Sigma_{j_{\pi(1)} \dots j_{\pi(n)}},$$
  so the HOSVD of $\widehat{\psi}^{\pi}$ is $(V_{\pi^{-1}(1)}, \dots, V_{\pi^{-1}(n)}) * \Sigma^{\pi}$ with permuted core tensor $\Sigma^{\pi}$ rather than $(P_1 V_1, \dots, P_n V_n) * \Sigma$. When $n \ge 3$, $\Sigma^{\pi}$ need not equal $\Sigma$ and need not have the same $k$-mode singular values: if qubit $0$ is unentangled with qubits $1$ and $2$ (which share a maximally entangled Bell state), then swapping modes $0$ and $1$ changes the $0$-mode singular values from $(1, 0)$ to $(1/\sqrt{2}, 1/\sqrt{2})$.
- **Lean counterexample**:
  - `Papers.arxiv_2312_06944.counterexampleStateThree`: the normalized pure $3$-qubit state $|\psi\rangle = \frac{1}{\sqrt{2}}(|000\rangle + |011\rangle)$ (`isPureQubitState_counterexampleStateThree`, with `isPureQubitState_permute` confirming purity of the permuted state).
  - `Papers.arxiv_2312_06944.not_areLUEquivalentHypermatrices_permute_counterexample` and `Papers.arxiv_2312_06944.not_areLUEquivalentStates_permute_counterexample`: prove that for $\pi = (0\,1)$ (`Equiv.swap 0 1`), $\widehat{\psi}$ and $\widehat{\psi}^{\pi}$ are not LU equivalent (their $0$-mode unfolding Gram matrices have determinants $0$ and $1/4$, respectively).
- **Sharp amended statements in Lean**:
  1. **General HOSVD equivariance** (`isHOSVD_piTranspose` in [`Hyperdeterminant.lean`](Papers/arxiv_2312_06944/Hyperdeterminant.lean) and `isHOSVD_permute_of_isHOSVD` in [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean)): if $(V, \Sigma)$ is an HOSVD of $H$, then $(k \mapsto V_{\pi^{-1}(k)}, \Sigma^{\pi})$ is an HOSVD of $H^{\pi}$.
  2. **Core-invariance criterion** (`areLUEquivalentHypermatrices_permute_of_core_invariant` and `areLUEquivalentStates_permute_of_core_invariant` in [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean)): if $H$ admits an HOSVD $(V, \Sigma)$ satisfying $\Sigma^{\pi} = \Sigma$, then $H$ and $H^{\pi}$ are LU equivalent under $SU(2)^n$.
  3. **Low-order unconditional case** (`areLUEquivalentHypermatrices_permute_of_le_two` and `areLUEquivalentStates_permute_of_le_two` in [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean)): for $n \le 2$, every hypermatrix $H$ (and every $n$-qubit state $\psi$) is unconditionally LU equivalent to $H^{\pi}$ (and $\psi^{\pi}$) for every $\pi \in S_n$.

---

### 2. Three-Qubit Cycle in Example 3.1 (Section 3, Example 3.1, lines 252–270)

- **Source location**: Section 3, Example 3.1 (lines 252–270) of `main.tex` (`arXiv:2312.06944v3`).
- **Source statement**: For $|\psi\rangle = \frac{1}{2}|000\rangle - \frac{1}{2}|100\rangle + \frac{1}{\sqrt{2}}|101\rangle$ and $\pi_2 = (132)$, the state $|\psi\rangle^{\pi_2} = \frac{1}{2}|000\rangle - \frac{1}{2}|010\rangle + \frac{1}{\sqrt{2}}|110\rangle$ has the same core tensor $\Sigma$ as $\widehat{\psi}$ and is LU equivalent to $|\psi\rangle$.
- **Note**: In $|\psi\rangle$, the middle qubit ($0$-indexed mode $1$) is unentangled in state $|0\rangle$ (with $1$-mode singular values $(1, 0)$), whereas qubits $0$ and $2$ are entangled ($0$-mode and $2$-mode singular values $\frac{\sqrt{2 \pm \sqrt{2}}}{2}$, Gram determinant $1/8$). Applying the $3$-cycle $\pi_2$ moves the unentangled $|0\rangle$ qubit into mode $2$, so the $2$-mode unfolding Gram determinant of $\widehat{\psi}^{\pi_2}$ is $0 \ne 1/8$. Consequently, $\widehat{\psi}^{\pi_2}$ does not share the same HOSVD core tensor as $\widehat{\psi}$, and $|\psi\rangle^{\pi_2}$ is not LU equivalent to $|\psi\rangle$ (whereas the transposition $\pi_1 = (13)$ exchanges the two entangled qubits $0$ and $2$ and preserves LU equivalence).
- **Lean formalization**:
  - `Papers.arxiv_2312_06944.examplePsi_swap02_eq` and `Papers.arxiv_2312_06944.examplePsi_cycle_eq` in [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean) verify the explicit computational-basis expansions of $|\psi\rangle^{\pi_1}$ and $|\psi\rangle^{\pi_2}$.
  - `Papers.arxiv_2312_06944.not_exists_shared_core_examplePsi_cycle` proves that $\widehat{\psi}$ and $\widehat{\psi}^{\pi_2}$ do not share any HOSVD core tensor $\Sigma$.
  - `Papers.arxiv_2312_06944.not_areLUEquivalentStates_examplePsi_cycle` proves $\neg \mathrm{AreLUEquivalentStates}\,\psi\,\psi^{\pi_2}$.
  - `Papers.arxiv_2312_06944.areLUEquivalentStates_examplePsi_swap02` and `Papers.arxiv_2312_06944.not_areLUEquivalentStates_examplePsi_examplePhi` confirm the remaining two claims of Example 3.1 ($\psi$ is LU equivalent to $\psi^{\pi_1}$ for $\pi_1 = (13)$, and not LU equivalent to $\varphi$).

## Source & Attribution

- **Title**: *Qubits as Hypermatrices and Entanglement*
- **Author(s)**: Isaac Dobes, Naihuan Jing
- **Copyright**: Copyright © 2023 Isaac Dobes, Naihuan Jing (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06944 (`arXiv:2312.06944v3`); DOI: https://doi.org/10.1088/1402-4896/ad3989; Phys. Scr. 99 (2024) 055110 (11pp)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizations are proved in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms:

- **Reusable HOSVD infrastructure**: `PaperLib.LinearAlgebra.HigherOrderSVD.Basic` (`PaperLib/LinearAlgebra/HigherOrderSVD/Basic.lean`) develops mode slices, all-orthogonality, mode ordering, constructive existence of the higher-order singular value decomposition (`Matrix.exists_isHOSVD`), singular-value uniqueness (`Matrix.modeSliceNorm_eq_of_isHOSVD`), all-mode unitary invariance (`Matrix.isHOSVD_multilinearContract_unitary`), and mode-permutation equivariance (`Matrix.isHOSVD_permuteModes`).
- **Paper formalization**: `Papers.arxiv_2312_06944` (`Papers/arxiv_2312_06944/`) formalizes all definitions, propositions, lemmas, theorems, corollaries, and examples in Sections 2–4 of `arXiv:2312.06944v3`. For two claims in Section 3 regarding $\pi$-transposes on $n \ge 3$ qubits, explicit counterexamples and sharp amended theorems are proved and documented in `## Formalization Notes`.

## Section-to-Module Map

| Source section (`arXiv:2312.06944v3`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 2: Preliminaries (HOSVD) | `PaperLib.LinearAlgebra.HigherOrderSVD.Basic` | `Matrix.IsAllOrthogonal`, `Matrix.IsModeOrdered`, `Matrix.IsHOSVD`, `Matrix.exists_isHOSVD`, `Matrix.modeSliceNorm_eq_of_isHOSVD`, `Matrix.isHOSVD_multilinearContract_unitary`, `Matrix.isHOSVD_permuteModes` |
| Section 2: Preliminaries (Cuboid hypermatrices, $\pi$-transpose, $\mathrm{hdet}$, Prop. 2.1) | [`Hyperdeterminant.lean`](Papers/arxiv_2312_06944/Hyperdeterminant.lean) | `CuboidHypermatrix`, `piTranspose`, `isHOSVD_piTranspose`, `combinatorialHyperdet`, `combinatorialHyperdetEven`, `combinatorialHyperdet_eq_zero_of_odd`, `combinatorialHyperdet_multilinearContract_specialLinear`, `combinatorialHyperdet_piTranspose` |
| Section 3: Qubits and Hypermatrices (Lemma 3.1, Thm. 3.2 counterexample & repairs, Ex. 3.1) | [`QubitHypermatrix.lean`](Papers/arxiv_2312_06944/QubitHypermatrix.lean) | `QubitStateSpace`, `IsPureQubitState`, `isPureQubitState_permute`, `lexEquiv`, `ketLexEquiv`, `toHypermatrix`, `AreLUEquivalentStates`, `areLUEquivalentStates_iff_areLUEquivalentHypermatrices`, `areLUEquivalentStates_of_shared_core`, `counterexampleStateThree`, `not_areLUEquivalentStates_permute_counterexample`, `isHOSVD_permute_of_isHOSVD`, `areLUEquivalentStates_permute_of_core_invariant`, `areLUEquivalentStates_permute_of_le_two`, `examplePsi`, `examplePhi`, `examplePsi_swap02_eq`, `examplePsi_cycle_eq`, `not_areLUEquivalentStates_examplePsi_examplePhi`, `areLUEquivalentStates_examplePsi_swap02`, `not_exists_shared_core_examplePsi_cycle`, `not_areLUEquivalentStates_examplePsi_cycle` |
| Section 4: Hyperdeterminants and $n$-Tangles (Ex. 4.1, Fact 1, Lem. 4.1, Props. 4.2 & 4.4, Cor. 4.3, Fact 2, Thm. 4.5, Cor. 4.6, SLOCC/LU invariance) | [`NTangle.lean`](Papers/arxiv_2312_06944/NTangle.lean) | `pauliYTensorPow`, `spinFlipKet`, `nTangle`, `entMatrix`, `dotProduct_ketLexEquiv_entMatrix_mulVec`, `entMatrix_unique_symm`, `combinatorialHyperdet_two_qubit`, `entMatrix_one_eq`, `combinatorialHyperdet_four_qubit`, `lexEquiv_single_rev`, `parityPrefixWord_two_pow_succ`, `isPNWord_parityPrefixWord_two_pow`, `entSignWord_succ`, `two_smul_entMatrix_antiDiag_eq_entSignWord`, `two_smul_entMatrix_props`, `kronecker_pauliY_two_antiDiag`, `pauliYSignWord_succ`, `pauliYTensorPow_antiDiag_eq_pauliYSignWord`, `entMatrix_eq_pauliYTensorPow`, `nTangle_eq_four_mul_norm_sq_combinatorialHyperdet`, `nTangle_slocc_invariant`, `nTangle_eq_of_areLUEquivalentStates`, `bellTwoQubit`, `ghzFourQubit` |
| Formalization notes & adjusted formulations | `## Formalization Notes` | Counterexamples and amended statements for Section 3 (Theorem 3.2 and Example 3.1) |

## Verification

From the repository root:

```bash
lake build PaperLib.LinearAlgebra.HigherOrderSVD.Basic Papers.arxiv_2312_06944
lake exe runLinter --no-build PaperLib.LinearAlgebra.HigherOrderSVD.Basic Papers.arxiv_2312_06944
lake exe module-system PaperLib.LinearAlgebra.HigherOrderSVD.Basic Papers.arxiv_2312_06944
lake exe axioms --module PaperLib.LinearAlgebra.HigherOrderSVD.Basic
lake exe axioms --module Papers.arxiv_2312_06944
```
