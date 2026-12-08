# Expansivity and Periodicity in Algebraic Subshifts (`arXiv:2301.06868v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Jarkko Kari's paper *"Expansivity and periodicity in algebraic subshifts"* (`arXiv:2301.06868v1`, compiled source `DLT_arXiv.tex`). Every compiled mathematical definition, construction, lemma, theorem, corollary, example, and remark in the paper is formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with two local statement discrepancies at `DLT_arXiv.tex:434` and `DLT_arXiv.tex:830` formally refuted, sharpened, and documented in [Formalization Notes](#formalization-notes).

## Formalization Notes

Two local statement discrepancies in `DLT_arXiv.tex` (`arXiv:2301.06868v1`) are shown not to hold as stated via counterexample and paired with sharp amended theorems under standard Lean axioms in [Formalization Notes](#formalization-notes):

1. `DLT_arXiv.tex:434`: prime-cardinality tiles need not yield *strongly* periodic tilings in dimensions $d \ge 2$ when the tile lies in a proper affine subspace (`exists_not_isStronglyPeriodic_tiling_prime_card_two`), though unrestricted periodicity (`isPeriodic_of_isTilingBy_prime_card`) and strong periodicity under full affine span or $d \le 1$ hold.
2. `DLT_arXiv.tex:830`: the prose writes $d \le 5$ rather than $3 \le d \le 5$ for emptiness of $T_{B_2^d}$, whereas $B_2^2$ admits a strongly periodic tiling of $\mathbb{Z}^2$ (`not_forall_tilingsBy_leeSphere_two_empty_of_two_le_five`).

This document records two local statement discrepancies identified during the formalization of Jarkko Kari's *"Expansivity and periodicity in algebraic subshifts"* (`arXiv:2301.06868v1`, compiled source `DLT_arXiv.tex`). Neither affects the main results of Section 4 (Theorems 1–3, Corollaries 1–2, or Examples 1 and 3–6). All disproofs and amended theorems below are proved in [`TilingApplications.lean`](Papers/arxiv_2301_06868/TilingApplications.lean) strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Prime-cardinality tiles and strong periodicity (`DLT_arXiv.tex:434`, `arXiv:2301.06868v1`)

### Note

In Section 3 (`DLT_arXiv.tex:434`), the paper writes without a full-dimensionality or one-dimensional restriction:

> *"Interestingly, if $\lvert D\rvert$ is a prime number then every tiling by $D$ is strongly periodic [Szegedy1998]."*

Under the paper's definitions in Section 2 (`DLT_arXiv.tex:159–161`), *periodic* means having at least one non-zero period vector $\vec{t} \in \mathbb{Z}^d$, whereas *strongly periodic* means having $d$ linearly independent period vectors in $\mathbb{R}^d$. When $d \ge 2$ and a prime-cardinality tile $D \subseteq \mathbb{Z}^d$ is contained in a proper affine subspace, the tiling subshift $T_D$ forces periodicity along vectors parallel to tile differences $\vec{v}_1 - \vec{v}_2$ ($\vec{v}_1, \vec{v}_2 \in D$), which need not span $\mathbb{R}^d$. (In Szegedy (1998), prime-cardinality tiles force a non-zero period vector, and strong periodicity holds whenever $D - \vec{v}_0$ spans $\mathbb{R}^d$ or when $d \le 1$.)

### Formal counterexample (under all standing hypotheses)

Under all standing assumptions ($d \ge 1$, binary tiling configurations in $T_D$, and $|D|$ prime), the $1 \times 2$ horizontal domino $D = \{(0, 0), (1, 0)\} \subseteq \mathbb{Z}^2$ has prime cardinality $|D| = 2$ and admits a valid tiling $c \in T_D$ in which row $x_1 = 0$ is shifted horizontally by $1$ relative to all other rows $x_1 \neq 0$; this tiling is $(2, 0)$-periodic, yet admits no vertical period and is therefore not strongly periodic:

- `Papers.arxiv_2301_06868.exists_not_isStronglyPeriodic_tiling_prime_card_two`
- `Papers.arxiv_2301_06868.not_forall_isStronglyPeriodic_of_isTilingBy_prime_card`

### Sharp amended results proved

- **Unrestricted periodicity**: `Papers.arxiv_2301_06868.isPeriodicWith_prime_mul_sub_of_isTilingBy` proves that $|D|(\vec{v}_1 - \vec{v}_2)$ is a period of every $c \in T_D$ for all $\vec{v}_1, \vec{v}_2 \in D$, and `Papers.arxiv_2301_06868.isPeriodic_of_isTilingBy_prime_card` deduces `IsPeriodic c` for every $c \in T_D$ whenever $|D|$ is prime.
- **Full-rank affine span**: `Papers.arxiv_2301_06868.isStronglyPeriodic_of_isTilingBy_prime_card_of_span_eq_top` proves `IsStronglyPeriodic c` when $|D|$ is prime and $D - \vec{v}_0$ spans $\mathbb{R}^d$.
- **Low dimension**: `Papers.arxiv_2301_06868.isStronglyPeriodic_of_isTilingBy_prime_card_dim_le_one` proves `IsStronglyPeriodic c` unconditionally for prime-cardinality tiles when $d \le 1$.

### 2. Dimension range for empty radius-$2$ Lee-sphere tiling subshifts (`DLT_arXiv.tex:830`, `arXiv:2301.06868v1`)

### Note

In Section 4 (`DLT_arXiv.tex:828–831`), immediately following Example 5 (`\label{ex:ex4}`, whose standing hypothesis is $d \ge 2$), the prose states:

> *"For example, it is known that the Lee sphere $D=B_2^d$ considered in Example~\ref{ex:ex4} does not tile $\Z^d$ in the cases $d\leq 5$, so that in these cases Example~\ref{ex:ex4} concerns the empty subshift!"*

As noted in Example 2 (`DLT_arXiv.tex:411`, citing Golomb–Welch (1970)), the Lee sphere $B_r^d$ admits strongly periodic tilings of $\mathbb{Z}^d$ whenever $d \le 2$ (and in particular at $d = 2$, which satisfies $2 \le d \le 5$, as well as $d = 1$ and $d = 0$). The intended range for emptiness of $T_{B_2^d}$ is $3 \le d \le 5$.

### Formal counterexample (under the standing hypothesis $d \ge 2$ of Example 5)

- `Papers.arxiv_2301_06868.not_forall_tilingsBy_leeSphere_two_empty_of_two_le_five` refutes `∀ d, 2 ≤ d → d ≤ 5 → tilingsBy (leeSphere d 2) = ∅` using `Papers.arxiv_2301_06868.exists_stronglyPeriodic_tiling_leeSphere_of_le_two` (backed by `Combinatorics.Grid.exists_stronglyPeriodic_gridTiling_intL1Ball_of_le_two`), showing that $T_{B_2^2}$ contains a strongly periodic tiling of $\mathbb{Z}^2$ and is therefore non-empty.

## Source & Attribution

- **Title**: *Expansivity and periodicity in algebraic subshifts*
- **Author(s)**: Jarkko Kari
- **Copyright**: Copyright © 2023 Jarkko Kari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.06868 (`arXiv:2301.06868v1`); arXiv cs.DM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope and Module Map

All paper declarations live inside `namespace Papers.arxiv_2301_06868` on top of canonical shared carriers (`SymbolicDynamics.FullShift.Subshift`, `LaurentPolynomialZ`, `Combinatorics.Grid.intL1Ball`, `Combinatorics.Grid.IsGridTiling`, `Combinatorics.Grid.StrongGolombWelchConjectureAt`, `Combinatorics.Grid.WeakGolombWelchConjectureAt`, `EuclideanSpace ℝ (Fin d)`, and `IsLocalization.isPrincipalIdealRing`):

- [`Papers/arxiv_2301_06868/`](Papers/arxiv_2301_06868/) — Root entry module exporting all seven paper modules.
- [`Defs.lean`](Papers/arxiv_2301_06868/Defs.lean) — Multidimensional configurations, translations, periodicity and strong periodicity (`isStronglyPeriodic_iff_exists_coord_period`), pattern complexity, complex and integer Laurent polynomials, formal convolution, annihilator and periodizer ideals ($\mathrm{Ann}$ and $\mathrm{Per}$), discrete half-spaces $H_{\vec{u}}$, directional determinism, and expansive linear subspaces.
- [`AnnihilatorDecomposition.lean`](Papers/arxiv_2301_06868/AnnihilatorDecomposition.lean) — Integer-support lifting (`exists_int_subshift_annihilator_same_support`, `exists_int_annihilator_same_support`, Remark 1), low-complexity periodizers and annihilators (`exists_periodizer_of_hasLowComplexitySubshiftOn`, `exists_annihilator_of_hasLowComplexity`, Lemma 1), finite-alphabet polynomial dilation (`dilatePolyZ_mem_subshiftAnnihilatorIdeal_of_hasFiniteAlphabet`), and difference-binomial annihilator decomposition (`subshift_annihilator_decomposition`, Theorem 1'; `annihilator_decomposition`, Theorem 1).
- [`Expansivity.lean`](Papers/arxiv_2301_06868/Expansivity.lean) — Prodiscrete compactness, boundary-at-zero determinism (`isDeterministicInDir_iff_eq_at_zero`), bounded-slab determinism (`exists_slab_radius_of_isExpansiveSubspace`), corner periodizers (`isDeterministicInDir_of_periodizer_corner`, Lemma 2), Boyle–Lind finiteness and strong periodicity (`finite_of_isDeterministicInEveryDir`, Theorem 2), and difference-binomial hyperplane expansivity (`isExpansiveSubspace_of_prod_diffBinomialC_mem_annihilator`, Lemma 3).
- [`MainTheorems.lean`](Papers/arxiv_2301_06868/MainTheorems.lean) — Finiteness and common coordinate periods of strongly periodic subshifts (`finite_and_common_period_of_all_stronglyPeriodic`), lifting periodizers to annihilators and hyperplane expansivity (`exists_annihilator_supp_inter_subspace_eq_singleton_zero`, `exists_prod_diffBinomialC_not_mem_subspace_of_periodizer`, `isExpansiveSubspace_of_periodizer_supp_inter_eq_zero`, Theorem 3), directional periodizer finiteness (`finite_and_stronglyPeriodic_of_unique_inner_periodizer`, Corollary 1), and non-expansive hyperplane covering and finiteness (`exists_finite_subspaces_containing_nonExpansive`, `finite_nonExpansive_hyperplanes_of_codim_two_periodizer`, Corollary 2).
- [`SubspaceFibers.lean`](Papers/arxiv_2301_06868/SubspaceFibers.lean) — Single-tile characteristic polynomials $f_D$, tiling subshifts $T_D$, Lee spheres $B_r^d$, subspace fibers $f \restriction S$ and restricted ideals $I \restriction S$, monomial-generation equivalence (`one_mem_restrictIdealToSubspace_iff`), and explicit fiber-generation proofs for missing-corner boxes in $\mathbb{Z}^3$ (`missingCornerBox`) and radius-$2$ Lee spheres $B_2^d$ and $B_2^3$.
- [`SubshiftTheory.lean`](Papers/arxiv_2301_06868/SubshiftTheory.lean) — Canonical `SymbolicDynamics.FullShift.Subshift` versions of all main theorems, clopen cylinders (`isClopen_cylinder_alphabet`), allowed-pattern SFTs (`isOfFiniteType_allowedShapeSubshift`, `hasLowComplexitySubshiftOn_allowedShapeSubshift`), orbit closures and language inclusion (`mem_orbitClosureSubshift_iff_configLanguage_subset`), periodizer-to-annihilator non-triviality (`exists_nonzero_annihilator_of_nonzero_periodizer`), `finrank`-based hyperplane normals, 2D line-polynomial strong periodicity (`isStronglyPeriodic_of_periodizer_no_linePolynomial_factor`), and 1D/2D Laurent ideal generation remarks (`one_notMem_span_coord_diffBinomialC`, `isUnit_of_dvd_coord_diffBinomialC`, `one_mem_ideal_iff_isUnit_of_dvd_laurentC`).
- [`TilingApplications.lean`](Papers/arxiv_2301_06868/TilingApplications.lean) — SFT and low-complexity structure of $T_D$ (`isOfFiniteType_tilingsSubshift`, `card_allowedTilingPatterns`), Szegedy reflection $T_{-D} = T_D$ (`tilingsBy_neg_eq`), prime-cardinality tiling periodicity and sharp counterexamples, Examples 1 and 3 (`fourTile3D`, `shiftedRowSquareTiling`, `isStronglyPeriodic_orbitClosure_of_isTilingBy_fourTile3D_of_periodic`), Example 2 and Remark 2 (`weakGolombWelchConjectureAt_two_iff_strong_of_fiber_gen`), and Section 4 applications (Examples 4, 5, and 6).
- Shared library companion: `PaperLib.Combinatorics.Grid.GolombWelch` (translational grid tilings, Strong and Weak Golomb–Welch conjectures, and strongly periodic Lee-ball tilings for $r \in \{0, 1\}$ and $d \le 2$).

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Combinatorics.Grid.StrongGolombWelchConjectureAt` and `Combinatorics.Grid.WeakGolombWelchConjectureAt` (`PaperLib.Combinatorics.Grid.GolombWelch`; Golomb and Welch, 1970; Horak and Kim, 2018), passed as explicit `Prop` hypotheses in Remark 2 (`Papers.arxiv_2301_06868.weakGolombWelchConjectureAt_two_iff_strong_of_fiber_gen`).

## Building

```bash
lake build
```
