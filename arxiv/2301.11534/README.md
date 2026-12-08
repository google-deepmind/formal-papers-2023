# Variations of Star Selection Principles on Hyperspaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Javier Casas-de la Rosa, *Variations of star selection principles on
Hyperspaces* (`arXiv:2301.11534v1`).

## Formalization Notes

See [Formalization Notes](#formalization-notes) for formalization notes concerning the non-degeneracy hypotheses on
open tuples in $c_V(\Delta)$-covers and $k_F(\Delta)$-covers, as well as the standing finite-union
closure remark for $\mathbb{CS}(X)$.

All notes below refer to the compiled LaTeX source `main.tex` of
Javier Casas-de la Rosa, *Variations of star selection principles on Hyperspaces*
(`arXiv:2301.11534v1`). All counterexample spaces satisfy every standing assumption of Section 1.1
(line 78: Hausdorff, non-compact, and non-paracompact), witnessed in Lean on the Mrówka–Isbell
space `Topology.PsiSpace Papers.arxiv_2301_11534.coveringMadFamily`
(`Papers.arxiv_2301_11534.t2Space_psiSpace_coveringMadFamily`,
`Papers.arxiv_2301_11534.not_compactSpace_psiSpace_coveringMadFamily`,
`Papers.arxiv_2301_11534.not_paracompactSpace_psiSpace_coveringMadFamily`, and
`Papers.arxiv_2301_11534.not_metrizableSpace_psiSpace_coveringMadFamily`).

### 1. Nonempty Open-Set Guard in the Definition of $c_V(\Delta)$-Cover

- **Source location**: `main.tex`, Section 2,
  Definition  (line 181), used in
  Lemma  (line 190).
- **Note**: Definition  quantifies over arbitrary open
  subsets $V_1, \dots, V_m$ of $X$ without requiring $V_i \neq \emptyset$ (which, under
  $\mathbb{F}(X) \subseteq \Delta$ and $T_1$, is equivalent to the basic Vietoris open set
  $\langle V_1, \dots, V_m \rangle \cap \Delta$ being nonempty). If $V_1 = \emptyset$, no subset
  $F \subseteq X$ can satisfy $F \cap V_1 \neq \emptyset$, so no family
  $\mathcal{U} \subseteq \Delta^c$ satisfies the unguarded condition on any topological space $X$
  (in particular, on the Hausdorff, non-compact, non-paracompact space
  `PsiSpace coveringMadFamily`), even when $\mathcal{U}^c = \Delta$ is dense in
  $(\Delta, \mathbf{V})$.
- **Lean counterexamples**: `Papers.arxiv_2301_11534.not_unrestricted_cVDeltaCover_of_empty_open`,
  `Papers.arxiv_2301_11534.not_unrestricted_cVDeltaCover_psiSpace`, and
  `Papers.arxiv_2301_11534.not_unrestricted_cvdeltas_iff_dense_psiSpace` in
  `Papers/arxiv_2301_11534/`.
- **Formalized statement**: `Papers.arxiv_2301_11534.IsCVDeltaCover` quantifies over tuples
  `v : OpenTuple X` with `∀ i, (v.sets i).Nonempty`. Under this condition (together with
  $\mathbb{F}(X) \subseteq \Delta$ and $T_1$), Lemma  holds
  unconditionally (`Papers.arxiv_2301_11534.isCVDeltaCover_iff_dense`).

### 2. Non-Degeneracy Guard $V_i \cap K^c \neq \emptyset$ in the Definition of $k_F(\Delta)$-Cover

- **Source location**: `main.tex`, Section 3,
  Definition  (line 416), used in
  Lemma  (line 424).
- **Note**: While $\pi_F(\Delta)$-networks in Section 3 restrict to tuples
  $(K; V_1, \dots, V_n)$ satisfying $V_i \cap K^c \neq \emptyset$ for all $1 \le i \le n$
  (lines 405–406), Definition  quantifies over an arbitrary
  compact set $K \subseteq X$ and arbitrary open sets $V_1, \dots, V_m \subseteq X$. Whenever
  $V_i \subseteq K$ (for instance, $K = V_1 = \{\mathrm{nat}\, 0\}$ using the isolated point
  $\mathrm{nat}\, 0$ in the Hausdorff, non-compact, non-paracompact Mrówka–Isbell space
  `PsiSpace coveringMadFamily`, where $V_1$ is nonempty and open), no $U \supseteq K$ and $F$
  disjoint from $U$ can satisfy $F \cap V_i \neq \emptyset$, so the unguarded condition is
  unsatisfiable for every family $\mathcal{U}$ and breaks the reverse direction of
  Lemma .
- **Lean counterexamples**:
  `Papers.arxiv_2301_11534.not_unrestricted_kFDeltaCover_of_compact_superset`,
  `Papers.arxiv_2301_11534.not_unrestricted_kFDeltaCover_psiSpace`, and
  `Papers.arxiv_2301_11534.not_unrestricted_kFdeltas_iff_dense_psiSpace` in
  `Papers/arxiv_2301_11534/`.
- **Formalized statement**: `Papers.arxiv_2301_11534.IsKFDeltaCover` quantifies over non-degenerate
  Fell tuples `t : FellTuple X` (satisfying $V_i \cap K^c \neq \emptyset$ for all $i$). Under this
  condition (together with $\mathbb{F}(X) \subseteq \Delta$ and $T_1$),
  Lemma  holds unconditionally
  (`Papers.arxiv_2301_11534.isKFDeltaCover_iff_dense`).

### 3. Finite-Union Closure Standing Hypothesis vs. $\mathbb{CS}(X)$

- **Source location**: `main.tex`, Section 1.1 (line 78),
  Section 2 (line 142), and Corollaries , ,
  , , ,
  , ,  (part 3 of each).
- **Note**: Section 2 introduces the standing assumption that $\Delta \subseteq \mathrm{CL}(X)$
  contains all singletons and is closed under finite unions, and then specializes the main theorems
  to $\Delta = \mathbb{CS}(X)$ (the family of all convergent sequences of $X$). On the Hausdorff,
  non-compact, non-paracompact Mrówka–Isbell space $X = \Psi(\mathcal{A})$
  (`PsiSpace coveringMadFamily`), enumerating two distinct members $A_1, A_2 \in \mathcal{A}$ gives
  two nontrivial sequences converging to the distinct remainder points $A_1 \neq A_2$; their union
  in $\mathrm{CL}(X)$ has two distinct non-isolated limit points and therefore does not belong to
  $\mathbb{CS}(X)$. Thus $\mathbb{CS}(X)$ is not closed under binary unions.
- **Lean counterexamples**: `Papers.arxiv_2301_11534.exists_convSeqs_sup_not_mem_convSeqs_psiSpace`
  in `Papers/arxiv_2301_11534/VietorisBridges.lean` (complemented by
  `TopologicalSpace.NonemptyCloseds.exists_convSeqs_sup_not_mem_convSeqs_rat` on $\mathbb{Q}$).
- **Formalized statement**: The proofs of Lemmas  and
   and all eight characterization theorems only require the weaker
  hypothesis $\mathbb{F}(X) \subseteq \Delta$ (which follows from singleton membership plus finite
  union closure via `NonemptyCloseds.finites_subset_of_singleton_sup`, and also holds directly for
  $\mathbb{CS}(X)$ via `NonemptyCloseds.finites_subset_convSeqs`). Stating the main theorems under
  `finites X ⊆ Δ` preserves full generality and yields all four hyperspace corollaries
  ($\mathrm{CL}(X)$, $\mathbb{K}(X)$, $\mathbb{CS}(X)$, $\mathbb{F}(X)$) unconditionally.

## Source & Attribution

- **Title**: Variations of star selection principles on Hyperspaces
- **Author**: Javier Casas-de la Rosa
- **Copyright**: Copyright © 2023 Javier Casas-de la Rosa (retained under the Creative Commons
  license below).
- **Source**: [arXiv:2301.11534v1](https://arxiv.org/abs/2301.11534) (formalized version:
  `arXiv:2301.11534v1`, submitted 2023-01-26).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  https://creativecommons.org/licenses/by/4.0/
  (legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The source work is provided under CC BY 4.0 without warranties of
  any kind; see Section 5 (Disclaimer of Warranties and Limitation of Liability) of the CC BY 4.0
  legal code at https://creativecommons.org/licenses/by/4.0/legalcode.
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2301_11534/`,
  `Papers/arxiv_2301_11534/*.lean`, and `README.md`) is an AI-generated adaptation
  translating and formalizing the mathematical definitions, statements, and proofs of the source
  preprint into Lean 4. No endorsement by or affiliation with the original author or copyright
  holder is implied.

## Mathematical Scope

This formalization covers all definitions, examples, lemmas, theorems, and corollaries of the
compiled preprint `arXiv:2301.11534v1`, proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no additional axioms, conjectures, or unproved hypotheses.
All package declarations reside strictly inside `namespace Papers.arxiv_2301_11534`.

All hyperspaces are modeled directly as genuine topological subspaces of the Vietoris hyperspace
and the Chabauty–Fell hyperspace of closed subsets:

- `TopologicalSpace.NonemptyCloseds X` ($\mathrm{CL}(X)$) and its standard subfamilies
  `compacts X` ($\mathbb{K}(X)$), `convSeqs X` ($\mathbb{CS}(X)$), and `finites X`
  ($\mathbb{F}(X)$);
- `TopologicalSpace.NonemptyCloseds.VietorisSubspace Δ` ($(\Delta, \mathbf{V})$), carrying the
  subspace topology induced from `TopologicalSpace.vietoris X`, with topological basis of nonempty
  open-hit / union-miss Vietoris sets and canonical Hausdorff homeomorphism
  $(\mathbb{K}(X), \mathbf{V}) \simeq_t \mathrm{NonemptyCompacts}(X)$;
- `TopologicalSpace.NonemptyCloseds.FellSubspace Δ` ($(\Delta, \mathbf{F})$), carrying the
  subspace topology induced from `TopologicalSpace.ChabautyCloseds X`, with topological basis of
  non-degenerate compact-miss / open-hit Fell sets;
- `Topology.IsSelStronglyStarMenger` ($\mathrm{selSSM}$),
  `Topology.IsSelStronglyStarRothberger` ($\mathrm{selSSR}$),
  `Topology.IsAbsStronglyStarMenger` ($\mathrm{aSSM}$), and
  `Topology.IsAbsStronglyStarRothberger` ($\mathrm{aSSR}$) on arbitrary topological spaces.

## Section-to-Module Mapping

| Source section (`arXiv:2301.11534v1`) | Lean module(s) | Main declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction and preliminaries) | `PaperLib.Topology.Hyperspace.NonemptyCloseds`, `PaperLib.Topology.SelectionPrinciples.Star` | `NonemptyCloseds`, `VietorisSubspace`, `FellSubspace`, `compacts`, `convSeqs`, `finites`, `starOf`, `starOfPoint`, `IsSelStronglyStarMenger`, `IsSelStronglyStarRothberger`, `IsAbsStronglyStarMenger`, `IsAbsStronglyStarRothberger` |
| Sections 2–3 (Shared definitions) | `Papers.arxiv_2301_11534.Defs` | `Papers.arxiv_2301_11534.OpenTuple`, `FellTuple`, `complFamily`, `IsPiVNetwork`, `IsPiVNetworkAll`, `IsCVDeltaCover`, `IsPiFNetwork`, `IsKFDeltaCover`, `SatisfiesSVM`, `SatisfiesSVR`, `SatisfiesAVM`, `SatisfiesAVR`, `SatisfiesSFM`, `SatisfiesSFR`, `SatisfiesAFM`, `SatisfiesAFR` |
| Section 2 (Vietoris bridges & example) | `Papers.arxiv_2301_11534.VietorisBridges` | `exists_piVNetwork_compacts_not_piVNetwork`, `isCVDeltaCover_iff_dense`, `isPiVNetwork_iff_isOpenCover`, `not_unrestricted_cVDeltaCover_of_empty_open`, `not_unrestricted_cVDeltaCover_psiSpace`, `exists_convSeqs_sup_not_mem_convSeqs_psiSpace` |
| Section 2 (Vietoris characterizations) | `Papers.arxiv_2301_11534.VietorisPrinciples` | `isSelStronglyStarMenger_vietoris_iff`, `isSelStronglyStarRothberger_vietoris_iff`, `isAbsStronglyStarMenger_vietoris_iff`, `isAbsStronglyStarRothberger_vietoris_iff`, and 16 four-hyperspace corollaries |
| Section 3 (Fell bridges) | `Papers.arxiv_2301_11534.FellBridges` | `isKFDeltaCover_iff_dense`, `isPiFNetwork_iff_isOpenCover`, `not_unrestricted_kFDeltaCover_of_compact_superset` |
| Section 3 (Fell characterizations) | `Papers.arxiv_2301_11534.FellPrinciples` | `isSelStronglyStarMenger_fell_iff`, `isSelStronglyStarRothberger_fell_iff`, `isAbsStronglyStarMenger_fell_iff`, `isAbsStronglyStarRothberger_fell_iff`, and 16 four-hyperspace corollaries |
| Sections 2–3 (Formalization notes & witnesses) | `Papers.arxiv_2301_11534.Witnesses` | `not_unrestricted_kFDeltaCover_psiSpace`, `not_unrestricted_cvdeltas_iff_dense_psiSpace`, `not_unrestricted_kFdeltas_iff_dense_psiSpace`, `satisfies{SVM,SVR,AVM,AVR,SFM,SFR,AFM,AFR}_finites_rat`, `vietoris_equivs_compacts_psiSpace`, `fell_equivs_compacts_psiSpace` |
| Umbrella re-export | `Papers.arxiv_2301_11534` | Re-exports all six package modules |
