# Quantum Search by Continuous-Time Quantum Walk on $t$-Designs (`arXiv:2310.14141v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All file and line references below refer to the compiled source `sn-article.tex` of `arXiv:2310.14141v1`.

### 1. Cross-part resolvent sums and resulting parameters in Section 3.2 (`sn-article.tex:345–346, 358, 362, 366, 370, 378–379, 383, 488–490, 493, 499–501`)

#### Source statement

In Section 3.2, the paper evaluates the cross-part resolvent sums $S^{(1)}_{ww'}$ and $S^{(2)}_{ww'}$ for $w \in V$ and $w' \in V'$ (`B`), printing:

- **Case 1 ($w, w'$ adjacent, `sn-article.tex:345–346`)**:
  $$S^{(1)}_{ww'} = \frac{(-k+v)k}{v\sqrt{r-\lambda_2}(k^2 - r + \lambda_2)} - \frac{1}{4vk}, \qquad S^{(2)}_{ww'} = \frac{(-k+v)(k^2 + r - \lambda_2)}{v\sqrt{r-\lambda_2}(k^2 - r + \lambda_2)^2} - \frac{1}{8vk^2}.$$
- **Case 2 ($w, w'$ non-adjacent, `sn-article.tex:378–379`)**:
  $$S^{(1)}_{ww'} = \frac{-k^2}{v\sqrt{r-\lambda_2}(k^2 - r + \lambda_2)} - \frac{1}{4vk}, \qquad S^{(2)}_{ww'} = \frac{-k(k^2 + r - \lambda_2)}{v\sqrt{r-\lambda_2}(k^2 - r + \lambda_2)^2} - \frac{1}{8vk^2}.$$
- **Resulting parameters (`sn-article.tex:358, 362, 366, 370, 383, 488–490, 493, 499–501`)**:
  $$\gamma = \frac{k(km - dv + (m - v)\sqrt{k - \lambda_2})}{v\sqrt{k - \lambda_2}(k - \lambda_2 - k^2)}, \qquad \epsilon^\pm = \pm \frac{\sqrt{m(k + d\sqrt{k})}}{\sqrt{k+1}} \frac{1}{\sqrt{v}} + O\!\left(\frac{1}{v}\right),$$
  $$t_{\mathrm{opt}} = \frac{\pi \sqrt{k+1}}{2\sqrt{m(k + d\sqrt{k})}}\sqrt{v} + O\!\left(\frac{1}{v}\right), \qquad p_{\mathrm{succ}} = \frac{4\sqrt{k}(k+1)(d+\sqrt{k})^3}{((k+1)(d+2\sqrt{k}) + 2d\sqrt{k})^2} + O\!\left(\frac{1}{v}\right)$$
  (specializing to Case 1 at $(m, d) = (1, 1)$ and Case 2 at $(m, d) = (1, 0)$).

#### Discrepancy and counterexamples

By Theorem 1 (`sn-article.tex:228–235`), the $(V, B)$ blocks of the spectral projectors $E_{\pm\sqrt{r-\lambda_2}}$ carry opposite signs $\pm \frac{1}{2} M$, where $M = \frac{-k J + v N}{v \sqrt{r - \lambda_2}}$. In $S^{(1)}_{p,\beta}$ and $S^{(2)}_{p,\beta}$, combining the $\pm \sqrt{r - \lambda_2}$ terms therefore cancels the factor $\sqrt{r - \lambda_2}$ in the denominator of $M$ via
$$\frac{1}{k - s} - \frac{1}{k + s} = \frac{2s}{k^2 - s^2}, \qquad \frac{1}{(k - s)^2} - \frac{1}{(k + s)^2} = \frac{4ks}{(k^2 - s^2)^2} \qquad (s = \sqrt{r - \lambda_2}).$$
The printed formulas sum the two terms with the same sign rather than opposite signs, introducing a spurious factor $k / \sqrt{r - \lambda_2}$ in the $M$-contribution to $S^{(1)}$ (and $(k^2 + r - \lambda_2) / (2k \sqrt{r - \lambda_2})$ in $S^{(2)}$).

1. **Strict inequalities on $S^{(1)}, S^{(2)}, \gamma$**: In [`BipartiteDiscrepancies.lean`](Papers/arxiv_2310_14141/BipartiteDiscrepancies.lean), `secularSumOne_inl_inr_lt_printedCase1`, `secularSumTwo_inl_inr_lt_printedCase1`, `printedCase2SumOne_lt_secularSumOne_inl_inr`, `printedCase2SumTwo_lt_secularSumTwo_inl_inr`, `printedBipartiteGamma_sub_bipartiteGamma_eq`, and `bipartiteGamma_vs_printed_cases` prove that for every symmetric $t$-design (`2 ≤ t ≤ v`), the printed Case 1 and Case 2 values strictly differ from the true values (`bipartiteGamma < printedBipartiteGamma` in Case 1 and `printedBipartiteGamma < bipartiteGamma` in Case 2).
2. **Printed $p_{\mathrm{succ}} > 1$ for $d \ge 1$**: For every real $k \ge 2$ and $d \ge 1$, the printed leading-order probability `printedBipartiteSuccProb k d` (`sn-article.tex:370, 499–501`) strictly exceeds $1$ (`one_lt_printedBipartiteSuccProb_one` and `one_lt_printedBipartiteSuccProb`), whereas the actual unitary search success probability satisfies `searchSuccessProb G γ W τ ≤ 1` (`searchSuccessProb_lt_printedBipartiteSuccProb_one`). For example, at $k = 4, d = 1$, `printedBipartiteSuccProb 4 1 = 1080 / 841 > 1` (`printedBipartiteSuccProb_four_one_eq`).
3. **Remainder order in $t_{\mathrm{opt}}$**: Even when $d = 0$ (Case 2), where the leading-order $\epsilon^\pm$, $t_{\mathrm{opt}}$, and $p_{\mathrm{succ}} = k/(k+1)$ match the corrected calculation (`bipartiteLeading_d_zero`), $\epsilon = \epsilon_{\mathrm{lead}}(1 + O(m/v))$ implies $t_{\mathrm{opt}} = \pi/(2\epsilon) = t_{\mathrm{lead}} + O(\sqrt{m/v})$, so the remainder in `sn-article.tex:366, 493` is $O(1/\sqrt{v})$ (for fixed $m$) rather than $O(1/v)$.

#### Repaired formalization

[`BipartiteMarkedSetup.lean`](Papers/arxiv_2310_14141/BipartiteMarkedSetup.lean), [`BalancedBipartiteSearch.lean`](Papers/arxiv_2310_14141/BalancedBipartiteSearch.lean), and [`BipartiteDiscrepancies.lean`](Papers/arxiv_2310_14141/BipartiteDiscrepancies.lean) prove the exact formulas and non-asymptotic bounds under all standing design assumptions:
- $S^{(1)}_{p,\beta} = \frac{v \mathbf{1}_{p \in \beta} - k}{v(k^2 - r + \lambda_2)} - \frac{1}{4vk}$ and $S^{(2)}_{p,\beta} = \frac{2k(v \mathbf{1}_{p \in \beta} - k)}{v(k^2 - r + \lambda_2)^2} - \frac{1}{8vk^2}$ (`secularSumOne_inl_inr_eq`, `secularSumTwo_inl_inr_eq`),
- $\gamma = \frac{(v - 2m)k + dv}{v(k^2 - r + \lambda_2)}$ (`bipartiteGamma`, satisfying exact secular optimality `bipartite_secular_optimality`),
- $\epsilon_{\mathrm{lead}} = \frac{(k+d)\sqrt{m}}{\sqrt{k(k+2d+1)v}}$, $t_{\mathrm{lead}} = \frac{\pi \sqrt{k(k+2d+1)}}{2(k+d)\sqrt{m}}\sqrt{v}$, and $p_{\mathrm{lead}} = \frac{(k+d)^2}{k(k+2d+1)}$ (`bipartiteLeadingProb`, which satisfies `bipartiteLeadingProb k d ≤ 1 ↔ d^2 ≤ k` by `bipartiteLeadingProb_le_one_iff`, and `bipartiteLeadingProb k d ≤ 1 + 152 (m / v)` whenever `8 * m ≤ v` by `bipartiteLeadingProb_le_one_add`),
- full-graph non-asymptotic bounds `abs_bipartiteTime_sub_le`, `abs_searchSuccessProb_bipartite_at_tOpt_sub_le`, and `abs_searchSuccessProb_bipartite_at_tLead_sub_le`, jointly instantiated on the $2$-$(15, 7, 3)$ Hadamard design (`hadamardFifteen_bipartite_search_witness`) and the $2$-$(31, 15, 7)$ Sylvester design (`sylvesterThree_complete_bipartite_witness`).

### 2. Complete bipartite marked subgraph condition and runtime scaling (`sn-article.tex:508`)

#### Source statement

At `sn-article.tex:508`, the paper states that when $k > m$, one can choose a marked set inducing a complete bipartite subgraph ($d = m$), obtaining $t_{\mathrm{opt}} = O(\sqrt{v}/m)$ assuming $m$ stays below a fixed $k$.

#### Discrepancy and counterexamples

1. **Combinatorial obstruction ($m \le \lambda_2$)**: For any balanced $(m, m)$-regular marked pair $(W_V, W_B)$ with $m \ge 2$, every point of $W_V$ must belong to all blocks of $W_B$. Since any two distinct blocks of a symmetric $2$-$(v, k, \lambda_2)$-design intersect in $\lambda_2$ points, `card_le_designPairCount_of_complete_bipartite` proves $m \le \lambda_2$ rather than merely $m < k$. In particular, on the Fano $2$-$(7, 3, 1)$ design (`fanoSymmetricDesign`), $m = 2 < 3 = k$, yet `fano_no_two_two_complete_bipartite` proves that no $(2, 2)$-regular marked pair exists because $\lambda_2 = 1 < 2$.
2. **Universal $\Theta(\sqrt{v/m})$ runtime scaling**: For any balanced $(m, d)$-regular marked set with $1 \le m < v$ (including $d = m$), Cauchy–Schwarz on the secular optimality condition yields $\epsilon^2 \le \mu_0 = m/v$ (`bipartiteEps_eq_secularEps`), forcing the universal lower bound $\frac{\pi}{2}\sqrt{v/m} \le \frac{\pi}{2\epsilon}$ (`bipartiteTime_ge_universal`). Whenever $8m \le v$, the matching upper bound $\frac{\pi}{2\epsilon} \le \pi\sqrt{v/m}$ (`bipartiteTime_le_of_eight_mul_le`) establishes $t_{\mathrm{opt}} = \Theta(\sqrt{v/m})$ rather than $O(\sqrt{v}/m)$ as $m$ increases (jointly instantiated for $m = d = 2$ on the $2$-$(31, 15, 7)$ Sylvester design in `sylvesterThree_complete_bipartite_witness`).

## Source & Attribution

- **Title**: *Quantum search by continuous-time quantum walk on t-designs*
- **Author(s)**: Pedro H. G. Lugão, Renato Portugal
- **Copyright**: Copyright © 2023 Pedro H. G. Lugão, Renato Portugal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14141 (`arXiv:2310.14141v1`); DOI: https://doi.org/10.1007/s11128-024-04355-4; Quantum Inf Process 23, 140 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

This formalization covers all definitions, constructions, spectral results, and quantum-search complexity analyses of `arXiv:2310.14141v1` (`sn-article.tex`) entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or external theorem postulates.

Instead of informal $O(\cdot)$ / $o(1)$ remainders, all runtime, spectral-perturbation, eigenvector-overlap, and success-probability estimates are proved as explicit non-asymptotic inequalities valid for finite $v$ on the full-graph unitary evolution $U(t) = \exp(-i H t)$. Two mathematical discrepancies discovered in Section 3.2 of `sn-article.tex` are repaired and documented with compiling counterexamples in `## Formalization Notes`. All declarations live inside `namespace Papers.arxiv_2310_14141`, built directly over canonical combinatorial and spectral-graph carriers from `Mathlib` and `PaperLib` (`Finset.IsTDesign`, `Finset.IsSymmetricBIBD`, `Configuration.leviGraph`, `Matrix.hadamardPowTwo`, `SimpleGraph.spectralProj`, `SimpleGraph.quantumWalk`).

## Module Overview

- **[`Papers/arxiv_2310_14141/`](Papers/arxiv_2310_14141/)**: Umbrella module exporting the full development.
- **[`SpectralDecomposition.lean`](Papers/arxiv_2310_14141/SpectralDecomposition.lean)** *(Section 2)*: Combinatorial $t$-design parameter identities ($\lambda_i$, $b = \lambda_0$, $r = \lambda_1$, $\lambda_2$, $s$-design reduction), Levi incidence graph adjacency block matrix, block identities (1)–(7), Theorem 1 eigenvalues $\{\pm k, \pm\sqrt{r-\lambda_2}\}$ and orthogonal spectral idempotents, and bridges to `SimpleGraph.spectralProj`, `SimpleGraph.spectrumMultiset`, `SimpleGraph.eigenvalueMultiplicity`, and `SimpleGraph.quantumWalk`.
- **[`HadamardDesignWitness.lean`](Papers/arxiv_2310_14141/HadamardDesignWitness.lean)**: Explicit Sylvester Hadamard symmetric $2$-$(4\cdot 2^n - 1, 2\cdot 2^n - 1, 2^n - 1)$-design family (`sylvesterSymmetricDesign`), Fano $2$-$(7,3,1)$ design (`fanoSymmetricDesign`), and Hadamard $2$-$(15,7,3)$ design (`hadamardFifteenDesign`) with Levi graph spectra.
- **[`QuantumSearchSetup.lean`](Papers/arxiv_2310_14141/QuantumSearchSetup.lean)** *(Section 3)*: Search Hamiltonian $H = -\gamma A - \sum_{w \in W} \ket{w}\bra{w}$, unitary evolution, probability conservation (`searchSuccessProb_le_one`), Weinstein–Aronszajn secular matrix $\Lambda_\lambda$, determinant factorization, eigenvector overlap/norm identities, and second-order expansion $\Lambda_\epsilon$ with explicit error bounds.
- **[`QuantumSearchReduction.lean`](Papers/arxiv_2310_14141/QuantumSearchReduction.lean)**: Exact $4 \times 4$ invariant-subspace unitary reduction (`searchSuccessProb_eq_reducedSuccessProb`) for spectrally row-balanced marked sets and time-Lipschitz sensitivity bounds.
- **[`SecularRoots.lean`](Papers/arxiv_2310_14141/SecularRoots.lean)**: Intermediate-value root existence for the reduced secular rational function, perturbed eigenvector norm estimates, and unitary phase bounds.
- **[`QuantumSearchCore.lean`](Papers/arxiv_2310_14141/QuantumSearchCore.lean)**: Full-graph optimal-time and approximate-time unitary success-probability estimates (`abs_searchSuccessProb_at_tOpt_sub_le`, `abs_searchSuccessProb_at_approxTime_sub_le`) and symmetric $t$-design spectral packaging.
- **[`SamePartSecular.lean`](Papers/arxiv_2310_14141/SamePartSecular.lean)** *(Sections 3.1–3.2)*: Closed-form diagonal and same-part resolvent sums ($S^{(1)}$, $S^{(2)}$), $m \times m$ circulant secular determinant $(a-b)^{m-1}(a+(m-1)b)$, degenerate root equation, and uniform-overlap vanishing on zero-sum eigenvectors.
- **[`SamePartSearch.lean`](Papers/arxiv_2310_14141/SamePartSearch.lean)**: Row balance, optimal $\gamma$, exact $\epsilon$, and non-asymptotic $O(\sqrt{m/v})$ runtime and success-probability bounds for $m$ marked vertices in one part (`abs_searchSuccessProb_samePart_tOpt_sub_le`, `abs_searchSuccessProb_samePart_tLead_sub_le`).
- **[`SamePartEigenvector.lean`](Papers/arxiv_2310_14141/SamePartEigenvector.lean)**: Secular eigenvector coordinate magnitude and $-\sqrt{2}/2 + O(\sqrt{m/v})$ uniform overlap (`exists_samePart_eigenvector_bounds`), specializations to single-marked ($m=1$), $k=v$, and two-marked ($m=2$) search, and concrete witnesses on Fano, Hadamard-$15$, and Sylvester-$16383$ designs.
- **[`BipartiteMarkedSetup.lean`](Papers/arxiv_2310_14141/BipartiteMarkedSetup.lean)** *(Section 3.2)*: Corrected cross-part resolvent sums ($S^{(1)}_{p,\beta}$, $S^{(2)}_{p,\beta}$), $2 \times 2$ cross-part determinant, balanced $(m, d)$-regular bipartite marked sets (`IsBalancedBipartiteRegular`), explicit secular row-sum reduction, PSD spectral discrepancy bound $|dv - mk| \le (v - m)\sqrt{r - \lambda_2}$, and secular eigenvector correspondence.
- **[`BalancedBipartiteSearch.lean`](Papers/arxiv_2310_14141/BalancedBipartiteSearch.lean)**: Repaired optimal $\gamma$, leading-order time and success probability $(k+d)^2 / (k(k+2d+1))$, and full-graph non-asymptotic bounds (`abs_searchSuccessProb_bipartite_at_tOpt_sub_le`, `abs_searchSuccessProb_bipartite_at_tLead_sub_le`).
- **[`BipartiteDiscrepancies.lean`](Papers/arxiv_2310_14141/BipartiteDiscrepancies.lean)**: Specializations ($d = 0$, $m = d = 1$), complete-bipartite combinatorial bound $m \le \lambda_2$, universal $\Theta(\sqrt{v/m})$ runtime scaling bounds, formal comparisons/counterexamples to the printed Section 3.2 formulas, and witnesses on $2$-$(4,3,2)$, Fano, Hadamard-$15$, and Sylvester-$31$ designs.
