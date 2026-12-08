# Formalization of `arXiv:2305.04378v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Reference source: Daniel Blanquicett, Janko Gravner, David Sivakoff, Luke Wilson, *"Two-dimensional supercritical growth dynamics with one-dimensional nucleation"*, `arXiv:2305.04378v2`, `lng2.tex` (published in *The Annals of Applied Probability*, 2025, DOI `10.1214/25-aap2198`).

The following three minor boundary/range omissions were identified during formalization. Each admits a concrete counterexample under the paper's stated assumptions and an adjusted formulation under which all downstream results hold.

---

### 1. Negative Exponent Case of `PowerLower` in Lemma `\label{lemma-prelim-1}`

- **Compiled location**: `lng2.tex`, lines 597–610.
- **Issue**: Lines 597–598 define the power-lower relation $X \triangleright \alpha$ to hold automatically whenever $\alpha < 0$, while Lemma `\label{lemma-prelim-1}` states unconditionally that $X \triangleright \alpha$ is equivalent to $\mathbb{P}(X \le t) \to 0$ for all $t \lesssim p^{-\alpha}$ (without restricting to $\alpha \ge 0$). When $\alpha < 0$, taking the constant random variable $X \equiv 0$ on the $\mathbb{Z}^2$ Bernoulli configuration space and $t(p) = p \lesssim p^{-(-1)}$ satisfies $X \triangleright (-1)$ by convention, yet $\mathbb{P}(X \le t) = 1 \not\to 0$.
- **Counterexample**: `Papers.arxiv_2305_04378.powerLower_neg_counterexample` (`Papers/arxiv_2305_04378/ProbBounds.lean`).
- **Formalization**: Add the hypothesis `0 ≤ α` to the equivalence for `PowerLower` (`Papers.arxiv_2305_04378.powerLower_iff_tendsto_prob_le`), while the unguarded relation `PowerLowerRaw` satisfies the equivalence for all real $\alpha$ (`Papers.arxiv_2305_04378.powerLowerRaw_iff_tendsto_prob_le`). Every application in the paper uses $\alpha \ge 0$.

---

### 2. Boundary Case $s = 1$ in Lemma `\label{lemma-L3}` and Theorem `\label{thm-L-finite}` Part 3

- **Compiled location**: `lng2.tex`, lines 515–520 (`\label{thm-L-finite}` Part 3) and lines 2804–2834.
- **Issue**: Both statements assume $1 \le s < r$ and assert that
  $$\gamma_\ell = \frac{\hat{m}(r - \hat{m} + 1)}{1 + \hat{m}}, \qquad \hat{m} = \min\!\left(\left\lfloor \frac{-1 + \sqrt{4r + 9}}{2} \right\rfloor, \left\lfloor \frac{s}{2} \right\rfloor\right),$$
  is a lower power for the symmetric finite L-shaped zero-set with minimal counts $(0, r)$, $(s, s)$, $(r, 0)$. However, a lower power is defined to satisfy $\gamma > 0$ (`lng2.tex`, line 409). At $s = 1$ (for instance $r = 2, s = 1, \rho = 2$), $\lfloor s / 2 \rfloor = 0$, so $\hat{m} = 0$ and $\gamma_\ell = 0$, which is not positive (and the proof at line 2849 also relies on choosing an integer $m \in [1, \lfloor s/2 \rfloor]$). Note that the $s = 1$ case is already determined exactly with pure critical power $\gamma_c = r/2$ by Part 1 (Lemma `\label{lemma-L1}`).
- **Counterexample**: `Papers.arxiv_2305_04378.finiteL3LowerGamma_one` and `Papers.arxiv_2305_04378.not_isLowerPower_finiteLZeroSet_s_one` (`Papers/arxiv_2305_04378/FiniteLThree.lean`).
- **Formalization**: Require $2 \le s < r$ for the lower power $\gamma_\ell$ (`Papers.arxiv_2305_04378.isLowerPower_finiteLZeroSet_symm` and Part 3 of `Papers.arxiv_2305_04378.thm_L_finite`), while retaining $1 \le s < r$ for the upper power $\gamma_u = r s / (s + 1)$ (`Papers.arxiv_2305_04378.isUpperPower_finiteLZeroSet_symm`).

---

### 3. Missing Range Condition $s_1 \le \rho$ in Theorem `\label{thm-L-infinite}` and Lemma `\label{lemma-L-inf-ub}`

- **Compiled location**: `lng2.tex`, lines 315–317 (standing range assumption), lines 546–552, and lines 2919–3012.
- **Issue**: The standing range assumption (`lng2.tex`, lines 315–317) requires $\rho \ge h$ (finite height) and, when the width is finite, $\rho \ge w$. For an infinite L-shaped zero-set with minimal counts $(0, r)$ and $(s_1, s_2)$ ($1 \le s_1$, $1 \le s_2 < r$), the width is infinite, so the standing assumption imposes only $r \le \rho$ and leaves $s_1$ unconstrained. Whenever $s_1 > 2\rho$ — for example $(r, s_1, s_2, \rho) = (2, 5, 1, 2)$, which satisfies `IsSupercriticalCrossRange (infiniteLZeroSet 2 5 1) 2` — every site's horizontal cross neighborhood has cardinality $2\rho < s_1$, so the horizontal count can never reach $s_1$. The dynamics therefore reduce to one-dimensional vertical threshold-$r$ growth along column $0$, whose origin hitting time scales at least as $p^{-r}$. Since $\gamma = (r s_1 + s_2)/(1 + s_1) < r$ (for $(2, 5, 1)$, $\gamma = 11/6 < 2$), $\gamma$ fails to be an upper power (and hence fails to be a pure critical power). Moreover, the upper-bound proof at `lng2.tex:2930-3012` uses that $s_1$ consecutive adjacent columns all lie within horizontal range $\rho$ of the neighboring column, which requires $s_1 \le \rho$.
- **Counterexample**: `Papers.arxiv_2305_04378.not_isUpperPower_infiniteLZeroSet_of_two_mul_lt` and `Papers.arxiv_2305_04378.not_isPureCriticalPower_infiniteLZeroSet_2_5_1` (`Papers/arxiv_2305_04378/InfiniteLUpper.lean`).
- **Formalization**: Add the natural range hypothesis $s_1 \le \rho$ to the upper bound (`Papers.arxiv_2305_04378.stochLe_crossOriginHitTime_infiniteLZeroSet`, `isUpperPower_infiniteLZeroSet`) and to Theorem `\label{thm-L-infinite}` (`Papers.arxiv_2305_04378.thm_L_infinite`, `thm_L_infinite_of_isSupercriticalCrossRange`). The matching lower bound (`Papers.arxiv_2305_04378.stochGe_crossOriginHitTime_infiniteLZeroSet`, `isLowerPower_infiniteLZeroSet`) holds for all $1 \le s_1$, $1 \le s_2 < r$, and $1 \le \rho$ without assuming $s_1 \le \rho$.

## Source & Attribution

- **Title**: *Two-dimensional supercritical growth dynamics with one-dimensional nucleation*
- **Author(s)**: Daniel Blanquicett, Janko Gravner, David Sivakoff, Luke Wilson
- **Copyright**: Copyright © 2025 Daniel Blanquicett, Janko Gravner, David Sivakoff, Luke Wilson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04378 (`arXiv:2305.04378v2`); DOI: https://doi.org/10.1214/25-aap2198; *The Annals of Applied Probability* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This package (`Papers.arxiv_2305_04378`) is a complete Lean 4 formalization of every definition, lemma, proposition, and theorem in `lng2.tex` (`arXiv:2305.04378v2`), verified entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external axiomatizations and zero `sorry`s.

All declarations live strictly inside `namespace Papers.arxiv_2305_04378`, exported via `Papers/arxiv_2305_04378/`.

### Main Results Formalized

| Source label (`lng2.tex`) | Lean declaration (`Papers.arxiv_2305_04378`) | Module | Notes |
| --- | --- | --- | --- |
| `\label{thm-bp}` | `thm_bp`, `thm_bp_of_isSupercriticalCrossRange` | `BootstrapPercolation.lean` | Pure critical power for threshold-$r$ cross-neighborhood bootstrap percolation ($r \ge 1$, $r \le \rho$) |
| `\label{thm-line}` | `thm_line`, `thm_line_of_isSupercriticalCrossRange` | `SymmetricLineLower.lean` | Critical power $\gamma_c = (r-1)s/r$ for line growth ($2 \le s \le r \le \rho$) |
| `\label{thm-liner2}` | `thm_liner2`, `thm_liner2_hitTime`, `thm_liner2_criticalLength` | `SymmetricLineTwo.lean` | $T \asymp p^{-1} \log(1/p)$ and $L_c \asymp p^{-1}$ for symmetric line growth $r = s = 2$ ($2 \le \rho$) |
| `\label{thm-L-finite}` | `thm_L_finite` | `FiniteLShapes.lean` | Four-part classification/bounds for finite L-shaped Young diagrams (Part 3 repaired to $2 \le s < r$; see `## Formalization Notes`) |
| `\label{thm-L-infinite}` | `thm_L_infinite`, `thm_L_infinite_of_isSupercriticalCrossRange` | `InfiniteLShapes.lean` | Pure critical power $\gamma_c = (r s_1 + s_2)/(1 + s_1)$ for infinite L-shaped zero-sets (repaired with $s_1 \le \rho$; see `## Formalization Notes`) |
| `\label{prop-s=1}` | `prop_s_eq_one` | `SmallExamplesCore.lean` | Pure critical power $\gamma_c = r/(r+1)$ for line growth with $1 = s \le r \le \rho$ |
| `\label{prop-small-L}` | `prop_small_L` | `SmallExamplesCore.lean` | Pure critical power $\gamma_c = 1$ for minimal counts $(0,2), (1,1), (r,0)$ ($2 \le r \le \rho$) |
| `\label{prop-223}` | `prop_223` | `SmallExample223.lean` | Pure critical power $\gamma_c = 5/3$ for the $\{2, 2, 3\}$ zero-set ($3 \le \rho$) |
| `\label{prop-line-perturbed}` | `prop_line_perturbed` | `PerturbedLine.lean` | Critical power invariance upon removing $(r-1, s-1)$ from line growth ($2 \le s \le r \le \rho$) |
| Section `\label{sec-examples}` | `classification_3x3_zeroSets`, `example_2_2_4_power_bounds`, `example_3_3_4_power_bounds` | `SmallExamples.lean` | Complete classification of all 13 $3 \times 3$ zero-sets plus power bounds for $\{2, 2, 4\}$ and $\{3, 3, 4\}$ |

### Formalization notes Summary

Three minor boundary/range conditions in `lng2.tex` admit counterexamples as literally stated; each is documented with a verified counterexample and adjusted formulation in `## Formalization Notes`:

1. **Lemma `\label{lemma-prelim-1}` (`lng2.tex:601-610`)**: The equivalence for `PowerLower` requires $\alpha \ge 0$; at $\alpha < 0$ the convention in `lng2.tex:597-598` makes `PowerLower` vacuous (`ProbBounds.powerLower_neg_counterexample`).
2. **Lemma `\label{lemma-L3}` / Theorem `\label{thm-L-finite}` Part 3 (`lng2.tex:515-520, 2804-2834`)**: At $s = 1 < r$, $\hat{m} = 0$ and $\gamma_\ell = 0$, which violates the positivity requirement $\gamma > 0$ of a lower power (`FiniteLThree.not_isLowerPower_finiteLZeroSet_s_one`); repaired to $2 \le s < r$ for the lower power (while the upper power holds for all $1 \le s < r$).
3. **Theorem `\label{thm-L-infinite}` (`lng2.tex:546-552`)**: The paper's standing range assumption (`lng2.tex:315-317`) bounds only finite height ($r \le \rho$) and finite width, leaving $s_1$ unbounded. When $s_1 > 2\rho$ (e.g. $(r, s_1, s_2, \rho) = (2, 5, 1, 2)$), horizontal neighborhoods cannot reach count $s_1$, so the dynamics collapse to 1D vertical threshold-$r$ growth and $\gamma = (r s_1 + s_2)/(1 + s_1) < r$ fails to be an upper power (`InfiniteLUpper.not_isUpperPower_infiniteLZeroSet_of_two_mul_lt`, `InfiniteLUpper.not_isPureCriticalPower_infiniteLZeroSet_2_5_1`); repaired with $s_1 \le \rho$.

## Module Map

- **Foundations & Preliminaries (`sec-intro`, `sec-prelim`)**:
  - `ZeroSets.lean` — zero-sets, lower sets, minimal counts, height/width, supercritical range, standard zero-set families.
  - `CrossDynamics.lean` — cross neighborhoods, discrete dynamics on $\mathbb{Z}^2$, finite boxes $B_n$ with 0-boundary and periodic boundary, spanning, hitting time $T$, critical length $L_c$.
  - `GrowthProperties.lean` — solidification, monotonicity, translation/reflection equivariance, finite-speed locality, torus shifts.
  - `Asymptotics.lean` — $p \to 0^+$ filter, `WithHighProb`, $\lesssim$, $\gtrsim$, $\asymp$, power-scale relations.
  - `ProbBounds.lean` — `\label{lemma-prelim-1}` (+ Note #1 counterexample), `\label{lemma-markov}`.
  - `PrelimBounds.lean` — `IsLowerPower`, `IsUpperPower`, `IsCriticalPower`, `IsPureCriticalPower`, voracious $r = 1$ case.
  - `SetBernoulliTools.lean` — Harris–FKG inequality, disjoint-support factorization, BK/disjoint-witness tools on `ProbabilityTheory.setBernoulli`.
  - `ContigIntervals.lean` — contiguous black-interval events and probability bounds on lattice lines.
- **Bootstrap Percolation (`sec-bp`)**:
  - `BootstrapUpper.lean`, `BootstrapLowerCore.lean`, `BootstrapLowerProb.lean`, `BootstrapLower.lean`, `BootstrapPercolation.lean`.
- **Symmetric & Asymmetric Line Growth and Perturbed Line Growth (`sec-line-sym-upper`, `sec-line-2`, `sec-line-general`)**:
  - `SymmetricLineUpperCore.lean`, `SymmetricLineUpperExplore.lean`, `SymmetricLineUpper.lean`.
  - `SymmetricLineTwoCore.lean`, `SymmetricLineTwoProb.lean`, `SymmetricLineTwoLower.lean`, `SymmetricLineTwo.lean` (`\label{lemma-line-lower-2}`, $L_c \gtrsim p^{-1}$).
  - `GeneralLineUpperCore.lean`, `GeneralLineUpperProb.lean`, `GeneralLineUpper.lean`.
  - `GeneralLineLowerCore.lean`, `GeneralLineLowerProb.lean`, `GeneralLineLower.lean`.
  - `SymmetricLineLower.lean`.
  - `PerturbedLine.lean`.
- **Finite L-Shaped Young Diagrams (`sec-L-finite`)**:
  - `FiniteLCore.lean`, `FiniteLOne.lean` (`\label{lemma-L1}`, `\label{lemma-L4}` upper bounds), `FiniteLTwo.lean`, `FiniteLThree.lean` (`\label{lemma-L3}` + Note #2), `FiniteLShapes.lean`.
- **Infinite L-Shaped Young Diagrams (`sec-L-infinite`)**:
  - `InfiniteLUpperCore.lean`, `InfiniteLUpper.lean` (`\label{lemma-L-inf-ub}` + Note #3), `InfiniteLLowerCore.lean` (`\label{lemma-L-inf-lb0}`–`\label{lemma-L-inf-lb2}`), `InfiniteLLowerProb.lean` (`\label{lemma-L-inf-lb3}`–`\label{lemma-L-inf-lb5}`), `InfiniteLShapes.lean`.
- **Small Examples (`sec-examples`)**:
  - `SmallExamplesCore.lean`, `SmallExample223.lean`, `SmallExamples.lean` (all 13 $3 \times 3$ zero-sets + $\{2, 2, 4\}$ and $\{3, 3, 4\}$).
- **Umbrella**: `Papers/arxiv_2305_04378/`.
