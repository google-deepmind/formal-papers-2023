# Approximation by a Special de la Vallée Poussin Type Matrix Transform Mean of Walsh–Fourier Series

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete, `sorry`-free Lean 4 formalization of István Blahota, *"Approximation by a special de la Vallée Poussin type matrix transform mean of Walsh-Fourier series"* (`arXiv:2304.06003v2`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: István Blahota, *"Approximation by a special de la Vallée Poussin type matrix transform mean of Walsh-Fourier series"*, `arXiv:2304.06003v2`.

None.

## Source & Attribution

- **Title**: *Approximation by a special de la Vall\'ee Poussin type matrix transform mean of Walsh-Fourier series*
- **Author(s)**: István Blahota
- **Copyright**: Copyright © 2023 István Blahota (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.06003 (`arXiv:2304.06003v2`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2304_06003/`](Papers/arxiv_2304_06003/) — Root entry point re-exporting all paper modules.
- [`Papers/arxiv_2304_06003/Defs.lean`](Papers/arxiv_2304_06003/Defs.lean) — Complex Walsh–Fourier coefficients, partial sums $S_n(f)$, Walsh polynomials $\mathcal{P}_n$, unified $L_p(G)$ ($1 \le p < \infty$) and $L_\infty(G) = C(G)$ norms, modulus of continuity $\omega_p(f, \delta)$, Lipschitz classes $\mathrm{Lip}(\alpha, p, G)$, matrix transform de la Vallée Poussin means $\sigma_{m,n}^T(f)$, kernels $K_{m,n}^T$, row differences $\Delta t_{k,n}$, and Haar convolution identities (Section 2).
- [`Papers/arxiv_2304_06003/Auxiliary.lean`](Papers/arxiv_2304_06003/Auxiliary.lean) — Minkowski's integral inequality on `CantorDyadicGroup`, 1-to-1 recalls of Lemmas 1–4, the Móricz–Siddiqi modulus-of-continuity estimate (Lemma 5), and the three-term dyadic-block kernel decomposition (Lemma 6) (Section 4).
- [`Papers/arxiv_2304_06003/MainResults.lean`](Papers/arxiv_2304_06003/MainResults.lean) — Piece-by-piece $L_p(G)$ estimates, Theorem 1 (cases (a) and (b)), Remark 2 (explicit constant `47 / 30`), Corollary 1 ($O(2^{-n\alpha})$ rate on $\mathrm{Lip}(\alpha, p, G)$), and public non-degenerate joint-hypothesis witness theorems (Section 5).
- [`PaperLib/Analysis/CantorDyadicGroup/FejerKernel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/FejerKernel.lean) — Reusable theory of Rademacher functions, Paley–Walsh Dirichlet kernels, and Walsh–Fejér kernels on `CantorDyadicGroup`, including Paley's localization and dyadic splitting lemmas (Lemmas 1–2), Fine's nonnegativity theorem, and Yano's $L^1$ bound `≤ 2` (Lemma 3).
- [`PaperLib/Analysis/CantorDyadicGroup/FejerSharp.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/FejerSharp.lean) — Exact $L^1$ decomposition of Walsh–Fejér kernels on `CantorDyadicGroup` and Toledo's sharp $L^1$ bound and supremum `17 / 15` (Lemma 4).

## Statement Correspondence

| Source Item (`arXiv:2304.06003v2`) | Lean 4 Declaration(s) |
|:--- |:--- |
| Section 2: Fourier coefficients $\hat{f}(n)$, partial sums $S_n(f)$, Walsh polynomials $\mathcal{P}_n$ | `walshFourierCoeff`, `walshPartialSum`, `IsWalshPolynomial` |
| Section 2: $L_p(G)$ and $L_\infty(G) = C(G)$ norms, $\omega_p(f, \delta)$, $\mathrm{Lip}(\alpha, p, G)$ | `IsLpFunc`, `lpNorm`, `modulusOfContinuity`, `InWalshLipschitz` |
| Section 2: Means $\sigma_{m,n}^T(f)$, kernels $K_{m,n}^T$, $\Delta t_{k,n}$, convolution formula | `IsLowerTriangularMatrix`, `matrixValleePoussinMean`, `matrixValleePoussinKernel`, `rowDiff`, `matrixValleePoussinMean_eq_integral` |
| Lemma 1 (`\label{pal}`, Paley's Lemma) | `dirichletKernel_two_pow` (`CantorDyadicGroup.dirichletKernel_two_pow`) |
| Lemma 2 (`\label{l3}`, dyadic Dirichlet splitting) | `dirichletKernel_two_pow_add` (`CantorDyadicGroup.dirichletKernel_two_pow_add`) |
| Lemma 3 (`\label{Yano}`, Yano's Lemma) | `integral_abs_fejerKernel_le_two` (`CantorDyadicGroup.integral_abs_fejerKernel_le_two`) |
| Lemma 4 (`\label{Tol}`, Toledo's sharp $L^1$ supremum) | `integral_abs_fejerKernel_le_seventeen_div_fifteen`, `sSup_integral_abs_fejerKernel` |
| Lemma 5 (`\label{MS-mod}`, Móricz–Siddiqi bound) | `isLpFunc_integral_rademacher_mul_poly_sub`, `lpNorm_integral_rademacher_mul_poly_sub_le` |
| Lemma 6 (`\label{decomp}`, kernel decomposition) | `decompKernel1`, `decompKernel2`, `decompKernel3`, `matrixValleePoussinKernel_two_pow_eq_decomp` |
| Theorem 1 (`\label{thm-main}`, case (a)) | `norm_matrixValleePoussinMean_sub_le_of_monotoneOn` |
| Theorem 1 (`\label{thm-main}`, case (b)) & Remark 2 | `norm_matrixValleePoussinMean_sub_le_forty_seven_div_thirty` |
| Theorem 1 (`\label{thm-main}`, unified statement) | `norm_matrixValleePoussinMean_sub_le` |
| Corollary 1 (`\label{s}`, rate on $\mathrm{Lip}(\alpha, p, G)$) | `isBigO_norm_matrixValleePoussinMean_sub_of_inWalshLipschitz`, `isBigO_norm_matrixValleePoussinMean_sub_of_inWalshLipschitz_inv_pow` |
| Joint-hypothesis non-vacuity witnesses | `dyadicRademacherSeries`, `dyadicRampMatrix`, `dyadicBlockAvgMatrix`, `witness_thm_main_case_a`, `witness_thm_main_case_b`, `witness_corollary_lipschitz` |
