# Formalization of `arXiv:2309.03998v2`: Weak Convergence of the Chambolle–Pock Method with $\theta > 1/2$ and $\tau\sigma\|L\|^2 < 4/(1+2\theta)$

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Sebastian Banert, Manu Upadhyaya, Pontus Giselsson, *"The Chambolle--Pock method converges weakly with $\theta>1/2$ and $\tau\sigma\|L\|^2<4/(1+2\theta)$"*, `arXiv:2309.03998v2` (`main.tex`).

### 1. Supplementary Result: Non-Summability of Unsquared Norms $\|x_{k+2} - x_k\|$ on the Boundary (Section 6)

#### Source Statement

In Section 6 (Boundary, `main.tex`), after establishing the simplified boundary Lyapunov inequality for $\theta > 1/2$ and $\tau\sigma\|L\|^2 = \frac{4}{1+2\theta}$:
$$V_{k+1} - V_k + F_k + G_k \leq -\frac{1}{2\sigma}\left\|y_{k+1} - y_k - \sigma\left(\frac{1}{2}(Lx_{k+1} - Lx_{k+2}) - \theta(Lx_k - Lx_{k+1})\right)\right\|^2 - \frac{2\theta - 1}{4\tau(1 + 2\theta)}\|x_{k+2} - x_k\|^2,$$
the paper states:

> "Since $\theta > 1/2$, we conclude using a telescoping summation argument that $(\|x_{k+2} - x_k\|^2)_{k=0}^\infty$ indeed is summable."

#### Mathematical Analysis

Telescoping the boundary Lyapunov inequality yields
$$\frac{2\theta - 1}{4\tau(1 + 2\theta)}\sum_{k=0}^{K-1} \|x_{k+2} - x_k\|^2 \le V_0 < \infty \qquad \forall K \ge 1,$$
so the sequence of squared norms $(\|x_{k+2} - x_k\|^2)_{k=0}^\infty$ is summable (with $\sum_{k=0}^\infty \|x_{k+2} - x_k\|^2 \le \frac{4\tau(1+2\theta)}{2\theta - 1}V_0$), which in turn implies $\|x_{k+2} - x_k\| \to 0$ as $k \to \infty$.

As a supplementary observation, in an infinite-dimensional Hilbert space, this squared summability cannot be strengthened to unsquared summability of $(\|x_{k+2} - x_k\|)_{k=0}^\infty$ under the paper's standing assumptions. Consider $\mathcal{H} = \mathcal{G} = \ell^2(\mathbb{N})$, $f \equiv 0$, $g = \iota_{\{0\}}$ (so $g^* \equiv 0$), and the diagonal bounded linear operator $L : \ell^2(\mathbb{N}) \to \ell^2(\mathbb{N})$ given by $(Lx)_0 = x_0$ and $(Lx)_{n+1} = \sqrt{1 - 2^{-(n+4)}}\,x_{n+1}$ for $n \ge 0$, which satisfies $\|L\| = 1$. With $\theta = 1$, $\tau = \sigma = 2/\sqrt{3}$ (so $\tau\sigma\|L\|^2 = 4/3 = \frac{4}{1+2\theta}$), $y_0 = 0$, and $x_0 \in \ell^2(\mathbb{N})$ defined by $x_0(n) = (n+1)^{-1}$, each coordinate $n \ge 1$ evolves independently according to the 2D recurrence of Section 5 with effective step product $\tau\sigma \alpha_n^2 = \frac{4}{3}(1 - 2^{-(n+4)}) < \frac{4}{3}$. Its eigenvalues satisfy $|\lambda_{1,n}|, |\lambda_{2,n}| \sim 1 - c\,2^{-n/2}$, producing a lower bound $\|x_{k+2} - x_k\| \ge c'/(k+1)$ for all sufficiently large $k$, so $\sum_{k=0}^\infty \|x_{k+2} - x_k\| = \infty$.

#### Formalized Boundary Results and Supplementary Counterexample

* **Boundary formalization**: `Papers.arxiv_2309_03998.boundary_two_step_sq_summable` and `Papers.arxiv_2309_03998.boundary_two_step_tendsto_zero` in `Papers/arxiv-2309.03998/Tightness.lean` prove `Summable (fun k ↦ ‖x (k + 2) - x k‖ ^ 2)` (with the explicit bound $\sum_{k=0}^\infty \|x_{k+2} - x_k\|^2 \le \frac{4\tau(1+2\theta)}{2\theta - 1}V_0$) and `Filter.Tendsto (fun k ↦ ‖x (k + 2) - x k‖) Filter.atTop (nhds 0)`.
* **Supplementary counterexample**: `Papers.arxiv_2309_03998.boundary_two_step_norm_not_summable_counterexample` in `Papers/arxiv-2309.03998/Tightness.lean` constructs the $\ell^2(\mathbb{N})$ instance above, proves that all standing problem assumptions and the boundary condition $\tau\sigma\|L\|^2 = \frac{4}{1+2\theta}$ hold, and proves `¬ Summable (fun k ↦ ‖x (k + 2) - x k‖)`.

## Source & Attribution

- **Title**: *The Chambolle--Pock method converges weakly with $\theta>1/2$ and $\tau\sigma\|L\|^2<4/(1+2\theta)$*
- **Author(s)**: Sebastian Banert, Manu Upadhyaya, Pontus Giselsson
- **Copyright**: Copyright © 2025 Sebastian Banert, Manu Upadhyaya, Pontus Giselsson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.03998 (`arXiv:2309.03998v2`); DOI: https://doi.org/10.1007/s11590-025-02250-0; *Optimization Letters* / Springer (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint (`main.tex`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes the mathematical results of Banert, Upadhyaya, and Giselsson (`arXiv:2309.03998v2`) in Lean 4 over real Hilbert spaces $\mathcal{H}$ and $\mathcal{G}$. The paper extends the classic step-size condition $\tau\sigma\|L\|^2 < 1$ (for $\theta = 1$) of the extrapolated Chambolle–Pock primal–dual algorithm
$$x_{k+1} = \operatorname{prox}_{\tau f}(x_k - \tau L^* y_k), \qquad y_{k+1} = \operatorname{prox}_{\sigma g^*}\bigl(y_k + \sigma L(x_{k+1} + \theta(x_{k+1} - x_k))\bigr)$$
to the broader range $\theta > 1/2$ and $\tau\sigma\|L\|^2 < \frac{4}{1 + 2\theta}$, establishing ergodic $\mathcal{O}(1/K)$ primal–dual gap convergence (Theorem 1), weak convergence of the iterates to a KKT point (Theorem 2), tightness of the step-size bound via an explicit 2D saddle-point example (Section 5), and two-step difference convergence $\|x_{k+2} - x_k\| \to 0$ on the boundary $\tau\sigma\|L\|^2 = \frac{4}{1 + 2\theta}$ (Section 6).

All declarations live in `namespace Papers.arxiv_2309_03998` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

| File | Role |
|:--- |:--- |
| [`Papers/arxiv_2309_03998/`](Papers/arxiv_2309_03998/) | Root module re-exporting all submodules |
| [`Papers/arxiv-2309.03998/Defs.lean`](Papers/arxiv_2309_03998/Defs.lean) | Standing KKT and problem setup, Lagrangian, primal–dual gap, Chambolle–Pock iteration, gap sequences `F_k, G_k`, Lyapunov energy `V_k`, and Lemmas 1–2 |
| [`Papers/arxiv-2309.03998/Lyapunov.lean`](Papers/arxiv_2309_03998/Lyapunov.lean) | Lyapunov coefficient positivity (Lemma 3), Lyapunov energy nonnegativity and three-square descent inequality (Lemma 4), and boundary specialization |
| [`Papers/arxiv-2309.03998/Convergence.lean`](Papers/arxiv_2309_03998/Convergence.lean) | Residual coefficient nonnegativity (Lemma 5), ergodic $\mathcal{O}(1/K)$ gap bound (Theorem 1), weak sequence convergence (Theorem 2), and non-degenerate instantiation |
| [`Papers/arxiv-2309.03998/Tightness.lean`](Papers/arxiv_2309_03998/Tightness.lean) | Section 5 tightness counterexample for $\tau\sigma\|L\|^2 \ge 4/(1+2\theta)$, Section 6 boundary square-summability and two-step convergence, and supplementary $\ell^2(\mathbb{N})$ counterexample to unsquared summability |
| `## Formalization Notes` | Supplementary counterexample showing that squared summability in Section 6 does not imply unsquared summability in infinite-dimensional Hilbert spaces |

## Paper-to-Lean Correspondence

| Source Reference (`main.tex`) | Lean Declaration (`Papers.arxiv_2309_03998`) | Module |
|:--- |:--- |:--- |
| KKT system (eq. (3), lines 83–88) | `IsKKTPoint`, `isKKTPoint_def`, `isKKTPoint_iff` | `Defs.lean` |
| Standing assumption (Assumption 1, lines 137–146) | `IsChambollePockProblem`, `isChambollePockProblem_def`, `isChambollePockProblem_iff` | `Defs.lean` |
| Chambolle–Pock iteration (eq. (4), lines 90–95) | `chambollePockStep`, `chambollePockIter`, `ergodicPrimal`, `ergodicDual` | `Defs.lean` |
| Primal–dual gap (eq. (8), lines 148–156) | `lagrangian`, `primalDualGap`, `primalDualGap_nonneg` | `Defs.lean` |
| Gap sequences (Definition 1, lines 179–189) | `primalGapSeq`, `dualGapSeq`, `lyapunovEnergy` | `Defs.lean` |
| Lemma 1 (lines 193–200) | `primalGapSeq_nonneg`, `dualGapSeq_nonneg`, `primalGapSeq_add_dualGapSeq_eq_primalDualGap` | `Defs.lean` |
| Algorithm inclusions (lines 225–228) | `chambollePockIter_primal_mem_subdifferential`, `chambollePockIter_dual_mem_subdifferential` | `Defs.lean` |
| Lemma 2 (lines 230–243) | `dualGapSeq_le_of_chambollePockIter`, `primalGapSeq_succ_le_of_chambollePockIter`, `primalGapSeq_succ_sub_le_of_chambollePockIter`, `primalGapSeq_sub_succ_le_of_chambollePockIter` | `Defs.lean` |
| Lemma 3 (lines 274–283) | `lyapunovCoeff_nonneg`, `lyapunovCoeff_pos` | `Lyapunov.lean` |
| Lemma 4 (lines 285–400) | `lyapunovEnergy_nonneg`, `lyapunov_inequality` | `Lyapunov.lean` |
| Lemma 5 (lines 407–417) | `lyapunovResidualCoeff_nonneg`, `lyapunovResidualCoeff_pos`, `lyapunovResidualCoeff_eq_zero` | `Convergence.lean` |
| Theorem 1 (lines 158–163, 419–430) | `ergodic_primalDualGap_bound` | `Convergence.lean` |
| Theorem 2 (lines 165–171, 432–488) | `chambollePockIter_tendsto_toWeakSpace` | `Convergence.lean` |
| Non-degenerate instantiation witness | `exists_chambollePock_nondegenerate_convergence` | `Convergence.lean` |
| Section 5 counterexample (lines 490–530) | `counterexample_isChambollePockProblem`, `counterexample_iter_recurrence`, `counterexample_eigenvalues`, `counterexample_nonconvergence`, `counterexample_boundary_two_step` | `Tightness.lean` |
| Section 6 boundary analysis (lines 532–557) | `lyapunov_inequality_boundary`, `boundary_two_step_sq_summable`, `boundary_two_step_tendsto_zero`, `boundary_two_step_norm_not_summable_counterexample` | `Lyapunov.lean`, `Tightness.lean` |

## Scope

All definitions, lemmas, main theorems, tightness examples, and boundary convergence results in `main.tex` are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). For the supplementary $\ell^2(\mathbb{N})$ counterexample showing that squared summability in Section 6 cannot be strengthened to unsquared summability, see `## Formalization Notes`.
