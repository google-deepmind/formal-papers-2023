# Normalized Laplacian Eigenvalues of Hypergraphs

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Leyou Xu and Bo Zhou
- **Source**: *Normalized Laplacian eigenvalues of hypergraphs*, `arXiv:2303.13145v3`
  (`main.tex`;
  *Graphs and Combinatorics*, DOI `10.1007/s00373-024-02815-3`)
- **Lean umbrella**: `Papers.arxiv_2303_13145`
  ([Papers/arxiv_2303_13145/](Papers/arxiv_2303_13145/))

## Source & Attribution

- **Title**: *Normalized Laplacian eigenvalues of hypergraphs*
- **Author(s)**: Leyou Xu, Bo Zhou
- **Copyright**: Copyright © 2025 Leyou Xu, Bo Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.13145 (`arXiv:2303.13145v3`); arXiv math.CO (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Overview

This formalization covers all compiled definitions, theorems, lemmas, corollaries, and explicit
hypergraph examples across Sections 1–6 of `main.tex`
(`arXiv:2303.13145v3`), strictly up to `\end{document}` (excluding the uncompiled draft notes
after `\end{document}`). All results are proved under standard Lean axioms with zero `sorry`
and zero external postulates, modeled on canonical `Hypergraph V` (`PaperLib`), finite real
matrices (`Matrix V V ℝ`), `EuclideanSpace ℝ V`, and `Hypergraph.primalGraph`.

## Formalization Notes

Three points regarding `main.tex` (`arXiv:2303.13145v3`) and its earlier `v1`/published-version
errata acknowledged in Section 5 are documented and formalized with explicit witnesses:

1. **Historical `(k - 1)` factor erratum in the quadratic Cheeger lower bound (Section 5 —
   Theorem 5.1 and Lemma 5.2, `arXiv:2303.13145v3`)**:
   - In `arXiv:2303.13145v3`, Theorem 5.1 and Lemma 5.2 already state the corrected quadratic lower
     bound `h^2(H) / (2(k - 1)^2) ≤ 1 - √(1 - h^2(H) / (k - 1)^2) ≤ λ_{n-1}(H)`, and the
     authors explicitly note that losing a factor `k - 1` in estimating
     `\sum_{\{u, v\} \subseteq V(H)} e_{uv} (y_u + y_v)^2` in early/published versions led to the
     un-squared denominator `2(k - 1)` (`λ_{n-1}(H) ≥ h^2(H) / (2(k - 1))`).
   - **Formalization of v3 Theorem 5.1 and Lemma 5.2**:
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheegerConst_sq_div_le_normLapEig₁_sub_one`,
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheegerConst_sq_div_le_one_sub_sqrt`,
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheeger_inequality`,
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheeger_inequality_of_isConnected`, and
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheeger_inequality_chain_of_isConnected`
     faithfully formalize Theorem 5.1 and Lemma 5.2 of `arXiv:2303.13145v3`.
   - **Witness to the historical v1/published-version formula**:
     `Papers.arxiv_2303_13145.Hypergraph.cheeger_lower_bound_paper_counterexample_k8` in
     [CheegerInequality.lean](Papers/arxiv_2303_13145/CheegerInequality.lean) exhibits the connected `8`-uniform hypergraph
     `K_9^8` (`Papers.arxiv_2303_13145.Hypergraph.completeMinusOneFin 8`, satisfying `NoIsolated`
     and `V = Set.univ`), proving `h(K_9^8) = 35 / 8` and
     `λ_8(K_9^8) = 9 / 8 < (35 / 8)^2 / (2 * (8 - 1)) = 175 / 128`, illustrating why the
     early/published-version denominator `2(k - 1)` acknowledged in `arXiv:2303.13145v3` fails
     for `k = 8`.

2. **Witness to the historical `v1` Cheeger comparison remark (removed in `arXiv:2303.13145v3`)**:
   - In `arXiv:2303.13145v1` (though removed in `arXiv:2303.13145v3`), a prose remark after
     Theorem 5.1 asserted that `h^2(H) / (2(k - 1)) ≤ 1 - √(1 - h^2(H) / (k - 1)^2)` holds if and
     only if `h^2(H) ≥ 4(k - 2)`. Rearranging and squaring requires the nonnegativity guard
     `h^2 ≤ 2(k - 1)`; when `h^2 > 2(k - 1)`, the left-hand side exceeds `1` while
     `1 - √(1 - h^2 / (k - 1)^2) ≤ 1`.
   - **Witness and exact equivalence**:
     `Papers.arxiv_2303_13145.Hypergraph.cheeger_comparison_remark_counterexample_k12` in
     [CheegerInequality.lean](Papers/arxiv_2303_13145/CheegerInequality.lean) exhibits `K_{13}^{12}`
     (`Papers.arxiv_2303_13145.Hypergraph.completeMinusOneFin 12`), where `h(K_{13}^{12}) = 77 / 12`,
     `1 - h^2 / 11^2 > 0`, and `h^2 ≥ 4(12 - 2) = 40`, yet
     `h^2 / 22 = 539 / 288 > 1 ≥ 1 - √(1 - h^2 / 11^2)`. Moreover,
     `Papers.arxiv_2303_13145.Hypergraph.cheeger_comparison_iff` and
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.cheeger_comparison_iff_of_cheegerConst` prove
     that for `2 ≤ k` and `0 < h ≤ k - 1`,
     `h^2 / (2(k - 1)) ≤ 1 - √(1 - h^2 / (k - 1)^2)` holds if and only if
     `k = 2` or `(k = 3 ∧ h = 2)`.

3. **Isolated hyperedge components in the edge-deletion interlacing proof (Section 4 — proof of
   Theorem 4.1, `arXiv:2303.13145v3`)**:
   - The statement of Theorem 4.1 holds without modification. Its proof reduces to
     `|E(H)| ≥ 2` and then selects `e = {v_1, ..., v_k}` with `d_H(v_1) ≥ 2`, which need
     not hold when `e` forms a single-edge connected component disjoint from all other edges.
   - **Witness and complete proof**:
     `Papers.arxiv_2303_13145.Hypergraph.exists_two_edge_noIsolated_isolated_edge_component` in
     [Interlacing.lean](Papers/arxiv_2303_13145/Interlacing.lean) exhibits the `2`-uniform hypergraph on `Fin 4` with edges
     `{0, 1}` and `{2, 3}`, having no isolated vertices and `2` edges while every vertex of
     `{0, 1}` has degree `1`.
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.deleteEdge_normLapEig₁_le_normLapEigInt` and
     `Papers.arxiv_2303_13145.Hypergraph.IsUniform.normLapEig_deleteEdge_interlacing` close the
     branch `∀ v ∈ e, d_H(v) ≤ 1` directly and prove Theorem 4.1
     unconditionally.

## Section-to-Module Map

| Source section | Lean module | Main formalized content |
| :--- | :--- | :--- |
| Sections 1–2, 4 (defs) | [Defs.lean](Papers/arxiv_2303_13145/Defs.lean) | Standing conditions (`HasCardGeTwoEdges`, `NoIsolated`), co-degrees, volumes, `cutMul`, boundaries, `cheegerConst`, `A(H)`, `B(H)`, `D(H)`, `L(H)`, `ℒ(H)`, `modWeight`, `normLapEig₀`/`normLapEig₁`/`normLapEigInt`, `rayleighH`, `modRayleighH` |
| Sections 1–2, 4, 6 | [Basic.lean](Papers/arxiv_2303_13145/Basic.lean) | Co-degree/volume/cut identities, congruence factorizations, eigenvalue monotonicity, quadratic-form bridges, eq. (2) |
| Section 2 | [SpectralCharacterization.lean](Papers/arxiv_2303_13145/SpectralCharacterization.lean) | Positive semidefiniteness of `ℒ(H)`, zero-eigenvalue multiplicity = `componentCount` (Theorem 2.1), trace `n / (n - 1)` bounds, Courant–Fischer variational characterizations, Lemma 2.1 |
| Section 3 & `K_4^3`/`R_{4,3}` | [EigenvalueBounds.lean](Papers/arxiv_2303_13145/EigenvalueBounds.lean) | Cut (Theorem 3.1), max-degree (Corollary 3.1), and independence-number (Corollary 3.2) lower bounds for `λ₁`; upper bounds `λ₁ ≤ 2` and `λ₁ ≤ k / (k - 1)` with equality criteria (Theorem 3.2); explicit spectra of `K_4^3` and `R_{4,3}`; non-adjacency (Theorem 3.3) and diameter (Theorem 3.4) lower bounds for `λ_{n-1}` |
| Section 4 | [Interlacing.lean](Papers/arxiv_2303_13145/Interlacing.lean) | Unconditional `k / (k - 1)` upper bound with possible isolated vertices; edge-deletion interlacing `λ_{i+k-1}(H) ≤ λ_i(H - e) ≤ λ_{i-k+1}(H)` (Theorem 4.1); `Fin 4` isolated-edge witness |
| Section 5 | [CheegerInequality.lean](Papers/arxiv_2303_13145/CheegerInequality.lean) | Upper Cheeger bound `λ_{n-1}(H) ≤ (2/(k - 1)) h(H)` (Lemma 5.1); level-set coarea inequality (eq. (8)); eigenvector truncation; lower Cheeger bounds (`h^2 / (2(k - 1)^2)` and `1 - √(...)`, Lemmas 5.2–5.3); Theorem 5.1 (`cheeger_inequality`, `cheeger_inequality_of_isConnected`, `cheeger_inequality_chain_of_isConnected`); `K_{k+1}^k` family and `K_9^8`, `K_{13}^{12}` witnesses to historical v1/published-version formulas |
| Section 6 | [Discrepancy.lean](Papers/arxiv_2303_13145/Discrepancy.lean) | Spectral gap `normLapSpectralGap`; Chung-type discrepancy inequality (Theorem 6.1) for connected and disconnected uniform hypergraphs; independence-number upper bound (Corollary 6.1); exact equality on `K_4^3` |

## Building and Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2303_13145
```
