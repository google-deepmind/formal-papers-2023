# Turán–Erőd Type Inequalities in $L^q(K, \mu)$ (`arXiv:2306.14315`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All line and section citations below refer to the compiled LaTeX source `main.tex` (`arXiv:2306.14315`; no separate versioned `vN` metadata file is present in the staged source). Each discrepancy below is accompanied by a verified Lean 4 counterexample on genuine complex domains and a repaired formalization in `Papers/arxiv_2306_14315/`.

### 1. Geometric scaling factor $w^2 / d$ vs $w / d^2$ in Corollaries 1 and 2

- **Source location**: Section 1 (Corollary 1, line 290; line 297; Corollary 2, line 305) and Section 6 (Corollary 1 inequality, line 1017; Corollary 2 inequality, line 1052).
- **Note**: Theorem 1 (lines 276–279) proves the bound
  $$M_{n,q}(K, \mu) \le C_q(\delta, \theta) \frac{w}{d^2} n,$$
  which has the homogeneous scaling of $\mathrm{length}^{-1}$ matching $\|p'\|_q / \|p\|_q$. In Corollaries 1 and 2, as well as the $q = \infty$ consequence at line 297 and the applications of Theorem 1 in Section 6 (lines 1017 and 1052), the geometric ratio is printed as $\frac{w^2}{d} n$ instead of $\frac{w}{d^2} n$.
- **Lean counterexamples**: `Papers.arxiv_2306_14315.cor1_printed_scaling_counterexample` and `Papers.arxiv_2306_14315.cor2_printed_scaling_counterexample` in `Corollaries.lean`. For every $0 < q \le \infty$, on the compact convex disk $K = \overline{B}(0, R)$ with $R = \frac{1}{4 \max(1, C)}$ (where $C$ is `cor1Const q` or `cor2Const q`), we have $d(K) = w(K) = 2R$ and threshold $0 \le 1 = n$, while for $p(z) \in \mathcal{P}_1(K)$ we have $M_{1,q}(K, \mu) \ge \frac{1}{2R} = 2\max(1, C) > \frac{1}{2} \ge C \frac{w(K)^2}{d(K)} \cdot 1$.
- **Amended formalization**: `Papers.arxiv_2306_14315.corollary1`, `Papers.arxiv_2306_14315.corollary2`, and `Papers.arxiv_2306_14315.corollary2_volume` (`Corollaries.lean`) prove the dimensionally consistent bound with factor `width K / diam K ^ 2`.

### 2. Missing exponent $q^2$ in the second radical of $C_q^*$

- **Source location**: Section 1 (Corollary 2 constant definition, line 309) vs Section 6 (lines 1059–1069).
- **Note**: The definition of $C_q^*$ in Section 1 (line 309) prints
  $$C_q^* := 121 \frac{5q + 4 + 2\sqrt{4q^2 + 10q + 4}}{9q} \left(4q + 5 + 2\sqrt{4q + 10q + 4}\right)^{1/q},$$
  where the second square root has $4q + 10q + 4$ instead of $4q^2 + 10q + 4$. In the Section 6 derivation (lines 1059–1069), $Q := \sqrt{4q^2 + 10q + 4}$ is substituted consistently into both factors, yielding $\left(4q + 5 + 2\sqrt{4q^2 + 10q + 4}\right)^{1/q}$.
- **Lean counterexamples**: `Papers.arxiv_2306_14315.cor2ConstPrinted_lt_cor2Const` (`Corollaries.lean`) proves that for every finite $q > 1$, the printed constant is strictly smaller than the true optimized constant `cor2Const`, and `Papers.arxiv_2306_14315.cor2ConstPrinted_two_lt_theorem1Const` proves at $q = 2$ that the printed constant is strictly smaller than `theorem1Const (ENNReal.ofReal 2) δ (δ / 4)` for every $\delta \in (0, 1)$, so it cannot follow from Theorem 1 with $\theta = \delta / 4$.
- **Amended formalization**: `Papers.arxiv_2306_14315.cor2Const`, `Papers.arxiv_2306_14315.corollary2`, and `Papers.arxiv_2306_14315.corollary2_volume` (`Corollaries.lean`) use the corrected radical $\sqrt{4q^2 + 10q + 4}$.

### 3. Width bound $w \le 1$ and perimeter bound $4(1 + w) \le 8$ after $d = 2$ normalization

- **Source location**: Section 5 (line 953) and Section 6 (line 1011).
- **Note**: After normalizing $K$ by an affine map so that $d(K) = 2$ with diameter endpoints $\pm 1 \in K$, Section 5 states the large-width case as $(1 - \delta)/m < w \le 1$ (line 953), and Section 6 bounds the boundary arc length via $\mu(K) \le 4(1 + w) \le 8$ (line 1011). For general compact convex sets of diameter $2$, the sharp upper bound is $w \le d = 2$, not $w \le 1$.
- **Lean counterexample**: `Papers.arxiv_2306_14315.normalized_width_gt_one_counterexample` (`Corollaries.lean`) shows that the closed unit disk $K = \overline{B}(0, 1)$ is compact, convex, contains $\pm 1$, and has $\mathrm{diam}(K) = 2$, while $w(K) = 2 > 1$ and $4(1 + w(K)) = 12 > 8$.
- **Amended formalization**: `Papers.arxiv_2306_14315.largeWidth_normalized` (`LargeWidth.lean`) removes the $w \le 1$ restriction so the large-width branch covers the full range $(1 - \delta)/m < w \le 2$, and `Papers.arxiv_2306_14315.hausdorffMeasure_one_frontier_le_eight` (`ConvexSlices.lean`) establishes $\mathcal{H}^1(\partial K) \le 8$ directly from the bounding rectangle $[-1, 1] \times [y_{\min}, y_{\max}]$, whose height satisfies $y_{\max} - y_{\min} \le \mathrm{diam}(K) = 2$.

### 4. Left-half strip endpoint formula in the proof of Lemma 2

- **Source location**: Section 2, Proof of Lemma 2 (lines 405–406).
- **Note**: In the proof of Lemma 2, $K_\delta$ is partitioned into strips $Q_\ell = \{x + iy \in K : x \in [(\ell - 1)w, \ell w] \cap [-\delta, \delta]\}$ for $\ell \in \{-L+1, \dots, L\}$, and $\ell_0$ is chosen maximizing $\mu(Q_\ell)$. When $\ell_0 \le 0$, line 405 sets
  $$A := w + \max\{-\ell_0 w, -\delta\}$$
  and line 406 asserts $Q_{\ell_0} \subset Q^* := \{x + iy \in K : A - w \le x \le A\}$. When $\ell_0 = 0$, this yields $A = w + \max\{0, -\delta\} = w$ and $Q^* = \{x + iy \in K : 0 \le x \le w\}$, which is disjoint from the interior of $Q_0 \subset \{x + iy \in K : -w \le x \le 0\}$.
- **Lean counterexample**: `Papers.arxiv_2306_14315.lemma2_printed_formula_counterexample` (`Corollaries.lean`) constructs the compact convex diamond $K = \{z \in \mathbb{C} : |\mathrm{Re}\,z| + 20|\mathrm{Im}\,z| \le 1\}$ ($\mathrm{diam}(K) = 2$, $w = w(K) \in [2/21, 1/10]$) with $\delta = \theta = 1/2$ and non-atomic measure $\mu = \lambda|_{S}$ supported on $S = \{z \in K : \mathrm{Re}\,z \in [-3w/4, -w/4]\}$, verifying all hypotheses of Lemma 2 together with $\mu(K \setminus \{-1, 1\}) > 0$, showing $\ell_0 = 0$ is the unique maximizer, and proving both $\neg(Q_0 \subseteq Q^*)$ and $\mu(Q^*) < \frac{w}{2}\theta\,\mu(K)$ for the line-405 formula.
- **Amended formalization**: `Papers.arxiv_2306_14315.lemma2_exists_strip` and `Papers.arxiv_2306_14315.lemma2_exists_strip_ennreal` (`Geometry.lean`) use the intended left endpoint $(\ell_0 - 1)w$, setting $A := w + \max\{(\ell_0 - 1)w, -\delta\}$, which gives $-\delta \le A - w < 0$ and $Q_{\ell_0} \subseteq Q^*$ whenever $\ell_0 \le 0$.

## Source & Attribution

- **Title**: *The growth order of the optimal constants in Tur\'{a}n-Er\H{o}d type inequalities in $L^q(K,\mu)$*
- **Author(s)**: P. Yu. Glazyrina, Yu. S. Goryacheva, Sz. Gy. Révész
- **Copyright**: Copyright © 2023 P. Yu. Glazyrina, Yu. S. Goryacheva, Sz. Gy. Révész (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14315 (`arXiv:2306.14315v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization establishes in Lean 4, using only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`), all main results of `main.tex` (`arXiv:2306.14315`; no separate `vN` version metadata file is present in the staged source directory, and the source numbering skips Lemma 3 directly from Lemma 2 to Lemma 4):

- **Main result (`Theorem 1`)**: For every compact set $K \subset \mathbb{C}$ of positive width $w(K) > 0$, diameter endpoints $A, B \in K$ with $\mathrm{dist}(A,B) = d(K)$, finite Borel measure $\mu$ on $\mathbb{C}$ with $\mu(K) < \infty$, and parameters $\delta, \theta \in (0, 1)$ satisfying $\theta \mu(K) \le \mu(K_\delta)$, the Turán–Erőd inverse Markov constant satisfies
  $$M_{n,q}(K, \mu) \le \frac{121}{1 - \delta}\left(1 + \frac{2}{\theta}\right)^{1/q} \frac{w(K)}{d(K)^2} n$$
  for all $0 < q \le \infty$ and all $n \ge 2(1 + 1/q)\frac{d(K)^2}{w(K)^2}\ln\frac{d(K)}{w(K)}$ (with $1/\infty = 0$).
- **Boundary arc-length and area corollaries (repaired)**: For compact convex domains $K \subset \mathbb{C}$ with $w(K) > 0$, `corollary1` bounds $M_{n,q}(K, \mathcal{H}^1|_{\partial K})$ with $\theta = \delta / 2$ and optimized constant `cor1Const q` (converging to $121$ as $q \to \infty$), and `corollary2` / `corollary2_volume` bound $M_{n,q}(K, \lambda|_K)$ with $\theta = \delta / 4$ and optimized constant `cor2Const q` (also converging to $121$). Both corollaries are formalized with the dimensionally consistent factor $w(K) / d(K)^2$ and the corrected radical $\sqrt{4q^2 + 10q + 4}$ in `cor2Const`; see `## Formalization Notes` for the printed discrepancies and Lean counterexamples.
- **Geometric foundations**: Minimal width `width` is identified with `ConvexBody.minimalWidth` (`PaperLib.Geometry.Convex.Plank.TarskiBang`), and boundary arc-length monotonicity on compact convex bodies uses `Convex.euclideanHausdorffMeasure_frontier_le_of_subset` (`PaperLib.Geometry.ConvexBoundary.ConvexPerimeter`).
- **Intended-domain witness**: `diamond_non_degenerate_witness` exhibits the compact convex diamond $\{z \in \mathbb{C} : |\mathrm{Re}\,z| + 20|\mathrm{Im}\,z| \le 1\}$ ($d = 2$, $2/21 \le w \le 1/10$), verifying that the hypotheses of Theorem 1, Corollary 1, and Corollary 2 are jointly satisfied with $n = \lceil \mathrm{threshold} \rceil$.

## Section-to-Module Mapping

| Source section (`main.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Problem setup and $K_\delta$), Section 2 (Auxiliary results) | [Defs.lean](Papers/arxiv_2306_14315/Defs.lean) | `lqNorm`, `linfNorm`, `lpNorm`, `tendsto_lqNorm_linfNorm`, `polyZerosIn`, `turanErodConst`, `diam`, `width`, `width_eq_minimalWidth`, `kSlice`, `theorem1Threshold`, `theorem1Const`, `turanErodConst_affineMap`, `exists_affineMap_normalize` |
| Section 2 (Lemmas 4–6) | [PolynomialBounds.lean](Papers/arxiv_2306_14315/PolynomialBounds.lean) | `pNK`, `pNKReal`, `fNK`, `mNK`, `pNKReal_strictMonoOn`, `pNKReal_strictAntiOn`, `pNKReal_symm_le`, `exists_fNK_monotone_partition`, `fNK_sub_one_le_left`, `fNK_sub_one_sub_one_le_right` |
| Section 2 (Lemmas 1–2), Section 5 (circle bound) | [Geometry.lean](Papers/arxiv_2306_14315/Geometry.lean) | `mem_closedBall_of_diam_two`, `lemma1_im_le_width`, `lemma1_subset_rectangle`, `lemma2_exists_strip`, `lemma2_exists_strip_ennreal`, `lemma2_strip_endpoints_mem` |
| Section 3 (Outline), Section 4 (Small width) | [SmallWidth.lean](Papers/arxiv_2306_14315/SmallWidth.lean) | `mConst`, `smallWidthIdx`, `smallWidth_normalized_posA_fixedPoly`, `smallWidth_normalized_posA_sharp`, `smallWidth_normalized` |
| Section 5 (`The case of a large width`) | [LargeWidth.lean](Papers/arxiv_2306_14315/LargeWidth.lean) | `sixteen_mul_m_le_121`, `largeWidth_normalized_of_le_real`, `largeWidth_normalized` |
| Section 1 (Theorem 1), Sections 2–5 assembly | [MainTheorem.lean](Papers/arxiv_2306_14315/MainTheorem.lean) | `theorem1` |
| Section 6 (`Proof of the Corollaries`: slice bounds) | [ConvexSlices.lean](Papers/arxiv_2306_14315/ConvexSlices.lean) | `hausdorffMeasure_one_image_affineMap`, `volume_image_affineMap`, `hausdorffMeasure_one_frontier_inter_kSlice_ge`, `hausdorffMeasure_one_frontier_le_eight`, `arcLength_kSlice_bounds`, `volume_le_four_mul_width`, `volume_kSlice_ge`, `volume_kSlice_bounds` |
| Section 1 (Corollaries 1–2), Section 6 | [Corollaries.lean](Papers/arxiv_2306_14315/Corollaries.lean) | `cor1Const`, `tendsto_cor1Const`, `cor2Const`, `tendsto_cor2Const`, `corollary1`, `corollary2`, `corollary2_volume`, `diamond_non_degenerate_witness`, Formalization notes 1–4 counterexamples |
| Umbrella module | [Papers/arxiv_2306_14315/](Papers/arxiv_2306_14315/) | Re-exports all eight modules above |
