# Diophantine Conditions in the Law of the Iterated Logarithm for Lacunary Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2310.20257`, proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three minor intermediate calculation slips in Section 4 of Christoph Aistleitner,
Lorenz Frühwirth, and Joscha Prochno, *"Diophantine conditions in the law of the iterated logarithm
for lacunary systems"*, `arXiv:2310.20257` (`LiL_Lacunary.tex`).
None of these intermediate slips affects the validity or hypotheses of the main result (Theorem 1),
Lemma 2, Lemma 3, Corollary 4, or Lemma 5. Each item below cites the compiled `.tex` location in
`arXiv:2310.20257v1`, explains the mathematical discrepancy, points to a compiling Lean
counterexample satisfying the paper's standing assumptions, and identifies the amended theorem used
in the proof of Theorem 1.

---

### 1. Omitted Factor of `2` in the Half-Angle Cosine Decomposition (Section 4, line 579)

- **Compiled source location (`arXiv:2310.20257v1`)**: `LiL_Lacunary.tex`, Section 4, lines 573–582
  (display equation on line 579, echoed in lines 669 and 673).
- **Note**: Line 573 invokes the trigonometric identity
  $$\cos(2 \pi y) = 1 - 2 (\sin(\pi y))^2$$
  to rewrite $\sum_{j=0}^{d-1} \cos(2 \pi 2^j m x) = d - 2 \sum_{j=0}^{d-1} (\sin(\pi 2^j m x))^2$
  inside line 576. Substituting this identity produces a prefactor of $-2$ in front of the double
  sum $\sum_{m=1}^{M(i)} \sum_{j=0}^{d-1} (\sin(\pi 2^j m x))^2 \sum_{k \in \Delta_i^{(m)}} \cos(2 \pi 2^k x)$,
  whereas line 579 writes the term with prefactor $-1$.
- **Lean counterexample under standing assumptions**:
  - `Papers.arxiv_2310_20257.exists_counterexample_many_terms_2_standing`
    (`Papers/arxiv_2310_20257/MainTheorem.lean`) verifies at $\varepsilon = 1/2 \in (0, 1)$,
    $K = 1 > 0$, $d = \mathrm{chooseD}(1/2, 1)$ (satisfying the degree condition in Section 2, Step 1),
    $R = \mathrm{chooseR}(1/2)$ (satisfying the base condition in Section 2, Step 1), $i = 1$, and
    $x = 1 / (4 \cdot 2^R) \in (0, 1)$ that both factors in the `m = 1` summand are strictly
    positive, so the literal prefactor-`1` identity on line 579 fails strictly.
  - `Papers.arxiv_2310_20257.not_sum_block_dyadicCosinePoly_nu_decomp_without_two`
    (`Papers/arxiv_2310_20257/ShiftDecomposition.lean`) gives a direct evaluation counterexample at
    $d = 1$, $R = 2$, $\varepsilon = 1/2$, $i = 1$, $x = 1/8$.
- **Amended Lean statements**:
  - `Papers.arxiv_2310_20257.sum_block_dyadicCosinePoly_nu_decomp`
    (`Papers/arxiv_2310_20257/ShiftDecomposition.lean`) proves the exact identity with the restored
    factor $2$.
  - `Papers.arxiv_2310_20257.eventually_cos_discretization_error_le_one`
    (`Papers/arxiv_2310_20257/SlowPhaseDiscretization.lean`) and
    `Papers.arxiv_2310_20257.eventually_cosDefect_tail_le`
    (`Papers/arxiv_2310_20257/Resonance.lean`) carry the factor $2$ through the cell discretization
    and Gaposhkin Gaussian tail estimate, preserving the $\le i^{-2}$ defect measure bound because
    $2 S_{a,i} \le R^{i/2} / (5 d)$ still yields a super-convergent Gaussian tail
    $\le \exp(-25 d^2 \log \log R^i) + O(R^{-i/12})$.

---

### 2. Missing Factor of `2` Inside the Standard Normal Argument in Section 4 (lines 612–616)

- **Compiled source location (`arXiv:2310.20257v1`)**: `LiL_Lacunary.tex`, Section 4, lines 611–616
  (display inequality on line 615, echoed in lines 686 and 690).
- **Note**: Line 612 bounds the measure of
  $$\left\{ x \in [0, 1] : \sum_{k=1}^{R^i} \cos(2 \pi 2^k x) \ge \frac{\sqrt{\varepsilon}}{2} \sqrt{2 R^i \log \log R^i} \right\}.$$
  Applying Lemma 5 with equal weights $\lambda_k = R^{-i/2}$
  ($\Lambda_N^{1/4} = R^{-i/8}$) requires rewriting the left-hand side as the unit-variance sum
  $\sqrt{2} \sum_{k=1}^{R^i} R^{-i/2} \cos(2 \pi 2^k x)$, for which the corresponding threshold is
  $$y_i = \sqrt{2} \cdot R^{-i/2} \cdot \frac{\sqrt{\varepsilon}}{2} \sqrt{2 R^i \log \log R^i} = \sqrt{\varepsilon \log \log R^i}.$$
  Line 613 omits the product $\sqrt{2} \cdot \sqrt{2} = 2$ and writes
  $1 - \Phi\bigl(\frac{\sqrt{\varepsilon}}{2} \sqrt{\log \log R^i}\bigr)$ (with exponent
  $-\frac{\varepsilon}{8} \log \log R^i$, and $-\frac{\varepsilon}{4} \log \log R^i$ in line 614).
  With the true threshold $y_i = \sqrt{\varepsilon \log \log R^i}$, the Gaussian upper tail
  satisfies $1 - \Phi(y_i) \le \frac{1}{\sqrt{2 \pi} y_i} e^{-y_i^2 / 2} = O\bigl(i^{-\varepsilon / 2} / \sqrt{\log i}\bigr)$.
  Combined with the upper bound $2^{-h_i} \le (10 d 2^d \lceil i^{1 - \varepsilon} \rceil)^{-1} \le i^{-1 + \varepsilon}$
  from line 595, the left-hand side on line 615 is
  $O\bigl(i^{-(1 - \varepsilon / 2)} / \sqrt{\log i}\bigr) = o\bigl(i^{-(1 - \varepsilon / 2)}\bigr)$,
  which is strictly smaller than the literal right-hand side $i^{-(1 - \varepsilon / 2)}$ of line
  615 for every sufficiently large $i$.
- **Lean counterexamples under standing assumptions**:
  - `Papers.arxiv_2310_20257.eventually_mainCosine_tail_lt_literal_bound` and
    `Papers.arxiv_2310_20257.not_eventually_literal_lower_bound_p`
    (`Papers/arxiv_2310_20257/Resonance.lean`) prove that for all parameters $d \ge 1$, $R \ge 2$,
    and $\varepsilon \in (0, 1]$, the left-hand side on line 615 is strictly less
    than $1 / i^{1 - \varepsilon / 2}$ for all sufficiently large $i$.
  - `Papers.arxiv_2310_20257.exists_counterexample_literal_lower_bound_p`
    (`Papers/arxiv_2310_20257/Resonance.lean`) instantiates the standing parameter choices
    $\varepsilon = 1/2$, $K = 1$, $d = \mathrm{chooseD}(1/2, 1)$, $R = \mathrm{chooseR}(1/2)$ and
    shows that the literal bound fails for every sufficiently large $i$.
- **Amended Lean statements**:
  - `Papers.arxiv_2310_20257.eventually_mainCosine_tail_ge`
    (`Papers/arxiv_2310_20257/Resonance.lean`) uses $2^{-h_i} \ge i^{-1 + 5 \varepsilon / 6}$
    together with $1 - \Phi\bigl(\sqrt{\varepsilon \log \log R^i}\bigr) - O(R^{-i/8}) \ge i^{-7 \varepsilon / 12}$
    to establish the lower bound $1 / i^{1 - \varepsilon / 4}$ for all sufficiently large $i$.
  - `Papers.arxiv_2310_20257.eventually_volumeReal_blockEventA_ge` and
    `Papers.arxiv_2310_20257.tsum_volume_blockEventA_succ_eq_top`
    (`Papers/arxiv_2310_20257/Resonance.lean`) deduce
    $\lambda(A_i) \ge i^{-(1 - \varepsilon / 4)} - 2 i^{-2}$ and hence $\sum_{i=1}^\infty \lambda(A_i) = \infty$
    for every $\varepsilon \in (0, 1]$, proving the block-sum and conditional-expectation lower
    bounds unchanged.

---

### 3. Block-to-Cumulative Normalizer Limit along `N(i)` (Section 4, lines 465–467)

- **Compiled source location (`arXiv:2310.20257v1`)**: `LiL_Lacunary.tex`, Section 4, lines 460–468.
- **Note**: For fixed integer $R \ge 2$ and block endpoint
  $N(i) = \frac{R^{i+1} - R}{R - 1}$, the ratio $R^i / N(i)$ converges as $i \to \infty$ to
  $(R - 1) / R < 1$. Consequently, the normalizer ratio in line 465 satisfies
  $$\lim_{i \to \infty} \frac{\sqrt{2 R^i \log \log R^i}}{\sqrt{2 N(i) \log \log N(i)}} = \sqrt{\frac{R - 1}{R}} < 1,$$
  rather than converging to $1$ as annotated in the underbrace of line 465. Because of the extra
  factor $\sqrt{(R - 1) / R}$, the asymptotic lower bound from lines 464–466 is
  $$\left(\frac{d \sqrt{\varepsilon}}{2} - 2\right) \sqrt{\frac{R - 1}{R}} - \frac{d}{\sqrt{2 R}}.$$
  Under the condition $R > 8 / \varepsilon$ (Section 2, Step 1) alone, when $\varepsilon$ is close to $1$
  (so $R$ can be as small as $10$), $\frac{1}{2}\sqrt{(R - 1) / R} - \frac{1}{\sqrt{2 R}}$ can dip
  slightly below $\frac{1}{4}$, so line 467 ($\ge \frac{d \sqrt{\varepsilon}}{4} - 2$) need not hold
  without choosing $R$ slightly larger (or replacing $1/4$ by $1/5$).
- **Lean counterexamples under standing assumptions**:
  - `Papers.arxiv_2310_20257.not_tendsto_lilDenom_pow_div_blockEnd_one`
    (`Papers/arxiv_2310_20257/MainTheorem.lean`) proves that for every $R \ge 2$, the normalizer
    ratio in line 465 does not converge to $1$.
  - `Papers.arxiv_2310_20257.exists_counterexample_line467_bound`
    (`Papers/arxiv_2310_20257/MainTheorem.lean`) exhibits $\varepsilon = 8/9 \in (0, 1)$,
    $K = 1/2 > 0$, $R = 10 > 8 / \varepsilon = 9$ (satisfying $R > 8 / \varepsilon$), and $d = 20$
    (satisfying the degree condition), for which
    $(d \sqrt{\varepsilon} / 2 - 2)\sqrt{(R - 1) / R} - (d / \sqrt{2})(1 / \sqrt{R}) < d \sqrt{\varepsilon} / 4 - 2$.
- **Amended Lean statements**:
  - `Papers.arxiv_2310_20257.tendsto_lilDenom_pow_div_blockEnd` and
    `Papers.arxiv_2310_20257.ae_limsup_real_abs_sum_nSeq_dyadicCosinePoly_ge`
    (`Papers/arxiv_2310_20257/MainTheorem.lean`) establish the exact limit $\sqrt{(R - 1) / R}$ and
    the general almost-everywhere lower bound
    $(d \sqrt{\varepsilon} / 2 - 2)\sqrt{(R - 1) / R} - d / \sqrt{2 R}$ for all $d \ge 1$,
    $R \ge 2$, and $\varepsilon \in (0, 1]$.
  - `Papers.arxiv_2310_20257.ae_limsup_real_abs_sum_ge_div_five_of_eight_div_lt` proves that the
    condition $R > 8 / \varepsilon$ always yields the lower bound
    $d \sqrt{\varepsilon} / 5 - 2$, while
    `Papers.arxiv_2310_20257.ae_limsup_real_abs_sum_ge_div_four_of_sixteen_div_lt` recovers the
    exact line-467 bound $d \sqrt{\varepsilon} / 4 - 2$ whenever $R \ge 17$ and $R > 16 / \varepsilon$.
  - Since $R$ is an internal construction parameter chosen freely in terms of $\varepsilon$,
    `Papers.arxiv_2310_20257.exists_trigPoly_lacunary_diophantine_lil` sets
    $R = \max(17, \lfloor 16 / \varepsilon \rfloor + 1)$ and proves Theorem 1 in its
    exact published form without additional hypotheses.

## Source & Attribution

- **Title**: *Diophantine conditions in the law of the iterated logarithm for lacunary systems*
- **Author(s)**: Christoph Aistleitner, Lorenz Frühwirth, Joscha Prochno
- **Copyright**: Copyright © 2023–2024 Christoph Aistleitner, Lorenz Frühwirth, Joscha Prochno (2023 arXiv preprint v1; published 2024 in *Probability Theory and Related Fields*; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.20257v1 (`arXiv:2310.20257v1`, 2023 preprint); published version DOI: https://doi.org/10.1007/s00440-024-01272-6 (*Probability Theory and Related Fields*, 2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv_2310_20257/` reside in `namespace Papers.arxiv_2310_20257` and
are verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero
external megatheorems and zero unproved conjecture hypotheses. Every compiled theorem, lemma,
corollary, and construction in `LiL_Lacunary.tex` is formalized:

- **Theorem 1 (Section 1, lines 143–152)**:
  For every $\varepsilon \in (0, 1)$ and $K \in (0, \infty)$, there exist a nonzero mean-zero real
  trigonometric polynomial $f : \mathbb{R} \to \mathbb{R}$ (`IsRealTrigPoly`, proved equivalent to
  membership in the zero-mean Fourier mode span on `AddCircle (1 : ℝ)`) and a Hadamard lacunary
  sequence $(n_k)_{k \ge 1}$ of positive integers such that for all positive integers $a \ne b$,
  $$L(N, a, b, c) = O\!\left(\frac{N}{(\log N)^{1 - \varepsilon}}\right)$$
  uniformly in $c \in \mathbb{Z}_{\ge 0}$, and for Lebesgue-almost every $x \in [0, 1]$,
  $$\limsup_{N \to \infty} \frac{\left|\sum_{k=1}^N f(n_k x)\right|}{\sqrt{2 N \log \log N}} \ge K \|f\|_2.$$
  Exported in `IsBoundedUnder`-certified real `Filter.limsup` form on `[0, 1]`
  (`exists_trigPoly_lacunary_diophantine_lil`), `EReal` `Filter.limsup` form
  (`exists_trigPoly_lacunary_diophantine_lil_ereal`), `unitInterval` probability-space form
  (`exists_trigPoly_lacunary_diophantine_lil_unitInterval`), and as a concrete active witness at
  $\varepsilon = 1/2$, $K = 2$ (`exists_mainTheorem_witness_half`).
- **Lemma 2 (Section 2, lines 224–249)**:
  Non-dyadic global $O(1)$ bound (`exists_ncard_nSeq_le_of_div_ne_two_zpow`), cross-block dyadic
  $O(1)$ double-series bound (`exists_sum_offDiag_block_nSeq_le`), and intra-block resonant
  $R^i / \lceil i^{1 - \varepsilon} \rceil - r + O(i^2)$ and non-resonant $O(i^2)$ bounds
  (`exists_abs_card_block_nSeq_sub_le_of_div_eq_two_zpow`,
  `card_block_nSeq_le_of_div_eq_two_zpow_of_forall_ne`).
- **Lemma 3 (Section 2, lines 254–260; Zygmund)**:
  Uniform $O(1)$ difference-equation bound for Hadamard lacunary sequences
  (`PaperLib/Analysis/SpecificLimits/LacunaryDifference.lean`, re-exported for $1$-indexed
  sequences in `DiophantineCrossBlock.lean`).
- **Corollary 4 (Section 2, lines 404–406)**:
  Uniform $O(N / (\log N)^{1 - \varepsilon})$ bound on $L(N, a, b, c)$ for `nSeq R ε` when $a \ne b$
  (`exists_diophantineCount_nSeq_le`, `isBigO_diophantineCount_nSeq`).
- **Lemma 5 (Section 3, lines 428–438; Gaposhkin)**:
  Quantitative $O(\Lambda_N^{1/4})$ Berry–Esseen estimate for weighted dyadic cosine sums
  $\sqrt{2} \sum_{k=1}^N \lambda_k \cos(2 \pi 2^k x)$ on $(0, 1)$
  (`ProbabilityTheory.sSup_abs_volumeReal_Ioo_dyadicCosSum_lt_sub_cdf_le` in
  `PaperLib/Probability/CentralLimitTheorem/DyadicBerryEsseen.lean`, re-exported in
  `Papers.arxiv_2310_20257` via `Resonance.lean`).
- **Erdős–Gál upper LIL (Section 1 line 76 & Section 4 line 454)**:
  Proved from scratch via Riesz-product Chernoff bounds and dyadic maximal chaining under standard
  Lean axioms (`ae_limsup_real_abs_lacunaryCosSum_le`, `ae_limsup_real_abs_sum_nSeq_dyadicCosinePoly_le`).

Three minor intermediate calculation slips in Section 4 (lines 465–467, line 579, and lines
612–616) are documented with compiling counterexamples and amended statements in
`## Formalization Notes`.

## Shared Mathematical Foundations Used

The formalization states theorems on shared carriers from `Mathlib`, `TauCeti`, and `PaperLib`:

- `Real.IsLacunarySeq` (`PaperLib.Analysis.SpecificLimits.Lacunary`) and Zygmund's lacunary
  difference bound (`PaperLib.Analysis.SpecificLimits.LacunaryDifference`)
- `unitInterval` and `TauCeti.unitInterval.dyadicFiltration`
  (`TauCeti.MeasureTheory.Constructions.UnitInterval.Dyadic`)
- `ProbabilityTheory.iIndepSet`, `MeasureTheory.condExp`, `ProbabilityTheory.IdentDistrib`,
  dyadic periodicity and filtration independence
  (`PaperLib.Probability.Independence.DyadicPeriodicity`), and the second Borel–Cantelli lemma
  (`PaperLib.Probability.Independence.BorelCantelli`)
- Gaposhkin's dyadic Berry–Esseen theorem
  (`PaperLib.Probability.CentralLimitTheorem.DyadicBerryEsseen`) and Mills-ratio /
  Gordon–Birnbaum normal tail bounds (`PaperLib.Probability.GaussianTail.MillsRatio`,
  `PaperLib.Probability.GaussianTail.GordonBirnbaum`)
- `AddCircle (1 : ℝ)` `fourier`, `MeasureTheory.eLpNorm`, `Asymptotics.IsBigO`, and `Filter.limsup`

## Section-to-Module Mapping

| Paper section (`LiL_Lacunary.tex`) | Module | Principal declarations |
|:--- |:--- |:--- |
| Section 2, Steps 1–3 | `Papers/arxiv_2310_20257/Construction.lean` | `chooseD`, `chooseR`, `blockEnd`, `block`, `subBlockCount`, `subBlock`, `superScale`, `nSeq`, `three_halves_mul_nSeq_le_succ` |
| Section 1 & Section 4 (line 485) | `Papers/arxiv_2310_20257/TrigPoly.lean` | `IsRealTrigPoly`, `isRealTrigPoly_iff_mem_span_fourier`, `dyadicCosinePoly`, `eLpNorm_two_dyadicCosinePoly_toReal`, `abs_dyadicCosinePoly_sub_le` |
| Section 1, Lemma 3, Lemma 2(i)–(ii) | `Papers/arxiv_2310_20257/DiophantineCrossBlock.lean` | `diophantineCount`, `isLacunarySeq_nSeq_succ`, `exists_ncard_nSeq_le_of_div_ne_two_zpow`, `exists_sum_offDiag_block_nSeq_le` |
| Lemma 2(iii)(a)–(b) & Corollary 4 | `Papers/arxiv_2310_20257/Diophantine.lean` | `exists_abs_card_block_nSeq_sub_le_of_div_eq_two_zpow`, `card_block_nSeq_le_of_div_eq_two_zpow_of_forall_ne`, `exists_diophantineCount_nSeq_le`, `isBigO_diophantineCount_nSeq` |
| Section 4, lines 471–540 ($\mathcal{F}_i$, $Y_i$, $Z_i$, $A_i$, $\nu_k$) | `Papers/arxiv_2310_20257/BlockMartingale.lean` | `blockFiltration`, `blockSumY`, `blockCondExpZ`, `limsup_abs_blockSumY_iff_blockCondExpZ`, `blockEventA`, `iIndepSet_blockEventA_succ`, `nuSeq`, `blockSumNu`, `volumeReal_blockEventA_ge_blockSumNu_Icc` |
| Section 4, lines 541–582 | `Papers/arxiv_2310_20257/ShiftDecomposition.lean` | `erdosFortet_identity`, `subBlockShiftError`, `abs_sum_subBlockShiftError_le`, `slowCosWeight`, `slowSinWeight`, `sum_block_dyadicCosinePoly_nu_decomp` |
| Section 4, lines 593–657 & 668–671 ($h_i$, discretization) | `Papers/arxiv_2310_20257/SlowPhaseDiscretization.lean` | `cutoffExp`, `cosSlowSample`, `sinSlowSample`, `cosNormWeight`, `sinNormWeight`, `eventually_cos_discretization_error_le_one`, `eventually_sin_discretization_error_le_one` |
| Section 1 & Section 4 (Erdős–Gál upper LIL) | `Papers/arxiv_2310_20257/LacunaryChernoff.lean`, `DyadicMaximal.lean`, `UpperLil.lean` | `exists_lacunaryCosSum_chernoff`, `exists_lacunaryCosSum_maximal_tail`, `ae_limsup_real_abs_lacunaryCosSum_le`, `ae_limsup_real_abs_sum_nSeq_dyadicCosinePoly_le` |
| Section 4, lines 601–617 & 659–692 | `Papers/arxiv_2310_20257/Resonance.lean` | `sSup_abs_volumeReal_Ioo_dyadicCosSum_lt_sub_cdf_le`, `volumeReal_Icc_cutoffExp_cosSum_block_eq_Icc`, `eventually_mainCosine_tail_ge`, `eventually_cosDefect_tail_le`, `eventually_sinDefect_tail_le`, `tsum_volume_blockEventA_succ_eq_top`, `ae_limsup_abs_blockSumY_ge` |
| Section 4, lines 456–469 & Section 1, Theorem 1 | `Papers/arxiv_2310_20257/MainTheorem.lean` | `tendsto_lilDenom_pow_div_blockEnd`, `ae_limsup_real_abs_sum_ge_div_five_of_eight_div_lt`, `ae_limsup_real_abs_sum_ge_div_four_of_sixteen_div_lt`, `exists_trigPoly_lacunary_diophantine_lil`, `exists_mainTheorem_witness_half` |
| Umbrella export | `Papers/arxiv_2310_20257/` | Re-exports all twelve modules above |
