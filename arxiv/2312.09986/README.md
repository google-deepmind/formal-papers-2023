# Computing the $q$-Multiplicity of the Positive Roots of $\mathfrak{sl}_{r+1}(\mathbb{C})$ and Products of Fibonacci Numbers

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kimberly J. Harry, *"Computing the $q$-Multiplicity of the Positive Roots of $\mathfrak{sl}_{r+1}(\mathbb{C})$ and Products of Fibonacci Numbers"* (`arXiv:2312.09986v2`, `ArticleForTypeA_Edit_.tex`), computing Kostant's $q$-analog of weight multiplicity $m_q(\tilde{\alpha}, \mu) = q^{r - h(\mu)}$ for the highest root $\tilde{\alpha}$ and any positive root $\mu$ of $\mathfrak{sl}_{r+1}(\mathbb{C})$, together with the Fibonacci-product cardinality of the Weyl alternation sets $\mathcal{A}(\tilde{\alpha}, \mu)$.

## Source & Attribution

- **Title**: *Computing the $q$-Multiplicity of the Positive Roots of $\mathfrak{sl}_{r+1}(\mathbb{C})$ and Products of Fibonacci Numbers*
- **Author(s)**: Kimberly J. Harry
- **Copyright**: Copyright © 2023 Kimberly J. Harry (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09986 (`arXiv:2312.09986v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

* **Source file formalized**: `ArticleForTypeA_Edit_.tex` (`arXiv:2312.09986v2`, 1,032 compiled lines, zero figure files; 15 core compiled items: 4 definitions, 4 lemmas, 4 propositions, 2 theorems, 1 corollary).
* **Namespace**: All paper-specific definitions, theorems, and counterexamples reside in `namespace Papers.arxiv_2312_09986`.
* **Canonical upstream carriers**:
  * Type $A_r$ rational root system, base, highest root, Weyl group isomorphism $W \simeq S_{r+1}$, Coxeter presentation, and Kostant partition predicates from `TauCeti` (`DynkinType.A`, `RootPairing.weylCoxeterSystem`, `TauCeti.IsKostantPartition`).
  * Generalized $q$-analog of Kostant's partition function `RootPairing.kostantQPartition`, Weyl alternation set `RootPairing.weylAlternationSet`, $q$-multiplicity `RootPairing.kostantQMultiplicity`, and part-count machinery from `PaperLib.LinearAlgebra.RootSystem.KostantQPartition`.
  * Nonconsecutive integer subsets and Fibonacci counts from `PaperLib.Combinatorics.Additive.NonconsecutiveSubset`.

## Formalization Notes

The Lean 4 formalization covers every definition, lemma, proposition, theorem, and corollary in `ArticleForTypeA_Edit_.tex` (`arXiv:2312.09986v2`), with `0` `sorry` placeholders and standard Lean axioms only. Two closely related indexing and boundary discrepancies appear in **Lemma 3.1** and **Lemma 3.2** of `ArticleForTypeA_Edit_.tex` and are formalized via sharp repaired statements in `WeylAlternation.lean` paired with explicit counterexamples in `MainTheorem.lean`:

1. **Off-by-one index shift in Lemma 3.1 (`\label{Sum for r-j}`, `ArticleForTypeA_Edit_.tex:466-480`) and Lemma 3.2 (`\label{bound for r-j}`, `ArticleForTypeA_Edit_.tex:498-509`)**:
   * For $\mu = \alpha_1 + \cdots + \alpha_j$ ($1 \le j \le r - 1$), Lemma 3.1 states that the number of length-$k$ elements $w \in \mathcal{A}(\tilde{\alpha}, \mu)$ containing $s_{j+1}$ in a reduced expression is $\binom{r - j - 2 - k}{k}$, whereas fixing $s_{j+1} \in S \subseteq [j+1, r-1]$ forbids $s_{j+2}$ and leaves a nonconsecutive subset $S \setminus \{j+1\} \subseteq [j+3, r-1]$ of cardinality $k - 1$, yielding $\binom{r - j - 1 - k}{k - 1}$ when $j \le r - 2$ and $k \ge 1$ (and symmetrically $\binom{i - 2 - k}{k - 1}$ for $\mu = \alpha_i + \cdots + \alpha_r$ with $3 \le i \le r$ and $k \ge 1$). In $\mathfrak{sl}_5(\mathbb{C})$ ($r = 4$, $j = 1$, $k = 1$), `Papers.arxiv_2312_09986.erratum_lemma_3_1_counterexample` proves that the true count is `1` rather than $\binom{4 - 1 - 2 - 1}{1} = \binom{0}{1} = 0$.
   * For Lemma 3.2, the paper states that the maximum length of $w \in \mathcal{A}(\tilde{\alpha}, \alpha_1 + \cdots + \alpha_j)$ containing $s_{j+1}$ is $\lfloor (r - j - 2)/2 \rfloor$ (and $\lfloor (i - 3)/2 \rfloor$ for $\mu = \alpha_i + \cdots + \alpha_r$ with $s_{i-1} \in w$). Because selecting $s_{j+1}$ contributes $1$ to $\ell(w)$ while excluding $s_{j+2}$, the true maximum on $1 \le j \le r - 2$ is $\lfloor (r - j)/2 \rfloor = 1 + \lfloor (r - j - 2)/2 \rfloor$ (and $\lfloor (i - 1)/2 \rfloor$ for $3 \le i \le r$). In $\mathfrak{sl}_4(\mathbb{C})$ ($r = 3$, $j = 1$), `Papers.arxiv_2312_09986.erratum_lemma_3_2_counterexample` exhibits $w = s_2 \in \mathcal{A}(\tilde{\alpha}, \alpha_1)$ of length `1 > 0`.

2. **Empty-set boundary cases at $j = r - 1$ and $i = 2$ in Lemmas 3.1 and 3.2**:
   * In `ArticleForTypeA_Edit_.tex`, both Lemma 3.1 and Lemma 3.2 quantify over $1 \le j \le r - 1$ (and symmetrically $2 \le i \le r$). However, when $j = r - 1$ (so $\mu = \alpha_1 + \cdots + \alpha_{r-1}$ and $s_{j+1} = s_r$) or $i = 2$ (so $\mu = \alpha_2 + \cdots + \alpha_r$ and $s_{i-1} = s_1$), no element $w \in \mathcal{A}(\tilde{\alpha}, \mu)$ contains $s_{j+1}$ (resp. $s_{i-1}$) in a reduced expression (`Papers.arxiv_2312_09986.weylAlternationSet_mem_right_eq_empty`, `Papers.arxiv_2312_09986.weylAlternationSet_mem_left_eq_empty`).
   * At $j = r - 1$ (resp. $i = 2$) and $k = 1$, the unshifted upper index $r - j - 2 - k = -2$ (resp. $i - 3 - k = -2$) and even the shifted upper index $r - j - 1 - k = -1$ (resp. $i - 2 - k = -1$) fall below $0$, outside the nonnegative combinatorial domain of $\binom{n}{m}$ (under the algebraic falling-factorial extension $\binom{-1}{0} = 1 \neq 0$, and in Lean an unguarded `Nat.choose` truncates $-1$ to $0$, giving `1`), whereas the filtered set has cardinality `0` for all $k \in \mathbb{N}$. Likewise in Lemma 3.2, the filtered subset over which the maximum is written is empty (`∅`) and has no maximum (while $\lfloor (r - j - 2)/2 \rfloor = \lfloor -1/2 \rfloor = -1$ and $\lfloor (i - 3)/2 \rfloor = \lfloor -1/2 \rfloor = -1$). `WeylAlternation.lean` therefore includes the explicit boundary branch `if j = r - 1 ∨ k = 0 then 0 else ...` (resp. `if i = 2 ∨ k = 0 then 0 else ...`) in `card_weylAlternationSet_length_mem_right` / `_left`, restricts the non-empty maximum statements `max_length_weylAlternationSet_mem_right` / `_left` to `1 ≤ j ≤ r - 2` / `3 ≤ i ≤ r`, and `MainTheorem.lean` proves all four $\mathfrak{sl}_3(\mathbb{C})$ ($r = 2$) boundary theorems: `erratum_lemma_3_1_boundary_counterexample_right`, `erratum_lemma_3_1_boundary_counterexample_left`, `erratum_lemma_3_2_boundary_counterexample_right`, and `erratum_lemma_3_2_boundary_counterexample_left`.

3. **Reduced-word membership and downstream invariance**:
   * `WeylSubsetAction.lean` formalizes simple-reflection membership $s_m \in w$ via `IsReducedWordTypeA` and `containsSimpleReflTypeA` using `TauCeti.weylCoxeterSystem`, proving invariance across all reduced words (`containsSimpleReflTypeA_iff_forall_reducedWord`) and exact equivalence $x \in S$ for $w = w_S$ (`containsSimpleReflTypeA_weylProdOfSubset_iff`).
   * All downstream results — Propositions 3.5, 3.6, and 3.7, and Theorem 4.1 (`qWeightMultiplicity_typeAHighestRoot_typeAPosRoot`) together with its classical $q = 1$ specialization (`weightMultiplicity_typeAHighestRoot_typeAPosRoot`) — hold verbatim using the repaired Lemma 3.1 and Lemma 3.2 bounds.

## Section-to-Module Map

| Source item (`ArticleForTypeA_Edit_.tex`) | Lean declaration(s) | Module |
|---|---|---|
| §1 Definition (`L204-210`): Weyl alternation set $\mathcal{A}(\lambda, \mu)$ | `weylAlternationSet`, `mem_weylAlternationSet_iff` | `Defs.lean` |
| §1 Definition (`L218-228`): $q$-analog $\wp_q(\xi)$ & $m_q(\lambda, \mu)$ | `qKostantPartition`, `qWeightMultiplicity`, `qWeightMultiplicity_eq_sum_weylAlternationSet` | `Defs.lean` |
| §2 Theorem 2.1 (`L323-329`): characterization of $\mathcal{A}(\tilde{\alpha}, \mu)$ | `mem_weylAlternationSet_iff_exists_nonconsecutive`, `weylProdOfSubset`, `containsSimpleReflTypeA_weylProdOfSubset_iff` | `WeylSubsetAction.lean`, `WeylAlternation.lean` |
| §2 Definition 2.2 (`L394-396`): Fibonacci numbers $F_n$ | `Nat.fib` (`Mathlib`) | `Nonconsecutive.lean` |
| §2 Proposition 2.3 (`L401-404`): nonconsecutive subsets of $[n]$ equal $F_{n+2}$ | `card_nonconsecutiveSubsets`, `card_nonconsecutiveIcc` | `Nonconsecutive.lean` |
| §2 Lemma 2.4 (`L422-425`): $k$-element nonconsecutive subsets | `card_nonconsecutiveSubsetsOfCard`, `card_nonconsecutiveIccOfCard`, `card_nonconsecutiveIccOfCard_{mem,not_mem}_{left,right}` | `Nonconsecutive.lean` |
| §2 Corollary 2.5 (`L433-438`): $\|\mathcal{A}(\tilde{\alpha}, \mu)\| = F_i F_{r-j+1}$ | `card_weylAlternationSet` | `WeylAlternation.lean` |
| §3 Lemma 3.1 (`L466-480`, repaired): length-stratified alternation counts | `card_weylAlternationSet_length_{mem,not_mem}_{right,left}`, `erratum_lemma_3_1_*` | `WeylAlternation.lean`, `MainTheorem.lean` |
| §3 Lemma 3.2 (`L498-509`, repaired): maximum length & empty boundaries | `max_length_weylAlternationSet_{mem,not_mem}_{right,left}`, `weylAlternationSet_mem_{right,left}_eq_empty`, `erratum_lemma_3_2_*` | `WeylAlternation.lean`, `MainTheorem.lean` |
| §3 Definition 3.3 (`L531-533`): root-cone height $h(\xi)$ | `rootConeHeight`, `rootConeHeight_typeAPosRoot` | `Defs.lean`, `QKostantPartition.lean` |
| §3 Lemma 3.4 (`L536-538`): $\wp_q(\alpha_i + \cdots + \alpha_j) = q(1+q)^{j-i}$ & reindexing | `qKostantPartition_typeAPosRoot_eq`, `qKostantPartition_reindex_eq` | `QKostantPartition.lean` |
| §3 Proposition 3.5 (`L568-572`): case $\mu = \alpha_1 + \cdots + \alpha_r$ | `qKostantPartition_weylDotAction_full` | `QKostantWeylAction.lean` |
| §3 Proposition 3.6 (`L585-614`): cases $\mu = \alpha_1 + \cdots + \alpha_j$ ($1 \le j \le r-1$) and $\mu = \alpha_i + \cdots + \alpha_r$ ($2 \le i \le r$) | `qKostantPartition_weylDotAction_right`, `qKostantPartition_weylDotAction_left` | `QKostantWeylAction.lean` |
| §3 Proposition 3.7 (`L685-697`): interior case $2 \le i \le j \le r-1$ | `qKostantPartition_weylDotAction_interior`, `alt_choose_q_pow_sum_eq_geom_sum` | `QKostantWeylAction.lean` |
| §4 Theorem 4.1 (`L786-791`): $m_q(\tilde{\alpha}, \mu) = q^{r - h(\mu)}$ & $q=1$ specialization | `qWeightMultiplicity_typeAHighestRoot_typeAPosRoot`, `weightMultiplicity_typeAHighestRoot_typeAPosRoot` | `MainTheorem.lean` |

## File Inventory

* [`Papers/arxiv_2312_09986/`](Papers/arxiv_2312_09986/) — root umbrella module re-exporting the package.
* [`Defs.lean`](Papers/arxiv_2312_09986/Defs.lean) — `qKostantPartition`, `weylAlternationSet`, `qWeightMultiplicity`, and `rootConeHeight`.
* [`Nonconsecutive.lean`](Papers/arxiv_2312_09986/Nonconsecutive.lean) — nonconsecutive subset combinatorics and binomial/Fibonacci counts.
* [`TypeARoots.lean`](Papers/arxiv_2312_09986/TypeARoots.lean) — Type $A_r$ root system, standard basis weights, Weyl group permutation action, and dot-action expansion.
* [`WeylSubsetAction.lean`](Papers/arxiv_2312_09986/WeylSubsetAction.lean) — nonconsecutive simple-reflection products $w_S$, reduced-word characterization `IsReducedWordTypeA` / `containsSimpleReflTypeA`, Coxeter length, and Weyl-dot-action coordinates.
* [`WeylAlternation.lean`](Papers/arxiv_2312_09986/WeylAlternation.lean) — Theorem 2.1, Corollary 2.5, and repaired Lemmas 3.1 and 3.2 (including $j = r - 1$ and $i = 2$ empty-set boundary theorems).
* [`QKostantPartition.lean`](Papers/arxiv_2312_09986/QKostantPartition.lean) — height evaluation, disjoint-support factorization, and Lemma 3.4.
* [`QKostantWeylAction.lean`](Papers/arxiv_2312_09986/QKostantWeylAction.lean) — Propositions 3.5, 3.6, and 3.7 and alternating binomial polynomial sum identity.
* [`MainTheorem.lean`](Papers/arxiv_2312_09986/MainTheorem.lean) — Theorem 4.1, classical $q = 1$ multiplicity `1`, and Lemma 3.1/3.2 counterexamples.
* [`formalization.yaml`](formalization.yaml) — machine-readable formalization metadata (`v0.4`).

## Verification

* **Build**: `lake build`
* **Linters & axiom audit**: `lake exe runLinter --no-build`
* **Module system**: `lake env .lake/build/bin/module-system 'Papers.arxiv_2312_09986'`
