# Impartial and Partizan Restricted Chocolate Bar Games

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ryohei Miyadera, Shoei Takahashi, Aoi Murakami, Akito Tsujii, and
Hikaru Manabe, *"Impartial and Partizan Restricted Chocolate Bar Games"* (`arXiv:2308.06694v1`).

## Formalization Notes

The notes below record the implicit conventions, minor notation typos, and mathematical
discrepancies encountered in the compiled LaTeX source `main.tex` (`arXiv:2308.06694v1`) during
formalization, together with the corresponding Lean counterexamples and amended statements.

### 1. Implicit Assumptions in Levine's Lemma (`Lemma 1`)

- **Source location**: Section 2, Lemma 1 in `main.tex` (`arXiv:2308.06694v1`).
- **Note**: Lemma 1 states the plateau and jump recurrences for Maximum Nim with a rule function
  $f : \mathbb{Z}_{\ge 0} \to \mathbb{Z}_{\ge 0}$ satisfying $0 \le f(m) - f(m-1) \le 1$ for
  $m \in \mathbb{N}$. As in the standard Maximum Nim formulation, the recurrences implicitly
  assume $f(0) = 0$ (no stones may be removed from an empty pile) and $x \ge 1$ (so that $x - 1$
  is a nonnegative integer and the base case $x = 1$ holds).
- **Lean formalization** (`Papers/arxiv_2308_06694/Impartial.lean`):
  - `levine_maxNim_eq_of_eq` and `levine_maxNim_eq_of_lt` make both conditions explicit via
    hypotheses `hf0 : f 0 = 0` and `hx : 1 ≤ x`.

### 2. Grundy Level-Set Formula for Impartial Restricted Chocolate Bars (`Theorem 3`)

- **Source location**: Section 3, Theorem 3, Equation (6) in `main.tex` (`arXiv:2308.06694v1`).
- **Note**: For $G_n = \{2^k(2n+1) - 1 : k \in \mathbb{Z}_{\ge 0}\}$, Equation (6) states
  $$\{(x, y) : \mathcal{G}(x, y) = n\} = \bigcup \{G_s \cap G_t : s, t \in \mathbb{Z}_{\ge 0} \text{ such that } s \oplus t = n\}.$$
  1. The right-hand side writes the set intersection $G_s \cap G_t$ rather than the Cartesian
     product $G_s \times G_t$. Because $G_s$ and $G_t$ are pairwise disjoint for $s \neq t$ (as
     $2n + 1$ is the unique odd part of $x + 1$), $G_s \cap G_t = \varnothing$ whenever
     $s \neq t$, whereas $\mathcal{G}(1, 2) = 0 \oplus 1 = 1$.
  2. Even after replacing $G_s \cap G_t$ with $G_s \times G_t$, the $k = 0, n = 0$ element
     $2^0(2 \cdot 0 + 1) - 1 = 0$ belongs to $G_0$, so $(0, 1) \in G_0 \times G_0$ for
     $s = t = 0$, whereas valid rectangular chocolate bars $(x, y)$ in Definition 3.1 and
     Theorem 4 have positive dimensions $x, y \in \mathbb{N}_{\ge 1}$ with terminal position
     $(1, 1)$.
- **Lean counterexamples and amended statements** (`Papers/arxiv_2308_06694/Impartial.lean`):
  - `grundyforchoco_inter_empty`: proves `grundyFiber 0 ∩ grundyFiber 1 = ∅`.
  - `grundyforchoco_zero_mem`: proves
    `(0, 1) ∈ grundyFiber 0 ×ˢ grundyFiber 0 ∧ nimSum 0 0 = 0 ∧ ¬ (1 ≤ 0)`.
  - `impartialChocoGrundy_eq_iff` and `impartialChocoGrundy_set_eq`: prove the amended identity
    using `posGrundyFiber s = grundyFiber s ∩ {x : ℕ | 1 ≤ x}` and Cartesian products, while
    `nat_maxNimHalf_sum_set_eq` proves the unrestricted $\mathbb{Z}_{\ge 0} \times \mathbb{Z}_{\ge 0}$
    Cartesian-product identity.

### 3. Reachable Positions from Width-1 White-Top Strips (`Lemma 7`)

- **Source location**: Section 4, Lemma 7, parts `(i)`, `(ii)`, and `(iii)` in `main.tex`
  (`arXiv:2308.06694v1`).
- **Note**: For $n \in \mathbb{Z}_{\ge 0}$, the lemma states that cutting $(4n+1, 1, 0)$ (for
  Left in `(i)` and Right in `(ii)`) or $(4n+3, 1, 0)$ (for Right in `(iii)`) yields only bars
  whose third coordinate (top-left square color) is `0`:
  1. Whenever a strip $(4n+1, 1, 0)$ ($n \ge 1$) or $(4n+3, 1, 0)$ ($n \ge 0$) is cut after an
     odd number of rows $2k - 1$ and the upper piece $(2k-1, 1, 0)$ is eaten, the remaining lower
     piece has even height and top-left square color `(0 + (2k - 1)) mod 2 = 1` rather than
     `0`. For example, at $n = 1$, cutting $(5, 1, 0)$ into $(1, 1, 0)$ ($0$ black, $1$ white) and
     $(4, 1, 1)$ ($2$ black, $2$ white) forces both Left and Right to eat $(1, 1, 0)$ and obtain
     $(4, 1, 1)$; similarly, at $n = 0$, cutting $(3, 1, 0)$ into $(1, 1, 0)$ ($1$ white) and
     $(2, 1, 1)$ ($1$ white) allows Right to obtain $(2, 1, 1)$.
  2. At $n = 0$, $(4 \cdot 0 + 1, 1, 0) = (1, 1, 0)$ is a $1 \times 1$ white square that admits
     no cut into two pieces: Left's sole move eats the entire square to leave the empty bar, while
     Right has no legal move at all.
- **Lean counterexamples and amended statements** (`Papers/arxiv_2308_06694/PartizanLemmas.lean`):
  - `lemmaforheight1_counterexample_five_left`: proves
    `LeftStep (.bar 5 1 (by decide) le_rfl false) (.bar 4 1 (by decide) le_rfl true)`.
  - `lemmaforheight1_counterexample_five_right`: proves
    `RightStep (.bar 5 1 (by decide) le_rfl false) (.bar 4 1 (by decide) le_rfl true)`.
  - `lemmaforheight1_counterexample_three_right`: proves
    `RightStep (.bar 3 1 (by decide) le_rfl false) (.bar 2 1 (by decide) le_rfl true)`.
  - `lemmaforheight1_counterexample_zero`: proves that `(1, 1, false)` admits no `HasCut`
    decomposition and no `RightStep` move.
  - `leftStep_four_mul_add_one_iff` ($1 \le n$), `rightStep_four_mul_add_one_iff` ($1 \le n$),
    and `rightStep_four_mul_add_three_iff` ($n \ge 0$): prove the exact bidirectional
    characterizations including both top-left colors `s ∈ {false, true}` on the even-height
    reachable bars. Note that downstream Lemma 9 remains valid as stated because every
    even-height bar $(2m, 1, s)$ with $m \ge 2$ belongs to $\mathcal{N}$ for both $s = 0$ and
    $s = 1$, and $(2, 1, s)$ belongs to $\mathcal{P}$ for both $s = 0$ and $s = 1$.

### 4. Minor Notation Typos in Section 4 (`Lemma 8` and `Lemma 9`)

- In Lemma 8 part `(ii)` (Section 4 of `main.tex`, `arXiv:2308.06694v1`), the text writes
  "$n \in \mathcal{N}$ such that $n \ge 2$" instead of "$n \in \mathbb{N}$ such that $n \ge 2$";
  formalized as `two_mul_one_mem_partizanN` and `one_two_mul_mem_partizanN` for `2 ≤ n` in
  `Papers/arxiv_2308_06694/PartizanLemmas.lean`.
- In the proof of Lemma 9 part `(iii.1)` (Section 4 of `main.tex`, `arXiv:2308.06694v1`), the
  first coordinate $2m + 3$ in the reachable range $(2m+3, 1, 0), \dots, (4m+4, 1, 0)$ equals
  $5$ (rather than strictly exceeding $5$) when $m = 1$, which still belongs to
  $\mathcal{L}_1 \subset \mathcal{L}$.

## Source & Attribution

- **Title**: *Impartial and Partizan Restricted Chocolate Bar Games*
- **Author(s)**: Ryohei Miyadera, Shoei Takahashi, Aoi Murakami, Akito Tsujii, Hikaru Manabe
- **Copyright**: Copyright © 2023 Ryohei Miyadera, Shoei Takahashi, Aoi Murakami, Akito Tsujii, Hikaru Manabe (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06694 (`arXiv:2308.06694v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable definitions, lemmas, and theorems across the compiled sections of
`arXiv:2308.06694v1` (Sections 1–4, covering Maximum Nim, the impartial restricted chocolate
bar game, and the partizan checkerboard restricted chocolate bar game; uncompiled commented-out
blocks in the LaTeX source are excluded) are formalized and proved in Lean under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axioms or unproved
hypotheses.

Two compiled statements in `arXiv:2308.06694v1` (Theorem 3 in Section 3 and Lemma 7 in
Section 4) require minor boundary/notation repairs to hold as stated; both are documented with
explicit Lean counterexamples and proved in sharp amended form (see `## Formalization Notes`).

## Module Organization

| Source Section / Content | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2308_06694/` | Re-exports all four paper modules under `Papers.arxiv_2308_06694` |
| Sections 1–3: Maximum Nim, Levine's Lemma, & Impartial Chocolate Bar Game | `Papers/arxiv_2308_06694/Impartial.lean` | `nimSum`, `maxNimGrundy`, `levine_maxNim_eq_of_eq`, `levine_maxNim_eq_of_lt`, `maxNimHalfGrundy_two_mul`, `maxNimHalfGrundy_two_pow_mul_sub_one`, `mem_grundyFiber_iff_maxNimHalfGrundy_eq`, `ImpartialChocoBar`, `impartialChocoDigraph`, `impartialChocoIsoCartSum`, `impartialChocoGrundy_eq_nimSum`, `impartialChocoGrundy_set_eq`, `isPPosition_iff_mem_impartialPSet` |
| Section 4: Partizan Checkerboard Carrier, Moves, & Conway Pre-Game Model | `Papers/arxiv_2308_06694/PartizanGame.lean` | `PartizanChocoBar`, `PartizanChocoBar.toMatrix`, `PartizanChocoBar.blackCount`, `PartizanChocoBar.whiteCount`, `HasCut`, `LeftStep`, `RightStep`, `PartizanChocoBar.flipColor`, `PartizanChocoBar.transpose`, `PartizanChocoBar.toPGame`, `outcome_partition`, `isPPosition_iff`, `isNPosition_iff`, `isLPosition_iff`, `isRPosition_iff` |
| Section 4: Dyadic-Odd Partition, Count Inequalities, Strip Moves, & Candidate Sets | `Papers/arxiv_2308_06694/PartizanLemmas.lean` | `posNat_eq_union`, `blackCount_lt_of_lt`, `whiteCount_lt_of_lt`, `leftStep_four_mul_add_one_iff`, `rightStep_four_mul_add_one_iff`, `rightStep_four_mul_add_three_iff`, `partizanP`, `partizanN`, `partizanL`, `partizanR`, `partizan_partition`, `three_one_mem_partizanN`, `two_mul_one_mem_partizanN`, `decideLorR_left_of_mem_L`, `decideLorR_right_of_mem_R`, `decideLorR_right_of_mem_L`, `decideLorR_left_of_mem_R` |
| Section 4: Main Outcome Classification Theorem & Figure Benchmarks | `Papers/arxiv_2308_06694/PartizanClassification.lean` | `notMem_partizanP_of_leftStep`, `notMem_partizanP_of_rightStep`, `lemmaforP_left`, `lemmaforP_right`, `lemmaforN_left`, `lemmaforN_right`, `mem_partizanP_iff_isPPosition`, `mem_partizanN_iff_isNPosition`, `mem_partizanL_iff_isLPosition`, `mem_partizanR_iff_isRPosition`, `partizan_figures_benchmark` |
