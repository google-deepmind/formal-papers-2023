# The Discrepancy of Greater-Than (`arXiv:2309.08703v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Srikanth Srinivasan and Amir Yehudayoff, *"The discrepancy of greater-than"* (`arXiv:2309.08703v1`), proving under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) that the complex $\ell_\infty$-discrepancy of the $n \times n$ greater-than matrix satisfies
$$\mathrm{disc}(G_n) = (1 - o(1)) \frac{\pi}{2 \ln n}.$$

## Formalization Notes

### 1. Anti-diagonal $\ell = 0$ indexing in the proof of Claim 3

- **Source location**: `greater_than_discrepancy_2.tex` (`arXiv:2309.08703v1`), Section 1, proof of Claim 3, lines 300–302.
- **Note**: In decomposing the $\ell_1$-norm of the $n \times n$ skew-Hilbert matrix $H_n$ over anti-diagonals $j + k = n + 1 - \ell$ and $j + k = n + 1 + \ell$, the manuscript writes
  $$\sum_{j,k} \Big|\frac{1}{n+\tfrac{1}{2}-j-k}\Big| = \sum_{\ell=0}^{n-1} \Big|\frac{n-\ell}{n+\tfrac{1}{2}-(n+1-\ell)}\Big| + \Big|\frac{n-\ell}{n+\tfrac{1}{2}-(n+1+\ell)}\Big|.$$
  Because $\ell = 0$ appears in both sums, the main anti-diagonal $j + k = n + 1$ (which has $n$ entries, each of magnitude $2$) is counted twice on the right-hand side, making the right-hand side strictly larger than the left-hand side by $2n$ for every $n \geq 1$.
- **Concrete counterexample**: At $n = 1$, `[1] × [1]` consists of the single entry $(1, 1)$ with $H_{1,1} = \frac{1}{1 + 1/2 - 1 - 1} = -2$, so $\|H_1\|_1 = 2$, whereas the right-hand side evaluates at $\ell = 0$ to $\left|\frac{1}{-1/2}\right| + \left|\frac{1}{-1/2}\right| = 4$. See `Papers.arxiv_2309_08703.antiDiagonal_double_count_discrepancy` in `Papers/arxiv_2309_08703/UpperBound.lean`.
- **Resolution**: Separating the $\ell = 0$ anti-diagonal $j + k = n + 1$ (contributing $2n$) from $\ell \in \{1, \dots, n - 1\}$ yields the exact identity
  $$\|H_n\|_1 = 2n + \sum_{\ell=1}^{n-1} \left(\frac{n - \ell}{\ell - \tfrac{1}{2}} + \frac{n - \ell}{\ell + \tfrac{1}{2}}\right),$$
  from which the claimed lower bound $\|H_n\|_1 \geq 2n(\ln n - 3)$ follows unconditionally for all $n \geq 1$ (formalized in `Papers.arxiv_2309_08703.skewHilbertMatrix_l1Norm_ge`).

## Source & Attribution

- **Title**: *The discrepancy of greater-than*
- **Author(s)**: Srikanth Srinivasan, Amir Yehudayoff
- **Copyright**: Copyright © 2023 Srikanth Srinivasan, Amir Yehudayoff (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.08703 (`arXiv:2309.08703v1`); arXiv cs.CC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` constitute an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, intermediate claims, auxiliary bounds, and main theorems from the compiled manuscript (`greater_than_discrepancy_2.tex`, lines 118–470) are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), including an explicit Fourier-analytic proof of Bennett's complex measure bound via Fejér-averaged one-sided Dirichlet kernels.

## Module Map

- `Papers/arxiv_2309_08703/`: Root module re-exporting all formalization components.
- `Papers/arxiv_2309_08703/Defs.lean`: Definitions of the Hankel-oriented greater-than matrix $G_n$ (`greaterThanHankel`), Toeplitz-oriented greater-than matrix $G^{\mathrm{toep}}_n$ (`greaterThanToeplitz`), $\ell_\infty$-unit complex vectors (`IsUnitLInf`), matrix discrepancy with respect to a distribution (`matrixDiscrepancyWrt`), unconditional matrix discrepancy (`matrixDiscrepancy`), boolean sign-vector discrepancy comparison (`booleanMatrixDiscrepancy_le_matrixDiscrepancy`), and exact invariance `matrixDiscrepancy_greaterThanToeplitz_eq`.
- `Papers/arxiv_2309_08703/UpperBound.lean`: Section 1 upper bound via the skew-Hilbert matrix $H_n$ (`skewHilbertMatrix`), entrywise sign alignment with $G_n$, Titchmarsh's $\pi$-bounded bilinear norm (`skewHilbertMatrix_bilinear_le_pi`), the $\ell_1$-norm lower bound $\|H_n\|_1 \geq 2n(\ln n - 3)$ (`skewHilbertMatrix_l1Norm_ge`), and the explicit upper bound $\mathrm{disc}(G_n) \leq \frac{\pi}{2(\ln n - 3)}$ for $n \geq 21$ (`matrixDiscrepancy_greaterThanHankel_le`).
- `Papers/arxiv_2309_08703/PreviousDistributions.lean`: Section 1.1 analysis of the Braverman–Weinstein hard distribution $\eta_m$ on $\{0, 1\}^m \times \{0, 1\}^m$ (`bvPMF`), proving $\mathrm{disc}_{\eta_m}(G^{\mathrm{toep}}_{2^m}) \geq c / \sqrt{\ln(2^m)}$ for all $m \geq 4$ (`bvPMF_discrepancy_lower_bound`).
- `Papers/arxiv_2309_08703/LowerBound.lean`: Section 2 lower bound via bounded Borel complex measure densities on $[0, 1)$, Fourier coefficients (`fourierCoeff`), dual $L^\infty$ norm (`measureDualNorm`), an unconditional construction of Bennett's multiplier measure (`exists_bennett_measure`), and the explicit lower bound $\mathrm{disc}(G_n) \geq \frac{\pi}{2(\ln n + 2\pi)}$ for all $n \geq 1$ (`matrixDiscrepancy_greaterThanHankel_ge`).
- `Papers/arxiv_2309_08703/MainResults.lean`: Two-sided quantitative bounds (`discrepancy_greaterThan_two_sided_bound`), the main asymptotic theorem $\lim_{n \to \infty} \mathrm{disc}(G_n) / (\pi / (2 \ln n)) = 1$ (`discrepancy_greaterThan_asymptotic`), and concrete non-vacuity checks (`nonvacuity_greaterThan_twenty_one`, `nonvacuity_bvPMF_four`).
