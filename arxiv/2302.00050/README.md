# Smallness in Topology (`arXiv:2302.00050v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two mathematical discrepancies encountered in the compiled source of Jiří Adámek, Miroslav Hušek, Jiří Rosický, and Walter Tholen, *"Smallness in Topology"* (`arXiv:2302.00050v1`), together with formal Lean 4 counterexamples under all standing and local hypotheses of the paper and the verified valid / amended statements.

---

### 1. Theorem 6.4(2) (Section 6, `main.tex:878, 888–891`; Section 1 summary, `main.tex:201–202, 230`)

#### Claim in `arXiv:2302.00050v1`

Theorem 6.4(2) asserts that a $T_1$-space $X$ is finitely small with respect to embeddings in $\mathbf{Top}_1$ if and only if $X$ is **countable and compact**. To prove countability of a finitely small $T_1$-space $X$, the proof (`main.tex:888–891`) invokes Remark 3.7 to express the cofinite space $X_{\mathrm{cof}}$ on an uncountable set $X$ as the colimit of a continuous chain of proper subspaces $(X_j)_{\mathrm{cof}}$ ($j < |X|$) with $|X_j| < |X|$.

#### Mathematical Obstruction & Counterexample

1. **Failure of chain continuity**: For an uncountable set $X$ and an increasing chain $(X_j)_{j < \kappa}$ of subsets equipped with the cofinite topology, the chain is not continuous in $\mathbf{Top}$ (nor in $\mathbf{Top}_1$) at any limit ordinal of countable cofinality (already at $j = \omega$). Indeed, every subset $S \subseteq X_\omega = \bigcup_{n < \omega} X_n$ has finite intersection with each finite stage $X_n$ whenever each $X_n$ is finite — and more generally, any countable set picking one element from each strictly increasing stage $X_{n+1} \setminus X_n$ has finite intersection with every $X_n$ and is therefore closed in the colimit topology of $(X_n)_{\mathrm{cof}}$, whereas an infinite proper subset is not closed in $(X_\omega)_{\mathrm{cof}}$.
2. **Falsehood of the countability necessity**: For **every** type $\alpha$ (countable or uncountable), the cofinite-topology space $\mathrm{CofiniteTopology}(\alpha)$ is finitely small with respect to embeddings in $\mathbf{Top}_1$. Given any continuous well-ordered chain $(Z_j)_{j \in J}$ of embeddings in $\mathbf{Top}_1$ with colimit $Z$ and a continuous map $f : \mathrm{CofiniteTopology}(\alpha) \to Z$, if $f$ did not factor through any $Z_j$, one could inductively extract $j_0 < j_1 < \cdots$ in $J$ and points $x_k \in \alpha$ with $f(x_k) \in Z_{j_{k+1}} \setminus Z_{j_k}$. When $\mathrm{cof}(J) = \omega$, $\{f(x_k) \mid k \in \mathbb{N}\}$ is an infinite discrete closed subset of $Z$; when $\mathrm{cof}(J) > \omega$, the least strict upper bound $m = \sup_k j_k \in J$ is a limit stage where $Z_m = \mathrm{colim}_{i < m} Z_i$ by well-order continuity, so $\{f(x_{k+1}) \mid k \in \mathbb{N}\}$ is closed in $Z_m$ and disjoint from $f(x_0) \in Z_m$. Since $Z_m \hookrightarrow Z$ is an embedding, pulling back a closed extension in $Z$ produces an infinite proper closed subset of $\mathrm{CofiniteTopology}(\alpha)$, a contradiction.

#### Formalized Theorems (`Papers/arxiv_2302_00050/TopOne.lean`)

- **Valid necessity half**: `Papers.arxiv_2302_00050.compactSpace_of_isFinitelySmallWRT_embeddings_top1Cat` proves that every `T₁`-space finitely small with respect to embeddings in `Top1Cat.{u}` is compact (`CompactSpace X.obj`).
- **Valid sufficiency half**: `Papers.arxiv_2302_00050.isFinitelySmallWRT_embeddings_top1Cat_of_countable_compact` proves that every countable compact `T₁`-space is finitely small with respect to embeddings in `Top1Cat.{u}`.
- **Counterexample & literal disproof**: `Papers.arxiv_2302_00050.isFinitelySmallWRT_embeddings_cofiniteTopology` proves that `CofiniteTopology α` is finitely small with respect to embeddings in `Top1Cat.{u}` for every type `α : Type u`, `Papers.arxiv_2302_00050.exists_uncountable_isFinitelySmallWRT_embeddings_top1Cat` instantiates this on `(ℵ₁ : Cardinal.{u}).ord.ToType` to produce an uncountable `T₁`-space that is finitely small with respect to embeddings in `Top1Cat.{u}`, `Papers.arxiv_2302_00050.not_forall_isFinitelySmallWRT_embeddings_top1Cat_iff_countable_compact` gives the literal negation of Theorem 6.4(2), and `Papers.arxiv_2302_00050.exists_nontrivial_top1Cat` witnesses non-vacuity of `Top1Cat.{u}`. The Section 1 summary theorem `Papers.arxiv_2302_00050.summary_smallness_top1Cat` packages the valid halves and counterexample without the unamended countability claim. No downstream theorem depends on Theorem 6.4(2) (the unamended equivalence in `main.tex:201–202, 230` is omitted in favor of the valid halves and counterexample).

---

### 2. Corollary 7.6 (Section 7.2, `main.tex:1054–1056`)

#### Claim in `arXiv:2302.00050v1`

Under the standing assumptions of Section 7 (`\mathcal{A}` a full reflective subcategory of $\mathbf{Top}$ containing the two-point discrete space $D$) and the local assumption of Section 7.2 that all reflection maps of $\mathcal{A}$ are bijective (equivalently, $\mathcal{A}$ contains all indiscrete spaces), Corollary 7.6 asserts that the objects of $\mathcal{A}$ finitely generated with respect to embeddings are **precisely the finite spaces**.

#### Mathematical Obstruction & Counterexample

Consider the full subcategory $\mathbf{ZeroDim}$ of all zero-dimensional topological spaces (spaces admitting a basis of clopen sets; note that indiscrete spaces are zero-dimensional since $\{\emptyset, X\}$ is a clopen basis). Then:

1. $\mathbf{ZeroDim}$ is a full reflective subcategory of $\mathbf{Top}$ (reflecting a space $X$ to the topology generated by its clopen subsets), contains both the two-point discrete space $D$ and all indiscrete spaces, and hence satisfies every standing and local hypothesis of Section 7 and Corollary 7.6.
2. Let $T$ be the finite two-point indiscrete space in $\mathbf{ZeroDim}$. Let $I$ be the directed poset of all countable subsets $A \subseteq [0, 1]$ containing $\{0, 1\}$, ordered by inclusion, with each $A$ carrying the subspace topology from $[0, 1]$. Every $A \in I$ is countable and Tychonoff, hence zero-dimensional ($A \in \mathbf{ZeroDim}$), and the transition maps are subspace embeddings.
3. Because $[0, 1]$ is first-countable, the colimit of $(A)_{A \in I}$ in $\mathbf{Top}$ is $[0, 1]$. Because $[0, 1]$ is connected, its only clopen subsets are $\emptyset$ and $[0, 1]$, so its $\mathbf{ZeroDim}$-reflection $R([0, 1])$ is $[0, 1]$ equipped with the **indiscrete** topology.
4. The map $f : T \to R([0, 1])$ sending the two points of $T$ to $0$ and $1$ is continuous, yet cannot factor continuously through any $A \in I$, since every $A \in I$ is Hausdorff and separates $0$ and $1$. Thus $T$ is a finite object of $\mathbf{ZeroDim}$ that is **not** finitely generated with respect to embeddings in $\mathbf{ZeroDim}$.

The gap in the proof sketch (`main.tex:1055–1056`) is that although the reflection map $r_Z : Z \to R(Z)$ is bijective and the colimit legs $c_i : Z_i \to Z$ are embeddings in $\mathbf{Top}$, the composite $r_Z \circ c_i : Z_i \to R(Z)$ need not be an embedding when $Z \notin \mathcal{A}$, so a continuous map from a non-discrete finite space $X \in \mathcal{A}$ into $R(Z)$ need not remain continuous into $Z$.

#### Formalized Theorems (`Papers/arxiv_2302_00050/ReflectiveBijective.lean`)

- **Unconditional necessity**: `Papers.arxiv_2302_00050.finite_of_isFinitelyGeneratedWRT_embeddings_of_isIndiscrete_le` (and `finite_of_isFinitelySmallWRT_embeddings_of_isIndiscrete_le`) proves that every object finitely generated (or even finitely small) with respect to embeddings in `P.FullSubcategory` is finite whenever `isIndiscrete.{u} ≤ P`.
- **Unconditional finite-discrete sufficiency**: `Papers.arxiv_2302_00050.isFinitelyGeneratedWRT_embeddings_of_finite_discrete_of_isIndiscrete_le` proves that every finite discrete space in `P.FullSubcategory` is finitely generated with respect to embeddings.
- **Counterexample, literal disproof & non-vacuity**: `Papers.arxiv_2302_00050.not_isFinitelyGeneratedWRT_embeddings_twoPtIndiscrete_zeroDimCat` proves that the finite two-point indiscrete space in `ZeroDimCat.{u}` is not finitely generated with respect to embeddings, `Papers.arxiv_2302_00050.not_forall_isFinitelyGeneratedWRT_embeddings_iff_finite_of_isIndiscrete_le` gives the literal negation of Corollary 7.6 under all Section 7 and Section 7.2 hypotheses, and `Papers.arxiv_2302_00050.nonvacuity_zeroDimCat_sec72` witnesses that `ZeroDimCat.{u}` strictly inhabits all Section 7.2 hypotheses.
- **Sharp repaired equivalence**: `Papers.arxiv_2302_00050.forall_isFinitelyGeneratedWRT_embeddings_iff_finite_iff_twoPtIndiscrete` proves that for any full reflective subcategory `P` with `isIndiscrete.{u} ≤ P`, the finite spaces coincide with the objects finitely generated with respect to embeddings **if and only if** the two-point indiscrete space is finitely generated with respect to embeddings in `P.FullSubcategory`.
- **Colimit-closed sufficient condition and concrete instances**: `Papers.arxiv_2302_00050.isFinitelyGeneratedWRT_embeddings_iff_finite_of_colimit_closed` proves the characterization whenever `P` is closed in `TopCat.{u}` under directed colimits of embeddings, instantiated explicitly for `R0Cat.{u}` (`isFinitelyGeneratedWRT_embeddings_r0Cat_iff`) and `IndiscreteCat.{u}` (`isFinitelyGeneratedWRT_embeddings_indiscreteCat_iff`). No downstream result depends on Corollary 7.6.

## Source & Attribution

- **Title**: *Smallness in Topology*
- **Author(s)**: Jiri Adamek, Miroslav Husek, Jiri Rosicky, Walter Tholen
- **Copyright**: Copyright © 2023 Jiri Adamek, Miroslav Husek, Jiri Rosicky, Walter Tholen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00050 (`arXiv:2302.00050v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

This directory formalizes the results of *"Smallness in Topology"* (`arXiv:2302.00050v1`), characterizing finitely presentable, finitely generated, and finitely small objects (and their regular-cardinal `λ`-variants) across `Top`, `Top₀`, `Top₁`, `Haus`, `Tych`, `CompHaus`, `Alex`, `Alex₀`, and general full reflective subcategories of `Top`, together with the non-existence of small strong generators in `Top`, `Top₀`, `Top₁`, and `Haus`.

All theorems are proved in Lean 4 under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero external axioms, and zero unproved hypotheses. Two claims in `arXiv:2302.00050v1` — the countability equivalence in Theorem 6.4(2) and the generality of Corollary 7.6 — do not hold as stated in the preprint; for both, we prove literal standard-Lean-axioms disproofs under all standing and local paper hypotheses (paired with standing-hypothesis non-vacuity witnesses), all valid directions, and (for Corollary 7.6) a sharp repaired equivalence, without any conditional wrappers around refuted statements (see `## Formalization Notes`).

## Module Map

All paper declarations live inside `namespace Papers.arxiv_2302_00050` under [`Papers/arxiv_2302_00050/`](Papers/arxiv_2302_00050/).

| Module | Paper Coverage | Key Results |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2302_00050/Defs.lean) | Section 2 (Def. 2.1, Rem. 2.2), Section 3 | Smallness predicates (`IsFinitelyPresentableObj`, `IsFinitelyGeneratedWRT`, `IsFinitelySmallWRT`, and `λ`-variants), coupled-factorization equivalences, directed-colimit and continuous-chain closure, `Top0Cat`, `Top1Cat`, `HausCat`, `TychCat` |
| [`ReflectiveSubcat.lean`](Papers/arxiv_2302_00050/ReflectiveSubcat.lean) | Section 3.2 (Prop. 3.10, Rem. 3.11) | `Reflective` instances for `Top0Cat`, `Top1Cat`, `HausCat`, `TychCat`; `subcatEmbeddings`, `subcatOpenEmbeddings`, `subcatClosedEmbeddings`; reflection-unit bijectivity criteria |
| [`GabrielUlmer.lean`](Papers/arxiv_2302_00050/GabrielUlmer.lean) | Section 2 (Prop. 2.3, Rem. 2.4, Thm. 2.5) | Finite and `λ`-presentable/generated spaces in `Top` (finite discrete / `< λ` discrete), corrected Gabriel–Ulmer topology, unamended Gabriel–Ulmer counterexample |
| [`SmoothnessTop.lean`](Papers/arxiv_2302_00050/SmoothnessTop.lean) | Section 3.1 (Thm. 3.1–Cor. 3.9) | Smoothness theorem (directed colimits vs. continuous chains), closure of monomorphisms and open embeddings in `Top`, embedding colimit legs (Prop. 3.4), cofinite strip counterexample (Ex. 3.5), embedding and open-embedding smallness in `Top`, `Top₀`, `Top₁`, `Haus` |
| [`HausdorffSmallness.lean`](Papers/arxiv_2302_00050/HausdorffSmallness.lean) | Section 3.2 & Section 4 (Ex. 3.12–Rem. 4.4) | `CompHaus` open-embedding smallness (Ex. 3.12), compact metrizable quotient diagram and `Top₀` finite presentability (Ex. 3.13, Thm. 3.15, Ex. 3.16), Sorgenfrey plane non-normality, Herrlich's chain and triviality of smallness in `Tych ≤ P ≤ Haus` (Ex. 4.1, Lem. 4.2, Cor. 4.3, Rem. 4.4) |
| [`TopZero.lean`](Papers/arxiv_2302_00050/TopZero.lean) | Section 5 (Thm. 5.1, Ex. 5.2, Cor. 5.3) | `Top₀` embedding finite generation and finite smallness (`↔ Finite`), Ramsey trichotomy, and `Top₀` monomorphism triviality (`↔ IsEmpty`) |
| [`TopOne.lean`](Papers/arxiv_2302_00050/TopOne.lean) | Section 6 (Rem. 6.1–Thm. 6.4), Cor. 3.6 & Sec. 1 Table | `Top₁` finite generation (`↔ Finite`), MAD cofinite diagram (Ex. 6.3), `Top₁` embedding finite generation (`↔ Finite`) and embedding finite smallness (valid halves, uncountable cofinite counterexample, and literal disproof of Thm. 6.4(2)), four-category Corollary 3.6 and Section 1 summary theorems |
| [`ReflectiveHausdorff.lean`](Papers/arxiv_2302_00050/ReflectiveHausdorff.lean) | Section 7.1 (Thm. 7.1–Thm. 7.4) | Reflective subcategories `P < Top₁` containing finite `sSup`s of free ultraspaces (Thm. 7.1 + `TotDiscCat` witness), discrete-closure and accumulation-point lemmas (Lem. 7.2), `ℕ*` dense partitions (Lem. 7.3), and reflective subcategories of `Haus` (Thm. 7.4) |
| [`ReflectiveBijective.lean`](Papers/arxiv_2302_00050/ReflectiveBijective.lean) | Section 7.2 (Thm. 7.5, Cor. 7.6) | Bijective-reflection equivalences (`IndiscreteCat`, `ZeroDimCat`, `R0Cat`), Theorem 7.5 (`↔ Finite ∧ Discrete`), Corollary 7.6 unconditional halves, `ZeroDimCat` counterexample and literal disproof, and sharp repaired equivalence |
| [`ReflectivePowers.lean`](Papers/arxiv_2302_00050/ReflectivePowers.lean) | Section 7.2 (Rem. 7.7) | Triviality of smallness w.r.t. closed embeddings and embeddings in full reflective subcategories generated by powers of a nontrivial Hausdorff space |
| [`AlexandroffStrongGen.lean`](Papers/arxiv_2302_00050/AlexandroffStrongGen.lean) | Section 8 (Prop. 8.1, Prop. 8.2) | Coreflectivity of `AlexCat` and `Alex0Cat` with `Preord`/`PartOrd` equivalences (Prop. 8.1), and non-existence of small strong generators in `Top`, `Top₀`, `Top₁`, and `Haus` (Prop. 8.2) |

## Reusable Library Modules Added

Two paper-independent library modules were added under `PaperLib/`:

- `PaperLib.Topology.Separation.Ultraspace` — Free and principal ultraspace topologies (`TopologicalSpace.ultraspace`, `TopologicalSpace.IsFreeUltraspace`), atomicity above `⊥`, and the `sSup`-representation of `T₁` topologies by free ultraspaces.
- `PaperLib.Order.Domain.DirectedFiltration` — Continuous well-ordered filtrations of infinite directed preorders by strictly smaller nonempty directed subsets (`Order.DirectedFiltration`, `Order.directedFiltration`, `Order.exists_directedFiltration`).
