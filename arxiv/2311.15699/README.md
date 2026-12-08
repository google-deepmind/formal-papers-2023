# On the Structure of Permutation Invariant Parking (`arXiv:2311.15699`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the combinatorics of permutation invariant parking assortments, degrees,
characteristics, almost-constant enumerations, and invariant solution sets.

## Formalization Notes

Formalized source: Douglas M. Chen, *"On the Structure of Permutation Invariant Parking"*,
`arXiv:2311.15699v1` (staged LaTeX e-print `paper.tex`, initial
submission 2023-11-27 with 2024 bibliography entries; `SOURCE_LICENSE.txt` does not specify an
explicit `vN` revision tag).

### 1. Typographical exponent base in Theorem C(b) vs. Corollary 2.16

- **Source location**: `paper.tex`, Section 1, Theorem C(b) (line 294), compared against
  Section 2.2, Corollary 2.16 (line 1101) and its proof at lines 1147–1150 and 1194–1196
  (`arXiv:2311.15699`).
- **Note**: For $\mathbf{y} = (b, a^{n-1}) \in \mathbb{N}_{>0}^n$ with $n \ge 2$,
  $a \nmid b$, and $b < (n - 1)a$, Corollary 2.16 (line 1101) proves via Pitman and Stanley's
  enumeration of $\mathbf{u}$-parking functions (Lemma 2.15, line 1091) that
  $$|\mathsf{PA}^{\mathrm{inv}}_n(\mathbf{y})|
    = \sum_{j=0}^{n - \lfloor b/a \rfloor - 1} (-1)^j \binom{n}{j}
      \left(n - \left\lfloor \frac{b}{a} \right\rfloor - j\right)^j (n - j + 1)^{n - j - 1}.$$
  When Theorem C(b) summarizes Corollary 2.16 in the introduction (line 294; proved at line 1195 by
  citing Theorem 2.7 and Corollary 2.16), the factor
  $\left(n - \lfloor b / a \rfloor - j\right)^j$ is printed with $- 1$ in place of $- j$:
  $$\sum_{j=0}^{n - \lfloor b/a \rfloor - 1} (-1)^j \binom{n}{j}
    \left(n - \left\lfloor \frac{b}{a} \right\rfloor - 1\right)^j (n - j + 1)^{n - j - 1}.$$
- **Counterexample on genuine carriers**: Take $n = 3 \ge 2$, $b = 1 \in \mathbb{N}_{>0}$, and
  $a = 2 \in \mathbb{N}_{>0}$, so $\mathbf{y} = (1, 2, 2) \in \mathbb{N}_{>0}^3$ satisfies all
  standing and local hypotheses ($n \ge 2$, $2 \nmid 1$, and $1 < (3 - 1) \cdot 2 = 4$, with
  $\lfloor b / a \rfloor = 0$). Only $(1, 1, 1)$ is an invariant parking assortment for $(1, 2, 2)$,
  so $|\mathsf{PA}^{\mathrm{inv}}_3((1, 2, 2))| = 1$. Corollary 2.16's formula gives
  $16 - 18 + 3 = 1$, whereas the expression printed in line 294 evaluates to $16 - 18 + 12 = 10 \neq 1$.
  This counterexample is verified in Lean as
  `Papers.arxiv_2311_15699.almostConstant_irreg_intro_formula_counterexample` in
  `Papers/arxiv_2311_15699/AlmostConstantCount.lean`.
- **Formalized statement**: Both Corollary 2.16
  (`Papers.arxiv_2311_15699.card_invariantParkingAssortments_almostConstant_of_not_dvd_of_lt`) and
  Theorem C(b) (`Papers.arxiv_2311_15699.almostConstant_irregular_characterization_and_card`) in
  `Papers/arxiv_2311_15699/AlmostConstantCount.lean` formalize and prove the exact $- j$ formula of
  Corollary 2.16.

## Source & Attribution

- **Title**: On the Structure of Permutation Invariant Parking
- **Author**: Douglas M. Chen (Department of Mathematics, Johns Hopkins University)
- **Copyright**: Copyright © 2023 Douglas M. Chen (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2311.15699 — formalized from the staged LaTeX e-print
  `arXiv:2311.15699` (`paper.tex`, initial submission 2023-11-27 with
  2024 bibliography updates; `SOURCE_LICENSE.txt` does not record an explicit `vN` revision tag)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind as set
  forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv-2311.15699/`,
  `Papers/arxiv_2311_15699/`, and the companion documentation `README.md` are an
  AI-generated formalization adapted from the source preprint by translating and formalizing its
  mathematical definitions, statements, and proofs into Lean 4. No endorsement by or affiliation
  with the original author or copyright holder is implied.

## Mathematical Scope

All definitions, lemmas, propositions, theorems, claims, corollaries, and worked benchmark examples
in Sections 1–4 of `arXiv:2311.15699` — together with all cited results invoked in the proofs
(including the $n = 2$ and $n = 3$ minimal/maximal characteristic results, constant-length
characterizations and counts, monotone parking criterion, and maximum-entry removal lemma of Chen,
Harris, Martínez Mori, Pabón-Cancel, and Sargent, the $\mathbf{u}$-parking plateau enumeration of
Pitman and Stanley, and Bailey's Catalan-triangle formula) — are formalized and proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
zero `megatheorem` axioms and zero conditional conjecture hypotheses.

Section 5 (`Open Problems`) poses three open research questions for future work and contains no
proved theorems. One typographical discrepancy between the summary display of Theorem C(b) in the
introduction (line 294) and Corollary 2.16 (line 1101) is documented with a verified counterexample
in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper section | Lean module | Main formalized results |
|:--- |:--- |:--- |
| Reused generalized $\mathbf{u}$-parking foundation | `PaperLib/Combinatorics/ParkingFunction/UParking.lean` | $1$-indexed $\mathbf{u}$-parking functions `Combinatorics.IsUParkingFunction`, arithmetic-progression enumeration `Combinatorics.card_uParkingFunctions_arithProg`, Pitman–Stanley plateau formula `Combinatorics.card_uParkingFunctions_pitmanStanley` (Lemma 2.15), and Bailey's Catalan-triangle recurrence and closed form `Combinatorics.card_nondecUParkingFunctions_truncatedStaircase` (Claim 2). |
| §1 Introduction & foundational lemmas (§2.2 Lemma 2.8, §3 Lemmas 3.1–3.3) | `Papers/arxiv_2311_15699/Defs.lean` | Sequential parking experiment (`Papers.arxiv_2311_15699.parkingStep`, `Papers.arxiv_2311_15699.parkingRun`, `Papers.arxiv_2311_15699.IsParkingAssortment`), unit-length bijection with classical parking functions (`Papers.arxiv_2311_15699.parkingAssortmentsOnesEquiv`), permutation invariance (`Papers.arxiv_2311_15699.IsInvariantParkingAssortment`), degree (`Papers.arxiv_2311_15699.parkingDegree`), characteristic (`Papers.arxiv_2311_15699.parkingChar`), minimal invariance (`Papers.arxiv_2311_15699.IsMinimallyInvariant`), invariant solution set (`Papers.arxiv_2311_15699.invariantSolutions`), Lemmas 2.8 and 3.1–3.3, and Examples 1.4 and 1.6. |
| §2.1 Minimal characteristic & §2.2 Almost-constant closed forms | `Papers/arxiv_2311_15699/AlmostConstant.lean` | Theorem A (`Papers.arxiv_2311_15699.necc_of_isMinimallyInvariant`, `Papers.arxiv_2311_15699.necc_of_isMinimallyInvariant_forall`), Lemmas 2.3–2.4, and order-statistic characterizations for constant and almost-constant length vectors $(b, a^{n-1})$ across all regimes: Theorem 2.2 (constant), Theorem 2.5 ($a \mid b$), Theorem 2.6 ($b > (n-1)a$), and Theorem 2.7 ($a \nmid b$). |
| §2.2 Maximal characteristic classification | `Papers/arxiv_2311_15699/MaximalChar.lean` | Lemmas 2.9–2.10, Theorem 2.11 (`Papers.arxiv_2311_15699.tail_eq_of_parkingChar_eq_pred`), and Theorem B (`Papers.arxiv_2311_15699.parkingChar_eq_pred_iff` and `Papers.arxiv_2311_15699.parkingChar_eq_pred_iff_of_pos`). |
| §2.1 $n = 3$ minimal invariance & §2.2 Enumerative results | `Papers/arxiv_2311_15699/AlmostConstantCount.lean` | Theorem 2.1 (`Papers.arxiv_2311_15699.isMinimallyInvariant_three_iff`), Theorem 2.13, Corollary 2.14, Claim 1 bijections, Corollary 2.16, Remark 2.17 specializations ($\lfloor b/a \rfloor \in \{0, 1, 2\}$), Theorem C(a)–(b) (`Papers.arxiv_2311_15699.almostConstant_regular_characterization_and_card`, `Papers.arxiv_2311_15699.almostConstant_irregular_characterization_and_card`), and the Theorem C(b) typographical counterexample (`Papers.arxiv_2311_15699.almostConstant_irreg_intro_formula_counterexample`). |
| §3 Degree and characteristic structure | `Papers/arxiv_2311_15699/DegreeChar.lean` | Sequential swap algorithm Lemma 3.4 (`Papers.arxiv_2311_15699.exists_perm_swapAlgo`), Theorem D(a) entry-replacement closure (`Papers.arxiv_2311_15699.isInvariantParkingAssortment_update_one`, `Papers.arxiv_2311_15699.isInvariantParkingAssortment_onesAppend_tupleRemove`), Theorem D(b) degree image (`Papers.arxiv_2311_15699.image_parkingDegree_invariantParkingAssortments`), Theorem D(c) prefix embedding (`Papers.arxiv_2311_15699.nondecInvariantParkingEmbedding`), Theorem D(d) prefix characteristic bounds (`Papers.arxiv_2311_15699.parkingChar_snoc_mem_pair`, `Papers.arxiv_2311_15699.parkingChar_tuplePrefix_bounds`), and Remark 3.5 counterexample $(1, 3, 2, 2)$. |
| §4 Invariant solution set, sum avoidance, and extremality | `Papers/arxiv_2311_15699/InvariantSolutions.lean` | Lemma 4.2, Theorem E(a) & Remark 4.3 (`Papers.arxiv_2311_15699.le_sum_init_of_mem_invariantSolutions_of_nonconstant`, `Papers.arxiv_2311_15699.const_iff_one_add_sum_init_mem_invariantSolutions`), Lemma 4.4 & Theorem E(b) (`Papers.arxiv_2311_15699.exists_binary_comb_of_mem_invariantSolutions`, `Papers.arxiv_2311_15699.card_invariantSolutions_le_two_pow`), Theorem E(c) superdecreasing equality and enumerations, Lemma 4.6, Theorem E(d) & Remark 4.7 (`Papers.arxiv_2311_15699.almostSuperdecreasing_of_card_invariantSolutions_eq`, `Papers.arxiv_2311_15699.example_7531_almostSuperdecreasing_card_lt`), and Theorem F (`Papers.arxiv_2311_15699.mem_nondecInvariantParkingAssortments_structure`, `Papers.arxiv_2311_15699.card_nondecInvariantParkingAssortments_le_choose`). |
| Umbrella export | `Papers/arxiv_2311_15699/` | Publicly re-exports all six paper modules above. |
