# Dynamic Vector Bin Packing for Online Resource Allocation in the Cloud

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Aniket Murhekar, David Arbour, Tung Mai, and Anup Rao,
*"Dynamic Vector Bin Packing for Online Resource Allocation in the Cloud"* (`arXiv:2304.08648`).

All mathematical propositions, lemmas, claims, theorems, and remarks from the source paper
(Sections 2–6 and Appendix A; Section 7 is an empirical evaluation with no theorems) are
formalized without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
inside `namespace Papers.arxiv_2304_08648`.

## Source & Attribution

- **Title**: *Dynamic Vector Bin Packing for Online Resource Allocation in the Cloud*
- **Author(s)**: Aniket Murhekar, David Arbour, Tung Mai, Anup Rao
- **Copyright**: Copyright © 2023 Aniket Murhekar, David Arbour, Tung Mai, Anup Rao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08648 (`arXiv:2304.08648v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2304_08648/`: Top-level umbrella re-exporting all eight submodules.
- `Papers/arxiv_2304_08648/Defs.lean`: $L_\infty$ norm properties (Proposition 1), problem
  instances, optimal offline cost `opt`, lower bounds on `opt` (Lemma 1), and general packings.
- `Papers/arxiv_2304_08648/Algorithms.lean`: Any Fit packing framework (Algorithm 1), Move To
  Front, First Fit, Best Fit (`maxLoad`, `sumLoad`, `lpLoad`, `IsBestFit`), and competitive ratio.
- `Papers/arxiv_2304_08648/MoveToFront.lean`: Move To Front upper bound (Theorem 1, Claims 1–3,
  and the $d = 1$ corollary).
- `Papers/arxiv_2304_08648/FirstFit.lean`: First Fit upper bound (Theorem 2, Claims 4–6).
- `Papers/arxiv_2304_08648/NextFit.lean`: Next Fit execution, upper bound (Theorem 3), and
  the Equation (10) counterexample and repair.
- `Papers/arxiv_2304_08648/AnyFitLowerBound.lean`: Universal Any Fit lower bound (Theorem 4).
- `Papers/arxiv_2304_08648/LowerBounds.lean`: Next Fit lower bound (Theorem 5), Move To Front
  lower bound (Theorem 7), and Remark 1.
- `Papers/arxiv_2304_08648/BestFitLowerBound.lean`: Self-contained proof of the unbounded
  competitive ratio of Best Fit (Section 6 theorem citing Li–Tang–Cai 2016) and non-vacuity
  witnesses.

## Theorem and Definition Mapping

Every declaration below lives in `namespace Papers.arxiv_2304_08648`.

| Paper item (`main.tex`) | Lean declaration(s) | Module |
| :--- | :--- | :--- |
| Proposition 1 (`prop:norm`, L149–155, L635–647) | `prop_norm_smul`, `prop_norm_sum` | `Defs.lean` |
| Problem instance, Eq. (1)–(2) (`eq:usage-time`, `eq:opt-objective`, L158–174, L216–219) | `Item`, `activeUnion`, `span`, `IsValidInstance`, `IsNormalizedInstance`, `optAt`, `opt`, `opt_eq_intervalIntegral`, `Packing`, `Packing.cost`, `Packing.cost_eq_integral`, `Packing.opt_le_cost` | `Defs.lean` |
| Algorithm 1 & Any Fit family (`alg:anyfit`, L176–215) | `OnlineState`, `AnyFitAlgorithm`, `AnyFitAlgorithm.packing`, `AnyFitAlgorithm.binActiveSet_eq_Ico`, `moveToFrontAlg`, `firstFitAlg`, `bestFitAlg`, `maxLoad`, `sumLoad`, `lpLoad`, `IsBestFit`, `isBestFit_bestFitAlg`, `IsCompetitive`, `IsCompetitiveNormalized` | `Algorithms.lean` |
| Lemma 1 (`lem:lb-opt`, L222–245) | `lem_lb_opt_ceil_integral`, `lem_lb_opt_utilization`, `lem_lb_opt_utilization_mul`, `lem_lb_opt_span` | `Defs.lean` |
| Claim 1 (`clm:P-int`, L271–279) | `clm_mtf_leading_eq_span`, `clm_mtf_leading_le_opt` | `MoveToFront.lean` |
| Claim 2 (`clm:Q-int1`, L291–304) | `clm_mtf_nonleading_trigger` | `MoveToFront.lean` |
| Claim 3 (`clm:Q-int2`, L308–336) | `clm_mtf_nonleading_active` | `MoveToFront.lean` |
| Theorem 1 (`thm:ub-mtf`, L249–251, L337–339) & 1D corollary (L253) | `thm_ub_mtf`, `thm_ub_mtf_one_dim` | `MoveToFront.lean` |
| Claim 4 (`clm:ff-0`, L362–367) | `clm_ff_Q_eq_span`, `clm_ff_Q_le_opt` | `FirstFit.lean` |
| Claim 5 (`clm:ff-1`, L388–393) | `clm_ff_P_item_bound` | `FirstFit.lean` |
| Claim 6 (`clm:ff-2`, L396–430) | `clm_ff_P_blocking_bound` | `FirstFit.lean` |
| Theorem 2 (`thm:ub-ff`, L343–345, L432–434) | `thm_ub_ff` | `FirstFit.lean` |
| Next Fit decomposition & Eq. (10) (`eq:nf-span`, L444–468) | `nextFitPacking`, `nextFit_binActiveSet_eq_Ico`, `nf_P_sum_le_span`, `nf_P_sum_lt_span_counterexample`, `nf_Q_sum_le` | `NextFit.lean` |
| Theorem 3 (`thm:ub-nextfit`, L438–440, L468) | `thm_ub_nextfit_instance`, `thm_ub_nextfit` | `NextFit.lean` |
| Theorem 4 (`thm:lb-anyfit`, L474–501) | `anyFitLBInstance`, `thm_lb_anyfit_normalized`, `thm_lb_anyfit` | `AnyFitLowerBound.lean` |
| Theorem 5 (`thm:lb-nextfit`, L511–534) | `nextFitLBInstance`, `thm_lb_nextfit_normalized`, `thm_lb_nextfit` | `LowerBounds.lean` |
| Section 6 Best Fit Theorem (`LiTangCai2016`, L537–538) | `bfLBInstance`, `thm_lb_bestfit_unbounded_normalized`, `thm_lb_bestfit_unbounded`, `thm_lb_bestfit_maxLoad_unbounded`, `thm_lb_bestfit_sumLoad_unbounded`, `thm_lb_bestfit_lpLoad_unbounded` | `BestFitLowerBound.lean` |
| Theorem 7 (`thm:lb-mtf`, L541–555) | `mtfLBInstance`, `thm_lb_mtf_two_mu`, `thm_lb_mtf_normalized`, `thm_lb_mtf` | `LowerBounds.lean` |
| Remark 1 (L557–559) | `remark_mtf_lb_one_dim`, `remark_mtf_lb_ge_two` | `LowerBounds.lean` |
| Joint-hypothesis non-vacuity witness | `nonvacuity_normalized_instance` | `BestFitLowerBound.lean` |

## Formalization Notes

- **Equation (10) in the proof of Theorem 3 (`eq:nf-span`, `main.tex:450`, `arXiv:2304.08648`)**:
  In the proof of Theorem 3 (`thm:ub-nextfit`), Equation (10) writes
  $\sum_{i=1}^m \ell(P_i) = \mathsf{span}(\mathcal{R}) \le \mathsf{OPT}(\mathcal{R})$, reasoning
  that some bin is current at every active time. When a previously released bin remains active
  after the subsequent current bin closes, no bin is current during the gap while the released bin
  still contributes to $\mathsf{span}(\mathcal{R})$, so the equality can be strict.
  - **Counterexample (`Papers.arxiv_2304_08648.nf_P_sum_lt_span_counterexample`)**: A normalized
    1D instance with $\mu = 10$ consisting of two items on $[0, 10)$ and $[1, 2)$, each of size
    $3/5$, satisfies all standing hypotheses (including connected span $[0, 10)$) yet has
    $\sum_b \ell(P_b) = 2 < 10 = \mathsf{span}(\mathcal{R})$.
  - **Repair and downstream proof (`Papers.arxiv_2304_08648.nf_P_sum_le_span`,
    `Papers.arxiv_2304_08648.thm_ub_nextfit`)**: The disjoint current-bin intervals $P_b$ still
    satisfy $\bigcup_b P_b \subseteq \bigcup_{r \in \mathcal{R}} I(r)$, yielding the inequality
    $\sum_b \ell(P_b) \le \mathsf{span}(\mathcal{R}) \le \mathsf{OPT}(\mathcal{R})$, which is all
    that is needed to prove Theorem 3 (`thm_ub_nextfit`) unconditionally.

## Proof and Modelling Details

- **Half-open arrival timing in Theorem 4 (`thm:lb-anyfit`, `main.tex:495`, `arXiv:2304.08648`)**:
  Under the half-open active-interval convention $I(r) = [a(r), e(r))$ of Footnote 1
  (`main.tex:160`), the items of $\mathcal{R}_0$ on $[0, 1)$ have already departed at $t = 1$.
  In `anyFitLBInstance`, the sequence $\mathcal{R}_1$ is given rational active interval
  $[1 - 1/k, 1 - 1/k + \mu)$ of exact duration $\mu$, arriving strictly before time $1$ as
  described in the prose ("arrive just before any items of $\mathcal{R}_0$ depart") while matching
  the same limiting competitive-ratio lower bound $(\mu + 1) d$ as $k \to \infty$.
- **Self-contained proof of Best Fit unboundedness (`BestFitLowerBound.lean`)**: Rather than
  relying on an external citation axiom for the Section 6 Best Fit theorem (`LiTangCai2016`,
  `main.tex:537-538`), `bfLBInstance` and `thm_lb_bestfit_unbounded` give a self-contained
  elementary proof under standard Lean axioms for every dimension $d \ge 1$, duration ratio
  $\mu \ge 1$, load function $w$ strictly monotone on uniform nonnegative vectors (covering
  `maxLoad`, `sumLoad`, and `lpLoad p` for all $p > 0$), and arbitrary tie-breaking.
- **Standalone verification**: All upper bounds (`thm_ub_mtf`, `thm_ub_ff`, `thm_ub_nextfit`)
  hold on all valid instances `IsValidInstance d μ R`, and all lower bounds (`thm_lb_anyfit`,
  `thm_lb_nextfit`, `thm_lb_bestfit_unbounded`, `thm_lb_mtf`) hold already on normalized instances
  `IsNormalizedInstance d μ R` (and hence on all valid instances).
