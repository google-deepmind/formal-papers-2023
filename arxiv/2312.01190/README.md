# Formalization of *The likely maximum size of twin subtrees in a large random tree* (`arXiv:2312.01190`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, module system) formalization of Miklós Bóna, Ovidiu Costin, and Boris Pittel, *"The likely maximum size of twin subtrees in a large random tree"* (`arXiv:2312.01190`), checked under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axiomatized theorems.

## Source & Attribution

- **Title**: *The likely maximum size of twin subtrees in a large random tree*
- **Author(s)**: Miklos Bona, Ovidiu Costin, Boris Pittel
- **Copyright**: Copyright © 2023 Miklos Bona, Ovidiu Costin, Boris Pittel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01190 (`arXiv:2312.01190v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Fidelity Summary

- **Main Theorem (`\ref{thmStar}`, `theorem_star`)**:
  - **Part (a)** (`theorem_star_part_a`, `tendsto_sum_tail_expectedTwins`, `theorem_star_part_a_whp`): for every $\delta > 0$ and $K_n(\delta) = \lfloor \exp((2 + \delta)\sqrt{\log n \cdot \log \log n}) \rfloor$, $\sum_{k \ge K_n(\delta)} m_n(k) \to 0$ as $n \to \infty$, and by Markov's inequality the fraction of rooted Cayley trees on `[n]` having a twin subtree pair of size $\ge K_n(\delta)$ tends to `0`.
  - **Part (b) and Note (i)** (`theorem_star_part_b`, `note_i_expectedTwinsDegLT_tendsto`): for every $\delta \in (0, 2)$ and $k_n(\delta) = \lfloor \exp((2 - \delta)\sqrt{\log n \cdot \log \log n}) \rfloor$, both the degree-restricted expectation `expectedTwinsDegLT (dCutB (kLowerCut n δ)) n (kLowerCut n δ)` (with maximum out-degree `< ⌊2 log k / log log k⌋`) and the full expectation `expectedTwins n (kLowerCut n δ)` diverge to $+\infty$ as $n \to \infty$.
- **Intermediate Formula Repairs (Section 2)**: Several intermediate displays in `main.tex` contain localized analytic discrepancies (half-angle cosine damping and a `\eqref{4star}` typo in Section 2.1, an additive remainder in `\eqref{3.06}`, a quadratic-form sign flip in `\eqref{3.07}`, a premature cutoff `j(k)` with omitted $\log\log\log k$ second-order term in `\eqref{3.09}`–`\eqref{3.11}`, and dropped polynomial $k^{-1}$/$k^{-3}$ factors in Section 2.2). All intermediate steps are proved in repaired form inside `Papers/arxiv_2312_01190/` while preserving Theorem `\ref{thmStar}` (a)–(b) and Note (i) unconditionally, and all discrepant literal claims are accompanied by standard-Lean-axioms disproof theorems in `ErrataCounterexamples.lean` (see [Formalization Notes](#formalization-notes)).
- **Note (ii)** (`main.tex:119–120`): Remark/Note (ii) states an open concentration conjecture rather than a proved theorem (`"Going out on a limb, we conjecture..."`) and is noted accordingly without being asserted as a theorem.

## Module Architecture

### Paper Formalization (`namespace Papers.arxiv_2312_01190`)

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2312_01190/](Papers/arxiv_2312_01190/) | Public umbrella exporting all ten modules below |
| [GenFun.lean](Papers/arxiv_2312_01190/GenFun.lean) | Series $H(z)$, `H_sq_eq_besselI_zero`, saddle-point parameters `x1Opt`/`x2Opt`, Stirling bounds, `log_log_asymptotic` |
| [Defs.lean](Papers/arxiv_2312_01190/Defs.lean) | Canonical `SimpleGraph.IsTree.outDegreeCounts` twin definitions (`IsTwinPair`), Stanley `MCount`, `twinCount`, `expectedTwins`, `expectedTwins_eq_formula` |
| [BesselBound.lean](Papers/arxiv_2312_01190/BesselBound.lean) | Laplace integral `GLaplace`, contour-shifted right-half-plane decay, Lemma 1 (`lemma_one`) |
| [PartAEstimates.lean](Papers/arxiv_2312_01190/PartAEstimates.lean) | Truncated Bessel product bounds, half-angle `phaseHalfCos` quadratic bound, 2D Gaussian box integral, upper Stirling combinatorial ratio |
| [CauchyFormula.lean](Papers/arxiv_2312_01190/CauchyFormula.lean) | Bivariate generating function products `genFunDegLT` / `genFunInf`, `\eqref{3.105}` (`twinCountDegLT_eq_cauchy_ang`, `twinCount_eq_cauchy_ang_inf`), Chernoff bounds `\eqref{3.2}`–`\eqref{3.3}` |
| [LowerBoundOuter.lean](Papers/arxiv_2312_01190/LowerBoundOuter.lean) | Part (b) outer-region bound `\eqref{onestar}` (`outer_integral_norm_le`), `\eqref{3.055}` factorization, repaired `quadFormB`, Taylor prefactor `prefactorErr_tendsto_zero` |
| [UpperBound.lean](Papers/arxiv_2312_01190/UpperBound.lean) | `kUpperCut`, `twinCount_upper_bound`, repaired `\eqref{3.05}` (`expectedTwins_upper_bound`), `\eqref{3.06}`, `theorem_star_part_a`, `theorem_star_part_a_whp` |
| [LowerBoundInner.lean](Papers/arxiv_2312_01190/LowerBoundInner.lean) | Inner-disk complex-to-real `GLaplace` product convergence (`inner_glaplace_prod_ratio_tendsto_zero`), thresholded `innerRealProd_ge_of_eventually`, `inner_integrand_eq_main_mul_one_add_err` |
| [LowerBound.lean](Papers/arxiv_2312_01190/LowerBound.lean) | `kLowerCut`, `inner_gaussian_lower_bound`, `twinCountDegLT_dCutB_asymp_lower_bound`, `stirling_combinatorial_ratio_ge`, `note_i_expectedTwinsDegLT_tendsto`, `theorem_star_part_b`, `theorem_star` |
| [ErrataCounterexamples.lean](Papers/arxiv_2312_01190/ErrataCounterexamples.lean) | Standard-Lean-axioms disproof theorems for all intermediate errata in `main.tex` |

### Reusable Upstream Library Additions (`PaperLib/`)

- `PaperLib/Combinatorics/LabeledTree/OutDegree.lean`: rooted tree out-degree counts, Stanley's multinomial enumeration `SimpleGraph.natCard_isTree_rooted_outDegreeCounts_eq`, and equal-size subtree disjointness.
- `PaperLib/Analysis/SpecialFunctions/ModifiedBessel/SectorAsymptotics.lean`: `[0, 4]` Laplace integral representation and uniform closed-sector $O(\|z\|^{-3/2})$ asymptotics for `Complex.besselI 0`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_01190'
lake exe axioms --module 'Papers.arxiv_2312_01190'
```

## Formalization Notes

### Source Notes and Formalization Discrepancies (`arXiv:2312.01190`)

This document records the localized analytic and asymptotic discrepancies identified while formalizing Miklós Bóna, Ovidiu Costin, and Boris Pittel, *"The likely maximum size of twin subtrees in a large random tree"* (`arXiv:2312.01190`, `main.tex`). All discrepancies occur in intermediate Section 2 estimates and are routinely repairable: Theorem `\ref{thmStar}` Parts (a) and (b), the with-high-probability corollary, and Note `(i)` hold as stated under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

Each item below is paired with machine-checked disproofs and sharp repaired proofs in `Papers.arxiv_2312_01190` (`ErrataCounterexamples.lean`, `UpperBound.lean`, `LowerBoundOuter.lean`, `LowerBoundInner.lean`, and `LowerBound.lean`).

### 1. Part (a) Cosine Damping in `\eqref{3.02}`, `\eqref{4star}` Typo, and Polynomial Factors (`main.tex:299–422`)

- **Source locations**: `main.tex:299–302` (`\eqref{3.02}`), `main.tex:385` (`\eqref{4star}`), and `main.tex:370–418` (`\eqref{star}`–`\eqref{3.05}`).
- **Discrepancies**:
  1. Equation `\eqref{3.02}` writes the right-hand side damping factor as $\exp(X_j(\cos(\xi_1 + j\xi_2) - 1))$ rather than the half-angle bound $\exp(2\sqrt{X_j}(|\cos((\xi_1 + j\xi_2)/2)| - 1))$ from Lemma `\ref{lem1}`. Testing at $\xi_1 = k^{-7/8}, \xi_2 = 0$ makes $X_0 (\cos \xi_1 - 1) = -\Omega(k^{1/4})$ while the true LHS remains $\exp(2k - O(\log^2 k / \log\log k))$.
  2. Line 385 in `\eqref{4star}` writes $\cos(\xi_1 - 1)$ in place of $\cos(\xi_1) - 1$, near $\xi_1 = 1, \xi_2 = -1$ producing an integral of size $\ge c \exp(\Omega(k^2))$ rather than $O(k^{-2})$.
  3. Using the true half-angle phase yields quadratic damping $-d' k(\xi_1^2 + \xi_2^2)$ (rather than $-d k^2(\xi_1^2 + \xi_2^2)$), so the intermediate upper bounds in Section 2.1 carry $k^{-(2k+3)}$ for $N(k)$ and $n^2/k^2$ in `\eqref{3.05}` rather than $k^{-(2k+4)}$ and $n^2/k^3$. Since $\sum_{k \ge 1} k^{-2} < \infty$, the tail estimate `\eqref{3.06}` and Theorem `\ref{thmStar}` (a) still hold without change.
- **Disproofs and repairs**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2312_01190.erratum_eq_3_02_finite_false`, `Papers.arxiv_2312_01190.erratum_eq_3_02_false`, `Papers.arxiv_2312_01190.erratum_eq_4star_typo_false`.
  - Repaired bounds: `Papers.arxiv_2312_01190.exists_quad_bound_phaseHalfCos`, `Papers.arxiv_2312_01190.twinCount_upper_bound`, `Papers.arxiv_2312_01190.expectedTwins_upper_bound`, `Papers.arxiv_2312_01190.theorem_star_part_a`.

### 2. Part (b) Additive Remainder in `\eqref{3.06}` (`main.tex:483–486`)

- **Source location**: `main.tex:483–486` (`\eqref{3.06}`).
- **Discrepancy**: Equation `\eqref{3.06}` writes an additive numerator error $\exp(2z_1^{1/2} e^{z_2^{1/2}}) + O(x_2^{d/2}/d!)$ instead of a multiplicative relative error $\exp(2z_1^{1/2} e^{z_2^{1/2}})(1 + O(k x_2^{d/2}/d!))$. At $\xi_1 = \xi_2 = 0$, the exact numerator discrepancy is $e^{2k}(1 - \exp(-2\sum_{j \ge d} X_j)) = \Theta(k e^{2k} x_2^{d/2}/d!)$, so its ratio to $x_2^{d/2}/d!$ diverges to $+\infty$.
- **Disproofs and repairs**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2312_01190.erratum_eq_3_06_additive_tendsto`, `Papers.arxiv_2312_01190.erratum_eq_3_06_additive_false`.
  - Repaired bounds: `Papers.arxiv_2312_01190.prefactor_eq_exp_quadFormB_mul`, `Papers.arxiv_2312_01190.tendsto_prefactorTail_dCutB`, `Papers.arxiv_2312_01190.prefactorErr_tendsto_zero`.

### 3. Part (b) Quadratic-Form Cross-Term Sign (`main.tex:500,516,521,618,625`)

- **Source locations**: `main.tex:500`, `516`, `521` (`\eqref{3.07}`), `618` (`\eqref{3.12}`), and `625`.
- **Discrepancy**: Line 494 correctly obtains $-\xi_1\xi_2 x_2^{1/2}/4$, which matches $+\frac{1}{4}\cdot (-2\xi_1\xi_2 x_2^{1/2})$ only with a plus sign inside the factored form $-\frac{k}{4}(\xi_1^2 + (x_2 + x_2^{1/2})\xi_2^2 + 2\xi_1\xi_2 x_2^{1/2})$. Lines 500–625 instead write $-2\xi_1\xi_2 x_2^{1/2}$. At $\xi_1 = \xi_2 = k^{-1/2}$, this shifts the exponent by $-1 + o(1)$, falsifying literal `\eqref{3.07}` (`e^{-1} \ne 1`).
- **Disproofs and repairs**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2312_01190.erratum_quadForm_sign_diff`, `Papers.arxiv_2312_01190.erratum_eq_3_07_sign_false`.
  - Repaired quadratic form: `Papers.arxiv_2312_01190.quadFormB`, `Papers.arxiv_2312_01190.quadFormB_ge`, `Papers.arxiv_2312_01190.quadFormB_le`.

### 4. Part (b) `j(k)` Cutoff, Omitted Triple-Log Remainder, and `1/k^3` Factors (`main.tex:534–636`)

- **Source locations**: `main.tex:534–565` (`\eqref{3.09}`), `567–602` (`\eqref{3.10}`), `610–612` (`\eqref{3.11}`), and `622–644`.
- **Discrepancies**:
  1. For $j(k) = \lfloor \log k / \log\log k \rfloor$, Stirling's formula gives $k / j(k)! = \exp((1+o(1)) \frac{\log k \cdot \log\log\log k}{\log\log k})$, so $(k / j(k)!) / \log k \to \infty$ (`erratum_k_div_jCutPaper_factorial_tendsto`). Consequently, the tail lower bound $\exp(-2\sum_{j \ge j(k)} X_j)$ in `\eqref{3.10}` (`main.tex:601`) decays faster than $k^{-C \log\log\log k / \log\log k}$ for every constant $C$ (`erratum_eq_3_10_false`). In the formalization, the split is shifted to the threshold $M(k) = \#\{j < d(k) : X_j \ge 1\}$ (`innerRealProd_ge_of_eventually`), where $X_{j+1} \le X_j / 2$ yields $\sum_{j \ge M(k)} X_j \le 2$ and tail product $\ge e^{-4}$.
  2. Expanding $\log j(k) = \log\log k - \log\log\log k + o(1)$ in `\eqref{3.09}` (`main.tex:564`) and `\eqref{3.11}` (`main.tex:612`) introduces a second-order negative term $-\frac{1}{4}\frac{(\log k)^2 \log\log\log k}{(\log\log k)^2}$, which dominates $O((\log k)^2 / (\log\log k)^2)$. Both literal estimates are refuted at large $k$ (`erratum_eq_3_09_false`, `erratum_eq_3_11_false`).
  3. On lines 625–626, the 2D Gaussian integral over $\|\boldsymbol{\xi}\| \le k^{-1/2+\varepsilon}$ is $\Theta(k^{-1}) \to 0$ rather than $\Theta(1)$ (`erratum_line626_gaussian_integral_tendsto_zero`), and $(k!(k-1)!)^2 = (k!)^4 / k^2$ gives a missing $k^{-3}$ factor on line 636; together with the omitted $-\frac{1}{4}\frac{(\log k)^2 \log\log\log k}{(\log\log k)^2}$ term, literal line 636 fails for both $N(k)$ (`erratum_line636_twinCount_false`) and $N_{< d(k)}(k)$ (`erratum_line636_twinCountDegLT_false`).
- **Repair summary**: Using the sharp thresholded lower bound `twinCountDegLT_dCutB_asymp_lower_bound` and `stirling_combinatorial_ratio_ge` gives $m_n(k_n) \ge c \frac{n^2}{k_n^2} \exp\!\bigl(-\frac{\log^2 k_n}{4 \log\log k_n} - C \frac{\log^2 k_n \log\log\log k_n}{(\log\log k_n)^2}\bigr)$, which still diverges to $+\infty$ for $k_n = \lfloor \exp((2 - \delta)\sqrt{\log n \cdot \log\log n}) \rfloor$ ($\delta \in (0, 2)$), preserving Note `(i)` (`note_i_expectedTwinsDegLT_tendsto`) and Theorem `\ref{thmStar}` (b) (`theorem_star_part_b`).
