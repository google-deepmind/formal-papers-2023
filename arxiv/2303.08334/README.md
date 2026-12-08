# Formalization of `arXiv:2303.08334v3`

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper:** *Improvement of selection formulas of mesh size and truncation numbers for the DE-Sinc approximation and its theoretical error bound*  
**Authors:** Tomoaki Okayama, Shota Ogawa  
**Source:** `improve-h-n-DE.tex` (`arXiv:2303.08334v3`; published in *Japan Journal of Industrial and Applied Mathematics*, DOI `10.1007/s13160-023-00634-2`)  
**Namespace:** `Papers.arxiv_2303_08334`

## Source & Attribution

- **Title**: *Improvement of selection formulas of mesh size and truncation numbers for the DE-Sinc approximation and its theoretical error bound*
- **Author(s)**: Tomoaki Okayama, Shota Ogawa
- **Copyright**: Copyright © 2023 Tomoaki Okayama, Shota Ogawa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08334v3 (`arXiv:2303.08334v3`); DOI: https://doi.org/10.1007/s13160-023-00634-2
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` and `formalization.yaml` files are an AI-generated mathematical formalization adapted from the source paper. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Completeness

All mathematical definitions, selection formulas, propositions, lemmas, theorems, corollaries, asymptotic rate and truncation remarks, and Section 3 benchmark error bounds from `improve-h-n-DE.tex` (`arXiv:2303.08334v3`) are formalized and proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

**Excluded numerical computations and plots:** The C double-precision floating-point experiments and generated EPS figures in Section 3 (`Fig1.eps`, `Fig2.eps`, Figures 1 and 2) are empirical numerical runs and plots outside the Lean formalization. All mathematical definitions and bounds for Section 3—the variable transformation $\phi(x) = \tanh((\pi/2)\sinh x)$, the benchmark functions $f_1, f_2$ and their holomorphic continuations $F_1, F_2$ in the strip decay classes $\mathbf{L}^{\mathrm{DE}}_{2,2,1/2,1/2}(\mathscr{D}_{3/2})$ and $\mathbf{L}^{\mathrm{DE}}_{4,4,1/2,3/4}(\mathscr{D}_{\pi/6})$, the $20001$-point uniform sample grid, and all uniform and sample-grid theoretical error bounds—are formalized and verified.

## Mathematical Summary

For analytic functions $F \in \mathbf{L}^{\mathrm{DE}}_{L, R, \alpha, \beta}(\mathscr{D}_d)$ on a horizontal complex strip $|\mathrm{Im}\,\zeta| < d$ ($0 < d < \pi / 2$) with double-exponential decay along $\mathbb{R}$, the paper develops two improved selection formulas for the mesh size $h$ and truncation numbers $M, N$ in the finite DE-Sinc approximation

$$S_{h, M, N} F(x) = \sum_{k=-M}^{N} F(k h)\,\mathrm{sinc}\!\left(\frac{x - k h}{h}\right), \qquad \mathrm{sinc}(u) = \frac{\sin(\pi u)}{\pi u}.$$

Using the auxiliary ratio functions $q(x) = x / \mathrm{arsinh}(x)$ and $p(x) = x / \mathrm{arsinh}(q(x))$, the formalization establishes:

1. **Infinite discretization and ratio monotonicity (`PaperLib`):**
   * `Real.arsinhRatio` ($q$), `Real.iterArsinhRatio` ($p$), and `Real.iterArsinhRatioSub` ($p - q$): positivity, continuity, strict monotonicity on $[0, \infty)$ (Okayama–Kurogi Proposition 8 and Okayama–Kawai Proposition 7), the hyperbolic inequality $\sinh t \ge t \sinh((2/\pi) t)$ for $t \ge 0$, and the large-argument asymptotics $0 \le \mathrm{arsinh}(x) - \log(2x) \le 1/(4x^2)$ giving $\mathrm{arsinh}(x) \sim \log(2x)$.
   * `Approximation.HasDEStripDecay` ($\mathbf{L}^{\mathrm{DE}}_{L, R, \alpha, \beta}(\mathscr{D}_d)$), horizontal $L^1$ bounds via contour integration, and Okayama's infinite DE-Sinc discretization bound (`Approximation.sSup_norm_sub_deSincInf_le`).
2. **Truncation tail estimate and selection formulas (`SelectionFormulas.lean`, `ErrorBounds.lean`):**
   * Tail summability and integral-comparison truncation bound for general $\mathrm{arsinh}$-ceiling truncation numbers $M, N$ (Lemma 4.2).
   * Okayama's standard selection formula bound (Theorem 2.1) for $h = \log(2 d n / \mu)/n$ under $n \ge \max\{\alpha,\beta\} e / (2 d)$.
   * First improved formula (Theorem 2.2) for $h = \mathrm{arsinh}(q(d n / \mu))/n$ with $\max\{M, N\} = n$ valid for all $n \ge 1$, improved leading constant, and asymptotic rate equivalence $\exp(-\pi d n / \mathrm{arsinh}(dn/\mu)) \sim \exp(-\pi d n / \log(2dn/\mu))$ (`Papers.arxiv_2303_08334.tendsto_exp_arsinh_div_exp_log`, `Papers.arxiv_2303_08334.tendsto_div_arsinh_div_log_one`).
   * General-$q$ theorem (Theorem 4.6, both monotone and derivative $q' \ge 0$ forms), second improved formula (Theorem 2.3) for $h = \mathrm{arsinh}(d n / \mu)/n$ with eventually strict $M, N < n$ (`Papers.arxiv_2303_08334.eventually_improvedTrunc2_lt`), and the linear-$q$ corollary $h = 1/n$ (Corollary 4.7) together with $M = N$ for $\alpha = \beta$, exact $M, N = \Theta(n \log n)$ asymptotic order, and superlinear growth $M, N / n \to \infty$ and $M, N > n$ eventually (`Papers.arxiv_2303_08334.corLeftTrunc_isTheta`, `Papers.arxiv_2303_08334.corRightTrunc_isTheta`, `Papers.arxiv_2303_08334.eventually_corTrunc_gt`).
3. **Section 3 benchmarks (`ExampleFunctions.lean`, `Applications.lean`):**
   * Genuine holomorphic branch continuations $F_1 = f_1 \circ \phi$ and $F_2 = f_2 \circ \phi$ via normalized holomorphic strip logarithms, proving $F_1 \in \mathbf{L}^{\mathrm{DE}}_{2,2,1/2,1/2}(\mathscr{D}_{3/2})$ and $F_2 \in \mathbf{L}^{\mathrm{DE}}_{4,4,1/2,3/4}(\mathscr{D}_{\pi/6})$.
   * Instantiated uniform supremum and $20001$-point grid bounds for both $f_1$ and $f_2$ across all four selection formulas, Section 3 rate-equivalence and asymptotic truncation growth instances, and joint-hypothesis non-vacuity witnesses (`Papers.arxiv_2303_08334.nonvacuity_exampleF1`, `Papers.arxiv_2303_08334.nonvacuity_exampleF2`).

## Module Structure

| Module | Contents | Source Correspondence |
| :--- | :--- | :--- |
| [`PaperLib.Analysis.SpecialFunctions.ArsinhRatio`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/ArsinhRatio.lean) | $q(x)$, $p(x)$, $p(x) - q(x)$ monotonicity, $\sinh t \ge t \sinh((2/\pi) t)$, and $\mathrm{arsinh}\,x \sim \log(2x)$ | Eqs. (2.3)–(2.4), Propositions 4.3, 4.4, and 4.5, remark after Theorem 2.2 |
| [`PaperLib.NumericalAnalysis.Approximation.DeSinc`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/Approximation/DeSinc.lean) | $\mathrm{sinc}$, strip class $\mathbf{L}^{\mathrm{DE}}_{L,R,\alpha,\beta}(\mathscr{D}_d)$, infinite series $S_h F$, discretization bound | Eqs. (1.1)–(1.2), Definition 1 (with Eq. (2.1)), Theorem 4.1 |
| [`ExampleFunctions.lean`](Papers/arxiv_2303_08334/ExampleFunctions.lean) | $\phi$, $f_1$, $f_2$, holomorphic branches $F_1, F_2$, strip membership proofs | Section 3, Eqs. (3.1)–(3.2) |
| [`SelectionFormulas.lean`](Papers/arxiv_2303_08334/SelectionFormulas.lean) | Finite sum $S_{h,M,N} F$, tail estimates, mesh/truncation formulas and constants | Eq. (1.3), Eq. (1.5), Eqs. (2.2)–(2.9), Eqs. (4.4)–(4.5), Lemma 4.2 |
| [`ErrorBounds.lean`](Papers/arxiv_2303_08334/ErrorBounds.lean) | Uniform boundedness, general truncation bound, main uniform error theorems, $M, N < n$, rate equivalence, and $M, N = \Theta(n \log n)$ | Theorems 2.1–2.3, Lemma 4.2, Theorem 4.6, Corollary 4.7 |
| [`Applications.lean`](Papers/arxiv_2303_08334/Applications.lean) | Real finite sums, $20001$-point grid, instantiated bounds, asymptotics, and joint non-vacuity witnesses for $f_1$ and $f_2$ | Section 3 (mathematical setup and bounds) |
| [`Papers/arxiv_2303_08334/`](Papers/arxiv_2303_08334/) | Umbrella export module | Full paper export |

## Formalization Notes

- In Theorem 4.6 (`Papers.arxiv_2303_08334.sSup_norm_sub_deSincTrunc_genMeshSize_le` and `Papers.arxiv_2303_08334.sSup_norm_sub_deSincTrunc_genMeshSize_le_of_deriv_nonneg`), the implicit positivity condition $q(d/\mu) > 0$ (ensuring nonzero denominators in $h = d / (\mu q(dn/\mu))$ and $1 - \mathrm{e}^{-2\pi\mu q(d/\mu)}$) is stated explicitly, and the monotonicity assumption $q' \ge 0$ is provided in both derivative form and the more general `MonotoneOn q (Set.Ici 0)` form.
- All proofs rely exclusively on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.
