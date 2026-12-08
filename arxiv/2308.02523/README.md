# Formalization of `arXiv:2308.02523v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Talat Nazir and Sergei Silvestrov, *Unique common fixed points of
four generalized contractive mappings in ordered partial metric spaces* (`arXiv:2308.02523v1`),
proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero
external megatheorems and zero open-conjecture assumptions.

Every compiled definition, example, lemma, proposition, theorem, corollary, and remark in
`main.tex` is formalized on canonical `Mathlib` and `PaperLib`
carriers. Verified discrepancies in the source preprint (Example 1.7, Example 2.2, Section 3,
Theorem 4.4, Definition 4.5 / Theorem 4.7, and Corollary 4.10) are accompanied by formal
counterexample theorems under standard Lean axioms and sharp repairs documented in
[Formalization Notes](#formalization-notes). Corollaries 4.11–4.13 are formalized directly on complete metric spaces
matching their displayed inequalities in $d$ and $\mathcal{H}(X)$ (with Corollary 4.13 proved in
both its literal exponent-$1$ statement and its proof's exponent-$2$ form).

## Source & Attribution

- **Title**: *Unique common fixed points of four generalized contractive mappings in ordered partial metric spaces*
- **Author(s)**: Talat Nazir, Sergei Silvestrov
- **Copyright**: Copyright © 2023 Talat Nazir, Sergei Silvestrov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02523 (`arXiv:2308.02523v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

### Paper Modules (`Papers.arxiv_2308_02523`)

- [`Papers/arxiv_2308_02523/`](Papers/arxiv_2308_02523/): Umbrella export importing all five
  paper modules.
- [`OrderedPartialMetric.lean`](Papers/arxiv_2308_02523/OrderedPartialMetric.lean): Section 1 definitions, examples,
  Dorić control functions, and literature fixed-point theorems (Zhang–Song, Aydi, Abbas–Nazir).
- [`CommonFixedPoint.lean`](Papers/arxiv_2308_02523/CommonFixedPoint.lean): Section 2 main results (Theorem 2.1,
  Corollary 2.3, and integral-type Corollary 2.4).
- [`ExamplesAndIntegral.lean`](Papers/arxiv_2308_02523/ExamplesAndIntegral.lean): Example 2.2 counterexamples and sharp
  repair (publicly verifying joint satisfiability of every hypothesis of Theorem 2.1 on a genuinely
  non-metric complete ordered partial metric space), Remark 2.5, and Section 3 implicit integral
  equations (counterexamples and repaired existence theorem).
- [`FractalIFS.lean`](Papers/arxiv_2308_02523/FractalIFS.lean): Section 4 fractals and generalized iterated function
  systems in partial metric spaces on canonical `Dynamics.hutchinsonOp` (Theorem 4.4 completeness
  counterexample, Definitions 4.5–4.6, Theorem 4.7 proof-gap counterexample and repaired Hutchinson
  theorems, and Corollaries 4.9–4.13).
- [`HutchinsonCounterexample.lean`](Papers/arxiv_2308_02523/HutchinsonCounterexample.lean): Counterexample
  `theorem4_7_unbounded_counterexample` refuting Theorem 4.7 without orbit boundedness under
  all paper hypotheses (`IsMetricLikeComplete`, $p^S$-continuity, Definition 4.5 for every $f_i$,
  and contraction (1.17) on all nonempty $p^S$-compact sets).

### Reusable `PaperLib` Modules Added

- `PaperLib/Topology/MetricLike/SymmMetric.lean`: Matthews' induced symmetric metric $p^S$,
  convergence/Cauchy/completeness equivalences (Lemma 1.4), and Matthews' closed-interval partial
  metric (Example 1.2).
- `PaperLib/Topology/MetricLike/PartialHausdorff.lean`: Aydi–Abbas–Vetro partial Hausdorff
  metric $H_p$ on $CB^p(X)$, closure characterization (Lemma 4.1), excess and Hausdorff properties
  (Propositions 4.2–4.3), compact hyperspace completeness, and the multivalued contraction
  fixed-point theorem (Theorem 4.4, complete form).

## Source-to-Lean Index

| Paper Item (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Definition 1.1 (`NaSeDefinition1.1.`) | `Metric.IsPartialMetric` (`PaperLib.Topology.MetricLike.PartialMetric`) |
| Example 1.2 (`NaSeExam1.2.`) | `Metric.isPartialMetric_closedIntervalPartialDist`, `Papers.arxiv_2308_02523.intervalPartialMetric_isPartialMetric` |
| Definition 1.3 (`NaSeDefinition1.3.`) | `Metric.IsMetricLikeCauchy`, `Metric.IsMetricLikeComplete` (`PaperLib.Topology.MetricLike.PartialMetric`) |
| Lemma 1.4 (`NaSeLemma1.4.`) | `Metric.IsPartialMetric.isMetricLikeCauchy_iff_cauchySeq_partialSymm`, `Metric.IsPartialMetric.isMetricLikeComplete_iff_completeSpace_partialSymm` |
| Definition 1.5 (`NaSeDefinition1.5.`) | `[PartialOrder X]` + `Metric.IsPartialMetric p` |
| Definition 1.6 (`NaSeDefinition1.6.`) | `Papers.arxiv_2308_02523.IsDominated`, `Papers.arxiv_2308_02523.IsDominating` |
| Example 1.7 (`NaSeExam1.7.`) | `example1_7_not_mapsTo_unitInterval`, `example1_7_maps_dominated_dominating_Ici`, `example1_7_clamped_unitInterval` |
| Theorem 1.8 (`NaSeTheorem1.8.`) | `Papers.arxiv_2308_02523.zhangSong_commonFixedPt` |
| Theorem 1.9 (`NaSeTheorem1.9.`) | `Papers.arxiv_2308_02523.aydi_orderedPartialMetric_fixedPt` |
| Definition 1.10 (`NaSedefinition1.10.`) | `Papers.arxiv_2308_02523.IsDoricPsi`, `Papers.arxiv_2308_02523.IsDoricPhi` |
| Theorem 1.11 (`NaSeTheorem1.11`) | `Papers.arxiv_2308_02523.abbasNazir_orderedPartialMetric_fixedPt` |
| Theorem 2.1 (`NaSeTheorem2.1.`) | `Papers.arxiv_2308_02523.existsUnique_commonFixedPt_fourMaps_iff_wellOrdered`, `Papers.arxiv_2308_02523.exists_commonFixedPt_fourMaps` |
| Example 2.2 (`NaSeExample2.2`) | `example2_2_not_complete`, `example2_2_contraction_fails`, `ex22_contraction_on_domain`, `example2_2_repaired`, `example2_2_repaired_k2` |
| Corollary 2.3 (`NaSeCorollary2.3`) | `Papers.arxiv_2308_02523.existsUnique_commonFixedPt_fourMaps_pair_iff`, `Papers.arxiv_2308_02523.exists_commonFixedPt_fourMaps_pair` |
| Corollary 2.4 (`NaSeCorollary2.4.`) | `Papers.arxiv_2308_02523.existsUnique_commonFixedPt_fourMaps_integral_iff`, `Papers.arxiv_2308_02523.exists_commonFixedPt_fourMaps_integral` |
| Remark 2.5 (`main.tex:940–952`) | `remark2_5_dutta_choudhury_specialCase`, `remark2_5_metric_contraction_fails`, `remark2_5_fourMap_generalization` |
| Section 3 (`main.tex:954–1021`) | `section3_max_sup_not_partialMetric`, `section3_max_essSup_not_partialMetric_L2`, `section3_zero_is_direct_solution`, `section3_integral_equation_repaired` |
| Lemma 4.1 (`NaSeLemma4.1.`) | `Metric.IsPartialMetric.mem_closure_partialMetricTopology_iff` |
| Proposition 4.2 (`NaSeProposition4.2.`) | `Metric.IsPartialMetric.partialExcess_self`, `partialExcess_self_le`, `subset_of_partialExcess_eq_zero`, `partialExcess_triangle` |
| Proposition 4.3 (`NaSeProposition4.3.`) | `Metric.IsPartialMetric.partialHausdorffDist_self_le`, `partialHausdorffDist_symm`, `partialHausdorffDist_triangle`, `eq_of_partialHausdorffDist_eq_zero` |
| Theorem 4.4 (`NaSeTheorem4.4`) | `Papers.arxiv_2308_02523.theorem4_4_incomplete_counterexample`, `Metric.IsPartialMetric.exists_fixedPt_partialHausdorff_contraction` |
| Definition 4.5 (`NaSeDefinition4.5.`) | `genPsiPhiContractionMax`, `IsGenPsiPhiContraction`, `Dynamics.hutchinsonOp` (`PaperLib.Dynamics.IteratedFunctionSystem.Hutchinson`), `discontinuous_genPsiPhiContraction_not_compact_image` |
| Definition 4.6 (`NaSedefinition4.6.`) | `IsPartialIFSAttractor`, `isPartialIFSAttractor_of_tendsto` |
| Theorem 4.7 (`NaSeTheorem4.7`) | `unique_fixedPt_partialHutchinson`, `partialHausdorff_avg_step_counterexample`, `theorem4_7_unbounded_counterexample`, `existsUnique_fixedPt_partialHutchinson`, `existsUnique_fixedPt_partialHutchinson_of_isMetric`, `existsUnique_fixedPt_partialHutchinson_of_coercive` |
| Remark 4.8 & Corollary 4.9 (`NaSeCorollary4.9.`) | `Papers.arxiv_2308_02523.existsUnique_fixedPt_singleton_genContraction` |
| Corollary 4.10 (`NaSeCorollary4.10.`) | `existsUnique_fixedPt_partialContraction_ifs`, `discontinuous_partialContraction_not_compact_image` |
| Corollary 4.11 (`NaSeCorollary4.11.`) | `Papers.arxiv_2308_02523.existsUnique_fixedPt_expWardowski_ifs` |
| Corollary 4.12 (`NaSeCorollary4.12.`) | `Papers.arxiv_2308_02523.existsUnique_fixedPt_polyExpWardowski_ifs` |
| Corollary 4.13 (`NaSeCorollary4.13.`) | `existsUnique_fixedPt_sqrtWardowski_ifs`, `existsUnique_fixedPt_sqrtSqWardowski_ifs` |

## Formalization Notes

This section records verified mathematical discrepancies found in the compiled TeX source
(`main.tex`, `arXiv:2308.02523v1`) of Talat Nazir and Sergei
Silvestrov, *Unique common fixed points of four generalized contractive mappings in ordered partial
metric spaces*, together with their formalized counterexamples (proved strictly under standard Lean
axioms) and sharp repairs.

1. **Example 1.7 (`NaSeExam1.7.`, `main.tex:315–321`, `arXiv:2308.02523v1`) — Scaling map leaves $[0, 1]$**
   - **Discrepancy**: The example defines $g(x) = k x$ as a self-map on $X = [0, 1]$ for any real
     number $k \ge 1$. For every $k > 1$, $g(1) = k \notin [0, 1]$, so $g$ is not a self-map of
     $[0, 1]$.
   - **Counterexample**: `Papers.arxiv_2308_02523.example1_7_not_mapsTo_unitInterval`.
   - **Repair**: Proved both on $[0, \infty)$ (`Papers.arxiv_2308_02523.example1_7_maps_dominated_dominating_Ici`)
     and on $[0, 1]$ with the clamped scaling map $x \mapsto \min(k x, 1)$
     (`Papers.arxiv_2308_02523.example1_7_clamped_unitInterval`).

2. **Example 2.2 (`NaSeExample2.2`, `main.tex:725–850`, `arXiv:2308.02523v1`) — Incompleteness at $1^-$ and contraction threshold $k \ge 10/9$**
   - **Discrepancies**:
     - *(a) Completeness*: On $X = [0, k]$ ($k \ge 1$) with $p(x, y) = |x - y|$ for $x, y \in [0, 1)$
       and $p(x, y) = \max\{x, y\}$ otherwise, the sequence $x_n = 1 - 1 / (n + 2)$ is Cauchy in
       $(X, p)$ with $\lim_{n,m \to \infty} p(x_n, x_m) = 0$, yet converges to no point of $[0, k]$
       in $(X, p^S)$ (since $p(1, 1) = 1 \neq 0$ and $|1 - u| > 0$ for $u < 1$).
     - *(b) Contraction range*: For $9/10 \le k < 10/9$, the contraction inequality (1) fails at
       $(x, y) = (0, k)$: $M_p(0, k) = k$, so $\psi(M_p(0, k)) - \varphi(M_p(0, k)) < 1 =
       \psi(p(f(0), g(k)))$.
   - **Counterexamples**: `Papers.arxiv_2308_02523.example2_2_not_complete` and
     `Papers.arxiv_2308_02523.example2_2_contraction_fails`.
   - **Sharp repair**: Restricting the domain to `Ex22Domain k = [0, 9/10] ∪ [1, k]` with
     $k \ge 10/9$ restores completeness of $(X, p)$ and makes all hypotheses of Theorem 2.1 hold
     simultaneously on a genuinely non-metric ordered partial metric space ($p(k, k) = k > 0$),
     with unique common fixed point $0$ (`Papers.arxiv_2308_02523.example2_2_repaired`,
     instantiated at $k = 2$ in `Papers.arxiv_2308_02523.example2_2_repaired_k2`).

3. **Section 3 (`main.tex:954–1021`, `arXiv:2308.02523v1`) — Function-space distance fails partial-metric separation**
   - **Discrepancies**:
     - *(a) Separation axiom*: The paper defines $p(x, y) = \max(\sup_{t \in \Omega} x(t),
       \sup_{t \in \Omega} y(t))$ on $L^2(\Omega)$ for $\Omega = [0, 1]$ (also referring to $[0, 1]$
       as an open set). This fails Definition 1.1(1) ($p(x, x) = p(y, y) = p(x, y) \Rightarrow x = y$)
       on both $C([0, 1], \mathbb{R}_{\ge 0})$ and $L^2([0, 1])$, because $x(t) = 1$ and $y(t) = t$
       are distinct yet satisfy $p(x, x) = p(y, y) = p(x, y) = 1$.
     - *(b) Direct zero solution*: Under nonnegativity and Section 3 hypotheses (i)–(ii), $x \equiv 0$
       immediately satisfies $F(t, 0) = \int_0^1 \kappa(t, s, 0)\,ds$ directly.
   - **Counterexamples**: `Papers.arxiv_2308_02523.section3_max_sup_not_partialMetric`,
     `Papers.arxiv_2308_02523.section3_max_essSup_not_partialMetric_L2`, and
     `Papers.arxiv_2308_02523.section3_zero_is_direct_solution`.
   - **Sharp repair**: Equipping `NonnegContinuousOmega` ($C([0, 1], \mathbb{R}_{\ge 0})$) with
     $p_\varepsilon(x, y) = \varepsilon\,\mathrm{dist}(x, y) + \max(\|x\|, \|y\|)$ for
     $\varepsilon = 1 - 4h > 0$ yields a genuinely non-metric complete partial metric space
     (`supPlusPartialDist`, `isPartialMetric_supPlusPartialDist`,
     `not_isMetric_supPlusPartialDist`, `isMetricLikeComplete_supPlusPartialDist`) on which
     Theorem 2.1 (`exists_commonFixedPt_fourMaps`) produces the solution
     (`Papers.arxiv_2308_02523.section3_integral_equation_repaired`).

4. **Theorem 4.4 (`NaSeTheorem4.4`, `main.tex:1077–1082`, `arXiv:2308.02523v1`) — Omitted completeness hypothesis**
   - **Discrepancy**: In restating the Aydi–Abbas–Vetro multivalued contraction theorem, the
     completeness hypothesis on $(X, p)$ is omitted. Without completeness, the conclusion fails even
     for an ordinary metric space (e.g., $X = (0, 1)$ with $T(x) = \{x / 2\}$).
   - **Counterexample**: `Papers.arxiv_2308_02523.theorem4_4_incomplete_counterexample`.
   - **Repair**: Proved with `Metric.IsMetricLikeComplete p` in
     `Metric.IsPartialMetric.exists_fixedPt_partialHausdorff_contraction`
     (`PaperLib/Topology/MetricLike/PartialHausdorff.lean`).

5. **Definition 4.5, Theorem 4.7, and Corollary 4.10 (`NaSeDefinition4.5.`, `NaSeTheorem4.7`, `NaSeCorollary4.10.`, `main.tex:1084–1466`, `arXiv:2308.02523v1`) — Continuity for compactness preservation and failure of Theorem 4.7 without orbit boundedness**
   - **Discrepancies**:
     - *(a) Compactness preservation*: Without $p^S$-continuity of the constituent self-maps $f_i$,
       neither a generalized $(\psi, \varphi)$-contraction nor a strict partial-metric contraction
       $p(f x, f y) \le c\,p(x, y)$ ($c \in [0, 1)$) necessarily maps $p^S$-compact sets to
       $p^S$-compact sets, so the Hutchinson operator $T(A) = \bigcup_{i=1}^k f_i(A)$ requires
       $p^S$-continuity of each $f_i$ to map $\mathcal{H}_p(X)$ into $\mathcal{H}_p(X)$.
     - *(b) Failure of Theorem 4.7 without bounded Picard orbits*: In `main.tex:1188–1194`, the
       proof bounds $(H_p(A_m, A_{m+2}) + H_p(A_{m+1}, A_{m+1})) / 2 \le (H_p(A_m, A_{m+1}) +
       H_p(A_{m+1}, A_{m+2})) / 2$, which fails for non-singleton compact sets because
       Proposition 4.3(3) subtracts $\inf_{b \in B} p(b, b)$ whereas
       $H_p(B, B) = \sup_{b \in B} p(b, b)$. More strongly, **Theorem 4.7 itself is false without
       a bounded-orbit hypothesis**: on the discrete complete partial metric space
       $X = \mathbb{Z} \times \{0, 1\}$ with two self-distance levels ($0$ and $6$), a $6$-map
       $p^S$-continuous generalized $(\psi, \varphi)$-IFS (every $f_i$ satisfies Definition 4.5)
       with $\psi = \mathrm{id}$ and $\varphi(t) = t / (1000(1 + t^4))$ induces a Hutchinson
       operator $T = \mathcal{H}_f$ satisfying contraction (1.17) for all
       $A, B \in \mathcal{H}_p(X)$, yet $T$ has **no fixed point** in $\mathcal{H}_p(X)$ (the
       maximum $\mathbb{Z}$-coordinate of every nonempty finite set increases by $2$ under $T$).
   - **Counterexamples**:
     `Papers.arxiv_2308_02523.discontinuous_genPsiPhiContraction_not_compact_image`,
     `Papers.arxiv_2308_02523.discontinuous_partialContraction_not_compact_image`,
     `Papers.arxiv_2308_02523.partialHausdorff_avg_step_counterexample`, and
     `Papers.arxiv_2308_02523.theorem4_7_unbounded_counterexample`.
   - **Sharp repairs**: Uniqueness in Theorem 4.7 holds unconditionally
     (`unique_fixedPt_partialHutchinson`); full existence, uniqueness, and attractor convergence are
     proved under bounded Picard orbits (`existsUnique_fixedPt_partialHutchinson`), unconditionally
     when $p$ is a metric (`existsUnique_fixedPt_partialHutchinson_of_isMetric`), unconditionally
     when $\psi = \mathrm{id}$ and $\varphi$ is coercive
     (`existsUnique_fixedPt_partialHutchinson_of_coercive`), and unconditionally in Corollary 4.9
     (`existsUnique_fixedPt_singleton_genContraction`) and Corollary 4.10
     (`existsUnique_fixedPt_partialContraction_ifs`).
