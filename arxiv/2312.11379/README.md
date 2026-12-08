# On locally finite ordered rooted trees and their rooted subtrees

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Geir Agnarsson, Elie Alhajjar, and Aleyah Dawkins, *"On locally finite ordered rooted trees and their rooted subtrees"* (`arXiv:2312.11379v1`), placed entirely inside `namespace Papers.arxiv_2312_11379`.

## Formalization Notes

The following discrepancies were identified when formalizing `arxiv_ver1.tex` (`arXiv:2312.11379v1`) in Lean 4 under standard Lean axioms. For each item, the stated hypotheses admit a compiling counterexample on the paper's intended domains, and a sharp amended theorem is proved.

### 1. Monotonicity Domain of $(x - \gamma)^\beta - x^\alpha$ (`\label{clm:abgamma}`, `arxiv_ver1.tex:1747–1762`)

- **Compiled statement**: Claim `\label{clm:abgamma}` asserts that for real constants $\beta > \alpha > 1$ and $\gamma \ge 1$, the function $g(x) = (x - \gamma)^\beta - x^\alpha$ is strictly increasing on $[\gamma, \infty)$.
- **Mathematical note**: In the supplied factorization $g(x) = x^\alpha ((x - \gamma)^{\beta - \alpha}(1 - \gamma / x)^\alpha - 1)$, the inner factor $(x - \gamma)^{\beta - \alpha}(1 - \gamma / x)^\alpha - 1$ is negative near $x = \gamma$, so multiplying two strictly increasing functions of opposite signs need not preserve monotonicity. Taking $(\alpha, \beta, \gamma) = (2, 3, 1)$ gives $g(1) = -1 > -3 = g(2)$.
- **Counterexamples**: [`not_strictMonoOn_sub_rpow_sub_rpow_two_three_one`](Papers/arxiv_2312_11379/MockInverse.lean) and [`exists_not_strictMonoOn_sub_rpow_sub_rpow`](Papers/arxiv_2312_11379/MockInverse.lean).
- **Formalization**: Strict monotonicity holds on $\{x \ge \gamma \mid \alpha x^{\alpha - 1} \le \beta (x - \gamma)^{\beta - 1}\}$ ([`strictMonoOn_sub_rpow_sub_rpow_of_deriv_nonneg`](Papers/arxiv_2312_11379/MockInverse.lean)), which holds eventually as $x \to \infty$ ([`eventually_mem_deriv_nonneg_locus`](Papers/arxiv_2312_11379/MockInverse.lean)). The downstream power-step inequality in `\label{lmm:uniform}` holds unconditionally on $[1, \infty)$ via monotonicity of $y \mapsto \ln(\ell + y^\beta) / \ln(\ell + y)$ ([`strictMonoOn_log_add_rpow_div_log_add`](Papers/arxiv_2312_11379/MockInverse.lean), [`add_add_one_rpow_le_add_add_one_rpow`](Papers/arxiv_2312_11379/MockInverse.lean), [`ORTree.IsLFORITree.rpow_le_subtreeCount_succ`](Papers/arxiv_2312_11379/SubtreePolynomial.lean)).

### 2. Constant Factor in Stirling Asymptotic (`\label{eqn:f-sim}`, `arxiv_ver1.tex:1502–1506`)

- **Compiled statement**: Combining $f_c(n) \sim c\sqrt{2\pi}(n - 1)^{n - 1/2}(c/e)^{n - 1}$ with $(n - 1)^{n - 1/2} \sim e^{-1/2}(n - 1/2)^{n - 1/2}$ is written in Equation `\label{eqn:f-sim}` as $f_c(n) \sim g_c(n)$, where $g_c(x) = \sqrt{2\pi e c}\,(x - 1/2)^{x - 1/2}(c/e)^{x - 1/2}$.
- **Mathematical note**: Substituting $(n - 1)^{n - 1/2} \sim e^{-1/2}(n - 1/2)^{n - 1/2}$ drops the factor $e^{-1/2}$, so $f_c(n) / g_c(n) \to e^{-1/2} \ne 1$ for every $c > 0$.
- **Counterexample & exact limit**: [`not_isEquivalent_thresholdModel_stirlingExt`](Papers/arxiv_2312_11379/LambertAsymptotics.lean) and [`tendsto_thresholdModel_div_stirlingExt`](Papers/arxiv_2312_11379/LambertAsymptotics.lean).
- **Formalization**: [`isEquivalent_thresholdModel_exp_neg_half_mul_stirlingExt`](Papers/arxiv_2312_11379/LambertAsymptotics.lean) establishes $f_c(n) \sim e^{-1/2} g_c(n)$. Downstream `\label{thm:Lambert-main}` is unaffected because scaling $g_c$ by $e^{-1/2}$ is absorbed into the $c_1 < c < c_2$ sandwiching ([`isEquivalent_seqMockInverse_thresholdModel`](Papers/arxiv_2312_11379/LambertAsymptotics.lean)).

### 3. Characterization of Well-Behaved Sequences with $\alpha = 0$ (`\label{obs:f-iff}`, `arxiv_ver1.tex:1426–1443`)

- **Compiled statement**: Observation `\label{obs:f-iff}` states that among well-behaved functions $f : \mathbb{N} \to \mathbb{N}$, bound-ratio tightness from `\label{obs:easy-s-bounds}` gives $s(\mathbf{T}_h) \sim h^{\lambda_h}$ for infinitely many $h$ if and only if $f(n) = (n - 1)! \prod_{j=1}^{n-1} p(j)$ for some $p : \mathbb{N} \to \mathbb{N}_0$ with $p(j) \to \infty$.
- **Mathematical notes**:
  1. Even when $\alpha = 0$ and $f(1) = 1$, consecutive quotients $f(j + 1) / (j f(j))$ need not be integers (and the initial factor $f(1)$ is omitted in general). For $f(n) = (n!)^2$, we have $\alpha = 0$ yet $p(1) = 4$ forces $p(2) = 9/2 \notin \mathbb{N}$.
  2. Equating bound-ratio tightness with $s(\mathbf{T}_h) \sim h^{\lambda_h}$ infinitely often fails at $f(n) = n!$ ($\alpha = 1 \ne 0$): the canonical LFOR-`i`-tree `realizeLFORITree (mockInverse Nat.factorial)` still satisfies $s(\mathbf{T}_h) \sim h^{\lambda_h}$ along $h_k = (k + 3)! - 1$, although $n!$ admits no representation $(n - 1)! \prod_{j=1}^{n-1} p(j)$ with $p(j) \to \infty$.
- **Counterexamples**: [`isWellBehavedWith_sq_factorial`](Papers/arxiv_2312_11379/WellBehavedRatio.lean), [`not_exists_nat_factorial_prod_sq_factorial`](Papers/arxiv_2312_11379/WellBehavedRatio.lean), [`asymptoticallyEquivalentInfinitelyOften_realize_factorial`](Papers/arxiv_2312_11379/WellBehavedRatio.lean), and [`not_exists_tendsto_atTop_factorial_prod_factorial`](Papers/arxiv_2312_11379/WellBehavedRatio.lean).
- **Formalization**: [`tfae_isWellBehavedWith_zero`](Papers/arxiv_2312_11379/WellBehavedRatio.lean) proves the sharp three-way equivalence among (i) $\alpha = 0$, (ii) lower-to-upper bound ratio $(h_m - k_m + 1)^{f^*(k_m)} / (h_m + 1)^{f^*(h_m)} \to 1$ along sequences $k_m \le h_m \to \infty$, and (iii) $f(n) = f(1)(n - 1)! \prod_{j=1}^{n-1} p(j)$ for a positive real sequence $p : \mathbb{N} \to \mathbb{R}$ with $p(j) \to +\infty$.

### 4. Missing Factor of $e$ in Lambert $W$ Asymptotic (`\label{cor:Lambert}`(ii), `arxiv_ver1.tex:1676–1698`)

- **Compiled statement**: Lines `1676–1684` pass from $c^{-1} e^{W_0(\frac{c}{e}\ln(\frac{y}{\sqrt{2\pi e c}})) + 1} + 1/2$ to $c^{-1} e^{W_0(\dots)}$ and conclude $g_c^{-1}(y) \sim e^{-1} \ln y / \ln(\ln y)$, and `\label{cor:Lambert}`(ii) states $f^*(n) \sim \lfloor g_c^{-1}(n) \rfloor \sim \lfloor e^{-1} \ln n / \ln(\ln n) \rfloor$.
- **Mathematical note**: Dropping $+1$ in the exponent divides the asymptotic by $e$, so $\lfloor g_c^{-1}(n) \rfloor / \lfloor e^{-1} \ln n / \ln(\ln n) \rfloor \to e \ne 1$ for every $c > 0$.
- **Counterexamples**: [`tendsto_floor_stirlingExtInv_div_floor_inv_exp_mul`](Papers/arxiv_2312_11379/LambertAsymptotics.lean) and [`not_isEquivalent_floor_stirlingExtInv_floor_inv_exp_mul`](Papers/arxiv_2312_11379/LambertAsymptotics.lean).
- **Formalization**: [`isEquivalent_floor_stirlingExtInv`](Papers/arxiv_2312_11379/LambertAsymptotics.lean), [`IsThresholdFunction.isEquivalent_mockInverse_floor_log_div_log_log`](Papers/arxiv_2312_11379/LambertAsymptotics.lean), and [`ORTree.IsLFORITree.lambert_threshold_asymptotics`](Papers/arxiv_2312_11379/ThresholdTrees.lean) establish $f^*(n) \sim \lfloor g_c^{-1}(n) \rfloor \sim \lfloor \ln n / \ln(\ln n) \rfloor$.

### 5. Polynomial Degree of $s(\mathbf{T}_h)$ for Finite-Width LFOR-Trees with Leaves (`\label{prp:s-poly-LFOR}` & `\label{thm:LFOR-thin-poly}`, `arxiv_ver1.tex:1862–1864, 1868–1874, 2115–2128`)

- **Compiled statement**: Lines `1862–1864`, `2120`, and `2128` assert $\lambda(\mathbf{T}) = \lambda(\mathbf{T}^i) = w(\mathbf{T}^i)$ for finite-width LFOR-trees $\mathbf{T}$, and `\label{prp:s-poly-LFOR}` / `\label{thm:LFOR-thin-poly}` state that $s(\mathbf{T}_h)$ is eventually a polynomial in $h$ of degree $\lambda(\mathbf{T})$.
- **Mathematical note**: Under `\label{cvn:w-lambda}` and `\label{eqn:lambda}`, every leaf of $\mathbf{T}$ at level $\le h$ remains a leaf of $\mathbf{T}_h$, so on every finite-width LFOR-tree $\mathbf{T}$, $\lambda(\mathbf{T}) = \lim_{h \to \infty} \lambda(\mathbf{T}_h) = w(\mathbf{T}^i) + l(\mathbf{T}) = w(\mathbf{T})$ ([`ORTree.IsLFORTree.asympLeafCount_eq_width`](Papers/arxiv_2312_11379/FiniteWidthLeafDecomp.lean)). Whenever $\mathbf{T}$ has at least one leaf, $\lambda(\mathbf{T}) > w(\mathbf{T}^i)$, whereas the eventual polynomial degree of $s(\mathbf{T}_h)$ is strictly $w(\mathbf{T}^i)$.
- **Counterexample**: [`rayWithLeafORTree`](Papers/arxiv_2312_11379/FiniteWidthLeafDecomp.lean) (an infinite spine with one leaf attached at the root) has `width = asympLeafCount = 2`, `iSubtree.width = 1`, and $(T_h\text{'s subtree count}) = 2h + 2$ for $h \ge 1$ ([`not_exists_polynomial_deg_asympLeafCount_rayWithLeafORTree`](Papers/arxiv_2312_11379/FiniteWidthLeafDecomp.lean)).
- **Formalization**: [`ORTree.IsLFORTree.exists_polynomial_subtreeCount_of_width_ne_top`](Papers/arxiv_2312_11379/LFORTreePolynomial.lean) and [`ORTree.IsLFORTree.exists_polynomial_subtreeCount_deg_iSubtree_width`](Papers/arxiv_2312_11379/LFORTreePolynomial.lean) prove that $s(\mathbf{T}_h)$ is eventually a polynomial of degree $w(\mathbf{T}^i)$ with leading coefficient $\prod_{u \in F(\mathbf{T})} (1 + s(\mathbf{T}(u)))$.

## Source & Attribution

- **Title**: *On locally finite ordered rooted trees and their rooted subtrees*
- **Author(s)**: Geir Agnarsson, Elie Alhajjar, Aleyah Dawkins
- **Copyright**: Copyright © 2023 Geir Agnarsson, Elie Alhajjar, Aleyah Dawkins (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11379 (`arXiv:2312.11379v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes all 36 core items, 18 remark/example/notation items, and 7 inline TikZ figures compiled up to `\end{document}` in `arxiv_ver1.tex` (`2281` compiled lines).
- **Canonical carriers**: Built over `SimpleGraph.IsTree` ancestry/sector/child/parent APIs, `Order.Antichain` / `Order.antichainWidth`, and `lambertW` from `Mathlib`, `TauCeti`, and `PaperLib`.
- **Source discrepancies**: Five statements in `arXiv:2312.11379v1` are refuted as literally stated by compiling counterexamples under all standing assumptions and are amended (see `## Formalization Notes`):
  1. `\label{clm:abgamma}`: $(x - \gamma)^\beta - x^\alpha$ fails strict monotonicity on all of $[\gamma, \infty)$ (e.g. at $(\alpha, \beta, \gamma) = (2, 3, 1)$); proved on $\{x \ge \gamma \mid \alpha x^{\alpha - 1} \le \beta (x - \gamma)^{\beta - 1}\}$, with `\label{lmm:uniform}` proved unconditionally.
  2. `\label{eqn:f-sim}`: $f_c(n) / g_c(n) \to e^{-1/2}$ rather than $1$ (downstream `\label{thm:Lambert-main}` is unaffected).
  3. `\label{obs:f-iff}`: integer factor representation $p : \mathbb{N} \to \mathbb{N}_0$ fails at $f(n) = (n!)^2$, and $s(\mathbf{T}_h) \sim h^{\lambda_h}$ infinitely often holds at $f(n) = n!$ ($\alpha = 1$); replaced by a sharp three-way `List.TFAE` equivalence.
  4. `\label{cor:Lambert}`(ii): $\lfloor g_c^{-1}(n) \rfloor \sim \lfloor \ln n / \ln(\ln n) \rfloor$ without the spurious $e^{-1}$ factor.
  5. `\label{prp:s-poly-LFOR}` and `\label{thm:LFOR-thin-poly}`: for finite-width LFOR-trees with leaves, $\lambda(\mathbf{T}) = w(\mathbf{T}) = w(\mathbf{T}^i) + l(\mathbf{T}) > w(\mathbf{T}^i)$ whereas the eventual polynomial degree of $s(\mathbf{T}_h)$ is strictly $w(\mathbf{T}^i)$ (refuted on `rayWithLeafORTree` and sharply proved).

## Module Map

| Module | Mathematical scope & paper correspondence |
|:--- |:--- |
| `Papers/arxiv_2312_11379/` | Umbrella re-export of all 15 modules |
| [`Defs.lean`](Papers/arxiv_2312_11379/Defs.lean) | `ORTree`, `ORTree.Iso`, `posetWidth`, `ORTreePoset`, `width`, `leaves`, `IsLFORTree`, `IsIVertex`, `IsFVertex`, `IsLFORITree` (§2) |
| [`SubtreeRecursion.lean`](Papers/arxiv_2312_11379/SubtreeRecursion.lean) | `rootedSubtrees`, `subtreeCount`, `sectorTree`, `trunc`, `truncSectorIso`, product recursion, natural power bounds |
| [`MockInverse.lean`](Papers/arxiv_2312_11379/MockInverse.lean) | `seqMockInverse`, `mockInverse`, well-behaved/threshold classes, `\label{clm:abgamma}` counterexample & repair, log-ratio step for `\label{lmm:uniform}` |
| [`LambertAsymptotics.lean`](Papers/arxiv_2312_11379/LambertAsymptotics.lean) | `thresholdModel`, `stirlingExt`, `stirlingExtInv`, `\label{eqn:f-sim}` repair, `\label{cor:Lambert}`(ii) repair |
| [`KaryTrees.lean`](Papers/arxiv_2312_11379/KaryTrees.lean) | `gradedParentGraph`, `infiniteKaryORTree`, `perfectKaryORTree`, `karySubtreeCount`, `infiniteKCaterpillarORTree` |
| [`KaryAsymptotics.lean`](Papers/arxiv_2312_11379/KaryAsymptotics.lean) | `karyGamma`, `karyBase`, closed-form floor formula, series bounds, singly exponential growth, `t_k(h) != h^(k^h)` (`\label{clm:increasing}`–`\label{eqn:singly-exp}`) |
| [`ChainDecomp.lean`](Papers/arxiv_2312_11379/ChainDecomp.lean) | Finite `w = l`, `infiniteStarORTree` (Rem 3.1(ii)), `asympLeafCount`, descending chain decompositions, non-polynomiality at `width = top` |
| [`SubthresholdTrees.lean`](Papers/arxiv_2312_11379/SubthresholdTrees.lean) | `AsymptoticallyEquivalentInfinitelyOften`, `IsThetaInfinitelyOften`, `realizeLFORITree`, `\label{exa:lgeps-growth}` |
| [`WellBehavedRatio.lean`](Papers/arxiv_2312_11379/WellBehavedRatio.lean) | Counterexamples (`(n!)^2`, `n!`) and sharp 3-way `List.TFAE` repair for `\label{obs:f-iff}` |
| [`ThresholdTrees.lean`](Papers/arxiv_2312_11379/ThresholdTrees.lean) | `\label{obs:alpha}`, `\label{cor:Lambert}` (combined (i)+(ii)), non-vacuity witness, `universalPowerGrowthProfiles` |
| [`SubtreePolynomial.lean`](Papers/arxiv_2312_11379/SubtreePolynomial.lean) | Finite-width polynomial subtree formulas & `TFAE` characterizations in height and vertex count, `subtreeLogExp` monotonicity and divergence |
| [`DyadicLeafTree.lean`](Papers/arxiv_2312_11379/DyadicLeafTree.lean) | `dyadicLeafORTree` with `width = ⊤` and $s(\mathbf{T}_h) < 2(h + 1)^2$ (`\label{exa:log-leaves}`, Fig `\label{counterex}`) |
| [`LFORTreeStructure.lean`](Papers/arxiv_2312_11379/LFORTreeStructure.lean) | `iSubtree`, `IsFSubtree`, `maximalFVertices`, `w(T) = w(T^i) + l(T)`, `IsThin`/`IsFat`, thin `2`-caterpillar exponential growth (`\label{def:i-tree-f-trees}`–`\label{exa:2-caterp-exp}`) |
| [`FiniteWidthLeafDecomp.lean`](Papers/arxiv_2312_11379/FiniteWidthLeafDecomp.lean) | Finite-width `asympLeafCount = width` and `rayWithLeafORTree` refuting unadjusted `lambda(T)` degree |
| [`LFORTreePolynomial.lean`](Papers/arxiv_2312_11379/LFORTreePolynomial.lean) | Sharp degree-`w(T^i)` eventual polynomials in height and vertex count |

## Verification

- Target: `lake build`
- Axiom check: `lake exe axioms --module 'Papers.arxiv_2312_11379'`
