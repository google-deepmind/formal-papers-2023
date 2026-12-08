# Decentralized Online Learning for Random Inverse Problems Over Graphs (`arXiv:2303.11789v12`)

> This formalization is of v12 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Xiwei Zhang, Tao Li, Yan Chen, and
Qianyuan Long, *Decentralized Online Learning for Random Inverse Problems Over Graphs*
(`arXiv:2303.11789v12`, compiled source `ZLCL-arXiv-2026-3-30.tex`).

## Source & Attribution

- **Title**: *Decentralized Online Learning for Random Inverse Problems Over Graphs*
- **Author(s)**: Xiwei Zhang, Tao Li, Yan Chen, Qianyuan Long
- **Copyright**: Copyright © 2023 Xiwei Zhang, Tao Li, Yan Chen, Qianyuan Long (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.11789 (`arXiv:2303.11789v12`); arXiv cs.LG (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live in `namespace Papers.arxiv_2303_11789` and are exported by
[`Papers/arxiv_2303_11789/`](Papers/arxiv_2303_11789/):

- [`Defs.lean`](Papers/arxiv_2303_11789/Defs.lean): strong operator topology (`strongOpTopology`, `strongOpBorel`),
  random elements (`IsRandomElement`, `IsNormRandomElement`, `IsSOTRandomElement`), distributions,
  Bochner expectation, generalized conditional expectations (`IsGenCondExp`), shifted filtrations,
  independence / conditional independence, weighted graphs (`IsWeightedAdjMatrix`, `supportGraph`,
  `lapMatrix`), and Kronecker-Laplacian operators (`kroneckerId`, `diagOp`, `stackedOp`).
- [`RandomElements.lean`](Papers/arxiv_2303_11789/RandomElements.lean): Appendix B theory of random elements and
  conditional expectations (`isSOTRandomElement_iff_forall_eval` for Proposition B.1(a),
  `genSigma_eq_iSup_inner_hilbertBasis` for Lemma B.2 ,
  `genSigma_clm_apply_le` and `measurable_clm_apply_of_separable` for Proposition B.2
  , `IsAdaptiveSeq.norm`, `aestronglyMeasurable_clm_apply`,
  `condExp_clm_apply_ae`, `condIndepTwo_tail_of_indep`, `condExp_clm_apply_of_condIndep`).
- [`AlgorithmDefs.lean`](Papers/arxiv_2303_11789/AlgorithmDefs.lean): consensus+innovations decentralized online algorithm
  (`decentralizedIter`, `algDriftOp`), gradient computation for Laplacian-regularized losses
  (`gradient_laplacianRegLoss`), random difference equations (`randomDiffIter`, `opProd`),
  `IsLpqStable`, `Assumption1`–`Assumption2`, `Condition1`–`Condition3`, and consistency notions.
- [`RobbinsSiegmundHelper.lean`](Papers/arxiv_2303_11789/RobbinsSiegmundHelper.lean): self-contained Mathlib proof of the
  Robbins–Siegmund almost-supermartingale convergence theorem
  (`robbinsSiegmund_ae_summable_and_exists_tendsto`) used by `robbins_siegmund_lemmaA3`.
- [`KeyLemmas.lean`](Papers/arxiv_2303_11789/KeyLemmas.lean): Section 3.1 remarks and Appendix D lemmas
  (`robbins_siegmund_lemmaA3`, `not_isMeanSquareExpStable_id_sub_compactDiagOp` for Remark 3.1,
  `lemmaA7`, `lemmaA8`, `lemmaA10_strictlyPositive`, `lemmaA11_of_condition3`,
  `algFiltration_measurable_diagOp`, `lemma1_condExp_bounds`, `hhhlemma_block_bound`).
- [`DiffEqStability.lean`](Papers/arxiv_2303_11789/DiffEqStability.lean): asymptotic `L^{p,q}` stability of random
  difference equations (`lemma_wendingxing_general`, `lemma_wendingxing`) and Theorem 3.1
  (`theorem_dingliyi1`, ).
- [`StabilityChain.lean`](Papers/arxiv_2303_11789/StabilityChain.lean): Appendix C/D stability chain (`lemma_henandelemma`,
  `lemma_yibanxingdejieguo`).
- [`Convergence.lean`](Papers/arxiv_2303_11789/Convergence.lean): Section 3.2 stability lemma (`lemma_jihubiranshoulian`,
  ), main convergence theorem (`theorem_vnknoklfl`,
  ), and i.i.d. corollary (`corollary_xiaosirendetuilun`,
  ).
- [`ISTPE.lean`](Papers/arxiv_2303_11789/ISTPE.lean): Section 3.2 ISTPE quantitative bound (`istpe_quant_estimate`),
  repaired equivalence (`istpe_iff_uniform_pos_and_summable`), converse counterexample
  (`erratum_istpe_converse_counterexample`), and infinite-dimensional `ℓ²(ℕ)` non-vacuity witness
  (`convergence_nonvacuity_lp2`).
- [`RKHSDefs.lean`](Papers/arxiv_2303_11789/RKHSDefs.lean): RKHS section/evaluation/rank-one operators (`rkhsSec`,
  `rkhsRankOne`, `rkhsEvalOp`), decentralized RKHS algorithm (`rkhsIter`), `rkhsFiltration`, and
  `Assumption3`–`Assumption5`.
- [`RKHS.lean`](Papers/arxiv_2303_11789/RKHS.lean): Section 4 operator measurability (`lemma_rabdomelerkhs`, Lemma 4.1
  ), filtration equivalence (`rkhsFiltration_eq_algFiltration`), reductions
  to operator form, Theorem 4.1 (`theorem_rkhsdingli`), Corollary 4.1
  (`corollary_vnlllleleeemmem`), Corollary 4.2 (`corollary_rkhsdinglijjjjj`), and Tarrès–Yao
  covariance operator identity (`rkhs_covOp_identity`).
- [`GaussianExample.lean`](Papers/arxiv_2303_11789/GaussianExample.lean): Section 5 10-node weighted graph (`sec5Adj`,
  `connected_supportGraph_sec5Adj`, interpreting the L1326 misprint `a_{5,6} = a_{5,6} = 0.7` as
  `a_{5,6} = a_{6,5} = 0.7`) and joint infinite-dimensional Gaussian RKHS non-vacuity witness on
  `[-2, 4]` (`sec5_gaussian_nonvacuity`).
- [`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean): formal counterexamples on `NullMeasurableSpace`,
  `SimpleGraph.Connected`, and `RKHS.OfKernel` for the un-repaired `Condition3` claims in
  `arXiv:2303.11789v12`.

## Scope & Verification

- Every theorem and lemma is verified with zero `sorry`s strictly under **standard Lean axioms**
  (`propext`, `Classical.choice`, `Quot.sound`); no external axiomatized pillars (`megatheorem`)
  or conjecture assumptions are used.
- Two mathematically false un-repaired claims in `arXiv:2303.11789v12` are documented with formal
  counterexamples and exact repaired statements in [Formalization Notes](#formalization-notes).
- Algorithm 1 (, `ZLCL-arXiv-2026-3-30.tex` L1170–1197) and the Section 5
  simulation plots (`k1000.eps`, `k100000.eps`, `Laplacek1000.eps`, `Laplacek100000.eps`,
  `ZLCL-arXiv-2026-3-30.tex` L1403–1420) are numerical implementation pseudocode and empirical
  experiments outside the deductive theorem inventory; the underlying 10-node connected graph and
  infinite-dimensional Gaussian RKHS model are formally verified in
  [`GaussianExample.lean`](Papers/arxiv_2303_11789/GaussianExample.lean).

## Formalization Notes

The following mathematical claims in Xiwei Zhang, Tao Li, Yan Chen, and Qianyuan Long,
*Decentralized Online Learning for Random Inverse Problems Over Graphs* (`arXiv:2303.11789v12`,
compiled source `ZLCL-arXiv-2026-3-30.tex`), are mathematically
false as stated under their standing assumptions. For each item, a formal counterexample satisfying
every standing hypothesis is proved in Lean 4 alongside the repaired theorem under the exact
strengthened condition.

### 1. Section 3.2 Condition 3.3  (`b(k) - a(k)` vs `|b(k) - a(k)|`), Appendix D Lemma D.6, Lemma 3.2, Theorem 3.2, Corollary 3.1, Theorem 4.1, Corollaries 4.1–4.2, and Section 5 gains (`ZLCL-arXiv-2026-3-30.tex` L966–968, L1014–1060, L1264–1312, L1391, L1397, L3529–3538)

- **Compiled statement**: Condition  writes
  $\max\{a(k) - a(k+1), b(k) - a(k)\} = \mathcal{O}(a^2(k) + b^2(k))$ (`Condition3Unabs`, without
  absolute value on $b(k) - a(k)$), and Section 5 uses $a(k) = (k+1)^{-0.6}$, $b(k) = (k+1)^{-1}$
  (L1391, Gaussian noise) and $a(k) = (k+1)^{-0.8}$, $b(k) = (k+1)^{-0.9}$ (L1397, Laplace noise).
- **Counterexamples**:
  - `Papers.arxiv_2303_11789.section5_gains_satisfy_condition1_2_3Unabs_not_condition3`
    ([`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean)): the Section 5 Gaussian-experiment gains
    $a(k) = (k+1)^{-3/5}$, $b(k) = (k+1)^{-1}$ satisfy `Condition1`, `Condition2`, and
    un-absoluted `Condition3Unabs`, yet violate repaired `Condition3` (which requires
    $|b(k) - a(k)| = \mathcal{O}(a^2(k) + b^2(k))$).
  - `Papers.arxiv_2303_11789.section5_laplace_gains_satisfy_condition1_2_3Unabs_not_condition3`
    ([`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean)): the Section 5 Laplace-experiment gains
    $a(k) = (k+1)^{-4/5}$, $b(k) = (k+1)^{-9/10}$ likewise satisfy `Condition1`, `Condition2`, and
    `Condition3Unabs`, yet violate repaired `Condition3`.
  - `Papers.arxiv_2303_11789.erratum_lemmaA11_unabs_counterexample`
    ([`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean)): with $a(k) = 1/(8(k+1))$ and $b(k) = 1/(16 \cdot 2^k)$,
    `Condition1`, `Condition2`, and `Condition3Unabs` hold, yet Appendix D Lemma D.6 fails.
  - `Papers.arxiv_2303_11789.erratum_condition3Unabs_inconsistency_counterexample`
    ([`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean)): on a connected 2-node graph with the same gains and separable
    Hilbert spaces, every hypothesis of Section 3 Lemma 3.2,
    Theorem 3.2, and Corollary 3.1 holds under
    `Condition3Unabs`, yet consensus stability, mean-square consistency, and almost-sure consistency
    all fail.
  - `Papers.arxiv_2303_11789.erratum_rkhs_condition3Unabs_inconsistency_counterexample`
    ([`Errata.lean`](Papers/arxiv_2303_11789/Errata.lean)): the same failure persists for the Section 4 RKHS results on a connected
    2-node graph and separable 2-point RKHS with continuous kernel.
- **Repair**: Replacing `b(k) - a(k)` with `|b(k) - a(k)|` (`Condition3` in `AlgorithmDefs.lean`)
  restores Appendix D Lemma D.6 (`lemmaA11_of_condition3` in `KeyLemmas.lean`) and every Section 3
  and Section 4 convergence theorem (`Convergence.lean`, `RKHS.lean`), and holds for coupled gains
  such as $a(k) = b(k) = 1/(16(k+1))$ (`sec5_gaussian_nonvacuity` in `GaussianExample.lean`).

### 2. Section 3.2 ISTPE converse (`ZLCL-arXiv-2026-3-30.tex` L1077–1088)

- **Compiled statement**: In the discussion of the infinite-dimensional spatio-temporal persistence
  of excitation (ISTPE) condition, the paper claims equivalence between ISTPE and the two pointwise
  conditions (pointwise positivity of $\sum_j \mathbb{E}[\cdots]$ for every $x \neq 0$ and pointwise
  summable conditional convergence).
- **Counterexample**: `Papers.arxiv_2303_11789.erratum_istpe_converse_counterexample`
  ([`ISTPE.lean`](Papers/arxiv_2303_11789/ISTPE.lean)): even on the separable Hilbert space $X = \mathbb{R}$,
  $V = \mathrm{Fin}\;1$, $h = 1$, with $H(k) = (k+1)^{-1/2}\mathrm{id}$, every standing assumption
  holds and the pointwise block energy is strictly positive for all $k$ and converges to $0$
  (summable conditional error against $H_{\mathrm{bar}} = 0$), yet no strictly positive
  $\overline{H}$ satisfies ISTPE.
- **Repair**: Requiring a uniform positive lower bound $\delta(x) > 0$ (and joint adaptive
  summability) restores the exact equivalence (`istpe_iff_uniform_pos_and_summable` in `ISTPE.lean`).
