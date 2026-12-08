# Sufficient Recovery Conditions for Noise-Buried Low-Rank Tensors

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2312.02088v2` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Sufficient recovery conditions for noise-buried low rank tensors*
- **Author(s)**: Sergey Petrov, Nikolai Zamarashkin
- **Copyright**: Copyright © 2023 Sergey Petrov, Nikolai Zamarashkin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02088 (`arXiv:2312.02088v2`); arXiv math.NA (2023; v2 updated 2024-12-13)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  (including `## Formalization Notes`) are an AI-generated mathematical formalization adapted from
  the source preprint. No endorsement by or affiliation with the original authors or copyright
  holders is implied.

## Mathematical Scope

This formalization covers all mathematical definitions, constructions, lemmas, theorems, and proofs
in Sections 2, 3, and 4 of `arXiv:2312.02088v2`, together with the theoretical structural claims in
Sections 5 and 6 (the asymptotic width scaling identity, the embedding of rank-$R$ Tucker tensors
into canonical rank $R^d$, and the exact rank-one tensorization of quantized uniform linear array
steering vectors). Empirical synthetic-data plots and least-squares curve-fitting experiments in
Section 5 are numerical illustrations rather than mathematical theorems. Two minor compiled-source
discrepancies in Section 4 (Eq. (15), the unbounded-condition-number closure example, and an
intermediate Gram residual estimate inside the proof of Lemma 4.5) are disproved and repaired in
`Papers/arxiv_2312_02088/Errata.lean` and documented under `## Formalization Notes` below; all
numbered lemmas and theorems hold as stated. All results are proved under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Two minor compiled-source discrepancies in `arXiv:2312.02088v2`
(`article.tex`) are documented with compiling counterexamples in
`Papers/arxiv_2312_02088/Errata.lean`. Neither affects Theorem 4.1 or any numbered lemma or
theorem statement (Lemmas 4.1–4.5, Theorem 4.2).

1. **Section 4, unbounded-condition-number closure example (Eq. (15), `article.tex:241-254`)**:
   - **Compiled claim**: For $d = 3$, $m_1 = m_2 = m_3 = 2$, the displayed $8 \times 2$ orthonormal
     matrix $\hat{Q}$ places $1/\sqrt{3}$ in its second column at $1$-indexed rows $2, 4, 8$
     ($0$-indexed rows $1, 3, 7$), and is claimed to belong to
     $\mathcal{Q}_2 \setminus \bigcup_{\Omega} \mathcal{Q}_{2,\Omega}$.
   - **Discrepancy & disproof**: The literal displayed matrix `paperUnboundCondBasis` does not
     belong to $\mathcal{Q}_2 = \overline{\mathcal{Q}_{2,\infty}}$
     (`Papers.arxiv_2312_02088.paperUnboundCondBasis_not_mem_q2Set`). Any convergent sequence
     $Q_k \in \mathcal{Q}_{2,\infty}$ approaching $\hat{Q}$ has both rank-one Kronecker limit
     factors in $\mathrm{colspan}(\hat{Q})$, where the $2 \times 2$ minor identity forces both to
     equal $\pm e_{000}$, implying that every vector in the limiting $2$-plane lies in the tangent
     space $T_{e_{000}}(\mathrm{Segre})$ supported on Hamming-weight-$\le 1$ indices
     $\{0, 1, 2, 4\}$ (contradicting the nonzero entries at rows $3$ and $7$).
   - **Repair**: Placing $1/\sqrt{3}$ at $0$-indexed rows $1, 2, 4$ ($1$-indexed rows $2, 3, 5$)
     yields the standard $3$-qubit $W$-state boundary basis `wStateBasis`, which is proved to
     satisfy $\hat{Q} \in \mathcal{Q}_2 \setminus \mathcal{Q}_{2,\infty}$ (`wStateBasis_mem_q2Set`,
     `wStateBasis_not_mem_q2Infty`, `wStateBasis_not_mem_q2Omega` in
     `Papers/arxiv_2312_02088/GaussianWidth.lean`).

2. **Section 4, proof of Lemma 4.5, intermediate Gram residual estimate (`article.tex:512-515`,
   used at `article.tex:534-545`)**:
   - **Compiled claim**: Inside the proof of Lemma 4.5, under $\Omega \ge d \ge 2$, $0 < \zeta \le 1$,
     and mode-wise approximation error $\tau = \zeta / \Omega^2$ for unit mode factors
     $\tilde{w}_j^{(s)}, w_j^{(s)}$, the paper asserts
     $\|\Delta_c\|_F = \|\tilde{W}^* \tilde{W} - W_j^* W_j\|_F \le 8 \zeta / \Omega^2$ and uses
     this $\Omega^{-2}$ scaling in the Neumann-series estimates at lines 534–545.
   - **Discrepancy & disproof**: Applying Lemma 4.2 to the full Kronecker columns
     $\tilde{w}_j, w_j$ uses the Kronecker column perturbation $2 \zeta / \Omega$ from
     Eq. (21) rather than the per-mode error $\tau = \zeta / \Omega^2$. The bound
     $\|\Delta_c\|_F \le 8 \zeta / \Omega^2$ fails under Lemma 4.5's hypotheses: at
     $d = \Omega = 100$, $m = 2$, $\zeta = 1$, $\tau = 10^{-4}$, concrete unit mode factors satisfy
     $\sigma_2(\tilde{W}) > 0$, $\mathrm{cond}_2(\tilde{W}) \le \Omega$, and per-mode error
     $\le \tau$, yet $\|\Delta_c\|_F > 8 \zeta / \Omega^2$
     (`Papers.arxiv_2312_02088.gram_residual_paper_bound_counterexample`).
   - **Repair**: The valid Gram residual bound is $\|\Delta_c\|_F \le 8 \zeta / \Omega$
     (`frobenius_norm_gram_kroneckerFactorMatrix_sub_le` in
     `Papers/arxiv_2312_02088/Embedding.lean`). Lemma 4.5 itself
     (`exists_finite_projector_embedding`, `exists_finite_projector_embedding_twenty_four`) remains
     valid as stated and is proved directly via the complementary-projector perturbation bound
     `frobenius_norm_proj_sub_le_sqrt_two_mul_div_singularValue_one` without invoking the
     $\Delta_c$ Neumann-series expansion.

## Module Structure (`namespace Papers.arxiv_2312_02088`)

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2312_02088/Defs.lean` | Core definitions for Sections 2–4: low-rank tensor sets `cpLowRankSet`, `tuckerLowRankSet`, `ttLowRankSet` (Eq. (1)), cone condition `IsCone` (Eq. (2)), denoising error `filtrationError` (Eq. (3)), algorithm hypothesis `SatisfiesApproxHyp` (Eq. (4)), $\mathcal{K}$-norm `kNorm` (Eq. (6)), rank-two directional width `rankTwoWidthSup` (Eq. (11)), Kronecker factor matrices `IsUnitModeFactors`, `modeFactorMatrix`, `kroneckerFactorMatrix` (Eq. (12)), basis sets `q2Omega`, `q2Infty`, `q2Set` (Eq. (13)), condition number `cond2` (Eq. (14)), and projected norm `projNorm`. |
| `Papers/arxiv_2312_02088/GaussianWidth.lean` | Sections 2–3 Gaussian width framework (`isCone_cpLowRankSet`, `isCone_tuckerLowRankSet`, `isCone_ttLowRankSet`, `satisfiesApproxHyp_of_isOptimal`, `filtrationError_le_two_mul_kNorm` for Eq. (5), `kNorm_le_frobeniusNorm`, `sInf_sq_frobeniusNorm_sub_eq`, `cpLowRankSet_one_sub_self_eq_two`, `kNorm_cpLowRankSet_one_eq_rankTwoWidthSup`, `filtrationError_le_two_mul_rankTwoWidthSup`), Section 4 unbounded-condition-number $W$-state closure example (`wStateBasis_mem_q2Set`, `wStateBasis_not_mem_q2Infty`, `wStateBasis_not_mem_q2Omega`, repairing Eq. (15)), Lemma 4.1 (`rankTwoWidthSup_eq_sSup_q2Set`, `exists_mem_q2Set_projNorm_eq_rankTwoWidthSup`), Section 5 Tucker-to-CP rank $R^d$ inclusion (`cpRank_tuckerDecomp_eval_le`), and Section 6 quantized steering-vector rank-one theorem (`colMajorVecEquiv_symm_steeringVec_eq_outerProd`, `cpRank_colMajorVecEquiv_symm_steeringVec`). |
| `Papers/arxiv_2312_02088/Conditioning.lean` | Section 4 Lemma 4.2 approximate cosine bound (`norm_normalize_sub_normalize_le`, `abs_approx_cosine_sub_le`), Lemma 4.3 Kronecker-vs-mode condition number monotonicity (`cond2_kroneckerFactorMatrix_le_modeFactorMatrix`), Lemma 4.4 two-column unit-norm SVD and normalized parametrization (`isCompactSVD_twoColUnitSVD`, `isOrderedThinSVD_twoColUnitSVD`, `eq_paramVec_of_unitCols`, `singularValue_and_cond2_twoColMatrix_paramVec` for Eq. (16)), parity-split Kronecker tail bounds (Eqs. (17)–(18)), and Theorem 4.2 conditioned orthonormal basis approximation (`exists_q2Omega_approx_of_mem_q2Infty`, `exists_q2Omega_approx_of_mem_q2Set`). |
| `Papers/arxiv_2312_02088/Embedding.lean` | Section 4 unit-sphere and $2d$-sphere $\tau$-nets (`exists_unitSphere_finset_net`, `exists_unitModeFactorPair_finset_net` for Eq. (20)), Kronecker product and repaired Gram perturbation bounds (`norm_iteratedKroneckerVec_sub_le`, `one_add_div_sq_pow_sub_one_le`, `frobenius_norm_kroneckerFactorMatrix_sub_le`, `frobenius_norm_gram_kroneckerFactorMatrix_sub_le` for Eq. (21)), second singular value and projector difference bounds (`inv_singularValue_one_sq_kroneckerFactorMatrix_le`, `frobenius_norm_proj_sub_le_sqrt_two_mul_div_singularValue_one`), and Lemma 4.5 finite projector embeddings (`exists_finite_projector_embedding_twenty_four`, `exists_finite_projector_embedding` for Eq. (19)). |
| `Papers/arxiv_2312_02088/MainTheorem.lean` | Section 4 discretization bound (`rankTwoWidthSup_le_finset_sup_add` for Eq. (24)), standard normal Mill's ratio tail bound and finite projector union bound (`measureReal_gaussianReal_std_gt_le`, `measureReal_finset_sup_projNorm_gt_le` for Eq. (25)), Laurent–Massart chi-squared concentration (`measureReal_norm_toLp_gt_four_thirds_le`, `one_sub_two_mul_exp_le_measureReal_abs_norm_sq_sub_le` for Eq. (27)), parameter balancing (Eqs. (28)–(32)), Theorem 4.1 (`gaussian_width_rank_two_tail_bound_explicit`, `gaussian_width_rank_two_tail_bound`), rank-one filtration tail corollary (`filtrationError_rank_one_tail_bound_explicit`, `filtrationError_rank_one_tail_bound`), Section 5 asymptotic scaling (`sqrt_rank_two_width_scaling_eq`), and concrete joint non-vacuity witness (`mainTheorem_joint_nonvacuity_witness`). |
| `Papers/arxiv_2312_02088/Errata.lean` | Compiling counterexamples for the two compiled-source discrepancies documented under `## Formalization Notes`: `paperUnboundCondBasis_not_mem_q2Set` (Section 4, Eq. (15)) and `gram_residual_paper_bound_counterexample` (Section 4, proof of Lemma 4.5, `article.tex:512-515`). |
| `Papers/arxiv_2312_02088/` | Top-level umbrella module exporting all modules of the formalization. |
