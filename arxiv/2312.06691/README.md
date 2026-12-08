# Involutive Yang–Baxter Groups Never Act as Frobenius Groups (`arXiv:2312.06691v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Arpan Kanrar and Wolfgang Rump, *"Involutive Yang-Baxter groups never act as Frobenius groups"* (`arXiv:2312.06691v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Scope

- **Formalized results**: All definitions, constructions, intermediate lemmas, propositions, examples, corollaries, and main theorems of `arXiv:2312.06691v1` (`main.tex` lines 1–581) are formalized:
  - Cycle sets, non-degeneracy, involutive set-theoretic solutions to the Yang–Baxter equation, indecomposability, and the monoid $M(X)$ (`[ESS]`);
  - Right-convention braces, radical-ring braces, right and two-sided brace ideals, the enveloping brace $A_X = \mathbb{Z}^{(X)}$, the structural brace $A(X) = A_X / \mathrm{Soc}(A_X)$, and the isomorphism $A(X)^\circ \simeq G(X)$;
  - Proposition 1, Example 1 (non-functoriality of $A(X)$ on non-surjective morphisms), the Corollary of Proposition 1, and the primary and coprime Hall decompositions into right ideals (Eq. 12);
  - Eq. (13) ($b \circ a = {}^b a \circ b^a$), an order-$6$ counterexample and sharp repaired uniqueness theorem for Proposition 2 (see `## Formalization Notes`), cycle bases, the Corollary of Proposition 2, and Proposition 3;
  - Theorem 1: for every finite cycle set $X$, the permutation group $G(X)$ does not act as a Frobenius group on $X$;
  - Coverings, the fundamental group $\pi_1(X, x) = \{a \in G(X) \mid a(x) = x\}$, and the universal covering $p : \widetilde{X} \twoheadrightarrow X$;
  - Example 2 ($|X| = 4$ with $G(X) \simeq D_8$), Proposition 4, and Theorem 2: for odd $n \ge 3$, every indecomposable cycle set $X$ with permutation group $D_{2n}$ has cardinality $2n$ (settling Ramírez's conjecture in the odd case);
  - Conditional Remark (`[RaV]` Question 3.16): formalized with the open question passed explicitly as the `Prop` hypothesis `RamirezVendraminQuestion316`.

## Section-to-Module Map

| Source section / item | Lean module | Key declarations |
|:--- |:--- |:--- |
| §1–§2 Cycle sets & YBE (`[ESS]`, `[YBE]`) | [`CycleSetYBE.lean`](Papers/arxiv_2312_06691/CycleSetYBE.lean) | `isNondegenerate_of_finite`, `rumpYBE`, `nondegenerateCycleSetEquivRumpYBE`, `isYBEIndecomposable_rumpYBE_iff`, `freeMonoidDot` |
| §2 Right braces, radical rings, ideals | [`RightBraceBridge.lean`](Papers/arxiv_2312_06691/RightBraceBridge.lean) | `circ`, `adjInv`, `leftBraceOfCircleGroup`, `leftBraceOfRadicalRing`, `IsRightIdealAddSubgroup`, `IsTwoSidedIdealAddSubgroup`, `mem_socle_iff_forall_sigma` |
| §2 Enveloping & structural braces (Eq. 11) | [`EnvelopingBrace.lean`](Papers/arxiv_2312_06691/EnvelopingBrace.lean) | `EnvelopingBrace`, `liftBraceHom`, `StructuralBrace`, `structuralAdjointEquivPermGroup`, `retractionMap`, `addSubgroup_closure_range_retractionMap` |
| §2 Prop. 1, Ex. 1, Cor., Eq. (12) | [`BraceFunctoriality.lean`](Papers/arxiv_2312_06691/BraceFunctoriality.lean) | `IsIrretractable`, `IsMultipermutation`, `envelopingBraceMap`, `not_exists_structuralBraceMap_example1Incl`, `structuralBraceMap`, `isInternal_primaryComponent`, `isCompl_torsionBy_of_coprime` |
| §2 Prop. 2 (Eq. 13), Cor., Prop. 3 | [`BraceDecomposition.lean`](Papers/arxiv_2312_06691/BraceDecomposition.lean) | `brace_circ_eq_expLeft_circ_expRight`, `not_nonempty_leftBraceEquiv_order6`, `leftBraceEquivOfComplActions`, `IsCycleBase`, `sigma_eq_self_of_isIdeal_compl`, `retractionMap_permGroup_smul` |
| §3 Frobenius actions & Huppert V.8.3 / V.8.17 | [`FrobeniusAction.lean`](Papers/arxiv_2312_06691/FrobeniusAction.lean) | `IsFrobeniusAction`, `IsFrobeniusGroup`, `IsFrobeniusAction.kernel`, `IsFrobeniusAction.kernel_isComplement'_stabilizer`, `IsFrobeniusAction.existsUnique_fixedPoint_of_isComplement'` |
| §3 Odd dihedral models & Example 2 | [`DihedralModels.lean`](Papers/arxiv_2312_06691/DihedralModels.lean) | `isFrobeniusGroup_dihedralGroup`, `DihedralReflections`, `reflConjEquivOfStabilizer`, `natCard_eq_two_mul_or_isFrobeniusAction_of_mulEquiv_dihedralGroup`, `Example2Carrier`, `DihedralRegularCycleSet` |
| §3 Thm. 1, coverings, Prop. 4, Thm. 2, Remark | [`MainResults.lean`](Papers/arxiv_2312_06691/MainResults.lean) | `not_isFrobeniusAction_permGroup`, `IsCycleSetCovering`, `fundamentalGroup`, `UniversalCoveringCycleSet`, `isCycleSetCovering_universalCoveringProj`, `isFrobeniusGroup_dihedralGroup_of_odd`, `natCard_eq_two_mul_of_dihedral_indecomposable`, `RamirezVendraminQuestion316` |
| Barrel export | [`Papers/arxiv_2312_06691/`](Papers/arxiv_2312_06691/) | Re-exports all eight submodules in `namespace Papers.arxiv_2312_06691` |

## Formalization Notes

### 1. Proposition 2 (`main.tex` lines 415–423, `arXiv:2312.06691v1`)

- **Compiled statement**: Proposition 2 states: *"Let $A = I \oplus J$ be a brace with right ideals $I$ and $J$. Up to isomorphism, the brace $A$ is uniquely determined by the sub-braces $I$ and $J$."*
- **Note**: While Eq. (13) ($b \circ a = {}^b a \circ b^a$) holds in every brace, the additive direct-sum decomposition $A = I \oplus J$ into right ideals does not uniquely determine the brace $A$ up to isomorphism from the isomorphism types of the sub-braces $I$ and $J$ alone, because the mutual adjoint (exponential) actions $(a, b) \mapsto b^a = \sigma_a^{-1}(b)$ and $(b, a) \mapsto {}^b a = b^a \cdot a$ between $I$ and $J$ are not determined by $I$ and $J$ individually.
- **Counterexample (`BraceDecomposition.lean`)**: On the additive group $(\mathbb{Z}/3\mathbb{Z}) \times (\mathbb{Z}/2\mathbb{Z})$ of order $6$, both the trivial brace `Order6TrivialBrace` (with abelian adjoint group $C_3 \times C_2 \simeq C_6$) and the semidirect-product brace `Order6NonabelianBrace` with circle operation $(x_1, y_1) \circ (x_2, y_2) = ((-1)^{y_2} x_1 + x_2, y_1 + y_2)$ (with non-abelian adjoint group $S_3$) decompose as internal direct sums $I_k \oplus J_k$ of complementary right ideals $I_k = (\mathbb{Z}/3\mathbb{Z}) \times \{0\}$ and $J_k = \{0\} \times (\mathbb{Z}/2\mathbb{Z})$ with $I_1 \simeq I_2$ and $J_1 \simeq J_2$ as braces, yet `Order6TrivialBrace` and `Order6NonabelianBrace` are not isomorphic as braces (`not_nonempty_leftBraceEquiv_order6`).
- **Sharp amended statement (`BraceDecomposition.lean`)**:
  1. When the mutual exponential actions $(a, b) \mapsto b^a$ and $(b, a) \mapsto {}^b a$ are specified, any brace isomorphisms $e_I : I_1 \simeq I_2$ and $e_J : J_1 \simeq J_2$ intertwining these mutual actions extend uniquely to a brace isomorphism $A_1 \simeq A_2$ (`leftBraceEquivOfComplActions`, `leftBraceEquivOfComplActions_unique`).
  2. When both $I$ and $J$ are two-sided ideals (`IsTwoSidedIdealAddSubgroup`), the mutual exponential actions are trivial by the Corollary of Proposition 2 (`sigma_eq_self_of_isIdeal_compl`), and $A$ is uniquely determined up to brace isomorphism by $I$ and $J$ (`leftBraceEquivOfTwoSidedIdealCompl`).

## Source & Attribution

- **Title**: *Involutive Yang-Baxter groups never act as Frobenius groups*
- **Authors**: Arpan Kanrar, Wolfgang Rump
- **e-Print**: [https://arxiv.org/abs/2312.06691](https://arxiv.org/abs/2312.06691) (`arXiv:2312.06691v1`)
- **Copyright**: Copyright (c) 2023 the author(s)
- **License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); legal code at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), provided without warranties
- **Adaptation notice**: Mathematical definitions, statements, counterexamples, and proofs were translated and formalized in Lean 4 from `arXiv:2312.06691v1`; no endorsement by the original authors is implied.
