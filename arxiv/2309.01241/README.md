# On a Finite-State Representation of $\mathrm{GL}(n, \mathbb{Z})$ (`arXiv:2309.01241v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Andriy Oliynyk and Veronika Prokhorchuk**, *On a finite state
representation of $GL(n,\mathbb{Z})$*, `arXiv:2309.01241v1` (2023). All definitions, lemmas,
propositions, theorems, corollaries, counterexamples, and amended statements are proved in
`namespace Papers.arxiv_2309_01241` under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no external axioms or conditional hypotheses.

## Formalization Notes

The notes below record mathematical discrepancies encountered while formalizing Andriy Oliynyk and
Veronika Prokhorchuk, *On a finite state representation of $GL(n,\mathbb{Z})$*,
`arXiv:2309.01241v1` (https://arxiv.org/abs/2309.01241, compiled from
`references.tex`), together with the corresponding Lean 4
counterexamples and amended statements in `namespace Papers.arxiv_2309_01241` under standard
Lean axioms.

### 1. Section 3: Carry Transition Condition for $t_2$ (`references.tex`, lines 122–127 and 391)

- **Source statement**: Section 3 (lines 122–127) writes the first-level section rule of $t_2$ on
  $\mathbb{Z}_2^n$ ($n \ge 2$) as $t_{2,(x_1,\dots,x_n)} = t_1$ when $x_1 = 1, x_2 = 0$ and $t_2$
  otherwise (and repeats this as $t_2 = (t_2, t_1, t_2, t_2)(12)$ at $n = 2$ on line 391), then
  states (lines 130–132) that sending $T_{21}(1) \mapsto t_1$ and $E_{ij} \mapsto s_{ij}$ defines
  the Brunner–Sidki isomorphic embedding $\varphi_n: \mathrm{GL}(n, \mathbb{Z}) \hookrightarrow
  \mathrm{FAut}(\mathcal{T}_{2^n})$.
- **Discrepancy and counterexamples**: In A. M. Brunner and S. Sidki, *The generation of
  $\mathrm{GL}(n, \mathbb{Z})$ by finite state automata*, Internat. J. Algebra Comput. 8(1)
  (1998), 127–139, the carried transvection $\alpha_{T_{21}(1), e_1}$ transitions to $t_1$ when the
  $2$-adic carry $\lfloor (x_1 + x_2 + 1) / 2 \rfloor$ vanishes, namely when $x_1 = 0, x_2 = 0$.
  Although the $1$-state involution `conjPaperAut` conjugates the Brunner–Sidki pair
  `(bsT1, bsT2)` to the literal pair `(paperT1, paperT2)` (`conjPaperAut_conj_bsT1`,
  `conjPaperAut_conj_bsT2`) — so Lemma 1, Equation `(1)`, Lemma 2, and Proposition 1 hold verbatim
  for both `(paperT1, paperT2)` and `(bsT1, bsT2)` — `conjPaperAut` does not commute with the
  coordinate swap $s_{12}$ (`paperS`). Under the literal `(paperT1, paperT2)` rule, the image of
  the involution $E_1 = T_{21}(1) E_{12} T_{21}(-1) E_{12} T_{21}(1) E_{12}$ fails to square to
  the identity at tree depth $3$, so no group homomorphism
  $\mathrm{GL}(n, \mathbb{Z}) \to \mathrm{Aut}(\mathcal{T}_{2^n})^{\mathrm{op}}$ sends
  $T_{21}(1) \mapsto t_1^{\mathrm{paper}}$ and $E_{12} \mapsto s_{12}$
  (`not_exists_hom_GL_paperT1_paperS`), and at $n = 2$ the braid relation in
  $\mathrm{SL}(2, \mathbb{Z})$ likewise fails at tree depth $3$
  (`not_exists_hom_SL2_paperT1_paperS1`).
- **Amended formalization**: `bsT1` and `bsT2` implement the Brunner–Sidki transition condition
  $x_1 = 0, x_2 = 0$, giving the injective finite-state homomorphism `phiGL` (`phiFiniteStateGL`)
  and the subgroup isomorphism `closureBsT1PaperSMulEquivGL` for all $n \ge 2$, while Lemma 1,
  Equation `(1)`, Lemma 2, and Proposition 1 are proved for both `(bsT1, bsT2)` and
  `(paperT1, paperT2)`.

### 2. Section 3, Theorem 1(2): State Count of Diagonal Sign-Flip Matrices (`references.tex`, lines 229–230 and 241–247)

- **Source statement**: Theorem 1, item 2 states that for $n \ge 2$ and
  $A = E_i$ ($1 \le i \le n$, multiplying column $i$ by $-1$), the number of states of
  $\varphi_n(E_i)$ is $m(E_i) = 8$. Its proof derives the upper bound $m(E_1) \le 8$ from
  $E_1 = T_{21}(1) E_{12} T_{21}(-1) E_{12} T_{21}(1) E_{12}$ and states that equality holds.
- **Discrepancy and counterexample**: Under the Brunner–Sidki $2$-adic representation $\varphi_n$,
  the matrix $E_i$ negates the $i$-th $2$-adic integer coordinate ($z_i \mapsto -z_i$) and fixes
  all other coordinates. Two's-complement negation has only two carry states ($0$ before the first
  nonzero bit in coordinate $i$, and $-1$ thereafter), realized by the two-state Mealy automaton
  `diagFlipMealy`, so $m(E_i) = 2 \neq 8$ for every $n$ and every $i \in \mathrm{Fin}\,n$
  (`stateCount_phiGL_elemSignFlip_ne_eight`).
- **Amended formalization**: `elemSignFlip_i0_eq_prod`, `elemSignFlip_eq_conj_i0`, and
  `stateCount_phiGL_elemSignFlip_le_eight` formalize the elementary factorizations and the valid
  factorization bound $m(E_i) \le 8$, while `stateCount_phiGL_elemSignFlip_eq_two` proves the exact
  state count $m(E_i) = 2$.

### 3. Section 3, Corollary 1: State-Count Bound for Triangular Matrices in $\mathrm{SL}(n, \mathbb{Z})$ (`references.tex`, lines 273–279)

- **Source statement**: Corollary 1 states that if $A = (a_{ij})_{i,j=1}^n \in
  \mathrm{SL}(n, \mathbb{Z})$ ($n \ge 2$) is a triangular matrix, then
  $\lvert Q(\varphi_n(A)) \rvert \le \prod_{i \neq j} (1 + \lvert a_{ij} \rvert)$.
- **Discrepancy and counterexample**: A triangular matrix in $\mathrm{SL}(n, \mathbb{Z})$ can have
  an even number of diagonal entries equal to $-1$ rather than $1$. At $n = 2$, the matrix
  $A = -I_2 \in \mathrm{SL}(2, \mathbb{Z})$ (`negOneSL2`) is simultaneously upper and lower
  triangular with all off-diagonal entries $0$, so $\prod_{i \neq j} (1 + \lvert a_{ij} \rvert) =
  1$, whereas $\lvert Q(\varphi_2(-I_2)) \rvert = 4$
  (`stateCount_phiGL_negOneSL2`, `counterexample_corollary_triangular_neg_one`).
- **Amended formalization**: `stateCount_phiSL_le_of_isUnitriangular` (and
  `stateCount_phiGL_le_of_isUnitriangular`) proves
  $\lvert Q(\varphi_n(A)) \rvert \le \prod_{i \neq j} (1 + \lvert a_{ij} \rvert)$ for every upper
  or lower unitriangular matrix ($a_{ii} = 1$ for all $i$), and
  `stateCount_phiSL_le_of_isTriangular` (and `stateCount_phiGL_le_of_isTriangular`) proves the
  sharp general bound
  $\lvert Q(\varphi_n(A)) \rvert \le 2^{\lvert \{i: a_{ii} = -1\} \rvert} \prod_{i \neq j}
  (1 + \lvert a_{ij} \rvert)$ for every upper or lower triangular matrix in
  $\mathrm{SL}(n, \mathbb{Z})$ and $\mathrm{GL}(n, \mathbb{Z})$.

### 4. Section 4: Moore Diagram Transitions in Figures 1–2 and Proof Equations for Theorem 2 (`references.tex`, lines 304–321, 340–357, 372, 420, 427, and 443)

- **Source statement**: Figures 1 and 2 specify $18$ labelled arrows each on $9$-state diagrams
  $\mathcal{A}_1$ and $\mathcal{A}_2$ defining binary tree automorphisms $a, d \in
  \mathrm{FAut}(\mathcal{T}_2)$, and the proof of Theorem 2 relates
  $\{a, b, c\}$ and $\{d, e, f\}$ to $\{t_1^2, t_1 t_2, t_2^2\}$ and $\{s_1^2, s_1 s_2, s_2^2\}$
  under the $2$-bit block encoding $1 \mapsto 00, 2 \mapsto 11, 3 \mapsto 10, 4 \mapsto 01$.
- **Discrepancies and counterexamples**:
  1. In Figure 1, line 320 labels the arrow from `c0` to `b` by `1|0` rather than `0|0`, leaving
     `c0` with two outgoing transitions on input `1` and none on input `0`
     (`not_isValidMooreDiagram_fig1LiteralEdges`); in addition, the transitions from `b0` on `0`
     and `b1` on `1` reflect the literal Section 3 rule for $t_2$ rather than the Brunner–Sidki
     section identity $\mathrm{bsT}_1 \mathrm{bsT}_2 = (\mathrm{bsT}_1^2, \mathrm{bsT}_1
     \mathrm{bsT}_2, \mathrm{bsT}_1 \mathrm{bsT}_2, \mathrm{bsT}_2^2)(12)(34)$.
  2. In Figure 2, lines 352 and 357 direct the arrows `(d0) --1|1-->` and `(f1) --0|0-->` to the
     external vertex label `(b)` from Figure 1 instead of `(e)` in $\mathcal{A}_2$
     (`not_targetsInStateA2_fig2LiteralEdges`), while the transitions from `e0` on `0` and `e1` on
     `0` likewise reflect the literal Section 3 rule for $t_2$ rather than $\mathrm{bsS}_1
     \mathrm{bsS}_2 = (\mathrm{bsS}_1^2, \mathrm{bsS}_1 \mathrm{bsS}_2, \mathrm{bsS}_1
     \mathrm{bsS}_2, \mathrm{bsS}_2^2)(13)(24)$.
  3. In the proof text of Theorem 2, line 372 prints `(1,1) \mapsto 11` for `(1,1) \mapsto 4`,
     lines 420 and 427 display the literal-$t_2$ first-level sections of $t_1 t_2$ and $s_1 s_2$,
     and line 443 writes $f(v^{s_1 s_2}) = (f(v))^d$ in place of $f(v^{s_1 s_2}) = (f(v))^e$.
- **Amended formalization**: `mooreA1` and `mooreA2` define the repaired deterministic binary
  Moore automata on `StateA1` and `StateA2` generating `freeGenA`–`freeGenF` (with exact state
  counts `stateCount_freeGenA : freeGenA.stateCount = 9` and
  `stateCount_freeGenD : freeGenD.stateCount = 7`), satisfy all six block-intertwining identities
  (`freeGenA_section4WordEncode` through `freeGenF_section4WordEncode`, including
  `freeGenE_section4WordEncode` for $s_1 s_2$), and establish Theorem 2 via explicit rank-$2$
  free-group isomorphisms (`freeGroupRankTwoMulEquiv`, `freeGroupRankTwoFiniteStateMulEquiv`,
  `isFreeGroup_closure_freeGenA_freeGenD`, `isFreeGroup_closure_freeGenFiniteState`).

## Source & Attribution

- **Title**: *On a finite state representation of $GL(n,\mathbb{Z})$*
- **Author(s)**: Andriy Oliynyk, Veronika Prokhorchuk
- **Copyright**: Copyright © 2023 Andriy Oliynyk, Veronika Prokhorchuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01241 (`arXiv:2309.01241`, `arXiv:2309.01241v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Summary

- **Axiomatic foundation**: Proved strictly under standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`), verified via `lake exe axioms --module Papers.arxiv_2309_01241`.
- **Canonical carriers**:
  - Rooted tree automorphisms `TreeAut X`, Mealy automata `TreeAut.MealyAutomaton Q X`, state sets
    `TreeAut.stateSet`, the finite-state subgroup `TreeAut.finiteStateSubgroup X`, state counts
    `TreeAut.stateCount`, and self-similar closures `TreeAut.selfSimilarClosure`
    (`PaperLib.GroupTheory.GroupAction.RootedTree.FiniteState`).
  - Prefix-block tree encodings `TreeAut.blockEncodeWord` and induced range equivalences
    `TreeAut.blockEncodeRangeEquiv`, `TreeAut.blockEncodeOpRangeEquiv`
    (`PaperLib.GroupTheory.GroupAction.RootedTree.BlockCoding`).
  - The $2$-adic Brunner–Sidki representation `TreeAut.BrunnerSidki.brunnerSidkiHom` and
    `TreeAut.BrunnerSidki.brunnerSidkiFiniteStateHom` of $\mathrm{GL}(n, \mathbb{Z})$
    (`PaperLib.GroupTheory.GroupAction.RootedTree.BrunnerSidki`).
  - Linear and free groups `Matrix.GeneralLinearGroup`, `Matrix.SpecialLinearGroup`,
    `TauCeti.transvectionUnit`, `TauCeti.permutationGL`, `TauCeti.diagGL`,
    `TauCeti.injective_freeGroup_lift_transvection_two` (Sanov's theorem), `FreeGroup`,
    `FreeGroupBasis`, and `IsFreeGroup`.
- **Statement discrepancies**: Four mathematical discrepancies in `arXiv:2309.01241v1` (the carry
  transition rule for $t_2$, the state count $m(E_i) = 2$ vs. $8$ in Theorem 1(2), diagonal signs
  $-I_2 \in \mathrm{SL}(2, \mathbb{Z})$ in Corollary 1, and Moore diagram / proof-equation typos in
  Section 4) are documented with compiling counterexamples and sharp amended theorems; see
  `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_01241/` | Umbrella module re-exporting all six formalization modules |
| `Papers/arxiv_2309_01241/Defs.lean` | Sections 2–3: root permutations `tauPerm`, `sigmaPerm`, `piPerm`; literal and Brunner–Sidki generators `paperT1`, `paperT2`, `paperS`, `bsT1`, `bsT2`, `bsS1`, `bsS2`; countability `countable_finiteStateSubgroup`; injective embedding `phiGL` (`phiFiniteStateGL`) and subgroup isomorphism `closureBsT1PaperSMulEquivGL`; factorization bound `stateCount_phiGL_listProd_le`; conjugation bridge `conjPaperAut` |
| `Papers/arxiv_2309_01241/TransvectionStates.lean` | Section 3: Lemma 1 (`bsT1_commute_bsT2`, `paperT1_commute_paperT2`), Equation `(1)`, Lemma 2 (`stateSet_bsT1_pow_mul_bsT2_pow`, `stateSet_paperT1_pow_mul_paperT2_pow`, `stateCount_bsT1_pow`, `stateCount_paperT1_pow`), and Proposition 1 (`selfSimilarClosureBsT1MulEquiv`, `selfSimilarClosureBsT2MulEquiv`, `selfSimilarClosurePaperT1MulEquiv`, `selfSimilarClosurePaperT2MulEquiv`) |
| `Papers/arxiv_2309_01241/ElementaryStateCounts.lean` | Section 3, Theorem 1(1)–(3): permutation matrices (`stateCount_phiGL_permutationGL`), sign-flip factorizations and sharp state count $2 \ne 8$ (`stateCount_phiGL_elemSignFlip_le_eight`, `stateCount_phiGL_elemSignFlip_eq_two`, `stateCount_phiGL_elemSignFlip_ne_eight`, `not_exists_hom_GL_paperT1_paperS`), and elementary transvections (`stateCount_phiGL_elemTransv`) |
| `Papers/arxiv_2309_01241/TriangularBounds.lean` | Section 3, Corollary 1: counterexample `negOneSL2` (`counterexample_corollary_triangular_neg_one`), unitriangular bound $\prod_{i \ne j}(1 + \lvert a_{ij} \rvert)$ (`stateCount_phiSL_le_of_isUnitriangular`, `stateCount_phiGL_le_of_isUnitriangular`), and sharp general triangular bound $2^{\lvert \{i : a_{ii} = -1\} \rvert} \prod_{i \ne j}(1 + \lvert a_{ij} \rvert)$ (`stateCount_phiSL_le_of_isTriangular`, `stateCount_phiGL_le_of_isTriangular`) |
| `Papers/arxiv_2309_01241/MooreDiagrams.lean` | Section 4, Figures 1–2: literal TikZ audits (`not_isValidMooreDiagram_fig1LiteralEdges`, `not_targetsInStateA2_fig2LiteralEdges`, `not_exists_hom_SL2_paperT1_paperS1`), repaired binary Moore automata `mooreA1`, `mooreA2`, generators `freeGenA`–`freeGenF`, and exact state counts $\lvert Q(a) \rvert = 9$, $\lvert Q(d) \rvert = 7$ (`stateCount_freeGenA`, `stateCount_freeGenD`) |
| `Papers/arxiv_2309_01241/FreeGroupRepresentation.lean` | Section 4, Theorem 2: alphabet and $2$-bit block bijections (`section4AlphabetEquiv`, `section4BlockEquiv`), tree-vertex encoding `section4WordEncode`, Sanov lift (`injective_freeGroup_lift_bsT1Sq_bsS1Sq`), squared-generator wreath recursions, all six intertwining identities (`freeGenA_section4WordEncode`–`freeGenF_section4WordEncode`), and rank-$2$ free-group isomorphisms (`freeGroupRankTwoMulEquiv`, `isFreeGroup_closure_freeGenA_freeGenD`, `freeGroupRankTwoFiniteStateMulEquiv`, `isFreeGroup_closure_freeGenFiniteState`) |
| `## Formalization Notes` | Statement discrepancies, counterexamples, and amended statements for `arXiv:2309.01241v1` |

## Companion `PaperLib` Modules

- `PaperLib/GroupTheory/GroupAction/RootedTree/FiniteState.lean`: state sets, constant-permutation
  $1$-state automorphisms, the finite-state subgroup, state-count product/inverse/power bounds, and
  self-similar closures on $X^*$.
- `PaperLib/GroupTheory/GroupAction/RootedTree/BlockCoding.lean`: injective prefix-block word
  encodings $X^* \hookrightarrow Y^*$ and induced subgroup isomorphisms on `TreeAut`.
- `PaperLib/GroupTheory/GroupAction/RootedTree/BrunnerSidki.lean`: $2$-adic integer coordinate
  decoding/encoding on `(Fin n → Fin 2)^*`, affine $2$-adic tree automorphisms, the Brunner–Sidki
  embedding of $\mathrm{GL}(n, \mathbb{Z})$, and carried elementary transvections.
