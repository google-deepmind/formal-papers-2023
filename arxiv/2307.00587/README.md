# Formalization of `arXiv:2307.00587`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tamar Friedmann, Phil Hanlon, and Michelle L. Wachs, *A New Presentation for Specht Modules with Distinct Parts*, *The Electronic Journal of Combinatorics* (2024), DOI `10.37236/12554`, `arXiv:2307.00587`.

> **Note on refuted claims**: Two claims in Section 2 of `arXiv:2307.00587` — the converse direction of Theorem 2.1 (`main.tex:392`) and the adjacent-column direct-sum equivalence (`main.tex:396`) — are false over every characteristic-zero field (witnessed by $\lambda = (3, 2) \vdash 5$) and have been formally disproved under standard Lean axioms; see [Formalization Notes](#formalization-notes). All sound theorems, lemmas, corollaries, and remarks of the paper (including Theorem 1.1, the forward direction of Theorem 2.1, Lemma 2.2, Theorem 2.3, Lemma 2.4, Theorem 2.5, Remark 2.6, Corollaries 2.7–2.8, and the Final Remarks) are formally proved under standard Lean axioms.

## Source & Attribution

- **Title**: *A New Presentation for Specht Modules with Distinct Parts*
- **Author(s)**: Tamar Friedmann, Phil Hanlon, Michelle L. Wachs
- **Copyright**: Copyright © 2023 Tamar Friedmann, Phil Hanlon, Michelle L. Wachs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00587 (`arXiv:2307.00587v3`); DOI: https://doi.org/10.37236/12554; The Electronic Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) below are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: All definitions, lemmas, propositions, theorems, corollaries, and remarks of `main.tex` are formalized over arbitrary characteristic-zero fields `k` (specializing to $\mathbb{C}$), with the two false Section 2 claims formally refuted as described below.

## Module Map

- `Papers/arxiv_2307_00587/`: root re-export module for the formalization.
- `Papers/arxiv_2307_00587/TwoColumnSpace.lean`: two-column diagrams $2^m 1^{n-m}$, basis $v_S$ of $V_{n,m} = M^{2^m 1^{n-m}}$, and maximal Garnir elements $g_S$.
- `Papers/arxiv_2307_00587/PermInversions.lean`: inversion-parity and permutation-sign identities for subset shifts.
- `Papers/arxiv_2307_00587/TwoColumnGarnirCoeff.lean`: explicit expansion of $g_S$ in the $v_T$ basis (Lemma 2.2).
- `Papers/arxiv_2307_00587/TwoColumnPieri.lean`: multiplicity-free Pieri decomposition $V_{n,m} \cong \bigoplus_{i=0}^m S^{2^i 1^{n+m-2i}}$ (Lemma 2.4).
- `Papers/arxiv_2307_00587/GarnirOperator.lean`: the $\mathfrak{S}_{n+m}$-equivariant Garnir operator $\varphi : V_{n,m} \to V_{n,m}$, $\operatorname{im} \varphi = G_{n,m}$, and $\ker \varphi \cong V_{n,m} / G_{n,m}$ (Eq. (2.5)).
- `Papers/arxiv_2307_00587/ColumnReduction.lean`: columnwise reduction (Eq. (2.2)), global reduction across adjacent columns, and Specht-module presentation from $G^{\lambda,\max} = G^\lambda$.
- `Papers/arxiv_2307_00587/Counterexamples.lean`: concrete computations on $\lambda = (2) \vdash 2$ and $\lambda = (3, 2) \vdash 5$ establishing $G^{(3,2),\max}_{k,0} \ne G^{(3,2)}_{k,0}$ and $G^{(3,2),\max}_k = G^{(3,2)}_k$.
- `Papers/arxiv_2307_00587/Eigenvalues.lean`: arithmetic properties of the eigenvalues $w_i = 1 - (-1)^{m-i} \binom{n-i}{n-m}$, Remark 2.6, distinctness for $m < n$, and parity classification for $m = n$.
- `Papers/arxiv_2307_00587/SpechtVector.lean`: Young-symmetrizer Specht vector $r_t f_t v_T$ inside $V_{n,m}$ and its nonvanishing / irreducible span.
- `Papers/arxiv_2307_00587/EigenvalueComputation.lean`: exact sign and coefficient computation (Eqs. (2.10)–(2.11)) proving that $\varphi$ acts on $S^{2^i 1^{n+m-2i}}$ as multiplication by $w_i$ (Theorem 2.5).
- `Papers/arxiv_2307_00587/TwoColumnTheorem.lean`: eigenspace decompositions (Corollaries 2.7–2.8 and Eqs. (2.7)–(2.8)), the two-column characterization (Theorem 2.3), and the Final Remarks decomposition of $V_{n,n} / G_{n,n}$.
- `Papers/arxiv_2307_00587/MainTheorem.lean`: Theorems 1.1 and 2.1 (forward direction) with column-strict generator reduction, formal disproofs of the claimed converse and direct-sum equivalence, and a non-vacuity witness.

## Supporting Library Modules

Reusable, paper-independent infrastructure on column tabloids and Fulton's Garnir presentations of Specht modules lives in:

- `PaperLib/RepresentationTheory/Symmetric/ColumnTabloid.lean`
- `PaperLib/RepresentationTheory/Symmetric/GarnirMinGeneration.lean`
- `PaperLib/RepresentationTheory/Symmetric/GarnirPresentation.lean`

## Formalization Notes

This section records verified mathematical discrepancies found in the compiled LaTeX source `main.tex` (`arXiv:2307.00587`, Tamar Friedmann, Phil Hanlon, and Michelle L. Wachs, *A New Presentation for Specht Modules with Distinct Parts*, *The Electronic Journal of Combinatorics*, 2024).

### 1. Converse of Theorem 2.1 (`main.tex:392`, `arXiv:2307.00587`)

- **Statement in source**: Theorem 2.1 (`main.tex:389-393`) states that for a partition $\lambda = (\lambda_1 \ge \lambda_2 \ge \dots \ge \lambda_\ell)$ of $n$, if $\lambda_i - \lambda_{i+1} \le 1$ for $i = 2, \dots, \ell - 1$ and $\lambda_\ell = 1$, then $M^\lambda / G^{\lambda,\max} \cong_{\mathfrak{S}_n} S^\lambda$ (Eq. (2.1)), and asserts the converse (`main.tex:392`):
  > "Conversely, if (2.1) holds then $\lambda_i - \lambda_{i+1} \le 1$ for each $i = 2, \dots, l-1$ and $\lambda_l = 1$."
- **Mathematical issue**: The converse is false over every characteristic-zero field `k` (in particular over $\mathbb{C}$).
  - For $\lambda = (3, 2) \vdash 5$ ($\ell = 2$, $\lambda_2 = 2 \ne 1$), the conjugate is $\lambda^* = (2, 2, 1)$ (so $l_1 = l_2 = 2$ and $l_3 = 1$), which has a repeated part $2 > 1$. Hence $\lambda = (3, 2)$ fails both the displayed row-difference condition (`main.tex:389`) and the prose condition of `main.tex:387` ("parts greater than $1$ of $\lambda^*$ are distinct"). Nevertheless, over any characteristic-zero field `k`, the maximal Garnir relations from column $1$ (0-indexed, where $l_3 = \operatorname{colLen} 2 = 1$) interact with those from column $0$ (0-indexed, where $l_2 = \operatorname{colLen} 1 = 2$) to generate the full Garnir submodule: $G^{(3,2),\max}_k = G^{(3,2)}_k$, and therefore $M^{(3,2)}_k / G^{(3,2),\max}_k \cong_{\mathfrak{S}_5} S^{(3,2)}_k$.
  - Additionally, in the prose equivalence preceding Theorem 2.1 (`main.tex:387`), the condition "parts greater than $1$ of $\lambda^*$ are distinct" holds vacuously for single-row partitions $\lambda = (k)$ with $k \ge 2$ (whose conjugate $(1^k)$ has no parts $> 1$), whereas $\lambda_\ell = 1$ fails when $\ell = 1$ and $\lambda_1 \ge 2$. The two conditions are equivalent for all partitions with $\ell \ge 2$ (proved in `Papers.arxiv_2307_00587.hasMainth2RowCondition_iff_hasDistinctConjugatePartsGtOne_of_two_le`).
- **Formalized disproofs & witness (standard Lean axioms)**:
  - `Papers.arxiv_2307_00587.garnirMaxSubmodule_eq_garnirSubmodule_partitionThreeTwo` and `Papers.arxiv_2307_00587.garnirMaxQuotientModule_iso_spechtModule_partitionThreeTwo`: $G^{(3,2),\max}_k = G^{(3,2)}_k$ and $M^{(3,2)}_k / G^{(3,2),\max}_k \cong_{\mathfrak{S}_5} S^{(3,2)}_k$ over every characteristic-zero field `k`.
  - `Papers.arxiv_2307_00587.not_converse_mainth2`: refutes the converse of Theorem 2.1 (row-difference formula) over every characteristic-zero field `k`.
  - `Papers.arxiv_2307_00587.not_converse_mainth2_distinctPartsGtOne`: refutes the converse of Theorem 2.1 even under the prose condition on $\lambda^*$ over every characteristic-zero field `k`.
  - `Papers.arxiv_2307_00587.not_hasMainth2RowCondition_iff_hasDistinctConjugatePartsGtOne`: documents the $\ell = 1$ discrepancy at $\lambda = (2) \vdash 2$.
  - `Papers.arxiv_2307_00587.mainth_nonvacuous`: non-vacuity witness on $\lambda = (2, 1) \vdash 3$.
- **Impact on downstream results**: None of the remaining results in the paper (Theorem 1.1, forward direction of Theorem 2.1, Lemma 2.2, Theorem 2.3, Lemma 2.4, Theorem 2.5, Remark 2.6, Corollaries 2.7–2.8, and the Final Remarks) depend on this converse; all of them are formalized and proved.

### 2. Adjacent-Column Direct-Sum Equivalence (Section 2, Eq. (2.2), `main.tex:396`, `arXiv:2307.00587`)

- **Statement in source**: Immediately after Theorem 2.1 (`main.tex:396-397`), the paper writes:
  > "Since $G^{\lambda,\max}$ equals the direct sum over all columns $c$ of the subspaces spanned by $\{g^t_{c, l_{c+1}} : t \in \mathcal{T}_\lambda\}$, and $G^\lambda$ equals the direct sum over all columns $c$ of the subspaces spanned by the larger set $\{g^t_{c, k} : k \in [l_{c+1}], t \in \mathcal{T}_\lambda\}$, we have that $G^{\lambda,\max} = G^\lambda$ if and only if $\langle g^t_{c, l_{c+1}} : t \in \mathcal{T}_\lambda \rangle = \langle g^t_{c, k} : k \in [l_{c+1}], t \in \mathcal{T}_\lambda \rangle$ for all columns $c$."
- **Mathematical issue**: The subspaces $G^{\lambda,\max}_c$ (and $G^\lambda_c$) for different columns $c$ are generally not independent; their sum is not a direct sum. While the reverse implication ($\forall c,\, G^{\lambda,\max}_c = G^\lambda_c \implies G^{\lambda,\max} = G^\lambda$) is valid (and is all that is needed for the forward direction of Theorems 1.1 and 2.1), the forward implication fails for $\lambda = (3, 2) \vdash 5$:
  - Over any nontrivial commutative ring `k`, the column-$0$ maximal Garnir submodule is strictly smaller than the full column-$0$ Garnir submodule: $G^{(3,2),\max}_{k,0} \ne G^{(3,2)}_{k,0}$ (the $k = 1$ Garnir relation at column $0$ is not in $G^{(3,2),\max}_{k,0}$).
  - Yet over any characteristic-zero field `k`, the sum across columns $0$ and $1$ satisfies $G^{(3,2),\max}_k = G^{(3,2)}_k$.
  - This non-directness is the root cause of the failure of the converse of Theorem 2.1 above.
- **Formalized disproof (standard Lean axioms)**:
  - `Papers.arxiv_2307_00587.garnirMaxColSubmodule_partitionThreeTwo_zero_ne_garnirColSubmodule`: $G^{(3,2),\max}_{k,0} \ne G^{(3,2)}_{k,0}$ over every nontrivial commutative ring `k`.
  - `Papers.arxiv_2307_00587.not_garnirMax_eq_garnir_iff_forall_col`: refutes the claimed equivalence $G^{\lambda,\max}_k = G^\lambda_k \iff \forall c,\, G^{\lambda,\max}_{k,c} = G^\lambda_{k,c}$ over every characteristic-zero field `k`.
  - `Papers.arxiv_2307_00587.garnirMaxColSubmodule_eq_garnirColSubmodule_iff` and `Papers.arxiv_2307_00587.garnirMaxSubmodule_eq_garnirSubmodule_of_forall_twoColumn`: formalize the valid columnwise two-column equivalence and the valid reverse implication used for the forward proofs.
