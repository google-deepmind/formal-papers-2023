# A Note on the Soft Group Category (`arXiv:2307.16493v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A Note on the Soft Group Category* by Nazmiye Alemdar and Hasan Arslan
(`arXiv:2307.16493v1`), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) and zero custom axioms or external assumptions.

## Formalization Notes

The notes below record statement and proof-step discrepancies encountered while formalizing
Nazmiye Alemdar and Hasan Arslan, *A Note on the Soft Group Category*, `arXiv:2307.16493v1`
(`main.tex`), together with the corresponding Lean 4
counterexamples and amended formulations.

### 1. Categorical Binary Product vs. Pointwise Soft Product (Section 4, Theorem 4.4)

* **Source location**: Section 4, Theorem 4.4 and its proof (`main.tex` lines 375–429, specifically
  line 399), `arXiv:2307.16493v1`.
* **Statement in source**: For any two objects $(F_1, A_1)_{G_1}$ and $(F_2, A_2)_{G_2}$ in the
  soft group category $SGp$, their pointwise soft product
  $(U, A_1 \times A_2)_{G_1 \times G_2} = (F_1, A_1)_{G_1} \hat{\times} (F_2, A_2)_{G_2}$ with
  $U(a_1, a_2) = F_1(a_1) \times F_2(a_2)$ and coordinate projections $(p_i, \Pi_i)$ ($i = 1, 2$)
  is asserted to be the categorical binary product in $SGp$. At `main.tex` line 399, for morphisms
  $(g_i, q_i) : (H, B)_K \to (F_i, A_i)_{G_i}$ and $\gamma = (g_1, g_2) : K \to G_1 \times G_2$,
  the proof writes
  $$\hat{\gamma}(H(b)) = \hat{g}_1(H(b)) \times \hat{g}_2(H(b)).$$
* **Note**: By Definition 2.6 (`main.tex` lines 123–127), $\hat{\gamma}(H(b))$
  is the direct image $\gamma(H(b)) = \{(g_1(k), g_2(k)) \mid k \in H(b)\} \le G_1 \times G_2$. In
  general, $\gamma(H(b))$ is only a subdirect subgroup of
  $g_1(H(b)) \times g_2(H(b)) = F_1(q_1(b)) \times F_2(q_2(b))$, and need not equal the full
  Cartesian product. In addition, at `main.tex` line 428 uniqueness of $\gamma$ follows from the
  joint universal property of projections $p_1, p_2 : G_1 \times G_2 \to G_i$ rather than
  individual monicity of $p_i$.
* **Counterexample in Lean**: Take $G_1 = G_2 = K = \mathrm{Multiplicative}(\mathrm{ZMod}\; 2)$,
  singleton parameter sets $A_1 = A_2 = B = \mathrm{PUnit}$, completely soft groups
  $F_1(*) = F_2(*) = H(*) = \top$ (`Papers.arxiv_2307_16493.zmod2CompleteSoftGrp`), and identity
  morphisms $(g_1, q_1) = (g_2, q_2) = \mathrm{id}$. Any morphism factoring both projections must
  have underlying group homomorphism equal to the diagonal $k \mapsto (k, k)$, whose image on
  $H(*) = \top$ has order $2$, whereas $U(*, *) = \top \times \top$ has order $4$. Accordingly, no
  mediating morphism exists (`Papers.arxiv_2307_16493.not_exists_lift_softProd_zmod2CompleteSoftGrp`),
  and the limit cone type is empty
  (`Papers.arxiv_2307_16493.isEmpty_isLimit_softProd_zmod2CompleteSoftGrp`).
* **Amended statements in Lean (`Papers/arxiv_2307_16493/Monoidal.lean`)**:
  1. **Exact characterization for `softProd`**: The cone
     `BinaryFan.mk (softProdFst X₁ X₂) (softProdSnd X₁ X₂)` is a categorical binary product in
     `SoftGrpCat` if and only if every subgroup $S \le G_1 \times G_2$ projecting onto $F_1(a_1)$
     and $F_2(a_2)$ equals $F_1(a_1) \times F_2(a_2)$
     (`Papers.arxiv_2307_16493.IsSubdirectFullPair`,
     `Papers.arxiv_2307_16493.nonempty_isLimit_softProd_iff`). In particular, this holds
     unconditionally whenever either factor is a trivial soft group
     (`Papers.arxiv_2307_16493.isLimit_softProd_of_isTrivialSoftGroup`).
  2. **Categorical binary product and symmetric monoidal structure on `SoftGrpCat`**: Indexing
     parameters over triples $(a_1, a_2, S)$ where $S \le G_1 \times G_2$ is a subdirect subgroup
     with $p_1(S) = F_1(a_1)$ and $p_2(S) = F_2(a_2)$ yields the categorical binary product
     `Papers.arxiv_2307_16493.catProd` (`Papers.arxiv_2307_16493.catProdIsLimit`), into which
     `softProd` embeds via the canonical monomorphism
     `Papers.arxiv_2307_16493.softProdToCatProd`. Combining `catProd` with the terminal object of
     Theorem 4.1 (`Papers.arxiv_2307_16493.terminalSoftGrpIsTerminal`) yields
     `CartesianMonoidalCategory`, `BraidedCategory`, `SymmetricCategory`, and
     `Limits.HasFiniteProducts` on `SoftGrpCat` (establishing the monoidal conclusion stated in the
     Abstract, Section 1 line 88, and Section 4 line 314).

### 2. Kernel Test Morphism in the Proof of Theorem 3.6 (Section 3)

* **Source location**: Section 3, first paragraph of the proof of Theorem 3.6 (`main.tex` lines
  211–225), `arXiv:2307.16493v1`.
* **Proof step in source**: Assuming $(f, p) : (F, A)_G \to (H, B)_K$ is monic and $F(x) = \ker f$
  for some $x \in A$, to deduce $\ker f = \{e\}$ the proof compares $(i_{\ker f}, i_{A'})$ and
  $(f', i_{A'})$ on $(F', A')_{\ker f}$ (where $A' = \{x \in A \mid F(x) = \ker f\}$ and
  $F'(a) = \ker f$), with $f' : \ker f \to G$ given by $f'(z) = e$.
* **Note**: Whenever $\ker f \neq \{e\}$ and $A' \neq \emptyset$, the image of
  $F'(a) = \ker f$ under the trivial homomorphism $f'$ is $\{e\} \neq \ker f = F(i_{A'}(a))$, so
  $(f', i_{A'})$ does not commute with Diagram (1) of Definition 2.6.
* **Counterexample and proof repair in Lean (`Papers/arxiv_2307_16493/Category.lean`)**: On
  `zmod2TrivialHom : zmod2CompleteSoftGrp ⟶ zmod2TrivialSoftGrp` over
  $\mathrm{Multiplicative}(\mathrm{ZMod}\; 2)$, $(i_{\ker f}, i_{A'})$ satisfies `IsSoftGroupHom`
  (`Papers.arxiv_2307_16493.isSoftGroupHom_subtype_zmod2KerSoftGrp`), whereas $(1, i_{A'})$ does
  not (`Papers.arxiv_2307_16493.not_isSoftGroupHom_one_zmod2KerSoftGrp`). Theorem 3.6 itself
  holds with its exact hypotheses (`Papers.arxiv_2307_16493.injective_of_mono`) by comparing the
  two coordinate projections $\ker f \times \ker f \to \ker f \hookrightarrow G$ from the
  completely soft group over $\ker f \times \ker f$ mapped to a witness $x_0 \in A'$.

## Source & Attribution

- **Title**: *A Note on the Soft Group Category*
- **Author(s)**: Nazmiye Alemdar, Hasan Arslan
- **Copyright**: Copyright © 2023 Nazmiye Alemdar, Hasan Arslan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16493 (`arXiv:2307.16493v1`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations specific to this paper live in `namespace Papers.arxiv_2307_16493`. Every
section of `arXiv:2307.16493v1` (Sections 1–5) is formalized under standard Lean axioms:

- **Soft sets, soft groups, morphisms, and soft products (Section 2)**: Molodtsov soft sets
  `SoftSet U E`, the soft subset partial order `SoftSet.IsSoftSubset`, Aktas–Çağman soft groups
  `SoftSet.IsSoftGroup` and bundled soft groups `SoftGrpCat`, trivial (`IsTrivialSoftGroup`) and
  completely soft (`IsCompletelySoftGroup`) groups, Sezgin–Atagün soft group homomorphisms
  `IsSoftGroupHom` / `SoftGroupHom` and isomorphisms `SoftGroupHom.IsSoftGroupIso` /
  `AreSoftGroupIso`, closure under composition, and binary (`softProd`) and finite `n`-fold
  (`finSoftProd`) soft products.
- **Category structure, soft kernels, monomorphisms, and epimorphisms (Section 3)**: The
  `CategoryTheory.LargeCategory` structure on `SoftGrpCat`, equivalence between categorical
  isomorphisms and soft group isomorphisms, forgetful functors to `GrpCat` and `Type`, the soft
  kernel `(F', A')_G` (`SoftGroupHom.softKernelParamSet`, `SoftGroupHom.softKernel`), the
  characterization of injectivity of the group component via triviality of a nonempty soft kernel
  (Theorem 3.4), and characterizations of monomorphisms (Theorems 3.6–3.7), split monomorphisms
  (Theorem 3.8), and epimorphisms (Theorem 3.9).
- **Terminal objects, categorical binary products, and symmetric monoidal structure (Section 4)**:
  Proof that any soft group over a trivial group with a singleton parameter set is terminal in
  `SoftGrpCat` (Theorem 4.1), binary and finite coordinate projection morphisms on soft products
  (Proposition 4.2 and Corollary 4.3), a resolution of the categorical binary product claim in
  Theorem 4.4 (counterexample on `Multiplicative (ZMod 2)` where `softProd` lacks a diagonal
  mediating morphism, exact necessary-and-sufficient characterization `nonempty_isLimit_softProd_iff`
  via `IsSubdirectFullPair`, unconditional validity when either factor is a trivial soft group, and
  construction of the subdirect categorical binary product `catProd`), and the resulting
  `CartesianMonoidalCategory`, `BraidedCategory`, `SymmetricCategory`, and `Limits.HasFiniteProducts`
  structures on `SoftGrpCat` together with direct symmetric coherence isomorphisms on `softProd`.
- **Hyperoctahedral reflection-subgroup example (Section 5)**: Faithful odd action of the type-$B_n$
  Weyl (hyperoctahedral) group `SignedPerm n` on the signed interval $I_n = [-n, n] \setminus \{0\}$,
  standard and conjugate parabolic subgroups, Coxeter presentation relations and split extension
  $W_n = S_n \rtimes \mathcal{V}_n$ of order $2^n n!$, signed compositions $\mathcal{SC}(n)$,
  bi-partitions $\mathcal{BP}(n)$, the decreasing rearrangement surjection
  $\boldsymbol{\Lambda} : \mathcal{SC}(n) \to \mathcal{BP}(n)$ and section $\mu \mapsto \hat{\mu}$,
  Bonnafé–Hohlweg reflection subgroups $W_A \le W_n$, and the soft group homomorphism
  $(1_{W_n}, \boldsymbol{\Lambda}) : (F, \mathcal{SC}(n))_{W_n} \to (G, \mathcal{BP}(n))_{W_n}$
  with soft kernel parameter set $\{(-1, -1, \dots, -1)\}$.

See `## Formalization Notes` for details on the statement discrepancy in Theorem 4.4 and the kernel test-map
note in the proof of Theorem 3.6.

## Section-to-Module Mapping

| Paper Section | Module | Contents |
|:--- |:--- |:--- |
| Umbrella | `Papers/arxiv_2307_16493/` | Public re-export of all paper modules |
| Section 2 (Preliminaries) | `Papers/arxiv_2307_16493/Preliminaries.lean` | Soft sets, soft subsets, soft groups, homomorphisms, isomorphisms, composition, binary and `n`-fold soft products |
| Section 3 (Soft Group Category) | `Papers/arxiv_2307_16493/Category.lean` | `LargeCategory SoftGrpCat`, soft kernels, Remark 3.3 witnesses, Theorems 3.4 and 3.6–3.9 |
| Section 1, Section 4 (Properties & Monoidal Structure) | `Papers/arxiv_2307_16493/Monoidal.lean` | Terminal objects (Theorem 4.1), projections (Prop. 4.2, Cor. 4.3), Theorem 4.4 counterexample & subdirect repair, `catProd`, `CartesianMonoidalCategory` & `SymmetricCategory` |
| Section 5 (Example) | `Papers/arxiv_2307_16493/HyperoctahedralExample.lean` | Hyperoctahedral signed-interval action, parabolic subgroups, signed compositions, bi-partitions, Bonnafé–Hohlweg subgroups, and soft kernel `{(-1, ..., -1)}` |
