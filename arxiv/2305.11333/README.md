# Sequences with Increasing Subsequence

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Łukasz Mazurkiewicz and Szymon Żeberski, *Sequences with increasing
subsequence* (`arXiv:2305.11333v1`).

## Source & Attribution

- **Title**: *Sequences with increasing subsequence*
- **Authors**: Łukasz Mazurkiewicz and Szymon Żeberski
- **Copyright**: Copyright © 2023 Łukasz Mazurkiewicz and Szymon Żeberski (retained under the
  source license).
- **Source**: https://arxiv.org/abs/2305.11333 (`arXiv:2305.11333v1`, submitted 2023-05-18)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`,
  https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2305_11333/` and
  `Papers/arxiv_2305_11333/*.lean`) and this `README.md` file are an AI-generated mathematical
  formalization adapted from the `arXiv:2305.11333v1` preprint. No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Overview & Architecture

Given a countable carrier $X$ and a binary relation $R \subseteq X \times X$, the paper studies the
descriptive complexity of the set of infinite sequences possessing an $R$-increasing subsequence,
$$L_{(X, R)} = \{y \in X^\omega : (\exists k_0 < k_1 < \dots)(\forall i \in \omega)(y(k_i)\, R\,
y(k_{i+1}))\},$$
generalizing Lusin's classical $\boldsymbol{\Sigma}^1_1$-complete set $L_{(\mathbb{N}_+, \mid)}$ of
divisibility-increasing sequences of positive integers and culminating in a complete
order-theoretic characterization of all countable linear orders $(X, \le_X)$ for which
$L_{(X, \le_X)}$ is $\boldsymbol{\Sigma}^1_1$-complete.

The formalization is organized into three modules inside `namespace Papers.arxiv_2305_11333`:

1. **`Papers/arxiv_2305_11333/Basic.lean`** (Sections 1–2 and Section 3 transfer tools):
   Defines `incSubseqSet R` ($L_{(X, R)}$) and `incSubseqWitnessSet R` ($B_{(X, R)}$); connects
   Definitions 1–3, Fact 1.1, and $\mathrm{IF}_\omega$ directly to `Set.BorelReducible`,
   `Descriptive.IsAnalyticComplete`, `Descriptive.tree ℕ`, and
   `Descriptive.Tree.illFoundedSet ℕ`; proves Facts 2.1–2.5 and Corollary 2.6 across finite
   reflexive relations, equality $\Delta_X$, well-orderings, and $(\mathbb{Z}, <)$ /
   $(\mathbb{Z}, \le)$; resolves Question 1 in Section 2 by proving $L_{(\omega, \Delta_\omega)}$
   is $\boldsymbol{\Sigma}^0_3$-complete ($G_{\delta\sigma}$ and not $F_{\sigma\delta}$); and
   establishes Theorem 3.1 and Corollaries 3.2–3.3.
2. **`Papers/arxiv_2305_11333/SequenceOrders.lean`** (Theorem 1.2 and Theorems 3.4–3.7):
   Constructs the prefix-monotone bijection `natEquivListNat : ℕ ≃ List ℕ` and continuous tree-to-
   sequence map `treeToListSeq`; proves $\boldsymbol{\Sigma}^1_1$-completeness of
   $L_{(\omega^{<\omega}, \subseteq)}$ (Theorem 3.4), Lusin's divisibility set
   $L_{(\mathbb{N}_+, \mid)}$ (Theorem 1.2), $L_{(2^{<\omega}, \subseteq)}$ (Theorem 3.5),
   $L_{(\omega^{<\omega}, \le_{\mathrm{RL}})}$ (Theorem 3.6), and $L_{(\mathbb{Q}, \le)}$
   (Theorem 3.7).
3. **`Papers/arxiv_2305_11333/LinearOrders.lean`** (Theorems 3.8–3.9 and Corollary 3.10):
   Formalizes nontrivial order-dense subsets (`HasDenseSubset`) and Cantor's back-and-forth
   equivalence with `Nonempty (ℚ ↪o X)`; proves the Euclidean closure dichotomy on
   $X \subseteq \mathbb{Q} \cap [0, 1]$ (Theorem 3.8); derives the main characterization
   $L_{(X, \le_X)} \text{ is } \boldsymbol{\Sigma}^1_1\text{-complete} \iff
   \mathrm{HasDenseSubset}\ X$ for all countable linear orders (Theorem 3.9); and deduces
   $\boldsymbol{\Sigma}^1_1$-completeness of $L_{(2^{<\omega}, \le_{\mathrm{lex}})}$
   (Corollary 3.10).

## Formalization Notes

None of the theorem statements in `arXiv:2305.11333v1` require mathematical correction. Standard
implicit conventions in three places and Question 1 are handled transparently:

### Fact 1.1 (`\label{analityczny_z_analitycznego}`, `introduction.tex:L20-23`)

The source text writes *"If an analytic set $B$ is Borel reducible to $A$ and $B$ is
$\boldsymbol{\Sigma}^1_1$-complete, then $A$ is $\boldsymbol{\Sigma}^1_1$-complete"* (placing
"analytic set" on $B$, where it is redundant with $\boldsymbol{\Sigma}^1_1$-completeness of $B$,
rather than on the target set $A$, as later stated on line 37: *"Given an analytic set, proving its
analytic completeness..."*). Both the unconditional $\boldsymbol{\Sigma}^1_1$-hardness transfer
(`isAnalyticHard_of_borelReducible`) and the full completeness transfer for analytic targets $A$
(`isAnalyticComplete_of_borelReducible`) are formalized.

### Nontriviality of $\le_X$-Dense Subsets (`HasDenseSubset`, Theorems 3.8–3.9 & Corollary 3.10)

In Mathlib, strict betweenness (`DenselyOrdered Y`) holds vacuously on empty and singleton subsets
of any order (such as $\mathbb{Z}$, for which $L_{(\mathbb{Z}, \le)}$ is Borel by Corollary 2.6).
Matching the paper's invocation of Cantor's isomorphism theorem with $(\mathbb{Q}, \le)$
(`hard.tex:L170`) and its verification on $A = \{x \string^ 1 : x \in 2^{<\omega}\}$
(`hard.tex:L176`), `HasDenseSubset X` requires `Y.Nontrivial ∧ DenselyOrdered Y`.

### Boundary Infimum in the Proof of Theorem 3.8(1) (`\label{charakteryzacja}`, `hard.tex:L108-113`)

For $g = \inf X \in \overline{X} \setminus X$ (e.g. $g = 0$ on $X = \{2^{-m} : m \in \omega\}$),
the helper condition $(\forall a \in X)(a < g \to \dots)$ holds vacuously even for strictly
decreasing sequences. Decomposing $L_{(X, \le_X)} = L_{(X, \Delta_X)} \cup L_{(X, <_X)}$ via
`incSubseqSet_le_eq_union` and pairing the approach condition with $\exists k_0, y_{k_0} < g$
(`strictLimitSet`) yields the stated Borelness of $L_{(X, \le_X)}$ unconditionally for all countable
closures $\overline{X}$ (including both finite closures and $|\overline{X}| = \aleph_0$).

### Question 1 Resolution (`basics.tex:L36-38`)

Question 1 asks whether $L_{(X, \Delta_X)}$ fails to be $F_{\sigma\delta}$. We prove affirmatively
on $X = \omega$ that $L_{(\omega, \Delta_\omega)}$ is not $\boldsymbol{\Pi}^0_3$
(`not_isBoldfacePi0_three_incSubseqSet_eq_nat`) and is therefore boldface
$\boldsymbol{\Sigma}^0_3$-complete (`isBoldfaceSigma0Complete_three_incSubseqSet_eq_nat`). Question
2 (`hard.tex:L186-188`), asking for a characterization of general countable posets yielding
$\boldsymbol{\Sigma}^1_1$-complete sets, is an open research problem posed at the end of the paper.

## Theorem Correspondence Ledger

| Source Item (`file:line`) | Lean Declaration(s) | Notes |
| :--- | :--- | :--- |
| Definition 1 (`introduction.tex:14`) | `Descriptive.IsAnalyticComplete`, `Papers.arxiv_2305_11333.isAnalyticComplete_iff_forall_polish_borel_preimage` | Canonical $\boldsymbol{\Sigma}^1_1$-completeness |
| Definition 2 (`introduction.tex:17`) | `Set.BorelReducible` | Canonical Borel preimage reducibility |
| Fact 1.1 `\label{analityczny_z_analitycznego}` (`introduction.tex:20`) | `Papers.arxiv_2305_11333.isAnalyticHard_of_borelReducible`, `Papers.arxiv_2305_11333.isAnalyticComplete_of_borelReducible` | Hardness + analytic-target completeness |
| Non-Borel remark (`introduction.tex:25`) | `Papers.arxiv_2305_11333.not_borel_of_isAnalyticComplete` | Every $\boldsymbol{\Sigma}^1_1$-complete set is non-Borel |
| Definition 3 & $\mathrm{IF}_\omega$ (`introduction.tex:26-34`) | `Descriptive.tree`, `Descriptive.Tree.body`, `Papers.arxiv_2305_11333.mem_illFoundedSet_iff_body_nonempty`, `Papers.arxiv_2305_11333.isAnalyticComplete_illFoundedTrees` | Polish tree space $\mathrm{Tr}_\omega$ and $\mathrm{IF}_\omega$ |
| Theorem 1.2 [Lusin] `\label{lusin}` (`introduction.tex:45`) | `Papers.arxiv_2305_11333.lusinDivSet`, `Papers.arxiv_2305_11333.isAnalyticComplete_lusinDivSet` | Proved via squarefree prime-prefix embedding |
| $L_{(X, R)}$ definition (`introduction.tex:53`) | `Papers.arxiv_2305_11333.incSubseqSet`, `Papers.arxiv_2305_11333.mem_incSubseqSet_iff_lt_succ` | Core sequence-subsequence carrier |
| Fact 2.1 (`basics.tex:4`) | `Papers.arxiv_2305_11333.measurableSet_borel_incSubseqWitnessSet`, `Papers.arxiv_2305_11333.analyticSet_incSubseqSet_of_polishSpace`, `Papers.arxiv_2305_11333.analyticSet_incSubseqSet_of_countable` | Projection of Borel set $B_{(X, R)}$ |
| Fact 2.2 (`basics.tex:20`) | `Papers.arxiv_2305_11333.incSubseqSet_eq_univ_of_finite_of_refl` | $L_{(X, R)} = X^\omega$ for finite $X$, reflexive $R$ |
| Fact 2.3 `\label{lusin_rownosc}` (`basics.tex:23`) | `Papers.arxiv_2305_11333.mem_incSubseqSet_eq_iff_frequently`, `Papers.arxiv_2305_11333.isBoldfaceSigma0_three_incSubseqSet_eq`, `Papers.arxiv_2305_11333.measurableSet_borel_incSubseqSet_eq` | $L_{(X, \Delta_X)}$ is $G_{\delta\sigma}$ and Borel |
| Question 1 (`basics.tex:36`) | `Papers.arxiv_2305_11333.not_isBoldfacePi0_three_incSubseqSet_eq_nat`, `Papers.arxiv_2305_11333.isBoldfaceSigma0Complete_three_incSubseqSet_eq_nat` | Resolved: $L_{(\omega, \Delta_\omega)}$ is $\boldsymbol{\Sigma}^0_3$-complete (not $F_{\sigma\delta}$) |
| Poset decomposition (`basics.tex:42`) | `Papers.arxiv_2305_11333.incSubseqSet_le_eq_union` | $L_{(X, \le_X)} = L_{(X, \Delta_X)} \cup L_{(X, <_X)}$ |
| Fact 2.4 (`basics.tex:45`) | `Papers.arxiv_2305_11333.incSubseqSet_le_eq_univ_of_wellFoundedLT` | $L_{(X, \le_X)} = X^\omega$ for well-orderings |
| Fact 2.5 (`basics.tex:50`) | `Papers.arxiv_2305_11333.incSubseqSet_int_lt_eq`, `Papers.arxiv_2305_11333.isGδ_incSubseqSet_int_lt`, `Papers.arxiv_2305_11333.not_exists_isClosed_iUnion_incSubseqSet_int_lt`, `Papers.arxiv_2305_11333.not_isBoldfaceSigma0_two_incSubseqSet_int_lt` | $L_{(\mathbb{Z}, <)}$ is $G_\delta$ and not $F_\sigma$ |
| Corollary 2.6 (`basics.tex:66`) | `Papers.arxiv_2305_11333.measurableSet_borel_incSubseqSet_int_le` | $L_{(\mathbb{Z}, \le)}$ is Borel |
| Theorem 3.1 `\label{generowanie}` (`hard.tex:4`) | `Papers.arxiv_2305_11333.borelReducible_incSubseqSet_of_map`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_of_map`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_le_of_map` | Coordinatewise subsequence-equivalence transfer |
| Corollary 3.2 `\label{podzbior_analityczny}` (`hard.tex:22`) | `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_of_subset` | Subset restriction transfer |
| Corollary 3.3 `\label{izomorfizm_analityczny}` (`hard.tex:30`) | `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_of_orderIso`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_iff_of_orderIso` | Poset isomorphism invariance |
| Theorem 3.4 `\label{ciagi_nad_omega}` (`hard.tex:39`) | `Papers.arxiv_2305_11333.natEquivListNat`, `Papers.arxiv_2305_11333.treeToListSeq`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_listNat_prefix` | $L_{(\omega^{<\omega}, \subseteq)}$ is $\boldsymbol{\Sigma}^1_1$-complete |
| Theorem 3.5 (`hard.tex:54`) | `Papers.arxiv_2305_11333.encodeListNatToBool`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_listBool_prefix` | $L_{(2^{<\omega}, \subseteq)}$ is $\boldsymbol{\Sigma}^1_1$-complete |
| $\le_{\mathrm{RL}}$ & Theorem 3.6 `\label{RLorder_theorem}` (`hard.tex:65-84`) | `Papers.arxiv_2305_11333.rlLe`, `Papers.arxiv_2305_11333.rlLt`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_rlLe` | $L_{(\omega^{<\omega}, \le_{\mathrm{RL}})}$ is $\boldsymbol{\Sigma}^1_1$-complete |
| Theorem 3.7 `\label{wymierne}` (`hard.tex:87`) | `Papers.arxiv_2305_11333.rlToRat`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_rat_le` | $L_{(\mathbb{Q}, \le)}$ is $\boldsymbol{\Sigma}^1_1$-complete |
| Theorem 3.8 `\label{charakteryzacja}` (`hard.tex:98`) | `Papers.arxiv_2305_11333.measurableSet_borel_incSubseqSet_of_mk_closure_eq_aleph0`, `Papers.arxiv_2305_11333.hasDenseSubset_of_mk_closure_eq_continuum`, `Papers.arxiv_2305_11333.characterization_rat_unitInterval` | Dichotomy for $X \subseteq \mathbb{Q} \cap [0, 1]$ |
| Theorem 3.9 `\label{linki}` (`hard.tex:164`) | `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_le_iff_hasDenseSubset`, `Papers.arxiv_2305_11333.not_isAnalyticComplete_incSubseqSet_int_le` | Complete characterization for countable linear orders |
| Corollary 3.10 (`hard.tex:172`) | `Papers.arxiv_2305_11333.listBoolLexLe`, `Papers.arxiv_2305_11333.hasDenseSubset_lex_listBool`, `Papers.arxiv_2305_11333.isAnalyticComplete_incSubseqSet_listBool_lex` | $L_{(2^{<\omega}, \le_{\mathrm{lex}})}$ is $\boldsymbol{\Sigma}^1_1$-complete |
