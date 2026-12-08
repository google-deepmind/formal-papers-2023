# Achieving the Exactly Optimal Privacy-Utility Trade-Off with Low Communication Cost via Shared Randomness (`arXiv:2307.03962v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:
Seung-Hyun Nam, Hyun-Young Park, and Si-Hyeon Lee,
*Achieving the Exactly Optimal Privacy-Utility Trade-Off with Low Communication Cost via Shared Randomness*,
`arXiv:2307.03962v1` (<https://arxiv.org/abs/2307.03962>).

## Overview

This formalization covers all mathematical definitions, constructions, lemmas, propositions,
theorems, corollaries, and worked examples from `arXiv:2307.03962v1` (including
the system diagram in `Fig_model.eps` / `Fig_model.eps.png` and the appendix proof in
`appendix.tex`), proving every result under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) without `sorry` or external megatheorem axioms:

1. **System model & PUT equivalence (`model.tex`, `Fig_model.eps.png`):** Discrete distribution
   estimation with $n$ clients ($X_i \sim P$) and a server observing shared randomness $U_i \sim P_U$
   and $\epsilon$-LDP reports $Y_i \sim Q(\cdot \mid U_i, X_i)$ to form an estimator
   $\hat{P}_n(U^n, Y^n)$ under worst-case expected $\ell_2^2$ risk. Proves that the optimal
   privacy-utility trade-off (PUT) with and without shared randomness coincide
   (Remark 1) via channel flattening, and defines the average uncoded
   communication cost $C(P_U, Q) = \sum_{u \in \mathcal{U}} P_U(u) \log_2 |\mathcal{Y}_u|$ bits
   (Eq. (8)).
2. **Block design schemes & subset selection optimality (`block.tex`):** Formalizes incidence
   structures, $(v, b, r, k, \lambda)$-block designs (Lemma 1),
   $\alpha$-resolutions (Definition 6, Lemma 2), block design mechanisms
   (Definition 7), their exact worst-case $\ell_2^2$ risk (Theorem 3),
   isomorphism invariance (Corollary 4), the optimal subset selection (`SS`) parameter $k^*$
   (Proposition 5), finite-$n$ unbiased minimax optimality via Cramér–Rao, strict
   improvement over unbiased PUT via shrinkage, asymptotic minimax optimality via the multivariate
   Bayesian van Trees inequality (`block.tex:185`), and the explicit `(4, 2)`-SS construction
   (Example 1).
3. **Resolutions of block design schemes (`resolution.tex`):** Formalizes mechanism decompositions
   (Definition 9), loss preservation (Lemma 6), decomposition of any
   resolvable block design mechanism (Theorem 7), the repaired `(4, 2)` resolution
   example (Example 2), and the repaired $\alpha$-resolution communication cost
   $C(P_U, Q) = \log_2(v\alpha / k)$ (Corollary 8). Two local typographical
   discrepancies in `resolution.tex` are formally disproved and repaired in
   `Papers.arxiv_2307_03962.Errata` (see `## Formalization Notes` below).
4. **Resolutions of subset selection (`Dec_SS.tex`, `appendix.tex`):** Formalizes Baranyai's
   hypergraph factorization (Theorem 10, Corollary 11) and constructs a
   minimum-communication resolution of optimal $(v, k^*)$-SS achieving $C(P_U, Q) =
   \log_2(v / \gcd(v, k^*))$ bits (Theorem 9), dropping to $1$ bit for even $v$ in the
   high-privacy regime $\epsilon \le \frac{1}{2}\ln\frac{v+2}{v-2}$ (Remark 4). Also
   formalizes the explicit `(4, 2)` cyclic-shift resolution (`5/3` bits, Example 3), general
   transitive group orbit resolutions (Proposition 12), and the exact cyclic-shift communication
   cost formula via stabilizer classification, Möbius inversion, and the von Mangoldt function
   (Proposition 13).
5. **Affine geometry, Hadamard $3$-design, and further resolutions (`Dec_other.tex`):** Formalizes
   affine geometry block designs $\mathrm{AG}_m(d, q)$ (Lemma 14, Corollary 15), Hadamard
   $3$-designs $H_3(t)$ (Lemma 16, Corollary 17), Sylvester and Paley constructions (with
   `Matrix.HadamardConjecture` and `Matrix.HadamardConjectureAt` as explicit `Prop` hypotheses),
   round-robin tournament $1$-resolutions, and Hermitian unital $1$-resolutions (Remark 5,
   `Dec_other.tex:110-116`).

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Matrix.HadamardConjecture` and
  `Matrix.HadamardConjectureAt` (`PaperLib.Combinatorics.BlockDesign.Hadamard`), used as
  explicit hypotheses only in the conditional Hadamard $3$-design existence wrappers
  `Papers.arxiv_2307_03962.exists_hadamardThree_scheme_of_hadamardConjecture` and
  `Papers.arxiv_2307_03962.exists_hadamardThree_scheme_of_hadamardConjectureAt`
  (`Dec_other.tex:67`). All Sylvester (`t = 2^s`) and Paley (`IsPrimePow (4 * t - 1)`) results are
  unconditional.

## Repository Structure

### `Papers/arxiv_2307_03962/` Modules (`namespace Papers.arxiv_2307_03962`)

| Module | Source File(s) | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2307_03962/` | All compiled `.tex` | Top-level re-export umbrella module |
| `Papers/arxiv_2307_03962/Model.lean` | `model.tex`, `Fig_model.eps.png` | Shared/non-shared $\epsilon$-LDP mechanisms, worst-case $\ell_2^2$ risk, unbiasedness, isomorphism transport |
| `Papers/arxiv_2307_03962/PutEquivalence.lean` | `model.tex` | Optimal PUT equivalence (Remark 1), channel flattening, uncoded communication cost $C(P_U, Q)$ and base-$2$ Shannon entropy, binary RR |
| `Papers/arxiv_2307_03962/OptimalThresholds.lean` | `block.tex`, `Dec_SS.tex` | Block design risk formula, optimal SS size $k^*$, regime characterization (Proposition 5), even-$v$ thresholds |
| `Papers/arxiv_2307_03962/MinimaxOptimality.lean` | `block.tex:185` | Fisher information, finite-$n$ unbiased Cramér–Rao lower bound, strict shrinkage improvement over unbiased PUT |
| `Papers/arxiv_2307_03962/VanTreesPrior.lean` | `block.tex:185` | Tangent-coordinate simplex box priors for the Bayesian van Trees bound |
| `Papers/arxiv_2307_03962/AsymptoticOptimality.lean` | `block.tex:185` | Multivariate Bayesian van Trees lower bound and asymptotic minimax optimality of SS |
| `Papers/arxiv_2307_03962/BlockDesignScheme.lean` | `block.tex` | Block designs (Lemma 1), $\alpha$-resolutions (Lemma 2), block design mechanisms (Definition 7, Theorem 3), isomorphism corollary (Corollary 4), general-$v$ SS optimality |
| `Papers/arxiv_2307_03962/SubsetSelectionExamples.lean` | `block.tex` | Concrete `(4, 2)` subset selection incidence matrix, stochastic channel, isomorphism, risk, and $\log_2 6$ cost (Example 1) |
| `Papers/arxiv_2307_03962/ResolutionScheme.lean` | `resolution.tex` | Mechanism decompositions (Definition 9), loss preservation (Lemma 6), block design resolutions (Theorem 7), repaired Example 2 and Corollary 8 |
| `Papers/arxiv_2307_03962/Errata.lean` | `resolution.tex` | Standard-Lean-axiom refutations and non-vacuity witnesses for Corollary 8 and Example 2 |
| `Papers/arxiv_2307_03962/SubsetSelectionResolutions.lean` | `Dec_SS.tex` | Baranyai's theorem (Theorem 10, Corollary 11) and minimum-communication optimal SS (Theorem 9, Remark 4) |
| `Papers/arxiv_2307_03962/CyclicShiftResolutions.lean` | `Dec_SS.tex`, `appendix.tex` | `(4, 2)` cyclic-shift example (`5/3` bits, Example 3), orbit resolutions (Proposition 12), exact cyclic-shift cost (Proposition 13) |
| `Papers/arxiv_2307_03962/OtherResolutions.lean` | `Dec_other.tex` | Affine geometry (Lemma 14, Corollary 15), Hadamard $3$-design (Lemma 16, Corollary 17), Sylvester/Paley, round-robin, and Hermitian unital schemes (Remark 5) |

### Reusable `PaperLib/` Library Modules

| Lean Module | Contents |
| :--- | :--- |
| `PaperLib/Combinatorics/Hypergraph/BaranyaiPartition.lean` | Baranyai's hypergraph factorization theorem (`exists_finpartition_powersetCard_regular`, `exists_finpartition_powersetCard_of_sum_eq`) |
| `PaperLib/Combinatorics/Design/Resolvable.lean` | Incidence structures, block designs, $\alpha$-resolutions, complete $(v, k)$-designs, Hamming-weight isomorphism, Baranyai $k / \gcd(v, k)$ resolution, transitive group orbit resolutions, round-robin tournament $1$-resolutions |
| `PaperLib/Combinatorics/Design/AffineGeometry.lean` | Affine geometry $\mathrm{AG}_m(d, q)$ block designs and parallel-class $1$-resolutions |
| `PaperLib/Combinatorics/Design/HadamardDesign.lean` | Normalized Hadamard matrices, cores, Hadamard $3$-designs $H_3(t)$ and pair $1$-resolutions, Sylvester and Paley constructions, conditional existence under `Matrix.HadamardConjecture` |
| `PaperLib/Combinatorics/Configuration/HermitianUnitalResolvable.lean` | Hermitian unital $2$-$(q^3 + 1, q + 1, 1)$ block designs and parallel-class $1$-resolutions |

## Source Correspondence

| Source Location | Label / Item | Formalized Declaration(s) |
| :--- | :--- | :--- |
| `model.tex:14-35`, `Fig_model.eps` | System model & mechanism | `IsSharedMechanism`, `IsNoSharedMechanism`, `schemeExpectedSqError`, `schemeLoss`, `noSharedSchemeLoss`, `IsUnbiasedShared`, `IsUnbiasedNoShared` |
| `model.tex:36-47` | Definition 1 ($\epsilon$-LDP) | `IsSharedLDP`, `IsNoSharedLDP` |
| `model.tex:48-63`, `model.tex:93` | Optimal PUT & communication cost (Eq. (8)) | `optimalPUT`, `noSharedOptimalPUT`, `unbiasedOptimalPUT`, `unbiasedNoSharedOptimalPUT`, `commCost` |
| `model.tex:64-80` | Remark 1 (shared randomness PUT equivalence) | `optimalPUT_eq_noSharedOptimalPUT`, `unbiasedOptimalPUT_eq_unbiasedNoSharedOptimalPUT`, `flattenKernel` |
| `block.tex:9-37` | Definitions 2–5 (incidence structures & block designs) | `Configuration.Iso`, `Configuration.IsPointRegular`, `Configuration.IsLineRegular`, `Configuration.IsTactical`, `Configuration.IsPairwiseBalanced`, `Configuration.IsBlockDesign` |
| `block.tex:38-43` | Lemma 1 (block design fundamental equations) | `blockDesign_fund_eq`, `blockDesign_fund_eq_of_isBlockDesign`, `blockDesign_fund_eq_of_isBlockDesign_of_pos_m` |
| `block.tex:44-48` | Remark 2 (complete block design) | `Configuration.HammingWeightVec`, `Configuration.isBlockDesign_hammingWeightVec`, `subsetSelectionMech` |
| `block.tex:50-70` | Definition 6, Lemma 2 (resolutions) | `Configuration.IsResolutionClass`, `Configuration.IsResolution`, `Configuration.IsAlphaResolution`, `resolution_exists_isPointRegular`, `resolutionClass_card_mul_eq`, `resolution_sum_card_and_alpha` |
| `block.tex:75-80` | Definition 7 (block design mechanism) | `blockDesignMech` |
| `block.tex:83-97` | Theorem 3 (block design mechanism risk) | `isNoSharedLDP_blockDesignMech`, `isUnbiasedNoShared_blockDesign`, `noSharedSchemeLoss_blockDesign`, `blockDesignRisk` |
| `block.tex:100-102` | Corollary 4 (block design isomorphism invariance) | `noSharedSchemeLoss_blockDesign_eq_of_same_params`, `blockDesignMech_iso`, `noSharedSchemeLoss_blockDesign_eq_of_iso` |
| `block.tex:104-130` | Remark 3, Proposition 5 (optimal SS condition) | `optThresh`, `optKSets`, `kStar`, `mem_optKSets_iff_forall_blockDesignRisk_le`, `mem_optKSets_eq_floor_or_ceil`, `optKSets_eq_pair_or_singleton`, `blockDesignScheme_achieves_unbiasedOptimalPUT_iff`, `blockDesignScheme_achieves_unbiasedOptimalPUT_iff_thresh` |
| `block.tex:133-173` | Definition 8, Example 1 (`(4, 2)`-SS) | `Ex42Block`, `ex42Matrix`, `ex42StochasticMatrix`, `ex42IsoHammingWeightVec`, `commCost_ex42StochasticMatrix` |
| `block.tex:185` | Minimax & asymptotic optimality of SS | `blockDesignRisk_kStar_le_unbiasedOptimalPUT`, `unbiasedOptimalPUT_eq_blockDesignRisk_kStar`, `optimalPUT_lt_unbiasedOptimalPUT`, `tendsto_mul_optimalPUT`, `tendsto_mul_noSharedOptimalPUT` |
| `resolution.tex:6-12` | Definition 9 (mechanism decomposition) | `IsDecompositionMap`, `IsMechanismDecomposition` |
| `resolution.tex:24-35` | Lemma 6 (decomposition loss preservation) | `decompEstimator`, `isUnbiasedShared_decompEstimator_iff`, `schemeLoss_decompEstimator` |
| `resolution.tex:52-83` | Example 2 (`(4, 2)` resolution) | Repaired: `ex42Resolution`, `ex42ResMech`, `commCost_ex42ResMech`; Disproof of `{u, 6-u}`: `ex42_lit_not_partition`, `ex42_lit_not_resolutionClass` |
| `resolution.tex:87-93` | Theorem 7 (block design decomposition) | `blockResPrior`, `blockResMech`, `isMechanismDecomposition_blockResMech`, `commCost_blockResMech_eq_sum` |
| `resolution.tex:142-145` | Corollary 8 ($\alpha$-resolution communication cost) | Repaired: `commCost_blockResMech_fin_of_isAlphaResolution`; Disproof of `v α / k`: `not_cor_comm_alpha_res_literal`, `ex42_comm_alpha_res_literal_ne` |
| `Dec_SS.tex:10-35` | Theorem 9, Remark 4, Theorem 10, Corollary 11 (Baranyai resolution) | `baranyai_finpartition_hammingWeightVec`, `exists_minAlphaResolution_hammingWeightVec`, `exists_baranyai_resolution_optimalSS`, `commCost_blockResMech_ge_of_unbiasedOptimalPUT`, `baranyaiSS_one_bit_of_even` |
| `Dec_SS.tex:73-94` | Example 3 (`(4, 2)` cyclic-shift resolution) | `ex42CycResolution`, `ex42CycMech`, `ex42CycEstimator`, `commCost_ex42CycMech` |
| `Dec_SS.tex:106-109` | Proposition 12 (transitive group orbit resolution) | `orbitResolution_isResolution_completeDesign`, `cyclicShiftResolution`, `cyclicShiftMech`, `commCost_cyclicShiftMech_le_logb_v` |
| `Dec_SS.tex:149-155`, `appendix.tex:1-83` | Proposition 13 (exact cyclic-shift communication cost) | `commCost_cyclicShiftMech`, `commCost_cyclicShiftMech_four_two` |
| `Dec_other.tex:16-50` | Lemma 14, Corollary 15 (affine geometry resolution) | `Configuration.affineGeometryResolution`, `ag_params_and_oneResolution`, `ag_params_and_oneResolution_of_isPrimePow`, `ag_resolutionScheme_of_isResolution`, `exists_ag_resolutionScheme_of_isPrimePow` |
| `Dec_other.tex:62-98` | Lemma 16, Corollary 17 (Hadamard $3$-design resolution) | `hadamardThreeIncidence_eq_blockMatrix`, `hadamardThree_params_and_oneResolution`, `hadamardThree_resolutionScheme`, `hadamardThree_strict_ss_comm_improvement` |
| `Dec_other.tex:110-116` | Remark 5 (further resolutions) | `exists_hadamardThree_scheme_sylvester`, `exists_hadamardThree_scheme_paley`, `exists_hermitianUnital_resolutionScheme_of_isPrimePow`, `roundRobin_resolutionScheme` |

## Formalization Notes

Three minor, local, repairable discrepancies in the compiled source `arXiv:2307.03962v1` were
identified during formalization. For each item we formalized a standard-Lean-axiom refutation
(along with joint-hypothesis non-vacuity) and the repaired statement together with all downstream
results:

1. **Missing $\log_2$ in Corollary 8 (`resolution.tex:142-145`,
   `arXiv:2307.03962v1`):** The compiled statement writes $C(P_U, Q) = v\alpha / k$ instead of
   $\log_2(v\alpha / k)$, whereas the proof (`resolution.tex:147-148`) substitutes
   $|\mathcal{C}| = v\alpha / k$ into $C(P_U, Q) = \sum_{\mathcal{C}} \frac{|\mathcal{C}|}{b}
   \log_2 |\mathcal{C}|$.
   - *Formal refutation & non-vacuity (`Papers.arxiv_2307_03962.Errata`):*
     `Papers.arxiv_2307_03962.ex42_comm_alpha_res_literal_ne` (on the $(4, 2)$ $1$-resolution
     `ex42Resolution`, $C(P_U, Q) = 1 \ne 2 = 4 \cdot 1 / 2$),
     `Papers.arxiv_2307_03962.not_cor_comm_alpha_res_literal`, and
     `Papers.arxiv_2307_03962.nonvacuity_cor_comm_alpha_res`.
   - *Repaired statement (`Papers.arxiv_2307_03962.ResolutionScheme`):*
     `Papers.arxiv_2307_03962.commCost_blockResMech_fin_of_isAlphaResolution`, proving
     $C(P_U, Q) = \log_2(v\alpha / k)$.

2. **Off-by-one complement index $\{u, 6 - u\}$ in Example 2
   (`resolution.tex:56, 81`, `arXiv:2307.03962v1`):** For $1$-based columns $1, \dots, 6$ of the
   $4 \times 6$ incidence matrix $M$ in Example 1 (Eq. (23)), the literal pairs $\{u, 6 - u\}$ for
   $u \in [1:3]$ yield $\{1, 5\}$, $\{2, 4\}$, and $\{3\}$: column $6$ is missed and no submatrix
   has constant row sums. The explicit stochastic matrices $Q_1, Q_2, Q_3$ (`resolution.tex:61-79`)
   use the repaired complement pairs $\{u, 7 - u\}$ (`{1, 6}`, `{2, 5}`, `{3, 4}`).
   - *Formal refutation (`Papers.arxiv_2307_03962.Errata`):*
     `Papers.arxiv_2307_03962.ex42_lit_card_at_three`,
     `Papers.arxiv_2307_03962.ex42_lit_misses_six`,
     `Papers.arxiv_2307_03962.ex42_lit_not_partition`,
     `Papers.arxiv_2307_03962.ex42_lit_row_sums_not_const`, and
     `Papers.arxiv_2307_03962.ex42_lit_not_resolutionClass`.
   - *Repaired statement (`Papers.arxiv_2307_03962.Errata`, `ResolutionScheme`):*
     `Papers.arxiv_2307_03962.ex42_repaired_idx_partition`,
     `Papers.arxiv_2307_03962.ex42Resolution`, `Papers.arxiv_2307_03962.ex42ResMech`, and
     `Papers.arxiv_2307_03962.commCost_ex42ResMech` ($C(P_U, Q) = 1 < \log_2 6$).

3. **Asymptotic constant $\frac{1}{3}$ vs. $\frac{2}{3}$ for the Hermitian unital in Remark 5
   (`Dec_other.tex:112-113`, `arXiv:2307.03962v1`):** For the resolvable
   $(q^3 + 1, q^2(q^3 + 1)/(q + 1), q^2, q + 1, 1)$-block design with $v = q^3 + 1$ and $k = q + 1$,
   we have $v / k = q^2 - q + 1 \sim v^{2/3}$, so the resolution communication cost
   $\log_2(v / k)$ and optimal privacy regime $\epsilon \in [E(k, k+1; v), E(k-1, k; v)]$ satisfy
   $C(P_U, Q) \sim \frac{2}{3} \log_2 v$ and $\epsilon \sim \frac{2}{3} \ln v$ rather than
   $\frac{1}{3} \log_2 v$ and $\frac{1}{3} \ln v$.
   - *Formal verification & refutation (`Papers.arxiv_2307_03962.OtherResolutions`):*
     `Papers.arxiv_2307_03962.hermitianUnital_commCost_sub_two_thirds_tendsto`,
     `Papers.arxiv_2307_03962.hermitianUnital_optThresh_lower_sub_two_thirds_tendsto`,
     `Papers.arxiv_2307_03962.hermitianUnital_optThresh_upper_sub_two_thirds_tendsto`,
     `Papers.arxiv_2307_03962.hermitianUnital_not_tendsto_commCost_div_one_third`,
     `Papers.arxiv_2307_03962.hermitianUnital_one_third_log_not_optimal`, and
     `Papers.arxiv_2307_03962.hermitianUnital_not_tendsto_thresh_div_one_third`.

## Source & Attribution

- **Title**: *Achieving the Exactly Optimal Privacy-Utility Trade-Off With Low Communication Cost via Shared Randomness*
- **Author(s)**: Seung-Hyun Nam, Hyun-Young Park, Si-Hyeon Lee
- **Copyright**: Copyright © 2023 Seung-Hyun Nam, Hyun-Young Park, Si-Hyeon Lee (2023 arXiv preprint; journal version published in 2024, retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03962 (`arXiv:2307.03962v1`); DOI: https://doi.org/10.1109/tit.2024.3448475; IEEE Transactions on Information Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
