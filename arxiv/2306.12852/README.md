# Formalization of arXiv:2306.12852v1 — *Zygmund graphs are thin for doubling measures*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Claudio A. DiMarco, *Zygmund graphs are thin for doubling measures*
  ([arXiv:2306.12852v1](https://arxiv.org/abs/2306.12852))
- **Source**: `main.tex`
- **Package modules**: `Papers/arxiv_2306_12852/` (`Papers.arxiv_2306_12852`)
- **Reused `PaperLib` and `TauCeti` foundations**:
  - `PaperLib.Analysis.FunctionalSpaces.NormedZygmund`,
    `PaperLib.Analysis.FunctionalSpaces.ZygmundClass`,
    `PaperLib.Analysis.MetricMeasure.AhlforsRegular`,
    `PaperLib.Analysis.MetricMeasure.DoublingMeasure`,
    `PaperLib.Analysis.Quasiconformal.Quasisymmetric`,
    `PaperLib.Analysis.SpecialFunctions.ArctanDeriv`,
    `PaperLib.MeasureTheory.Covering.DoublingMetricMeasure`,
    `PaperLib.MeasureTheory.Covering.ThinSet`,
    `PaperLib.Topology.MetricSpace.UniformPerfect`,
    `PaperLib.Topology.MetricSpace.UniformPorosity`,
    `PaperLib.Topology.UniformSpace.ExtendedRealCompression`,
    `TauCeti.Analysis.Holder.Normed`, and `TauCeti.Topology.MetricSpace.Holder`

## Source & Attribution

- **Title**: *Zygmund graphs are thin for doubling measures*
- **Author(s)**: Claudio A. DiMarco
- **Copyright**: Copyright © 2023 Claudio A. DiMarco (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12852 (`arXiv:2306.12852v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Highlights

All paper declarations live strictly inside `namespace Papers.arxiv_2306_12852`:

1. **Multivariate Zygmund Spaces, Scale Strictness, and Jonsson–Wallin Ball Approximation
   (`Preliminaries.lean`)**:
   - Characterizes the Euclidean Zygmund class $\Lambda_*(\mathbb{R}^d)$ directly via extended and
     real second divided difference suprema (`eZygmundSeminorm_euclidean_eq_iSup`,
     `memZygmundClass_euclidean_iff_iSup`, `sSup_secondDiff_quotient_eq`,
     `memZygmundClass_euclidean_iff_bddAbove`) over canonical `TauCeti.MemZygmundClass` and
     `TauCeti.IsHomZygmund` carriers.
   - Proves strict proper inclusions $\Lambda_1(\mathbb{R}^{d+1}) \subsetneq
     \Lambda_*(\mathbb{R}^{d+1}) \subsetneq \Lambda_\alpha(\mathbb{R}^{d+1})$ for all $0 < \alpha <
     1$ (`boundedLipschitzSubmodule_lt_zygmundSubmodule_euclidean`,
     `zygmundSubmodule_lt_holderSubmodule_euclidean`), together with Hardy's critical odd-integer
     Weierstrass cosine series (`weierstrassCos_nat_odd_properties`).
   - Proves the full two-way Jonsson–Wallin $O(r)$ affine ball approximation theorem on
     `EuclideanSpace ℝ (Fin d)` under standard Lean axioms (`isHomZygmund_iff_exists_affineMap_ball_sSup`,
     `memZygmundClass_iff_isBounded_and_exists_affineMap_ball_sSup`), alongside the counterexample
     `exists_affineMap_ball_sSup_and_not_memZygmundClass` showing boundedness is necessary for
     $\Lambda_*(\mathbb{R}^{d+1})$.
2. **Euclidean Graph Geometry & Quantitative Zygmund Offset Balls (`OffsetBalls.lean`)**:
   - Models graphs genuinely in $\ell^2$ Euclidean space `EuclideanSpace ℝ (Fin (d + 1))` via
     `EuclideanSpace.snocHomeomorph` (`euclideanGraph`), proving closedness for continuous maps
     (`isClosed_euclideanGraph`) and Cauchy–Schwarz bounds for `affineGradient`.
   - Proves Lemma 2.4 (`P_balls`) and Remark 2.5 (`5M_remark`) for both
     `TauCeti.IsHomZygmund` and `TauCeti.MemZygmundClass`
     (`exists_offset_ball_euclideanGraph`, `exists_offset_ball_euclideanGraph_five_mul`,
     `exists_offset_ball_euclideanGraph_le`), repairing the steep-gradient radius mismatch internally
     so both $B(z_0, r) \subseteq E_\delta$ and $B(z, r) \subseteq E_\delta \setminus E$ share a
     common arbitrarily small radius $r$.
3. **Thinness of Zygmund Graphs & Non-Lipschitz Intended-Domain Benchmarks (`MainResult.lean`)**:
   - Recalls thinness of Euclidean Lipschitz graphs
     (`isThinForDoublingMeasures_euclideanGraph_of_lipschitzWith`) and deduces Theorem 2.6
     (`main_result`): for every $f : \mathbb{R}^d \to \mathbb{R}$ in
     `TauCeti.MemZygmundClass` (and more generally `TauCeti.IsHomZygmund`), its Euclidean graph has
     measure zero under every locally finite globally doubling measure on $\mathbb{R}^{d+1}$ and is
     thin for doubling measures (`isThinForDoublingMeasures_euclideanGraph`,
     `measure_euclideanGraph_eq_zero`, `measure_euclideanGraph_eq_zero_of_isDoublingMeasure`).
   - Certifies joint intended-domain non-vacuity in every positive dimension on genuinely
     non-Lipschitz critical Weierstrass Zygmund functions (`euclideanWeierstrassCosFive_thin_benchmark`
     and `euclideanWeierstrassSinFour_thin_benchmark`).
4. **Quasisymmetric Nullity of Zygmund Graphs (`QuasisymmetricNull.lean`)**:
   - Formalizes Remark 2.10 (`main.tex`, lines 84 and 256–259) directly under standard Lean axioms:
     $\mathbb{R}^{d+1}$ is uniformly perfect (`isUniformlyPerfect_euclideanSpace`), pulling back any
     doubling metric measure along a surjective quasisymmetric map $g : \mathbb{R}^{d+1} \to Y$
     preserves the doubling metric measure property
     (`isDoublingMetricMeasure_pullback_of_isQuasisymmetric`), and consequently for every
     Ahlfors $q$-regular outer-regular measure $\nu$ on $Y$ ($q \ge 0$), the image of every Zygmund
     graph satisfies $\mathcal{H}^q(g(E)) = 0$
     (`hausdorffMeasure_image_euclideanGraph_eq_zero`), witnessed non-vacuously in every positive
     dimension (`quasisymmetricNull_euclideanWeierstrassSinFour_benchmark`).

## Source-to-Lean Correspondence

All paper declarations below live in `namespace Papers.arxiv_2306_12852`:

| Paper Item (`main.tex`, `arXiv:2306.12852v1`) | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- |
| Sec. 1, Critical odd-integer Weierstrass cosine series (lines 90–98) | `Preliminaries.lean`, `MainResult.lean` | `weierstrassCos_nat_odd_properties`, `not_exists_lipschitzWith_weierstrassCos_five`, `euclideanWeierstrassCosFive`, `memZygmundClass_euclideanWeierstrassCosFive` |
| Sec. 1, Def. 1.1 (`zyg_class`, Eq. `sup_2nd_diff`, lines 99–104) | `Preliminaries.lean` | `eZygmundSeminorm_euclidean_eq_iSup`, `memZygmundClass_euclidean_iff_iSup`, `bddAbove_secondDiff_quotient`, `sSup_secondDiff_quotient_eq`, `memZygmundClass_euclidean_iff_bddAbove` |
| Sec. 1, Lipschitz/Zygmund/Hölder scale inclusions & Lipschitz graph thinness (lines 76, 88, 107–108) | `Preliminaries.lean`, `MainResult.lean` | `isThinForDoublingMeasures_euclideanGraph_of_lipschitzWith`, `boundedLipschitzSubmodule`, `boundedLipschitzSubmodule_eq_holderSubmodule_one`, `boundedLipschitzSubmodule_le_zygmundSubmodule`, `boundedLipschitzSubmodule_lt_zygmundSubmodule_euclidean`, `zygmundSubmodule_lt_holderSubmodule_euclidean` |
| Sec. 2, Two-valued $\mathrm{sign}(x)$, Def. 2.1 (`doubling_def`), Def. 2.2 (thin sets) (lines 119–131) | `Preliminaries.lean` | `nonnegSign_mul_eq_abs`, `mul_nonnegSign_eq_abs`, `isDoublingMetricMeasure_iff_exists_pos_closedBall_half` (with `MeasureTheory.IsThinForDoublingMeasures`) |
| Sec. 2, Fact 2.3 (`plane_approx`, Eq. `M_def`, lines 135–141) | `Preliminaries.lean` | `isHomZygmund_iff_exists_affineMap_ball_sSup`, `memZygmundClass_iff_isBounded_and_exists_affineMap_ball_sSup`, `exists_affineMap_ball_sSup_and_not_memZygmundClass` |
| Sec. 2, Lemma 2.4 (`P_balls`, Eq. `diff_in_P`) & Remark 2.5 (`5M_remark`) (lines 145–209) | `OffsetBalls.lean` | `euclideanGraph`, `isClosed_euclideanGraph`, `affineGradient`, `sq_affineMap_sub_le`, `exists_affineMap_sub_sq_ne_and_sum_abs_sq_gt`, `exists_offset_ball_euclideanGraph`, `exists_offset_ball_euclideanGraph_five_mul`, `exists_offset_ball_euclideanGraph_le` |
| Sec. 1 & Sec. 2, Theorem 2.6 (`main_result`, lines 109–111, 211–241) | `MainResult.lean` | `isThinForDoublingMeasures_euclideanGraph`, `measure_euclideanGraph_eq_zero`, `measure_euclideanGraph_eq_zero_of_isDoublingMeasure`, `measure_euclideanGraph_eq_zero_of_closedBall_half`, `volume_euclideanGraph_eq_zero`, `euclideanWeierstrassCosFive_thin_benchmark` |
| Sec. 2, Def. 2.7 (`porous_def`) & porosity-implies-thinness (lines 82, 244–247) | `Preliminaries.lean` | `isUniformlyPorous_iff_forall_ball_subset`, `isUniformlyPorous_euclidean_iff_forall_ball_subset`, `isThinForDoublingMeasures_of_forall_ball_subset` |
| Sec. 1 & Sec. 2, Remark 2.10 (quasisymmetric nullity of Zygmund graphs, lines 84, 256–259) | `QuasisymmetricNull.lean` | `isUniformlyPerfect_euclideanSpace`, `isDoublingMetricMeasure_pullback_of_isQuasisymmetric`, `hausdorffMeasure_image_eq_zero_of_isThinForDoublingMeasures_of_isAhlforsRegular`, `hausdorffMeasure_image_euclideanGraph_eq_zero`, `quasisymmetricNull_euclideanWeierstrassSinFour_benchmark` |

## Formalization Notes

Two claim-level source discrepancies in `arXiv:2306.12852v1` (1: omitted ball positivity/local-finiteness
hypothesis in Definition 2.1 (`doubling_def`), refuted for counting measure, together with
the infinite deleted $\delta$-neighborhood step in the proof of Theorem 2.6 at line 219; 2: omitted
global boundedness in the converse direction of Fact 2.3 (`plane_approx`) for inhomogeneous
$\Lambda_*(\mathbb{R}^d)$, refuted for nonzero linear functionals) and two internal proof-step
repairs in Lemma 2.4 are documented with compiling Lean 4 counterexamples and sharp repaired
theorems in [Formalization Notes](#formalization-notes).

This document records the mathematical discrepancies identified in
`main.tex` (*Zygmund graphs are thin for doubling measures*, Claudio
A. DiMarco, `arXiv:2306.12852v1`), giving for each item the exact source location, mathematical
counterexample explanation, compiling Lean 4 counterexample(s) under standard Lean axioms, and sharp
repaired theorem(s) in `namespace Papers.arxiv_2306_12852`. We also note two intermediate
proof-step slips in Lemma 2.4 whose surrounding lemma and theorem statements hold faithfully as
written once repaired internally.

---

### 1. Missing nontriviality / local-finiteness hypothesis in the closed-ball doubling definition (Definition 2.1 `doubling_def` and Theorem 2.6 `main_result`, `main.tex`, lines 125–127 and 211–219)

1. **Source location**: `main.tex` (`arXiv:2306.12852v1`), Section 2,
   Definition 2.1 (`doubling_def`, lines 125–127) and Theorem 2.6 (`main_result`,
   lines 211–219).
2. **Counterexample explanation**: Definition 2.1 (`doubling_def`, citing Heinonen,
   p. 3) defines a Borel measure $\mu$ on a metric space $(X, d)$ to be
   *doubling* solely by the inequality
   $$\mu(\overline{B}(x, r)) \le C \, \mu(\overline{B}(x, r/2))$$
   for all nonempty closed balls $\overline{B}(x, r)$, omitting Heinonen's standard requirement
   $0 < \mu(\overline{B}(x, r)) < \infty$ for $r > 0$ (or local finiteness of $\mu$). Subsequently,
   line 219 of the proof of Theorem 2.6 (`main_result`) invokes downward continuity of
   measure from $\bigcap_{\delta > 0} (E_\delta \setminus E) = \varnothing$ to assert the existence
   of $\delta > 0$ with $\mu(E_\delta \setminus E) < \varepsilon / C^p$. Without finiteness on
   bounded balls (or `MeasureTheory.IsLocallyFiniteMeasure μ`), counting measure
   $\mu = \mathrm{count}$ on $\mathbb{R}^{d+1}$ is a Borel measure satisfying
   $\mu(\overline{B}(x, r)) \le 1 \cdot \mu(\overline{B}(x, r/2))$ on every nonempty closed ball
   ($\infty \le \infty$ for $r > 0$ and $1 \le 1$ for $r = 0$), yet $\mu(E) = \infty \neq 0$ for
   the graph $E$ of every Zygmund function $f : \mathbb{R}^d \to \mathbb{R}$. Moreover, even for
   $(d + 2)$-dimensional Lebesgue measure on $\mathbb{R}^{d+2}$ ($d \ge 0$) and the zero Zygmund
   function $f \equiv 0$, the global deleted $\delta$-neighborhood
   $E_\delta \setminus E = \mathbb{R}^{d+1} \times ((-\delta, \delta) \setminus \{0\})$ has
   infinite measure for every $\delta > 0$; localizing to bounded balls of finite measure before
   letting $\delta \downarrow 0$ repairs the proof for all locally finite doubling measures.
3. **Compiling Lean counterexamples** (`Papers/arxiv-2306.12852/MainResult.lean`):
   - `Papers.arxiv_2306_12852.count_closedBall_half_and_euclideanGraph_ne_zero`
   - `Papers.arxiv_2306_12852.exists_memZygmundClass_and_closedBall_half_and_measure_ne_zero`
   - `Papers.arxiv_2306_12852.volume_thickening_sdiff_euclideanGraph_zero_eq_top`
4. **Sharp repaired theorems** (`Papers/arxiv-2306.12852/MainResult.lean` and
   `Papers/arxiv-2306.12852/Preliminaries.lean`):
   - `Papers.arxiv_2306_12852.isDoublingMetricMeasure_iff_exists_pos_closedBall_half`
     (characterizing standard Heinonen doubling metric measures $0 < \mu(\overline{B}(x, r)) < \infty$
     via half-radius scaling)
   - `Papers.arxiv_2306_12852.isThinForDoublingMeasures_euclideanGraph` and
     `Papers.arxiv_2306_12852.isThinForDoublingMeasures_euclideanGraph_of_isHomZygmund`
   - `Papers.arxiv_2306_12852.measure_euclideanGraph_eq_zero` and
     `Papers.arxiv_2306_12852.measure_euclideanGraph_eq_zero_of_isHomZygmund`
   - `Papers.arxiv_2306_12852.measure_euclideanGraph_eq_zero_of_isDoublingMeasure` and
     `Papers.arxiv_2306_12852.measure_euclideanGraph_eq_zero_of_isDoublingMeasure_of_isHomZygmund`
   - `Papers.arxiv_2306_12852.measure_euclideanGraph_eq_zero_of_closedBall_half` (assuming only
     `[MeasureTheory.IsLocallyFiniteMeasure μ]` alongside the literal nonempty closed-ball
     half-radius inequality of Definition 2.1)

---

### 2. Homogeneous vs. bounded Zygmund characterization in Fact 2.3 (`plane_approx`, `main.tex`, lines 135–141)

1. **Source location**: `main.tex` (`arXiv:2306.12852v1`), Section 2,
   Fact 2.3 (`plane_approx` and Eq. `M_def`, lines 135–141), compared with Definition 1.1
   (`zyg_class`, lines 99–104).
2. **Counterexample explanation**: Definition 1.1 (`zyg_class`) defines the Zygmund class
   $\Lambda_*(\mathbb{R}^d)$ as the space of **bounded** continuous functions $f : \mathbb{R}^d \to
   \mathbb{R}$ with finite second-difference seminorm $\|f\|_* < \infty$. Fact 2.3
   (`plane_approx`) then asserts that the existence of $M$ independent of $x_0$ and $r$ such
   that every ball $B = B(x_0, r) \subset \mathbb{R}^d$ admits a degree-$1$ polynomial $P$ with
   $\sup_{x \in B} |f(x) - P(x)| \le M r$ *"characterizes Zygmund functions"*. In Jonsson–Wallin's
   inhomogeneous space $L_1(\mathbb{R}^d) = \Lambda_*(\mathbb{R}^d)$, global boundedness
   $\|f\|_{L^\infty(\mathbb{R}^d)} < \infty$ is imposed alongside polynomial approximation; without
   boundedness, uniform $O(r)$ affine approximation on balls characterizes the **homogeneous**
   Zygmund class $\dot{\Lambda}_*(\mathbb{R}^d)$, not $\Lambda_*(\mathbb{R}^d)$. Explicitly, on
   $\mathbb{R}^{d+1}$ ($d \ge 0$), the coordinate linear functional $f(x) = x_0$ is itself an affine
   map ($P = f$), so $\sup_{x \in B(x_0, r)} |f(x) - P(x)| = 0 \le 0 \cdot r$ on every open ball,
   yet $f$ has unbounded range and therefore does not belong to $\Lambda_*(\mathbb{R}^{d+1})$.
3. **Compiling Lean counterexample** (`Papers/arxiv-2306.12852/Preliminaries.lean`):
   - `Papers.arxiv_2306_12852.exists_affineMap_ball_sSup_and_not_memZygmundClass`
4. **Sharp repaired theorems** (`Papers/arxiv-2306.12852/Preliminaries.lean` and
   `PaperLib/Analysis/FunctionalSpaces/NormedZygmund.lean`):
   - `Papers.arxiv_2306_12852.isHomZygmund_iff_exists_affineMap_ball_sSup` and
     `TauCeti.isHomZygmund_iff_exists_affineMap_ball` (exact two-way characterization of the
     homogeneous Zygmund class `TauCeti.IsHomZygmund`)
   - `Papers.arxiv_2306_12852.memZygmundClass_iff_isBounded_and_exists_affineMap_ball_sSup` and
     `TauCeti.memZygmundClass_iff_isBounded_and_exists_affineMap_ball` (exact two-way
     characterization of the bounded Zygmund class `TauCeti.MemZygmundClass`)

---

### Internal Proof-Step Repairs (No Change to Theorem/Lemma Statements)

Both Lemma 2.4 (`P_balls`) and Theorem 2.6 (`main_result`) hold faithfully without
altering their statements; we note two internal proof slips in Lemma 2.4 repaired in
`Papers/arxiv-2306.12852/OffsetBalls.lean`:

- **Display `diff_in_P` (`main.tex`, lines 158–160)**: The intermediate chain writes
  $|P_B(x) - P_B(x_0)|^2 = |P_B(x - x_0)|^2$ (false when $P_B(0) \neq 0$) and
  $(\sum_{i=1}^d |a_i| |x_i - x_0[i]|)^2 \le \sum_{i=1}^d a_i^2 |x_i - x_0[i]|^2$ (false for
  $d \ge 2$, e.g. $a = (1, 1)$ and $x - x_0 = (1, 1)$ give $4 \not\le 2$; witnessed by
  `Papers.arxiv_2306_12852.exists_affineMap_sub_sq_ne_and_sum_abs_sq_gt`). Applying Cauchy–Schwarz
  directly to $P_B(x) - P_B(x_0) = \langle \nabla P_B, x - x_0 \rangle$ proves the stated bound
  $|P_B(x) - P_B(x_0)|^2 \le \|x - x_0\|^2 \|\nabla P_B\|^2$
  (`Papers.arxiv_2306_12852.sq_affineMap_sub_le`).
- **Case (ii) scale mismatch in Lemma 2.4 (`main.tex`, lines 184–203)**: Setting
  $r' = \min(r/2, M r / |\nabla P_B|)$ yields an exterior ball $B(z_0'', r')$ at distance
  $|z_0 - z_0''| \le (5 M + 1) r$, which exceeds $(5 M + 1) r'$ whenever $|\nabla P_B| > M$. In
  `Papers.arxiv_2306_12852.exists_offset_ball_euclideanGraph_of_isHomZygmund`, we split into a
  moderate-gradient vertical shift ($|\nabla P| \le 4 M_0 + 4$) at radius $R$ and a steep-gradient
  horizontal shift $z = (x_0 - 3 r u, f(x_0))$ at common radius
  $r = (M_0 + 1) R / \|\nabla P\|$ along $u = \|\nabla P\|^{-1} \nabla P$, achieving
  $\|z - z_0\| = 3 r \le (5 M + 1) r$.

## Module Breakdown

| Module | Lines |
| :--- | ---: |
| `Papers/arxiv-2306.12852/Preliminaries.lean` | 511 |
| `Papers/arxiv-2306.12852/OffsetBalls.lean` | 650 |
| `Papers/arxiv-2306.12852/MainResult.lean` | 594 |
| `Papers/arxiv-2306.12852/QuasisymmetricNull.lean` | 439 |
| `Papers/arxiv_2306_12852/` | 132 |
| **Total (`Papers/arxiv-2306.12852*`)** | **2,326** |
