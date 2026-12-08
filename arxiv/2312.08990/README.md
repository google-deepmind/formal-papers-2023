# Proving Conjectures Acquired by Composing Multiple Biases (`arXiv:2312.08990v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`) formalization of all definitions, intermediate lemmas, case decompositions, sharpness witness constructions, and main theorems (Conjectures 1–5) from Cheukam-Ngouonou et al. (`arXiv:2312.08990v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Proving Conjectures Acquired by Composing Multiple Biases*
- **Authors**: Jovial Cheukam-Ngouonou, Ramiz Gindullin, Nicolas Beldiceanu, Rémi Douence, Claude-Guy Quimper
- **Identifier**: `arXiv:2312.08990v1` (<https://arxiv.org/abs/2312.08990>)
- **Copyright**: Copyright (c) 2023 the author(s)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>, legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>), provided without warranties
- **Adaptation & Non-Endorsement Notice**: This Lean 4 formalization is an AI-generated derivative adaptation translating the paper's mathematical statements and proofs into formal Lean 4 code. No endorsement by the original authors is implied.

## Formalization Notes

All five main conjectures (Conjectures 1–5), intermediate `Partition` bounds, disjoint case tables (Tables 1–3), and all thirteen worked examples and witness graphs in `main.tex` (`arXiv:2312.08990v1`) hold as stated and are formalized directly without modification. Two minor conventions are made explicit in Lean:

- **Section 2 (No-isolated-vertex hypothesis)**: Section 2 assumes every vertex is incident to at least one arc; `conjecture1`–`conjecture4` are proved unconditionally for all finite digraphs, and `HasIncidentArc` is additionally verified for all twelve sharpness witness digraphs of Tables 1–3.
- **Section 3 (Rooted-tree orientation and minimum child count)**: Rooted trees are formalized as `Digraph.IsStrictRootedInTree r` with arcs oriented child-to-parent toward the unique sink root `r` (matching the paper's TikZ illustration and parent-vector proof), and $\underline{d}$ (`minInternalChildren`) is the minimum `inDegree` (child count) over internal non-leaf vertices (defaulting to `0` on a single-vertex tree).

## Formalization Scope & Structure

All declarations live inside `namespace Papers.arxiv_2312_08990` and are built directly on canonical `Digraph` (`Mathlib.Combinatorics.Digraph.Basic`), `Digraph.WCC` / `Digraph.SCC` (`PaperLib.Combinatorics.Digraph.Components`), and `Digraph.IsStrictRootedInTree` / `Digraph.IsInTreeLeaf` (`PaperLib.Combinatorics.Digraph.InTree`) carriers.

1. **[`DigraphBounds.lean`](Papers/arxiv_2312_08990/DigraphBounds.lean)** — Section 2:
   - Iverson bracket (`iverson`) and finite digraph component invariants: vertex count `v` (`vertexCount`), weakly connected component count `c` (`wccCount`), strongly connected component count `s` (`sccCount`), and extremal component sizes `\underline{c}`, `\overline{c}`, `\underline{s}`, `\overline{s}` (`minWCCSize`, `maxWCCSize`, `minSCCSize`, `maxSCCSize`).
   - **Conjecture 1** (Eq. (1), `conjecture1`): sharp lower bound on `c` in terms of `v`, `\overline{c}`, and `\underline{s}`, proved via the three conditions `①`–`③` (`conj1Cond1`–`conj1Cond3`), infeasibility of `① ∧ ② ∧ ③` (`not_conj1_case_111`), and the seven disjoint cases of Table 1 (`conjecture1_case1`–`conjecture1_case7`).
   - **Conjecture 2** (Eq. (2), `conjecture2`): sharp lower bound `c ≥ ⌈s / ⌊\overline{c} / \underline{s}⌋⌉`.
   - **Conjecture 3** (Eq. (3), `conjecture3`): sharp lower bound on `\overline{s}` in terms of `v`, `s`, and `\underline{s}`, proved via conditions `⑤`–`⑥` (`conj3Cond1`–`conj3Cond2`), infeasibility of `⑤ ∧ ¬⑥` and `¬⑤ ∧ ⑥` (`not_conj3_case_10`, `not_conj3_case_01`), and the two disjoint cases of Table 2 (`conjecture3_case1`–`conjecture3_case2`).
   - **Conjecture 4** (Eq. (4), `conjecture4`): sharp lower bound on `\overline{c}` in terms of `v`, `c`, `\underline{c}`, and `\overline{s}`, proved via conditions `⑦`–`⑧` (`conj4Cond1`–`conj4Cond2`) and the three disjoint cases of Table 3 (`conjecture4_case1`–`conjecture4_case3`).

2. **[`DigraphWitnesses.lean`](Papers/arxiv_2312_08990/DigraphWitnesses.lean)** — Section 2, Tables 1–3:
   - Incident-arc predicate `HasIncidentArc` and complete formalizations of all twelve TikZ witness digraphs (`conj1Witness1`–`conj1Witness7`, `conj3Witness1`–`conj3Witness2`, `conj4Witness1`–`conj4Witness3`), verifying `HasIncidentArc`, exact parameter tuples, case preconditions, and equality (sharpness) in each simplified and full bound.

3. **[`RootedTreeBounds.lean`](Papers/arxiv_2312_08990/RootedTreeBounds.lean)** — Section 3:
   - `Partition` sequence characteristics `n` (`seqLength`), `\mathit{nval}` (`distinctValueCount`), `\underline{m}` (`minFreq`), `\overline{m}` (`maxFreq`), `\underline{\overline{m}}` (`freqRange`), the two multiplicity bounds `partition_nval_le_floor` and `partition_ceil_le_nval`, and the 11-element worked example `partitionExample1`.
   - `Rooted Tree` characteristics `n` (`Fintype.card V`), `\ell` (`leafCount`), `\underline{d}` (`minInternalChildren`, minimum child count among internal vertices, defaulting to `0` on the single-vertex tree), and `\overline{d}` (`maxChildren`), the parent-vector encoding from a strict rooted in-tree (`Digraph.IsStrictRootedInTree r`) to a `Partition` sequence of length `n - 1`, **Conjecture 5** (Eq. (5), `conjecture5_zero`, `conjecture5_pos`, `conjecture5`), and the 7-vertex rooted tree example (`rootedTreeExampleFin7`, `isStrictRootedInTree_rootedTreeExampleFin7`, `rootedTreeExampleFin7_params`).

4. **[`Papers/arxiv_2312_08990/`](Papers/arxiv_2312_08990/)** — root re-export module `Papers.arxiv_2312_08990`.
