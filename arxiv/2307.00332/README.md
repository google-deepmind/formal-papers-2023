# Homomorphism of Independent Random Variable Convolution and Matrix Multiplication (`arXiv:2307.00332v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All discrepancies listed here refer to `convolution.tex`
(`arXiv:2307.00332v1`).

### 1. Proof of Theorem 2: permutation-entry index relation

- **Source location**: `convolution.tex`, lines 89–93 and lines
  133–134 (`arXiv:2307.00332v1`).
- **Note**: In lines 89–93, $\phi : G \to \Sigma$, $g_k \mapsto \sigma_k$ is defined as
  left translation $\sigma_k(x) = g_k \cdot x$, and the permutation matrix $P_{\sigma_k} =
  (p_{ij}^{(k)})_{n \times n}$ is defined by $p_{ij}^{(k)} = 1$ if $i = \sigma_k(j)$ and $0$
  otherwise (so in group-indexed coordinates, $g_i = \sigma_k(g_j) = g_k \cdot g_j$). Later, in
  line 133 of the proof of Theorem 2, the paper writes:
  "$p_{ij}^{(k)} = 1$ means $g_k = g_j \cdot g_i^{-1}$."
  In fact, $g_i = g_k \cdot g_j$ is equivalent to $g_k = g_i \cdot g_j^{-1}$, which agrees with
  $g_j \cdot g_i^{-1}$ only when $g_k = g_k^{-1}$ (or when $g_i$ and $g_j$ commute) and fails
  in general for non-abelian finite groups. The subsequent deduction in the paper — that for every
  pair $(i, j)$ there is a unique $k$ with $p_{ij}^{(k)} = 1$, so the matrices $P_{\sigma_k}$ are
  linearly independent and sum to $J$ — remains true as stated.
- **Counterexample in Lean**: `Papers.arxiv_2307_00332.erratum_leftPermMatrix_swap_ne_one` in
  `Papers/arxiv_2307_00332/ConvolutionMatrix.lean` exhibits $g_i = (0\,1)$ and $g_j = (0\,2)$ in
  $S_3 = \mathrm{Equiv.Perm}(\mathrm{Fin}\ 3)$, where
  `leftPermMatrix (Equiv.Perm (Fin 3)) (gj * gi⁻¹) gi gj = 0` while
  `leftPermMatrix (Equiv.Perm (Fin 3)) (gi * gj⁻¹) gi gj = 1`.
- **Amended statement in Lean**: `Papers.arxiv_2307_00332.leftPermMatrix_apply_eq_one_iff`
  and `Papers.arxiv_2307_00332.existsUnique_leftPermMatrix_eq_one` establish
  `leftPermMatrix G g i j = 1 ↔ g = i * j⁻¹` and unique existence for arbitrary finite (including
  non-abelian) groups $G$.

## Source & Attribution

- **Title**: *Homomorphism of independent random variable convolution and matrix multiplication*
- **Author(s)**: Yue Liu
- **Copyright**: Copyright © 2023 Yue Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00332 (`arXiv:2307.00332v1`); arXiv math.PR (2023, submitted 2023-07-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes the results of `convolution.tex` (`arXiv:2307.00332v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

- Every statement in the paper — Cayley's left-translation permutation matrices $P_{\sigma_g}$, the convolution matrix $\mathrm{Con}(X) = \sum_{g \in G} \mathbb{P}[X = g] P_{\sigma_g}$ and its double stochasticity, Lemma 1 ($\mathrm{Con}(X \cdot Y) = \mathrm{Con}(X)\,\mathrm{Con}(Y)$ for independent $X, Y$), Theorem 1 (Perron's theorem for irreducible nonnegative matrices of order $n \ge 2$), and Theorem 2 (uniform limiting distribution and convolution invariance for i.i.d. full-support random walks on finite groups) — is proved directly under standard Lean axioms.
- Notice one nuance of the left-multiplication formulation: when $G$ is non-abelian, left translation $\sigma_k(j) = g_k \cdot g_j$ satisfies $p_{ij}^{(k)} = 1 \iff g_k = g_i \cdot g_j^{-1}$, so the convolution matrix entries are $\mathrm{Con}(X)_{i,j} = \mathbb{P}[X = g_i g_j^{-1}]$ and $\mathrm{Con}(X \cdot Y) = \mathrm{Con}(X)\,\mathrm{Con}(Y)$ holds directly for the pointwise product $(X \cdot Y)(\omega) = X(\omega) Y(\omega)$ of independent random variables (see [Formalization Notes](#formalization-notes) for the proof-step index note).
- Explicit examples are constructed on the non-abelian group $S_3$ (`witness_symmetric3_iid_walk`) and on $\mathbb{Z}/2\mathbb{Z}$ (`witness_zmod2_alternating_nonconv`), illustrating both convergence under full support and oscillation when the full-support assumption is omitted.

## Section-to-Module Map

| Paper item | Lean file | Key declarations |
|:--- |:--- |:--- |
| Cayley embedding, $P_{\sigma_k}$, $\mathrm{Con}(X)$, double stochasticity | `Papers/arxiv_2307_00332/ConvolutionMatrix.lean` | `cayleyLeftPerm`, `cayleyEquiv`, `leftPermMatrix`, `sum_leftPermMatrix`, `linearIndependent_leftPermMatrix`, `distConvMatrix_eq_sum`, `convMatrix`, `convMatrix_eq_sum`, `convMatrix_mem_doublyStochastic` |
| Lemma 1, $X_m$ matrix power | `Papers/arxiv_2307_00332/ConvolutionMatrix.lean` | `convMatrix_mul_of_indepFun`, `aemeasurable_process`, `indepFun_process_succ`, `convMatrix_process_pow` |
| Theorem 1: Perron's theorem | `Papers/arxiv_2307_00332/LimitingDistribution.lean` | `perronTheorem` |
| Theorem 2: uniform limit & invariance | `Papers/arxiv_2307_00332/LimitingDistribution.lean` | `uniformGroupLaw`, `tendsto_distConvMatrix_iff`, `exists_tendsto_distConvMatrix_iff`, `distConvMatrix_tendsto_completeConsensus`, `eq_uniformGroupLaw_of_mconv_eq`, `eq_uniformGroupLaw_of_mconv_fullSupport`, `limiting_distribution_uniform`, `limiting_distribution_probabilityMeasure` |
| Explicit examples on $S_3$ and $\mathbb{Z}/2\mathbb{Z}$, and index-order remark | `Papers/arxiv_2307_00332/ConvolutionMatrix.lean`, `Papers/arxiv_2307_00332/LimitingDistribution.lean` | `erratum_leftPermMatrix_swap_ne_one`, `witness_symmetric3_iid_walk`, `witness_zmod2_alternating_nonconv` |
| Top-level re-export | `Papers/arxiv_2307_00332/` | Imports `ConvolutionMatrix` and `LimitingDistribution` |
