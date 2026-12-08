# Sign-Balanced Pattern-Avoiding Permutation Classes (`arXiv:2306.00033v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies found when formalizing the compiled LaTeX source
`main.tex` (`arXiv:2306.00033v1`). All main theorem, proposition,
and example statements in the paper remain true as stated.

### 1. Value-swap maps in the proofs of Propositions 3.6 and 3.7

- **Source location**: `main.tex` (`arXiv:2306.00033v1`), proof of
  Proposition 3.6 (line 290) and proof of Proposition 3.7 (line 303).
- **Note**:
  1. In the proof of Proposition 3.6 (`2 < i < k + 1` in 1-indexed notation), for each
     $m \in \{1, \ldots, k - i + 1\}$, the proof asserts that exchanging the entries of value
     $k - i + 2$ and $m$ gives a bijection from $\Omega^m$ to $\Omega_1$ inside
     $X^{(i)} \subseteq S_{k+1}(1243, 2143)$. However, swapping these two values can create an
     occurrence of `1243` or `2143`:
     - At $k = 5$, $i = 3$, $m = 1$ (0-indexed $i = 2$, $m = 0$), the permutation
       $\pi = 456213$ lies in $\Omega_1 \subseteq X^{(3)} \subseteq S_6(1243, 2143)$, while
       exchanging values $4$ and $1$ produces $156243$, which contains the pattern `1243` at
       1-indexed positions $(1, 4, 5, 6)$ (`not_mapsTo_swapValues1243_omegaOne_to_omegaM`).
     - In the reverse direction, at $k = 6$, $i = 3$, $m = 3$ (0-indexed $i = 2$, $m = 2$), the
       permutation $\pi = 3671245$ lies in $\Omega^3 \subseteq X^{(3)} \subseteq S_7(1243, 2143)$,
       while exchanging values $5$ and $3$ yields $5671243$, which contains `1243` at positions
       $(4, 5, 6, 7)$ (`not_mapsTo_swapValues1243_omegaM_to_omegaOne`,
       `not_bijOn_swapValues1243_omegaM_omegaOne`).
  2. Dually, in the proof of Proposition 3.7 (`1 < i < k` in 1-indexed notation), for each
     $m \in \{k - i + 2, \ldots, k\}$, the proof asserts that exchanging the entries of value
     $k - i + 1$ and $m$ gives a bijection from $\Omega^m$ to $\Omega_1$ inside
     $X^{(i)} \subseteq S_{k+1}(1423, 1432)$. Again, this value swap need not preserve
     $\{1423, 1432\}$-avoidance:
     - At $k = 5$, $i = 4$, $m = 3$ (0-indexed $i = 3$, $m = 2$), $\pi = 354612$ lies in
       $\Omega_1 \subseteq X^{(4)} \subseteq S_6(1423, 1432)$, while exchanging values $3$ and $2$
       produces $254613$, which contains `1432` at positions $(1, 2, 3, 6)$
       (`not_mapsTo_swapValues1423_omegaOne_to_omegaM`).
     - In the reverse direction, at $k = 6$, $i = 5$, $m = 6$ (0-indexed $i = 4$, $m = 5$),
       $\pi = 3245716$ lies in $\Omega^6 \subseteq X^{(5)} \subseteq S_7(1423, 1432)$, while
       exchanging values $2$ and $6$ produces $3645712$, which contains `1423` at positions
       $(1, 2, 3, 4)$ (`not_mapsTo_swapValues1423_omegaM_to_omegaOne`,
       `not_bijOn_swapValues1423_omegaM_omegaOne`).
- **Resolution and repaired proof**: Both Proposition 3.6 and Proposition 3.7 remain true as stated.
  Instead of relating $\Omega^m$ to $\Omega_1$ via a value swap, each individual piece $\Omega_1$
  and $\Omega^m$ in Proposition 3.6 (`2 < i < k + 1` in 1-indexed notation, so at least two
  positions precede the maximum $k + 1$) is directly sign-balanced via the sign-reversing involution
  that swaps the first two positions $(1, 2)$ (`isSignBalanced_omegaOne1243`,
  `isSignBalanced_omegaM1243` in `Papers/arxiv_2306_00033/LengthFourProp36.lean`). Dually, in
  Proposition 3.7 (`1 < i < k` in 1-indexed notation, so at least two positions follow $k + 1$),
  each $\Omega_1$ and $\Omega^m$ is directly sign-balanced via the sign-reversing involution that
  swaps the last two positions $(k, k + 1)$ (`isSignBalanced_omegaOne1423`,
  `isSignBalanced_omegaM1423` in `Papers/arxiv_2306_00033/LengthFourPart2.lean`).
- **Lean declarations**: `swapValues1243`, `not_mapsTo_swapValues1243_omegaOne_to_omegaM`,
  `not_mapsTo_swapValues1243_omegaM_to_omegaOne`, `not_bijOn_swapValues1243_omegaM_omegaOne`,
  `swapValues1423`, `not_mapsTo_swapValues1423_omegaOne_to_omegaM`,
  `not_mapsTo_swapValues1423_omegaM_to_omegaOne`, `not_bijOn_swapValues1423_omegaM_omegaOne`,
  `isSignBalanced_omegaOne1243`, `isSignBalanced_omegaM1243`, `isSignBalanced_omegaOne1423`,
  `isSignBalanced_omegaM1423`.

## Source & Attribution

- **Title**: *Sign-Balanced Pattern-Avoiding Permutation Classes*
- **Author(s)**: Junyao Pan, Pengfei Guo
- **Copyright**: Copyright © 2023 Junyao Pan, Pengfei Guo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00033 (`arXiv:2306.00033`, version `arXiv:2306.00033v1`);
  arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

- **Scope**: Complete formalization of every definition, example, lemma, proposition, corollary,
  question, and theorem in `main.tex` (`arXiv:2306.00033v1`),
  covering Sections 1–3 in full (including Lemma 2.7 / Simion–Schmidt Proposition 17, Lemma 2.8 /
  Erdős–Szekeres theorem, Propositions 3.1–3.7, Theorems 1.2–1.3, Question 1.1, and Example 3.8).
- **Proof notes**: In Propositions 3.6 and 3.7, the source text suggests exchanging two values to
  build bijections $\Omega^m \to \Omega_1$, which need not preserve pattern avoidance (see
  `## Formalization Notes`). Both propositions and Theorem 1.3 hold unconditionally and
  are proved directly via adjacent-position sign-reversing involutions on each $\Omega_1$ and
  $\Omega^m$ subset together with maximum-removal induction on the boundary fibers.
- **Reused library components**: `PaperLib.Combinatorics.PermutationPattern` (`PatternPerm`,
  `Catalan`, `SchroderPatterns`, `SkewSum`), `PaperLib.Order.Monotone.ErdosSzekeres`, and
  `TauCeti.GroupTheory.Perm.Inversion`.

## Section-to-Module Mapping

| Source Section | Main Results | Lean Module | Key Declarations |
|---|---|---|---|
| Section 1 | Inversions, sign-balance, $S_n(R)$, examples (`24153`, `53412`) | `Papers/arxiv_2306_00033/Preliminaries.lean` | `inversionCount`, `noninversionCount`, `IsSignBalanced`, `avoidsAllFinset`, `avoidsPermFinset`, `perm132_le_perm24153`, `perm53412_avoids_perm132` |
| Section 1 (Question 1.1) | Question 1.1 (existence of sign-balanced $S_n(R)$ for all $n > 1$) | `Papers/arxiv_2306_00033/LengthThree.lean` | `exists_nonempty_signBalanced_avoidsAllFinset` |
| Section 1 (Theorem 1.2) | Theorem 1.2 (complete $S_3$ classification) | `Papers/arxiv_2306_00033/LengthThree.lean` | `forall_isSignBalanced_avoidsAllFinset_length_three_iff`, `forall_isSignBalanced_avoidsPermFinset_iff` |
| Section 1 (Theorem 1.3) | Theorem 1.3 (12 sign-balanced length-4 pairs) | `Papers/arxiv_2306_00033/LengthFourPart2.lean` | `theorem13PatternPairs`, `isSignBalanced_theorem13PatternPairs`, `isSignBalanced_theorem13_classes`, `isSignBalanced_avoidsPermFinset_theorem13_classes` |
| Section 2 | Direct/skew sums, dihedral ops, Lemmas 2.1–2.6, Cor. 2.5, Lemma 2.8 | `Papers/arxiv_2306_00033/Preliminaries.lean` | `permDirectSum`, `permSkewSum`, `permReverse`, `permComplement`, `sign_mul_swap`, `sign_insertMax`, `avoidsAllFinset_complement`, `sign_permSkewSum`, `erdos_szekeres_real` |
| Section 2 (Lemma 2.7) | Lemma 2.7 (Simion–Schmidt 4-pattern $S_3$ classification) | `Papers/arxiv_2306_00033/LengthThree.lean` | `simionSchmidtCandidates`, `card_avoidsAllFinset_eq_zero_of_perm123_perm321_subset`, `card_avoidsAllFinset_eq_two_of_not_perm123_perm321_subset` |
| Section 3 (Propositions 3.1–3.4) | Propositions 3.1–3.4 (length-3 pairs and 4-sets) | `Papers/arxiv_2306_00033/LengthThree.lean` | `isSignBalanced_avoidsAllFinset_perm132_perm231`, `isSignBalanced_avoidsAllFinset_perm123_perm213`, `isSignBalanced_avoidsAllFinset_perm123_perm321`, `forall_isSignBalanced_avoidsAllFinset_card_four_iff` |
| Section 3 (Proposition 3.5) | Proposition 3.5 (`{1234, 3214}` symmetry orbit) | `Papers/arxiv_2306_00033/LengthFour.lean` | `isSignBalanced_avoidsAllFinset_perm1234_perm3214`, `prop35PatternPairs`, `isSignBalanced_of_mem_prop35PatternPairs` |
| Section 3 (Proposition 3.6) | Proposition 3.6 (`{1243, 2143}` symmetry orbit, $\Omega_1/\Omega^m$) | `Papers/arxiv_2306_00033/LengthFourProp36.lean` | `omegaOne1243`, `omegaM1243`, `isSignBalanced_omegaOne1243`, `isSignBalanced_omegaM1243`, `isSignBalanced_avoidsAllFinset_perm1243_perm2143`, `prop36PatternPairs` |
| Section 3 (Proposition 3.7, Example 3.8) | Proposition 3.7 (`{1423, 1432}` orbit), value-swap counterexamples, Example 3.8 | `Papers/arxiv_2306_00033/LengthFourPart2.lean` | `omegaOne1423`, `omegaM1423`, `isSignBalanced_avoidsAllFinset_perm1423_perm1432`, `not_mapsTo_swapValues1243_omegaOne_to_omegaM`, `not_bijOn_swapValues1423_omegaM_omegaOne`, `card_fiberMaxPos_five_perm1324_perm2143`, `exists_not_isSignBalanced_perm1324_perm2143_and_perm4231_perm3412` |
| Umbrella | Re-exports all paper modules | `Papers/arxiv_2306_00033/` | `Papers.arxiv_2306_00033` |
