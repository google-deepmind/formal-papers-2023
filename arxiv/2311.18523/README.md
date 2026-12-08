# Formalization of *Games of Nim with Dynamic Restrictions* (`arXiv:2311.18523`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement discrepancies and formalization notes identified while
formalizing Keita Mizugaki, Shoei Takahashi, Hikaru Manabe, Aoi Murakami, and Ryohei Miyadera,
*"Games of Nim with Dynamic Restrictions"*, `arXiv:2311.18523` (2023-11-30,
`icjtemplate.tex`).

Sections 1 and 2 hold as stated (with weak monotonicity $f(k) \le f(k+1)$ already sufficient in
Section 2), and Lemma 3.1 holds unconditionally for all positions in
$\mathcal{P}$. Two statement discrepancies and proof-coverage gaps occur in Section 3 around
small-weight boundary positions and specific subcases of Lemma 3.2.

---

### 1. Small-Weight Boundary Positions $(0, 0)$, $(0, 1)$, and $(0, 2)$ in Lemma 3.2 and Theorem 3.1

- **Source location (`arXiv:2311.18523`)**:
  - Section 3, Lemma 3.2 (`icjtemplate.tex` lines 406–415).
  - Section 3, Theorem 3.1 (`icjtemplate.tex` lines 610–615).
- **Note**:
  In Definition 3.4 (lines 275–290), $\mathcal{P} = \bigcup_{n=1}^{\infty}
  (\mathcal{P}_{n,1} \cup \mathcal{P}_{n,2} \cup \mathcal{P}_{n,3})$. The smallest total weight of
  any position in $\mathcal{P}$ is $2$ (achieved uniquely at $(1, 0) \in \mathcal{P}_{1,1}$, while
  $\mathcal{P}_{1,2} = \emptyset$ and $\mathcal{P}_{1,3} = \{(0, 3)\}$ of weight $3$).
  Consequently, the three positions of total weight $< 3$ with $x = 0$ all satisfy $(x, y) \notin
  \mathcal{P}$:
  1. $(0, 0)$ (total weight $0$, in $\mathbb{Z}_{\ge 0} \times \mathbb{Z}_{\ge 0}$) and $(0, 1)$
     (positive total weight $1 \in \mathbb{N}$) have no legal moves at all ($\lfloor 0/2 \rfloor = 0$
     and $\lfloor 1/2 \rfloor = 0$), so $\mathit{move}(0, 0) = \mathit{move}(0, 1) = \emptyset$. Both
     positions are terminal sinks and hence $\mathcal{P}$-positions under Definition 1.1, despite
     not belonging to $\mathcal{P}$.
  2. $(0, 2)$ (positive total weight $2 \in \mathbb{N}$) has the single legal move
     $\mathit{move}(0, 2) = \{(0, 1)\}$ (since $\lfloor 2/2 \rfloor = 1$), and $(0, 1) \notin
     \mathcal{P}$, so $\mathit{move}(0, 2) \cap \mathcal{P} = \emptyset$. Thus $(0, 2)$ is an
     $\mathcal{N}$-position whose sole winning move is to $(0, 1) \notin \mathcal{P}$.
- **Lean counterexamples** (in [`WeightedNim.lean`](Papers/arxiv_2311_18523/WeightedNim.lean)):
  - [`Papers.arxiv_2311_18523.not_ntopposition_zero_zero`](Papers/arxiv_2311_18523/WeightedNim.lean): `(0, 0) ∉ weightedPSet` and
    `¬ (weightedMove (0, 0) ∩ weightedPSet).Nonempty`.
  - [`Papers.arxiv_2311_18523.not_ntopposition_zero_one`](Papers/arxiv_2311_18523/WeightedNim.lean): `(0, 1) ∉ weightedPSet`,
    `1 ≤ totalWeight (0, 1)`, and `¬ (weightedMove (0, 1) ∩ weightedPSet).Nonempty`.
  - [`Papers.arxiv_2311_18523.not_ntopposition_zero_two`](Papers/arxiv_2311_18523/WeightedNim.lean): `(0, 2) ∉ weightedPSet`,
    `1 ≤ totalWeight (0, 2)`, and `¬ (weightedMove (0, 2) ∩ weightedPSet).Nonempty`.
  - [`Papers.arxiv_2311_18523.isPPosition_zero_zero_not_mem_weightedPSet`](Papers/arxiv_2311_18523/WeightedNim.lean) and
    [`Papers.arxiv_2311_18523.isPPosition_zero_one_not_mem_weightedPSet`](Papers/arxiv_2311_18523/WeightedNim.lean): both `(0, 0)`
    and `(0, 1)` are `weightedNimDigraph.IsPPosition` outside `weightedPSet`.
- **Amended statements** (in [`WeightedNim.lean`](Papers/arxiv_2311_18523/WeightedNim.lean)):
  - **Amended Lemma 3.2**:
    [`Papers.arxiv_2311_18523.nonempty_weightedMove_inter_weightedPSet`](Papers/arxiv_2311_18523/WeightedNim.lean) proves
    `(weightedMove p ∩ weightedPSet).Nonempty` whenever `p ∉ weightedPSet`, `p ≠ (0, 0)`,
    `p ≠ (0, 1)`, and `p ≠ (0, 2)` (equivalently `3 ≤ totalWeight p`,
    [`Papers.arxiv_2311_18523.nonempty_weightedMove_inter_weightedPSet_of_three_le`](Papers/arxiv_2311_18523/WeightedNim.lean)).
  - **Amended Theorem 3.1**:
    [`Papers.arxiv_2311_18523.isPPosition_weightedNimDigraph_iff`](Papers/arxiv_2311_18523/WeightedNim.lean) and
    [`Papers.arxiv_2311_18523.isNPosition_weightedNimDigraph_iff`](Papers/arxiv_2311_18523/WeightedNim.lean) prove that the set of
    $\mathcal{P}$-positions on $\mathbb{Z}_{\ge 0} \times \mathbb{Z}_{\ge 0}$ is
    `insert (0, 0) (insert (0, 1) weightedPSet)`, which coincides with `weightedPSet` on all
    positions of total weight at least $2$
    ([`Papers.arxiv_2311_18523.isPPosition_weightedNimDigraph_iff_of_two_le_totalWeight`](Papers/arxiv_2311_18523/WeightedNim.lean)).

---

### 2. Proof-Step and Boundary-Coverage Discrepancies in Lemma 3.2

- **Source location (`arXiv:2311.18523`)**:
  - Section 3, proof of Lemma 3.2, Cases `(iii)` (`icjtemplate.tex`
    lines 474–495) and `(vi)` (`icjtemplate.tex` lines 571–601).
- **Statement discrepancies in the proof**:
  1. **Area `(iii)` even second coordinate**: For $(x, 2i - 2) \notin \mathcal{P}$ ($2 \le i \le n$,
     $x = 2^n - t - 1$), lines 479 and 491–495 set the target position to
     $(2^n - t - 1, 2t - 1)$ (printed as $\in \mathcal{P}_{n-1, 1}$, intended as
     $\mathcal{P}_{n, 2}$), which requires removing $2(i - t) - 1$ Type 1 stones and therefore
     requires $t < i$. When $i \le t$, $2t - 1 > 2i - 2$, so the target requires adding Type 1
     stones and is not a legal move. At $n = 3, i = 2, t = 2$ (position $(5, 2)$),
     [`Papers.arxiv_2311_18523.area_three_even_literal_target_not_mem_weightedMove`](Papers/arxiv_2311_18523/WeightedNim.lean) proves
     `(5, 2) ∉ weightedPSet` and `(5, 3) ∈ weightedP2 3`, yet `(5, 3) ∉ weightedMove (5, 2)`.
     (From $(5, 2)$, a valid winning move instead goes to $(3, 0) \in \mathcal{P}_{2, 1}$.)
  2. **Area `(vi)` $x = 0$ omission and strict inequality boundaries**: Case `(vi)` restricts to
     $x \in \mathbb{N}$ with $0 < x < 2^n - n - i$, omitting positions with $x = 0$ such as
     $(0, 4) \notin \mathcal{P}$, which moves legally to $(0, 3) \in \mathcal{P}_{1, 3}$
     ([`Papers.arxiv_2311_18523.zero_four_not_mem_weightedPSet_and_zero_three_mem`](Papers/arxiv_2311_18523/WeightedNim.lean)).
     Similarly, the strict inequalities $2^{n-1} - n < x < 2^n - n$ in Case `(iv)` leave out
     boundary positions such as $(4, 8)$ at $n = 4$. The Lean proof of
     [`Papers.arxiv_2311_18523.nonempty_weightedMove_inter_weightedPSet_of_three_le`](Papers/arxiv_2311_18523/WeightedNim.lean)
     replaces Cases `(i)`–`(vi)` with a complete dyadic-interval case split covering every
     position of total weight at least $3$.

---

### 3. Minor Typographical Notes

- Section 2, Remark 2.1 (`icjtemplate.tex` line 132): writes $k \in \mathbb{Z}_{\ge 0}$ for
  $k \in \mathbb{N}$ (as in Definition 2.4).
- Section 3, Definition 3.2 (`icjtemplate.tex` line 262): writes "Type 2 stones and Type 2 stones"
  for Type 2 stones and Type 1 stones (consistent with $2x + y$ in Definition 3.3).
- Section 3, Definition 3.3 (`icjtemplate.tex` line 271): leaves the stone-availability bounds
  $t \le x$ and $u \le y$ implicit; made explicit in `Papers.arxiv_2311_18523.weightedMove`.
- Section 3, Lemma 3.1 proof (`icjtemplate.tex` lines 333, 336): prints
  $\mathcal{P}_{n-1, 2} \cup \mathcal{P}_{n-1, 2}$ in place of
  $\mathcal{P}_{n-1, 1} \cup \mathcal{P}_{n-1, 2}$ (and $\mathcal{P}_{m, 1}$).
- Section 3, Example 1 (`icjtemplate.tex` line 388): item `(vi)` prints "Area `(iv)`" for
  "Area `(vi)`".
- Section 3, Lemma 3.2 proof (`icjtemplate.tex` lines 528, 568, 592, 596): writes
  $(x, 2n + 2i - 2)$ on line 528, duplicates equation (39) in place of (40) on line 568, and
  writes $2^m - 1$ for $2^n - 1$ in equations (43) and (44).

## Source & Attribution

- **Title**: Games of Nim with Dynamic Restrictions
- **Authors**: Keita Mizugaki, Shoei Takahashi, Hikaru Manabe, Aoi Murakami, and Ryohei Miyadera
- **Copyright**: Copyright © 2023 Keita Mizugaki, Shoei Takahashi, Hikaru Manabe, Aoi Murakami, and Ryohei Miyadera (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2311.18523 (`arXiv:2311.18523v1`, 2023-11-30, `icjtemplate.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original source work is provided under CC BY 4.0 without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of https://creativecommons.org/licenses/by/4.0/legalcode.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_18523/`, `Papers/arxiv_2311_18523/TurnRestrictedNim.lean`, `Papers/arxiv_2311_18523/WeightedNim.lean`) and companion documentation (`README.md`) constitute an AI-generated formalization adapted from the source preprint, translating its mathematical definitions, lemmas, theorems, and proofs into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

This directory formalizes Sections 1–3 of Mizugaki, Takahashi, Manabe, Murakami, and Miyadera (`arXiv:2311.18523`, `icjtemplate.tex`) under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, no external megatheorem axioms, and no unproven conjecture hypotheses:

1. **P-position / N-position Framework (Section 1, Definition 1.1)**: Impartial normal-play positions are modeled directly on directed graphs `Digraph V` via `Digraph.IsPPosition` and `Digraph.IsNPosition` (`PaperLib/Combinatorics/ImpartialGame/Remoteness.lean`), proved well-founded and out-locally finite for both games.
2. **Turn-Dependent Restricted Nim (Section 2)**: Positions `(x, k) : ℕ × ℕ+` (stone count $x \in \mathbb{Z}_{\ge 0}$, turn index $k \in \mathbb{N}$) and legal moves removing $1 \le t \le \min(x, f(k))$ stones are modeled by `Papers.arxiv_2311_18523.turnNimDigraph f`. Under weak monotonicity `hf : Monotone f` (strictly generalizing strict monotonicity), we formalize the block bounds `turnPLower` and `turnPUpper`, block separation (Lemma 2.1), closure from $\mathcal{P}^f$ outside $\mathcal{P}^f$ (Lemma 2.2), existence of moves from outside $\mathcal{P}^f$ into $\mathcal{P}^f$ (Lemma 2.3), and the full P/N-position classification (Theorem 2.1), alongside concrete benchmarks for $f(k) = k$, $f(k) = 2k$, and $f(k) = 2$.
3. **Weighted Two-Type Restricted Nim (Section 3)**: Positions `(x, y) : ℕ × ℕ` ($x$ Type 2 stones of weight $2$, $y$ Type 1 stones of weight $1$, total weight $2x + y$) and legal moves removing $t \le x$ Type 2 stones and $u \le y$ Type 1 stones of total removed weight $1 \le 2t + u \le \lfloor (2x + y)/2 \rfloor$ are modeled by `Papers.arxiv_2311_18523.weightedNimDigraph`. Lemma 3.1 (`disjoint_weightedMove_weightedPSet`) is proved unconditionally for all levels $n \in \mathbb{N}$. For Lemma 3.2 and Theorem 3.1, the terminal positions `(0, 0)` and `(0, 1)` are $\mathcal{P}$-positions outside `weightedPSet` and `(0, 2)` has sole legal move `(0, 1) ∉ weightedPSet`; we provide compiling Lean counterexamples and sharp repaired characterizations across all `ℕ × ℕ` positions (see `## Formalization Notes`). Representative transitions from Example 1 across all six regions are verified in `Papers.arxiv_2311_18523.section_three_example_witnesses`. (The EPS image files referenced by `\includegraphics{table119.eps}` and `\includegraphics{JCDCGpaperB.eps}` are not included in the staged TeX bundle; all six regions and numerical transitions discussed in the text are formalized directly.)

## Module Structure & Source Correspondence

| Module | Source Location (`icjtemplate.tex`) | Principal Lean Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2311_18523/TurnRestrictedNim.lean`](Papers/arxiv_2311_18523/TurnRestrictedNim.lean) | §1 (Definition 1.1), §2 (Definition 2.1–Theorem 2.1) | `Papers.arxiv_2311_18523.turnMove`, `Papers.arxiv_2311_18523.turnNimDigraph`, `Papers.arxiv_2311_18523.turnPLower`, `Papers.arxiv_2311_18523.turnPUpper`, `Papers.arxiv_2311_18523.turnPBlock`, `Papers.arxiv_2311_18523.turnPTurn`, `Papers.arxiv_2311_18523.turnPSet`, `Papers.arxiv_2311_18523.turnPBlock_lt_succ`, `Papers.arxiv_2311_18523.turnMove_inter_turnPSet_eq_empty`, `Papers.arxiv_2311_18523.nonempty_turnMove_inter_turnPSet`, `Papers.arxiv_2311_18523.isPPosition_turnNimDigraph_iff`, `Papers.arxiv_2311_18523.isNPosition_turnNimDigraph_iff`, `Papers.arxiv_2311_18523.benchmark_id_turnOne_positions`, `Papers.arxiv_2311_18523.benchmark_double_turnTwo_positions`, `Papers.arxiv_2311_18523.benchmark_const_two_positions` |
| [`Papers/arxiv_2311_18523/WeightedNim.lean`](Papers/arxiv_2311_18523/WeightedNim.lean) | §1 (Definition 1.1), §3 (Definition 3.1–Theorem 3.1) | `Papers.arxiv_2311_18523.totalWeight`, `Papers.arxiv_2311_18523.weightedMove`, `Papers.arxiv_2311_18523.mem_weightedMove_iff_le_and_weight`, `Papers.arxiv_2311_18523.weightedNimDigraph`, `Papers.arxiv_2311_18523.weightedP1`, `Papers.arxiv_2311_18523.weightedP2`, `Papers.arxiv_2311_18523.weightedP3`, `Papers.arxiv_2311_18523.weightedPSet`, `Papers.arxiv_2311_18523.disjoint_weightedMove_weightedPSet`, `Papers.arxiv_2311_18523.nonempty_weightedMove_inter_weightedPSet`, `Papers.arxiv_2311_18523.nonempty_weightedMove_inter_weightedPSet_of_three_le`, `Papers.arxiv_2311_18523.isPPosition_weightedNimDigraph_iff`, `Papers.arxiv_2311_18523.isNPosition_weightedNimDigraph_iff`, `Papers.arxiv_2311_18523.isPPosition_weightedNimDigraph_iff_of_two_le_totalWeight`, `Papers.arxiv_2311_18523.section_three_example_witnesses` |
| [`Papers/arxiv_2311_18523/`](Papers/arxiv_2311_18523/) | Paper umbrella re-exporting all modules | Re-exports `TurnRestrictedNim` and `WeightedNim` |
