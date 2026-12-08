# The Frobenius Problem for the Proth Numbers (`arXiv:2311.12462v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source specification: `TheFrobeniusProblemForTheProthNumbers.tex` (`arXiv:2311.12462v1`, compiled Sections 1–6 up to `\end{document}`).

### Note

#### 1. Boundary Case `r = 1` in Section 3 (`F_2`, `F`)

- **Source location**: `TheFrobeniusProblemForTheProthNumbers.tex` (`arXiv:2311.12462v1`), Section 3, lines 190, 278–281, and 323–358.
- **Note**: Section 3 treats the Apéry set $\mathrm{Ap}(P_{2^r+1}(n), s_0)$ for all $r \ge 1$ and defines $F = F_1 \cup F_2$, where
  $$F_1 = \{a_1 s_1 + \dots + a_{n+r-1} s_{n+r-1} + s_{n+r} \mid \dots,\, a_{n+r-1} \in \{1, 2\}\}$$
  and
  $$F_2 = \Big(\bigcup_{l=0}^{r-2} E_l \cup \{2 s_{n+r}\}\Big) \setminus \{s_1 + s_n + s_{n+r},\, 2 s_1 + s_n + s_{n+r},\, s_n + s_{n+r}\}.$$
  At $r = 1$, the index range $0 \le l \le r - 2$ in $F_2$ is empty, while $F_1 = E_0$ still contains all three excluded elements $\{s_1 + s_n + s_{n+1},\, 2 s_1 + s_n + s_{n+1},\, s_n + s_{n+1}\}$. Because the three excluded elements are subtracted only from $F_2$ rather than from $F_1 \cup F_2$, when $r = 1$ all three remain in $F$ even though they belong to $\mathrm{Ap}(P_3(n), s_0)$. Consequently, at $r = 1$ the literal set $F$ fails disjointness from $\mathrm{Ap}(P_3(n), s_0)$, has cardinality $2^n + 1$ rather than $2^{n+1} - 2^n - 2$, and does not satisfy the literal set-difference formula.
- **Compiling Lean counterexamples** (in `Papers/arxiv_2311_12462/AperyCharacterization.lean`, using the genuine Proth numerical semigroup $P_3(3)$ at $n = 3, r = 1, k = 3$, which satisfies `IsProthNumber (prothNumber 3 3)` with $2 < 3$, odd $3$, and $3 < 2^3$):
  - `Papers.arxiv_2311_12462.counterexample_lemma_F_n3_r1`: proves $s_3 + s_4 = 578$ lies in both `aperyForbiddenPaper 3 1` and `(prothSemigroup 3 3).aperySet (prothGen 3 3 0)`, disproving disjointness.
  - `Papers.arxiv_2311_12462.counterexample_card_F_n3_r1`: proves `(aperyForbiddenPaper 3 1).ncard = 9`, which differs from $2^{3+1} - 2^3 - 2 = 6$.
  - `Papers.arxiv_2311_12462.counterexample_aperySet_n3_r1`: proves `(prothSemigroup 3 3).aperySet (prothGen 3 3 0)` differs from `(aperyTupleSum 3 3 (3 + 1) '' aperyTupleSet (3 + 1)) \ aperyForbiddenPaper 3 1`.
- **Amended statements** (in `AperySet.lean` and `AperyCharacterization.lean`):
  - Taking the forbidden set to subtract `exclAperySet n r` from the entire union $F_1 \cup F_2'$, i.e., `aperyForbidden n r = ({2 * s_{n+r}} ∪ ⋃ l < r, E_l) \ exclAperySet n r`, agrees identically with `aperyForbiddenPaper n r` whenever `2 ≤ r` (`aperyForbiddenPaper_eq_aperyForbidden`), and makes all three results valid for every `2 ≤ n` and `1 ≤ r` (`aperyForbidden_disjoint_aperySet`, `aperyForbidden_ncard`, `aperySet_prothSemigroup_eq`). The literal `aperyForbiddenPaper` versions are also proved for `2 ≤ n` and `2 ≤ r` (`aperyForbiddenPaper_disjoint_aperySet`, `aperyForbiddenPaper_ncard`, `aperySet_prothSemigroup_eq_paper`).

### Formalization Notes on Proof Details

The statements of Sections 2, 4, 5, and 6 hold as stated under `3 ≤ n` and `1 ≤ r`. In the compiled proofs, two minor intermediate gaps are completed cleanly in the formalization:

1. **Section 3, proof of `\label{F}` (line 331)**: When analyzing the $l = 0$ layer $a_1 s_1 + \dots + a_n s_n + s_{n+r} \in E_0 \setminus \mathrm{exclAperySet}$, the text writes *"Note that $a_i \neq 0$ for some $i \in \{2, \dots, n - 1\}$"*, omitting the case $a_n = 2$ (where $a_i = 0$ for all $i < n$ by the definition of $P(r, n)$). Lemma `\label{Not Apery}(b)` (`prothGen_add_mid_add_top_sub_zero_mem`) already covers $2 \le i \le n$, so applying it at $i = n$ closes the $a_n = 2$ case in `aperyForbidden_disjoint_aperySet`.
2. **Section 5, proof of `\label{PF-maximals}` (lines 479–533)**: The displayed proof contains minor index/notation slips (writing $2 s_{r+i} + \dots + s_n + s_{n+r-1}$ for $i \in \{r+1, \dots, n+r-1\}$ rather than $p_{j+r}$ for $j = i - r \in \{1, \dots, n-1\}$, writing $k 2^n$ and $k 2^{n-1}$ for $k 2^{2n}$ and $k 2^{2n-1}$ in line 485, and writing $s_{n+1}$ in line 490) and infers non-membership in $P_{2^r+1}(n)$ solely from $\sum \lambda_m \le 0$ without bounding strictly positive multiples of $k 2^n$ modulo $k 2^n$. The Lean proof establishes the exact cross-family non-comparability by bounding the minimal positive residue against $k 2^n \cdot s_0$ in `notMem_prothSemigroup_of_mul_sub_lt`.

## Source & Attribution

- **Title**: *The Frobenius Problem for the Proth Numbers*
- **Author(s)**: Pranjal Srivastava, Dhara Thakkar
- **Copyright**: Copyright © 2023 Pranjal Srivastava, Dhara Thakkar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12462 (`arXiv:2311.12462v1`); arXiv math.CO (2023-11-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Summary

This directory formalizes the compiled content (Sections 1–6, strictly up to `\end{document}` in `TheFrobeniusProblemForTheProthNumbers.tex`) of Srivastava and Thakkar's paper under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), without custom axioms or `sorry`. Uncompiled draft text appearing after `\end{document}` is excluded.

All paper-specific objects live under `namespace Papers.arxiv_2311_12462`, built on canonical `AddSubmonoid ℕ` numerical-semigroup infrastructure (`IsNumericalSemigroup`, `minimalGenerators`, `embeddingDimension`, `aperySet`, `aperyMin`, `numericalFrobenius`, `numericalGenus`, `SemigroupLE`, `semigroupMaximals`, `pseudoFrobeniusSet`, `numericalType`, `sporadicSet`, `sporadicCount`, `IsWilfNumerical`, `WilfConjecture`):

- **Section 2 (Embedding Dimension & Generators)**: proves `P_k(n) = ⟨{k * 2 ^ (n + i) + 1 | i ∈ ℕ}⟩` is a proper numerical semigroup (`isNumericalSemigroup_prothSemigroup`, `prothSemigroup_ne_top`) with multiplicity `s_0 = k * 2 ^ n + 1`, establishes closure under `s ↦ 2 * s - 1` (`double_sub_one_mem_closure_iff`, `two_mul_sub_one_mem_prothSemigroup`), and derives the unique minimal generating set `{s_0, ..., s_{n+r}}` and embedding dimension `e(P_k(n)) = n + r + 1` under the sharp hypotheses `0 < n` and `2 ^ r < k < 2 ^ (r + 1)`.
- **Section 3 (Apéry Set)**: proves the generator exchange relations (`prothGen_add_two_mul_eq`, `prothGen_add_two_mul_top_eq`), the cardinality `2 ^ (n + r + 1) - 1` of the coefficient tuple set `P(r, n)` (`aperyTupleSet_ncard`), injectivity of the weighted sum (`injOn_aperyTupleSum_proth`), strict containment `Ap(P_{2^r+1}(n), s_0) ⊂ sum(P(r, n))`, and the explicit characterization of `Ap(P_{2^r+1}(n), s_0)` for `2 ≤ n` and `1 ≤ r`. At `r = 1`, the paper's literal subtraction inside `F_2` leaves the three excluded elements inside `F_1`; the formalization supplies the repaired forbidden set `aperyForbidden` valid for all `1 ≤ r`, literal `2 ≤ r` statements for `aperyForbiddenPaper`, and explicit counterexamples on `P_3(3)` (`n = 3, r = 1`); see `## Formalization Notes`.
- **Section 4 (Frobenius Number & Genus)**: specializes `AddSubmonoid.aperyMin` to `(prothSemigroup k n).aperyMin (prothGen k n 0) i`, proving `w(i + 1) ≤ w(i) + 1`, exact formulas for `w(2)` and `w(1) = max Ap(P_{2^r+1}(n), s_0)`, the closed Frobenius number `F(P_{2^r+1}(n)) = 2 * s_1 + s_n + s_{n+r} - s_0`, and the genus lower bound for `2 ≤ n` and `1 ≤ r`.
- **Section 5 (Pseudo-Frobenius Set & Type)**: proves the Apéry-difference maximality criterion (`mem_aperySet_sub_iff`, `semigroupMaximals_aperySet_eq_sdiff`), determines the exact `≤_S`-maximal elements of `Ap(P_{2^r+1}(n), s_0)` (`semigroupMaximals_aperySet_prothSemigroup_eq`), and deduces `PF(P_{2^r+1}(n))` and `t(P_{2^r+1}(n)) = r + n - 1` for `3 ≤ n` and `1 ≤ r`, accompanied by a sharpness counterexample at `n = 2, r = 1` (`not_pfElemP_mem_semigroupMaximals_n2_r1`).
- **Section 6 (Wilf's Conjecture)**: connects the paper's counting function `ν(S)` to `S.sporadicCount`, proves `P_{2^r+1}(n)` satisfies `IsWilfNumerical` (with strict inequality `F(S) + 1 < e(S) * ν(S)`) for all `3 ≤ n` and `1 ≤ r`, and verifies all concrete invariants on `P_5(3)` and `P_3(3)`.

Notice that the theorems of Sections 2–6 hold as stated even without requiring the Proth upper bound `k < 2 ^ n` (`2 ^ r + 1 < 2 ^ n`), while all concrete Proth-semigroup witnesses (`P_5(3)`, `P_3(3)`, `P_3(2)`) also explicitly verify `IsProthNumber (prothNumber k n)`.

## Section-to-Module Mapping

| Source section | Lean module | Key declarations |
|:--- |:--- |:--- |
| Umbrella re-export | [`Papers/arxiv_2311_12462/`](Papers/arxiv_2311_12462/) | Re-exports all 5 paper modules |
| Sections 1–2, 3 (`relation-Si-Sj`) | [`ProthSemigroup.lean`](Papers/arxiv_2311_12462/ProthSemigroup.lean) | `prothNumber`, `IsProthNumber`, `prothGen`, `prothSemigroup`, `isNumericalSemigroup_prothSemigroup`, `prothSemigroup_eq_closure_Iic`, `minimalGenerators_prothSemigroup`, `embeddingDimension_prothSemigroup`, `prothGen_add_two_mul_eq`, `prothGen_add_two_mul_top_eq` |
| Section 3 (tuples & forbidden layers) | [`AperySet.lean`](Papers/arxiv_2311_12462/AperySet.lean) | `aperyTupleSet`, `aperyTupleSet_ncard`, `injOn_aperyTupleSum_proth`, `aperySet_prothSemigroup_subset_image`, `aperySet_prothSemigroup_ne_image`, `exclAperySet`, `aperyLayerE`, `aperyForbiddenPaper`, `aperyForbidden` |
| Section 3 (characterization & `r = 1` formalization note) | [`AperyCharacterization.lean`](Papers/arxiv_2311_12462/AperyCharacterization.lean) | `prothGen_add_top_sub_zero_eq`, `aperyForbidden_disjoint_aperySet`, `aperyForbidden_ncard`, `aperySet_prothSemigroup_eq`, `aperySet_prothSemigroup_eq_paper`, `counterexample_lemma_F_n3_r1`, `counterexample_card_F_n3_r1`, `counterexample_aperySet_n3_r1` |
| Section 4 (Frobenius number & genus) | [`FrobeniusAndGenus.lean`](Papers/arxiv_2311_12462/FrobeniusAndGenus.lean) | `aperyMin_prothSemigroup_succ_le`, `aperyMin_prothSemigroup_two`, `aperyMin_prothSemigroup_one`, `aperyMin_prothSemigroup_one_eq_sSup_aperySet`, `numericalFrobenius_prothSemigroup`, `numericalGenus_prothSemigroup_lower_bound` |
| Sections 5–6 (pseudo-Frobenius, type, Wilf) | [`PseudoFrobeniusAndWilf.lean`](Papers/arxiv_2311_12462/PseudoFrobeniusAndWilf.lean) | `semigroupMaximals_aperySet_eq_sdiff`, `semigroupMaximals_aperySet_prothSemigroup_eq_candidates`, `semigroupMaximals_aperySet_prothSemigroup_eq`, `pseudoFrobeniusSet_prothSemigroup_eq`, `numericalType_prothSemigroup`, `isWilfNumerical_prothSemigroup`, `prothSemigroup_wilf_lt`, `witness_invariants_five_three`, `witness_invariants_three_three` |

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2311_12462'
```
