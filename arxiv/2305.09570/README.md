# Common End Points of Multivalued Mappings in Ordered Metric Spaces (`arXiv:2305.09570v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Talat Nazir and Sergei Silvestrov, *"Common end points of multivalued
mappings in ordered metric spaces"* (`arXiv:2305.09570v1`).

## Source & Attribution

- **Title**: *Common end points of multivalued mappings in ordered metric spaces*
- **Authors**: Talat Nazir and Sergei Silvestrov
- **Source**: https://arxiv.org/abs/2305.09570 (`arXiv:2305.09570v1`, submitted 2023-05-14)
- **Copyright**: Copyright © 2023 Talat Nazir and Sergei Silvestrov, retained under the Creative
  Commons Attribution 4.0 International license.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`,
  https://creativecommons.org/licenses/by/4.0/,
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0, the original work is provided
  "as-is" and "as-available", without warranties or representations of any kind.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2305_09570/` and
  `Papers/arxiv_2305_09570/*.lean`) together with `README.md` constitute an AI-generated
  formalization adapted from the source preprint `arXiv:2305.09570v1`. No endorsement by the
  original authors is implied.

## Mathematical Scope

Every definition, separating example, theorem, and corollary of `arXiv:2305.09570v1` is formalized
inside `namespace Papers.arxiv_2305_09570` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), without imported megatheorems, open-conjecture assumptions, or
omitted sections, reusing canonical shared carriers from `PaperLib`:

- **Ordered Fréchet $L$-spaces and ordered metric spaces (Section 1)**: comparable pairs
  $X_\preceq$, Fréchet $L$-spaces $(X, c(X), \mathrm{Lim})$ and ordered $L$-/$L_\downarrow$-/
  $L_\uparrow$-metric spaces reusing `PaperLib.Topology.Order.FrechetLSpace`, and the three
  concrete models on $\mathbb{R}^2$, $\{1, 2, \dots\}$, and $\{-1, -2, \dots\}$ showing that the
  three ordered convergence classes are distinct.
- **Bounded-set distances and partial domination (Section 1)**: the class $B(X)$ of nonempty
  bounded subsets of a metric space (`Metric.BoundedNonemptys`), diameter-type supremum and infimum
  set distances $\delta(A, B)$ and $D(A, B)$ (`Metric.subsetSupDist`, `Metric.subsetInfDist`)
  reusing `PaperLib.Topology.FixedPoint.BoundedHyperspace`, fixed-point sets $F_T$ and
  $F_{S, T}$, multivalued end points $Tx = \{x\}$, partially dominating and partially dominated
  correspondences, and the planar line-segment examples on $\mathbb{R}^2$.
- **Common end-point theorems and corollaries (Section 2)**: generalized $(\psi, \varphi)$-weak
  contractions with respect to the four-term gauge $M(x, y)$ and the control-function class
  $\Upsilon$, common end-point existence and uniqueness for partially dominated correspondences on
  complete ordered $L_\downarrow$ metric spaces and partially dominating correspondences on
  complete ordered $L_\uparrow$ metric spaces, the six corollaries for $k$-th iterates, linear
  gauges, distance $(\psi, \varphi)$-weak contractions with altering distance $\psi$
  (`IsAlteringDistance` from `PaperLib.Topology.FixedPoint.AlteringDistance`) and lower
  semicontinuous $\varphi$, and rational $\frac{d(x, y)}{d(x, y) + 1}$ contractions (including
  single-valued dominated self-maps via the pair correspondence $T(x) = \{f(x), g(x)\}$), together
  with non-degenerate joint-hypothesis witnesses for all six corollaries and the planar square
  example on $[0, 1/4] \times [0, 1/4] \subset \mathbb{R}^2$.

## Formalization Notes

- **Piecewise control function $\psi$ in `\label{ExampleNazSe:2.}` (`main.tex:628-638, 679`, `arXiv:2305.09570v1`)**:
  Section 2 defines $\Upsilon$ (`Upsilon`) as the collection of non-decreasing functions
  $\psi : \mathbb{R}_{\ge 0} \to \mathbb{R}_{\ge 0}$ preserving common sequential limits
  (`mem_upsilon_iff_monotone_and_continuous` shows $\psi \in \Upsilon$ iff $\psi$ is monotone and
  continuous). In `\label{ExampleNazSe:2.}`, on $X = [0, 1/4] \times [0, 1/4] \subset \mathbb{R}^2$,
  the preprint defines $\psi(t) = 2t$ for $t \in [0, 1/2)$ and $\psi(t) = 3$ for $t \ge 1/2$
  (`squareExamplePsiRaw`), and states on line 638 that $\psi \in \Upsilon$. Because
  $\lim_{t \to (1/2)^-} 2t = 1 \ne 3 = \psi(1/2)$, the sequences
  $a_n = \frac{1}{2} - \frac{1}{n + 4}$ and $b_n = \frac{1}{2}$ both converge to $\frac{1}{2}$
  while $\psi_{\mathrm{raw}}(a_n) \to 1$ and $\psi_{\mathrm{raw}}(b_n) \to 3$; hence
  `Papers.arxiv_2305_09570.not_mem_upsilon_squareExamplePsiRaw` proves
  `squareExamplePsiRaw ∉ Upsilon` (while `monotone_squareExamplePsiRaw` and
  `isGenWeakContraction_squareExamplePsiRaw` verify monotonicity and the contractive inequality on
  `UnitQuarterSquare`). Replacing the value on $[1/2, \infty)$ by $1$ (`squareExamplePsi`) agrees
  with `squareExamplePsiRaw` throughout $[0, 1/2)$ (`squareExamplePsi_eq_raw_of_lt_half`), where
  every value of $\delta(Sx, Ty)$ and $M(x, y)$ on $X$ lies ($M(x, y) \le \sqrt{2}/4 < 1/2$),
  belongs to $\Upsilon$ (`mem_upsilon_squareExamplePsi`), and satisfies all hypotheses of
  `existsUnique_commonEndPt_of_isPartiallyDominated` (`existsUnique_commonEndPt_squareExample`,
  `isCommonEndPt_squareOrigin`).

## Module Structure

| Module | Paper Section & Items | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_09570/OrderedLSpace.lean` | Section 1 (`\label{DefinNazSe:1.}`–`\label{DefinNazSe:4.}`, `\label{ExamNazSe:1.}`–`\label{ExampNazSe:3.}`) | Comparable pairs $X_\preceq$, `FrechetLSpace` recalls from `PaperLib.Topology.Order.FrechetLSpace`, ordered $L$-/$L_\downarrow$-/$L_\uparrow$-metric spaces, and separating examples on $\mathbb{R}^2$, $\{1, 2, \dots\}$, and $\{-1, -2, \dots\}$. |
| `Papers/arxiv_2305_09570/SetDistance.lean` | Section 1 (`B(X)`, $\delta$, $D$) | `Metric.BoundedNonemptys`, `Metric.subsetSupDist`, `Metric.subsetInfDist`, `multivaluedIter`, multivalued fixed/end points, partial domination, and planar segment examples. |
| `Papers/arxiv_2305_09570/WeakContraction.lean` | Section 2 (`\label{DefinNazSe:6.}`, $\Upsilon$) | Four-term gauge `genContractionMax`, `IsGenWeakContraction`, `Upsilon` and its continuity characterization, and algebraic end-point lemmas. |
| `Papers/arxiv_2305_09570/CommonEndPoint.lean` | Section 2 | Common end-point existence and uniqueness for partially dominated mappings on complete ordered $L_\downarrow$ metric spaces and partially dominating mappings on complete ordered $L_\uparrow$ metric spaces. |
| `Papers/arxiv_2305_09570/DistContraction.lean` | Section 2 (`\label{CorollaryNazSe:1}`–`\label{CorollaryNazSe:3}`) | Iterated $(\psi, \varphi)$-weak contractions, linear contractions in $M(x, y)$, and distance $(\psi, \varphi)$-weak contractions with altering distance $\psi$ (`IsAlteringDistance`) and lower semicontinuous $\varphi$. |
| `Papers/arxiv_2305_09570/Corollaries.lean` | Section 2 (`\label{CorollaryNazSe:4}`–`\label{CorollaryNazSe:6}`) | Rational $\frac{d(x, y)}{d(x, y) + 1}$ corollaries for correspondences and dominated self-maps via $T(x) = \{f(x), g(x)\}$, plus non-degenerate joint-hypothesis witnesses for Corollaries 1–6. |
| `Papers/arxiv_2305_09570/SquareDomain.lean` | Section 2 | Planar square $X = [0, 1/4]^2 \subset \mathbb{R}^2$ (`UnitQuarterSquare`), line-segment and rectangle correspondences $S \ne T$, and contractive gauge bounds. |
| `Papers/arxiv_2305_09570/SquareExample.lean` | Section 2 | Jump analysis of $\psi_{\mathrm{raw}}$ at $t = 1/2$, continuous repair $\psi \in \Upsilon$, unique common end point $(0, 0)$, and dual partially dominating model on `UnitQuarterSquareᵒᵈ`. |
| `Papers/arxiv_2305_09570/` | Full paper (`arXiv:2305.09570v1`) | Top-level module re-exporting all eight modules above. |
