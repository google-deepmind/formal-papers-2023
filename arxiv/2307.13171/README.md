# Remarks on Projected Solutions for Generalized Nash Games

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Carlos Calderón and John Cotrina**, *"Remarks on projected solutions for
generalized Nash games"*, `arXiv:2307.13171v1` (`math.OC`, July 24, 2023).

## Formalization Notes

All propositions, theorems, and corollaries in **Carlos Calderón and John Cotrina**, *"Remarks on
projected solutions for generalized Nash games"* (`arXiv:2307.13171v1`, July 24, 2023) hold as
stated. Minor typographical remarks in Example 3.4 and the explicit projection-selector
formalization of Remark 3.6 are recorded below.

### 1. Typographical Remarks in Example 3.4 (`main.tex`, lines 250–273, `arXiv:2307.13171v1`)

- **Constraint map symbols (`line 252`)**: the displayed constraint formulas print
  $K_1(x, y) = [x + 1, y + 2]$ and $K_2(x, y) = [y + 1, x + 2]$, whereas line 250 introduces
  these constraint correspondences as $X_1, X_2 : K \rightrightarrows \mathbb{R}$.
- **Codomain of $M_1, M_2$ (`line 265`)**: the declaration prints
  $M_1, M_2 : [0, 1]^2 \rightrightarrows \mathbb{R}^2$, while lines 267 and 271 define
  $M_1(x, y), M_2(x, y) \subseteq \mathbb{R}$.
- **Subscript $\theta_2$ in $M_1(x, y)$ (`lines 267–273`)**: For $K_1 = K_2 = [0, 1]$,
  $X_1(x, y) = [x + 1, y + 2]$, $X_2(x, y) = [y + 1, x + 2]$, $\theta_1(x, y) = x^3 - y$, and
  $\theta_2(x, y) = x + y^3$, line 267 displays player 1's best-response set as
  \[
    M_1(x, y) = \{z \in [x + 1, y + 2]: \theta_1(z, y) \le \theta_2(w, y),\text{ for all } w \in [x + 1, y + 2]\},
  \]
  and line 273 states *"Clearly $M_1(x, y) = \{x + 1\}$ and $M_2(x, y) = \{y + 1\}$."*
  On the right-hand side of the inequality defining $M_1(x, y)$, $\theta_2(w, y)$
  is a typographical subscript for player 1's own objective $\theta_1(w, y)$ (compare the general
  definition of $M_\nu$ on line 215 of `main.tex`). Evaluating the literal printed set at the
  feasible strategy profile $(x, y) = (1, 0) \in [0, 1]^2$ gives $[x + 1, y + 2] = [2, 2] = \{2\}$,
  $\theta_1(2, 0) = 2^3 - 0 = 8$, and $\theta_2(2, 0) = 2 + 0^3 = 2$; since $8 \not\le 2$, the
  literal printed set at $(1, 0)$ is $\emptyset$ rather than $\{2\}$.
- **Lean counterexample to the literal printed formula**:
  `Papers.«arxiv_2307_13171».example34_literal_printed_M1_one_zero_eq_empty` in
  `Papers/arxiv_2307_13171/Existence.lean`.
- **Amended formula and example conclusion**: Replacing $\theta_2(w, y)$ with $\theta_1(w, y)$
  yields $M_1(x, y) = \{x + 1\}$ for every $(x, y) \in [0, 1]^2$
  (`Papers.«arxiv_2307_13171».example34_bestResponse_zero_eq_singleton`), matching
  $M_2(x, y) = \{y + 1\}$ (`Papers.«arxiv_2307_13171».example34_bestResponse_one_eq_singleton`),
  and all substantive conclusions of Example 3.4 hold unchanged: the classical GNEP solution set is
  empty for every objective pair (`Papers.«arxiv_2307_13171».example34_gnepSet_eq_empty`), while
  $(1, 1)$ is the unique projected solution under the Euclidean norm
  (`Papers.«arxiv_2307_13171».example34_psgnepSet_eq_singleton`).

### 2. Unique Continuous Projection Selector in Remark 3.6 (`main.tex`, lines 299–301)

- **Remark 3.6**: states informally that Theorem 3.5 extends to any norm making the metric
  projection $P_K$ single-valued and continuous.
- **Lean formalization**: `Papers.«arxiv_2307_13171».nonempty_psgnepSet_of_unique_continuous_proj`
  in `Papers/arxiv_2307_13171/Existence.lean` makes this hypothesis explicit via a continuous
  selector `projK` satisfying `p.projSet (Set.pi Set.univ K) y = {projK y}` for every `y`.

## Source & Attribution

- **Title**: *Remarks on projected solutions for generalized Nash games*
- **Authors / Creators**: Carlos Calderón (Instituto de Matemática y Ciencias Afines, Lima, Perú)
  and John Cotrina (Universidad del Pacífico, Lima, Perú)
- **Source**: `arXiv:2307.13171v1` (2023-07-24) — <https://arxiv.org/abs/2307.13171>
- **License / Public-Domain Dedication**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication —
  <https://creativecommons.org/publicdomain/zero/1.0/> (full legal code:
  <https://creativecommons.org/publicdomain/zero/1.0/legalcode>). The source preprint was dedicated
  by its authors to the public domain under CC0 1.0.
- **Disclaimer of Warranties**: Consistent with Section 4(c) of CC0 1.0, the source work is
  provided "as-is", without warranties or representations of any kind.
- **Adaptation Notice & Non-Endorsement**: These Lean 4 modules (`Papers/arxiv-2307.13171/*.lean`
  and `Papers/arxiv_2307_13171/`) together with `README.md` constitute an
  AI-generated formal mathematical adaptation of `arXiv:2307.13171v1`. Nothing in this
  formalization implies endorsement by the original authors.

## Mathematical Scope

Every definition, proposition, theorem, corollary, remark, and example in the compiled preprint
`arXiv:2307.13171v1` is formalized unconditionally in **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`). No external megatheorem axioms or open-conjecture
hypotheses are used.

Reusable general foundations developed alongside this formalization:
- **Pseudo-continuous functions and Cotrina's Berge theorem**
  (`PaperLib.Topology.Semicontinuity.Pseudocontinuity`): upper, lower, and two-sided
  pseudo-continuity (Morgan–Scalzo 2007), pairwise neighborhood separation, Weierstrass extreme
  value attainment on compact subsets without Hausdorff separation, compact images of upper
  hemicontinuous compact-valued correspondences, the discontinuous Morgan–Scalzo step witness
  separating pseudo-continuity from upper semicontinuity, and Cotrina's Berge minimum/maximum
  theorem for pseudo-continuous objectives (`Cotrina 2022, Theorem 3.4`).
- **Lassonde's fixed-point theorem and seminorm metric projections**
  (`PaperLib.Topology.FixedPoint.Lassonde`): upper hemicontinuous correspondence composition,
  Lassonde's coupled and composite fixed-point theorems for Kakutani-factorizable multifunctions in
  locally convex and finite-dimensional normed spaces (`Lassonde 1990`), and Deutsch–Pollul–Singer
  convexity, compactness, nonemptiness, and upper hemicontinuity of metric projections onto compact
  convex sets under arbitrary real vector-space seminorms (`Seminorm.projSet`).

## Section-to-Module Mapping

| Preprint Section (`arXiv:2307.13171v1`) | Lean Module | Principal Declarations |
|:--- |:--- |:--- |
| Section 2 (Preliminaries) & Section 3 intro (Eq. (1)–(2)) | `Papers.«arxiv_2307_13171».Defs` | `updateStrategy`, `euclideanProdSeminorm`, `nepSet`, `jointConstraint`, `gnepSet`, `psgnepSet`, `mem_gnepSet_iff_mem_nepSet`, `mem_jointConstraint_of_mem_gnepSet`, `gnepSet_subset_psgnepSet`, `psgnepSet_eq_gnepSet_of_subset` |
| Section 3.1: Proposition 3.1, Theorem 3.2, Corollary 3.3, Example 3.4, Theorem 3.5, Remark 3.6 | `Papers.«arxiv_2307_13171».Existence` | `parametricArgmin`, `applyBerge`, `nonempty_psgnepSet_of_isCompact`, `nonempty_gnepSet_of_isCompact`, `example34_gnepSet_eq_empty`, `example34_psgnepSet_eq_singleton`, `nonempty_psgnepSet_of_unique_continuous_proj`, `nonempty_psgnepSet_euclidean_of_isClosed_isBounded`, `noncompactExample_psgnepSet_nonempty` |
| Section 3.2: Rosen coupled constraints (Eq. (3)) & Proposition 3.7 | `Papers.«arxiv_2307_13171».Rosen` | `rosenGnepSet`, `rosenCoordProj`, `rosenSlice`, `rosenPsgnepSet`, `eq_of_mem_jointConstraint_rosenSlice_of_mem_projSet`, `not_exists_ne_mem_rosenSlice_projSet`, `rosenPsgnepSet_subset_rosenGnepSet`, `rosenPsgnepSet_eq_rosenGnepSet` |
| Section 3.3: Augmented $(p + 1)$-player game, Proposition 3.8, & Theorem 3.9 | `Papers.«arxiv_2307_13171».Reformulation` | `augmentedSpace`, `augmentedStrategySet`, `augmentedConstraint`, `augmentedLoss`, `mem_psgnepSet_of_mem_gnepSet_augmented`, `exists_mem_gnepSet_augmented_of_mem_psgnepSet`, `image_augmentedLast_gnepSet_eq_psgnepSet`, `compactProjectedSolutionExistence_of_arrowDebreuPseudocontinuousGNEP` |
| Paper Umbrella | `Papers.«arxiv_2307_13171»` (`Papers/arxiv_2307_13171/`) | Re-exports `Defs`, `Existence`, `Rosen`, and `Reformulation` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.«arxiv-2307.13171»'
```
