# Solvability of a Sixth-Order Boundary Value Problem (`arXiv:2311.02755v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nourredine Houari and Faouzi Haddouchi, *"Solvability of a sixth-order
boundary value problem with multi-point and multi-term integral boundary conditions"*
(`arXiv:2311.02755v2`), covering all definitions, lemmas, main existence/uniqueness theorems, and
illustrative examples from `main.tex` under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms.

## Formalization Notes

This document records statement and proof discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2311.02755v2`), together with the minimal
formalized adjustments and machine-checked counterexamples in Lean 4.

### 1. One-Sided vs. Two-Sided Asymptotic Limit and Boundary Case in Theorem 3.2

- **Source location**: `main.tex`, Section 3, Theorem 3.2 (lines 346–404; numbered
  `3.2` after Lemma 3.1 via `\newtheorem{lemma}[theorem]{Lemma}`).
- **Discrepancy**:
  1. Hypothesis `(H1)` (line 349) writes the one-sided limit
     $$\lim_{u \to \infty} \frac{g(u)}{u} = \gamma,$$
     whereas the proof (lines 384–392) invokes $|g(u) - \gamma u| < \varepsilon |u|$ for all
     $|u| > \rho$ — which requires the two-sided limit as $|u| \to \infty$ (`cobounded ℝ`), since
     continuous solutions $u$ on $[0, 1]$ can take negative values of arbitrarily large norm.
  2. At line 378, the proof writes $|\gamma| M \lVert u \rVert < \lVert u \rVert$ from the
     non-strict hypothesis `(H2)` ($|\gamma| \le 1/M$), which leaves the equality case
     $|\gamma| M = 1$ unaddressed.
- **Formalization resolution**:
  - `Papers.arxiv_2311_02755.exists_nontrivial_bvp6Sol_of_krasnoselskiiZabreiko` takes the
    two-sided asymptotic limit `Tendsto (fun u : ℝ ↦ g u / u) (cobounded ℝ) (𝓝 γ)`.
  - `Papers.arxiv_2311_02755.exists_no_bvp6Sol_of_tendsto_atTop_only` provides a concrete
    counterexample $(P, p, g)$ satisfying `P.mu ≠ 0`, continuity of $p$ and $g$, the one-sided
    limit `Tendsto (fun u : ℝ ↦ g u / u) atTop (𝓝 0)`, $p(1) g(0) \neq 0$, and
    $|0| \le 1 / P.\mathrm{kzConst}\,p$, for which the BVP has no $C^6([0, 1])$ solution.
  - `Papers.arxiv_2311_02755.not_hasEigenvalue_one_linearAsymptoticOp` also resolves the
    boundary equality case $|\gamma| M = 1$ rigorously under $|\gamma| \le 1 / P.\mathrm{kzConst}\,p$
    by showing that any equality-case eigenfunction would have to be constant on $[0, 1]$ and then
    vanish identically via the differential equation.
- **Note on Example 4.2 (line 523)**: Example 4.2 likewise states
  $\gamma = \lim_{u \to \infty} g(u)/u = 75$ in prose, while its explicit function
  $g(u) = (1 + 150 u^3 + \sin u)/(1 + 2u^2)$ satisfies the two-sided limit along `cobounded ℝ`
  (`tendsto_example2G_div_cobounded`).

### 2. Strict Inequality Typo and $L^p$/$L^q$ Metric Mismatch in Theorem 3.3

- **Source location**: `main.tex`, Section 3, Theorem 3.3 (lines 408–471; numbered
  `3.3` after Lemma 3.1 and Theorem 3.2).
- **Discrepancy**:
  1. **Strict Lipschitz inequality in `(H3)` (line 416)**: the statement writes
     $$|f(t, u_1) - f(t, u_2)| < L |u_1 - u_2| \qquad \forall t \in J,\ u_1, u_2 \in \mathbb{R},$$
     which fails identically at $u_1 = u_2$ ($0 < 0$). Line 438 of the proof uses the intended
     non-strict bound $\le$.
  2. **$L^p$/$L^q$ metric mismatch in the proof (lines 411, 417–424, 440–470)**: the metric
     $\sigma$ is defined at line 411 as the $L^p$ metric $\lVert u_1 - u_2 \rVert_p$ and $\Phi$ is
     defined using $L^p$ norms of the Green's kernels. After applying Hölder's inequality at
     lines 440–442 with $\lVert H(t, \cdot)\rVert_p \lVert u_1 - u_2\rVert_q$
     ($\frac{1}{p} + \frac{1}{q} = 1$), the proof replaces $\lVert u_1 - u_2\rVert_q$ by
     $\sigma(u_1, u_2) = \lVert u_1 - u_2\rVert_p$ (lines 446, 450, 454), and at lines 463–467
     writes $\int_0^1 |(Au_1)(t) - (Au_2)(t)|^q\,\mathrm{d}t \le (L\Phi\,\sigma(u_1, u_2))^q$ to
     conclude $\sigma(Au_1, Au_2) \le L\Phi\,\sigma(u_1, u_2)$. When $p < 2$ (so $q > p$),
     $\lVert u_1 - u_2\rVert_p$ does not dominate $\lVert u_1 - u_2\rVert_q$, and neither
     inequality holds for general $L$-Lipschitz $f$ satisfying $L\Phi < 1$.
- **Formalization resolution**:
  - `Papers.arxiv_2311_02755.not_exists_strict_lipschitz_bvp6` proves that no pair $(f, L)$
    satisfies the strict inequality `<` for all $u_1, u_2 \in \mathbb{R}$.
  - `Papers.arxiv_2311_02755.exists_counterexample_rusLpContraction_erratum` constructs a
    concrete parameter tuple `P : NonlocalBVP6` with $\mu = 1/101 \neq 0$, exponent $p = 3/2 > 1$,
    an $L$-Lipschitz continuous nonlinearity $f$ satisfying $L\Phi = 99/100 < 1$, and functions
    $u_1, u_2 \in C([0, 1], \mathbb{R})$ for which both
    $(L\Phi)\,\sigma(u_1, u_2) < d(Au_1, Au_2)$ and $(L\Phi)\,\sigma(u_1, u_2) < \sigma(Au_1, Au_2)$
    hold (refuting both claimed $\le$ bounds), and $A$ fails
    `FixedPoint.IsRusContraction supMetric (lpMetric p _)` for all $\xi, \nu \in \mathbb{R}$.
  - **Theorem 3.3 itself holds as stated (with $\le$ in `(H3)`)**: `Papers.arxiv_2311_02755.dist_integralOp_le_rusPhi`,
    `Papers.arxiv_2311_02755.isRusContraction_integralOp`, and
    `Papers.arxiv_2311_02755.existsUnique_bvp6Sol_of_rus` close the proof faithfully for all
    $p > 1$ by instantiating `FixedPoint.IsRusContraction` with the conjugate $L^q$ metric
    `lpMetric (Real.conjExponent p)` ($1/p + 1/q = 1$), since Hölder's inequality bounds
    $d(Au_1, Au_2) \le L\Phi\,\lVert u_1 - u_2\rVert_q$ and $\lVert \cdot\rVert_q \le \lVert \cdot\rVert_\infty$
    on $[0, 1]$.

## Source & Attribution

- **Title**: *Solvability of a sixth-order boundary value problem with multi-point and multi-term integral boundary conditions*
- **Author(s)**: Nourredine Houari, Faouzi Haddouchi
- **Copyright**: Copyright © 2023 Nourredine Houari, Faouzi Haddouchi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02755 (`arXiv:2311.02755v2`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results are formally verified **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with no extra axioms. The abstract fixed-point theorems used by the paper are proved
from Mathlib and TauCeti in the shared library modules
`PaperLib.Analysis.FixedPoint.KrasnoselskiiZabreiko` and
`PaperLib.Topology.FixedPoint.Rus`, and applied to the authentic $C^6([0, 1])$ boundary-value
solution predicates `IsLinearBVP6Sol` and `IsBVP6Sol` on `C(Set.Icc (0 : ℝ) 1, ℝ)`.

See [Formalization Notes](#formalization-notes) for two statement/proof discrepancies in the source preprint that were
resolved and accompanied by explicit counterexamples in Lean.

## Module Overview

- [`Papers/arxiv_2311_02755/`](Papers/arxiv_2311_02755/): root import file re-exporting all six
  paper modules.
- [`GreensFunction.lean`](Papers/arxiv_2311_02755/GreensFunction.lean): standing parameters `NonlocalBVP6` (`m ≥ 2`,
  `0 < η₁ < ... < ηₘ ≤ 1`, weights `α`, `β`, resonance denominator `μ`), Green's kernel
  `greenKernel`, antiderivative `antiderivGreenKernel`, full kernel `fullGreenKernel`, authentic
  $C^6([0, 1])$ solution predicates `IsLinearBVP6Sol` and `IsBVP6Sol`, Lemma 2.7,
  $\int_0^1 G(1, s)\,\mathrm{d}s = 1/1440$, $L^1$-continuity of `fullGreenKernel`, and uniform
  kernel domination `abs_fullGreenKernel_le`.
- [`LinearBVP.lean`](Papers/arxiv_2311_02755/LinearBVP.lean): Volterra polynomial lifting and Lemma 2.6
  characterizing $C^6([0, 1])$ solutions of $u^{(6)} + h = 0$ subject to the nonlocal boundary
  conditions via `NonlocalBVP6.linearSol`.
- [`IntegralOperator.lean`](Papers/arxiv_2311_02755/IntegralOperator.lean): restricted Lebesgue measure `unitIccMeasure`
  on $[0, 1]$, extension/restriction maps (`extendUnitIcc`, `restrictUnitIcc`), compact linear
  Green operator `NonlocalBVP6.greenCLM`, continuous bounded Nemytskii map `nemytskiiOp`,
  nonlinear integral operator `NonlocalBVP6.integralOp` (Eq. (3.1)), exact fixed-point
  equivalences (`isBVP6Sol_iff_isFixedPt_restrict`, etc.), and Lemma 3.1
  proving complete continuity (`isCompletelyContinuousMap_integralOp`).
- [`KrasnoselskiiZabreikoExistence.lean`](Papers/arxiv_2311_02755/KrasnoselskiiZabreikoExistence.lean): asymptotic constant
  `NonlocalBVP6.kzConst` ($M$), bounded linear asymptotic operator
  `NonlocalBVP6.linearAsymptoticOp` (Eq. (3.3)), non-eigenvalue-`1` result
  `not_hasEigenvalue_one_linearAsymptoticOp` (including the boundary case $|\gamma| M = 1$),
  asymptotic limit Eq. (2.1) (from Theorem 2.5), Theorem 3.2
  (`exists_nontrivial_bvp6Sol_of_krasnoselskiiZabreiko`), and the one-sided limit sharpness
  counterexample `exists_no_bvp6Sol_of_tendsto_atTop_only`.
- [`RusUniqueness.lean`](Papers/arxiv_2311_02755/RusUniqueness.lean): Hölder and Minkowski inequalities on $L^p([0, 1])$
  (`holder_inequality_unitIcc`, `holder_inequality_one_top_unitIcc`, `minkowski_inequality_unitIcc`),
  supremum metric `supMetric` and $L^p([0, 1])$ metric `lpMetric`, Rus contraction constant
  `NonlocalBVP6.rusPhi` ($\Phi$), $L^p$ Minkowski bound `lpNorm_fullGreenKernel_le`, coupling bound
  `dist_integralOp_le_rusPhi`, Rus contraction theorem `isRusContraction_integralOp` using the
  conjugate exponent $q = p / (p - 1)$, Theorem 3.3 (`existsUnique_bvp6Sol_of_rus`),
  and the strict-Lipschitz and $L^p$/$L^q$ discrepancy witnesses `not_exists_strict_lipschitz_bvp6`
  and `exists_counterexample_rusLpContraction_erratum`.
- [`Examples.lean`](Papers/arxiv_2311_02755/Examples.lean): Section 4 illustrative Examples 4.1 and 4.2 (Eqs. (4.1) and (4.2)),
  verifying $\mu = -73/12$,
  $|\Phi - 0.000902884| < 10^{-9}$ and $10^3 \Phi < 1$ at $p = 2$, $p^* = 5\sqrt{2/e}$,
  $M = \frac{11}{720}\sqrt{2/e}$, $|75| < M^{-1}$, and deriving the corresponding unique and
  nontrivial $C^6([0, 1])$ solutions.

## Source Correspondence

| Paper item (`main.tex`, `arXiv:2311.02755v2`) | Formalized declaration(s) |
| :--- | :--- |
| BVP Eq. (1.1)–Eq. (1.2), `(H1)`–`(H2)` | `NonlocalBVP6`, `IsLinearBVP6Sol`, `IsBVP6Sol` |
| Section 2, Definition 2.1 (lines 113–115) | `IsCompletelyContinuousMap` |
| Section 2, Theorem 2.2 (Hölder inequality, lines 117–120) | `holder_inequality_unitIcc`, `holder_inequality_one_top_unitIcc` |
| Section 2, Theorem 2.3 (Minkowski inequality, lines 121–123) | `minkowski_inequality_unitIcc` |
| Section 2, Theorem 2.4 | `FixedPoint.IsRusContraction.existsUnique_fixedPt` |
| Section 2, Theorem 2.5 | `FixedPoint.exists_fixedPoint_krasnoselskiiZabreiko` |
| Section 2, Lemma 2.6 | `NonlocalBVP6.isLinearBVP6Sol_iff_eq`, `NonlocalBVP6.isLinearBVP6Sol_linearSol` |
| Section 2, Lemma 2.7 | `greenKernel_nonneg`, `antiderivGreenKernel_nonneg`, `pow_mul_greenKernel_one_le`, `greenKernel_le_one`, `pow_mul_antiderivGreenKernel_one_le`, `antiderivGreenKernel_le_one` |
| Section 3, Eq. (3.1) & equivalence | `NonlocalBVP6.integralOp`, `isBVP6Sol_iff_isFixedPt_restrict`, `existsUniqueOn_isBVP6Sol_iff_existsUnique_isFixedPt` |
| Section 3, Lemma 3.1 | `isCompletelyContinuousMap_integralOp` |
| Section 3, Theorem 3.2 | `NonlocalBVP6.kzConst`, `not_hasEigenvalue_one_linearAsymptoticOp`, `exists_nontrivial_bvp6Sol_of_krasnoselskiiZabreiko` |
| Section 3, Theorem 3.3 | `NonlocalBVP6.rusPhi`, `isRusContraction_integralOp`, `existsUnique_bvp6Sol_of_rus` |
| Section 4, Example 4.1 | `example1BVP`, `example1BVP_mu`, `abs_example1BVP_rusPhi_sub_lt`, `example1BVP_rusPhi_lt`, `existsUnique_example1BVP_sol` |
| Section 4, Example 4.2 | `example2BVP`, `example2BVP_mu`, `example2BVP_kzConst`, `abs_gamma_lt_inv_kzConst_example2`, `exists_nontrivial_example2BVP_sol` |
