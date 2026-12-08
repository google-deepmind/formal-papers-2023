# Foundational Theories of Hesitant Fuzzy Sets and Families of Hesitant Fuzzy Sets

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2311.04256v4`:

- **Title**: Foundational theories of hesitant fuzzy sets and families of hesitant fuzzy sets
- **Authors**: Shizhan Lu, Zeshui Xu, Zhu Fu, Longsheng Cheng, and Tongbin Yang
- **Version**: `arXiv:2311.04256v4`

## Formalization Notes

Three minor intermediate multiset-listing omissions occur in Example 2.32 (`A.tex:979,981`, `arXiv:2311.04256v4`), where $U = \{x\}$, $A(x) = \{0.1, 0.2, 0.3\}$, $B(x) = \{0.3, 0.4, 0.5\}$, and $C(x) = \{0.3, 0.45, 0.5\}$. Under the paper's multiplicity-preserving definitions of hesitant fuzzy union and intersection (Definition 2.6, `A.tex:178-184`, and Section 2.1 consistency convention, `A.tex:211-212`), each of the three displayed multisets below omits one copy of $0.5$. All downstream conclusions of Example 2.32 ($\neq_m$, $\neq$, $\neq_n$, and the membership distinction $0.4 \notin ((A \cap B) \cup C)(x)$ vs. $0.4 \in ((A \cup C) \cap (B \cup C))(x)$) remain valid and are proved in `Papers/arxiv_2311_04256/Equality.lean` (`exam1`, `exam1_not_eq`).

1. **Example 2.32 (`A.tex:979`, `arXiv:2311.04256v4`) — `((A \cup B) \cap C)(x)`**:
   - **Printed listing**: $\{0.3, 0.3, 0.3, 0.4, 0.45, 0.5\}$ (6 elements).
   - **Exact multiset**: $\{0.3, 0.3, 0.3, 0.4, 0.45, 0.5, 0.5\}$ (7 elements), since $(A \cup B)(x) = \{0.3, 0.3, 0.4, 0.5\}$ and $C(x) = \{0.3, 0.45, 0.5\}$ both contain $0.5$ and $\inf((A \cup B)^+(x), C^+(x)) = 0.5$.
   - **Lean verification**: `Papers.arxiv_2311_04256.exam1_errata_inter_union_AB_C` (`Papers/arxiv_2311_04256/Equality.lean`), proved under standard Lean axioms.

2. **Example 2.32 (`A.tex:979`, `arXiv:2311.04256v4`) — `((A \cap C) \cup (B \cap C))(x)`**:
   - **Printed listing**: $\{0.3, 0.3, 0.3, 0.3, 0.4, 0.45, 0.5\}$ (7 elements).
   - **Exact multiset**: $\{0.3, 0.3, 0.3, 0.3, 0.4, 0.45, 0.5, 0.5\}$ (8 elements), since $(A \cap C)(x) = \{0.1, 0.2, 0.3, 0.3\}$ and $(B \cap C)(x) = \{0.3, 0.3, 0.4, 0.45, 0.5, 0.5\}$ and $\sup((A \cap C)^-(x), (B \cap C)^-(x)) = 0.3$.
   - **Lean verification**: `Papers.arxiv_2311_04256.exam1_errata_union_inter_AC_BC` (`Papers/arxiv_2311_04256/Equality.lean`), proved under standard Lean axioms.

3. **Example 2.32 (`A.tex:981`, `arXiv:2311.04256v4`) — `((A \cup C) \cap (B \cup C))(x)`**:
   - **Printed listing**: $\{0.3, 0.3, 0.3, 0.3, 0.4, 0.45, 0.45, 0.5, 0.5\}$ (9 elements).
   - **Exact multiset**: $\{0.3, 0.3, 0.3, 0.3, 0.4, 0.45, 0.45, 0.5, 0.5, 0.5\}$ (10 elements), since $(A \cup C)(x) = \{0.3, 0.3, 0.45, 0.5\}$ and $(B \cup C)(x) = \{0.3, 0.3, 0.4, 0.45, 0.5, 0.5\}$ and $\inf((A \cup C)^+(x), (B \cup C)^+(x)) = 0.5$.
   - **Lean verification**: `Papers.arxiv_2311_04256.exam1_errata_inter_union_AC_BC` (`Papers/arxiv_2311_04256/Equality.lean`), proved under standard Lean axioms.

## Source & Attribution

- **Title**: Foundational theories of hesitant fuzzy sets and families of hesitant fuzzy sets
- **Authors**: Shizhan Lu, Zeshui Xu, Zhu Fu, Longsheng Cheng, Tongbin Yang
- **Copyright**: Copyright © 2023–2025 Shizhan Lu, Zeshui Xu, Zhu Fu, Longsheng Cheng, Tongbin Yang (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2311.04256 (`arXiv:2311.04256v4`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  - Canonical URL: https://creativecommons.org/licenses/by/4.0/
  - Legal Code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original work is licensed as-is without warranties of any kind; see Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_04256/` and `Papers/arxiv_2311_04256/*.lean`) and companion documentation (`Papers/arxiv_2311_04256/README.md`) constitute an AI-generated formalization adapted from the source preprint `arXiv:2311.04256v4`. No endorsement by or affiliation with the original authors, copyright holders, or licensors is implied.

## Mathematical Scope

This formalization covers all definitions, remarks, propositions, theorems, and examples in Sections 2 and 3 of `arXiv:2311.04256v4` strictly inside `namespace Papers.arxiv_2311_04256` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no imported megatheorems and no unformalized sections (Section 4 is a prose conclusion with no mathematical claims). Three minor intermediate multiset-listing omissions in Example 2.32 (`A.tex:979,981`) are documented and corrected in `## Formalization Notes`; all downstream conclusions hold as stated.

1. **Core definitions and hesitant fuzzy sets (Section 2.1)**:
   - Fuzzy sets (`FuzzySet U`) realized as the canonical shared carrier `PaperLib.Logic.ManyValued.FuzzySet.LFuzzySet unitInterval U` with pointwise subset (`FuzzySet.Subset`), union (`FuzzySet.union`), and intersection (`FuzzySet.inter`).
   - Hesitant fuzzy elements (`HesitantFuzzyElement`) as non-empty finite multisets of real numbers in $[0, 1]$ (preserving multiplicity while abstracting from ordering, as specified in Section 2.1), and hesitant fuzzy sets (`HesitantFuzzySet U`) as mappings $U \to \mathrm{HesitantFuzzyElement}$.
   - Lower bound $H^-(x)$, upper bound $H^+(x)$, union $H_1 \cup H_2$, intersection $H_1 \cap H_2$, and complement $H^c$.
   - De Morgan, commutativity, and associativity laws for hesitant fuzzy sets (`thm8`), together with the multiset consistency and union-based inclusion critique examples (`multiset_consistency_example`, `hesitantFuzzySet_consistency_example`, `carlos_critique_example`).

2. **Inclusion relationships for hesitant fuzzy sets (Section 2.2)**:
   - Arithmetic mean $\mathrm{mean}[H(x)]$, descending sequences, domination $\preccurlyeq$ (`SeqLe`, `MultisetSeqLe`), and best $q$-subsequences (`bestSubseq`, `bestSubmultiset`).
   - Six inclusion relations $\subset_p$ (`SubsetP`), $\subset_a$ (`SubsetA`), $\subset_m$ (`SubsetM`), $\subset_s$ (`SubsetS`), $\subset_t$ (`SubsetT`), and $\subset_n$ (`SubsetN`), their associated equivalence relations $=_p, =_a, =_m, =_s, =_n$, and the combined relation $\subset_{sot}$ (`SubsetSOT`).
   - Subsequence characterizations (`proadd_1`–`proadd_4`), the implication hierarchy among inclusion relations (`pro9ch`), and the decision-making benchmark (`examstart`).

3. **Intersection and union of two and three hesitant fuzzy sets (Sections 2.3 and 2.4)**:
   - Laws for binary intersection and union under $\subset_p$ (`pro2_9`), $\subset_a$ (`pro2_10`), $\subset_m$ (`pro3` and `exam2_12`), $\subset_s$ and $\subset_t$ / $\subset_{sot}$ (`pro1`, `pro1_prime`, `pro1nw`, `pro1nw_prime`, `exam2_19`), and $\subset_n$ (`pro2_15`, `exam2_21`).
   - Laws for three hesitant fuzzy sets $A, B, C$ under union and intersection (`pro1nwa`, `pro1nwa_prime`, `pro2adnew`, `pro2`, `pro2_prime`, `exam215`, `pro2_17`, and `pro2_17_3_converse_counterexample`).

4. **Complements, transitivity, and equality (Sections 2.5 and 2.6)**:
   - Complement behavior under $\subset_a, \subset_m, \subset_s, \subset_n$ (`pro2_21`) and counterexamples under $\subset_p, \subset_t$ (`exam2_28`).
   - Transitivity of all six inclusion relations (`pro2_7`).
   - Relationships between equality and $=_p, =_a, =_m, =_s, =_n$ (`thm1`), idempotence, absorption, and distributivity up to $=_p, =_a, =_m$ (`thm6`), failure of strict and $=_m$/$=_n$ absorption and distributivity (`exam1`, `exam1_not_eq`), and exact multiset-listing corrections (`exam1_errata_inter_union_AB_C`, `exam1_errata_union_inter_AC_BC`, `exam1_errata_inter_union_AC_BC`).

5. **Families of hesitant fuzzy sets (Section 3)**:
   - Family union $\bigcup \{H : H \in \mathscr{H}\}$ (`familyUnion`) and family intersection $\bigcap \{H : H \in \mathscr{H}\}$ (`familyInter`) for non-empty finite families $\mathscr{H}$ of hesitant fuzzy sets.
   - Inclusion relations between family intersection and family union (`thm2`), universal and existential inclusion properties relative to a family (`thm2_26`), monotonicity with respect to classical family inclusion $\mathscr{H}_1 \sqsubset \mathscr{H}_2$ (`thm3`), and a non-constant two-point non-vacuity witness (`family_theorems_nonvacuous`).

## Module Organization

| Paper section | Lean module | Contents |
|:--- |:--- |:--- |
| Sections 2.1–2.2 (Defs) | `Papers/arxiv_2311_04256/Defs.lean` | Definitions 2.1–2.7 and 2.10, canonical `FuzzySet` carrier, `HesitantFuzzyElement`, `HesitantFuzzySet`, operations, `descSeq`, `bestSubseq`, six inclusion & equivalence relations |
| Sections 2.1–2.2 (Results) | `Papers/arxiv_2311_04256/Foundations.lean` | Theorem 2.8 (`thm8`), consistency & critique examples, Example 2.9 (`examstart`), Remark 2.11 (`proadd`), Proposition 2.12 (`pro9ch`) |
| Section 2.3 | `Papers/arxiv_2311_04256/BinaryOps.lean` | Propositions 2.13–2.15, 2.17–2.18, 2.20 (`pro2_9`, `pro2_10`, `pro3`, `pro1`, `pro1nw`, `pro2_15`) and Examples 2.16, 2.19, 2.21 |
| Section 2.4 | `Papers/arxiv_2311_04256/TernaryOps.lean` | Propositions 2.22–2.24, 2.26 (`pro1nwa`, `pro2adnew`, `pro2`, `pro2_17`), Example 2.25 (`exam215`), and `pro2_17_3_converse_counterexample` |
| Sections 2.5–2.6 | `Papers/arxiv_2311_04256/Equality.lean` | Propositions 2.27 and 2.29 (`pro2_21`, `pro2_7`), Theorems 2.30 and 2.31 (`thm1`, `thm6`), Examples 2.28 and 2.32 (`exam2_28`, `exam1`, `exam1_not_eq`), and Example 2.32 multiset-listing formalization notes theorems |
| Section 3 | `Papers/arxiv_2311_04256/Families.lean` | Family union and intersection (`familyUnion`, `familyInter`), Theorems 3.1–3.3 (`thm2`, `thm2_26`, `thm3`), and non-vacuity witness (`family_theorems_nonvacuous`) |
| Umbrella | `Papers/arxiv_2311_04256/` | Top-level entry point re-exporting all modules |
