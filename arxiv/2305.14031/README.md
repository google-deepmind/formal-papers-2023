# Generating Functions of Multiple $t$-Star Values of General Level (`arXiv:2305.14031`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhonghua Li and Lu Yan, *Generating functions of multiple $t$-star values of general level* (`arXiv:2305.14031`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The discrepancies below refer to the compiled source `main.tex` of Zhonghua Li and Lu Yan, *Generating functions of multiple $t$-star values of general level* (`arXiv:2305.14031`, published in *Advances in Applied Mathematics*, DOI `10.1016/j.aam.2025.102853`). All counterexamples are formally verified in `Papers/arxiv_2305_14031/Errata.lean`.

### 1. Boundary case $d = 0, 2a \ge N$ in Lemma 3.3

- **Source location**: Lemma 3.3 (`\label{widetlide-D_k_0-bound-lemma}`, `main.tex:521-529`).
- **Note**: Lemma 3.3 states that for all $d \in \mathbb{N}_0$, $1 \le a \le N$, and $z_0, \ldots, z_d \in \mathbb{C}$ with $|z_i| < 1$, there exist constants $\varepsilon, p, q, C \in \mathbb{R}$ with $p > 1$ and $\varepsilon, C > 0$ such that
  $$|\widetilde{D}_{k_0}(\boldsymbol{c}; \boldsymbol{z})| < \frac{C \log^q(Nk_0 + N + a)}{k_0^p + \varepsilon}$$
  for all $k_0 \in \mathbb{N}_0$. When $d = 0$, one has $\delta_0 = \delta(1) + \delta(0) = 3$, so the numerator factor $(Nk_0 + a)^{\delta_0 - 1} = (Nk_0 + a)^2$ cancels the denominator scale of $(Nk_0 + a)^2 - z_0^2$, leaving
  $$\widetilde{D}_{k_0}(\emptyset; (z_0)) = 2 (-1)^{k_0} \frac{(2a/N)_{k_0}}{k_0! (Nk_0 + a)} \cdot \frac{(Nk_0 + a)^2}{(Nk_0 + a)^2 - z_0^2}.$$
  Since $(2a/N)_{k_0} / (k_0! (Nk_0 + a)) \asymp k_0^{2a/N - 2}$, the decay exponent is $2 - 2a/N \le 1$ whenever $2a \ge N$ (and equals $0$ when $a = N$), so no bound of the stated form with $p > 1$ holds for $d = 0, 2a \ge N$. In particular, at $N = a = 1, d = 0, z_0 = 0$, one has $\widetilde{D}_{k_0}(\emptyset; (0)) = 2(-1)^{k_0}$ and $|\widetilde{D}_{k_0}(\emptyset; (0))| = 2$ for every $k_0 \in \mathbb{N}_0$.
- **Lean counterexample**: `Papers.arxiv_2305_14031.tildeD_one_one_d_zero` and `Papers.arxiv_2305_14031.counterexample_lemma_3_3` (`Papers/arxiv_2305_14031/Errata.lean`).
- **Formalization**: The bound holds if and only if $d \ge 1 \lor 2a < N$: when $d \ge 1$, the hypothesis $c_1 \ge 3$ forces $\delta_0 = 1$, supplying the factor $(Nk_0 + a)^{-2}$ in the outer term (`Papers.arxiv_2305_14031.lemma_3_3` in `Papers/arxiv_2305_14031/LimitTransfer.lean`); when $d = 0$ and $2a < N$, the Pochhammer ratio decays with exponent $p = 2 - 2a/N > 1$ (`Papers.arxiv_2305_14031.lemma_3_3_general` in `Papers/arxiv_2305_14031/MainGenerating.lean`).

### 2. Boundary case $d = 0, a = N$ in Theorem 3.4

- **Source location**: Theorem 3.4 (`\label{D-main-thm}`, `main.tex:568-576`).
- **Note**: Theorem 3.4 states for all $1 \le a \le N$, $d \in \mathbb{N}_0$, and $|z_i| < 1$ that
  $$D(\boldsymbol{c}; \boldsymbol{z}) = \frac{N}{B(a/N, a/N)} \sum_{k_0 = 0}^{\infty} \widetilde{D}_{k_0}(\boldsymbol{c}; \boldsymbol{z}).$$
  When $d = 0$ and $a = N$, the $k_0$-th term satisfies $\widetilde{D}_{k_0}(\emptyset; (z_0)) = 2(-1)^{k_0} \frac{(N k_0 + N)^2}{(N k_0 + N)^2 - z_0^2} \not\to 0$, so the right-hand series diverges. Specifically, at $N = a = 1, d = 0, z_0 = 0$, the partial sums $\frac{1}{B(1,1)} \sum_{k_0=0}^K \widetilde{D}_{k_0}(\emptyset; (0))$ alternate between $2$ and $0$ (while $D(\emptyset; (0)) = 1$).
- **Lean counterexample**: `Papers.arxiv_2305_14031.counterexample_theorem_3_4` (`Papers/arxiv_2305_14031/Errata.lean`).
- **Formalization**: The series converges (absolutely when $d \ge 1$, and conditionally by the alternating series test when $d = 0$ and $a < N$) and equals $D(\boldsymbol{c}; \boldsymbol{z})$ under the sharp hypothesis $d \ge 1 \lor a < N$; see `Papers.arxiv_2305_14031.theorem_3_4` (for $d \ge 1$) and `Papers.arxiv_2305_14031.theorem_3_4_general` (for $d \ge 1 \lor a < N$) in `Papers/arxiv_2305_14031/MainGenerating.lean`.

### 3. Boundary case $d = 0, b_0 = 0, a = N$ in Theorem 3.5, Theorem 4.2, Corollary 4.4, and Corollary 4.8

- **Source location**: Theorem 3.5 (`\label{t^star-levelN-theorem}`, `main.tex:580-588`), Theorem 4.2 (`\label{t^star-levelN-theorem-4.2}`, `main.tex:653-671`), Corollary 4.4 (`main.tex:690-695`), and Corollary 4.8 (`main.tex:723-729`).
- **Note**: Each of these results allows $d = 0, b_0 = 0$ (respectively $b = 0$) together with $a = N$. In that case the left-hand side is the empty-index value $t_{N,N}^\star(\emptyset) = 1$, whereas the right-hand series has general term $\widetilde{D}_{k_0}(\emptyset; (0)) = 2(-1)^{k_0} / N$ (for $N = a = 1$, $\widetilde{D}_{k_0}(\emptyset; (0)) = 2(-1)^{k_0}$), whose partial sums alternate between $2$ and $0$ and therefore diverge.
- **Lean counterexample**: `Papers.arxiv_2305_14031.tildeDCoef_one_one_d_zero` and `Papers.arxiv_2305_14031.counterexample_theorem_3_5` (`Papers/arxiv_2305_14031/Errata.lean`).
- **Formalization**: Requiring $d \ge 1 \lor b_0 \ge 1 \lor a < N$ in Theorems 3.5 and 4.2 and Corollary 4.8 (and $b \ge 1 \lor a < N$ in Corollary 4.4) is both necessary and sufficient for convergence of the right-hand series to the left-hand value. See `Papers.arxiv_2305_14031.theorem_3_5_general` (`Papers/arxiv_2305_14031/MainGenerating.lean`), `Papers.arxiv_2305_14031.theorem_4_2`, `Papers.arxiv_2305_14031.corollary_4_4`, and `Papers.arxiv_2305_14031.corollary_4_8` (`Papers/arxiv_2305_14031/Evaluations.lean`).

### 4. Boundary case $d = 0$ in Corollary 4.7

- **Source location**: Corollary 4.7 (`main.tex:712-719`).
- **Note**: Corollary 4.7 quantifies over $d, b_0, b_1, \ldots, b_d \in \mathbb{N}_0$, $c_1, \ldots, c_d \ge 3$, and displays the right-hand argument $(\overline{2b_0 + 2}, \{1\}^{c_1 - 3}, 2b_1 + 3, \ldots, \{1\}^{c_d - 3}, 2b_d + 2)$. When $d = 0$, the correct index from Theorem 4.2 / Corollary 4.4 is the single entry $(\overline{2b_0 + 1})$, not $(\overline{2b_0 + 2})$. In particular, at $N = 2, a = 1, d = 0, b_0 = 0$, the left-hand side is $t_{2,1}^\star(\emptyset) = 1$, whereas the literal single-entry formula with $\overline{2b_0 + 2} = \overline{2}$ evaluates to $\frac{4}{\pi} \widetilde{t}_{2,1}(\overline{2}) = \frac{4G}{\pi} \ge \frac{32}{9\pi} > 1$ (where $G$ is Catalan's constant).
- **Lean counterexample**: `Papers.arxiv_2305_14031.counterexample_corollary_4_7` (`Papers/arxiv_2305_14031/Errata.lean`).
- **Formalization**: Requiring $d \ge 1$ restores the displayed formula (while the $d = 0$ case is given separately by Corollary 4.4); see `Papers.arxiv_2305_14031.corollary_4_7` (`Papers/arxiv_2305_14031/Evaluations.lean`).

## Source & Attribution

- **Title**: *Generating functions of multiple $t$-star values of general level*
- **Author(s)**: Zhonghua Li, Lu Yan
- **Copyright**: Copyright © 2025 Zhonghua Li, Lu Yan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.14031 (`arXiv:2305.14031v2`); DOI: https://doi.org/10.1016/j.aam.2025.102853; Advances in Applied Mathematics (Rank #207)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Summary

All definitions, lemmas, theorems, remarks, and corollaries of the paper (`main.tex`, Sections 1–4) are formalized inside `namespace Papers.arxiv_2305_14031` and re-exported by `Papers/arxiv_2305_14031/`.

For the $d = 0$ boundary cases where the unamended statements in `main.tex` fail to decay, diverge, or have mismatched endpoints, the formalization proves the sharp amended hypotheses ($d \ge 1 \lor 2a < N$ in Lemma 3.3; $d \ge 1 \lor a < N$ in Theorem 3.4; $d \ge 1 \lor b_0 \ge 1 \lor a < N$ in Theorem 3.5, Theorem 4.2, and Corollary 4.8; $b \ge 1 \lor a < N$ in Corollary 4.4; and $d \ge 1$ in Corollary 4.7) alongside compiling counterexamples in `Papers/arxiv_2305_14031/Errata.lean`. See `## Formalization Notes` for details.

## Module Overview

| Module | Paper Section | Key Declarations |
| --- | --- | --- |
| `Papers/arxiv_2305_14031/Defs.lean` | Sections 1–3 | `tLevelN`, `tStarLevelN`, `finiteTStarLevelN`, `intervalTStarLevelN`, `tailTStarLevelN`, `wHash`, `tri`, `delta`, `twoBlockList`, `finiteGenFun`, `genFun`, `betaKernel`, `tildeD`, `tildeDCoef`, `tLevelN_one_one_eq_multipleZeta`, `tStarLevelN_one_one_eq_multipleZetaStar` |
| `Papers/arxiv_2305_14031/FiniteGenerating.lean` | Section 2 | `lemma_2_1_pos`, `lemma_2_1_alt`, `lemma_2_2`, `theorem_2_3`, `corollary_2_4` |
| `Papers/arxiv_2305_14031/BetaKernel.lean` | Section 3.1 | `betaKernel_pos`, `betaKernel_strictAnti_k`, `betaKernel_strictMono_n`, `tendsto_betaKernel`, `lemma_3_2`, `tendsto_sum_betaKernel_mul_of_tendsto_sum`, `tendsto_sum_betaKernel_mul_of_summable` |
| `Papers/arxiv_2305_14031/LimitTransfer.lean` | Section 3.1 | `lemma_3_1_uniform`, `lemma_3_1`, `lemma_3_3`, `tildeDCoef_bound`, `summable_norm_tildeD`, `summable_abs_tildeDCoef` |
| `Papers/arxiv_2305_14031/MainGenerating.lean` | Section 3.2 | `lemma_3_3_general`, `theorem_3_4_hasSum`, `theorem_3_4`, `theorem_3_4_general`, `theorem_3_5_hasSum`, `theorem_3_5`, `theorem_3_5_general` |
| `Papers/arxiv_2305_14031/InterpolatedValues.lean` | Section 4 | `signedAdd`, `interpMerge`, `altTVal`, `interpAltTVal`, `altHoffmanT`, `interpAltHoffmanT`, `interpAltZeta` (Remark 4.1), `thm42Index`, `sum_tildeDCoef_eq_two_pow_mul_interpAltTValFinite`, `tendsto_interpAltTValFinite_thm42Index`, `interpAltHoffmanT_thm42Index` |
| `Papers/arxiv_2305_14031/Evaluations.lean` | Section 4 | `theorem_4_2`, `corollary_4_3`, `corollary_4_4`, `corollary_4_5`, `corollary_4_6`, `corollary_4_7`, `corollary_4_8`, `corollary_4_9` |
| `Papers/arxiv_2305_14031/Errata.lean` | Section 3–4 formalization notes | `tildeD_one_one_d_zero`, `tildeDCoef_one_one_d_zero`, `counterexample_lemma_3_3`, `counterexample_theorem_3_4`, `counterexample_theorem_3_5`, `counterexample_corollary_4_7` |
| `Papers/arxiv_2305_14031/` | Entry point | Public re-export of all modules above |

## Building

```bash
lake build
```
