# Fundamental Limits of Multiple Sequence Reconstruction from Substrings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record minor statement discrepancies identified while formalizing Kel Levick and
Ilan Shomorony, *Fundamental Limits of Multiple Sequence Reconstruction from Substrings*
(`arXiv:2305.05820v1`, `main.tex`), together with the corresponding
Lean 4 counterexamples and amended statements in `namespace Papers.arxiv_2305_05820`. None of
these discrepancies alters the main feasibility thresholds of Theorem 1.

---

### 1. Appendix A, Lemma 4 (`\label{lm:independent}`, `main.tex` line 872): Offset Condition $d - c \ne b - a$ vs. $|d - c| > 1$

- **Source location**: `main.tex`, Appendix A, lines
  871–874 (`arXiv:2305.05820v1`):
  > *"... where $P_{i,j}(a,b,c,d) = \Pr(\mathbf{x}_i(a) = \mathbf{x}_j(c), \mathbf{x}_i(b) = \mathbf{x}_j(d))$ is shown in the following lemma to be upper-bounded by $n^{-2\beta}$ when $d - c \ne b - a$."*
  > **Lemma 4**: *"For any two sequences $\mathbf{x}_i, \mathbf{x}_j$ and indices $a, b, c, d$, with $b > a$ and either $b - a > 1$ or $|d - c| > 1$, the probability that $\mathbf{x}_i(a) = \mathbf{x}_j(c)$ and $\mathbf{x}_i(b) = \mathbf{x}_j(d)$ is upper-bounded by $n^{-2\beta}$."*
- **Note**: In the sentence immediately preceding Lemma 4 (line 871), in the
  definition of event $\mathcal{B}$ (Section IV, lines 443–445 and 479), and inside the proof of
  Lemma 4 (line 881, where the proof requires distinct overlap lengths $t_i = k - (b - a) \ne
  k - (d - c) = t_j$), the condition is that the offsets differ: $d - c \ne b - a$. In the
  displayed statement of Lemma 4 (line 873), this was written as *"either $b - a > 1$ or
  $|d - c| > 1$"*. When $d - c = b - a$ with $1 < b - a < k$, the two overlapping $k$-mer matches
  $\mathbf{x}_i(a) = \mathbf{x}_j(c)$ and $\mathbf{x}_i(b) = \mathbf{x}_j(d)$ coincide on their
  $(k - (b - a))$-bit overlap without requiring any self-periodic subword collision in either
  sequence, so the joint probability is $2^{-(k + (b - a))} > 2^{-2k}$.
- **Lean 4 counterexample**: `Papers.arxiv_2305_05820.errata_lemma_independent_same_offset_counterexample`
  in `Papers/arxiv_2305_05820/OverlapRepeat.lean` evaluates the case $m = 2$, $n = 5$, $k = 3$,
  $i = 0$, $j = 1$, $a = c = 0$, $b = d = 2$ (where $b - a = d - c = 2 > 1$ and $2 < k = 3$),
  showing that
  $$\Pr(\mathbf{x}_0(0) = \mathbf{x}_1(0) \land \mathbf{x}_0(2) = \mathbf{x}_1(2)) = 2^{-5} = \frac{1}{32} > 2^{-6} = 2^{-2k}.$$
- **Formalized statement**: `Papers.arxiv_2305_05820.lemma_independent` (and
  `sourceProb_two_kmerAt_eq_of_offset_ne`) in `Papers/arxiv_2305_05820/OverlapRepeat.lean` proves
  that for any $i \ne j$, $a \le b$, and $d - c \ne b - a$ in $\mathbb{Z}$,
  $$\Pr(\mathbf{x}_i(a) = \mathbf{x}_j(c) \land \mathbf{x}_i(b) = \mathbf{x}_j(d)) = 2^{-2k}.$$

---

### 2. Section IV (`main.tex` line 656): Binomial Bound $\binom{m}{c} \le (m / c)^c$

- **Source location**: `main.tex`, Section IV, lines
  651–656 (`arXiv:2305.05820v1`):
  $$\Pr(\mathcal{E}_c \cap \bar{\mathcal{A}} \cap \bar{\mathcal{B}} \cap \bar{\mathcal{C}} \cap \bar{\mathcal{D}}) \le \binom{m}{c} n^c (cn)^c n^{-\beta c} \le m^c n^{2c} n^{-\beta c} = n^{c(\alpha + 2 - \beta)},$$
  *"where we used the fact that $\binom{m}{c} \le (m / c)^c$."*
- **Note**: The elementary Stirling upper bound on binomial coefficients is
  $\binom{m}{c} \le \frac{m^c}{c!} \le \left(\frac{e m}{c}\right)^c$ rather than
  $\left(\frac{m}{c}\right)^c$; for example, at $m = 4, c = 2$, $\binom{4}{2} = 6 > (4 / 2)^2 = 4$.
  In addition, when selecting $c$ distinct maximal shared subpath start nodes among a subset $S$ of
  $c$ sequences ($|S| = c$), multiple shared subpaths can connect the same pair of sequences in $S$
  (as in Figure 2(a) for $c = 2$), so the $c$ start-node matches are drawn as an unordered
  $c$-element subset of the $c^2 (n + 1 - k)^2$ position pairs in $S$, giving
  $\binom{m}{c} \binom{c^2 (n + 1 - k)^2}{c} \le \frac{m^c}{c!} \frac{c^{2c} n^{2c}}{c!} \le (e^2 m n^2)^c$.
  Because $(e^2 m n^2 2^{-k})^c \le (2 e^2 n^{\alpha + 2 - \beta})^c$ decays geometrically for
  every $\beta > \alpha + 2$, the constant factor $e^2$ does not change the threshold
  $\beta > \alpha + 2$.
- **Lean 4 counterexample**: `Papers.arxiv_2305_05820.errata_choose_four_two_gt_div_pow` in
  `Papers/arxiv_2305_05820/Achievability.lean` verifies $\neg \left(\binom{4}{2} \le (4 / 2)^2\right)$.
- **Formalized statement**: `Papers.arxiv_2305_05820.sourceProb_errorEventAtDistance_inter_compl_events_le_choose`
  and `Papers.arxiv_2305_05820.sourceProb_errorEventAtDistance_inter_compl_events_le` in
  `Papers/arxiv_2305_05820/Achievability.lean`.

---

### 3. Section IV (`main.tex` lines 487–491) & Section V (`main.tex` lines 742–743): Boundary Positions in Same-Position Splicing ($\mathcal{D} \Rightarrow \mathcal{E}$)

- **Source location**: `main.tex`, Section IV lines
  487–491 and Section V lines 741–743 (`arXiv:2305.05820v1`):
  > *"Note that $\mathcal{D} \Rightarrow \mathcal{E}$, because when $\mathbf{x}_i(a) = \mathbf{x}_j(a)$, we can replace $\mathbf{x}_i$ and $\mathbf{x}_j$ in $\mathcal{X}$ with $\tilde{\mathbf{x}}_i = \mathbf{x}_i[1 : a-1]\mathbf{x}_j[a : n]$ and $\tilde{\mathbf{x}}_j = \mathbf{x}_j[1 : a-1]\mathbf{x}_i[a : n]$, and it is simple to check that $\mathcal{Y}(\tilde{\mathcal{X}}) = \mathcal{Y}(\mathcal{X})$."*
- **Note**: At the boundary position $a = 1$ (0-indexed $a = 0$) or
  $a = n - k + 1$ (0-indexed $a = n - k$), or whenever $\mathbf{x}_i$ and $\mathbf{x}_j$ agree on
  the entire prefix before $a$ or on the entire suffix after $a$, the spliced pair
  $\{\tilde{\mathbf{x}}_i, \tilde{\mathbf{x}}_j\}$ equals $\{\mathbf{x}_j, \mathbf{x}_i\}$, so
  $\tilde{\mathcal{X}}$ is a relabeling of $\mathcal{X}$ rather than a distinct reconstruction.
- **Lean 4 counterexamples**:
  `Papers.arxiv_2305_05820.errata_spliceEnsemble_zero_sameUpToRelabeling` and
  `Papers.arxiv_2305_05820.errata_eventD_not_subset_errorEvent` in
  `Papers/arxiv_2305_05820/Converse.lean` (exhibiting an ensemble for $m = 2, n = 3, k = 2$ in
  `eventD 2 3 2` that is uniquely reconstructible up to relabeling, so it is not in
  `errorEvent 2 3 2`).
- **Formalized statement**: `Papers.arxiv_2305_05820.not_sameUpToRelabeling_spliceEnsemble` and
  `Papers.arxiv_2305_05820.mem_errorEvent_of_flanked_samePos_match` in
  `Papers/arxiv_2305_05820/Converse.lean` restrict to interior window positions $0 < a < n - k$
  with differing flanking bits $x_i(a - 1) \ne x_j(a - 1)$ and $x_i(a + k) \ne x_j(a + k)$
  (`flankedSamePosCount`), which reduces $\mathbb{E}[V]$ by a constant factor of $1/4$ (on $n - k - 1$
  interior positions) while preserving the upper bound $\mathbb{E}[(V^\circ)^2] \le \mathbb{E}[V^2]$
  and the converse threshold $\beta < 2\alpha + 1$.

---

### 4. Section V (`main.tex` lines 785–796): Boundary & Unflanked Segments in Double-Crossover Middle Swap ($\mathcal{H} \Rightarrow \mathcal{E}$)

- **Source location**: `main.tex`, Section V, lines
  785–796 (`arXiv:2305.05820v1`):
  > *"Essentially, we have two repeated $k$-mers across sequences $\mathbf{x}_i$ and $\mathbf{x}_j$, and the gap between them is the same in both sequences. Given $\mathcal{H}$, an incorrect reconstruction exists because we can swap the middle parts of $\mathbf{x}_i$ and $\mathbf{x}_j$, creating $\tilde{\mathbf{x}}_i = \mathbf{x}_i[1:a-1]\mathbf{x}_j[c:c+b-a-1]\mathbf{x}_i[b:n]$ and $\tilde{\mathbf{x}}_j = \mathbf{x}_j[1:c-1]\mathbf{x}_i[a:b-1]\mathbf{x}_j[c+b-a:n]$."*
- **Note**: Without separation between the two matched $k$-mers ($b - a > k$) and
  non-empty distinct prefix/interior flanking symbols outside the shared segments, swapping the
  middle segments between $\mathbf{x}_i$ and $\mathbf{x}_j$ can produce $\{\tilde{\mathbf{x}}_i,
  \tilde{\mathbf{x}}_j\} = \{\mathbf{x}_j, \mathbf{x}_i\}$, which is merely a relabeling of
  $\mathcal{X}$. Consequently, $\mathcal{H} \not\subseteq \mathcal{E}$ in general.
- **Lean 4 counterexamples**:
  `Papers.arxiv_2305_05820.errata_swapMiddleEnsemble_zero_sameUpToRelabeling` and
  `Papers.arxiv_2305_05820.errata_eventH_not_subset_errorEvent` in
  `Papers/arxiv_2305_05820/DoubleMatch.lean`: for $m = 2$, $n = 5$, $k = 2$, the ensemble
  `errataHX = [00010, 00110]` belongs to `eventH 2 5 2` (witnessed by $i = 0, j = 1, a = 0,
  b = 3, c = 0$, where `swapMiddleEnsemble errataHX 0 1 0 3 0` swaps the two sequences), yet
  `Reconstructs 2 errataHX` holds, proving `¬ (eventH 2 5 2 ⊆ errorEvent 2 5 2)`.
- **Formalized statement**: `Papers.arxiv_2305_05820.not_sameUpToRelabeling_swapMiddleEnsemble`,
  `Papers.arxiv_2305_05820.mem_errorEvent_of_flanked_double_match`, and
  `Papers.arxiv_2305_05820.setOf_flankedDoubleMatchCount_pos_subset_errorEvent` in
  `Papers/arxiv_2305_05820/DoubleMatch.lean` restrict to triples $(a_1, a_2, a_3)$ in
  `doubleMatchBox` (where $a_1 \ge 1$ and $a_1 + k < a_2$) with differing flanking coordinates
  $x_i(0) \ne x_j(0)$ and $x_i(a_1 + k) \ne x_j(a_3 + k)$ (`flankedDoubleMatchCount` $U^\circ$).
  This reduces $\mathbb{E}[U^\circ]$ relative to $\mathbb{E}[U]$ by a constant factor of $1/4$
  while preserving $\mathbb{E}[(U^\circ)^2] \le \mathbb{E}[U^2]$ and the converse threshold
  $\beta < \alpha + 3/2$.

## Source & Attribution

- **Title**: *Fundamental Limits of Multiple Sequence Reconstruction from Substrings*
- **Author(s)**: Kel Levick, Ilan Shomorony
- **Copyright**: Copyright © 2023 Kel Levick, Ilan Shomorony (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05820 (`arXiv:2305.05820v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This directory contains a Lean 4 formalization of `arXiv:2305.05820v1` verified under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `megatheorem`
imports. Every compiled definition, lemma, and theorem of the source paper (Definition 1,
Theorem 1, Lemmas 1–4, the de Bruijn and difference de Bruijn graph constructions, Figure 2(a)
witness, and the Section V Paley–Zygmund converse arguments) is formalized inside
`namespace Papers.arxiv_2305_05820`. Minor statement repairs and companion counterexamples are
documented in `## Formalization Notes`.

---

## Section-to-Module Mapping

| Source Section (`main.tex`, `arXiv:2305.05820v1`) | Lean 4 Module | Key Declarations |
|:--- |:--- |:--- |
| Sections II & IV: Problem Setting and Main Results (Definition 1, de Bruijn graph $G(\mathcal{Y})$, Bernoulli source, repeat events $\mathcal{A}$–$\mathcal{D}$) | [`Defs.lean`](Papers/arxiv_2305_05820/Defs.lean) | `Seq`, `SeqEnsemble`, `kmerAt`, `kp1merAt`, `seqSpectrum`, `spectrum`, `SameUpToRelabeling`, `Reconstructs`, `errorEvent`, `deBruijnNodes`, `spectrumDeBruijnGraph`, `nodeMultiplicity`, `edgeMultiplicity`, `sourceMeasure`, `sourceMeasure_eq_pi_bernoulliMeasure`, `sourceProb`, `mSeq`, `kSeq`, `IsFeasiblePair`, `feasibilityRegion`, `NoRepeatedKmers`, `hasRepeatEvent`, `eventA`, `eventB`, `eventC`, `eventD`, `sourceProb_errorEvent_le_sum_events` |
| Asymptotic Scaling Helpers ($m = \lfloor n^\alpha \rfloor_+$, $k = \lfloor \beta \log_2 n \rfloor_+$) | [`Asymptotics.lean`](Papers/arxiv_2305_05820/Asymptotics.lean) | `mSeq_le_rpow`, `kSeq_le_mul_logb`, `two_pow_kSeq_inv_le`, `logb_two_le_rpow_div`, `eventually_two_le_kSeq_and_lt`, `eventually_two_le_mSeq_and_half_rpow_le`, `eventually_mul_kSeq_pow_two_pow_le`, `mul_pow_two_pow_inv_le`, `quarter_mul_sq_le_choose_two` |
| Section III: Repeat-Free Region (Lemma 1 `\label{lem:norepeat}`, collision probabilities, union bounds for $\mathcal{A}, \mathcal{C}, \mathcal{D}$) | [`RepeatFree.lean`](Papers/arxiv_2305_05820/RepeatFree.lean) | `reconstructs_of_noRepeatedKmers`, `sourceProb_kmerAt_eq_of_ne`, `sourceProb_kmerAt_self_eq_of_ne`, `sourceProb_eventA_le`, `sourceProb_hasRepeatEvent_le`, `sourceProb_eventC_le`, `sourceProb_eventD_le`, `lemma_norepeat`, `isFeasiblePair_of_two_mul_add_two_lt`, `tendsto_sourceProb_eventA_zero`, `tendsto_sourceProb_eventC_zero`, `tendsto_sourceProb_eventD_zero` |
| Appendix A: Proof of Eq. (3) (`\label{eq:prB}`, Lemma 4 `\label{lm:independent}` & event $\mathcal{B}$) | [`OverlapRepeat.lean`](Papers/arxiv_2305_05820/OverlapRepeat.lean) | `card_filter_two_kmerAt_eq`, `sourceProb_two_kmerAt_eq_of_offset_ne`, `lemma_independent`, `errata_lemma_independent_same_offset_counterexample`, `sourceProb_two_kmerAt_eq_of_three_ne`, `sourceProb_eventB_le_single`, `sourceProb_eventB_le`, `tendsto_sourceProb_eventB_zero` |
| Section IV.A & Appendix B: Multiplicity Bounds and Lemma 2 | [`Multiplicity.lean`](Papers/arxiv_2305_05820/Multiplicity.lean) | `seqNodeMult_le_one_of_not_eventA`, `nodeMultiplicity_le_two_of_not_eventA_not_eventB_not_eventC`, `edgeMultiplicity_le_two_of_not_eventA_not_eventB_not_eventC`, `lemma_fulldet`, `lemma_fulldet_edge` |
| Section IV.A: Difference De Bruijn Graph $\tilde{G}(\mathcal{Y}, \mathcal{X}, \tilde{\mathcal{X}})$, Shared Nodes & Step Rigidity | [`DifferenceGraph.lean`](Papers/arxiv_2305_05820/DifferenceGraph.lean) | `commonSeqMultiset`, `diffSeqMultiset`, `diffDistance`, `multisetNodeMult_diff_eq`, `multisetEdgeMult_diff_eq`, `diffSpectrum`, `diffDeBruijnNodes`, `diffDeBruijnGraph`, `diffDeBruijnGraph_symm`, `diffSharedNodes`, `IsSharedSubpath`, `IsMaximalSharedSubpath`, `sharedSubpathStarts`, `step_rigidity_of_adj_diffSharedNodes`, `eq_of_isMaximalSharedSubpath_of_head_eq` |
| Section IV.B: Maximal Shared Subpaths Bijection, Lemma 3 & Figure 2(a) Witness | [`SharedSubpaths.lean`](Papers/arxiv_2305_05820/SharedSubpaths.lean) | `exists_isMaximalSharedSubpath_of_mem_sharedSubpathStarts`, `maximalSharedSubpathsEquiv`, `finite_isMaximalSharedSubpath`, `ncard_isMaximalSharedSubpath_eq_card_sharedSubpathStarts`, `two_le_sum_seqNodeMult_sharedSubpathStarts`, `lemma_cpaths`, `lemma_cpaths_starts`, `fig2a_nonvacuity` |
| Section IV.C: Disjoint Start Windows, $\mathcal{E}_c$ Union Bound & Inner Bound of Theorem 1 | [`Achievability.lean`](Papers/arxiv_2305_05820/Achievability.lean) | `disjoint_kmerCoordWindow_of_mem_sharedSubpathStarts`, `IsDisjointWindowPairFamily`, `errorEventAtDistance`, `sourceProb_errorEventAtDistance_inter_compl_events_le_choose`, `errata_choose_four_two_gt_div_pow`, `sourceProb_errorEvent_inter_compl_events_le`, `tendsto_sourceProb_errorEvent_inter_compl_events_zero`, `isFeasiblePair_of_max_lt`, `mem_feasibilityRegion_of_max_lt` |
| Section V.A: Paley–Zygmund Inequality & First Converse Regime ($\beta < 2\alpha + 1$) | [`Converse.lean`](Papers/arxiv_2305_05820/Converse.lean) | `sourceProb_pos_ge_sq_integral_div`, `spliceSeq`, `spliceEnsemble`, `spectrum_spliceEnsemble_eq`, `errata_spliceEnsemble_zero_sameUpToRelabeling`, `errata_eventD_not_subset_errorEvent`, `not_sameUpToRelabeling_spliceEnsemble`, `samePosCount`, `flankedSamePosCount`, `integral_samePosCount`, `integral_sq_samePosCount_le`, `not_isFeasiblePair_of_lt_two_mul_add_one` |
| Section V.B: Event $\mathcal{H}$, Double-Crossover Middle Swap, Boundary Formalization notes & First Moments of $U, U^\circ$ | [`DoubleMatch.lean`](Papers/arxiv_2305_05820/DoubleMatch.lean) | `eventH`, `swapMiddleSeq1`, `swapMiddleSeq2`, `swapMiddleEnsemble`, `spectrum_swapMiddleEnsemble_eq`, `errata_swapMiddleEnsemble_zero_sameUpToRelabeling`, `errata_eventH_not_subset_errorEvent`, `not_sameUpToRelabeling_swapMiddleEnsemble`, `mem_errorEvent_of_flanked_double_match`, `doubleMatchBox`, `doubleMatchCount`, `flankedDoubleMatchCount`, `integral_doubleMatchCount_ge`, `integral_flankedDoubleMatchCount_ge` |
| Section V.B: Second Moments of $U, U^\circ$, Second Converse Regime ($\beta < \alpha + 3/2$) & Theorem 1 | [`SecondConverse.lean`](Papers/arxiv_2305_05820/SecondConverse.lean) | `integral_sq_doubleMatchCount_le`, `integral_sq_flankedDoubleMatchCount_le`, `not_isFeasiblePair_of_lt_add_three_halves`, `not_isFeasiblePair_of_lt_max`, `not_mem_feasibilityRegion_of_lt_max`, `theorem_main` |
| Top-Level Umbrella Module | [`Papers/arxiv_2305_05820/`](Papers/arxiv_2305_05820/) | Re-exports all eleven modules of `Papers.arxiv_2305_05820` |
