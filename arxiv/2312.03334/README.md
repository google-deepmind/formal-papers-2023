# Automorphisms of self-similar trees (`arXiv:2312.03334`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Automorphisms of self-similar trees*
- **Author(s)**: Tobias Hartnick, Merlin Incerti-Medici
- **Copyright**: Copyright © 2023 Tobias Hartnick, Merlin Incerti-Medici (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03334 (`arXiv:2312.03334v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview & Formalization Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of Tobias Hartnick and
Merlin Incerti-Medici, *Automorphisms of self-similar trees* (`arXiv:2312.03334`, staged
2023-12-06 LaTeX source), exported via `Papers/arxiv_2312_03334/` under
`namespace Papers.arxiv_2312_03334`.

- **Axioms**: Every theorem, proposition, lemma, corollary, construction, and worked example is
  proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`,
  `Quot.sound`), with zero custom axioms or megatheorems.
- **Errata**: Three minor discrepancies in the compiled source text (Sections 4.2, 4.3, and 4.4)
  are documented in [Formalization Notes](#formalization-notes), each paired with a compiling counterexample and a
  sharp repaired theorem.

---

## Module Map

| Module | Paper Sections | Key Formalized Results |
| :--- | :--- | :--- |
| `Covering.lean` | Sections 2.1–2.2 | Rooted directed multigraphs (`RootedGraph`), connectedness, trees (`IsTree`), covering morphisms (`IsCovering`, Proposition `\label{Covering1}`, Corollary `\label{CoveringCrit}`, Lemma `\label{InjectiveCovering}`, Corollary `\label{TreeCovering}`), universal covering tree (`universalCover`), universal property, lifting automorphisms. |
| `SemidirectTower.lean` | Section 1.4, Section 5.4 | Left-coset semidirect product (`LeftSemidirect`), split group extensions (`SplitExtensionMulEquiv`), right-nested iterated semidirect products (`IteratedSemidirect`), sequential profinite inverse limits (`towerSeq` via `ProfiniteGrp.InverseGroupSeq`). |
| `Automata.lean` | Sections 2.1, 2.3 | Partial DFAs (`PartialDFA`), reachability and reachable closure, admissible edge labellings (`IsAdmissibleLabelling`), equivalence between DFAs and finite connected labelled graphs, path labellings, label lifting, path language trees (`PathLanguageTree`). |
| `Portraits.lean` | Section 3 | Portraits of automorphisms (`Portrait`, `portraitOfAut`), word evaluation (`Portrait.evalWord`), characterization of portraits defining automorphisms (Theorem `\label{AbstractPortraitsGood}`, Lemma `\label{lem:induction.over.portrait}`, Remark `\label{rem:PortraitsGood}`). |
| `MyhillNerode.lean` | Sections 1.2, 4.2, 4.3, 4.5 | Self-similar structures (`SelfSimilarStructure`), Belk–Bleak–Matucci equivalence (Theorem `\label{BBMThm}`), geometric Myhill–Nerode quotient (`minimalQuotient`), universal property & uniqueness (Propositions `\label{MinCovQ1}`, Corollary `\label{MinCovQ2}` + repair & counterexample), edge automorphisms (Corollary `\label{AutEdge}`), `Aut`-rigid self-similar structures (Proposition `\label{S0}` & Corollary), and Section 4.2 erratum counterexample. |
| `TruncatedSubtrees.lean` | Section 4.4 | Depth-`d` truncated subtrees (`truncatedSubtree`), geometric Nerode relations `≡` and `≡_d` (`graphNerodeRel`, `graphNerodeRelAt`), star-count inductive step, stabilization `< |Q|`, and finite-level determination (Lemma `\label{lem:finite.levels.determine.full.subtree}`, `graphNerodeRel_tfae`). |
| `GeometricMoore.lean` | Section 4.4 | Finset partitions, coarsest common refinement, literal and repaired geometric Moore algorithm (Definition `\label{def:Moore}`, Proposition line 835), computable decision procedure and minimal covering quotient (Corollary `\label{MooreExist}`, `mooreMinimalQuotient_iso_minimalQuotient`), and multigraph loop-bound counterexample (`mooreLiteral_counterexample`). |
| `TreeAutTopology.lean` | Sections 5.1–5.2 | Subtree-to-sublanguage identifications, pointwise convergence topology and profinite compactness of `RootedAut (PathLanguageTree A)`, rigid vertex and level stabilizers (`ristVertex`, `ristLevel`, Proposition `\label{RigidStab}`), portrait multiplication on rigid stabilizers (Lemma `\label{RistPortrait}`), and convergent infinite products (Corollary `\label{PortraitInfProd}`). |
| `AdmissiblePortraits.lean` | Sections 1.3, 1.5, 5.1–5.3 | Admissible permutations and portraits (`AdmissiblePerm`, `AdmissiblePortrait`), local isomorphisms and admissibility (Proposition `\label{prop:Isomorphisms.of.subtrees.are.automorphisms.of.sublanguage}`, Lemma `\label{PreSigmas}`, Theorem `\label{thm:main.result.on.local.permutations}`), retractions onto rigid stabilizers (Construction `\label{Defret}`, Lemma `\label{retpre}`, Corollary `\label{PortraitLocal}`), basic automorphisms (Construction `\label{con:basic.automorphisms}`), level surjectivity (Lemma `\label{gammaSection}`), portrait bijection and topological generation (Theorems `\label{PortraitBijection}`, Corollary `\label{Generators}`). |
| `GroupStructure.lean` | Sections 1.4, 5.4 | Canonical level section `levelSection`, level action, split exact sequence isomorphism `ristLevelSemidirectEquiv` (Proposition `\label{Semidirect1}`), iterated semidirect product tower `SymLe` / `SymDFA`, profinite topological group isomorphisms `autContinuousMulEquivRistQuotientLimit` and `autContinuousMulEquivSymDFA` (Theorems `\label{Structure}`), restriction to `Rist(n)` (Corollary), and explicit portrait multiplication formula (Remark). |
| `AutGroupSize.lean` | Sections 1.3, 5.5 | Double edges and recurrent double edges (`IsDoubleEdge`, `IsRecurrentDoubleEdge`, `HasRecurrentDoubleEdge`), path pigeonhole characterization of permutable vertices, four-way equivalence `aut_size_tfae` (Section 5.5 Theorem), finite-vs-continuum dichotomy `card_rootedAut_finite_or_continuum` (Section 5.5 Corollary), Introduction Size Corollary, and concrete continuum and finite nontrivial witnesses. |
| `RegularLanguageAction.lean` | Sections 4.3, 4.5, 6 | Geometric minimization DFA with fiber-set alphabet (Construction `\label{ell'}`), induced action on regular languages, path pushing and path lifting (Lemma `\label{lem:choosingtherightrepresentative}`, Construction `\label{con:Algorithmtoliftwords}`), and complete formalization of the five-state DFA worked examples from Figures 1 and 4 (Examples `\label{exam:geometric.vs.language.myhill.nerode}`, Section 4.5 Example, and Example `\label{exam:how.to.switch.labelings}`). |

## Formalization Notes

Source: Tobias Hartnick, Merlin Incerti-Medici, *Automorphisms of self-similar trees*,
`arXiv:2312.03334` (staged 2023-12-06 LaTeX source
`Automorphisms_of_self-similar_trees.tex`).

Three minor mathematical discrepancies in the compiled source text were identified during
formalization; each is accompanied below by a compiling counterexample under all standing
assumptions of the source and a sharp repaired theorem.

---

### 1. Maximal Self-Similar Structure on a Universal Covering Tree

- **Location**: Section 4.2, Construction `\label{example:pathlanguagetree}` (*Self-similar
  structures on a universal covering tree*), lines 626–629.
- **Original statement**: For a finite connected graph $A$ with universal covering tree
  $\pi : T \to A$ and type map $\mathrm{type} := \pi_0$, the construction defines
  $S_A^{\max}(v, w) := \{\widehat{\psi} \mid \psi \in \mathrm{Aut}(A_{\pi_0(v)})\}$
  (for $\pi_0(v) = \pi_0(w)$) and claims that this defines a self-similar structure on $T$.
- **Discrepancy**: Axiom (M0) of Definition `\label{def:selfsimilartree}` (line 598) requires
  every morphism $\varphi \in S(v, w)$ to preserve vertex types, i.e.
  $\pi_0(\varphi(u)) = \pi_0(u)$ for all $u \in V(T_v)$. A general rooted automorphism
  $\psi \in \mathrm{Aut}(A_q)$ need not fix vertices of $A_q$; its lift $\widehat{\psi}$
  satisfies $\pi_0(\widehat{\psi}(u)) = \psi_0(\pi_0(u))$, which differs from $\pi_0(u)$
  whenever $\psi_0 \neq \mathrm{id}$.
- **Counterexample**: In `Papers/arxiv_2312_03334/MyhillNerode.lean`, the 3-vertex connected
  finite rooted graph `threeVertexForkGraph` (vertices `{0, 1, 2}`, root `0`, edges
  `0 → 1`, `0 → 2`, `1 → 1`, `2 → 2`) admits the automorphism swapping vertices `1` and `2`,
  whose lift to $T$ fails axiom (M0)
  (`exists_lift_aut_not_typePreserving_threeVertexFork`).
- **Sharp repair**: Restricting $\psi$ to the edge automorphism group
  $\mathrm{Aut}_0(A_{\pi_0(v)}) = \ker(\mathrm{Aut}(A_{\pi_0(v)}) \to \mathrm{Sym}(V(A_{\pi_0(v)})))$
  yields the largest family of lifts preserving $\pi_0$ (`liftEdgeAutOfCovering` and the
  corresponding self-similar structure in `MyhillNerode.lean`). For minimal graphs,
  Corollary `\label{AutEdge}` shows $\mathrm{Aut}(\overline{A}) = \mathrm{Aut}_0(\overline{A})$,
  so the two constructions coincide in the minimal case.

---

### 2. Edge-Count Uniqueness Criterion for Minimal Covering Quotients

- **Location**: Section 4.3, Corollary `\label{MinCovQ2}`(ii), line 689.
- **Original statement**: Let $A$ be a covering quotient of a self-similar tree $T$, and let
  $\overline{A}$ be the minimal covering quotient of $T$. Part (ii) asserts that
  $e(A) \ge e(\overline{A})$, with equality if and only if $A \cong \overline{A}$.
- **Discrepancy**: While $e(A) \ge e(\overline{A})$ holds unconditionally
  (`card_edges_ge_minimal`), equality $e(A) = e(\overline{A})$ does not imply
  $A \cong \overline{A}$ when $A$ contains distinct sink vertices (vertices of out-degree $0$).
  All sink vertices have isomorphic (single-vertex) subtrees and hence map to the same vertex
  of $\overline{A}$, contributing $0$ outgoing edges regardless of fiber size.
- **Counterexample**: In `Papers/arxiv_2312_03334/MyhillNerode.lean`, the 3-vertex connected
  finite rooted graph `threeVertexLeafGraph` (vertices `{0, 1, 2}`, root `0`, edges
  `0 → 0`, `0 → 1`, `0 → 2`) has $3$ edges, matching the $3$ edges of its 2-vertex minimal
  covering quotient $\overline{A}$, yet $|V(A)| = 3 \neq 2 = |V(\overline{A})|$, so
  $A \not\cong \overline{A}$ (`exists_nonIso_covering_same_card_edges`).
- **Sharp repair**: Assuming every vertex of $A$ has at least one outgoing edge
  (`∀ a : A, Nonempty (Quiver.Star a)`), equality $e(A) = e(\overline{A})$ implies
  $A \cong \overline{A}$ (`iso_of_card_edges_eq_minimal` in `MyhillNerode.lean`).

---

### 3. Inner Loop Bound in the Geometric Moore Algorithm for Multigraphs

- **Location**: Section 4.4, Notation (line 815), Definition `\label{def:Moore}` (lines
  824–831), and Proposition (line 835).
- **Original statement**: For a finite connected directed multigraph $A = (Q, \mathcal{E}, s, t, \epsilon)$,
  the geometric Moore algorithm refines partitions by iterating the outgoing-edge count
  parameter $n$ over $0 \le n \le |Q|$ (forming splits $(P, n)$ for $n \le |Q|$), and the
  Proposition (line 835) asserts that this computes the geometric Nerode equivalence partition.
- **Discrepancy**: In a directed multigraph, parallel edges allow a vertex to have more than
  $|Q|$ outgoing edges into a single block $P \subseteq Q$. Whenever two non-equivalent vertices
  both have strictly more than $|Q|$ edges into $P$ (for instance, different numbers $> |Q|$),
  every split $(P, n)$ with $n \le |Q|$ places both vertices in the complement block and fails
  to separate them.
- **Counterexample**: In `Papers/arxiv_2312_03334/GeometricMoore.lean`, the 2-vertex connected
  finite directed multigraph `twoVertexMultigraph` (vertices `Bool`, root `false`, $3$ parallel
  edges `false → true`, $4$ parallel self-loops `true → true`) has $|Q| = 2$, vertices `false`
  and `true` are non-equivalent already at depth $1$, yet the literal algorithm
  `moorePartitionLiteral` leaves them in the trivial partition `{Finset.univ}`
  (`mooreLiteral_counterexample`).
- **Sharp repair**: Replacing the loop upper bound $|Q|$ by the total number of directed edges
  $|\mathcal{E}|$ (`totalEdgeCount A`) covers every attainable edge count `edgeCountInto A q P`
  and computes the exact geometric Nerode partition (`moorePartition_eq_nerodePartition`,
  `sameBlock_mooreStep_iff`, `sameBlock_moorePartition_iff` in `GeometricMoore.lean`).
