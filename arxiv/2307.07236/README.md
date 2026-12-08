# On Orbits and Bi-Invariant Subsets of Binary $G$-Spaces (`arXiv:2307.07236`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pavel S. Gevorgyan and A. A. Nazaryan, *"On Orbits and Bi-invariant
Subsets of Binary $G$-Spaces"* (`arXiv:2307.07236`).

## Formalization Notes

Formalization target: `gevorgyan_nazaryan.tex` (Pavel S.
Gevorgyan and A. A. Nazaryan, *"On Orbits and Bi-invariant Subsets of Binary $G$-Spaces"*,
`arXiv:2307.07236`, staged source dated 2023-07-14; published in *Mathematical Notes*, 109:1
(2021), 38–45, DOI `10.1134/S0001434621010053`).

None.

## Source & Attribution

- **Title**: *On Orbits and Bi-invariant Subsets of Binary $G$-Spaces*
- **Authors**: Pavel S. Gevorgyan, A. A. Nazaryan
- **Source**: https://arxiv.org/abs/2307.07236 (`arXiv:2307.07236v1`, staged source dated
  2023-07-14); published in *Mathematical Notes*, 109:1 (2021), 38–45
  (DOI: `10.1134/S0001434621010053`, https://doi.org/10.1134/S0001434621010053)
- **Copyright**: Copyright © 2021/2023 Pavel S. Gevorgyan and A. A. Nazaryan (retained under the
  Creative Commons license; no separate `\copyright` command is present in the source TeX)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  canonical deed: https://creativecommons.org/licenses/by/4.0/ ; legalcode:
  https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: Provided as-is without warranties (see Section 5 of the CC BY 4.0
  legalcode).
- **Modifications**: These Lean 4 modules (`Papers/arxiv_2307_07236/`,
  `Papers/arxiv_2307_07236/*.lean`, `PaperLib/GroupTheory/BinaryAction*`) and documentation
  (`README.md`) are an AI-generated formalization adapted from the source paper.
- **Non-Endorsement**: No endorsement by the original authors, journal, or arXiv is implied.

## Scope

This formalization covers every formalizable definition, proposition, theorem, corollary, problem
solution, and explicit $\mathrm{GL}(2, \mathbb{R})$ example across Sections 2–4 of
`gevorgyan_nazaryan.tex`, verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), zero `sorry`s, and no external axioms or open
conjectures. Purely algebraic results are proved in full generality over monoids, groups, and sets
without unused topological hypotheses, while topological continuity is proved explicitly for
binary subspaces, natural $G$-squares, induced binary actions, left/right conjugation binary
actions, and all concrete $\mathrm{GL}(2, \mathbb{R})$ topological-group constructions.

## Module Map

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| `Papers.arxiv_2307_07236.Basic` | Section 2 | Action kernels (`BinaryGSpace.actionKernel`), effectiveness, binary actions & continuity (`BinaryMulAction`, `BinaryGSpace.ofBinaryActionAxioms`), binary subspaces (`BinaryGSpace.binarySubspace`), orbits, distributivity, normalizers, and commutator subgroups. |
| `Papers.arxiv_2307_07236.BiInvariant` | Section 3 | Intersection closure (Prop. 1), natural $G$-square invariance (Prop. 2), induced binary actions (Prop. 3), single-step bi-invariance under distributivity (Prop. 4, Thm. 1), left-conjugation normalizer criterion (Ex. 1, Prop. 5, Cor. 1), commutator characterization of induced distributivity (Thm. 2, Cor. 2), negative solution to Problem 1 (general, `Equiv.Perm (Fin 3)`, and $\mathrm{GL}(2, \mathbb{R})$), and the upper-unipotent non-bi-invariant example in $\mathrm{GL}(2, \mathbb{R})$ (Ex. 2). |
| `Papers.arxiv_2307_07236.Orbits` | Section 4 | Intersecting binary orbits in $\mathrm{GL}(2, \mathbb{R})$ (Ex. 3), orbit partition under distributivity (Prop. 6), right-conjugation binary actions and left-coset orbits (Ex. 4), recursive orbit stages $G^n(x, x)$ and union characterization $[x] = \bigcup_{i=1}^\infty G^i(x, x)$ (Prop. 7, Def. 4), and the dihedral criterion with its $\mathrm{GL}(2, \mathbb{R})$ continuous witness having infinitely generated binary orbit (Thm. 3). |
| `Papers.arxiv_2307_07236` | Umbrella | Re-exports `Basic`, `BiInvariant`, and `Orbits`. |

## Key Formalized Results

- **Negative Solution to the Single-Step Bi-Invariance Problem (`Problem 1`)**:
  `BinaryGSpace.problem1_negative_general`, `BinaryGSpace.problem1_negative_topological_gl2Real`,
  and `BinaryGSpace.exists_continuous_nonDistributive_biInvariant_pointImages` show that any
  non-abelian topological group acting continuously and faithfully on a space induces a continuous
  non-distributive binary $G$-space in which every single-step image $G(x, x)$ is bi-invariant.
- **Left-Conjugation Normalizer Criterion (`Proposition 5`)**:
  `BinaryGSpace.isBiInvariant_pointImage_leftConj_iff` characterizes bi-invariance of $H(x, x)$
  under left conjugation by $x^{-1} H x \subseteq N_G(H)$, instantiated in
  `BinaryGSpace.example2_not_isBiInvariant_pointImage` on the upper-unipotent subgroup of
  $\mathrm{GL}(2, \mathbb{R})$.
- **Recursive Orbits and Infinitely Generated Orbit (`Proposition 7`, `Theorem 3`)**:
  `BinaryGSpace.orbit_eq_iUnion_pos_orbitStage` proves $[x] = \bigcup_{i=1}^\infty G^i(x, x)$, and
  `BinaryGSpace.theorem3_infinitelyGenerated_orbit` together with
  `BinaryGSpace.exists_continuous_binaryAction_infinitelyGenerated_orbit` establish strict orbit
  stage growth and infinite generation for the order-$2$ subgroup
  $\langle \mathrm{diag}(1, -1) \rangle \le \mathrm{GL}(2, \mathbb{R})$ acting by left conjugation
  at $x = \begin{bmatrix} -1 & 0 \\ 1 & 1 \end{bmatrix}$.
