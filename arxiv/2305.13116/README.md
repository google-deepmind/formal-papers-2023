# The Rate-Distortion-Perception Trade-off with Side Information

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yassine Hamdi and Deniz Gündüz, *"The Rate-Distortion-Perception Trade-off with Side Information"* ([arXiv:2305.13116v1](https://arxiv.org/abs/2305.13116)).

## Scope

This package formalizes **100%** of the compiled mathematical content of `arXiv:2305.13116v1` (with a domain and threshold repair for Theorem 14 — compiled as Theorem 1 in standalone `Gaussian/main_file_Gaussian.tex` — documented in `## Formalization Notes` below):

- **Problem formulation & equivalence**:
  - Distortion measures and $n$-letter average distortion (`IsDistortionMeasure`, `seqDistortion`).
  - Finite and infinite common-randomness D-codes and E-D-codes (`DCode`, `EDCode`, `DCodeInf`, `EDCodeInf`) and their induced joint distributions (`dCodeLaw`, `edCodeLaw`, `dCodeInfLaw`, `edCodeInfLaw`).
  - Near-perfect and perfect realism achievability and uniform integrability (`IsDAchievableNearPerfect`, `IsDAchievablePerfect`, `IsEDAchievableNearPerfect`, `IsEDAchievablePerfect`, `IsDInfAchievableNearPerfect`, `IsDInfAchievablePerfect`, `IsEDInfAchievableNearPerfect`, `IsEDInfAchievablePerfect`, `IsUniformlyIntegrable`).
  - **Theorem 5** & **Remark 6**: full Dobrushin resampling equivalence between near-perfect and perfect realism across finite and infinite common-randomness D-codes and E-D-codes.
- **Main characterization**:
  - **Theorem 7**: full characterization $\overline{\mathcal{A}_{D,\infty}} = \overline{\mathcal{A}_{D,\infty,\mathrm{perf}}} = \overline{\mathcal{S}_{D,\infty}}$ (`closure_achievableSetDInf_eq_closure_singleLetterRegionDInf`, `closure_achievableSetDInfPerfect_eq_closure_singleLetterRegionDInf`) and the finite-common-randomness inner bound $\overline{\mathcal{S}_D} \subseteq \overline{\mathcal{A}_{D,\mathrm{perf}}} = \overline{\mathcal{A}_D}$ (`closure_singleLetterRegionD_subset_closure_achievableSetD`, `closure_singleLetterRegionD_subset_closure_achievableSetDPerfect`), including the time-sharing converse (`Converse.lean`), random-coding / soft-covering achievability (`SingleLetterKernels.lean`, `CodebookQ1.lean`, `AchievabilityQ1.lean`, `AchievabilityCode.lean`, and total-variation lemmas `lemma_get_expectation_out_of_TV`, `lemma_TV_joint_to_TV_marginal`, `lemma_TV_same_channel`, `lemma_TV_due_to_M_and_hatM`), and finite-partition $L^1$ martingale quantization (`Quantization.lean`).
  - **Corollary 8**: reduction of E-D-achievability to D-achievability for augmented source $((X, Z), Z)$, giving both the infinite-common-randomness characterization and the finite-common-randomness inner bound (`closure_achievableSetEDInf_eq_closure_singleLetterRegionEDInf`, `closure_singleLetterRegionED_subset_closure_achievableSetED`).
  - **Remark 9**: translation by $+I(X; Z) / \log 2$ into the no-side-information region when $I(X; Z) < \infty$ (`remark_finite_mutual_info`).
- **Bivariate Gaussian case**:
  - Squared-error uniform integrability under standard Gaussian marginals (`isUniformlyIntegrable_sqDist_gaussianReal`), single-letter Donsker–Varadhan converse (`condMutualInfoRV_ge_of_inSingleLetterDomainED_gaussian`), three-variable Gaussian witness (`exists_gaussian_singleLetter_witness`), zero-rate regime (`zero_mem_achievableSetDInfPerfect_of_ge`), six-way operational infimal rate equality (`gaussianInfRate_eq`), and **repaired Theorem 14** (Theorem 1 in `Gaussian/main_file_Gaussian.tex`; `theorem_gaussian_repaired`, `theorem_gaussian_nonneg_corr`, `exists_gaussian_witness`, `theorem_gaussian_neg_corr_counterexample`).

## Source & Attribution

- **Title:** The Rate-Distortion-Perception Trade-off with Side Information
- **Authors:** Yassine Hamdi, Deniz Gündüz
- **Copyright:** Original paper copyright (c) 2023 Yassine Hamdi and Deniz Gündüz.
- **Source:** [https://arxiv.org/abs/2305.13116](https://arxiv.org/abs/2305.13116) (`arXiv:2305.13116v1`)
- **License:** [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Warranty disclaimer (CC BY 4.0 §5):** The original material is provided as-is without warranties of any kind.
- **Adaptation notice:** This repository contains an AI-generated Lean 4 adaptation translating and formalizing the mathematical definitions, statements, and proofs into Lean 4; no endorsement by the original authors is implied.

## Formalization Notes

* **Theorem 14 (compiled as Theorem 1 in standalone `Gaussian/main_file_Gaussian.tex:3-14`, `arXiv:2305.13116v1`)**:
  The compiled statement asserts
  $R_D(\Delta) = R_{E\text{-}D}(\Delta) = \frac{1}{2}\log\bigl((1 - \eta^2) / (1 - \rho^2)\bigr)$
  with $\rho = 1 - \Delta / 2$ for all $\Delta \in (0, 2 - 2\eta]$, without stating the
  non-degeneracy correlation domain $\eta \in (-1, 1)$ or the threshold $\Delta \le 2 - 2|\eta|$
  (equivalently $\eta \ge 0$, where $\rho \ge \eta$ holds automatically). When $\eta < 0$ and
  $2 - 2|\eta| < \Delta \le 2 - 2\eta$ (for instance $\eta = -1/2$ and $\Delta = 7/4$, verified in
  `Papers.arxiv_2305_13116.theorem_gaussian_neg_corr_counterexample`), one has $|\rho| < |\eta|$
  so the unguarded formula is strictly negative, whereas the zero-rate sign-flipped decoder
  $Y_t = \mathrm{sgn}(\eta) Z_t$ achieves $R_D(\Delta) = R_{E\text{-}D}(\Delta) = 0$. The sharp
  repaired statement (`Papers.arxiv_2305_13116.theorem_gaussian_repaired`, together with the full
  range characterization `Papers.arxiv_2305_13116.gaussianInfRate_eq` for all $\eta \in (-1, 1)$
  and $\Delta > 0$, and the nonnegative-correlation special case
  `Papers.arxiv_2305_13116.theorem_gaussian_nonneg_corr`) restricts the positive-rate formula
  to $\Delta \in (0, 2 - 2|\eta|]$ and characterizes $R_D(\Delta) = R_{E\text{-}D}(\Delta) = 0$
  for $\Delta \ge 2 - 2|\eta|$.

## Modules

- [`Papers/arxiv_2305_13116/`](Papers/arxiv_2305_13116/) — top-level re-export umbrella.
- [`Defs.lean`](Papers/arxiv_2305_13116/Defs.lean) — distortion measures, finite/infinite common-randomness codes, induced laws, achievability sets, uniform integrability, single-letter domains/regions, and non-vacuity witnesses.
- [`RealismEquivalence.lean`](Papers/arxiv_2305_13116/RealismEquivalence.lean) — Dobrushin resampling equivalence (Remark 6 and Theorem 5).
- [`Converse.lean`](Papers/arxiv_2305_13116/Converse.lean) — single-letter time-sharing converse for $\overline{\mathcal{A}_{D,\infty,\mathrm{perf}}} \subseteq \overline{\mathcal{S}_{D,\infty}}$.
- [`SingleLetterKernels.lean`](Papers/arxiv_2305_13116/SingleLetterKernels.lean) — virtual rate $R'$ and factored single-letter Markov kernels for $Q^{(1)}$.
- [`CodebookQ1.lean`](Papers/arxiv_2305_13116/CodebookQ1.lean) — random codebook law, $Q^{(1)}$, likelihood-encoder Markov chain, and disintegration.
- [`AchievabilityQ1.lean`](Papers/arxiv_2305_13116/AchievabilityQ1.lean) — soft covering, virtual-message decoding error, and deterministic codebook selection.
- [`AchievabilityCode.lean`](Papers/arxiv_2305_13116/AchievabilityCode.lean) — TV lemmas, $Q^{(2)}$, extracted D-code $P^{(1)}$, and finite-CR inner bound $\mathcal{S}_D \subseteq \overline{\mathcal{A}_{D,\mathrm{perf}}}$.
- [`Quantization.lean`](Papers/arxiv_2305_13116/Quantization.lean) — finite-partition $L^1$ martingale quantization bridging $\mathcal{S}_{D,\infty}$ to $\overline{\mathcal{A}_{D,\infty}}$.
- [`MainResult.lean`](Papers/arxiv_2305_13116/MainResult.lean) — Theorem 7, Corollary 8, Remark 9, and non-vacuity witness.
- [`Gaussian.lean`](Papers/arxiv_2305_13116/Gaussian.lean) — squared-error uniform integrability and bivariate Gaussian source identities.
- [`GaussianSingleLetter.lean`](Papers/arxiv_2305_13116/GaussianSingleLetter.lean) — Gaussian single-letter Donsker–Varadhan converse, three-variable Gaussian witness, and zero-rate regime.
- [`GaussianRate.lean`](Papers/arxiv_2305_13116/GaussianRate.lean) — operational infimal rate equalities, repaired Theorem 14 (Theorem 1 in `Gaussian/main_file_Gaussian.tex`), counterexample, and non-vacuity witness.
