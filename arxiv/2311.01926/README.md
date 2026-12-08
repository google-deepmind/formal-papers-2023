# On Schreier-type Sets, Partitions, and Compositions (`arXiv:2311.01926v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kevin Beanland and Hùng Việt Chu, *On Schreier-type Sets, Partitions, and Compositions* (`arXiv:2311.01926v1`).

## Formalization Notes

1. **Section 2 (`main.tex`, line 429, `arXiv:2311.01926v1`) — Part lower-bound subscript in the strongly sparse counterpart of Lemma 2.2 (Equation (2.1))**:
   - **Source statement**: In Section 2, when adapting Lemma 2.2 (Equation (2.1), $|\mathcal{F}_{n,\ell,k+1,\ell k+q}| = |\mathcal{E}_{n,\ell+1,k,q-1}|$) to the strongly sparse setting, the source writes
     $$|\mathcal{F}^s_{n,\ell,k+1,\ell k+q}| = |\mathcal{E}^d_{n,\ell,k,q}|,$$
     with lower-bound subscript $\ell$ rather than $\ell + 1$ on $\mathcal{E}^d$.
   - **Note**: Because the bijection $\mathcal{S}(F) = \mathcal{R}(\mathcal{D}(F) + \ell)$ adds $\ell$ to consecutive differences $d_i \ge 1$ of a strongly sparse set $F$, each part of the resulting partition $\mathcal{S}(F)$ is at least $\ell + 1$, not merely $\ell$. At $(\ell, n, k, q) = (1, 4, 2, 2)$, $\mathcal{F}^s_{4,1,3,4}$ is empty (any 3-element subset of $\{1,\dots,5\}$ with minimum $4$ and maximum $5$ is impossible), whereas $\mathcal{E}^d_{4,1,2,2}$ contains the distinct partition $4 = 1 + 3$ (whose parts are at least $1$ and differ by $2$). With the repaired lower bound $\ell + 1 = 2$, $\mathcal{E}^d_{4,2,2,2}$ is empty, matching $|\mathcal{F}^s_{4,1,3,4}| = 0$.
   - **Lean counterexample & amended theorem**:
     - Counterexample: `Papers.arxiv_2311_01926.erratum_section2_subscript_counterexample` in [`StronglySparsePartitions.lean`](Papers/arxiv_2311_01926/StronglySparsePartitions.lean), proving `(auxStronglySparseBoundaryCardMinFinset 4 1 3 4).card = 0`, `1 ≤ (distinctPartitionsPartsGeDiff 4 1 2 2).card`, and `(distinctPartitionsPartsGeDiff 4 2 2 2).card = 0`.
     - Amended statement: `Papers.arxiv_2311_01926.card_auxStronglySparseBoundaryCardMinFinset` in [`StronglySparsePartitions.lean`](Papers/arxiv_2311_01926/StronglySparsePartitions.lean), proving $|\mathcal{F}^s_{n,\ell,k+1,\ell k+q}| = |\mathcal{E}^d_{n,\ell+1,k,q}|$ for all $k \ge 2$ and $q \ge 1$.

## Source & Attribution

- **Title**: *On Schreier-type Sets, Partitions, and Compositions*
- **Authors**: Kevin Beanland, Hung Viet Chu
- **Source**: <https://arxiv.org/abs/2311.01926> (`arXiv:2311.01926v1`)
- **Copyright**: Copyright © 2023 Kevin Beanland, Hung Viet Chu (retained under CC BY 4.0)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided without warranties as set forth in Section 5 of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: The Lean 4 formalization modules and accompanying documentation (`README.md`) are an AI-generated formalization adapted from `arXiv:2311.01926v1`, translating and formalizing the mathematical definitions, statements, and proofs in Lean 4; no endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, propositions, lemmas, claims, theorems, corollaries, and remarks in **Sections 1–3** of `arXiv:2311.01926v1` (Section 4 is an appendix of initial-value numerical tables, Tables 1–6, which are omitted):

- **Canonical carriers**: Built directly on Mathlib's `Finset ℕ`, `Nat.Partition`, `Nat.Partition.restricted`, `Nat.Partition.distincts`, `Composition`, and formal power series `ℤ⟦X⟧` (`PowerSeries`), together with `Finset.IsSchreier` from `PaperLib`.

## Module Guide

| Paper Section & Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1: Definitions & families ($\mathcal{F}_{n,m}$, $\mathcal{F}_n$, $\mathcal{A}_{n,\ell}$, $\mathcal{A}^s_{n,\ell}$, $\mathcal{E}_{n,\ell}$, $\mathcal{E}^d_{n,\ell}$, $\mathcal{G}_{n,\ell}$, $\mathcal{H}_{n,\ell}$, $\mathcal{B}_{n,\ell}$, $\mathcal{B}_{n,\ell,m}$, $\mathcal{F}_{n,\ell}$, $\mathcal{F}^s_{n,\ell}$) | [`Papers/arxiv_2311_01926/Defs.lean`](Papers/arxiv_2311_01926/Defs.lean) | `IsSparse`, `IsStronglySparse`, `IsStrongSchreier`, `consecutiveDiffs`, `diffMultiset`, `prefixSums`, `schreierSparseMaxMinFinset`, `schreierSparseMaxFinset`, `strongSchreierSparseFinset`, `strongSchreierStronglySparseFinset`, `partitionsPartsGe`, `distinctPartitionsPartsGe`, `partitionsAvoidIcc`, `partitionsAvoidIccAndLargeEven`, `strongSchreierFinset`, `strongSchreierCardFinset`, `auxSparseBoundaryFinset`, `auxStronglySparseBoundaryFinset` |
| Section 1: Proposition 1.2 ($|\mathcal{F}_{n,m+1}| = p(n-1, m)$) & Corollary 1.3 ($|\mathcal{F}_n| = p(n-1)$) | [`Papers/arxiv_2311_01926/IntroPartitions.lean`](Papers/arxiv_2311_01926/IntroPartitions.lean) | `schreierSparseMaxMinEquivPartitionsExactParts`, `card_schreierSparseMaxMinFinset`, `card_schreierSparseMaxFinset` |
| Section 2: Lemma 2.2, Corollaries 2.3–2.4, Claim 2.5, & Theorem 1.6 Identity (1.3) ($|\mathcal{A}_{n,\ell}| = \sum_{i=0}^{n-1} |\mathcal{E}_{i,\ell+1}|$) | [`Papers/arxiv_2311_01926/StrongSchreierPartitions.lean`](Papers/arxiv_2311_01926/StrongSchreierPartitions.lean) | `auxSparseBoundaryCardMinEquivPartitionsPartsGeDiff`, `card_auxSparseBoundaryCardMinFinset`, `card_partitionsPartsGeExact_eq_card_auxSparseBoundaryCardFinset`, `card_partitionsPartsGe_eq_card_auxSparseBoundaryFinset_add_one`, `claim_equalTopTwoDiffs_iff_not_isSparse_erase_succ`, `card_strongSchreierSparseFinset` |
| Section 2: Strongly sparse Lemma 2.2 counterpart, Corollaries 2.3–2.4, Claim 2.5, & Theorem 1.6 Identity (1.4) ($|\mathcal{A}^s_{n,\ell}| = \sum_{i=0}^{n-1} |\mathcal{E}^d_{i,\ell+1}|$) | [`Papers/arxiv_2311_01926/StronglySparsePartitions.lean`](Papers/arxiv_2311_01926/StronglySparsePartitions.lean) | `auxStronglySparseBoundaryCardMinEquivDistinctPartitionsPartsGeDiff`, `card_auxStronglySparseBoundaryCardMinFinset`, `card_distinctPartitionsPartsGeExact_eq_card_auxStronglySparseBoundaryCardFinset`, `card_distinctPartitionsPartsGe_eq_card_auxStronglySparseBoundaryFinset_add_one`, `claim_unitTopTwoDiffStep_iff_not_isStronglySparse_erase_succ`, `card_strongSchreierStronglySparseFinset`, `erratum_section2_subscript_counterexample` |
| Section 1 & Section 2: Theorem 1.7 Identities (1.5)–(1.6) ($|\mathcal{A}_{n,\ell}| = |\mathcal{G}_{n-1,\ell}|$, $|\mathcal{A}^s_{n,\ell}| = |\mathcal{H}_{n-1,\ell}|$) & Remark 1.8 | [`Papers/arxiv_2311_01926/GeneratingFunctions.lean`](Papers/arxiv_2311_01926/GeneratingFunctions.lean) | `card_strongSchreierSparseFinset_eq_card_partitionsAvoidIcc`, `powerSeriesMk_card_distinctPartitionsPartsGe_eq_restricted`, `card_strongSchreierStronglySparseFinset_eq_card_partitionsAvoidIccAndLargeEven`, `card_partitionsAvoidIcc_one`, `partitionsAvoidIccAndLargeEvenOneEquivAtMostOneEven`, `card_partitionsAvoidIccAndLargeEven_one_eq_card_partitionsAtMostOneEven` |
| Section 3: Theorem 1.9 ($|\mathcal{B}_{n,\ell,m}| = c(n+\ell, \ell+1, m)$ and $|\mathcal{B}_{n,\ell}| = c(n+\ell, \ell+1)$) | [`Papers/arxiv_2311_01926/Compositions.lean`](Papers/arxiv_2311_01926/Compositions.lean) | `compositionsPartsGeCardEquiv`, `card_compositionsPartsGeCard`, `card_strongSchreierCardFinset`, `card_strongSchreierFinset` |
| Top-level export module | [`Papers/arxiv_2311_01926/`](Papers/arxiv_2311_01926/) | Re-exports all modules above inside `namespace Papers.arxiv_2311_01926` |

See `## Formalization Notes` for a minor subscript discrepancy noted in Section 2 of `arXiv:2311.01926v1`.
