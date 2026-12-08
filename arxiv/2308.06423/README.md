# Equidissections of Darts (`arXiv:2308.06423`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Yusong Deng and Iwan Praton, *Equidissections of darts* (`arXiv:2308.06423`, staged `2023-08-11`; compiled source `main.tex`).

## Formalization Notes

Notes on mathematical discrepancies identified in Yusong Deng and Iwan Praton, *Equidissections of darts*, `arXiv:2308.06423` (staged `2023-08-11`; `main.tex`).

### 1. Sign Typo in Parameter $q$ and Area 3 Factor in Proof of Theorem 2 (`main.tex`, line 75)

- **Source location**: Section 2, proof of Theorem 2 (`main.tex`, line 75).
- **Compiled text**:
  > We choose $q = r(t - r - 2s)/2st$ and $p = q + (r - 2s)/t$ where $t$ is an odd integer and $t \ge r$. ... It is also straightforward to calculate that area 1 is $(r-2s)(t-r)/(4st)$, area 2 is $(r-2s)(t-r+2s)/(4st)$, and area 3 is $(2r-2s)(r-s)/(4st)$. Therefore these areas are in the proportion $(t-r) : (t-r+2s) : 2(r-s)$.
- **Note**:
  1. Under the hypotheses $r > 2s > 0$ and $t \ge r$, the printed expression $q_{\mathrm{printed}} = \frac{r(t - r - 2s)}{2st}$ fails to satisfy $q \ge 1$ whenever $t < r + 2s + \frac{2st}{r}$ (and is strictly negative for $r \le t < r + 2s$; for instance, when $r = 3$, $s = 1$, $t = 3$, we have $q_{\mathrm{printed}} = -1 < 1$, placing $(p, q_{\mathrm{printed}})$ outside $D(3/2)$).
  2. For triangle 3 with vertices $(0, 1)$, $(p, q)$, and $(a, a)$ where $a = r/(2s)$, the area is $\frac{1}{2}(p(a - 1) - (q - 1)a) = \frac{(r - 2s)(2r - 2s)}{4st}$, whereas `main.tex`, line 75 transposes the factor of $2$ and prints $\frac{(2r - 2s)(r - s)}{4st}$ (which does not sum with areas 1 and 2 to $\mathrm{area}(D(a)) = \frac{r - 2s}{2s}$ and does not have the stated proportion $(t - r) : (t - r + 2s) : 2(r - s)$).
- **Repair formalized in Lean**: Setting
  $$q = \frac{r(t - r + 2s)}{2st}, \qquad p = q + \frac{r - 2s}{t}$$
  satisfies $q - 1 = \frac{(r - 2s)(t - r)}{2st} \ge 0$, places $(p, q)$ on the slant edge from $(1, 0)$ to $(a, a)$ with $1 < p < a$, and gives the exact three triangle areas $\frac{(r - 2s)(t - r)}{4st}$, $\frac{(r - 2s)(t - r + 2s)}{4st}$, and $\frac{(r - 2s)(2r - 2s)}{4st}$ summing to $\frac{r - 2s}{2s}$ in the proportion $(t - r) : (t - r + 2s) : 2(r - s)$. This repair is formalized in `Papers.arxiv_2308_06423.theorem_two_dart_rational_ge` (`Papers/arxiv_2308_06423/RationalDarts.lean`), together with the counterexample `Papers.arxiv_2308_06423.theorem_two_printed_q_counterexample` witnessing $q_{\mathrm{printed}} = -1 < 1$ at $r = 3, s = 1, t = 3$.

## Source & Attribution

- **Title**: *Equidissections of darts*
- **Author(s)**: Yusong Deng, Iwan Praton
- **Copyright**: Copyright © 2023 Yusong Deng, Iwan Praton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06423 (`arXiv:2308.06423v1`); arXiv math.MG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every definition, construction, lemma, theorem, example, and corollary in `main.tex` is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on planar Jordan curves (`TauCeti.Analysis.Complex.PlaneSeparation.Inside`), oriented simple polygons (`PaperLib.Geometry.Polygon.OrientedArea`), and reusable triangle dissection infrastructure (`PaperLib.Geometry.Polygon.Equidissection`).

## Module Map

- [`PaperLib/Geometry/Polygon/Equidissection.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Polygon/Equidissection.lean): Reusable planar triangle dissections (`EuclideanGeometry.IsTriangleDissection`), equal-area triangle dissections (`EuclideanGeometry.IsTriangleEquidissection`), equidissection spectra (`Polygon.equidissectionSpectrum`), triangle $n$-equidissection constructions, finite-ratio refinement, disjoint-interior region gluing, affine invariance, positive even spectrum closure from a $2$-equidissection, and nonconvexity obstruction for $1$-equidissections.
- [`Papers/arxiv_2308_06423/`](Papers/arxiv_2308_06423/): Root umbrella re-exporting all paper modules.
- [`Papers/arxiv_2308_06423/Defs.lean`](Papers/arxiv_2308_06423/Defs.lean): Darts $D(a)$ ($a > 1$), kites and nonconvex kites $Q(a)$ ($a > 0$, $a \ne 1/2$), simplicity and Jordan enclosed-region characterizations, positive even equidissection spectra, the affine equivalence $D(a) \cong Q((a-1)/(2a-1))$, and Lemma 1 (area-proportional triangle dissection refinement).
- [`Papers/arxiv_2308_06423/RationalDarts.lean`](Papers/arxiv_2308_06423/RationalDarts.lean): Equidissections of rational darts $D(r/(2s))$ of cardinality $r + 2k$ for all $k \ge 0$ (Theorem 2, proved without requiring $\gcd(r, s) = 1$ or odd $r$), odd equidissections below $r$ when $s$ is even (Theorem 3), odd equidissections below $r$ when $s$ is odd and $r - s$ has an odd divisor $t > r - 2s$ (Theorem 4), the concrete witness $9 \in S(D(11/10))$, and the congruence criterion $2s < r < 3s$ with $r \not\equiv s \pmod 4$.
- [`Papers/arxiv_2308_06423/QuadraticDartsAndKites.lean`](Papers/arxiv_2308_06423/QuadraticDartsAndKites.lean): Five-triangle dissections of nonconvex kites $Q(\sqrt{2k+1}/(4k+2))$ yielding odd equidissections of size $8k^2 + 6k + 1$ (Theorem 5), the affine-conjugate corollary for darts $D((4k + 1 + \sqrt{2k+1})/(4k))$, and three-region dissections of convex kites $Q(\sqrt{m}/2)$ for odd $m > 1$ (Theorem 6).
- `## Formalization Notes`: Mathematical note on a sign typo in the printed parameter $q$ in the proof of Theorem 2.

## Paper-to-Lean Correspondence

| Compiled Source (`main.tex`) | Lean 4 Declaration (`Papers.arxiv_2308_06423`) |
|:--- |:--- |
| Sec. 1: Dart $D(a)$ ($a > 1$) | `Polygon.dart`, `Polygon.isSimple_dart`, `Polygon.enclosedRegion_dart` |
| Sec. 1 & 2: Kite / nonconvex kite $Q(a)$ ($a > 0$, $a \ne 1/2$) | `Polygon.kiteDart`, `Polygon.isSimple_kiteDart`, `Polygon.enclosedRegion_kiteDart_of_lt_half`, `Polygon.enclosedRegion_kiteDart_of_half_lt` |
| Sec. 1: Positive even spectrum of $D(a)$ and $Q(a)$ | `Polygon.even_mem_equidissectionSpectrum_dart`, `Polygon.even_mem_equidissectionSpectrum_kiteDart`, `Polygon.one_notMem_equidissectionSpectrum_dart` |
| Sec. 2, Lemma 1 (`main.tex:28-34`) | `Polygon.lemma_one_equidissection`, `Polygon.lemma_one_of_sum_volume_eq` |
| Sec. 2, Theorem 2 (`main.tex:42-76`, Fig. 1 left) | `theorem_two_dart_rational_ge` |
| Sec. 2, Theorem 3 (`main.tex:80-90`, Fig. 1 right) | `theorem_three_dart_even_s` |
| Sec. 2, Remark on $D(3/2)$ (`main.tex:92`) | `Polygon.one_notMem_equidissectionSpectrum_dart` (at $a = 3/2 > 1$) |
| Sec. 2, Theorem 4 (`main.tex:94-118`, Fig. 1 right) | `theorem_four_dart_odd_s_factor` |
| Sec. 2, Example $a = 11/10$ (`main.tex:120`) | `nine_mem_equidissectionSpectrum_dart_eleven_tenths` |
| Sec. 2, Congruence corollary (`main.tex:122`) | `corollary_four_dart_odd_s_not_mod_four` |
| Sec. 2, Affine equivalence $D(a) \to Q(a')$ (`main.tex:124-129`) | `Polygon.dartToKiteDartAffine`, `Polygon.equidissectionSpectrum_dart_eq_kiteDart` |
| Sec. 2, Theorem 5 (`main.tex:132-188`, Fig. 2 left) | `theorem_five_nonconvex_kite_odd_radical`, `corollary_five_dart_quadratic_odd_radical` |
| Sec. 2, Theorem 6 (`main.tex:192-200`, Fig. 2 right) | `theorem_six_kite_odd_radical` |
