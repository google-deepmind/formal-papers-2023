# Note on the First Part of the Borel–Cantelli Lemma (`arXiv:2301.12123`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Alexei Stepanov's paper *"Note on the First Part of Borel-Cantelli
Lemma"*.

## Formalization Notes

None.

All compiled mathematical statements, intermediate decompositions, and comparison remarks in Alexei
Stepanov, *"Note on the First Part of Borel-Cantelli Lemma"* (`arXiv:2301.12123`), are formalized as
stated under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Note on the First Part of Borel-Cantelli Lemma*
- **Author(s)**: Alexei Stepanov
- **Copyright**: Copyright © 2023 Alexei Stepanov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12123 (`arXiv:2301.12123v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every compiled lemma, proof decomposition, comparison observation, and separation claim in the
source preprint (`main.tex`) is formalized unconditionally in
`namespace Papers.arxiv_2301_12123` in `Papers/arxiv_2301_12123/BorelCantelli.lean` and
re-exported by `Papers/arxiv_2301_12123/`, building on general multi-step window-difference
events (`Set.forwardWindow`, `Set.backwardWindow`, `Set.lastOccur`) and measure-space theorems in
`PaperLib.Probability.BorelCantelli.WindowDiff` and
`PaperLib.Probability.BorelCantelli.AdjacentDiff`.

Each main result is provided in three aligned forms:
- canonical `ℕ`-indexed `ℝ≥0∞`-measure statements (`lemma_1_1_part1`, `lemma_1_1_part2`,
  `lemma_1_2`, `lemma_1_3`, `lemma_2_1`);
- shifted `n + 1` (`n ≥ 1`) index statements (`*_from_one`) matching the preprint's 1-based
  summation $\sum_{n=1}^{\infty}$;
- real-valued probability statements (`*_real`) on `[IsProbabilityMeasure μ]` using `μ.real` and
  `Summable`.

## Source-to-Lean Correspondence

| Source Location | Mathematical Content | Lean Declarations (`Papers.arxiv_2301_12123`) |
|:--- |:--- |:--- |
| Section 1, Lemma 1.1 (1), Eq. (1.1) | First Borel–Cantelli lemma ($\sum P(A_n) < \infty \Rightarrow P(A_n\text{ i.o.}) = 0$) | `lemma_1_1_part1`, `lemma_1_1_part1_from_one`, `lemma_1_1_part1_real` |
| Section 1, Lemma 1.1 (2) | Second Borel–Cantelli lemma (independent $A_n$, $\sum P(A_n) = \infty \Rightarrow P(A_n\text{ i.o.}) = 1$) | `lemma_1_1_part2`, `lemma_1_1_part2_from_one`, `lemma_1_1_part2_real`, `lemma_1_1_part2_rademacher_witness` |
| Section 1, Lemma 1.2, Eq. (1.2) | Barndorff-Nielsen refinement ($P(A_n) \to 0$, $\sum P(A_n A_{n+1}^c) < \infty \Rightarrow P(A_n\text{ i.o.}) = 0$) | `lemma_1_2`, `lemma_1_2_from_one`, `lemma_1_2_real` |
| Section 1, Remark after Lemma 1.2 | Condition (1.2) is strictly weaker than condition (1.1) | `condition_1_2_of_condition_1_1`, `condition_1_2_of_condition_1_1_from_one`, `lemma_1_2_strictly_generalizes_lemma_1_1` |
| Section 1, Lemma 1.3 | Balakrishnan–Stepanov $m$-order forward window refinement ($\sum P(A_n^c \cdots A_{n+m-1}^c A_{n+m}) < \infty$) | `lemma_1_3`, `lemma_1_3_from_one`, `lemma_1_3_real` |
| Section 2, Proof of Lemma 2.1 | Finite-horizon last-occurrence partition identity and $m$-window finite/tail bounds | `finiteUnion_measure_eq_sum_lastOccur`, `finiteUnion_measure_le_sum_backwardWindow_add`, `tailUnion_measure_le_tsum_backwardWindow` |
| Section 2, Lemma 2.1 | Stepanov $m$-order backward window refinement ($P(A_n) \to 0$, $\sum P(A_n A_{n+1}^c \cdots A_{n+m}^c) < \infty$) | `lemma_2_1`, `lemma_2_1_from_one`, `lemma_2_1_real` |
| Section 2, Remark after Lemma 2.1 | Lemma 2.1 strictly generalizes Lemma 1.2 and is monotone in $m$ | `condition_2_1_of_condition_1_2`, `condition_2_1_mono`, `lemma_2_1_strictly_generalizes_lemma_1_2` |

## Verification

Build, lint, module-system, and axiom checks for this paper's targets:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2301_12123'
```
