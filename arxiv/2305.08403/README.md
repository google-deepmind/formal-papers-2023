# An Infinitary Generalization of the Brauer--Schur Theorem (`arXiv:2305.08403`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Shahram Mohsenipour's preprint *An Infinitary
Generalization of the Brauer--Schur Theorem* (`arXiv:2305.08403`).

## Formalization Notes

All references below are to the compiled text of `Infinitary_Brauer-Schur.tex` (`arXiv:2305.08403`, published 2023-05-15).

### 1. Statement Discrepancies in Theorem 3.1 (`\label{inductive}`, Section 3, lines 243--283 and 360)

Theorem 3.1 admits two literal statement discrepancies under its stated hypotheses (with $\mathbb{N}$ denoting $\{1, 2, \dots\}$ and $B^1 = E^1 = \langle 0, 0, \dots \rangle$):

1. **Fixed color $c$ and $[c - 1]$ target vs. an existentially quantified eliminated color $\gamma \in [c]$ (lines 257 and 282)**:
   In the first alternative, Theorem 3.1 writes that $C \cup \{d_i \mid i \in \mathbb{N}\}$ is monochromatic "with a color, say $c$", and in the second alternative requires the range of $\chi|_{D \cup E}$ to lie in $[c - 1] = \{1, \dots, c - 1\}$ (evidently intending a without-loss-of-generality renaming of the color $\gamma$ of $C_1$ to $c$). Without such a renaming, taking $c = 2$, $a = 1$, $k_i = i + 1$, an even sparse step sequence $(l_i)$ (so every element of $A$ is odd, every element of $B$ is even, and $A \cap B = \emptyset$), and coloring $A$ by color $1$ and $B$ by color $2$ provides a counterexample to both alternatives: $C \cup \{d_i\}$ cannot be monochromatic of any color, and $\chi(D \cup E) = \{2\} \not\subseteq [1]$.
   - **Lean counterexample**: `Papers.arxiv_2305_08403.not_theoremInductiveFixedColor` (backed by the surjective `2`-coloring witness `Papers.arxiv_2305_08403.exists_surjective_counterexample_coloring_fixedColor` in `Counterexamples.lean`).

2. **Inclusion of $0$ in the zero-base cube unions $B$, $E$, and $G$ (lines 244, 252, 277, and 360)**:
   Because $B^1 = \langle 0, 0, 0, \dots \rangle$ and $E^1 = \langle 0, 0, 0, \dots \rangle$ with lower coordinate bound $0 \le x_j$, the element $0$ belongs to both $B$ and $E$ (and likewise $0 \in G$ in line 362). In Case 1 of the proof (line 306), each block sum $\sum_{i \in I_j} x_i^* d_i^*$ runs over a nonempty subset $I_j$ with positive coefficients $0 < x_i^*$, so all inspected elements are strictly positive. Consequently, the failure of Case 1 constrains $\chi$ only on $G \setminus \{0\}$ (not at $0$, whereas line 360 states that all elements of $G$ take colors in $[c - 1]$). Even if the second alternative is relaxed to allow avoiding an arbitrary color $\gamma \in [c]$, taking $c = 2$, $a = 1$, $k_i = i + 1$, an even sparse step sequence $(l_i)$, and coloring $A \cup \{0\}$ by color $2$ and $B \setminus \{0\}$ by color $1$ provides a counterexample to both alternatives: every $a' \in C \subseteq A$ has color $2$ while every positive $d_i \in B$ has color $1$, and $D \cup E$ contains both $0$ (color $2$) and $b \in B \setminus \{0\}$ (color $1$), so neither color is omitted.
   - **Lean counterexample**: `Papers.arxiv_2305_08403.not_theoremInductiveWithZero` (backed by the surjective `2`-coloring witness `Papers.arxiv_2305_08403.exists_surjective_counterexample_coloring_withZero` in `Counterexamples.lean`).

**Amended statement and downstream impact**:
Replacing $[c - 1]$ with $[c] \setminus \{\gamma\}$ for an existentially quantified color $\gamma \in [c]$ and restricting the zero-base cubes to positive elements ($B \setminus \{0\}$ and $D \cup (E \setminus \{0\})$) yields the amended theorem `Papers.arxiv_2305_08403.exists_mono_cube_or_avoid_color` (and `Papers.arxiv_2305_08403.exists_mono_cube_or_avoid_color_of_union` / `Papers.arxiv_2305_08403.exists_mono_cube_or_recolor_fin_pred` in `BrauerSchur.lean`). Since the Main Theorem only colors $\mathbb{N}^+$, this amended version suffices cleanly for the downward induction on $c$, leaving the Main Theorem (`Papers.arxiv_2305_08403.infinitary_brauer_schur`) completely intact.

### 2. Minor Proof-Exposition Notes

Three minor index typos appear in proof text while leaving the corresponding theorem statements unaffected:
- **Proposition 2.1 (`\label{1}`, line 145)**: the representation of $\mathbb{T}^{b_1 l_{n+1}} A_n$ writes $d_1, \dots, d_n$ where $l_1, \dots, l_n$ are intended (and line 141 omits the index quantification on $i$ for $x_{n+1} = i - 1$). Proposition 2.1 holds as stated (`Papers.arxiv_2305_08403.exists_mono_cubeLevel_of_fin_coloring`).
- **Theorem 2.2 (`\label{2}`, line 180)**: the bound on $\alpha_i^m$ writes $l_m, W_m, k_m$ where $l_i, W_i, k_i$ from Proposition 2.1 are intended (as used immediately in the next sentence). Theorem 2.2 holds as stated (`Papers.arxiv_2305_08403.exists_mono_cubeUnion_of_fin_coloring`).
- **Theorem 3.1 (`\label{inductive}`, line 294)**: when recalling the bound from Theorem 2.2 applied to the squared sequence $(k_i^2)$, the proof writes $1 \le \alpha_i \le \lfloor \frac{W_i - 1}{k_i - 1} \rfloor$ instead of $1 \le \alpha_i \le \lfloor \frac{W_i - 1}{k_i^2 - 1} \rfloor$. The stronger $k_i^2 - 1$ bound holds by Theorem 2.2 and is required to verify $C_2 \subseteq B$ (internal helper `cubeUnion_zero_mul_subset` in `BrauerSchur.lean`).

## Source & Attribution

- **Title**: An Infinitary Generalization of the Brauer-Schur Theorem
- **Author**: Shahram Mohsenipour (School of Mathematics, Institute for Research in Fundamental Sciences (IPM))
- **Copyright**: Copyright © 2023 Shahram Mohsenipour (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2305.08403](https://arxiv.org/abs/2305.08403) (`arXiv:2305.08403v2`, `math.CO`, published 2023-05-15; staged source in `Infinitary_Brauer-Schur.tex`, no version tag recorded in `SOURCE_LICENSE.txt`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), full legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Both the source preprint and this adapted formalization are provided without warranties of any kind (see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2305_08403/`, `Papers/arxiv_2305_08403/*.lean`) and companion documents (`README.md`) are an AI-generated formalization adapted from the source preprint, translating and formalizing its mathematical definitions, statements, and proofs in Lean 4 and documenting two statement repairs to Theorem 3.1. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

The formalization proves all compiled theorems and propositions of `Infinitary_Brauer-Schur.tex` unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms or open-conjecture hypotheses:

- **Section 1**: The cited infinitary van der Waerden theorem (`Papers.arxiv_2305_08403.infinitary_van_der_waerden`) and the **Main Theorem** (`Papers.arxiv_2305_08403.infinitary_brauer_schur` on `ℕ+` and `Papers.arxiv_2305_08403.infinitary_brauer_schur_nat` on `1`-indexed `ℕ`), proved for every finite coloring of `ℕ+` and every nondecreasing sequence `2 ≤ k₁ ≤ k₂ ≤ ⋯` (without requiring unboundedness of `(kᵢ)`).
- **Section 2**: **Proposition 2.1** (`Papers.arxiv_2305_08403.exists_mono_cubeLevel_of_fin_coloring`) and **Theorem 2.2** together with its triplet reformulation (`Papers.arxiv_2305_08403.exists_mono_cubeUnion_of_fin_coloring`), built on finitary van der Waerden numbers `Nat.vanDerWaerden` via iterated van der Waerden towers `Papers.arxiv_2305_08403.vdwTower`.
- **Section 3**: **Theorem 3.1**, including two compiling counterexamples to the unmodified literal statement (`Papers.arxiv_2305_08403.not_theoremInductiveFixedColor`, `Papers.arxiv_2305_08403.not_theoremInductiveWithZero` in `Counterexamples.lean`), the repaired inductive dichotomy (`Papers.arxiv_2305_08403.exists_mono_cube_or_avoid_color` in `BrauerSchur.lean`), and the downward induction on the number of colors deriving the Main Theorem.

See `## Formalization Notes` for the exact statement discrepancies in Theorem 3.1 and their repairs.

## Module Structure

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [Defs.lean](Papers/arxiv_2305_08403/Defs.lean) | `Papers.arxiv_2305_08403.vdwTower` ($W_i$), `Papers.arxiv_2305_08403.cubeLevel` ($A_i$), `Papers.arxiv_2305_08403.cubeUnion` ($A$), `Papers.arxiv_2305_08403.IsSparseStepSeq` ($l_i > \sum_{j=1}^{i-1} (W_j - 1) l_j$), constructive existence (including even sparse sequences), and benchmark witnesses. |
| [InfinitaryVanDerWaerden.lean](Papers/arxiv_2305_08403/InfinitaryVanDerWaerden.lean) | Section 2 Proposition 2.1, Theorem 2.2 (`\label{2}` and triplet reformulation), Section 1 infinitary van der Waerden theorem, and joint non-vacuity checks. |
| [Counterexamples.lean](Papers/arxiv_2305_08403/Counterexamples.lean) | Literal formalizations (`TheoremInductiveFixedColor`, `TheoremInductiveWithZero`) of Theorem 3.1, parity/disjointness lemmas, surjective `2`-coloring counterexamples, and `c = 1` / Option 1 / Option 2 non-vacuity checks. |
| [BrauerSchur.lean](Papers/arxiv_2305_08403/BrauerSchur.lean) | Amended Theorem 3.1 (`exists_mono_cube_or_avoid_color`, `exists_mono_cube_or_avoid_color_of_union`, `exists_mono_cube_or_recolor_fin_pred`), Section 1 Main Theorem (`infinitary_brauer_schur`, `infinitary_brauer_schur_nat`), and joint non-vacuity witness. |
| [Papers/arxiv_2305_08403/](Papers/arxiv_2305_08403/) | Umbrella module re-exporting all submodules. |
