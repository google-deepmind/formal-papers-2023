# Terminal Spaces of Monoids (`arXiv:2304.11746`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Amartya Goswami, *Terminal spaces of monoids*, `arXiv:2304.11746`.

## Formalization Notes

The notes below record the statement discrepancies and minor notational/proof issues encountered when formalizing Amartya Goswami, *Terminal spaces of monoids* (`arXiv:2304.11746`; compiled source `main.tex`, `Commun. Korean Math. Soc., 39(1), (2024), 259-266`). Every discrepancy below has both a repaired positive theorem (in [`TerminalSpace.lean`](Papers/arxiv_2304_11746/TerminalSpace.lean) or [`Topology.lean`](Papers/arxiv_2304_11746/Topology.lean)) and an explicit finite counterexample refuting the literal formulation (in [`Errata.lean`](Papers/arxiv_2304_11746/Errata.lean)).

### 1. Forward direction of the Kuratowski-class characterization (Section 2, Proposition, lines 118–123)

- **Source statement**: The operator defined by equation (2.1) (`hkClosureOn F`) is a Kuratowski closure operator on a class $\mathcal{F}$ of ideals of $M$ if and only if $J \cap K \subseteq I \implies J \subseteq I \text{ or } K \subseteq I$ for all ideals $J, K \in \mathcal{I}(M)$ and all $I \in \mathcal{F}$.
- **Note**: The reverse implication (`←`) holds unconditionally, but the forward implication (`→`) fails for general subclasses $\mathcal{F}$, even when every member of $\mathcal{F}$ is a proper ideal. For example, on $M = \mathbb{Z}/6\mathbb{Z}$ with the singleton class $\mathcal{F} = \{\langle 0 \rangle\}$, `hkClosureOn F` equals the identity Kuratowski closure operator, even though $\langle 0 \rangle$ is not strongly irreducible ($\langle 2 \rangle \cap \langle 3 \rangle \subseteq \langle 0 \rangle$ while $\langle 2 \rangle \nsubseteq \langle 0 \rangle$ and $\langle 3 \rangle \nsubseteq \langle 0 \rangle$).
- **Formalization & repair**:
  - Counterexamples: `erratum_prop2_2_forward_false` and `erratum_prop2_2_forward_proper_false` (`Errata.lean`).
  - Sufficient direction: `isKuratowskiClosureOp_hkClosureOn_of_forall` (`TerminalSpace.lean`).
  - Exact characterization for arbitrary $\mathcal{F}$: `isKuratowskiClosureOp_hkClosureOn_iff` (quantifying over family kernels $\mathcal{K}(X), \mathcal{K}(X')$ for nonempty $X, X' \subseteq \mathcal{F}$).
  - Maximality characterization matching line 116: `isKuratowskiClosureOp_hkClosureOn_iff_of_terminalSpace_subset`, showing the literal condition holds once $\mathcal{S}(M) \subseteq \mathcal{F}$ (so every proper ideal is an intersection of members of $\mathcal{F}$).

### 2. Union vs. intersection in Lemma 2.3(3) (, line 135)

- **Source statement**: $\mathcal{HK}(X) \cup \mathcal{HK}(X') = \mathcal{HK}(X \cap X')$ for nonempty $X, X' \subseteq \mathcal{S}(M)$.
- **Note**: The right-hand side `X ∩ X'` is a typographical slip for `X ∪ X'` (which is Theorem 2.1(4), ). For intersections, only $\mathcal{HK}(X \cap X') \subseteq \mathcal{HK}(X) \cap \mathcal{HK}(X')$ holds in general.
- **Formalization & repair**:
  - Counterexamples on `ZMod 6` (with $X = \{P_2, \mathrm{nonunits}\}$, $X' = \{P_3, \mathrm{nonunits}\}$, so $X, X', X \cap X'$ are all nonempty): `erratum_lemma2_3_3_nonempty_inter_false` and `erratum_lemma2_3_3_false` (`Errata.lean`).
  - Valid inclusion: `hkClosure_inter_subset` (`TerminalSpace.lean`), alongside `hkClosure_union` (Theorem 2.1(4)).

### 3. Closure under arbitrary intersections in Lemma 2.3(4) (, line 137)

- **Source statement**: $\bigcap_{\lambda \in \Lambda} \mathcal{HK}(X_\lambda) = \mathcal{HK}\left(\bigcap_{\lambda \in \Lambda} X_\lambda\right)$ for nonempty subsets $X_\lambda \subseteq \mathcal{S}(M)$.
- **Note**: The Kuratowski closure operator $\mathcal{HK}$ does not commute with intersections in general (even for two-element families with nonempty intersection); only the containment $\mathcal{HK}\left(\bigcap_\lambda X_\lambda\right) \subseteq \bigcap_\lambda \mathcal{HK}(X_\lambda)$ always holds. On `ZMod 30` with $X_{\mathrm{true}} = \{Q_2, \mathrm{nonunits}\}$ and $X_{\mathrm{false}} = \{Q_3, \mathrm{nonunits}\}$, the ideal $Q_2 \cup Q_3$ lies in $\mathcal{HK}(X_{\mathrm{true}}) \cap \mathcal{HK}(X_{\mathrm{false}})$ but not in $\mathcal{HK}(\{\mathrm{nonunits}\})$.
- **Note on Theorem 2.4 (, lines 154–166)**: The informal proof of quasi-compactness invokes Lemma 2.3(4); however, quasi-compactness holds unconditionally and is proved directly in `Topology.lean` (`kernel_iUnion_eq_top_of_iInter_closed_empty`, `isClosed_iInter_empty_exists_empty`, `instCompactSpaceTerminalSpace`).
- **Formalization & repair**:
  - Counterexample: `erratum_lemma2_3_4_false` (`Errata.lean`).
  - Valid inclusion: `hkClosure_iInter_subset` (`TerminalSpace.lean`).

### 4. Direction of radical hull inclusions in Lemma 2.3(5) (, line 139)

- **Source statement**: $\mathcal{HK}(X) \subseteq \mathcal{HK}(\langle X \rangle) \subseteq \mathcal{HK}(\sqrt{\langle X \rangle})$.
- **Note**: In addition to using $\mathcal{HK}$ rather than the hull operator $\mathcal{H}$ on subsets/ideals of $M$, the inclusions are reversed: because $S \subseteq \langle S \rangle \subseteq \sqrt{\langle S \rangle}$ and $\mathcal{H}$ is inclusion-reversing, one has $\mathcal{H}(\sqrt{\langle S \rangle}) \subseteq \mathcal{H}(\langle S \rangle) = \mathcal{H}(S)$. On `ZMod 4` with $S = \{0\}$, the ideal $\langle 0 \rangle$ is strongly irreducible and belongs to $\mathcal{H}(S) = \mathcal{H}(\langle S \rangle)$, whereas $2 \in \sqrt{\langle 0 \rangle} \setminus \langle 0 \rangle$, so $\langle 0 \rangle \notin \mathcal{H}(\sqrt{\langle S \rangle})$.
- **Formalization & repair**:
  - Counterexamples: `erratum_lemma2_3_5_zmod4_witness`, `erratum_lemma2_3_5_false`, and `erratum_lemma2_3_5_hull_false` (`Errata.lean`).
  - Amended statements: `idealHull_closure_eq` and `idealHull_radical_closure_subset` (`TerminalSpace.lean`).

### 5. Swapped subspaces in the density characterization (Section 2, Proposition, lines 250–258)

- **Source statement**:
  - (1) $\mathrm{Max}(M)$ is dense in $\mathcal{S}(M)$ if and only if $\sqrt[p]{M} = \sqrt[s]{M}$.
  - (2) $\mathrm{Spec}(M)$ is dense in $\mathcal{S}(M)$ if and only if $\sqrt[m]{M} = \sqrt[s]{M}$.
- **Note**: Both parts swap $\mathrm{Max}(M)$ and $\mathrm{Spec}(M)$ (equivalently, $\sqrt[m]{M}$ and $\sqrt[p]{M}$), as also reflected in the paper's own proof at lines 261–263, which argues for $\overline{\mathrm{Spec}(M)} = \mathcal{S}(M) \iff \sqrt[p]{M} = \sqrt[s]{M}$. Because the empty ideal $\bot$ is prime (hence strongly irreducible) in any commutative monoid, $\sqrt[s]{M} = \sqrt[p]{M} = \bot$ and $\mathrm{Spec}(M)$ is always dense in $\mathcal{S}(M)$, whereas $\mathrm{Max}(M) = \{\mathrm{nonunits}(M)\}$ is dense if and only if $\sqrt[m]{M} = \sqrt[s]{M}$ (equivalently, every element of $M$ is invertible). On `ZMod 6`, $\sqrt[p]{\mathbb{Z}/6\mathbb{Z}} = \sqrt[s]{\mathbb{Z}/6\mathbb{Z}}$ while $\mathrm{Max}(\mathbb{Z}/6\mathbb{Z})$ is not dense, and $\mathrm{Spec}(\mathbb{Z}/6\mathbb{Z})$ is dense while $2 \in \sqrt[m]{\mathbb{Z}/6\mathbb{Z}} \setminus \sqrt[s]{\mathbb{Z}/6\mathbb{Z}}$.
- **Formalization & repair**:
  - Counterexamples: `erratum_prop2_12_part1_false` and `erratum_prop2_12_part2_false` (`Errata.lean`).
  - Repaired equivalences and consequences: `dense_maxSubspace_iff_mRadical_eq_sRadical`, `dense_primeSubspace_iff_pRadical_eq_sRadical`, `dense_maxSubspace_iff_forall_isUnit`, and `dense_primeSubspace` (`Topology.lean`).

### 6. Minor typographical and proof notes

- **Theorem 2.1 (, line 94)**: Reads "Let $M$ be a module" instead of "Let $M$ be a monoid".
- **Notation $\mathcal{HK}$ vs. $\mathcal{H}$ (lines 131, 139, 203, 221)**: Several statements and proofs write $\mathcal{HK}(I)$ or $\mathcal{HK}(\langle m \rangle)$ on ideals/elements where $\mathcal{H}(I)$ (`idealHull`) is intended; in particular, Lemma 2.3(1) ($\mathcal{HK}(M) = \emptyset$, line 131) corresponds to `idealHull_top` ($\mathcal{H}(M) = \emptyset$), Corollary 2.7's proof (line 203) writes $\mathcal{HK}(I) = \mathcal{H}(I)$, and Proposition 2.9 (line 221) corresponds to `compl_idealHull_closure_singleton_eq_univ_iff`.
- **Empty ideal in Theorem 2.6 proof (, line 191)**: The proof writes "Since $\mathcal{K}(X) \neq M$, $\mathcal{K}(X)$ is nonempty." In a commutative monoid, the empty set $\emptyset$ is a prime (and strongly irreducible) ideal, so $\mathcal{K}(X)$ can equal $\emptyset$ (for example, when $\emptyset \in X$). The formalization of `isIrreducible_iff_isStronglyIrreducible_kernel` does not rely on $\mathcal{K}(X)$ being nonempty.
- **Arithmetic monoids (Theorem 2.11, lines 236–246)**: Because the join of two ideals in a commutative monoid is their set union (`coe_sup`), `SemigroupIdeal M` is always a distributive lattice (`isArithmetic_of_commMonoid`) and every ideal is an intersection of strongly irreducible ideals (`eq_sInf_isStronglyIrreducibleIdeal`). In `isArithmetic_iff_eq_sInf_isStronglyIrreducibleIdeal`, the reverse implication still derives distributivity directly from the intersection assumption via the order isomorphism with `Closeds (TerminalSpace M)`, matching the paper's topological argument.

## Source & Attribution

- **Title**: *Terminal spaces of monoids*
- **Author(s)**: Amartya Goswami
- **Copyright**: Copyright © 2023 Amartya Goswami (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11746 (`arXiv:2304.11746v1`); Commun. Korean Math. Soc., 39(1), (2024), 259-266
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, lemmas, theorems, and corollaries compiled in Sections 1 and 2 of `main.tex` are formalized inside `namespace Papers.arxiv_2304_11746` with zero `sorry`s.

Five statements in Section 2 exhibit discrepancies in full generality (the forward direction of the Kuratowski-class characterization, three elementary identities for $\mathcal{HK}$, and the swapped subspaces in the final density proposition). Both amended statements and explicit finite counterexamples (`ZMod 4`, `ZMod 6`, `ZMod 30`) are formalized; see `## Formalization Notes`.

## Modules

- [`Papers/arxiv_2304_11746/`](Papers/arxiv_2304_11746/) — Umbrella module re-exporting the entire formalization (`Papers.arxiv_2304_11746`).
- [`Ideals.lean`](Papers/arxiv_2304_11746/Ideals.lean) — Section 1 ideal preliminaries (`SemigroupIdeal M`), ideal product and radical, prime/maximal/irreducible/strongly irreducible ideals, distributivity of the ideal lattice, Zorn decomposition into strongly irreducible ideals, Noetherian monoids, and the $m$-, $p$-, and $s$-radicals.
- [`TerminalSpace.lean`](Papers/arxiv_2304_11746/TerminalSpace.lean) — Section 2 definition of `TerminalSpace M` ($\mathcal{S}(M)$), kernel $\mathcal{K}$, hulls $\mathcal{H}(I)$ and $\mathcal{H}(S)$, hull-kernel operator $\mathcal{HK}$, Kuratowski closure axioms, Zariski topology via `TopologicalSpace.cechClosureTopology`, and valid/repaired closure properties.
- [`Topology.lean`](Papers/arxiv_2304_11746/Topology.lean) — Section 2 topological results: quasi-compactness, $T_0$, $T_1$ characterization, irreducibility, quasi-sobriety and unique generic points, bijection between irreducible components and minimal strongly irreducible ideals, unit characterization via principal hulls, Noetherian terminal spaces, arithmetic monoids, repaired subspace-density criteria for `Max(M)` and `Spec(M)`, and concrete non-vacuity/separation witnesses.
- [`Errata.lean`](Papers/arxiv_2304_11746/Errata.lean) — Finite counterexamples on `ZMod 4`, `ZMod 6`, and `ZMod 30` refuting the five Section 2 literal discrepancies.

## Upstream Canonical Carriers

- **Ideals & units of commutative monoids**: `[CommMonoid M]`, `SemigroupIdeal M` (`Mathlib.Algebra.Group.Ideal`), `SemigroupIdeal.nonunitsIdeal` (`PaperLib.GroupTheory.Semigroup.IdealLattice`), `IsUnit` (`Mathlib.Algebra.Divisibility.Units`), `IsCoatom` (`Mathlib.Order.Atoms`), `InfPrime`, `InfIrred` (`Mathlib.Order.Irreducible`), `Minimal` (`Mathlib.Order.Minimal`), `WellFoundedGT` (`Mathlib.Order.OrderIsoNat`).
- **Kuratowski closure & Zariski topology**: `TopologicalSpace.IsKuratowskiClosureOp`, `TopologicalSpace.cechClosureTopology` (`PaperLib.Topology.Sets.CechClosure`), `CompactSpace`, `T0Space`, `T1Space`, `QuasiSober`, `IsGenericPoint`, `irreducibleComponents`, `NoetherianSpace`, `Closeds`.
- **Counterexamples**: `ZMod` (`Mathlib.Data.ZMod.Defs`, `Mathlib.Data.ZMod.Basic`).

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2304_11746'
```
