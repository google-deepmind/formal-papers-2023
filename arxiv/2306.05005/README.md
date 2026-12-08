# Formalization of `arXiv:2306.05005v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title:** *Non-dense orbit sets carry full metric mean dimension*  
**Authors:** Jiao Yang, Ercai Chen, Xiaoyao Zhou  
**Source:** `arXiv:2306.05005v2` (`main.tex`, compiled text through `\end{document}` at line 904; `Papers/arxiv_2306_05005/formalization.yaml`, submitted `2023-06-08`, updated `2023-08-24`; published in *Monatshefte für Mathematik*, 2025-05-20, DOI `10.1007/s00605-025-02091-0`).

## Source & Attribution

- **Title**: *Non-dense orbit sets carry full metric mean dimension*
- **Author(s)**: Jiao Yang, Ercai Chen, Xiaoyao Zhou
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.05005 (`arXiv:2306.05005v2`); arXiv math.DS (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Verification Scope

This formalization verifies the full mathematical content of Sections 1–3 of `main.tex` (`arXiv:2306.05005v2`) in Lean 4 using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s.

- **Main Theorem (`Papers.arxiv_2306_05005.bowenMetricMeanDim_nonDenseOrbitSet_eq`)**: For any continuous transformation $f : X \to X$ with the specification property on a compact metric space $(X, d)$ and any non-transitive point $z_0 \in X$, the non-dense forward orbit set $E(z_0) = \{x \in X \mid z_0 \notin \overline{\{f^n(x) : n \ge 0\}}\}$ is nonempty (`Papers.arxiv_2306_05005.nonempty_nonDenseOrbitSet_of_hasSpecification`) and satisfies
  $$\overline{\mathrm{mdim}}_M^B(E(z_0), f, d) = \overline{\mathrm{mdim}}_M(X, f, d), \qquad \underline{\mathrm{mdim}}_M^B(E(z_0), f, d) = \underline{\mathrm{mdim}}_M(X, f, d).$$
  The Lean statement strengthens `Theorem 1.1` (`main.tex:116–125`, also provided in literal disjunction form `Papers.arxiv_2306_05005.bowenMetricMeanDim_nonDenseOrbitSet_eq_or_empty`) by ruling out the $E(z_0) = \emptyset$ alternative unconditionally via `HasSpecification f` and `¬ IsTransitivePoint f z₀`.
- **Concrete Positive-Dimension Witness (`Papers.arxiv_2306_05005.exists_compactSpace_nonDenseOrbitSet_theorem_witness`)**: Constructs a compact metric two-sided full shift $(\mathbb{Z} \to K, \sigma)$ realizing all hypotheses of `Theorem 1.1` simultaneously with `upperMetricMeanDim = 1` and nonempty $E(z_0)$.
- **Formalization Notes on Section 3.1–3.2 Intermediate Steps**: Three literal statements in the compiled Section 3.1.1–3.2 construction fail under arbitrary admissible parameter or witness choices (`main.tex:387–391`, `main.tex:322–325`, and `main.tex:287–291, 449–477, 544–549`). All three are explicitly disproved under standard Lean axioms on compact two-sided full shifts satisfying all standing and local hypotheses of Section 3.1 (including `(3.3)`–`(3.6)`) in `Papers/arxiv_2306_05005/ShiftCounterexamples.lean`, and are repaired in `Defs.lean`, `MoranSchedule.lean`, `DistributionMeasure.lean`, and `MainTheorem.lean` so `Theorem 1.1` holds unconditionally with zero downstream omissions.

## Formalization Notes

### 1. Full-Sequence Weak$^*$ Convergence of Arbitrary Witness Measures (`main.tex:387–391`)

- **Compiled source location:** `main.tex:387–391` (`arXiv:2306.05005v2`, Section 3.1.2, unlabelled lemma).
- **Mathematical discrepancy:** For each prefix $w \in \prod_{i=1}^k \mathcal{S}_i^{N_i}$, the construction picks an arbitrary shadowing point $z(\overline{x}_1, \dots, \overline{x}_k; y) \in B(\overline{x}_1, \dots, \overline{x}_k; y)$ and forms the atomic probability measure $\mu_k = (\# L_k)^{-1} \sum_{z \in L_k} \delta_z$. The unlabelled lemma states that the full sequence $\{\mu_k\}_{k \in \mathbb{N}}$ converges in the weak$^*$ topology. Because the specification-shadowing points $z$ are only constrained on the forward interval $[0, t_k)$, arbitrary choices at level $k$ (for example, alternating two boundary behaviors on negative coordinates at even and odd $k$ in a two-sided shift, or outside $[0, t_k)$ in general) need not converge as $k \to \infty$; indeed, the second sentence of the source proof (`main.tex:396`) immediately passes to a convergent subsequence $\mu_{s_k} \to \mu$.
- **Lean counterexample & repair:** `Papers.arxiv_2306_05005.erratum1_weakStar_not_convergent` (`Papers/arxiv_2306_05005/ShiftCounterexamples.lean`) exhibits a compact positive-dimension two-sided shift $(\mathbb{Z} \to \alpha, \sigma)$ satisfying all standing and local hypotheses of Section 3.1 and valid level witnesses `z k w ∈ cylinderShadowSet G f ε y w` for which no probability measure $\mu$ is the weak$^*$ limit of `(moranProbMeasureWith G hS z k)`. Compactness of `ProbabilityMeasure X` on a compact metric space gives a strictly increasing subsequence `φ : ℕ → ℕ` along which `moranProbMeasureWith G hS z (φ r)` converges weak$^*$ to a probability measure `μ`, and every such subsequential limit still satisfies `(μ : Measure X) (moranFractal G f ε y) = 1` (`Papers.arxiv_2306_05005.exists_strictMono_tendsto_moranProbMeasureWith` and `Papers.arxiv_2306_05005.measure_moranFractal_eq_one_of_tendsto` in `Papers/arxiv_2306_05005/DistributionMeasure.lean`).

### 2. Empty Intersection in the Level-$k$ Moran Set Formula (`main.tex:322–325`)

- **Compiled source location:** `main.tex:322–325` (`arXiv:2306.05005v2`, Section 3.1.1, definition of $\mathcal{F}_k$).
- **Mathematical discrepancy:** The source defines
  $$\mathcal{F}_k = \bigcap\left\{ \overline{B(\overline{x}_1, \dots, \overline{x}_k; y)} : (\overline{x}_1, \dots, \overline{x}_k) \in \prod_{i=1}^k \mathcal{S}_i^{N_i} \right\}.$$
  Because points in $\mathcal{S}_i$ are $(n_i, 7\varepsilon)$-separated, distinct words $w_1 \neq w_2$ of level $k$ are separated by at least $7\varepsilon - 2\varepsilon = 5\varepsilon > 2\varepsilon$ at some iterate before $t_k$, so the closed cylinder shadows $\overline{B(w_1; y)}$ and $\overline{B(w_2; y)}$ are pairwise disjoint whenever $\varepsilon > 0$. As soon as at least two level-$k$ words exist, the intersection over all words is empty, whereas the union yields a nested decreasing sequence of nonempty closed sets whose intersection $\mathcal{F}$ carries $\mu$.
- **Lean counterexample & repair:** `Papers.arxiv_2306_05005.iInter_closure_cylinderShadowSet_eq_empty` shows in full generality that `(⋂ w : G.Prefix k, closure (cylinderShadowSet G f ε y w)) = ∅` whenever `0 < ε`, `1 ≤ G.M`, `G.S i` are `(G.n i, 7 * ε)`-separated, and `2 ≤ Fintype.card (G.Prefix k)`. `Papers.arxiv_2306_05005.erratum2_moranLevel_iInter_eq_empty` (`Papers/arxiv_2306_05005/ShiftCounterexamples.lean`) instantiates this for every $k \ge 1$ on a compact positive-dimension two-sided shift satisfying all Section 3.1 hypotheses while verifying simultaneously that `(moranLevel G f ε y k).Nonempty`. Defining $\mathcal{F}_k$ as the finite union $\bigcup_{w \in \prod_{i=1}^k \mathcal{S}_i^{N_i}} \overline{B(w; y)}$ (`Papers.arxiv_2306_05005.moranLevel` in `Papers/arxiv_2306_05005/Defs.lean` and `Papers/arxiv_2306_05005/MoranSchedule.lean`) recovers the intended nested family of nonempty compact sets supporting `μ`.

### 3. Condition `(3.6)` Does Not Imply `C b_n / n < γ` or Bowen Ball Decay in `Lemma 3.5` and `Lemma 3.6` (`main.tex:287–291, 449–477, 544–549`)

- **Compiled source location:** `main.tex:287–291` (`arXiv:2306.05005v2`, choice of $M$ via `(3.6)`), `main.tex:449–477` (`Lemma 3.5`), and `main.tex:544–549` (`Lemma 3.6`).
- **Mathematical discrepancy:** After fixing $\varepsilon$ and $m = m(\varepsilon)$, Section 3.1.1 selects $M \ge 1$ satisfying `(3.6)`, namely
  $$\frac{2mC}{M + 2m} < \gamma,$$
  and subsequently introduces $c_i = \lceil n_i / M \rceil$, block-spacing gaps $m$ (`\hat{n}_i + m`), and an increasing multiplicity sequence $(N_i)$. At the intermediate block times $n = t_k + j(\hat{n}_{k+1} + m) - m$ (and already at $n = t_k$), the non-shadowed mistake time $b_n = n - n_{\mathrm{rel}}$ satisfies
  $$b_n \approx \sum_{i=1}^k N_i\big((c_i - 1)(2m + 1) + m\big) \approx n \cdot \frac{2m + 1}{M + 2m + 1} + m \sum_{i=1}^k N_i.$$
  There are two gaps between `(3.6)` and the step $C b_n / n < \gamma$ claimed in `main.tex:469–470`:
  1. Each inter-chunk spacer $(2m + 1)$ contributes length $2m + 1$ rather than $2m$ (from $(c_i - 1)(2m + 1)$), so choosing $M$ purely from $2mC / (M + 2m) < \gamma$ allows $C(2m + 1)/(M + 2m + 1)$ to exceed $\gamma$.
  2. Even when $(2m + 1)C/(M + 2m + 1) < \gamma$, the per-block specification gaps $\sum N_i m$ contribute linearly unless $m / n_i$ is also made small relative to the gap in $\gamma$, because $M$ was chosen before fixing $n_i$ (only $M < n_1$ was imposed in `main.tex:291`). Consequently, `Lemma 3.5` and `Lemma 3.6` can fail at arbitrarily large horizons $n$ when non-constant $(n_i), (N_i)$ are used with only `(3.6)` and $M < n_i$.
- **Lean counterexamples & repair:**
  - `Papers.arxiv_2306_05005.erratum3_mistakeRatio_counterexample` exhibits explicit parameters $M = 5000$, $m = 17$, strictly increasing $n_i = (10000 + i) \cdot 5000 + 1$ and $N_i = i + 1$, and constants $0 < \gamma < C / 2 < 1/2$ satisfying `(3.6)` while $\gamma < C b_k / n_k$ for all $k \ge 1$.
  - `Papers.arxiv_2306_05005.erratum3_bowenBall_decay_counterexample` embeds those parameters into a compact positive-dimension two-sided shift $(\mathbb{Z} \to \alpha, \sigma)$ with maximal `(G.n i, 7 * ε)`-separated sets satisfying `(3.4)`, `(3.5)`, `(3.6)`, both exponential and literal readings of `(3.3)`, weak$^*$ convergence of `moranProbMeasureWith G hS z ∘ φ` to `μ` with `μ (moranFractal G f ε y) = 1`, and a point `q ∈ moranFractal G f ε y` such that for arbitrarily large $n$, $B_n(q, \varepsilon) \cap \mathcal{F} \neq \emptyset$ yet
    $$\exp\big(-n(C - 2\gamma)\lvert \log(7\varepsilon)\rvert\big) < \mu\big(B_n(q, \varepsilon)\big).$$
  - Using a constant schedule $n_i \equiv n_0$ and $N_i \equiv 1$ (`MainTheorem.lean:110`), with $M$ chosen first to make $(2m + 1)s / M \le \delta / 4$ and $n_0$ then chosen sufficiently large relative to $M$, $m$, $s$, and $\delta = (C - 3\gamma / 2 - (C - 2\gamma))\lvert\log(7\varepsilon)\rvert$ (`MainTheorem.lean:85–106`), ensures the asymptotic shadowed-fraction inequality $(\hat{n}_0 + m) s < n_0 a$. `Papers.arxiv_2306_05005.exists_threshold_of_constant_schedule` and `Papers.arxiv_2306_05005.measure_bowenBall_le_of_constant_schedule` (`Papers/arxiv_2306_05005/DistributionMeasure.lean`) then yield $\mu(B_n(q, \varepsilon)) \le \exp(-n s)$ for all $n \ge N_0$ and every weak$^*$ subsequential limit $\mu$.

### 4. Routine Typographical Notes in `main.tex`

The formalization silently incorporates standard corrections for minor clerical typos in `main.tex`:

- `Basic.lean`: `main.tex:175–177` defines `(n, ε)`-separated sets with strict inequality `d_n(x, y) > ε` (`IsStrictBowenSeparated`), whereas Proposition 2.1 (`main.tex:202–207`) requires no nonemptiness assumption; both variants coincide (`strictUpperMetricMeanDim_eq_upperMetricMeanDim`, `strictLowerMetricMeanDim_eq_lowerMetricMeanDim`).
- `Defs.lean`, `MoranFractal.lean`: `main.tex:246` writes `E(z_0) = ∅` for the assumption `E(z_0) ≠ ∅` (`main.tex:514`); `main.tex:310` inserts an extra `- M - m` time shift on the final chunk preimage inside `B(x, n_k, ε; y)` which overlaps the last `y`-marker; `main.tex:314` writes `N_0 = 0` alongside `1`-indexed blocks (`1 ≤ N_i` for `0`-indexed `i`); and `main.tex:336–340` writes `2M + m(ε)` instead of the sharp `2M + 3m(ε) + 1` inter-marker spacing and `≤ 2ε < 2ε_0` for the strict triangle bound.
- `DistributionMeasure.lean`: `main.tex:268, 531` place `|log(7ε)|` outside the exponential (and write `C` for `C'` at `531`), `main.tex:429` writes `x^{k+1}_{N_i}` for `x^{k+1}_{N_{k+1}}`, `main.tex:459` omits the `n_{k+1}` factor multiplying `j`, `main.tex:494` writes `C - 4γ` for `C - 2γ`, and `main.tex:556–562` writes `μ` / `N` for `μ'` / `N'`. Both readings of `(3.3)` and `(3.9)` are verified directly in `ShiftCounterexamples.lean`.

## Module Organization

- `Papers/arxiv_2306_05005/`: Umbrella re-export module for the entire formalization.
- `Papers/arxiv_2306_05005/Defs.lean`: Core definitions (`nonDenseOrbitSet`, `strictBowenSepMaxcard`, `strictScaleEntropySep`, `strictUpperMetricMeanDim`, `strictLowerMetricMeanDim`, `MoranSchedule`, `blockShadowSet`, `cylinderShadowSet`, `moranLevel`, `moranFractal`) and unfolding/membership API.
- `Papers/arxiv_2306_05005/Basic.lean`: Non-dense orbit sets $E(z_0)$, openness of Bowen balls, orbit-separation bounds for non-transitive points, unconditional nonemptiness of $E(z_0)$ under specification, equivalence of strict (`> ε`) and non-strict (`≥ ε`) metric mean dimensions, Bowen-versus-classical coincidence on compact invariant sets, and unified scale extraction for upper and lower metric mean dimension lower bounds.
- `Papers/arxiv_2306_05005/MoranSchedule.lean`: Combinatorial `MoranSchedule` indexing bounds (`levelTime_mono`, `card_prefix_eq`, `chunk_decompose`, `chunk_end_lt_hatLen`, `marker_lt_hatLen`, `levelTime_ge`) and closedness/compactness/nestedness of `moranLevel` and `moranFractal`.
- `Papers/arxiv_2306_05005/MoranFractal.lean`: Schedule interval chains, cylinder shadowing existence under `HasGapShadowing` (`nonempty_cylinderShadowSet`, `nonempty_moranFractal`), orbit avoidance `moranFractal ⊆ E(z₀)` (`Lemma 3.1`), and strict blockwise / `(t_k, 5ε)` separation of level witnesses (`Lemma 3.2`).
- `Papers/arxiv_2306_05005/DistributionMeasure.lean`: Atomic probability measures `moranMeasureWith` / `moranProbMeasureWith` on level witnesses, Prohorov weak$^*$ subsequential convergence on compact metric spaces, full measure on `moranFractal`, level-`(k+p)` Bowen ball measure bounds (`Lemma 3.4`), and asymptotic Bowen ball decay for constant schedules (repaired `Lemma 3.5` / `Lemma 3.6`).
- `Papers/arxiv_2306_05005/MainTheorem.lean`: Entropy distribution principle synthesis for both upper and lower metric mean dimensions (`Theorem 1.1`) and the positive-dimension two-sided shift witness.
- `Papers/arxiv_2306_05005/ShiftCounterexamplesSetup.lean`: Global metric rescaling (`scaledMetricSpace`), finite-times-compact shift alphabet `ShiftAlph K` using canonical `Metric.ScaledMetric`, maximal separated set bounds, scale-entropy upper bound at `1 / 20`, and numerical schedule inequalities for `(3.3)`–`(3.6)`.
- `Papers/arxiv_2306_05005/ShiftExplicitShadow.lean`: Explicit coordinate-level shadowing construction (`explicitShadowList`) and scaled shift system standing properties.
- `Papers/arxiv_2306_05005/ShiftCounterexamples.lean`: Explicit two-sided full shift counterexamples witnessing the three compiled-source discrepancies documented in `## Formalization Notes`.

## Compiled Source-to-Lean Correspondence

| Compiled Source Item (`main.tex`) | Module | Lean Declaration(s) |
| :--- | :--- | :--- |
| Section 1: non-dense orbit set $E(z_0)$ (`73–75`) | `Defs.lean`, `Basic.lean` | `Papers.arxiv_2306_05005.nonDenseOrbitSet`, `Papers.arxiv_2306_05005.nonempty_nonDenseOrbitSet_of_hasSpecification` |
| Section 2: strict $(n,\epsilon)$-separated metric mean dimension (`175–182`) | `Defs.lean`, `Basic.lean` | `Papers.arxiv_2306_05005.strictBowenSepMaxcard`, `Papers.arxiv_2306_05005.strictScaleEntropySep`, `Papers.arxiv_2306_05005.strictUpperMetricMeanDim_eq_upperMetricMeanDim`, `Papers.arxiv_2306_05005.strictLowerMetricMeanDim_eq_lowerMetricMeanDim` |
| Section 2, Remark `\label{gs2.1}` (`190–197`) | `Basic.lean` | `Papers.arxiv_2306_05005.bowenUpperMetricMeanDim_mono`, `Papers.arxiv_2306_05005.bowenLowerMetricMeanDim_mono` |
| Section 2, Proposition 2.1 `\label{prop}` (`202–207`) | `Basic.lean` | `Papers.arxiv_2306_05005.bowenUpperMetricMeanDim_eq_strictUpperMetricMeanDim`, `Papers.arxiv_2306_05005.bowenLowerMetricMeanDim_eq_strictLowerMetricMeanDim` |
| Section 3.1.1: Moran schedule, `B(x,n_k,ε;y)`, `F_k`, `F` (`287–330`) | `Defs.lean`, `MoranSchedule.lean`, `MoranFractal.lean` | `Papers.arxiv_2306_05005.MoranSchedule`, `Papers.arxiv_2306_05005.cylinderShadowSet`, `Papers.arxiv_2306_05005.moranLevel`, `Papers.arxiv_2306_05005.moranFractal`, `Papers.arxiv_2306_05005.nonempty_moranFractal` |
| Section 3.1.1, Lemma 3.1 `\label{lem3.1}` (`332–344`) | `MoranFractal.lean` | `Papers.arxiv_2306_05005.moranFractal_subset_nonDenseOrbitSet` |
| Section 3.1.2: `# L_k` cardinality (`348–350`) | `DistributionMeasure.lean` | `Papers.arxiv_2306_05005.card_moranPoints_eq` |
| Section 3.1.2, Lemma 3.2 `\label{lem3.2}` (`352–379`) | `MoranFractal.lean` | `Papers.arxiv_2306_05005.exists_lt_blockEnd_five_mul_lt_dist`, `Papers.arxiv_2306_05005.bowenDist_gt_five_mul_of_ne`, `Papers.arxiv_2306_05005.isStrictBowenSeparated_range_moranWitness` |
| Section 3.1.2: atomic measures `\mu_k` (`381–384`) | `DistributionMeasure.lean` | `Papers.arxiv_2306_05005.moranMeasureWith`, `Papers.arxiv_2306_05005.moranProbMeasureWith`, `Papers.arxiv_2306_05005.moranMeasure`, `Papers.arxiv_2306_05005.moranProbMeasure` |
| Section 3.1.2: weak$^*$ limit lemma (`387–401`, repaired) | `DistributionMeasure.lean` | `Papers.arxiv_2306_05005.exists_strictMono_tendsto_moranProbMeasureWith`, `Papers.arxiv_2306_05005.measure_moranFractal_eq_one_of_tendsto` |
| Section 3.1.2, Lemma 3.4 `\label{lem3.4}` (`420–447`) | `DistributionMeasure.lean` | `Papers.arxiv_2306_05005.moranMeasureWith_bowenBall_le` |
| Section 3.1.2, Lemma 3.5 `\label{lem3.5}` (`449–477`, repaired) | `DistributionMeasure.lean` | `Papers.arxiv_2306_05005.measure_bowenBall_le_of_tendsto`, `Papers.arxiv_2306_05005.exists_threshold_of_constant_schedule` |
| Section 3.1.3: upper bound argument (`480–507`) | `MainTheorem.lean` | `Papers.arxiv_2306_05005.bowenUpperMetricMeanDim_nonDenseOrbitSet_eq` |
| Section 3.2, Lemma 3.6 `\label{lem3.6}` & lower bound (`509–577`) | `DistributionMeasure.lean`, `MainTheorem.lean` | `Papers.arxiv_2306_05005.measure_bowenBall_le_of_constant_schedule`, `Papers.arxiv_2306_05005.bowenLowerMetricMeanDim_nonDenseOrbitSet_eq` |
| Section 1, Theorem 1.1 `\label{th1}`, `\label{gs1}` (`116–125`) | `MainTheorem.lean` | `Papers.arxiv_2306_05005.bowenMetricMeanDim_nonDenseOrbitSet_eq`, `Papers.arxiv_2306_05005.bowenMetricMeanDim_nonDenseOrbitSet_eq_or_empty` |
| Shift witness & Section 3 counterexamples | `MainTheorem.lean`, `ShiftCounterexamples.lean` | `Papers.arxiv_2306_05005.exists_compactSpace_nonDenseOrbitSet_theorem_witness`, `Papers.arxiv_2306_05005.erratum1_weakStar_not_convergent`, `Papers.arxiv_2306_05005.iInter_closure_cylinderShadowSet_eq_empty`, `Papers.arxiv_2306_05005.erratum2_moranLevel_iInter_eq_empty`, `Papers.arxiv_2306_05005.erratum3_mistakeRatio_counterexample`, `Papers.arxiv_2306_05005.erratum3_bowenBall_decay_counterexample` |
