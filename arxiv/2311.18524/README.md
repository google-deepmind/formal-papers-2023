# Matrix Discrepancy and the Log-Rank Conjecture (`arXiv:2311.18524`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Benny Sudakov and István Tomon, *"Matrix discrepancy and the
log-rank conjecture"*, covering all definitions, claims, lemmas, corollaries, and theorems from
Sections 1–4 together with the deterministic communication complexity bound from the Abstract and
Section 1.

All results are proved unconditionally under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms.

## Source & Attribution

- **Title**: *Matrix discrepancy and the log-rank conjecture*
- **Author(s)**: Benny Sudakov, István Tomon
- **Copyright**: Copyright © 2023 Benny Sudakov, István Tomon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18524 (`arXiv:2311.18524v1`);
  DOI: https://doi.org/10.1007/s10107-024-02117-9
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

- **Main discrepancy lower bound (`thm_disc_main`)**: For any binary matrix
  $M \in \{0, 1\}^{m \times n}$ of rank at most $r$ and density $p = |M| / (mn) \le 1/2$,
  $\mathrm{disc}(M) \ge c \cdot mn \cdot \min\{p, p^{1/2}/\sqrt{r}\}$ for an absolute constant
  $c > 0$.
- **Monochromatic submatrix bound (`thm_logrank`)**: Every $m \times n$ binary matrix of rank at
  most $r$ contains a monochromatic (all-$0$ or all-$1$) submatrix of dimensions at least
  $m / 2^{c\sqrt{r}}$ by $n / 2^{c\sqrt{r}}$.
- **Deterministic communication complexity (`thm_communication_complexity_matrix`,
  `thm_communication_complexity_sign`, `thm_communication_complexity_bool`,
  `ecomplexityFun_le_sqrt_rank`)**: Applying the Nisan–Wigderson rectangle-partition recursion and
  Spira tree rebalancing to `thm_logrank`, every rank-$r$ Boolean/binary/sign function on finite
  domains admits a deterministic `Cslib.Communication.Protocol` of depth $O(\sqrt{r})$.
- **Concrete non-vacuity checks**: `witnessMatrix4x4` ($\mathrm{diag}(1,1,0,0)$ on `Fin 4`) and
  `witnessSparse8x8` (an $8 \times 8$ rank-$1$ matrix of density $1/64$) verify joint
  satisfiability of the main theorem hypotheses and strict positivity of discrepancy and
  monochromatic submatrix sizes.

## Module Structure & Source Correspondence

| Module | Source Section / Labels | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2311_18524/Defs.lean) | Section 2 (`claim:pos_neg`, `claim:half`, bilinear relaxation) | `IsBinaryMatrix`, `onesCount`, `density`, `avgDegree`, `maxDegree`, `submatrixDisc`, `posDisc`, `negDisc`, `disc`, `claim_pos_neg`, `claim_half`, `claim_half_even`, `claim_half_floor`, `boxDisc`, `claim_boxDisc`, `submatrixOfFinset` |
| [`BipartiteSpectrum.lean`](Papers/arxiv_2311_18524/BipartiteSpectrum.lean) | Section 2 & Section 3 (`lemma:groth`, $A$, $L$, $e$, $f$, $M^{\otimes}$) | `groth_bound_real`, `lemma_groth`, `bipartiteSymm`, `rank_bipartiteSymm`, `completeBipartiteMatrix`, `completeBipartiteMatrix_eq_half_sub`, `eigenvalues₀_bipartiteSymm_rev`, `avgSum_le_eigenvalues₀_zero`, `eigenvalues₀_zero_le_maxDeg`, `mul_sqrt_div_sqrt_le_sum_cube`, `tensorBlowup`, `rank_tensorBlowup` |
| [`SemidefiniteRelaxation.lean`](Papers/arxiv_2311_18524/SemidefiniteRelaxation.lean) | Section 2 ($\mathrm{pdisc}_0$, $\mathrm{pdisc}$, $M^{\otimes}$ scaling) | `vecDisc`, `claim_vecDisc`, `frobInner`, `sdpDisc`, `sdpFeasibleSet`, `isCompact_sdpFeasibleSet`, `pdisc`, `exists_posSemidef_diag_le_one_sdpDisc_eq_pdisc`, `pdisc_eq_two_mul_vecDisc`, `claim_pdisc`, `tensorBlowupFin`, `boxDisc_tensorBlowup`, `pdisc_tensorBlowup_le_mul_disc` |
| [`SparseSubmatrix.lean`](Papers/arxiv_2311_18524/SparseSubmatrix.lean) | Section 4 (`lemma:toosparse`) | `IsMonochromaticSubmatrix`, `exists_isMonochromaticSubmatrix_of_tensorBlowup`, `maxZeroSquare`, `exists_eq_maxZeroSquare`, `lemma_toosparse`, `lemma_toosparse_nat` |
| [`SpectralBound.lean`](Papers/arxiv_2311_18524/SpectralBound.lean) | Section 1 (`thm:disc_main`) & Section 3 (`lemma:discX`, `lemma:cubesum`, `lemma:lowrank`, `lemma:main`, `cor:main`) | `bipartiteSpectralCombination`, `lemma_discX`, `lemma_cubesum`, `lemma_lowrank`, `lemma_main`, `thm_disc_main`, `cor_main` |
| [`LogRank.lean`](Papers/arxiv_2311_18524/LogRank.lean) | Section 1 (`thm:logrank`) & Section 4 (density decrement theorem) | `thm_density_decrement`, `thm_logrank`, `witnessMatrix4x4_nonvacuous`, `witnessSparse8x8_nonvacuous` |
| [`Communication.lean`](Papers/arxiv_2311_18524/Communication.lean) | Abstract & Section 1 ($O(\sqrt{r})$ communication complexity) | `exists_dedup_submatrix`, `min_rank_le_half_succ_of_monochromatic`, `RectTree`, `exists_rectTree_of_rank_le`, `exists_protocol_of_rectTree`, `thm_communication_complexity_matrix`, `thm_communication_complexity_sign`, `thm_communication_complexity_bool`, `ecomplexityFun_le_sqrt_rank`, `witnessMatrix4x4_communication_nonvacuous` |
| [`Papers/arxiv_2311_18524/`](Papers/arxiv_2311_18524/) | Full paper umbrella | Re-exports all seven modules |
