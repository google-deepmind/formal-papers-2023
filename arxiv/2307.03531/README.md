# Formalization of `arXiv:2307.03531`: *A Note On The Cross-Sperner Families*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of every mathematical definition, construction, lemma, proposition, theorem, corollary, and problem statement in Junyao Pan's paper *A Note On The Cross-Sperner Families* (`arXiv:2307.03531`), proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms or conjecture hypotheses.

## Source & Attribution

- **Title**: *A Note On The Cross-Sperner Families*
- **Author(s)**: Junyao Pan
- **Copyright**: Copyright © 2023 Junyao Pan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03531 (`arXiv:2307.03531v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

- **Axioms**: Every theorem in `Papers.arxiv_2307_03531` depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Source Discrepancies & Repairs**: Minor missing side conditions ($n > 1$, unordered size symmetry in Theorem 1.2 for odd $n$, and $X \cap Y = \emptyset$ in Lemma 2.3) and two broken intermediate proof inequalities in Section 2 (`main.tex`, lines 180 and 206) are formally verified via finite counterexamples in `Errata.lean` and documented in [Formalization Notes](#formalization-notes). Every repaired statement is proved in full generality in `UpperBound.lean` and `Main.lean` using an upward-closure partition and binary-weight argument on $[n]$.

## Module Map

- `Papers/arxiv_2307_03531/`: root re-export module for the entire formalization.
- `Papers/arxiv_2307_03531/Defs.lean`: ground sets `groundSet n`, Cross-Sperner pairs `IsCrossSpernerPair`, intersection families `interFamily`, extremal function `maxInterCard`, type-$(X, Y)$ families (`typeLeft`, `typeRight`, `IsOfType`), balanced lower bound `balanced_mul_le_maxInterCard`, and common intersections `familyInter`.
- `Papers/arxiv_2307_03531/DownSetWeight.lean`: binary popcount `bitCount`, colexicographic weight sums `colexSum`, down-set predicate `IsDownSet`, and down-set weight upper bounds.
- `Papers/arxiv_2307_03531/OddLargeArith.lean`: rational arithmetic bounds for the odd-$n$ large-$d$ binary-weight cases (`d ≥ 8`, `d = 7` with `c ≥ 16`, and `d ≥ 9` with `m ≥ 4`).
- `Papers/arxiv_2307_03531/OddCoatomArith.lean`: rational arithmetic bounds for `d = 6`, `d = 7` (`7 ≤ c ≤ 15`), `d = 8` tail cases, and `d ≥ 9` (`m = 2, 3`).
- `Papers/arxiv_2307_03531/UpSetPartition.lean`: upward closures `upSet`, partition cardinality bounds, `c = 1` structural reduction (`exists_partition_of_inter_upSet_eq_one`, `no_coatom_of_inter_upSet_eq_one`), even-$n$ coatom elimination, and $(7/3)^{\mathrm{bc}}$ weight inequalities on `upSet`.
- `Papers/arxiv_2307_03531/OddCoatom.lean`: elimination of non-singleton upward-closure intersections ($c \ge 2$) for all odd $n = 2d + 1$ ($d \ge 1$) (`odd_c_ge_two_absurd`).
- `Papers/arxiv_2307_03531/UpperBound.lean`: `inter_upSet_card_eq_one_of_balanced_le`, `no_coatom_bound`, Lemma 2.1, and Corollary 2.2.
- `Papers/arxiv_2307_03531/Main.lean`: Lemma 2.3, Lemma 2.4, Theorem 1.2, Question 1.1, and joint non-vacuity checks (`n = 2, 3, 4, 5`).
- `Papers/arxiv_2307_03531/Errata.lean`: verified counterexamples for the source statement and proof discrepancies.

## Statement Correspondence (`main.tex` -> `Papers.arxiv_2307_03531`)

| Source item | `main.tex` location | Lean declaration(s) |
| --- | --- | --- |
| Question 1.1 (`\label{pan1-1}`, Problem 5.6) | lines 157–159 | `maxInterCard_odd_eq`, `maxInterCard_odd_int_eq` |
| Type-$(X, Y)$ definition | line 162 | `typeLeft`, `typeRight`, `IsOfType` |
| Theorem 1.2 | lines 164–166 | `isOfType_of_card_interFamily_eq_maxInterCard`, `isOfType_ordered_or_symm_of_card_interFamily_eq_maxInterCard`, `maxInterCard_eq_of_one_lt` |
| Lemma 2.1 | lines 177–179 | `exists_card_eq_sub_one_of_card_interFamily_eq_maxInterCard` |
| Corollary 2.2 | lines 184–186 | `familyInter_nonempty_of_card_interFamily_eq_maxInterCard` |
| Lemma 2.3 | lines 191–193 | `interFamily_subset_of_familyInter_union_eq`, `interFamily_subset_of_isOfType_familyInter` |
| Lemma 2.4 | lines 200–202 | `familyInter_disjoint_and_union_eq` |

## Formalization Notes

This document records the compiled mathematical discrepancies observed in `main.tex` (`arXiv:2307.03531`), together with formally verified Lean 4 counterexamples in [Errata.lean](Papers/arxiv_2307_03531/Errata.lean) (all proved under standard Lean axioms) and the repaired formulations proved in [UpperBound.lean](Papers/arxiv_2307_03531/UpperBound.lean) and [Main.lean](Papers/arxiv_2307_03531/Main.lean).

### 1. Missing $n > 1$ Guard in Theorem 1.2, Lemma 2.1, Corollary 2.2, and Lemma 2.4

- **Location**: `main.tex`, lines 164–166, lines 177–179, lines 184–186, and lines 200–202.
- **Discrepancy**: In Theorem 1.2, the condition $n > 1$ is stated only in the second sentence ($m(n) = 2^n - 2^{\lfloor n/2 \rfloor} - 2^{\lceil n/2 \rceil} + 1$ for all $n > 1$), and it is omitted from the structural first sentence as well as from Lemma 2.1, Corollary 2.2, and Lemma 2.4. At $n = 1$, $m(1) = 0$ (`Papers.arxiv_2307_03531.maxInterCard_one`), so $(\emptyset, \emptyset)$ attains $|\mathcal{I}(\emptyset, \emptyset)| = m(1)$ while failing Theorem 1.2, Lemma 2.1, and Lemma 2.4 (where $\bigcap_{A \in \emptyset} A = [1]$), and $(\{\emptyset\}, \emptyset)$ attains $m(1)$ while failing Corollary 2.2 ($\bigcap_{A \in \{\emptyset\}} A = \emptyset$).
- **Verified counterexamples**:
  - `Papers.arxiv_2307_03531.theorem1_2_counterexample_n1`
  - `Papers.arxiv_2307_03531.lemma2_1_counterexample_n1`
  - `Papers.arxiv_2307_03531.corollary2_2_counterexample_n1`
  - `Papers.arxiv_2307_03531.lemma2_4_counterexample_n1`
- **Resolution**: Added explicit hypothesis `1 < n` (`hn : 1 < n`) to the formalized Theorem 1.2, Lemma 2.1, Corollary 2.2, and Lemma 2.4 (`1 ≤ d` in Question 1.1 `maxInterCard_odd_eq`, plus the unrestricted integer formula `maxInterCard_odd_int_eq` valid for all $d \in \mathbb{N}$).

### 2. Ordered Set Sizes in Theorem 1.2 for Odd $n$

- **Location**: `main.tex`, lines 162 and 164–166.
- **Discrepancy**: Theorem 1.2 states that $(\mathcal{F}, \mathcal{G})$ is of type $(X, Y)$ with $|X| = \lfloor n/2 \rfloor$ and $|Y| = \lceil n/2 \rceil$. Under the ordered definition of type $(X, Y)$ at `main.tex:162` ($\mathcal{F} = \{A \cup Y : A \subsetneq X\}$, $\mathcal{G} = \{B \cup X : B \subsetneq Y\}$), swapping $\mathcal{F}$ and $\mathcal{G}$ preserves being an extremal Cross-Sperner pair, yet at odd $n = 3$ the pair of type $(\{1, 2\}, \{3\})$ achieves $|\mathcal{I}(\mathcal{F}, \mathcal{G})| = m(3) = 3$ (`Papers.arxiv_2307_03531.maxInterCard_three`) while admitting no $X', Y'$ with $|X'| = \lfloor 3/2 \rfloor = 1$, $|Y'| = \lceil 3/2 \rceil = 2$, and $(\mathcal{F}, \mathcal{G})$ of type $(X', Y')$.
- **Verified counterexample**: `Papers.arxiv_2307_03531.theorem1_2_counterexample_ordered_sizes_n3`.
- **Resolution**: Proved `isOfType_of_card_interFamily_eq_maxInterCard` with $\{|X|, |Y|\} = \{\lfloor n/2 \rfloor, \lceil n/2 \rceil\}$, alongside the ordered-up-to-swap variant `isOfType_ordered_or_symm_of_card_interFamily_eq_maxInterCard` (`IsOfType n X Y ℱ 𝒢 ∨ IsOfType n X Y 𝒢 ℱ`).

### 3. Intermediate Bound $|\mathcal{I}(\mathcal{F}, \mathcal{G})| \le 2^{n-3}$ in Proof of Lemma 2.1

- **Location**: `main.tex`, line 180 (proof of `\label{pan2-1}`).
- **Discrepancy**: The proof claims that $\mathcal{F} \cap \binom{[n]}{n-1} = \emptyset$ implies $|A \cap B| \le n - 3$ for every $A \cap B \in \mathcal{I}(\mathcal{F}, \mathcal{G})$ and therefore $|\mathcal{I}(\mathcal{F}, \mathcal{G})| \le 2^{n-3}$. While $|A \cap B| \le n - 3$ holds (when $\mathcal{G}$ is nonempty), the cardinality bound $|\mathcal{I}(\mathcal{F}, \mathcal{G})| \le 2^{n-3}$ is false: at $n = 4$, $\mathcal{F} = \{\{1,2\}, \{1,3\}, \{1,4\}\}$ and $\mathcal{G} = \{\{2,3\}, \{2,4\}, \{3,4\}\}$ form a Cross-Sperner pair with no $3$-subsets, satisfying $|C| \le 4 - 3 = 1$ for every $C \in \mathcal{I}(\mathcal{F}, \mathcal{G})$, yet $|\mathcal{I}(\mathcal{F}, \mathcal{G})| = 4 > 2 = 2^{4-3}$ (specifically, $\mathcal{I}(\mathcal{F}, \mathcal{G}) = \{\emptyset, \{2\}, \{3\}, \{4\}\}$).
- **Verified counterexample**: `Papers.arxiv_2307_03531.lemma2_1_proof_bound_counterexample_n4`.
- **Resolution**: Proved Lemma 2.1 (`exists_card_eq_sub_one_of_card_interFamily_eq_maxInterCard`) for all $n > 1$ via upward-closure partitioning (`UpSetPartition.lean`), $(7/3)^{\mathrm{bc}}$ weight bounds (`DownSetWeight.lean`, `OddCoatom.lean`), and `no_coatom_bound` (`UpperBound.lean`).

### 4. Missing Disjointness Hypothesis $X \cap Y = \emptyset$ in Lemma 2.3

- **Location**: `main.tex`, lines 191–193.
- **Discrepancy**: Lemma 2.3 assumes $X = \bigcap_{A \in \mathcal{F}} A$, $Y = \bigcap_{B \in \mathcal{G}} B$, and $X \cup Y = [n]$, and states that $(\mathcal{F}', \mathcal{G}')$ is a Cross-Sperner pair of type $(X, Y)$ without assuming $X \cap Y = \emptyset$. At $n = 3$, $\mathcal{F} = \{\{1,2\}\}$ and $\mathcal{G} = \{\{2,3\}\}$ satisfy $X \cup Y = [3]$, yet $(\mathrm{typeLeft}(X, Y), \mathrm{typeRight}(X, Y))$ is not Cross-Sperner.
- **Verified counterexample**: `Papers.arxiv_2307_03531.lemma2_3_counterexample_no_disjoint_n3`.
- **Resolution**: Formalized Lemma 2.3 with the disjointness hypothesis `Disjoint (familyInter n ℱ) (familyInter n 𝒢)` in `interFamily_subset_of_familyInter_union_eq` (and via `IsOfType` in `interFamily_subset_of_isOfType_familyInter`).

### 5. Proof Steps in Lemma 2.4 (`main.tex:206`)

- **Location**: `main.tex`, line 206 (proof of `\label{pan2-4}`).
- **Discrepancy**:
  1. For $\Delta_1, \Delta_2 \subset [n] \setminus (X \cup Y)$, the proof asserts $\mathcal{I}(\mathcal{F}^{\Delta_1}, \mathcal{G}^{\Delta_2}) \subseteq \mathcal{I}(\mathcal{H}_{\Delta_1 \cap \Delta_2}, \mathcal{K}_{\Delta_1 \cap \Delta_2})$. At $n = 5$ with $\mathcal{F} = \{\{1,2,3\}, \{1,5\}\}$, $\mathcal{G} = \{\{1,2,4\}, \{2,5\}\}$ ($X = \{1\}$, $Y = \{2\}$), $\Delta_1 = \{3\}$, and $\Delta_2 = \{4\}$ ($\Delta_1 \cap \Delta_2 = \emptyset$), we have $\{1,2\} \in \mathcal{I}(\mathcal{F}^{\Delta_1}, \mathcal{G}^{\Delta_2})$ whereas $\{1,2\} \notin \mathcal{I}(\mathcal{H}_\emptyset, \mathcal{K}_\emptyset)$.
  2. The displayed summation bound writes $(2^{n-m} - 1)|\mathcal{I}(\mathcal{H}, \mathcal{K})|$ (with $m = |X \cup Y|$), omitting the $\Delta = \emptyset$ term; at $n = 3$ with $\mathcal{F} = \{\{1\}, \{1, 3\}\}$ and $\mathcal{G} = \{\{2\}, \{2, 3\}\}$ ($X = \{1\}$, $Y = \{2\}$, $m = 2$), $(2^{3-2} - 1)|\mathcal{I}(\mathcal{H}, \mathcal{K})| = 1 < 2 = |\mathcal{I}(\mathcal{F}, \mathcal{G})|$ refutes $|\mathcal{I}(\mathcal{F}, \mathcal{G})| \le (2^{n-m} - 1)|\mathcal{I}(\mathcal{H}, \mathcal{K})|$, the full sum over $\Delta \subseteq [3] \setminus (X \cup Y)$ equals $2 \neq 1$, and the proper-subset sum over $\Delta \subsetneq [3] \setminus (X \cup Y)$ equals $1 < 2$.
- **Verified counterexamples**:
  - `Papers.arxiv_2307_03531.lemma2_4_proof_inclusion_counterexample_n5`
  - `Papers.arxiv_2307_03531.lemma2_4_proof_factor_counterexample_n3`
- **Resolution**: Proved Lemma 2.4 (`familyInter_disjoint_and_union_eq`) directly for all $n > 1$ from `inter_upSet_card_eq_one_of_balanced_le` and `exists_partition_of_inter_upSet_eq_one` in `Main.lean`.
