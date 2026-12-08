# On Second-Order Cone Functions (`arXiv:2308.01360`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Shafiu Jibrin and James W. Swift,
*On Second-Order Cone Functions* (`arXiv:2308.01360`, source in
`socf.tex`).

## Formalization Notes

All references below are to the compiled LaTeX source
`socf.tex` (`arXiv:2308.01360`).

### 1. Theorem 14, Part 4: Global Maximum Value Formula (line 832)

- **Source statement (`socf.tex`, Theorem 14, part 4, lines 830–832)**:
  For a positive-definite second-order cone function
  $f(x) = c^T x + d - \sqrt{\delta^2 + (x - x_*)^T M (x - x_*)}$ with
  $c^T M^{-1} c < 1$ and $\delta > 0$, the unique critical point is
  $x_{cp} := x_* + \frac{\delta}{\sqrt{1 - c^T M^{-1} c}} M^{-1} c$, and the paper writes
  the global maximum value as
  $$f(x_{cp}) = c^T x_{cp} + d - \delta \sqrt{1 - c^T M^{-1} c}.$$
- **Note**: Substituting $x_{cp} - x_* = \frac{\delta}{\sqrt{1 - q}} M^{-1} c$
  (where $q := c^T M^{-1} c < 1$) gives
  $$c^T x_{cp} = c^T x_* + \frac{\delta q}{\sqrt{1 - q}}, \qquad
  \sqrt{\delta^2 + (x_{cp} - x_*)^T M (x_{cp} - x_*)} = \frac{\delta}{\sqrt{1 - q}},$$
  so the actual value at $x_{cp}$ is
  $$f(x_{cp}) = c^T x_* + d - \delta \sqrt{1 - c^T M^{-1} c}
  = c^T x_{cp} + d - \frac{\delta}{\sqrt{1 - c^T M^{-1} c}}.$$
  The printed expression agrees with $f(x_{cp})$ if and only if $c = 0$. By contrast, Example 15
  on line 985 of the paper ($x_* = (0,0)$, $d = 0$, $\delta = 1$, $c = (0.7, 0.7) \neq 0$)
  computes $f(x_{cp}) = -\sqrt{1 - 0.7^2}$, matching the intended formula
  $c^T x_* + d - \delta\sqrt{1 - c^T M^{-1} c}$.
- **Lean counterexample**: `Papers.arxiv_2308_01360.socfQuad_socfCritPt_ne_inner_socfCritPt_fin_one`
  (`Papers/arxiv-2308.01360/Boundedness.lean`), instantiated on `EuclideanSpace ℝ (Fin 1)` with
  $M = [[1]]$, $c = [1/2]$, $d = 0$, $\delta = 1$, $x_* = [0]$ (all standing and local
  hypotheses satisfied: $M \succ 0$, $\delta > 0$, $c^T M^{-1} c = 1/4 < 1$).
- **Amended Lean theorem**: `Papers.arxiv_2308_01360.socfQuad_socfCritPt` and
  `Papers.arxiv_2308_01360.socfQuad_posDef_lt_one_delta_pos`
  (`Papers/arxiv-2308.01360/Boundedness.lean`), together with the exact equivalence
  `Papers.arxiv_2308_01360.socfQuad_socfCritPt_eq_inner_socfCritPt_iff`.

### 2. Remark 20: Feasible-Region Compact-Case Trichotomy (line 1083)

- **Source statement (`socf.tex`, lines 1082–1085)**:
  When $M$ is positive definite and $c^T M^{-1} c < 1$, Remark 20 sets
  $\tilde d := d - \delta \sqrt{1 - c^T M^{-1} c}$ and states that
  $\mathcal{R} = \{x \in \mathbb{R}^n \mid f(x) \ge 0\}$ is empty if $\tilde d < 0$, the
  singleton $\{x_{cp}\}$ if $\tilde d = 0$, and has nonempty interior if $\tilde d > 0$.
- **Note**: Because the global maximum of $f$ is
  $c^T x_* + d - \delta \sqrt{1 - c^T M^{-1} c}$ (see Item 1 above), the threshold parameter
  omits the linear center shift $c^T x_*$; when $x_* = 0$ (or $c^T x_* = 0$), the two formulas
  coincide, but for general $x_*$ the unshifted $\tilde d$ misclassifies $\mathcal{R}$.
- **Lean counterexamples**:
  - `Papers.arxiv_2308_01360.socfFeasibleSet_nonempty_of_unshifted_dTilde_neg_fin_one`
    (`Papers/arxiv-2308.01360/FeasibleRegion.lean`): on `EuclideanSpace ℝ (Fin 1)` with
    $M = [[1]]$, $c = [1/2]$, $d = 0$, $\delta = 1$, $x_* = [10]$, one has
    $d - \delta\sqrt{1 - c^T M^{-1} c} < 0$, yet $\mathcal{R}$ has nonempty interior (and is
    nonempty).
  - `Papers.arxiv_2308_01360.socfFeasibleSet_empty_of_unshifted_dTilde_pos_fin_one`
    (`Papers/arxiv-2308.01360/FeasibleRegion.lean`): on `EuclideanSpace ℝ (Fin 1)` with
    $M = [[1]]$, $c = [1/2]$, $d = 2$, $\delta = 1$, $x_* = [-10]$, one has
    $d - \delta\sqrt{1 - c^T M^{-1} c} > 0$, yet $\mathcal{R} = \emptyset$.
- **Amended Lean theorem**: `Papers.arxiv_2308_01360.socfFeasibleSet_trichotomy_of_posDef`
  (`Papers/arxiv-2308.01360/FeasibleRegion.lean`), using
  $\tilde d := \langle c, x_* \rangle + d - \delta \sqrt{1 - c^T M^{-1} c}$.

### 3. Equation `(2.3)` in Proof of Theorem 10: Missing Square Root in Subleading Term (line 656)

- **Source statement (`socf.tex`, Eq. (2.3), lines 651–658)**:
  For $v^T M v \neq 0$, the proof writes
  $$\frac{f(v t) - f(-v t)}{2} = c^T v\, t + \frac{v^T M x_*}{v^T M v} + O(1/t)
  \quad \text{as } t \to \infty.$$
- **Note**: Substituting Eq. (2.2) (line 644), whose constant term is
  $d + \frac{v^T M x_*}{\sqrt{v^T M v}}$, into $(f(vt) - f(-vt))/2$ gives
  $$\frac{f(v t) - f(-v t)}{2} = c^T v\, t + \frac{v^T M x_*}{\sqrt{v^T M v}} + O(1/t);$$
  the square root in the denominator was omitted in Eq. (2.3). The proof of Theorem 10
  on lines 661–662 uses only the leading slope $c^T v$, so the theorem statement itself is
  unaffected.
- **Lean counterexample**: `Papers.arxiv_2308_01360.not_isBigO_socfQuad_ray_diff_unrooted`
  (`Papers/arxiv-2308.01360/Uniqueness.lean`), on strictly concave `socfQuad 0 0 1 M xStar` with
  $M = [[4]]$, $x_* = [1]$, $v = [1]$.
- **Amended Lean theorem**: `Papers.arxiv_2308_01360.isBigO_socfQuad_ray_diff`
  (`Papers/arxiv-2308.01360/Uniqueness.lean`).

## Source & Attribution

- **Title**: *On Second-Order Cone Functions*
- **Authors**: Shafiu Jibrin, James W. Swift
- **Copyright**: Copyright © 2023 Shafiu Jibrin and James W. Swift (retained by the authors under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2308.01360](https://arxiv.org/abs/2308.01360) (`arXiv:2308.01360v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this adaptation are provided as-is without
  warranties of any kind (see Section 5 of CC BY 4.0 at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (the Lean modules under
  `Papers/arxiv-2308.01360/` and `Papers/arxiv_2308_01360/`, together with `README.md` and
  `## Formalization Notes`) is an AI-generated adapted work translating and formalizing the mathematical
  definitions, theorems, examples, and proofs of the source preprint into Lean 4. No endorsement by
  or affiliation with the original authors or copyright holders is implied.

## Scope and Carriers

- **Carriers**: Second-order cone functions are formalized directly on genuine Euclidean spaces
  `EuclideanSpace ℝ ι` (`‖·‖`, `⟪·, ·⟫_ℝ`) and real matrices `Matrix κ ι ℝ` via
  `Matrix.toEuclideanLin`, `Matrix.PosSemidef`, `Matrix.PosDef`, `Matrix.pinv`, `CFC.sqrt`,
  `ConcaveOn`, `StrictConcaveOn`, `HasGradientAt`, `gradient`, and `ContDiff`.
- **Dimension convention**: As stated in the source preprint (`socf.tex`, line 167), matrix/space
  dimensions $m, n$ are positive integers; `IsSOCF` enforces `[NeZero m]`, and strict-concavity
  and parameter-uniqueness equivalences (`strictConcaveOn_socf_iff`,
  `strictConcaveOn_socfQuad_iff`, `uniqueParams_iff_posDef`) carry `[Nonempty ι]` (matching
  $n \ge 1$, since on `Fin 0` a singleton domain makes `StrictConcaveOn` and `PosDef` hold
  vacuously).
- **Package modules**: [`Papers/arxiv_2308_01360/`](Papers/arxiv_2308_01360/)
  (`'Papers.arxiv_2308_01360'`, namespace `Papers.arxiv_2308_01360`).
- **Formalization notes**: Three minor statement/formula discrepancies in the preprint are documented with
  compiling Lean counterexamples and amended theorems in `## Formalization Notes`.

## Source-to-Lean Correspondence

| Source item (`socf.tex`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Sec. 1, Def. 1 (Eq. `(1.1)`) & orthogonal invariance (lines 210–211, 470) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `socf`, `IsSOCF`, `socfFeasibleSet`, `socf_orthogonal_invariant` |
| Sec. 2, Ex. 2 (lines 253–264) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `socf_example_1d`, `socf_example_1d_delta_zero`, `socf_example_1d_at_xStar` |
| Sec. 2, Rem. 3 (lines 291–299) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `socf_comp_affine`, `isSOCF_comp_affine` |
| Sec. 2, Lem. 4 (lines 305–356) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `socf1D`, `socf1DQuad`, `concaveOn_socf1D`, `socf1D_eq_socf1DQuad`, `deriv2_socf1DQuad`, `strictConcaveOn_socf1D_iff` |
| Sec. 2, Thm. 5 (lines 357–390) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `concaveOn_socf`, `strictConcaveOn_socf_iff`, `not_strictConcaveOn_socf_square` |
| Sec. 2, Ex. 6 (lines 419–466) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `ex4a`–`ex4d`, `rank_ex4aMat`–`rank_ex4dMat`, `strictConcaveOn_ex4a`, `not_strictConcaveOn_ex4b`–`d` |
| Sec. 2, Thm. 7 (Eq. `(2.1)`) & Rem. 8 (lines 481–514) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `socfQuad`, `socf_eq_socfQuad`, `socf_eq_socfQuad_params`, `IsSOCF.exists_socfQuad`, `concaveOn_socfQuad`, `strictConcaveOn_socfQuad_iff`, `strictConcaveOn_socfQuad_iff_pos` |
| Sec. 2, Ex. 9 (lines 515–546) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `ex23Mat`, `ex23Vec`, `ex23Mat_pinv`, `ex23Mat_transpose_mul_self`, `ex23_xStar`, `ex23_proj`, `ex23_delta`, `socf_ex23_at_xStar`, `socf_ex23_eq_socfQuad` |
| Sec. 2, Thm. 10 (Eqs. `(2.2)`–`(2.4)`, lines 604–699) | [`Uniqueness.lean`](Papers/arxiv_2308_01360/Uniqueness.lean) | `isBigO_socfQuad_ray_sub_slant`, `isBigO_socfQuad_ray_diff`, `isBigO_socfQuad_ray_sum`, `uniqueParams_zero_of_eq`, `uniqueParams_ne_zero_of_eq`, `uniqueParams_of_eq`, `socfQuad_eq_socfQuad_iff`, `uniqueParams_iff_posDef` |
| Sec. 2, Ex. 11 (lines 763–777) | [`Uniqueness.lean`](Papers/arxiv_2308_01360/Uniqueness.lean) | `ex11Mat`, `posSemidef_ex11Mat`, `ex11_not_posDef`, `ker_ex11Mat_toEuclideanLin`, `ex11_socfQuad_eq`, `ex11_nonunique_witness` |
| Sec. 2, Thm. 12 & Rem. 13 (lines 782–806) | [`Defs.lean`](Papers/arxiv_2308_01360/Defs.lean) | `canonicalMat`, `canonicalVec`, `sq_add_quad_eq_norm_sq_canonical`, `socfQuad_eq_socf_canonical`, `exists_canonical_socf_of_socfQuad`, `isSOCF_socfQuad` |
| Sec. 2, Lower unboundedness (line 807) | [`Boundedness.lean`](Papers/arxiv_2308_01360/Boundedness.lean) | `not_bddBelow_range_of_concaveOn_univ`, `IsSOCF.not_bddBelow_range_of_exists_ne`, `bddBelow_range_socfQuad_iff` |
| Sec. 2, Thm. 14 (parts 1–6, lines 811–933) | [`Boundedness.lean`](Papers/arxiv_2308_01360/Boundedness.lean) | `bddAbove_range_socfQuad_iff_of_posDef`, `socfCritPt`, `socfQuad_socfCritPt`, `socfQuad_posDef_lt_one_delta_zero`–`gt_one_delta_pos`, `socfQuad_socfCritPt_ne_inner_socfCritPt_fin_one` |
| Sec. 2, Ex. 15 (lines 965–987) | [`Boundedness.lean`](Papers/arxiv_2308_01360/Boundedness.lean) | `ex15Mat`, `posDef_ex15Mat`, `ex15Mat_eigenvalues`, `ex15Mat_inv`, `ex15_top_row_origin`, `ex15_top_mid_ray`, `ex15_bot_left_critPt`, `ex15_bot_mid_upperBound`, `ex15_right_col_not_bddAbove` |
| Sec. 2, Thm. 16, Rem. 17, Ex. 18 (lines 989–1053) | [`FeasibleRegion.lean`](Papers/arxiv_2308_01360/FeasibleRegion.lean) | `bddAbove_range_socfQuad_iff_of_posSemidef`, `posDef_range_and_pinv`, `ex18Mat`, `ex18Mat_pinv`, `bddAbove_ex18_iff` |
| Sec. 2, Thm. 19 & Rem. 20 (lines 1058–1085) | [`FeasibleRegion.lean`](Papers/arxiv_2308_01360/FeasibleRegion.lean) | `isClosed_socfFeasibleSet_socfQuad`, `convex_socfFeasibleSet_socfQuad`, `isBounded_socfFeasibleSet_socfQuad_iff`, `socfFeasibleSet_trichotomy_of_posDef` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib Papers
lake exe axioms --module 'Papers.arxiv_2308_01360'
```
