# Groupoid Morphisms as an Algebraic Structure for Nonautonomous Dynamics (`arXiv:2306.17655`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Néstor Jara, *Groupoid morphisms as an algebraic structure for nonautonomous dynamics* (`arXiv:2306.17655`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

The following notes record statement discrepancies and boundary conditions identified while formalizing Néstor Jara, *Groupoid morphisms as an algebraic structure for nonautonomous dynamics* (`arXiv:2306.17655`, `main.tex`). Each item is accompanied by a compiling counterexample and a sharp amended statement in the Lean modules.

### 1. Theorem 3.8 (`main.tex`, lines 363–389): Compact-Open Inversion Continuity, Basepoint Choice, and Stabilizer Quotient

Formalized and repaired in `Papers/arxiv_2306_17655/SkewCotranslationEquiv.lean`:

1. **Inversion continuity in the compact-open topology**: Defining the skew-product action $\sigma(h, \psi)(k, x) = \psi(kh, \psi(h, \cdot)^{-1}(x))$ and proving continuity of the induced map $G \times G \to \mathrm{Homeo}(X)$ requires inversion in $\mathrm{Homeo}(X)$ to be continuous in the compact-open topology (Arens's bilateral compact-open topology `Homeomorph.bilateralCompactOpen`, which coincides with the forward compact-open topology `Homeomorph.forwardCompactOpen` when $X$ is compact Hausdorff or locally compact, locally connected Hausdorff). On general locally compact Hausdorff spaces such as Dijkstra's space (`Homeomorph.dijkstraSet`), inversion fails to be compact-open continuous (`not_continuous_dijkstraAction_one`, `not_exists_isSkewProduct_dijkstraHull`).
2. **Basepoint selection and nonemptiness**: An unpointed transitive skew-product $(X, G, Y, \sigma)$ requires $Y \neq \emptyset$ and determines a continuous cotranslation $Z$ only up to the right-shift equivalence relation `rightShiftRel` corresponding to the choice of basepoint $\psi_0 \in Y$ (`sinShiftCotranslation` vs. `sinShiftCotranslationRightShift`, `unpointedSkewEquivCotranslationQuotient`). Pointed transitive skew-products (`PointedTransitiveSkewProduct X G`) stand in exact bijection with continuous cotranslations (`pointedSkewEquivContinuousCotranslation`).
3. **Point stabilizer vs. global kernel**: In the proof of Theorem 3.8 (`main.tex`, lines 368–371), $Y$ is identified with $G / H$ where $H = \{g \in G : \sigma(g, \psi_0) = \psi_0\}$ is the point stabilizer of the basepoint $\psi_0$ (`MulAction.stabilizer G ψ₀`), rather than the global action kernel $\{g \in G : \forall \psi \in Y,\, \sigma(g, \psi) = \psi\}$. For non-abelian groups such as $S_3$ (`Equiv.Perm (Fin 3)`), `permFinThreeCotranslation` yields a transitive hull of cardinality $3$ (`G / stabilizer`) whereas the global kernel is trivial of index $6$ (`permFinThree_stabilizer_vs_kernel`).

### 2. Definition 3.17 & Proposition 3.18 (`main.tex`, lines 501–516): Group Presentations by Generators and Positive Relations

Formalized and repaired in `Papers/arxiv_2306_17655/GroupoidCotranslation.lean`:

- Constructing a cotranslation on a discrete group $G$ from maps $A_1, \dots, A_n : G \to \mathbb{A}_X$ assigned to elements $\{\xi_1, \dots, \xi_n\}$ requires both that $\{\xi_1, \dots, \xi_n\}$ generate $G$ (surjectivity of `FreeGroup.lift ξ`) and that the listed positive relators normally generate the entire kernel of `FreeGroup.lift ξ` (a full group presentation), rather than merely satisfying arbitrary positive word identities. Without normal generation of the kernel—for instance on $G = \mathbb{Z} \times \mathbb{Z}$ with generators $(1, 0), (0, 1)$ and the positive commutator relation $ab = ba$—the positive-relation cocycle condition `PreservesPositiveRelations` fails to force compatibility with inverse relations such as $ab^{-1} = b^{-1}a$ (`badIntProdMaps_not_cotranslation`, `intProd_commutator_presentation_and_failure`). Requiring normal generation of `MonoidHom.ker (FreeGroup.lift ξ)` (`PreservesGroupRelations`) yields the exact bijection `preservesGroupRelationsPresentedGroupEquiv`.

### 3. Conjecture 5.20 (, `main.tex`, lines 1128–1132): Continuous Orthonormal Diagonalizing Frames

Formalized and analyzed in `Papers/arxiv_2306_17655/OrthogonalFrameNormalForm.lean` and `Papers/arxiv_2306_17655/PartialCotranslationCompletion.lean`:

1. **Omitted constant-rank hypothesis**: As written in `main.tex` lines 1128–1132, Conjecture 5.20 omits the hypothesis that $\mathrm{rank}\,\mathrm{P}(g) = n$ is constant in $g \in G$. On a disconnected group such as $G = \mathrm{Multiplicative}(\mathbb{Z}/2\mathbb{Z})$, the continuous projector family `rankJumpModTwoProjector` jumps from rank $0$ at $0$ to rank $1$ at $1$, giving a counterexample to the unranked statement (`not_unrankedContinuousOrthogonalFrameConjecture`).
2. **Topological obstruction even at constant rank**: Even when $\mathrm{rank}\,\mathrm{P}(g) = 1$ is constant and $G$ is a connected compact Lie group, Conjecture 5.20 fails over $\mathbb{K} = \mathbb{R}$ on $G = S^1$ (`Circle`): the rank-$1$ orthogonal projector `mobiusProjector` onto the half-angle line $\mathbb{R} \cdot (\cos(\theta/2), \sin(\theta/2))$ at $z = e^{i\theta}$ has as its image bundle the nontrivial Möbius line bundle over $S^1$, which admits no global continuous unit section (`not_hasContinuousOrthogonalFrame_mobiusProjector`, `not_continuousOrthogonalFrameConjecture`).
3. **Valid regimes**: As noted in Remark 5.22 (`main.tex`, line 1149), the continuous orthonormal frame property holds unconditionally for every discrete topological group (`hasContinuousOrthogonalFrame_of_discreteTopology`), and Corollary 5.21, Theorem 5.23, and Corollary 5.24 hold whenever `HasContinuousOrthogonalFrame (unitProjector W) (partialCotranslationRank W)` holds (in particular for all discrete groups and over contractible bases).

## Source & Attribution

- **Title**: *Groupoid morphisms as an algebraic structure for nonautonomous dynamics*
- **Author(s)**: Néstor Jara
- **Copyright**: Copyright © 2023 Néstor Jara (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17655 (`arXiv:2306.17655v3`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all definitions, constructions, lemmas, propositions, theorems, corollaries, and examples across Sections 1–5 of `arXiv:2306.17655` inside `namespace Papers.arxiv_2306_17655`:

- **Section 2 — Skew-product dynamical systems**: admissible hulls (`IsAdmissibleHull`), right-translation action and saturation (`rightTranslateAction`, `rightTranslateSaturation`), skew-flows (`skewFlow`, `tildePi`), topological skew-product dynamical systems (`IsSkewProduct`, `IsTransitiveSkewProduct`), autonomous group actions, and discrete nonautonomous difference equations (`diffEqHull`, `shearFamily`).
- **Section 3 — Groupoids, cotranslations, and skew-product correspondence**: groupoids and groupoid morphisms (`ofWilliams`, `pathsPartialGroupoid`, `actionPartialGroupoid`, `leftTranslationGroupoid`), cotranslations (`IsCotranslation`, `IsAddCotranslation`), inverse cotranslations (`cotranslationInv`), autonomous characterization (`IsAutonomousCotranslation`), $\mathbb{Z}$-difference equations (`intCotranslationEquiv`), group presentations (`PreservesGroupRelations`, `preservesGroupRelationsPresentedGroupEquiv`), and the topological correspondence between transitive skew-products and continuous cotranslations (`pointedSkewEquivContinuousCotranslation`, `pointedSkewEquivBilateralCotranslation`, `unpointedSkewEquivCotranslationQuotient`).
- **Section 4 — Differentiable cotranslations on Banach spaces**: differentiability of $Z^{\mathrm{inv}}$, propagation of partial differentiability from the identity fiber to $G \times G$, cross-variable derivative identities, joint Fréchet differentiability from continuity of $\partial_2 Z$, evolution operators (`IsEvolutionOperator`, `IsAssociatedEvolutionOperator`), and existence/uniqueness of solutions to linear nonautonomous differential equations $\dot{x} = A(t)x$ (`exists_associatedEvolutionOperator_iff_isInfinitesimalGenerator`).
- **Examples 3.6 & 3.13 — Linear and nonlinear ODE flows**: linear ODE propagator cotranslations (`odeCotranslation`) with scalar exponential shifts (`expNegScalarHom`), and globally Lipschitz nonlinear ODE homeomorphism flows (`nonlinearODECotranslation`, `nonlinearShearCotranslation`).
- **Section 5 — Partial cotranslations, normal forms, and completion**: partial cotranslations (`IsPartialCotranslation`), constancy of finite-dimensional rank (`partialCotranslationRank`), invariant projectors (`IsInvariantProjector`), orthogonal sums (`IsOrthogonalPartialCotranslations`), algebraic/continuous/bounded conjugations (`AreConjugatedPartialCotranslations`, `AreContinuouslyConjugated`, `AreBoundedlyConjugated`), uniformly bounded diagonalization to canonical block projectors (`exists_bounded_conj_stdBlockProj`, `exists_conj_stdBlockProj_unitProjector`), analysis of Conjecture 5.20 (`HasContinuousOrthogonalFrame`, `ContinuousOrthogonalFrameConjecture`) including both counterexamples (`rankJumpModTwoProjector`, `mobiusProjector`) and the unconditional discrete-group case (`hasContinuousOrthogonalFrame_of_discreteTopology`), orthogonal completion to invertible cotranslations (`exists_orthogonal_completion_partialCotranslation`, `exists_continuous_orthogonal_completion_of_frame`), and factorization as a cotranslation multiplied by an invariant projector (`exists_cotranslation_mul_invariantProjector`).

Where Conjecture 5.20 is assumed in Corollary 5.21 and Theorem 5.23, it is modeled explicitly as a named `Prop` hypothesis (`HasContinuousOrthogonalFrame` / `ContinuousOrthogonalFrameConjecture`) rather than an axiom; see `## Formalization Notes` for details on the topological and rank obstructions.

## Module Map

| Module | Source Reference (`main.tex`) | Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2306_17655/` | Sections 1–5 | Root umbrella exporting all formalization modules |
| `Papers/arxiv_2306_17655/SkewProduct.lean` | Section 2 (lines 139–281) | Admissible hulls, skew-products, autonomous actions, and $\mathbb{Z}$-difference equations |
| `Papers/arxiv_2306_17655/GroupoidCotranslation.lean` | Section 3 (lines 283–358, 411–517) | Groupoids, cotranslations, inverse cotranslations, and group presentations |
| `Papers/arxiv_2306_17655/SkewCotranslationEquiv.lean` | Section 3 (lines 360–410) | Correspondence between skew-products and cotranslations (Theorem 3.8 & Remark 3.9) |
| `Papers/arxiv_2306_17655/DifferentiableCotranslation.lean` | Section 4 (lines 520–795) | Differentiable cotranslations on Banach spaces and linear nonautonomous ODEs |
| `Papers/arxiv_2306_17655/ODECotranslation.lean` | Section 3 (lines 344–351, 448–456) | Linear ODE propagators with exponential shifts and nonlinear ODE homeomorphism flows |
| `Papers/arxiv_2306_17655/PartialCotranslation.lean` | Section 5.1–5.16 (lines 797–1041) | Partial cotranslations, constant rank, invariant projectors, orthogonal sums, and conjugations |
| `Papers/arxiv_2306_17655/OrthogonalFrameNormalForm.lean` | Section 5.17–5.20 (lines 1042–1133) | Canonical block projectors, bounded diagonalizing frames, and Conjecture 5.20 counterexamples |
| `Papers/arxiv_2306_17655/PartialCotranslationCompletion.lean` | Section 5.21–5.24 (lines 1134–1199) | Continuous conjugation, orthogonal completion to cotranslations, and projector factorization |
