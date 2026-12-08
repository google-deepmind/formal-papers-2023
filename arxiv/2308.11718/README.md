# Products of $p$-Adic Valuation Trees

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (under standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) of Dillon Snyder's paper *Products of $p$-Adic Valuation Trees* (`arXiv:2308.11718v1`). All compiled definitions, lemmas, propositions, theorems, corollaries, remarks, and worked tree examples from Sections 2–6 are formalized without external axioms or open-conjecture hypotheses.

## Formalization Notes

The following three statement/arithmetic discrepancies were identified while formalizing Dillon Snyder, *Products of $p$-Adic Valuation Trees* (`arXiv:2308.11718v1`, `Products_of_p-Adic_Valuation_Trees.tex`). Each item includes the exact source location, a compiling Lean counterexample on canonical carriers, and the amended statement proved in the formalization.

### 1. Theorem 4.3(iii): Initial Splitting Range at $r = 0$

- **Source location**: `Products_of_p-Adic_Valuation_Trees.tex`, Theorem 4.3(iii), line 443 (`arXiv:2308.11718v1`).
- **Note**: The theorem states that when $0 \le k \le \max\{r - 1, 0\}$, a non-terminating node at the $k$-th level splits into $p - 1$ terminating nodes and one non-terminating node, and that at the $r$-th level it splits into $p - 2$ terminating nodes and two non-terminating nodes. When $r = 0$ (distinct $p$-adic integer roots differing already modulo $p$), $\max\{r - 1, 0\} = 0$, so level $k = 0$ falls into both clauses simultaneously and cannot have both $p - 1$ and $p - 2$ terminating children. As reflected in the proof (*"First, let us consider when $0 \le k \le r - 1$."*), the intended initial splitting range is $0 \le k < r$.
- **Compiling Lean counterexamples** (`Papers.arxiv_2308_11718` in `TwoLinearTrees.lean`):
  - `erratum_quadProd_max_r_sub_one_counterexample_two`: at $p = 2$ for $f(n) = n(n + 1)$, both roots $0$ and $-1$ lie in $\mathbb{Z}_2$ with $r = \nu_2(0 - (-1)) = 0$, so $0 \le \max\{r - 1, 0\}$ holds at $k = 0$, yet level $1$ has $0 \neq 2 - 1$ terminating children.
  - `erratum_quadProd_max_r_sub_one_counterexample_three`: at $p = 3$ for $f(n) = n(n - 1)$, both roots $0$ and $1$ lie in $\mathbb{Z}_3$ with $r = \nu_3(0 - 1) = 0$, yet level $1$ has $1 = 3 - 2 \neq 3 - 1$ terminating child.
- **Formalized statement**: `quadProd_tree_of_distinct_padicInt_roots` and `quadProd_tree_classification` (`TwoLinearTrees.lean`) state the initial regime over $0 \le k < r$.

### 2. Example 5.5: Expanded Linear Coefficient

- **Source location**: `Products_of_p-Adic_Valuation_Trees.tex`, Example 5.5, lines 699, 703, and Figure 5.2 caption line 713 (`arXiv:2308.11718v1`).
- **Note**: The example writes $\frac{3}{5}(n + 6)(2n - 5)(3n - 4) = \frac{18}{5} n^3 + \frac{39}{5} n^2 - \frac{352}{5} n + 72$. Expanding the factored product gives $\frac{3}{5}(6n^3 + 13n^2 - 118n + 120) = \frac{18}{5} n^3 + \frac{39}{5} n^2 - \frac{354}{5} n + 72$, so the linear coefficient is $-\frac{354}{5}$ rather than $-\frac{352}{5}$. (Figure 5.2 depicts the tree of the factored polynomial $\frac{3}{5}(n + 6)(2n - 5)(3n - 4)$.)
- **Compiling Lean counterexample** (`Papers.arxiv_2308_11718` in `LinearProdExamples.lean`):
  - `erratum_example_5_5_linear_coeff`: proves `ex55Poly ≠ misprinted` and shows that at $n = 1$ the misprinted polynomial evaluates to $13$ with $\nu_3(13) = 0$, whereas the true polynomial evaluates to $\frac{63}{5}$ with $\nu_3(\frac{63}{5}) = 2$.
- **Formalized statement**: `ex55_poly_eq` (`LinearProdExamples.lean`).

### 3. Example 6.3: Level-4 Node $2^4 n + 2^2 + 1$ vs. $2^4 n + 2^3 + 2^2 + 1$

- **Source location**: `Products_of_p-Adic_Valuation_Trees.tex`, Example 6.3, line 805 (`arXiv:2308.11718v1`).
- **Note**: The prose lists the level-$4$ node $2^4 n + 2^2 + 1$ (residue $5$) as terminating with $2$-adic valuation $4$. As shown in Figure 6.3 (lines 813–814), the residue-$5$ child splits into `*` (it lies along the infinite branch for $\sqrt{-7} \equiv 5 \pmod{16}$), while the terminating level-$4$ node with valuation $4$ is $2^4 n + 2^3 + 2^2 + 1$ (residue $13$).
- **Compiling Lean counterexample** (`Papers.arxiv_2308_11718` in `HigherDegreeExamples.lean`):
  - `erratum_example_6_3_node_five_nonterminating`: proves `5 ∈ nonTerminatingTreeNodes S 2 4`, evaluates $\nu_2(f(5)) = 5 \neq 6 = \nu_2(f(21))$, and proves `13 ∈ terminatingTreeNodes S 2 4` with valuation $4$.
- **Verified level-4 decomposition**: `ex63_tree_levels_0_to_4` (`HigherDegreeExamples.lean`).

## Source & Attribution

- **Title**: *Products of $p$-Adic Valuation Trees*
- **Author(s)**: Dillon Snyder
- **Copyright**: Copyright © 2023 Dillon Snyder (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11718 (`arXiv:2308.11718v1`, submitted 2023-08-22); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

The formalization sits inside `namespace Papers.arxiv_2308_11718` and builds directly on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers for $p$-adic numbers (`ℚ_[p]`), $p$-adic integers (`ℤ_[p]`), rational and integer $p$-adic valuations (`padicValRat`, `padicValInt`), Hensel's lemma (`hensels_lemma`), and base-$p$ digit expansions (`PadicInt.digit`, `PadicInt.appr`).

All results are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Three minor discrepancies in the source preprint are documented and repaired with explicit Lean counterexamples in `## Formalization Notes`.

## Module Map

| Source section | Lean module | Key formalized results |
|:--- |:--- |:--- |
| Umbrella export | [Papers/arxiv_2308_11718/](Papers/arxiv_2308_11718/) | Re-exports all nine modules of the formalization |
| Section 2.1 (Valuations & series) | [Background.lean](Papers/arxiv_2308_11718/Background.lean) | Extended valuation `ratExtVal`, $p$-adic absolute value & completion (`padic_completion_properties`), base-$p$ digit & Laurent series (`padicInt_digitSeries_and_congruences`, `existsUnique_padic_laurentSeries`) |
| Section 2.2 (Sequence valuation trees) | [ValuationTrees.lean](Papers/arxiv_2308_11718/ValuationTrees.lean) | $\mathbb{N}$-indexed valuation trees (`nodeTerms`, `digitPrefix`, `treeNodes`, `terminatingTreeNodes`, `nonTerminatingTreeNodes`, `IsTerminatingNode`, `IsNonTerminatingNode`, `IsInfiniteTree`, `IsInfiniteBranch`), König's lemma (`isInfiniteTree_iff_exists_isInfiniteBranch`), branch–$\mathbb{Z}_p$ bijection (`existsUnique_padicInt_appr_eq_of_branch`) |
| Section 2.2 (Polynomial trees & examples) | [PolynomialTrees.lean](Papers/arxiv_2308_11718/PolynomialTrees.lean) | Polynomial sequence `polySeq`, Almodovar et al. branch–root correspondence (`existsUnique_padicInt_root_of_isInfiniteBranch`, `isInfiniteBranch_appr_of_aeval_eq_zero`, `isInfiniteTree_polySeq_iff_exists_padicInt_root`), closed-form periodicity (`exists_periodic_ratExtVal_of_forall_aeval_ne_zero`), Examples 2.6 & 2.9 |
| Section 3 (Linear trees) | [LinearTrees.lean](Papers/arxiv_2308_11718/LinearTrees.lean) | Linear sequence `linearSeq` & polynomial `linearPoly`, modular congruence (`natCast_le_ratExtVal_linearSeq_iff_modEq`), Proposition 3.1 (`linear_node_splitting`, `linear_unique_infiniteBranch`), Example 3.2 (`example_3_2_digits`, `example_3_2_tree`), Remark 3.3 (`linear_tree_of_notMem_padicInt`) |
| Section 4 (General results) | [TwoLinearTrees.lean](Papers/arxiv_2308_11718/TwoLinearTrees.lean) | Lemma 4.1 (`const_mul_linear_tree`), Theorem 4.3 (`quadProd_tree_of_eq_roots`, `quadProd_tree_of_second_notMem_padicInt`, `quadProd_tree_of_distinct_padicInt_roots`, `quadProd_tree_classification`, `const_mul_quadProd_tree`), Theorem 4.3(iii) $r = 0$ counterexamples |
| Section 4 (Worked examples) | [TwoLinearExamples.lean](Papers/arxiv_2308_11718/TwoLinearExamples.lean) | Examples 4.2, 4.4, 4.5, and 4.6 (`example_4_2_*`, `example_4_4_*`, `example_4_5_*`, `example_4_6_*`) |
| Sections 5–6 (Arbitrary products) | [ProductTrees.lean](Papers/arxiv_2308_11718/ProductTrees.lean) | Lemma 5.1 (`linearProd_eq_erase_of_notMem_padicInt`, `linearProd_tree_eq_filter_padicInt`), Theorem 5.2 (`linearProd_node_status`, `linearProd_treeNodes_eq`, `const_mul_linearProd_node_status`), Corollary 5.3 (`linearProdBranchRootEquiv`, `linearProd_ncard_infiniteBranches`), Propositions 6.1 & 6.2 (`intPolyProd_isNonTerminating_of_root`, `seqProd_isTerminatingNode_of_ancestors`, `intPolyProd_isTerminatingNode_of_ancestors`) |
| Section 5 (Worked examples) | [LinearProdExamples.lean](Papers/arxiv_2308_11718/LinearProdExamples.lean) | Examples 5.4 and 5.5 (`ex54_*`, `ex55_*`) and Example 5.5 linear-coefficient counterexample (`erratum_example_5_5_linear_coeff`) |
| Section 6 (Worked examples) | [HigherDegreeExamples.lean](Papers/arxiv_2308_11718/HigherDegreeExamples.lean) | Example 6.3 and level-$4$ node counterexample (`ex63_*`, `erratum_example_6_3_node_five_nonterminating`), Remark 6.4, and Example 6.5 (`ex65_*`) |
