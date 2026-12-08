# Non-isomorphic graphs with common degree sequences (`arXiv:2303.07630v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records statement discrepancies between the compiled LaTeX source
`main.tex` (`arXiv:2303.07630v1`, submitted 2023-03-14) and the
hypotheses required for the formal statements to hold in Lean 4 under standard Lean axioms.

## Source & Attribution

- **Title**: *Non-isomorphic graphs with common degree sequences*
- **Author(s)**: Rikio Ichishima, Francesc A. Muntaner-Batle
- **Copyright**: Copyright © 2023 Rikio Ichishima, Francesc A. Muntaner-Batle (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07630 (`arXiv:2303.07630v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory formalizes every definition, lemma, theorem, corollary, and summary claim in
`main.tex` (`arXiv:2303.07630v1`, submitted 2023-03-14), proved
completely with zero `sorry`s under standard Lean axioms.

All declarations live in `namespace Papers.arxiv_2303_07630` and use canonical `Mathlib` and
`PaperLib` graph-theoretic types (`SimpleGraph`, `SimpleGraph.Iso`, `SimpleGraph.sum`,
`SimpleGraph.join`, `SimpleGraph.IsGraphical`, `SimpleGraph.UnlabeledGraph`,
`SimpleGraph.liftUnlabeled`, `SimpleGraph.pathGraph`).

## Module Structure

| Module | Contents | Source Location |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_07630/` | Root re-export module | — |
| `Papers/arxiv_2303_07630/BasicIso.lean` | `basic1`, `basic2`, uniqueness-free isolated/universal cancellation, `addIsolatedAndUniversal` | `main.tex:110-186` |
| `Papers/arxiv_2303_07630/DegreeSeqOps.lean` | `RealizesDegSeq`, `UnlabeledRealizesDegSeq`, `realizesCount`, `connectedRealizesCount`, `stepDegSeq`, step bijection | `main.tex:93-97, 218-244` |
| `Papers/arxiv_2303_07630/MainResults.lean` | `iterDegSeq`, `main`, `infinitelyMany_realizesCount`, `imoDegreeSeq`, `main2` (with `Even n`), `k = 2` (`[1, 1, 2, 2, 2]`) and `k = 1` (`[1, 2, 2, 3]`) witnesses | `main.tex:191-257` |
| `Papers/arxiv_2303_07630/Errata.lean` | Formalized counterexamples for odd orders in `\label{main2}` and fixed-order finiteness in the closing summary | `main.tex:250-257` |

## Notes on Source Statements

As documented in `## Formalization Notes`:

1. The printed statement of `\label{main2}` (`main.tex:252`) omits the word "even" (`Even n`)
   that is present in the paper's Abstract (`main.tex:67-73`) and required by both `Sₙ` and the
   proof from `K₂`. Accordingly, `Papers.arxiv_2303_07630.main2` includes `0 < n` and `Even n`,
   and `Errata.lean` formalizes the odd-order obstructions.
2. The closing summary (`main.tex:255-256`) writes *"infinitely many sequences that realize
   exactly $k$ ($k \ge 1$) non-isomorphic graphs of order $n$ each"*, whereas only finitely many
   graphical sequences of any fixed order `n` exist
   (`Papers.arxiv_2303_07630.finite_graphical_sequences_of_fixed_order`); the constructed
   sequences `S₀^{(i)}` have strictly growing orders `n + 2i`
   (`Papers.arxiv_2303_07630.infinitelyMany_realizesCount`).

## 1. Missing Evenness Hypothesis in Corollary `\label{main2}` (`main.tex:250-253`)

- **Source text** (`main.tex:250-253`):
  > *Corollary.* For all positive integers $n$, there exists a unique graph of
  > order $n$ that realizes the sequence
  > $S_n : 1, 2, \dots, n/2, n/2, n/2 + 1, n/2 + 2, \dots, n - 1$.
- **Comparison with Abstract and Proof**:
  In the Abstract (`main.tex:67-73`), the same theorem explicitly quantifies over *"all positive
  even integers $n$"* and *"every even integer $n$"*, and the proof (`main.tex:247-249`) applies
  Theorem `\label{main}` starting from the $2$-vertex complete graph $K_2$ with degree sequence
  $[1, 1]$, producing even-order sequences $S_n$ of order $2(i + 1)$ (`imoDegreeSeq_two_mul_succ` in
  `Papers/arxiv_2303_07630/MainResults.lean`). The word *"even"* was inadvertently omitted in
  `main.tex:252`.
- **Lean repair (`Papers.arxiv_2303_07630.main2`)**:
  `Papers/arxiv_2303_07630/MainResults.lean` adds `hn_even : Even n` alongside `hn_pos : 0 < n`,
  establishing existence and uniqueness up to isomorphism of a connected graph on `Fin n` realizing
  `imoDegreeSeq n`.
- **Formalized counterexamples (`Papers/arxiv_2303_07630/Errata.lean`)**:
  1. `odd_no_half_degree`: for any odd integer `n` and any finite simple graph `G` (e.g., on
     `Fin 1` or `Fin 3`), no vertex degree `d` satisfies `2 * d = n`, so the repeated middle entry
     `n / 2` in `Sₙ` is not an integer degree when `Odd n`.
  2. `no_fin_one_degree_one`: at `n = 1`, no simple graph on `Fin 1` has a vertex of degree `1`,
     so no graph of order `1` can realize a sequence starting at `1`.
  3. `not_realizesDegSeq_imoDegreeSeq_of_odd`: under integer floor division `n / 2`, for every
     odd `n`, `(imoDegreeSeq n).length = 2 * (n / 2) = n - 1 ≠ n`, so no graph of order `n`
     realizes `imoDegreeSeq n`.
  4. `not_isGraphical_odd_three_ceil`: at `n = 3`, rounding the repeated middle entry up to
     `⌈3 / 2⌉ = 2` gives `[1, 2, 2]`, which is not graphical since its degree sum `5` is odd.

## 2. Fixed-Order Typo in Closing Summary (`main.tex:255-257`)

- **Source text** (`main.tex:255-257`):
  > In summary, what we have proved in this paper is that if a degree sequence is realized by
  > exactly $k$ ($k \ge 1$) non-isomorphic graphs of order $n$, then there exist infinitely many
  > sequences that realize exactly $k$ ($k \ge 1$) non-isomorphic graphs of order $n$ each.
  > Furthermore, all these graphs have the additional property that they are all connected.
- **Note**:
  Every graphical sequence of fixed order $n$ has length $n$ and entries in $\{0, \dots, n - 1\}$,
  so there are at most $n^n$ graphical sequences of order $n$ in total. In Theorem `\label{main}`,
  each iterated sequence $S_0^{(i)}$ instead has strictly increasing order $n + 2i$.
- **Formalized counterexample (`Papers/arxiv_2303_07630/Errata.lean`)**:
  `Papers.arxiv_2303_07630.finite_graphical_sequences_of_fixed_order` proves that for every
  `n : ℕ`, the set of graphical sequences of length `n` is finite.
- **Lean repair (`Papers.arxiv_2303_07630.infinitelyMany_realizesCount`)**:
  `Papers/arxiv_2303_07630/MainResults.lean` proves that the set of increasing graphical sequences
  (of growing orders `s₀.length + 2 * (i + 1)`) realized by exactly `k` non-isomorphic graphs,
  all connected, is infinite.
