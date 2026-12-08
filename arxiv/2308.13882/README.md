# Variations on Shuffle Squares (`arXiv:2308.13882v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All main statements in *Variations on shuffle squares* (`arXiv:2308.13882v2`) hold as intended. Below are two minor notational and proof-branch discrepancies noted during formalization:

### 1. Word-Length Index $E_n$ vs. $E_{2n}$ in Section 2.4

- **Location**: `Variations.tex`, Section 2.4, line 216 (`arXiv:2308.13882v2`).
- **Note**: Line 216 defines $E_n$ as "the set of all even $k$-ary words of length $n$" and forms the bipartite graph $G_n$ on $(E_n, S_n)$ with edges $(W, \gamma)$ whenever $W$ is a shuffle $\gamma$-square. Because every shuffle $\gamma$-square for $\gamma \in S_n$ splits into two disjoint subwords of length $n$, its total length is $2n$ (`Papers.arxiv_2308_13882.IsShufflePermSquare.length_eq`). Taking literal length $n$ leaves $E_n$ with no shuffle $\gamma$-squares for $n \ge 1$ (and empty when $n$ is odd), whereas the rest of Section 2.4 (e.g., $m_2(n) \le n$ on line 218 and double-occurrence words of length $2k$ for $m_k(k)$ on line 234) uses even $k$-ary words of length $2n$.
- **Lean witnesses and resolution**:
  - `Papers.arxiv_2308_13882.not_isShufflePermSquare_length_two` (`Papers/arxiv_2308_13882/CoveringNumbers.lean`) proves that the even binary word `[0, 0]` of literal length $2$ is not a shuffle $\gamma$-square for any $\gamma \in S_2$.
  - `Papers.arxiv_2308_13882.not_even_count_of_length_three` (`Papers/arxiv_2308_13882/CoveringNumbers.lean`) proves that no ternary word of literal length $3$ has even letter multiplicities.
  - `Papers.arxiv_2308_13882.evenWords k n` formalizes the intended class $E_{2n}$ of even $k$-ary words of length $2n$.

### 2. Omitted Boundary Branches in the Case 3 Proof of Proposition 1

- **Location**: `Variations.tex`, Section 2.2, Proposition 1 (`\label{Proposition Four 1's Cyclic}`, line 150), Case 3 proof (line 165) (`arXiv:2308.13882v2`).
- **Note**: Proposition 1 holds unconditionally as stated (`Papers.arxiv_2308_13882.exists_cyclic_shift_isShuffleSquare_of_count_true_le_four` and `Papers.arxiv_2308_13882.exists_cyclic_perm_isShuffleSquare_of_count_true_le_four`). In Case 3, for $W = \mathtt{11}\mathtt{0}^a\mathtt{1}\mathtt{0}^b\mathtt{1}\mathtt{0}^c$ with $r = \frac{a+b+c}{2}$, the proof treats only $a \le r \le a + b$ (via the 1-step shift $W' = \mathtt{1}\mathtt{0}^a\mathtt{1}\mathtt{0}^b\mathtt{1}\mathtt{0}^c\mathtt{1}$) and $r < a$ (via $W$), omitting the regime $r > a + b$ (where $W'$ need not be a shuffle square, whereas $W$ itself splits directly into two copies of $\mathtt{11}\mathtt{0}^r$) and abbreviating the $b = 0$ subcase when $r < a$ (where $W = \mathtt{11}\mathtt{0}^a\mathtt{11}\mathtt{0}^c$ need not itself be a shuffle square, though rotating by $2$ yields $\mathtt{0}^a\mathtt{11}\mathtt{0}^c\mathtt{11}$).
- **Lean witnesses and resolution**:
  - `Papers.arxiv_2308_13882.not_isShuffleSquare_1010100001` and `Papers.arxiv_2308_13882.isShuffleSquare_1101010000` (`Papers/arxiv_2308_13882/CyclicShuffleSquares.lean`) witness the $r > a + b$ branch at $(a, b, c) = (1, 1, 4)$ ($r = 3$).
  - `Papers.arxiv_2308_13882.not_isShuffleSquare_11000110` and `Papers.arxiv_2308_13882.isShuffleSquare_rotate_11000110` (`Papers/arxiv_2308_13882/CyclicShuffleSquares.lean`) witness the $r < a, b = 0$ branch at $(a, b, c) = (3, 0, 1)$ ($r = 2$).
  - `Papers.arxiv_2308_13882.exists_cyclic_shift_isShuffleSquare_of_count_true_le_four` supplies complete proofs for all branches.

## Source & Attribution

- **Title**: *Variations on shuffle squares*
- **Author(s)**: Jarosław Grytczuk, Bartłomiej Pawlik, Mariusz Pleszczyński
- **Copyright**: Copyright © 2023 Jarosław Grytczuk, Bartłomiej Pawlik, Mariusz Pleszczyński (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.13882 (`arXiv:2308.13882v2`); arXiv `math.CO` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, propositions, theorems, corollaries, concrete examples, table evaluations, and structural relations in *Variations on shuffle squares* (`arXiv:2308.13882v2`), proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`):

- **External prerequisite proved unconditionally**: Theorem 1 of the paper (the Goldberg–West necklace splitting theorem) is formalized under standard Lean axioms in `PaperLib.Combinatorics.Words.NecklaceSplitting` (`List.IsEvenWord.exists_isFairSplitting_le`, `List.IsEvenWord.exists_alternating_isFairSplitting_eq`, `List.IsEvenWord.exists_three_factor_splitting`, `List.IsEvenWord.exists_four_factor_splitting`) and imported directly.
- **Open conjectures**: The paper's three open conjectures—Conjecture 1 (`BinaryShuffleAntiSquareConjecture`), Conjecture 2 (`TernaryDihedralConjecture`), and Conjecture 3 (`LinearCoveringConjecture`)—are formalized as explicit `Prop` definitions accompanied by proved equivalences (such as $s_{2n} = 0$ for all $n \ge 12$) and conditional implications (such as $m_3(n) \le 2n$ and $m_3(n) \le \lfloor \frac{3}{2}n \rfloor + 1$ under `TernaryDihedralConjecture`).
- **Final remarks**: Section 3 of the preprint (*Final remarks*, discussing open directions on Gauss codes, DNA sequencing digraphs, and circle graphs) poses open questions without theorem statements.

All paper declarations live inside `namespace Papers.arxiv_2308_13882` under `Papers/arxiv_2308_13882/`.

## Module Structure

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_13882/` | Umbrella export | Re-exports all modules in `Papers.arxiv_2308_13882` |
| `Papers/arxiv_2308_13882/Defs.lean` | Section 2.1 | `IsSquareWord`, `IsShuffleOf`, `IsShuffleSquare`, `isShuffleSquareBool`, `instDecidableIsShuffleSquare`, `sublist_attic_mathematics`, `isInfix_thema_mathematics`, `isSquareWord_hotshots`, `isShuffleSquare_tuteurer` |
| `Papers/arxiv_2308_13882/PermSquares.lean` | Section 2.1 | `permuteWord`, `ArePermSimilar`, `IsPermSquare`, `IsShufflePermSquare`, `exists_isShufflePermSquare_of_forall_even_count`, `permuteWord_sword`, `arePermSimilar_braze_zebra` |
| `Papers/arxiv_2308_13882/CyclicShuffleSquares.lean` | Section 2.2 (Theorem 2, Proposition 1) | `IsCyclicPerm`, `exists_cyclic_isShufflePermSquare`, `exists_cyclic_shift_isShuffleSquare_of_count_true_le_four`, `exists_cyclic_perm_isShuffleSquare_of_count_true_le_four` |
| `Papers/arxiv_2308_13882/ShuffleAntiSquares.lean` | Section 2.2 (Table 1, Conjecture 1) & Appendix A | `IsShuffleAntiSquare`, `cyclicShifts`, `cyclicShuffleSquareCount`, `evenBinaryWords`, `minCyclicShuffleSquareCount`, `minCyclicShiftWords`, `BinaryShuffleAntiSquareConjecture`, `binaryShuffleAntiSquareConjecture_iff_minCount_eq_zero`, `antiSquare24`, `antiSquare26List`, `antiSquare28Sample` |
| `Papers/arxiv_2308_13882/DihedralShuffleSquares.lean` | Section 2.3 (Conjecture 2) | `dihedralPermSubgroup`, `card_dihedralPermSubgroup`, `dihedralPermSubgroup_three_eq_top`, `word012210`, `IsDihedralShuffleSquare`, `TernaryDihedralConjecture`, `IsAbelianSquare`, `ternary_four_factor_perm_splitting`, `word001221`, `not_isShuffleSquare_permuteWord_dihedral_word001221` |
| `Papers/arxiv_2308_13882/CoveringNumbers.lean` | Section 2.4 (Conjecture 3) | `evenWords`, `permGraphNeighbors`, `IsPermCoveringSet`, `minPermCoverSize`, `minPermCoverSize_two_le`, `minPermCoverSize_two_le_half_add_one`, `LinearCoveringConjecture`, `minPermCoverSize_three_le_two_mul_of_ternaryDihedralConjecture`, `minPermCoverSize_three_le_three_halves_add_one_of_ternaryDihedralConjecture` |
| `Papers/arxiv_2308_13882/CanonicalWords.lean` | Section 2.4 | `IsCanonicalWord`, `canonicalWords`, `isCanonicalWord_iff_idxOf_lt`, `card_canonicalWords_mul`, `card_canonicalWords`, `isPermCoveringSet_iff_forall_canonicalWords` |
| `Papers/arxiv_2308_13882/SmallCoveringValues.lean` | Section 2.4 (Tables 2–4, Proposition 2) | `reducedPermSet`, `reducedGraphAdj`, `reducedGraphNeighbors`, `wordABABCC`, `reducedGraphNeighbors_wordABABCC`, `tableFourPerms`, `minPermCoverSize_two_two`, `minPermCoverSize_three_three`, `minPermCoverSize_four_four` |
| `Papers/arxiv_2308_13882/CanonicalShuffleSquares.lean` | Section 2.4 (Proposition 3) | `isShuffleSquare_iff_not_sublist_xyyx`, `card_canonicalWords_isShuffleSquare`, `succ_mul_card_canonicalWords_isShuffleSquare`, `card_canonicalWords_isShuffleSquare_eq_choose_div` |
| `Papers/arxiv_2308_13882/BinaryTwoOnes.lean` | Section 2.5 (Theorem 3, Corollary 1, Table 4) | `binaryShuffleSquares`, `card_binaryShuffleSquares_sub`, `twoOnesWord`, `mem_binaryShuffleSquares_one_iff`, `card_binaryShuffleSquares_one`, `card_binaryShuffleSquares_one_rat`, `card_binaryShuffleSquares_one_small` |
