# On a Conjecture on Pattern-Avoiding Machines (`arXiv:2308.09344v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Christopher Bao, Giulio Cerbai, Yunseo Choi, Katelyn Gan, and Owen Zhang**, *"On a conjecture on pattern-avoiding machines"*, `arXiv:2308.09344v2` (2023), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source audited: Christopher Bao, Giulio Cerbai, Yunseo Choi, Katelyn Gan, and Owen Zhang,
*"On a conjecture on pattern-avoiding machines"*, `arXiv:2308.09344v2`
(`paper_single_file.tex`).

### 1. Lemma 4.3 (`paper_single_file.tex:817–822`): Omitted $n \neq 3$ Condition

- **Compiled statement**: *"If $x \in \mathrm{Sort}_n(123, 321)$, then $x_n \in \{1, 2\}$."*
  (Stated prior to the Section 4 standing assumption $n \ge 5$ introduced on line 824.)
- **Discrepancy at $n = 3$**: For $n = 3$, the permutation $x = 213 \in S_3$ (`[1, 0, 2]` in
  $0$-indexed values) satisfies $s_{123, 321}(213) = 312$ (since pushing $2, 1, 3$ in turn yields
  the stack $3 \cdot 1 \cdot 2$ from top to bottom, which avoids both $123$ and $321$), and West's
  stack-sorting map sends $312 \mapsto 123$ (`312` avoids `231`). Thus $213 \in \mathrm{Sort}_3(123, 321)$,
  yet $x_3 = 3 \notin \{1, 2\}$. In the proof of Lemma 4.3 (line 821), when $n = 3$ and
  $x_1 = n - 1 = 2$, the entry $2$ coincides with $x_1$ and sits at the bottom of the stack *below*
  $1$ (`1 · 2`) rather than above $1$, so $x_3 = 3$ entering the stack forms $3 \cdot 1 \cdot 2$
  (`312`) rather than $x_n \cdot 2 \cdot 1$ (`321`). For $n \ge 4$, $n - 1 \ge 3 > 2$, so $2 \neq x_1$
  and the proof's case analysis goes through unchanged.
- **Impact on downstream results**: None. Lemma 4.3 is invoked in Lemma 4.4,
  Lemma 4.5, and the proof of Theorem 1.2 exclusively under
  the standing assumption $n \ge 5$ (and $|\mathrm{Sort}_3(123, 321)| = 4$ matches line 789 and
  Table 2).
- **Counterexample and formalization**:
  - `Papers.arxiv_2308_09344.counterexample_lemma_end_fin3`
    (`Papers/arxiv-2308.09344/Machine123And321Bounds.lean`): proves
    `perm213_fin3 ∈ pairMachineSortable 3 perm123 perm321` and `(perm213_fin3 2).val = 2`.
  - `Papers.arxiv_2308_09344.last_val_mem_of_mem_sort123_321`
    (`Papers/arxiv-2308.09344/Machine123And321Bounds.lean`): proves the sharp amended bound
    `(ω ⟨n - 1, _⟩).val ∈ {0, 1}` for all $n \ge 1$ with $n \neq 3$.

### 2. Formalization Notes on Open Conjectures and Clerical Typography

- **Section 5, Conjecture 5.1 (`paper_single_file.tex:873–880`)**: Conjecture 5.1 proposes two
  simultaneous equidistributions between $\mathrm{Sort}_n(132, 213)$ and $\mathrm{Sort}_n(213, 312)$
  for $1 \le i \le n$: (a) first-entry counts $|\{x \mid x_1 = i\}|$ and (b) maximum-position counts
  $|\{x \mid x_i = n\}|$. Exhaustive verification in
  `Papers/arxiv-2308.09344/Machine123And321Enum.lean` shows that both clauses hold for $n \le 3$
  (`baoCerbaiChoiGanZhangConjecture_le_three`) and the first-entry clause (a) continues to hold at
  $n = 4$ (`firstEntry_equidist_le_four`, refining `Equiv.Perm.BarilCerbaiKhalilVajnovszkiConjecture`
  via `firstEntry_equidist_imp_barilCerbaiKhalilVajnovszkiConjecture`), whereas clause (b) already
  differs at $n = 4$ (`not_baoCerbaiChoiGanZhangConjecture`):
  $\mathrm{Sort}_4(132, 213) = S_4 \setminus \{1243, 1324, 1342, 1423, 1432, 2143, 2314, 2431\}$
  (cardinality $16$) has maximum-position counts $(6, 3, 3, 4)$, while
  $\mathrm{Sort}_4(213, 312) = S_4 \setminus \{1243, 1324, 1342, 1423, 1432, 2143, 2413, 2431\}$
  (cardinality $16$) has maximum-position counts $(6, 2, 3, 5)$ (both share first-entry counts
  $(1, 3, 6, 6)$).
- **Minor clerical typography (handled transparently without altering mathematical content)**:
  - In Subsection 2.1 (`paper_single_file.tex:376`), the display formula for $\mathfrak{S}(x; y)$
    prints $|\mathrm{Ac}_{n-1}(x; y)|$ as the last factor, whereas the immediately following example
    $\mathfrak{S}(45231; 132) = 44332$ ($n = 5$, line 378) and all Section 3 plateau statements
    ($1 \le i \le n - 2$ accessing $|\mathrm{Ac}_{i+2}(x; y)|$ up to $i + 2 = n$, e.g.
    $\mathfrak{S}_3(132; 123) = 222$ on line 511 and $\mathfrak{S}_3(123; 132) = 222$ on line 558)
    include $j = n$ ($\mathrm{small}_1(x)$). `WestSignatures123.lean` formalizes the full length-$n$
    word `fullWestSignature` alongside the length-$(n - 1)$ `westSignature`.
  - In Section 4 (`paper_single_file.tex:806`), the unnumbered display equation following
    Proposition 4.1 repeats `132` from line 407 instead of `123`;
    `Machine123And321.lean` proves the intended Section 4 identity
    $\mathrm{Sort}_n(123, 321) = \mathrm{Sort}_n(123) \cap \mathrm{Av}_n(123)$
    (`sort123_321_eq_sort123_inter_avoids123`), while `Machine132And321.lean` proves line 407's
    $\mathrm{Sort}_n(132, 321) = \mathrm{Sort}_n(132) \cap \mathrm{Av}_n(123)$
    (`sort132_321_eq_sort132_inter_avoids123`).

## Source & Attribution

- **Title**: *On a conjecture on pattern-avoiding machines*
- **Author(s)**: Christopher Bao, Giulio Cerbai, Yunseo Choi, Katelyn Gan, Owen Zhang
- **Copyright**: Copyright © 2023 Christopher Bao, Giulio Cerbai, Yunseo Choi, Katelyn Gan, Owen Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09344 (`arXiv:2308.09344v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All definitions, lemmas, propositions, theorems, corollaries, and bijective constructions of `arXiv:2308.09344v2` are formalized inside `namespace Papers.arxiv_2308_09344` and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems and zero conditional hypotheses on the proved results:

1. **The $(132, 321)$-machine and Theorem 1.1**:
   - Characterizes $(132, 321)$-sortable permutations as $\mathrm{Sort}_n(132, 321) = \mathrm{Av}_n(123, 132^*)$ via left-to-right minimum persistence in the $(132, 321)$-stack (`sort132_321_eq_avoids_perm123_perm132Star`).
   - Characterizes containment of $132^*$ in $\mathrm{Av}_n(123)$ and $123^*$ in $\mathrm{Av}_n(132)$ via weak plateaus $|\mathrm{Ac}_i| = |\mathrm{Ac}_{i+1}| \le |\mathrm{Ac}_{i+2}|$ in the length-$n$ West signature, showing that West's generating-tree bijection restricts to an explicit equivalence $\mathrm{Av}_n(123, 132^*) \simeq \mathrm{Av}_n(132, 123^*)$ (`westBijectionRestrict132Star`).
   - Establishes the auxiliary recurrences $f_n = g_{n-1} - g_{n-2}$ and $\sum_{i=0}^{n-1} g_i g_{n-1-i} = g_n + f_n$ for $g_n = |\mathrm{Av}_n(132, 123^*)|$, proves equality with OEIS A102407 (`theorem_main`), and derives both the quadratic functional equation $z G(z)^2 + (z^2 - z - 1) G(z) + z + 1 = 0$ and the closed-form formal power series identity $2 z G(z) = (1 + z - z^2) - \sqrt{1 - 2z - 5z^2 - 2z^3 + z^4}$ over $\mathbb{Q}\llbracket z \rrbracket$ (`sort132_321_series_eq_posSqrt`), verifying initial terms $1, 2, 4, 10, 26, 72, 206, 606$ for $n = 1, \dots, 8$.
   - Formalizes Section 3.1's geometric proof via the left-to-right minima grid decomposition (`avoidsMeshPattern_perm132Star_iff_gridCell`), the complement-conjugated Rotem bijection $\mathrm{Av}_n(123) \simeq \{p : \mathrm{DyckWord} \mid p.\mathrm{semilength} = n\}$ (`rotemDyckWordEquiv`), and the explicit bijection between $\mathrm{Sort}_n(132, 321)$ and $dudu$-avoiding Dyck words of semilength $n$ (`sort132_321_equiv_dyckWord_avoidsDudu`).

2. **The $(123, 321)$-machine and Theorem 1.2**:
   - Proves $\mathrm{Sort}_n(123, 321) \subseteq \mathrm{Av}_n(123)$ (`avoids_perm123_of_mem_sort123_321`), the boundary constraints $x_1 \in \{n - 1, n\}$ (`first_val_mem_of_mem_sort123_321`) and $x_n \in \{1, 2\}$ for $n \neq 3$ (`last_val_mem_of_mem_sort123_321`, together with the $n = 3$ witness $213 \in \mathrm{Sort}_3(123, 321)$ in `counterexample_lemma_end_fin3`; see `## Formalization Notes`), the $n \ge 5$ position bounds and $\{1, 2\}$-swap invariance (`idx_max_lt_min_idx_one_two`, `idx_two_eq_idx_one_sub_one`, `stackSortWith_swapOneTwo`), the unconditional $\mathrm{inc}_{n+1}$ extension equivalence (`incLast_mem_sort123_321_iff`), the doubling recursion $|\mathrm{Sort}_n(123, 321)| = 2|\mathrm{Sort}_{n-1}(123, 321)|$ for $n \ge 5$ (`card_sort123_321_recurrence`), and the closed-form count $|\mathrm{Sort}_n(123, 321)| = 7 \cdot 2^{n-4}$ for $n \ge 4$ (`theorem_secondary`) as well as $2^{n-1}$ for $1 \le n \le 3$ (`card_sort123_321_closed_form`).

3. **Future Directions (Section 5)**:
   - The open Wilf-equivalence $|\mathrm{Sort}_n(132, 213)| = |\mathrm{Sort}_n(213, 312)|$ of Baril, Cerbai, Khalil, and Vajnovszki (2021) is stated in `PaperLib.Combinatorics.PermutationPattern.StackSorting` as `Equiv.Perm.BarilCerbaiKhalilVajnovszkiConjecture` (verified for $n \le 4$).
   - Conjecture 5.1 of `arXiv:2308.09344v2` is formalized as `BaoCerbaiChoiGanZhangConjecture`: its first-entry refinement holds for $n \le 4$ (`firstEntry_equidist_le_four`) and implies `BarilCerbaiKhalilVajnovszkiConjecture` (`firstEntry_equidist_imp_barilCerbaiKhalilVajnovszkiConjecture`), whereas the combined two-clause statement fails at $n = 4$ on the maximum-position clause (`not_baoCerbaiChoiGanZhangConjecture`; see `## Formalization Notes`).

## Module Map

### Shared `PaperLib` Prerequisites (`PaperLib/Combinatorics/PermutationPattern/`)
- `MeshPattern.lean`: Brändén–Claesson mesh patterns on `Equiv.Perm (Fin n)`, bivincular patterns $123^*$ and $132^*$, and consecutive index/value characterizations.
- `StackSorting.lean`: Right-greedy $T$-avoiding stack-sorting on lists and permutations, West's stack-sorting map $s$, Knuth's $231$-avoidance theorem, two-stack machines $(\sigma, \tau)$, and `BarilCerbaiKhalilVajnovszkiConjecture`.
- `WestBijection.lean`: Active insertion sites, smallest-$k$ restrictions $\mathrm{small}_k$, West generating-tree signatures, and West's bijection $\mathrm{Av}_n(123) \simeq \mathrm{Av}_n(132)$.

### Paper Modules (`Papers/arxiv-2308.09344/`)
- `Machine132And321.lean`: Section 3 stack invariants, Lemmas 3.1, 3.4, 3.5, Propositions 3.2, 3.3, 3.6, and Theorem 3.7 ($\mathrm{Sort}_n(132, 321) = \mathrm{Av}_n(123, 132^*)$).
- `WestSignatures123.lean`: Lemmas 3.8–3.9, Propositions 3.10–3.11, and Theorem 3.12 (weak-plateau characterization of $132^*$ containment in $\mathrm{Av}_n(123)$).
- `WestRestriction.lean`: Lemmas 3.13–3.14, Propositions 3.15–3.16, and Theorems 3.17–3.18 (weak-plateau characterization of $123^*$ containment in $\mathrm{Av}_n(132)$ and restriction of West's bijection).
- `WestEnumeration.lean`: Lemmas 3.19–3.20 ($f_n$ and $g_n$ recurrences), OEIS A102407 sequence `a102407`, and formal power series quadratic/discriminant equations.
- `GridDecomposition.lean`: Section 3.1 left-to-right minima grid decomposition $C_{i, j} = H_i \cap B_j$, Proposition 3.21 (`\label{ltrmin dec}`), and northeast cell emptiness.
- `DyckBijection.lean`: Section 3.1 complement-conjugated Rotem bijection, $n = 11$ example verification, $dudu$-avoidance characterization, and $\mathrm{Sort}_n(132, 321)$ Dyck-path bijection.
- `Machine123And321.lean`: Section 4 Proposition 4.1 ($\mathrm{Sort}_n(123, 321) \subseteq \mathrm{Av}_n(123)$) and reduction to $\mathrm{Sort}_n(123) \cap \mathrm{Av}_n(123)$.
- `Machine123And321Bounds.lean`: Section 4 Lemma 4.2 ($x_1 \in \{n - 1, n\}$) and Lemma 4.3 ($x_n \in \{1, 2\}$ for $n \neq 3$, plus the $n = 3$ witness $213$).
- `Machine123And321Swap.lean`: Section 4 Lemmas 4.4–4.5, Corollary 4.6 ($\mathrm{swap}$-invariance for $n \ge 5$), and $n = 4$ sharpness witness $3241$.
- `Machine123And321Enum.lean`: Section 4 Proposition 4.7 ($\mathrm{inc}_{n+1}$ characterization), doubling recursion, Theorem 1.2, and Section 5 Conjecture 5.1 analysis.
- `MainTheorem.lean`: End-to-end synthesis of Theorem 1.1 (recurrence, Dyck-path count, `PowerSeries.posSqrt` closed form, and Table 2 values) and Theorem 1.2.
- `Papers/arxiv_2308_09344/`: Top-level umbrella re-exporting all modules of `Papers.arxiv_2308_09344`.
