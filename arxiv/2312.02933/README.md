# Hook lengths in self-conjugate partitions

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Hook lengths in self-conjugate partitions* by Tewodros Amdeberhan, George E. Andrews, Ken Ono, and Ajit Singh (`arXiv:2312.02933`, DOI `10.1090/bproc/220`). All definitions, theorems, lemmas, corollaries, and examples are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2312_02933`.

## Source & Attribution

- **Title**: *Hook lengths in self-conjugate partitions*
- **Author(s)**: Tewodros Amdeberhan, George E. Andrews, Ken Ono, Ajit Singh
- **Copyright**: Copyright © 2024 Tewodros Amdeberhan, George E. Andrews, Ken Ono, Ajit Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02933 (`arXiv:2312.02933v3`); DOI: https://doi.org/10.1090/bproc/220; Proceedings of the American Mathematical Society, Series B (Rank #249)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of all compiled definitions, theorems, lemmas, corollaries, and worked examples in `Self-ConjugatePartitions_revision.tex` (`arXiv:2312.02933`):
  - **Theorem 1.1**: bivariate generating functions for $n_t(\lambda)$ over self-conjugate partitions $\mathcal{SC}$ for even $t$ (`scHookSeries_even`, `scHookSeries_even_qPochInf`, `scHookSeriesEval_even`) and odd $t$ (`scHookSeries_odd`, `scHookSeries_odd_qPochInf`, `scHookSeriesEval_odd`).
  - **Theorem 1.2**: generating functions and explicit convolution formulas for $a_t^\star(n)$ in terms of $sc(m)$ and $q^\star(m)$ for even $t$ (`aStarSeries_even`, `aStar_even_eq_sum_sc`, `aStar_even_eq_sum_qStar`) and odd $t$ (`aStarSeries_odd`, `aStar_odd_eq_sum_sc`, `aStar_odd_eq_sum_qStar`).
  - **Corollary 1.4 (`\label{conj}`, BBCFW Conjecture)**: $2m \mid a_{2m}^\star(n)$ for all $n \ge 0$ and $m \ge 1$ (`bbcfw_conjecture`, `bbcfw_conjecture_modEq`, `bbcfwConjecture_holds`).
  - **Theorem 2.1**: Pétréolle's refinement of the Littlewood decomposition $\phi_t$ on self-conjugate partitions (`(SC1)`–`(SC4)`, `selfConjLittlewoodEquivEven`, `selfConjLittlewoodEquivOdd`).
  - **Theorem 3.1**: both closed forms of the $1$-hook generating function over $\mathcal{SC}$ and the series $H^\star(x; q)$ (`scHookSeriesEval_one_eq_real`, `C_polyX_mul_scHookSeries_one_eq_scSeries_mul`, `scHookSeriesEval_one_eq_field`, `hStarSeries`, `hStarSeriesEval_eq_field`).
  - **Lemma 3.2**: George's lemma for $F(A; q)$ and $G(A; q)$ (`two_mul_georgeF_sq`, `two_mul_C_mul_georgeG_sq`, `georgeF_eq_real`, `georgeG_eq_real`).
  - **Lemma 3.3**: Garvan–Kim–Stanton generating functions for self-conjugate $t$-cores $asc_t(n)$ for even and odd $t$ (`ascSeries_even`, `ascSeries_even_qPochInf`, `ascSeries_odd`).
  - **Han's Theorem 1.4**: bivariate $t$-hook generating function over all integer partitions (`partitionHookSeries_one`, `partitionHookSeries_eq`).
  - **Worked examples**: Example 1.3 (Figure `\label{hooks_in_SC}`, Table `\label{a_t(16)}`, and even-hook identities at $n = 16$), Example 2.2 ($\lambda = (7, 7, 5, 4, 3, 2, 2)$ with $t = 4$), and Example 3.2 (Type 1 and Type 2 partitions of $17$ with $3 \times 3$ Durfee square).

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2312_02933/` | Umbrella module re-exporting the formalization |
| `Papers/arxiv_2312_02933/SelfConjugate.lean` | Self-conjugate partitions, hook multisets, $sc(n)$, $q^\star(n)$, $a_t^\star(n)$, $asc_t(n)$, Sylvester's bijection |
| `Papers/arxiv_2312_02933/SelfConjugateSeries.lean` | Generating series $\sum sc(n) q^n = \prod (1 + q^{2n+1})$ and values $sc(0)$–$sc(12)$ |
| `Papers/arxiv_2312_02933/BinaryAbacus.lean` | Canonical bi-infinite binary sequence bijection $\varphi$, Littlewood decomposition $\phi_t$, and hook-length scaling |
| `Papers/arxiv_2312_02933/PetreolleDecomposition.lean` | Transposition equivariance, Pétréolle's Theorem 2.1, and Example 2.2 |
| `Papers/arxiv_2312_02933/QPochhammerSeries.lean` | Topology-free formal infinite $q$-Pochhammer symbol $(a; q)_\infty$ and algebraic/topological API |
| `Papers/arxiv_2312_02933/GeorgeLemma.lean` | $q$-hypergeometric series $F(A; q)$, $G(A; q)$, and Lemma 3.2 |
| `Papers/arxiv_2312_02933/FormalDerivative.lean` | Formal evaluation at $x = 1$, $\partial_x|_{x = 1}$ calculus on `(Polynomial R)⟦X⟧`, and coefficient extraction |
| `Papers/arxiv_2312_02933/OneHookGenerating.lean` | Durfee Type 1/Type 2 decomposition, $H^\star(x; q)$, Theorem 3.1, and Example 3.2 |
| `Papers/arxiv_2312_02933/HanAndCoreGenerating.lean` | Han's Theorem 1.4 and Garvan–Kim–Stanton Lemma 3.3 |
| `Papers/arxiv_2312_02933/MainTheorems.lean` | Theorem 1.1, Theorem 1.2, and Corollary 1.4 (`\label{conj}`, BBCFW) |
| `Papers/arxiv_2312_02933/ExampleSixteen.lean` | Example 1.3: Figure `\label{hooks_in_SC}`, Table `\label{a_t(16)}`, and even-hook identities at $n = 16$ |

## Formalization Notes

Source: Tewodros Amdeberhan, George E. Andrews, Ken Ono, and Ajit Singh, *Hook lengths in self-conjugate partitions* (`arXiv:2312.02933`, `Self-ConjugatePartitions_revision.tex`).
