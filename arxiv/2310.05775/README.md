# Essential Covers of the Hypercube require many Hyperplanes (`arXiv:2310.05775`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free formalization in Lean 4 (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of the paper proving that any essential cover of the $n$-dimensional hypercube $\{\pm 1\}^n$ ($n \ge 2$) requires at least $10^{-2} \cdot n^{2/3} / (\log n)^{2/3}$ hyperplanes, along with the tight $n/2$ lower bound and $(n + 1)$-hyperplane construction for skew covers.

## Formalization Notes

None.

Every theorem, proposition, lemma, claim, corollary, and definition in the compiled source of Lisa Sauermann and Zixuan Xu, *Essential Covers of the Hypercube require many Hyperplanes* (`arXiv:2310.05775v1`, `main.tex`), is mathematically valid as stated. Minor typographical index-letter slips in informal prose (such as writing $h_n$ or $n$ for $h_k$ or $k$ in `intro.tex` lines 14, 18, and 37, writing $j \in K_2$ for $i \in K_2$ in `find-vertex.tex` line 24, and writing $N_m(i)$ for $N^*_m(i)$ in `decompose.tex` line 52) do not affect the formal statements or proofs.

## Source & Attribution

- **Title:** Essential Covers of the Hypercube require many Hyperplanes
- **Authors / Creators:** Lisa Sauermann, Zixuan Xu
- **Retained Copyright:** Copyright © 2023–2024 the authors (no separate copyright notice was supplied in the source `.tex`; retained under CC BY 4.0)
- **Source Preprint:** [https://arxiv.org/abs/2310.05775](https://arxiv.org/abs/2310.05775) (`arXiv:2310.05775`)
- **Published Reference:** *Combinatorics, Probability and Computing* (2024-12-16), DOI [https://doi.org/10.1017/s0963548324000257](https://doi.org/10.1017/s0963548324000257)
- **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** The source work and this formalization are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0, [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice:** The Lean 4 modules in `Papers/arxiv_2310_05775/`, `Papers/arxiv_2310_05775/*.lean`, and the accompanying `README.md` files are an AI-generated Lean 4 formalization adapted from the source preprint (translating and formalizing the mathematical definitions, statements, and proofs in Lean 4).
- **Non-Endorsement:** No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope:** Complete formalization of every theorem, proposition, lemma, claim, and definition in the compiled source (`main.tex` through `\end{document}`), with zero omitted sections and zero `sorry`s.

## Architecture & Module Map

### Reusable Mathematical Infrastructure (`PaperLib/`)

| Module | Contents | Key Declarations |
|:--- |:--- |:--- |
| [SignCube.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SignCube.lean) | $\{\pm 1\}^\iota$ hyperplane, essential, and skew covers, affine equivalence to $\{0, 1\}^\iota$, Linial–Radhakrishnan bounds, $n/2$ skew-cover bound, Bang $\ell_\infty$ plank corollary | `SignCube.vertex`, `SignCube.IsEssentialCover`, `SignCube.IsSkewCover`, `SignCube.isEssentialCover_iff_booleanCube`, `SignCube.card_rowSupport_le_two_mul`, `SignCube.half_card_le_of_isSkewCover`, `Matrix.exists_linf_le_and_abs_dotProduct_sub_ge` |
| [MagnitudeSpread.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Combinatorics/MagnitudeSpread.lean) | Non-centered Hoeffding inequality, base-10 magnitudes, biased $\{\pm 1\}$ cube product measure, many-magnitudes anti-concentration | `ProbabilityTheory.iIndepFun.measureReal_abs_sum_sub_integral_ge_le_of_mem_Icc`, `Real.HasMagnitude`, `Real.magnitude`, `Real.magnitudeSet`, `ProbabilityTheory.biasedSignCubeMeasure`, `ProbabilityTheory.measureReal_dotProduct_bangSignVec_eq_le_of_mem_Icc` |

### Paper Formalization (`Papers/arxiv_2310_05775/`)

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| [Preliminaries.lean](Papers/arxiv_2310_05775/Preliminaries.lean) | Sections 1–2 (`intro.tex`, `prelim.tex`) | `SignCube.HasAtLeastMagnitudes`, `SignCube.skewCover_card_lower_bound`, `SignCube.skewCover_sum_const_construction`, `SignCube.essentialCover_rowSupport_card_le`, `ProbabilityTheory.manyMagnitudes_antiConcentration`, `Matrix.bang_lemma_signCube`, `Matrix.bang_cor_linf_one_third`, `ProbabilityTheory.hoeffding_fin_sum` |
| [MatrixDecomposition.lean](Papers/arxiv_2310_05775/MatrixDecomposition.lean) | Section 3 (`prop:decomposition`), Section 5 (`decompose.tex`) | `SignCube.HasStructuredDecomposition`, `SignCube.exists_structuredDecomposition_of_rowSupport_le`, `SignCube.exists_structuredDecomposition_of_isEssentialCover`, `SignCube.exists_structuredDecomposition_witness` |
| [UncoveredVertex.lean](Papers/arxiv_2310_05775/UncoveredVertex.lean) | Section 3 (`prop:find-vertex`), Section 4 (`find-vertex.tex`) | `SignCube.K₁_ne_univ_of_isEssentialCover`, `SignCube.exists_sign_avoiding_K₁`, `SignCube.bang_plank_prob_vector`, `SignCube.measureReal_avoid_K₂_le`, `SignCube.measureReal_avoid_K₃_le`, `SignCube.exists_not_covered_of_structuredDecomposition`, `SignCube.exists_uncovered_vertex_of_decomposition` |
| [MainTheorem.lean](Papers/arxiv_2310_05775/MainTheorem.lean) | Section 1 (`thm:bound`), Section 3 (`outline.tex`) | `SignCube.essentialCover_card_lower_bound`, `SignCube.fintype_card_essentialCover_lower_bound`, `SignCube.essentialCover_card_lower_bound_of_hyperplane_eq`, `SignCube.essentialCover_lower_bound_linialRadhakrishnan_witness` |
| [Papers/arxiv_2310_05775/](Papers/arxiv_2310_05775/) | Top-level umbrella | Re-exports all paper modules and supporting `PaperLib` modules |

## Building & Auditing

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2310_05775'
lake exe module-system PaperLib Papers
```
