# Non-Hausdorff $T_1$ Properties (`arXiv:2312.08328v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Non-Hausdorff $T_1$ Properties* by Steven Clontz (`arXiv:2312.08328v2`),
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Non-Hausdorff $T_1$ Properties*
- **Author(s)**: Steven Clontz
- **Copyright**: Copyright © 2023 Steven Clontz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08328 (`arXiv:2312.08328v2`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All definitions, lemmas, propositions, theorems, corollaries, counterexample constructions, and the
Figure 1 summary diagram in `arXiv:2312.08328v2` (`main.tex` and `content.tex`) are formalized in
`namespace Papers.arxiv_2312_08328` on canonical `Mathlib` and `PaperLib` separation carriers
(`T2Space`, `TopologicalSpace.K1HausdorffSpace`, `TopologicalSpace.KCSpace`,
`UWeakHausdorffSpace` / `WeakHausdorffSpace`, `TopologicalSpace.UK2HausdorffSpace` /
`TopologicalSpace.K2HausdorffSpace`, `TopologicalSpace.USSpace`, `T1Space`,
`TopologicalSpace.IsRCSpace`, `TopologicalSpace.IsSemiHausdorffSpace`, and
`TopologicalSpace.IsLocallyHausdorff`), proved unconditionally under standard Lean axioms:

- **External axioms / megatheorems**: None (verified under `propext`, `Classical.choice`, and
  `Quot.sound` only).
- **Open questions & illustrative UI figures**: The open question posed in the section on
  retract-closed spaces—whether there exists a compact $\mathrm{RC}$ space that is not $\mathrm{KC}$
  (`content.tex:613-616`)—is recorded as the canonical proposition
  `TopologicalSpace.ExistsCompactRCSpaceNotKCSpaceConjecture` together with its equivalence to the
  disagreement of $\mathrm{RC}$ and $\mathrm{KC}$ on compact spaces; no theorem assumes it.
  Figure 2 (`content.tex:918-922`) is an illustrative screenshot of the $\pi$-Base web interface
  with no mathematical claim beyond Figure 1 (`content.tex:904-916`), whose complete 10-property
  implication matrix is proved in `Summary.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_08328/Defs.lean` | Canonical separation imports and definitions of the counterexample spaces `CocountableSpace` / `SpaceS17`, `SpaceS29`, `SpaceS31`, `SpaceS97`, `ArensFort` (S23), `SpaceS165`, `DoublePoint` / `OmegaOneSucc` / `SpaceS37`, `SpaceS192`, `SpaceS185`, and `SeqCone` / `SpaceS186`. |
| `Papers/arxiv_2312_08328/KHausdorff.lean` | $\mathrm{US}$ (P99), $\mathrm{KC}$ (P100), $T_2 \Rightarrow \mathrm{KC} \Rightarrow \mathrm{US} \Rightarrow T_1$, $k_1$-Hausdorff (P170), $T_2 \Rightarrow k_1\mathrm{H} \Rightarrow \mathrm{KC}$, anticompact (P136) and hyperconnected (P39) spaces, `SpaceS17`, `SpaceS29`, and `SpaceS97` (Steen–Seebach #99). |
| `Papers/arxiv_2312_08328/WeakHausdorff.lean` | Weakly Hausdorff (P143), $\mathrm{KC} \Rightarrow \mathrm{wH} \Rightarrow \mathrm{US}$, Hausdorffness of compact-$T_2$ continuous images, productivity of $\mathrm{wH}$, failure of $\mathrm{KC}$ on squares of compact non-$T_2$ spaces, `SpaceS31`, `ArensFort` (S23), and `SpaceS165`. |
| `Papers/arxiv_2312_08328/K2Hausdorff.lean` | $k_1$-closed and $k_2$-closed diagonals, Lawson–Madison equivalence, Rezk's criterion, $\mathrm{wH} \Rightarrow k_2\mathrm{H} \Rightarrow \mathrm{US}$, `SpaceS37`, $k_2$-Hausdorffness of one-point compactifications of $\mathrm{KC}$-spaces, and the strict six-step implication chain. |
| `Papers/arxiv_2312_08328/RetractClosed.lean` | Subset retracts, $\mathrm{RC}$ (P101), $T_2 \Rightarrow \mathrm{RC} \Rightarrow T_1$, Marshall Williams's connected $\mathrm{RC}$ non-$\mathrm{US}$ space `SpaceS192`, pair-partition retraction on uncountable cocountable spaces, compact $\mathrm{KC} \Rightarrow \mathrm{RC}$, non-$T_2$ squares, `SpaceS31`, and the open question on compact $\mathrm{RC}$ non-$\mathrm{KC}$ spaces. |
| `Papers/arxiv_2312_08328/SemiHausdorff.lean` | Regular open sets, semiregularity (P10), semi-Hausdorff (P169), $T_1$ semiregular $\Rightarrow \mathrm{sH}$, $T_2 \Rightarrow \mathrm{sH} \Rightarrow T_1$, semiregularity of `SpaceS97`, point-doubling non-$\mathrm{sH}$ / non-$\mathrm{RC}$, hyperconnected and nowhere-locally-compact obstructions to $\mathrm{sH}$, and `SpaceS185`. |
| `Papers/arxiv_2312_08328/LocallyHausdorff.lean` | Locally Hausdorff (P84), $T_2 \Rightarrow \mathrm{lH} \Rightarrow T_1$, homeomorphisms of nonempty open sets in uncountable cocountable spaces, failure of $\mathrm{lH}$ on `SpaceS17` and `SpaceS29`, local metrizability and $\mathrm{lH}$ of `SpaceS185`, $\mathrm{lH}$ of point-doubling, and `SeqCone` / `SpaceS186`. |
| `Papers/arxiv_2312_08328/Summary.lean` | Formalization of Figure 1 (`PropertyTag`, `DirectArrow`, `DiagramImplies`) and the exact equivalence `figure_summary_iff` / `figure_summary_nontrivial_iff` across all 100 ordered pairs of the ten separation axioms. |
| `Papers/arxiv_2312_08328/` | Top-level umbrella module re-exporting all modules of the formalization. |

## Formalization Notes

- **Theorem 52 (`not_isSemiHausdorffSpace_onePoint_of_isNowhereLocallyCompact` in `Papers/arxiv_2312_08328/SemiHausdorff.lean`)**: The formalization includes the explicit `[Nonempty X]` hypothesis, which is implicit in the paper's proof (where a point in $X$ distinct from $\infty$ is considered). Without `Nonempty X`, the empty space $X = \emptyset$ is vacuously nowhere locally compact, while its one-point compactification `OnePoint ∅` is a singleton and therefore vacuously semi-Hausdorff.
