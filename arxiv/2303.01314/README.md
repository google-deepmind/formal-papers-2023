# Formalization of `arXiv:2303.01314`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Sándor Z. Kiss, Csaba Sándor, and Quan-Hui Yang,
*On monotone increasing representation functions* (`arXiv:2303.01314`).

## Source & Attribution

- **Title**: *On monotone increasing representation functions*
- **Author(s)**: Sándor Z. Kiss, Csaba Sándor, Quan-Hui Yang
- **Copyright**: Copyright © 2023 Sándor Z. Kiss, Csaba Sándor, Quan-Hui Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01314 (`arXiv:2303.01314v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary & Canonical Carriers

For a subset `A : Set ℕ` and integer `k ≥ 3`, the paper studies when the `k`-fold ordered additive
representation function of the complement `Aᶜ` is eventually strictly increasing, using the
canonical shared definitions:

- `Set.orderedRep A k n` (`PaperLib.Combinatorics.Additive.OrderedRep`) for $R_{A,k}(n)$,
- `Set.natCount A n` (`PaperLib.Combinatorics.Additive.AdditiveComplement`) for $A(n)$,
- `Set.genSeries ℤ A` (`PaperLib.Combinatorics.Additive.OrderedRep`) for $G_A(x)$.

## Module & Declaration Map

| Paper Result (`main.tex`) | Lean Declaration (`namespace Papers.arxiv_2303_01314`) | File |
| --- | --- | --- |
| Lemma 2.1 (`main.tex:195-224`) | `lemma_2_1` | `Papers/arxiv_2303_01314/Lemma21.lean` |
| Lemma 2.2 (`main.tex:251-271`) | `lemma_2_2`, `lemma_2_2_nat` | `Papers/arxiv_2303_01314/Lemma22.lean` |
| Sharpness of Lemma 2.2 (`main.tex:255-259`) | `lemma_2_2_sharp` | `Papers/arxiv_2303_01314/Lemma22.lean` |
| Theorem 1.1 (`main.tex:164-167, 226-249`) | `theorem_1_1` | `Papers/arxiv_2303_01314/UpperBounds.lean` |
| Corollary 1.2 (`main.tex:169-172`) | `corollary_1_2` | `Papers/arxiv_2303_01314/UpperBounds.lean` |
| Theorem 1.3 (`main.tex:176-177, 273-290`) | `theorem_1_3`, `theorem_1_3_witness_infinite` | `Papers/arxiv_2303_01314/UpperBounds.lean` |
| Theorem 1.4 (`main.tex:181-186, 294-401`) | `theorem_1_4` | `Papers/arxiv_2303_01314/LowerBound.lean` |
| Entrypoint | — | `Papers/arxiv_2303_01314/` |

Note: In `UpperBounds.lean`, the proof of `theorem_1_1` for `k ≥ 4` pairs `lemma_2_1` with the
lifted 3-fold bound `orderedRep_le_three_fourths_natCount_pow` (from `Lemma22.lean`) and
`sum_orderedRep_le_natCount_pow` (from `Lemma21.lean`) to avoid a minor index typo in the
intermediate binomial summation on `main.tex:237`; the theorem statement itself is formalized
verbatim.

## Formalization Notes

None.
