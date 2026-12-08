# Encoding de Finetti's Coherence within Łukasiewicz Logic and MV-Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tommaso Flaminio and Sara Ugolini, *"Encoding de Finetti's coherence within
Łukasiewicz logic and MV-algebras"* (`arXiv:2303.06963`), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms.

## Formalization Notes

Source: Tommaso Flaminio and Sara Ugolini, *"Encoding de Finetti's coherence within Łukasiewicz
logic and MV-algebras"*, `arXiv:2303.06963` (`main.tex`).

### 1. Section 3, Example and Figure 2 (`main.tex:514-526`, )

- **Compiled statement (`main.tex:517-526`)**: For the two-variable events
  $\varphi_1 = x \oplus y$, $\varphi_2 = x \odot y$, and $\varphi_3 = x \wedge y$, line 520 writes
  $$\mathscr{C}_{\mathcal{E}} = \mathrm{co}\{\langle 0, 0, 0 \rangle, \langle 1, 0, 0 \rangle, \langle 1, 1, 1 \rangle, \langle 1, 1/2, 0 \rangle\},$$
  and lines 524–526 identify the projections onto $(x \oplus y, x \wedge y)$,
  $(x \odot y, x \wedge y)$, and $(x \oplus y, x \odot y)$ with the coherent sets of
  $\mathcal{E}' = \{\varphi_1, \varphi_2\}$, $\mathcal{E}'' = \{\varphi_2, \varphi_3\}$, and
  $\mathcal{E}''' = \{\varphi_2, \varphi_3\}$, concluding that $\mathscr{C}_{\mathcal{E}'}$ and
  $\mathscr{C}_{\mathcal{E}'''}$ coincide.
- **Discrepancy and counterexamples**:
  1. For all $(x, y) \in [0, 1]^2$, $x \odot y = \max(x + y - 1, 0) \le \min(x, y) = x \wedge y$,
     so every point $p \in \mathscr{C}_{\mathcal{E}}$ satisfies $p_2 \le p_3$; hence
     $\langle 1, 1/2, 0 \rangle \notin \mathscr{C}_{\mathcal{E}}$
     (`Papers.arxiv_2303_06963.not_mem_exThreeEvents_paperVertex` in `CoherenceGeometry.lean`).
     At $(x, y) = (1/2, 1/2)$, $(x \oplus y, x \odot y, x \wedge y) = \langle 1, 0, 1/2 \rangle$.
  2. Under the literal subsets $\{\varphi_1, \varphi_2\}$ and $\{\varphi_2, \varphi_3\}$, the point
     $\langle 1, 0 \rangle$ (realized at $(1, 0)$) lies in $\mathscr{C}_{\varphi_1, \varphi_2}$
     whereas $\mathscr{C}_{\varphi_2, \varphi_3} \subseteq \{p \in [0, 1]^2 \mid p_1 \le p_2\}$, so
     $\mathscr{C}_{\varphi_1, \varphi_2} \neq \mathscr{C}_{\varphi_2, \varphi_3}$
     (`Papers.arxiv_2303_06963.not_coherentSet_eq_phi12_phi23` in `CoherenceGeometry.lean`).
- **Formalization**: Replacing $\langle 1, 1/2, 0 \rangle$ by $\langle 1, 0, 1/2 \rangle$ yields the exact
  polytope (`Papers.arxiv_2303_06963.exThreeEventsRepaired`), and matching the coordinate labels
  with $\mathcal{E}' = \{\varphi_1, \varphi_3\}$, $\mathcal{E}'' = \{\varphi_2, \varphi_3\}$, and
  $\mathcal{E}''' = \{\varphi_1, \varphi_2\}$ gives
  $\mathscr{C}_{\varphi_1, \varphi_3} = \mathscr{C}_{\varphi_1, \varphi_2} = \mathrm{co}\{\langle 0, 0 \rangle, \langle 1, 0 \rangle, \langle 1, 1 \rangle\}$
  (`Papers.arxiv_2303_06963.exThreeEventsProjections`).

### 2. Section 5.1, Characterization of Coherent Sets (`main.tex:852-860`, )

- **Compiled statement (`main.tex:852-860`)**: For a convex subset $\mathscr{C} \subseteq [0, 1]^k$,
  the theorem states that (1) $\mathscr{C}$ is a coherent set, (2) $\mathscr{C}$ is a
  $\mathbb{Z}$-retract of $[0, 1]^k$, and (3) $\mathrm{Free}(k)/\mathscr{C}$ is a projective
  MV-algebra are equivalent.
- **Discrepancy and counterexample**: Coherent sets and $\mathbb{Z}$-retracts of $[0, 1]^k$ are
  compact (hence closed), whereas the quotient filter $\{f \in \mathrm{Free}(k) \mid \forall x \in \mathscr{C},\, f(x) = 1\}$
  depends only on the closure $\overline{\mathscr{C}}$ by continuity of McNaughton functions
  (matching the closedness hypothesis in Mundici, *Advanced Łukasiewicz Calculus and MV-Algebras*,
  Corollary 3.10, cited at `main.tex:867`). For $k = 1$, the open interval
  $\mathscr{C} = (0, 1) \subseteq [0, 1]^1$ is convex and dense in $[0, 1]^1$, so
  $\mathrm{Free}(1)/\mathscr{C} \cong \mathrm{Free}(1)$ is projective while $\mathscr{C}$ is
  neither a $\mathbb{Z}$-retract of $[0, 1]^1$ nor a coherent set
  (`Papers.arxiv_2303_06963.propZRet_counterexample_openUnitInterval` in
  `CoherentSetCharacterization.lean`).
- **Formalization**: Assuming in addition that $\mathscr{C}$ is closed (`IsClosed C`) makes conditions
  (1), (2), and (3) equivalent (`Papers.arxiv_2303_06963.propZRet_repaired`). Every downstream
  application in the paper applies  to rational polytopes, which are compact and
  closed.

### 3. Section 6, Preliminaries on Unification Types (`main.tex:1004`)

- **Compiled statement (`main.tex:1004`)**: The introductory definition classifies the unification
  type of a problem via the poset of unifiers as *unitary* if it has a maximum, *finitary* if it
  has no maximum and finitely many maximal elements, *infinitary* if it has infinitely many maximal
  elements, and *nullary* otherwise.
- **Discrepancy and counterexample**: In standard algebraic unification theory (Ghilardi, *J.
  Symbolic Logic* 62 (1997), Definition 2.1, cited at `main.tex:1000, 1006-1008`), unification
  types are defined on solvable (nonempty) unifier posets $(U, \le)$, and *finitary* / *infinitary*
  additionally require the maximal elements $\mu U$ to be complete (cofinal) in $U$, i.e.
  $\forall x \in U,\, \exists m \in U,\, \mathrm{IsMax}(m) \land x \le m$. Without cofinality of
  maximal elements, any nonempty poset with no maximal elements — in particular the genuine
  algebraic and symbolic probabilistic unifier posets of the Section 6.3 border unification problem
  `borderSymbProblem` (`main.tex:1429`) — is nonempty, has no maximum, and satisfies
  $\{m \mid \mathrm{IsMax}(m)\} = \emptyset$ (which is finite), so the literal clause would
  classify `borderSymbProblem` as *finitary* rather than *nullary*
  (`Papers.arxiv_2303_06963.erratum_unificationType_border_poset` and
  `Papers.arxiv_2303_06963.erratum_unificationType_symbBorder_poset` in `NullaryType.lean`; see
  also `Papers.arxiv_2303_06963.posetUnificationType_nat_eq_nullary` in `ProbUnification.lean`).
- **Formalization**: `Papers.arxiv_2303_06963.posetUnificationType` returns `Option UnificationType`
  (`none` when the unifier poset `U` is empty, i.e. unsolvable) and tests maximal-element
  cofinality (`IsCompleteMaxPoset U`) on solvable posets before distinguishing *finitary* from
  *infinitary*; `symbolicUnificationType` and `algebraicUnificationType` take the worst type across
  solvable problems (`some t`), matching Ghilardi (1997) and the Section 6.3 nullary proof
  (`Papers.arxiv_2303_06963.thmProbUnifNullary`).

### 4. Section 6.2, Intermediate Map in the Proof of  (`main.tex:1148-1152`, )

- **Compiled proof step (`main.tex:1148-1152`)**: In the proof that ${\sf A}(\sigma) = h_\sigma$ is
  an algebraic unifier, equation  defines an
  intermediate homomorphism $\sigma_{\mathcal{E}} : \mathrm{Free}(\mathcal{E})/\mathscr{C}_{\mathcal{E}} \to \mathrm{Free}(\sigma(\mathcal{E}))$
  into the unquotiented free algebra by $\sigma_{\mathcal{E}}([\overline{t}]_{\mathscr{C}_{\mathcal{E}}}) = \overline{\sigma^{\bullet}(t)}$.
- **Discrepancy and counterexample**: Equivalence in $\mathrm{Free}(\mathcal{E})/\mathscr{C}_{\mathcal{E}}$
  tracks provable equivalence in $\mathrm{FP}(\text{Ł}, \text{Ł})$, which is preserved by $\sigma$
  only modulo $\mathscr{C}_{\sigma(\mathcal{E})}$, not in the unquotiented algebra
  $\mathrm{Free}(\sigma(\mathcal{E}))$. Taking $\mathcal{E} = [\top]$ and $\sigma(\varphi) = P(\varphi)$,
  the variable $p_\top$ and constant $\top$ represent the same class in
  $\mathrm{Free}(\mathcal{E})/\mathscr{C}_{\mathcal{E}}$ (since $\vdash_{\mathrm{FP}} P(\top) \leftrightarrow \top$),
  whereas $\overline{p_\top} \neq \overline{\top}$ in $\mathrm{Free}(\sigma(\mathcal{E}))$
  (`Papers.arxiv_2303_06963.exSigmaE_not_wellDefined` in `ProbUnifTranslations.lean`).
- **Formalization**: The lemma statement  (`main.tex:1144-1146`) holds without
  modification (`Papers.arxiv_2303_06963.algUnifOfSymb`): composing directly into the coherent
  quotient $\mathrm{Free}(\sigma(\mathcal{E}))/\mathscr{C}_{\sigma(\mathcal{E})}$ yields a
  well-defined MV-homomorphism (`Papers.arxiv_2303_06963.ProbSubst.quotientHom` and `hσBase`)
  that vanishes on the presentation equations of $\mathcal{I}^{\bullet}$.

## Source & Attribution

- **Title**: *Encoding de Finetti's coherence within Łukasiewicz logic and MV-algebras*
- **Author(s)**: Tommaso Flaminio, Sara Ugolini
- **Copyright**: Copyright © 2023 Tommaso Flaminio, Sara Ugolini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06963 (`arXiv:2303.06963v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every compiled definition, proposition, lemma, theorem, corollary, and proof in
`main.tex` (`arXiv:2303.06963`) is formalized inside
`namespace Papers.arxiv_2303_06963` and exported via `Papers/arxiv_2303_06963/`. All proofs
rely solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
external axioms or unproved hypotheses. Four minor statement or proof-step discrepancies identified
during formalization are documented with counterexamples and adjusted formulations in
`## Formalization Notes`.

## Module Map

| Module | Section | Summary of Formalized Content |
|:--- |:--- |:--- |
| `Papers.arxiv_2303_06963.TwoLayerLogic` | 2.1–2.3 | Łukasiewicz logic `Ł` (`propBasicPropLukSE`, `propBasicPropLukLDT`), free MV-algebra and McNaughton duality (`thmISO1FreeToLindenbaum`, `thmISO1FreeToMcNaughton`, `propPolyForm1`, `propPolyForm2`, `propPolyForm3`), polyhedral quotient intersections (`claim1Rest`, `eqRestInt`, `eqRestInt2`, `propFOIntersection`, `corFinitelyPresentedQuotient`), two-layer syntax and Hilbert calculus of `FP(Ł, Ł)`, inner/outer substitution (`FP.propSubstitution`, `FP.propSubstitution2`), MV-states, and hyperstates. |
| `Papers.arxiv_2303_06963.PolytopeStates` | 2.3 | Rational polytope characterizations of state extensions on finite event contexts. |
| `Papers.arxiv_2303_06963.PartialStateEmbedding` | 2.3 | Partial MV-state embeddings into finitely generated `ℓ`-groups and `[0, 1]`. |
| `Papers.arxiv_2303_06963.HyperstateCompleteness` | 2.3 | Hyperstate extension (`propHyper`), Mundici good sequences (`lemmaKey1`), finite-context standard state completeness (`thmCompl2`), and modal variable alignment (`propNumVariables`). |
| `Papers.arxiv_2303_06963.CoherenceGeometry` | 3 | Boolean and MV-event coherence (`thmDeFinetti`, `thmMund1`), geometric convex-hull theorem for coherent sets (`thmCoheGeo`, `corComplCoherBooks`), coordinate restriction (`propRestrictC`), Łukasiewicz definability (`remAlgo`), and the Figure 1 and Figure 2 examples (`exNonUniqueCoherentSet`, `exCConstruction`, `exThreeEventsRepaired`, `exThreeEventsProjections`). |
| `Papers.arxiv_2303_06963.CoherentFormula` | 3–4 | Computable Łukasiewicz formula compiler (`sharpTerm`, `fmElimVars`, `computeChi`, `computeChi_oneset`) realizing coherent sets constructively via homogenized rational Fourier–Motzkin quantifier elimination. |
| `Papers.arxiv_2303_06963.LocalReduction` | 4 | `(·)•` translation, probabilistic substitutions (`remarkProbsub`, `IsProbSubstitution`), four-way local reduction of `FP(Ł, Ł)` derivability to `Ł` (`thmRed1`), computable decision procedures (`decideFPDerivable`, `decideFPProvable`, `corDecidableFPDerivable`), and local deduction theorem (`fpLocalDeduction`). |
| `Papers.arxiv_2303_06963.GeometricStellar` | 5.1 | Geometric stellar subdivisions of rational simplicial complexes in `[0, 1]^n`. |
| `Papers.arxiv_2303_06963.FareyUnimodular` | 5.1 | Farey mediant stellar unimodularization of rational triangulations via `simplexDet` descent. |
| `Papers.arxiv_2303_06963.CabrerMundici` | 5.1 | Cabrer–Mundici projectivity characterizations for `ℤ`-retracts (`thmCabMund1`) and Boolean-star-shaped rational polyhedra (`thmCabMund2`). |
| `Papers.arxiv_2303_06963.CoherentSetCharacterization` | 5.1 | State-to-homomorphism bijections (`propoHomoCohe`, `propoHomoCoheEvents`) and the closed-convex characterization of coherent sets via `ℤ`-retracts and projective MV-algebras (`propZRet_repaired`). |
| `Papers.arxiv_2303_06963.CoherentMVAlgebras` | 5.1–5.2 | Coherent MV-algebras (`IsCoherentMV`), projectivity and generator bounds (`corProjProp`, `corNtoK`), joint embedding property (`jepCoherentMV`), coherent valuations, and algebraic completeness of `FP(Ł, Ł)` (`thmCoMVComp`). |
| `Papers.arxiv_2303_06963.ProbUnifProblems` | 6.1 | Symbolic and algebraic probabilistic unification problems (`SymbProbUnifProblem`, `AlgProbUnifProblem`, `eventsCoherentSetCube_nonempty`, `AlgProbUnifProblem.subsingleton_algebra_iff_problemSet_eq_empty`), probabilistic substitutions (`ProbSubst`), and generality posets (`SymbUnifPoset`, `AlgUnifPoset`). |
| `Papers.arxiv_2303_06963.ProbUnifTranslations` | 6.2 | Mutual translations `algOfSymb` (`A`) and `symbOfAlg` (`S`) (`symbOfAlg_algOfSymb`, `algOfSymb_symbOfAlg`), propositional translation entailment (`eqUnifTranslated`), and unifier translations (`algUnifOfSymb`, `symbUnifOfAlg`). |
| `Papers.arxiv_2303_06963.ProbUnification` | 6.2 | Roundtrip equivalences (`algUnifOfSymb_symbUnifOfAlg_alg_equiv`, `algUnifOfSymb_symbUnifOfAlg_equiv`, `symbUnifOfAlg_algOfSymb_equiv`), order preservation (`algUnifOfSymb_le_iff`), probabilistic Ghilardi order-isomorphism (`thmProbUnifGhilardi`), and coincidence of symbolic and algebraic unification types (`thmUnificationType`). |
| `Papers.arxiv_2303_06963.BorderCoverSpiral` | 6.3 | Unit-square border `borderSet`, Marra–Spada squared spirals `spiralSet`, `ℤ`-retractions (`isZRetract_spiralSet`), covering maps (`spiralProjHom`), backward homomorphism obstructions (`no_backward_hom_spiral`), and cofinal factorization (`lemmaRephrasesGlue`). |
| `Papers.arxiv_2303_06963.NullaryType` | 6.3 | Concrete border unification problem (`borderSymbProblem`), convex spiral closures (`spiralHullSet`, `lemmaNullary1`), coherent spiral diagram (`lemmaNullary2`), cofinal `ω`-chain (`spiralChainOrderEmbedding`), unifier-poset witnesses (`erratum_unificationType_border_poset`, `erratum_unificationType_symbBorder_poset`), and nullary probabilistic unification type of `FP(Ł, Ł)` (`thmProbUnifNullary`). |
