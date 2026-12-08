# Permutation Patterns of the Iterated Syracuse Function (`arXiv:2308.00644v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Melvyn B. Nathanson**, *Permutation Patterns of the Iterated Syracuse Function* (`arXiv:2308.00644v1`; Integers 24A (2024), \#A14, pp. 1–24), verified entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Permutation Patterns of the Iterated Syracuse Function*
- **Author(s)**: Melvyn B. Nathanson
- **Copyright**: Copyright © 2023 Melvyn B. Nathanson (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00644 (`arXiv:2308.00644v1`); Integers 24A (2024), \#A14, pp. 1--24
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, theorems, and corollaries in `main.tex` (Sections 1–6) are formalized inside `namespace Papers.arxiv_2308_00644` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). The Collatz conjecture itself appears only as `Nat.CollatzConjecture` in the verified equivalences of Section 1 and Section 6.

Every numbered theorem, lemma, and corollary in Sections 1–6 holds as stated and is proved without missing assumptions; two minor slips in a proof step (`Section 2`) and an introductory characterization sentence (`Section 6`) are verified with explicit counterexamples and proved repairs under [Formalization Notes](#formalization-notes).

## Formalization Notes

1. **Section 2 Corollary proof on exceptional preimages $\mathcal{R}_0$ of $1$ (`main.tex:445–447`, `arXiv:2308.00644v1`)**:
   - **Context**: The Section 2 Corollary (`main.tex:427–439`) holds as stated (`corollary_pair_triple_densities`), showing $d_\Omega(A) = 1/2$ and $d_\Omega(B) = 1/2$. In the proof (`main.tex:445–447`), the asserted equivalence between $(m, S(m))$ having pattern $(2, 1)$ and $(m, S(m), S^2(m))$ having pattern $(2, 1, 3)$, $(3, 1, 2)$, or $(3, 2, 1)$ omits the exceptional preimage family $\mathcal{R}_0 = \{r_k : k \ge 1\} = \{5, 21, 85, \dots\}$ (where $r_k = \sum_{i=0}^k 4^i$), for which $m > 1$ and $S(m) = 1 = S^2(m)$, so $(m, S(m)) = (m, 1)$ has pattern $(2, 1)$ while $(m, S(m), S^2(m)) = (m, 1, 1)$ does not have distinct coordinates.
   - **Counterexamples** (under standard Lean axioms): `erratum_sec2_proof_counterexample_five` ($m = 5$), `erratum_sec2_proof_counterexample_rSeq` (all $r_k$ for $k \ge 1$), and `erratum_sec2_proof_not_iff` (negating the universal equivalence on $\Omega$) in [PairsAndNonFive.lean](Papers/arxiv_2308_00644/PairsAndNonFive.lean).
   - **Repair & downstream proof**: `mem_pair21TripleSet_iff` and `pair21TripleSet_eq` prove $B = \mathrm{syracusePatternSet}\,(2,1) \setminus \mathcal{R}_0$. Since $\mathcal{R}_0$ has relative density $0$ in $\Omega$ (`hasRelativeDensity_r0Set_zero` in [DensityDefs.lean](Papers/arxiv_2308_00644/DensityDefs.lean)), `HasRelativeDensity.diff_r0Set_omega` yields `corollary_pair_triple_densities` ($d_\Omega(A) = 1/2$ and $d_\Omega(B) = 1/2$).

2. **Section 6 dropping-time characterization prose (`main.tex:1433–1437`, `arXiv:2308.00644v1`)**:
   - **Context**: In the paragraph preceding the Dropping Time Theorem (`main.tex:1433–1437`), the prose writes that for odd $m > 1$, $D(m) > k$ if and only if $S^i(m) \neq 1$ for $1 \le i \le k$ and $(m, S(m), \dots, S^k(m))$ does **not** have permutation pattern $(1, a_2, \dots, a_{k+1})$. As written, `"not"` reverses the condition (since rank $1$ at coordinate $0$ forces $m < S^i(m)$ for $1 \le i \le k$, hence $D(m) > k$ rather than $D(m) \le k$), and for general $k$ the forward direction also requires pairwise distinctness of $(m, S(m), \dots, S^k(m))$ above $1$. (The Dropping Time Theorem itself at $k = 1, 2, 3$ holds unconditionally.)
   - **Counterexamples** (under standard Lean axioms): `erratum_sec6_droppingTime_counterexample_nine` ($m = 9$, $k = 1$, where $S(9) = 7 < 9$), `erratum_sec6_droppingTime_counterexample_seven` ($m = 7$, $k = 1$, where $S(7) = 11 > 7$), `erratum_sec6_prose_counterexamples`, and `erratum_sec6_prose_not_iff` in [DroppingTime.lean](Papers/arxiv_2308_00644/DroppingTime.lean).
   - **Repair & downstream proofs**: `coe_lt_droppingTime_of_hasInitialStartsWithOne` gives the unconditional forward soundness from `(1, a_2, ..., a_{k+1})` to $D(m) > k$ and $S^i(m) \neq 1$; `coe_lt_droppingTime_and_inj_iff_hasInitialStartsWithOne` proves the exact general equivalence under `Function.Injective (syracuseTuple (k + 1) m)`; and for $k \le 3$, `injective_syracuseTuple_of_coe_lt_droppingTime_le_three` deduces orbit distinctness unconditionally from the nonexistence of nontrivial odd $1$-, $2$-, and $3$-cycles (`SyracuseDefs.lean`), giving the unconditional equivalences `coe_lt_droppingTime_iff_hasInitialStartsWithOne_of_le_three`, `one_lt_droppingTime_iff`–`droppingTime_le_three_iff` used in `theorem_dropping_time` and `theorem_dropping_time_real`.

## Mathematical Carriers & Upstream Reuse

- **Syracuse & Collatz dynamics**: Formalized directly on `Nat.collatzSyracuseStep`, `Nat.collatzClassicStep`, `Nat.collatzStep`, and `Nat.CollatzConjecture` from `PaperLib.NumberTheory.Collatz.Accelerated` (and `StoppingTime`, `Basic`).
- **Permutation patterns**: Uses `PatternPerm`, `IsOrderIsomorphic`, `PatternPerm.ofTuple`, `PatternPerm.ofList`, `PatternPerm.appendTop`, and canonical small patterns from `PaperLib.Combinatorics.PermutationPattern.SmallPatterns` (and `Defs`).
- **Asymptotic & residue-class densities**: Built directly on `ProbabilityTheory.natInitialCount`, `ProbabilityTheory.natInitialDensity`, and `ProbabilityTheory.HasAsymptoticDensity` from `PaperLib.Combinatorics.Additive.ProgressionDensity`.

## Module Map

- [Papers/arxiv_2308_00644/](Papers/arxiv_2308_00644/): Umbrella export module for `Papers.arxiv_2308_00644`.
- [Papers/arxiv_2308_00644/SyracuseDefs.lean](Papers/arxiv_2308_00644/SyracuseDefs.lean): Odd integer domain `omegaSet`, geometric sequence `rSeq`, exceptional preimage set `r0Set`, modular step evaluations, preimage characterization of $1$, nonexistence of nontrivial odd 1-, 2-, and 3-cycles, Collatz equivalences (`collatzConjecture_iff_syracuse_odd`, `collatzConjecture_iff_classic_odd`, `collatzConjecture_iff_step_odd`), increasing-decreasing patterns `HasIncDecPattern` / `IsWildlyIncDec` (with concrete witness `hasIncDecPattern_collatzSyracuseStep_seven`), and `droppingTime` (`droppingTime_eq_coe_iff`, `droppingTime_eq_top_iff`).
- [Papers/arxiv_2308_00644/PatternDefs.lean](Papers/arxiv_2308_00644/PatternDefs.lean): Unique sorting permutation (`existsUnique_perm_sorting`), length-4 permutation constants, Syracuse orbit tuples `syracuseTuple`, `HasSyracusePattern`, `syracusePatternSet`, disjointness, and pattern-extension heredity (`hasSyracusePattern_of_appendTop`, `not_exists_hasSyracusePattern_appendTop`).
- [Papers/arxiv_2308_00644/DensityDefs.lean](Papers/arxiv_2308_00644/DensityDefs.lean): Counting functions (`countingFn`, `gamma`, `droppingCount`), `HasRelativeDensity`, `HasPermDensity`, equivalence with `ProbabilityTheory.HasAsymptoticDensity`, residue-class relative densities, finite-modification invariance, and density zero of `r0Set` (`hasRelativeDensity_r0Set_zero`).
- [Papers/arxiv_2308_00644/CongruenceFiveLemmas.lean](Papers/arxiv_2308_00644/CongruenceFiveLemmas.lean): Congruence-class orbit lemmas `syracuse_lemma_1`–`syracuse_lemma_4` and the partition relative density lemma (`relativeDensity_partition_of_subsets`).
- [Papers/arxiv_2308_00644/PairsAndNonFive.lean](Papers/arxiv_2308_00644/PairsAndNonFive.lean): Full pair pattern theorem (`theorem_pairs`, `theorem_pairs_densities`), Section 2 Corollary proof counterexamples and repaired density (`erratum_sec2_proof_counterexample_five`, `erratum_sec2_proof_counterexample_rSeq`, `erratum_sec2_proof_not_iff`, `pair21TripleSet_eq`, `corollary_pair_triple_densities`), 5-class partition for $m \not\equiv 5 \pmod 8$ (`odd_not_mod_eight_eq_five_partition`), and full triple-pattern theorem for $m \not\equiv 5 \pmod 8$ (`theorem_triples_not_five`, `theorem_triples_not_five_densities`).
- [Papers/arxiv_2308_00644/TriplesFive.lean](Papers/arxiv_2308_00644/TriplesFive.lean): Level-$k$ congruence approximations, Beatty/Sturmian subset thinning (`exists_subset_hasRelativeDensity_of_le`), triple dichotomy and densities for $m \equiv 5 \pmod 8$ (`theorem_triples_five`), and full length-3 pattern theorem (`theorem_triples`).
- [Papers/arxiv_2308_00644/Quadruples.lean](Papers/arxiv_2308_00644/Quadruples.lean): Modular triple characterizations, quadruple extensions of $(1, 2, 3)$ (`theorem_quad_123`), $(1, 3, 2)$ (`theorem_quad_132`), and $(2, 1, 3)$ (`theorem_quad_213`), non-occurrence of $(1, 3, 4, 2)$, $(1, 4, 2, 3)$, $(1, 4, 3, 2)$, and $(2, 1, 4, 3)$, and impossible patterns for all lengths $n \ge 4$ (`exists_impossible_syracusePattern`).
- [Papers/arxiv_2308_00644/DroppingTime.lean](Papers/arxiv_2308_00644/DroppingTime.lean): Patterns starting with $1$ (`StartsWithOnePattern`, `HasInitialStartsWithOne`), Section 6 prose characterization counterexamples (`erratum_sec6_droppingTime_counterexample_nine`, `erratum_sec6_droppingTime_counterexample_seven`, `erratum_sec6_prose_counterexamples`, `erratum_sec6_prose_not_iff`) and repaired equivalence (`coe_lt_droppingTime_and_inj_iff_hasInitialStartsWithOne`), unconditional $k = 1, 2, 3$ characterizations, and dropping-time density limits $1/2$, $5/8$, $3/4$ (`theorem_dropping_time`, `droppingCount_eq_card_real_le`, `theorem_dropping_time_real`).

## Source Correspondence

| Compiled Source Item (`main.tex`) | Formalized Declaration(s) (`Papers.arxiv_2308_00644`) |
| :--- | :--- |
| Section 1, $S(m)$, $S(m)=1$, Collatz equivalences | `omegaSet`, `rSeq`, `r0Set`, `collatzSyracuseStep_eq_one_iff`, `collatzConjecture_iff_syracuse_odd`, `collatzConjecture_iff_classic_odd`, `collatzConjecture_iff_step_odd` |
| Section 1, increasing-decreasing patterns & $(7,13,18,11)$ | `HasIncDecPattern`, `IsWildlyIncDec`, `hasIncDecPattern_collatzSyracuseStep_seven`, `existsUnique_perm_sorting`, `example_tuple_7_13_18_11` |
| Section 1, $\Gamma_\sigma(M)$, $d_n(\sigma)$, $n \ge 4$ impossibility | `gamma`, `HasPermDensity`, `hasSyracusePattern_of_appendTop`, `not_exists_hasSyracusePattern_appendTop`, `exists_impossible_syracusePattern` |
| Section 1, Theorem | `theorem_triples`, `syracusePatternSet_perm123_eq`..`syracusePatternSet_perm321_eq_union` |
| Section 2, Theorem | `syracusePatternSet_perm12_eq`, `syracusePatternSet_perm21_eq`, `theorem_pairs`, `theorem_pairs_densities` |
| Section 2, Corollary | `pair12TripleSet_eq`, `pair21TripleSet_eq`, `erratum_sec2_proof_counterexample_five`, `erratum_sec2_proof_not_iff`, `corollary_pair_triple_densities` |
| Section 3, Theorem | `nonFiveClass`, `odd_not_mod_eight_eq_five_partition`, `not_hasSyracusePattern_perm312_of_mod_eight_ne_five`, `theorem_triples_not_five`, `theorem_triples_not_five_densities` |
| Section 4, Lemmas 1–4 (`\label{Syracuse:lemma:1}`–`4`) | `syracuse_lemma_1`, `syracuse_lemma_2`, `syracuse_lemma_3`, `syracuse_lemma_4` |
| Section 4, Lemma | `relativeDensity_partition_of_subsets` |
| Section 4, Theorem | `hasRelativeDensity_r0Set_zero`, `mod_eight_eq_five_pattern_or_r0Set`, `approx321`, `approx312`, `theorem_triples_five` |
| Section 5, Theorem | `theorem_quad_123`, `syracusePatternSet_perm1234_eq`..`syracusePatternSet_perm1342_eq` |
| Section 5, Theorem | `theorem_quad_132`, `syracusePatternSet_perm1324_eq`..`syracusePatternSet_perm1432_eq` |
| Section 5, Theorem | `theorem_quad_213`, `syracusePatternSet_perm2134_eq`..`syracusePatternSet_perm2143_eq` |
| Section 6, dropping time $D(m)$ & characterization | `droppingTime`, `droppingTime_eq_coe_iff`, `droppingTime_eq_top_iff`, `collatzConjecture_iff_droppingTime_lt_top`, `StartsWithOnePattern`, `HasInitialStartsWithOne`, `coe_lt_droppingTime_and_inj_iff_hasInitialStartsWithOne`, `erratum_sec6_prose_counterexamples`, `erratum_sec6_prose_not_iff` |
| Section 6, Dropping Time Theorem ($k=1,2,3$) | `droppingCount`, `droppingTime_le_one_density`, `droppingTime_le_two_density`, `droppingTime_le_three_density`, `theorem_dropping_time`, `droppingCount_eq_card_real_le`, `theorem_dropping_time_real` |
