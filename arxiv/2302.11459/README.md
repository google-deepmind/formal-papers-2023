# Formalization of `arXiv:2302.11459v1` (Johnston–Tait)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of Jacob Johnston and Michael Tait, *"Extremal values for the spectral radius of the normalized distance Laplacian"* (`paper.tex`).

## Source & Attribution

- **Title**: *Extremal values for the spectral radius of the normalized distance Laplacian*
- **Author(s)**: Jacob Johnston, Michael Tait
- **Copyright**: Copyright © 2023 Jacob Johnston, Michael Tait (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11459 (`arXiv:2302.11459v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Reinhart's second conjecture is formalized as the canonical `Prop` predicate `SimpleGraph.ReinhartMaxBarbellConjecture` (`Papers.arxiv_2302_11459.ReinhartMaxBarbellConjecture`) in [`PaperLib/Combinatorics/DistanceSpectrum/Barbell.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/DistanceSpectrum/Barbell.lean).

## Verification Summary

- **Pinned source version**: `arXiv:2302.11459v1` (`paper.tex`; subsequently published in *Linear Algebra and its Applications*, DOI `10.1016/j.laa.2024.03.021`).
- **Complete proof coverage**: Every cited result (including Reinhart's bounds, Courant–Fischer variational formulas, complete-graph rigidity, and barbell spectral estimates) is proved completely from Mathlib and TauCeti under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Open conjecture scope**: Reinhart's second conjecture is formalized as the canonical `Prop` predicate [`Papers.arxiv_2302_11459.ReinhartMaxBarbellConjecture`](Papers/arxiv_2302_11459/Preliminaries.lean) (recalling [`SimpleGraph.ReinhartMaxBarbellConjecture`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/DistanceSpectrum/Barbell.lean)). Its asymptotic convergence claim $\lim_{n \to \infty} \rho_{\max}(n) = 2$ ([`Papers.arxiv_2302_11459.tendsto_maxNormDistLapSpectralRadius_atTop`](Papers/arxiv_2302_11459/Preliminaries.lean)) and the exact base cases $n = 2, 3, 4$ ($KPK_{1,2,1} = K_2$, $KPK_{1,3,1} = P_3$, $KPK_{1,4,1} = P_4$) are proved unconditionally; the full clique–path–clique realization for $n \ge 5$ remains open.
- **Unconditional asymptotic closure beyond the source**: Combining the normalized distance Laplacian eigenvector equation with $T$-weighted AM–GM harmonic balance ([`Papers.arxiv_2302_11459.sum_sq_mul_transmission_ge_third_of_spectralRadius_ge`](Papers/arxiv_2302_11459/SpectralBalance.lean)) and the guarded optimization $\mathcal{P}_3^{\mathrm{guarded}}$, this formalization proves unconditionally—without assuming Conditions 1–3—that every extremal graph on $|V| \ge 2$ vertices satisfies
  $$\frac{\sqrt{|V|}}{48} \le \mathrm{diam}(G) \le 1536\sqrt{|V|}, \qquad 2 - \frac{16}{\sqrt{|V|}} \le \partial_n^{\mathcal{L}}(G) \le 2 - \frac{1}{4608\sqrt{|V|}} \quad (|V| \ge 3),$$
  establishing $2 - \max_G \partial_n^{\mathcal{L}}(G) = \Theta(1/\sqrt{n})$ ([`Papers.arxiv_2302_11459.two_sub_maxNormDistLapSpectralRadius_isTheta`](Papers/arxiv_2302_11459/SpectralBalance.lean)) and $\mathrm{diam}(G_n) = \Theta(\sqrt{n})$ ([`Papers.arxiv_2302_11459.isTheta_sqrt_diam_of_isExtremalNormDistLap`](Papers/arxiv_2302_11459/SpectralBalance.lean)).

## Module & File Map

### Shared Distance-Spectrum Infrastructure (`PaperLib.Combinatorics.DistanceSpectrum`)

- [`PaperLib/Combinatorics/DistanceSpectrum/NormalizedLaplacian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/DistanceSpectrum/NormalizedLaplacian.lean) — Unconditional Moore–Penrose normalized distance Laplacian $D^{\mathcal{L}}(G) = T^{-1/2}(T - D)T^{-1/2}$, Rayleigh quotients $R_{\mathcal{L}}$ and $R_Q$, Courant–Fischer variational principles (`\ref{sum of squares}`, `\ref{min max}`, `\ref{min problem}`), Reinhart eigenvalue bounds (`\ref{Reinhart bounds theorem}`), component monotonicity, and complete-graph rigidity $\rho(G) = \frac{n}{n-1} \iff G = K_n$ (`\ref{Reinhart complete}`).
- [`PaperLib/Combinatorics/DistanceSpectrum/Barbell.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/DistanceSpectrum/Barbell.lean) — Connected-graph diameter and geodesic distance-sum bounds, canonical barbell graphs $B(k_1, p, k_2)$ and $KPK_{n_1,n_2,n_3}$, spectral lower bound $2 - 16/\sqrt{n} \le \rho_{\max}(n)$, limit $\rho_{\max}(n) \to 2$, `IsExtremalNormDistLap`, and `ReinhartMaxBarbellConjecture`.

### Paper Formalization (`Papers.arxiv_2302_11459`)

| File | Contents |
| :--- | :--- |
| [`Papers/arxiv_2302_11459/`](Papers/arxiv_2302_11459/) | Umbrella module re-exporting all eight paper modules |
| [`Preliminaries.lean`](Papers/arxiv_2302_11459/Preliminaries.lean) | `IsBigOmega` (`=Ω[...]`), canonical distance-spectrum recalls, harmonic vector calculus, Sections 1–3 (`\ref{Reinhart bounds theorem}`, `\ref{sum of squares}`, `\ref{min max}`, `\ref{min problem}`, `\ref{Reinhart complete}`) |
| [`Optimization.lean`](Papers/arxiv_2302_11459/Optimization.lean) | Section 4.1 sign partitions, geodesic sign partitions, feasible vectors, and compactness attainment for $\mathcal{P}_0$–$\mathcal{P}_3$ and $\mathcal{P}_3^{\mathrm{guarded}}$ |
| [`OptimizationHierarchy.lean`](Papers/arxiv_2302_11459/OptimizationHierarchy.lean) | Section 4.1 pointwise, `sInf`, and `IsLeast` optimization comparison hierarchy (`\ref{optimization order lemma}`) |
| [`ExtremalBounds.lean`](Papers/arxiv_2302_11459/ExtremalBounds.lean) | Section 4.2 rounded barbell example (`\ref{barbell example}`), quadratic pair lower bound (`\ref{vector lower bound}`), diameter/order upper bounds (`\ref{upper bound using diameter}` & Corollaries 1–2), and `subTransmission` |
| [`SpectralBalance.lean`](Papers/arxiv_2302_11459/SpectralBalance.lean) | $T$-weighted harmonic transmission balance and unconditional $\Theta(\sqrt{n})$ diameter and spectral-gap closure |
| [`NaturalConditions.lean`](Papers/arxiv_2302_11459/NaturalConditions.lean) | Section 4.2 Theorem `\ref{natural conditions}` (`bounds_of_cond1`, `bounds_of_cond2`, `bounds_of_cond3`) and asymptotic `=Θ[atTop]` corollaries |
| [`Witnesses.lean`](Papers/arxiv_2302_11459/Witnesses.lean) | Path-graph metric & maximal-diameter rigidity, exact spectra and extremality for $P_3$ ($\rho = 5/3$) and $P_4$ ($\rho = (33 + \sqrt{33})/24$), $KPK$ witnesses ($n = 3, 4$), and joint non-degenerate witnesses satisfying Conditions 1–3 simultaneously |
| [`Errata.lean`](Papers/arxiv_2302_11459/Errata.lean) | Compiling Lean counterexamples and sharpness witnesses (`Papers.arxiv_2302_11459.erratum_*`) |

## Formalization Notes

Three mathematical discrepancies in `paper.tex` (`arXiv:2302.11459v1`) under all standing hypotheses have been adjusted in the repaired Lean statements while proving every downstream theorem unconditionally (additional boundary sharpness checks for $n = 2$, connectivity, and $\varepsilon > 0$ are also verified in [`Errata.lean`](Papers/arxiv_2302_11459/Errata.lean)):

1. **Unordered-pair factor of `1/2` in sum-of-squares Rayleigh quotients (`paper.tex:121, 133, 145–146, 151, 155, 159–160, 236, 242, 247, 273–274`, `arXiv:2302.11459v1`)**:
   Each unordered pair $\{i, j\}$ contributes both $(i, j)$ and $(j, i)$ to ordered sums $\sum_{i \neq j}$, so $\sum_{i=1}^n \mathbf{y}_i^2 t(v_i) = \frac{1}{2} \sum_{i \neq j} d(v_i, v_j)(\mathbf{y}_i^2 + \mathbf{y}_j^2)$ rather than without $\frac{1}{2}$ (and similarly $2 \sum_{i \in P} \sum_{j \in P} d(v_i, v_j)\mathbf{y}_i^2$ in `paper.tex:274`). Formal Lean counterexamples on $K_2$ and $P_3$ are proved in `Papers.arxiv_2302_11459.erratum_ordered_sum_squares_top_fin_two` and `Papers.arxiv_2302_11459.erratum_ordered_min_problem_pathGraph_three` ([`Errata.lean`](Papers/arxiv_2302_11459/Errata.lean)). Using the unordered-pair factor `2⁻¹` in `normDistLapRayleigh`, `normDistLapDualRayleigh`, `obj0`, `obj1`, and `obj2`, all variational identities and comparison inequalities hold exactly ([`Preliminaries.lean`](Papers/arxiv_2302_11459/Preliminaries.lean), [`Optimization.lean`](Papers/arxiv_2302_11459/Optimization.lean), [`OptimizationHierarchy.lean`](Papers/arxiv_2302_11459/OptimizationHierarchy.lean)).
2. **Singleton geodesic subsets and partition dependence in Lemma `\label{optimization order lemma}` (`paper.tex:259–294`, specifically `paper.tex:269, 285–288`, `arXiv:2302.11459v1`)**:
   When $|P'| = 1$ (or $|N'| = 1$), $\sum_{j \in P'} d(v_i, v_j) = 0 < |P'|^2 / 8 = 1/8$ at $v_i \in P'$. Even on the extremal 3-vertex path `pathGraph 3` with maximizing harmonic eigenvector `![1, 0, -1]` and canonical geodesic sign partition $P = P' = \{0, 1\}$, $N = N' = \{2\}$ (`|N'| = 1`), `optVal2 = 0 < 1/24 ≤ optVal3` (`Papers.arxiv_2302_11459.erratum_optVal3_gt_optVal2_pathGraph_three`, alongside `Papers.arxiv_2302_11459.erratum_optVal3_gt_optVal2_singleton` and `Papers.arxiv_2302_11459.erratum_optVal3_gt_optVal0_singleton`). Moreover, `z_2 ≤ z_0` (`paper.tex:269`) holds for the partition $(P, N)$ induced by a $\mathcal{P}_0$-minimizer (`optVal2_le_optVal0_of_minimizer`) rather than arbitrary partitions (`Papers.arxiv_2302_11459.erratum_optVal2_gt_optVal0_of_arbitrary_signPartition`). Unconditional downstream bounds use `obj3Guarded` / `optVal3Guarded` (setting the singleton coefficient to `0`, and agreeing with `obj3` / `optVal3` whenever `P'.card ≠ 1` and `N'.card ≠ 1` via `obj3Guarded_eq_obj3`).
3. **Condition 2 arithmetic constant and Condition 3 diameter closure in Theorem `\label{natural conditions}` (`paper.tex:395–428`, specifically `paper.tex:414, 427`, `arXiv:2302.11459v1`)**:
   In `paper.tex:414`, $(|P'|^2/8) \sum_{P} \mathbf{y}_i^2 + (|N'|^2/8) \sum_{N} \mathbf{y}_i^2 \ge (\varepsilon^2 \mathrm{diam}(G)^2 / 8) \sum_i \mathbf{y}_i^2$ rather than $2\varepsilon^2 \mathrm{diam}(G)^2 / 8$, since $\sum_{P} \mathbf{y}_i^2 + \sum_{N} \mathbf{y}_i^2 = \sum_i \mathbf{y}_i^2$ partitions the total norm rather than doubling it (disproved on `pathGraph 4` in `Papers.arxiv_2302_11459.erratum_cond2_line414_factor_two_slip`). This replaces the Condition 2 diameter upper constant $64 / \varepsilon^2$ by $128 / \varepsilon^2$ (for $c = 16$) in `IsExtremalNormDistLap.bounds_of_cond2` ([`NaturalConditions.lean`](Papers/arxiv_2302_11459/NaturalConditions.lean)). In addition, `paper.tex:427` omits a Condition 3 diameter upper bound proof; this formalization supplies the unconditional extremal bound `diam(G) ≤ 1536 √|V|` (`IsExtremalNormDistLap.diam_le_sqrt_card` in [`SpectralBalance.lean`](Papers/arxiv_2302_11459/SpectralBalance.lean)), completing `IsExtremalNormDistLap.bounds_of_cond3`.

## Build & Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2302_11459'
```
