# Lean 4 Formalization of `arXiv:2312.10377`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) of the paper *"An embedding technique in the study of word-representabiliy of graphs"*
by Sumin Huang, Sergey Kitaev, and Artem Pyatkin (`simpl-deBruijn-final.tex`).

## Source & Attribution

- **Title**: *An embedding technique in the study of word-representabiliy of graphs*
- **Author(s)**: Sumin Huang, Sergey Kitaev, Artem Pyatkin
- **Copyright**: Copyright © 2023 Sumin Huang, Sergey Kitaev, Artem Pyatkin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10377 (`arXiv:2312.10377v1` / `arXiv:2312.10377`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

All compiled definitions, observations, lemmas, theorems, structural remarks, and worked examples
in `simpl-deBruijn-final.tex` (`arXiv:2312.10377v1`, submitted
2023-12-16) are formally proved inside `namespace Papers.arxiv_2312_10377` using **only standard
Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms and zero
`sorry`s.

- **Background theorems**: The Halldórsson–Kitaev–Pyatkin characterization (Theorem 1,
  including equivalence between $k$-uniform and arbitrary-word representability via
  `SimpleGraph.isWordRepresentable_iff_exists_wordRepresents`), 3-colorable word-representability
  (Theorem 2), non-clique cycle-orientation forcing (Lemma 9, Appendix), and
  source-shifting via cyclic rotation (Lemma 10, Appendix) are formally proved in
  `PaperLib.Combinatorics.WordRepresentable.Uniformization`,
  `PaperLib.Combinatorics.WordRepresentable.Orientation`,
  `PaperLib.Combinatorics.WordRepresentable.Characterization`, and
  `PaperLib.Combinatorics.WordRepresentable.Pullback` under standard Lean axioms.
- **Open conjecture**: Petyuk's Conjecture (Conjecture 1) asserting
  non-word-representability of $S(n, k)$ (`SimpleGraph.simplifiedDeBruijnGraph (Fin k) n`) for all
  $n \ge 4$ and $k \ge 3$ is defined canonically as `SimpleGraph.PetyukConjecture : Prop` in
  `PaperLib.Combinatorics.SimpleGraph.SimplifiedDeBruijn` (neither proved nor assumed by the
  theorems of `arXiv:2312.10377v1`), with the induced-subgraph reduction
  `petyukConjecture_of_forall_exists_sub_not_isWordRepresentable` proved in `MainResults.lean`.
- **Missing tarball figures**: The auxiliary figure PDFs `fig2.pdf` and `fig5.pdf` are absent from
  the staged source directory. Lemma 4 is proved in full generality algebraically
  without relying on `fig2.pdf`, and the 12-vertex labeling of $S_1(2, 4)$ (`v1`–`v12` in
  `NonRepresentable.lean`) is verified uniquely against all adjacency and cycle constraints of the
  compiled Appendix proof.

## Module Overview

- [`Papers/arxiv_2312_10377/`](Papers/arxiv_2312_10377/): Root module exporting all paper
  submodules.
- [`Defs.lean`](Papers/arxiv_2312_10377/Defs.lean): Gap words (`IsGapWord`, `gapWordSet`, `GapWordVertex`), gap-word
  induced subgraphs `subSimplifiedDeBruijnGraph` ($S_m(n, k)$) of
  `SimpleGraph.simplifiedDeBruijnGraph (Fin k) n` ($S(n, k)$) with $m = 0$ isomorphism
  `subSimplifiedDeBruijnGraphZeroIso`, monotone subgraphs $S^<_m(n, k)$ and $S^>_m(n, k)$ with
  reversal isomorphism `incDecIso`, overlapping permutation digraph `overlappingPermDigraph`
  ($P(n)$) and simplified graph `overlappingPermGraph` ($SP(n)$), alphabet monotone and scaling
  embeddings (Lemma 1), and Figure 1 / Figure 2 checks.
- [`NonRepresentable.lean`](Papers/arxiv_2312_10377/NonRepresentable.lean): Complete formalization of the 10-branch
  Appendix proof that $S_1(2, 4)$ is not word-representable and scaling/monotone extension to
  $S_m(2, k)$ for $m \ge 1$ and $k \ge 3m + 1$.
- [`PetyukS33.lean`](Papers/arxiv_2312_10377/PetyukS33.lean): Deductive proof that $S(3, 3)$—and hence $S(3, k)$ and
  $S_0(3, k)$ for all $k \ge 3$—is not word-representable (Theorem 3(iii)).
- [`PrelimsAndSP.lean`](Papers/arxiv_2312_10377/PrelimsAndSP.lean): Binary word forms (`e₁, e₀, o₁, o₀, a₁, a₀, b₁, b₀`),
  Observation 1, canonical 3-coloring of $S(n, 2)$ (Theorem 3(i)), $W_5$ embedding
  into $S(2, 3)$ (Theorem 3(ii)), and word-representability of $SP(n)$ (Theorem 4).
- [`SlopeSignature.lean`](Papers/arxiv_2312_10377/SlopeSignature.lean): Binary slope signature `gapWordSign` ($\tau$) on
  gap-word vertices, monotone gap-word characterizations, de Bruijn shift compatibility, and
  binary shift-form transition lemmas.
- [`Bipartite.lean`](Papers/arxiv_2312_10377/Bipartite.lean): Positive $n = 2$ bound ($k \le 3m$), triangle-freeness of
  $S^<_m(n, k)$ and $S^>_m(n, k)$, cluster graphs `clusterGraph` and `clusterGraphHom`, bipartiteness
  of $S^<_m(2, 4m)$ and $S^<_m(n, k)$ for $n \ge 2$ and $k \le 2mn$, and boundary sharpness
  witnesses $S^<_1(2, 5)$ and $S^<_1(3, 7)$.
- [`OddCases.lean`](Papers/arxiv_2312_10377/OddCases.lean): Five-vertex rank-3 target graph `H₃Graph`/`H₃Digraph` (Figure 3)
  and shortcut-free homomorphism proofs for odd $n \ge 5$ ($k \le 2mn$) and $n = 3$ ($k \le 4m$).
- [`EvenCases.lean`](Papers/arxiv_2312_10377/EvenCases.lean): Shared ten-vertex target graph `H₁₀Graph` with rank-3
  orientations `H₄Digraph` (Figure 4) and `H₆Digraph` (Figure 6), proving word-representability
  for even $n \ge 6$ ($k \le 2mn$) and $n = 4$ ($k \le 5m$).
- [`MainResults.lean`](Papers/arxiv_2312_10377/MainResults.lean): Unified statements of Petyuk's Theorem 3, Theorem 4
  ($SP(n)$), Theorem 5 ($S_m(n, k)$), the Section 5 $n = 2$ equivalence, the Section 1.4 downward
  subgraph reduction (including `petyukConjecture_of_forall_exists_sub_not_isWordRepresentable` for
  `SimpleGraph.PetyukConjecture`) and adjacency-matrix shortcutting-path remarks, and joint
  intended-domain witnesses.

## Upstream Reusable Carriers

- `PaperLib.Combinatorics.WordRepresentable.Basic`: canonical `List.AlternatesIn`,
  `List.IsKUniform`, `List.IsPermWord`, `SimpleGraph.WordRepresents`, `SimpleGraph.IsKWordRepresentable`,
  `SimpleGraph.IsWordRepresentable`, and permutation representation numbers.
- `PaperLib.Combinatorics.WordRepresentable.Uniformization`: alternation and $k$-uniformity
  invariance under cyclic rotation and reversal, hereditary closure under induced embeddings, and
  equivalence between $k$-uniform and arbitrary-word representability
  (`SimpleGraph.isWordRepresentable_iff_exists_wordRepresents`).
- `PaperLib.Combinatorics.WordRepresentable.Orientation`: semi-transitive digraphs and
  orientations (`Digraph.IsShortcutFree`, `Digraph.IsSemiTransitive`,
  `Digraph.IsSemiTransitiveOrientationOf`, `SimpleGraph.SemiTransitivelyOrientable`).
- `PaperLib.Combinatorics.WordRepresentable.Characterization`: first-occurrence orientations and
  the Halldórsson–Kitaev–Pyatkin characterization
  (`SimpleGraph.isWordRepresentable_iff_semiTransitivelyOrientable`).
- `PaperLib.Combinatorics.WordRepresentable.Pullback`: list-chain chordality, non-clique cycle
  forcing, homomorphism pullback rank criteria (`SimpleGraph.Hom.pullbackDigraph`), 3-colorable
  word-representability, source shifting, and non-representability of $W_5$.
- `PaperLib.Combinatorics.SimpleGraph.SimplifiedDeBruijn`: canonical simplified de Bruijn graph
  carrier `SimpleGraph.simplifiedDeBruijnGraph`, alphabet functoriality, word-reversal
  automorphism, and `SimpleGraph.PetyukConjecture`.
- `PaperLib.Combinatorics.Words.DeBruijn`: canonical de Bruijn vertex and digraph carriers.
- `PaperLib.Combinatorics.SimpleGraph.OddGirth`: bipartiteness via odd cycles and wheel graphs.
- `PaperLib.Combinatorics.Digraph.Unilateral`: digraph $(0, 1)$-adjacency matrix powers and
  simple directed path characterizations.

## Formalization Notes

Formalized source: Sumin Huang, Sergey Kitaev, and Artem Pyatkin, *"An embedding technique in the study of word-representabiliy of graphs"*, `arXiv:2312.10377v1` (`simpl-deBruijn-final.tex`, submitted 2023-12-16).
