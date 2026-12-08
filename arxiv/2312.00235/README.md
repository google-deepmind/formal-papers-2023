# Cofiltrations of Spanning Trees in Multiparameter Persistent Homology (`arXiv:2312.00235v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record six mathematical discrepancies identified in the compiled LaTeX source of Fritz Grimpen and Anastasios Stefanou, *Cofiltrations of spanning trees in multiparameter persistent homology* (`arXiv:2312.00235v2`, `stp.tex`), together with the Lean 4 counterexamples and amended theorems included in this formalization.

---

### 1. Filtration vs. Cofiltration and Missing Finiteness Assumption in Theorem 1.2 (Section 1.5, Theorem 1.2)

- **Source location**: `stp.tex`, lines 128–131.
- **Note**: Theorem 1.2 literally states that for any ordered set $Q$ and any $Q$-indexed filtration $X = (X^q)_q$ of simplicial complexes, there exists a $Q$-indexed *filtration* $T = (T^q)_q$ of spanning trees of $X$ satisfying $X^q \setminus T^q \subseteq X^{q'} \setminus T^{q'}$ for any pair $q \leq q'$ in $Q$. Requiring $T$ to be a filtration ($T^q \subseteq T^{q'}$) is false in general even for finite $3 \times 3$ filtrations of finite $1$-dimensional complexes (as shown in Section 4.1, Example 4.4 / Figure 3); elsewhere in Section 1.5 (`stp.tex`, line 126) and Section 4.2 (`stp.tex`, line 800, citing `\ref{thm:intro-main}`), the authors clarify that the intended structure is a *cofiltration* of spanning trees (Theorem 4.8). In addition, Theorem 1.2 omits the finiteness hypothesis on each complex $X^q$ that is explicitly stated in the surrounding prose (`stp.tex`, line 125) and in Section 4 / Theorem 4.8 (`stp.tex`, lines 585, 804). (Notably, dropping `IsFiltrationOfSpanningTrees` in favor of `IsCofiltrationOfSpanningTrees` actually makes the cofiltration conclusion valid even for arbitrary infinite complexes over any integral domain via Kruskal's greedy order-minimal spanning tree construction.)
- **Lean counterexample**: `Papers.arxiv_2312_00235.not_exists_filtration_and_cofiltration_counterexample3x3` (and `not_exists_filtrationOfSpanningTrees_counterexample3x3`) in [`Cofiltrations.lean`](Papers/arxiv_2312_00235/Cofiltrations.lean) proves over any nontrivial ring `k` that `counterexampleFiltration3x3` admits no `T` satisfying both `IsFiltrationOfSpanningTrees counterexampleFiltration3x3 k T` and `IsCofiltrationOfSpanningTrees counterexampleFiltration3x3 k T.toFun`.
- **Amended statements**: `Papers.arxiv_2312_00235.exists_cofiltrationOfSpanningTrees_general` in [`GreedyCofiltrations.lean`](Papers/arxiv_2312_00235/GreedyCofiltrations.lean) proves the repaired cofiltration statement for arbitrary (possibly infinite) simplicial complexes over any preorder `Q`, any fixed vertex linear order `[LinearOrder V]`, and any integral domain `k` via greedy order-minimal spanning trees (`greedyOrderMinimalSpanningTree`), while `Papers.arxiv_2312_00235.exists_cofiltrationOfSpanningTrees_of_finite` in [`Cofiltrations.lean`](Papers/arxiv_2312_00235/Cofiltrations.lean) proves the finite-complex cofiltration theorem for arbitrary fixed `[LinearOrder V]` using the canonical order-minimal spanning tree cofiltration of Theorem 4.8.

---

### 2. Order-Minimal Spanning Tree Labeling in Example 3.12 / Figure 2 (Section 3.4, Example 3.12)

- **Source location**: `stp.tex`, lines 472–513.
- **Note**: Example 3.12 considers the hollow triangle complex $X = F_3$ on $\{1, 2, 3\}$ with the lexicographic order extending $1 \preceq 2 \preceq 3$ (so $\{1, 2\} <_{\mathrm{lex}} \{1, 3\} <_{\mathrm{lex}} \{2, 3\}$ by Example 3.10) and states that $T_1$ in Figure 2 is the order-minimal spanning tree. In Figure 2 (`\label{fig:triangle-st}`, lines 483–509), however, $T_1$ omits the dashed edge $\{v_1, v_2\}$ (so $T_1$ has edges $\{13, 23\}$), $T_2$ omits $\{v_2, v_3\}$ (so $T_2$ has edges $\{12, 13\}$), and $T_3$ omits $\{v_1, v_3\}$ (so $T_3$ has edges $\{12, 23\}$). Comparing face sets via Definition 3.6: $12 \in T_2 \setminus T_1$ is minimal in $T_2 \triangle T_1 = \{12, 23\}$, $12 \in T_3 \setminus T_1$ is minimal in $T_3 \triangle T_1 = \{12, 13\}$, and $13 \in T_2 \setminus T_3$ is minimal in $T_2 \triangle T_3 = \{13, 23\}$. Hence $T_2 <_{\mathrm{lex}} T_3 <_{\mathrm{lex}} T_1$, so $T_2$ (omitting $\{v_2, v_3\}$) is the unique order-minimal spanning tree.
- **Lean counterexample**: `Papers.arxiv_2312_00235.not_isOrderMinimalSpanningTree_triangleTreeT1` (together with `triangleTrees_setLexLT` and `triangleGradedLexOrder_orderMinimal`) in [`OrderMinimalTrees.lean`](Papers/arxiv_2312_00235/OrderMinimalTrees.lean) proves $T_2 <_{\mathrm{lex}} T_3 <_{\mathrm{lex}} T_1$ and shows that $T_1$ (`triangleTreeT1`, omitting $\{0, 1\}$) is not order-minimal under any simplex linear order extending $12 \prec 13 \prec 23$.
- **Formalized statement**: `Papers.arxiv_2312_00235.isOrderMinimalSpanningTree_triangleTreeT2` in [`OrderMinimalTrees.lean`](Papers/arxiv_2312_00235/OrderMinimalTrees.lean) proves that $T_2$ (`triangleTreeT2`, omitting $\{1, 2\}$) is the unique order-minimal spanning tree of `triangleComplexF3`.

---

### 3. Missing Edge-Injectivity Hypothesis in Functoriality of $X \boxminus_1 T_X$ (Section 4.3, Theorem 4.10)

- **Source location**: `stp.tex`, lines 831–859.
- **Note**: Theorem 4.10 states that for any order- and dimension-preserving simplicial map $f \colon (X, \leq_X) \to (Y, \leq_Y)$ between ordered simplicial complexes with order-minimal spanning trees $T_X$ and $T_Y$, one has $f(X \boxminus_1 T_X) \subseteq Y \boxminus_1 T_Y$. In the proof (line 847), the authors expand $f_\sharp(c) = \lambda_1 f(\sigma_1) + \dotsb + \lambda_m f(\sigma_m)$ and conclude $\mathrm{LS}(f_\sharp(c)) = f(\sigma_m)$. When $f$ is dimension-preserving (hence injective on the vertices of each individual simplex) but not injective on the set of $1$-simplices of $X$, two distinct edges $\sigma_i \neq \sigma_j$ can map to the same edge $f(\sigma_i) = f(\sigma_j)$ with opposite coefficients $\lambda_i + \lambda_j = 0$, causing the leading term $f(\sigma_m)$ to cancel (or $f_\sharp(c - \sigma)$ to vanish).
- **Lean counterexample**: `Papers.arxiv_2312_00235.exists_nonEdgeInjective_simplicialMap_not_simplicialDiff_subset` in [`SpanningTreeFunctoriality.lean`](Papers/arxiv_2312_00235/SpanningTreeFunctoriality.lean) constructs an order- and dimension-preserving simplicial map folding the `4`-cycle on `Fin 4` onto the single edge `{0, 1}` on `Fin 2` (`0 ↦ 0, 1 ↦ 1, 2 ↦ 0, 3 ↦ 1`) that maps `{1, 3} ∈ X ⊟_1 T_X` onto `{0, 1} ∈ T_Y`, so `f(X ⊟_1 T_X) ⊈ Y ⊟_1 T_Y`.
- **Formalized statement**: `Papers.arxiv_2312_00235.simplicialMap_simplicialDiff_one_subset` in [`SpanningTreeFunctoriality.lean`](Papers/arxiv_2312_00235/SpanningTreeFunctoriality.lean) establishes $f(X \boxminus_1 T_X) \subseteq Y \boxminus_1 T_Y$ under the additional hypothesis `IsEdgeInjectiveSimplicialMap f` (injectivity of $f$ on $1$-simplices), which holds in particular for all monomorphisms of simplicial complexes (Remark 4.11) and all morphisms in the category `OrderedSimplicialComplex` used to define the endofunctor $\tau_1$ (Corollary 4.13).

---

### 4. Direction of the Adjunction Between $k_Q$ and $U_Q$ (Section 5, Lemma 5.1)

- **Source location**: `stp.tex`, lines 908–920.
- **Note**: Line 901 notes correctly that the forgetful functor $U_0 \colon \mathrm{Mod}(k) \to \mathrm{Set}$ is right adjoint to the free $k$-span functor $k \colon \mathrm{Set} \to \mathrm{Mod}(k)$ ($k \dashv U_0$). Lemma 5.1 and Remark 6.4 then state the pointwise whiskered adjunction in the opposite direction as $U_Q \dashv k_Q$. Post-composition preserves left and right adjoints separately, so $k_Q = (k \circ -)$ is left adjoint to $U_Q = (U_0 \circ -)$, i.e., $k_Q \dashv U_Q$.
- **Lean counterexample**: `Papers.arxiv_2312_00235.isEmpty_forget_adj_free_persistenceModule` in [`UpperSetDecomposable.lean`](Papers/arxiv_2312_00235/UpperSetDecomposable.lean) proves `IsEmpty (forgetPersistenceModuleFunctor Q k ⊣ freePersistenceModuleFunctor Q k)` for any nonempty poset `Q` and nontrivial ring `k` (evaluating at a nontrivial persistence module `M` and the empty persistent set `⊥` gives `Hom(U_Q(M), ⊥) = ∅`, whereas `Hom(M, k_Q(⊥))` is inhabited by the zero morphism).
- **Formalized statement**: `Papers.arxiv_2312_00235.freePersistenceModuleAdjunction` in [`UpperSetDecomposable.lean`](Papers/arxiv_2312_00235/UpperSetDecomposable.lean) constructs the adjunction $k_Q \dashv U_Q$ (`freePersistenceModuleFunctor Q k ⊣ forgetPersistenceModuleFunctor Q k`).

---

### 5. Domain of the Cycle Quotient Isomorphism for $n$-Spanning Complexes (Section 7, Proposition 7.3)

- **Source location**: `stp.tex`, lines 1087–1101.
- **Note**: Proposition 7.3 states that for an $n$-spanning complex $A$ of $X$, the quotient map $j \colon Z_n(A) \to C_n(X, A)$, $z \mapsto z + C_n(A)$, is an isomorphism of $k$-modules. By Definition 7.1(ii), $\partial_n \colon C_n(A) \to C_{n-1}(A)$ is injective, so $Z_n(A) = 0$ (and every $z \in Z_n(A)$ lies in $C_n(A)$, making $z + C_n(A) = 0$), whereas the intended domain matching Proposition 3.5 is $Z_n(X)$.
- **Lean counterexample**: `Papers.arxiv_2312_00235.not_nSpanningComplex_subcomplex_cycle_iso` in [`HigherSpanningComplexes.lean`](Papers/arxiv_2312_00235/HigherSpanningComplexes.lean) exhibits the boundary `X` of a `2`-simplex on `Fin 3` over `ℚ` with the `1`-spanning complex `A` having edges `{0, 1}` and `{1, 2}`, for which `Z_1(A; ℚ) = 0` while `C_1(X; ℚ) ⧸ C_1(A; ℚ)` is `1`-dimensional.
- **Formalized statement**: `Papers.arxiv_2312_00235.nSpanningComplexCycleIso` in [`HigherSpanningComplexes.lean`](Papers/arxiv_2312_00235/HigherSpanningComplexes.lean) proves that for every $n \geq 1$ and every $n$-spanning complex $A$ of $X$, the quotient map $j \colon Z_n(X; k) \to C_n(X; k) \ / \ C_n(A; k)$ is a $k$-linear isomorphism.

---

### 6. Existence of $n$-Spanning Complexes Over Arbitrary PIDs vs. Fields (Section 7, Theorem 7.4)

- **Source location**: `stp.tex`, lines 1103–1135.
- **Note**: Theorem 7.4 asserts that for every simplicial complex $X$ and every $n \in \mathbb{N}$ over the standing PID $k$ (Section 2, line 163), there exists an $n$-spanning complex $A \subseteq X$. In the proof (line 1130), when $A$ is Zorn-maximal with $Z_n(A) = 0$ and $\sigma \in X_n \setminus A_n$, the authors pick a nonzero $n$-cycle $z = \mu \sigma + c$ in $A \cup \{\sigma\}$ and claim $\mu \in \{1, -1\}$. For $n = 1$, path incidence matrices are totally unimodular so $\mu = \pm 1$ holds over any ring; for $n \geq 2$ over $k = \mathbb{Z}$, torsion in $H_{n-1}$ allows the minimal integral $n$-cycle $z$ to have $|\mu| > 1$.
- **Lean counterexample**: `Papers.arxiv_2312_00235.not_exists_twoSpanningComplex_over_int` in [`HigherSpanningCounterexample.lean`](Papers/arxiv_2312_00235/HigherSpanningCounterexample.lean) constructs the `19`-vertex `2`-dimensional simplicial complex $X = \mathbb{R}P^2_6 \cup_{S^1} M_3$ (`43` triangles formed by attaching a `6`-vertex projective plane $\mathbb{R}P^2_6$ with boundary $2\gamma$ to a `3`-fold Moore complex $M_3$ with boundary $3\gamma$ along a common circle $\gamma$) over $k = \mathbb{Z}$ in dimension $n = 2$. Its primitive integral $2$-cycle $z_0 = 3 w_{\mathbb{R}P^2} - 2 w_{M_3}$ has nonzero coefficients in $\{\pm 2, \pm 3, \pm 6\}$ (never $\pm 1$), so any subcomplex $A \subseteq X$ with $B_1(A; \mathbb{Z}) = B_1(X; \mathbb{Z})$ must contain all `43` triangles of $X$, violating $Z_2(A; \mathbb{Z}) = 0$.
- **Formalized statement**: `Papers.arxiv_2312_00235.exists_nSpanningComplex_of_field` in [`HigherSpanningComplexes.lean`](Papers/arxiv_2312_00235/HigherSpanningComplexes.lean) proves via Zorn's lemma that every simplicial complex $X$ admits an $n$-spanning complex for every $n \geq 1$ whenever $k$ is a field (`[Field k]`), where any nonzero scalar $\mu \in k$ is invertible.

## Source & Attribution

- **Title**: *Cofiltrations of spanning trees in multiparameter persistent homology*
- **Author(s)**: Fritz Grimpen, Anastasios Stefanou
- **Copyright**: Copyright © 2023 Fritz Grimpen, Anastasios Stefanou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00235 (`arXiv:2312.00235v2`); arXiv math.AT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a Lean 4 formalization of Fritz Grimpen and Anastasios Stefanou, *Cofiltrations of spanning trees in multiparameter persistent homology* (`arXiv:2312.00235v2`, `stp.tex`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The formalization covers all definitions, lemmas, propositions, theorems, corollaries, and illustrative examples in Sections 1–7 of `arXiv:2312.00235v2`:

1. **Simplicial Homology & Multiparameter Filtrations (Section 2)**: Ordered simplicial chains `TauCeti.OrderedSimplicialChain`, boundary operators `∂_n`, cycle and boundary submodules `Z_n(X; k)` and `B_n(X; k)`, simplicial homology `H_n(X; k)`, subcomplex inclusions, order- and dimension-preserving simplicial maps, and `Q`-indexed simplicial filtrations with induced persistence modules `C_n(X)`, `Z_n(X)`, and `H_n(X)`.
2. **Homological Spanning Trees & Edge Exchange (Section 3.1–3.3, Theorem 1.1)**: Homological spanning trees over a ring `k`, path-chain total unimodularity (`{0, 1, -1}` coefficients), the edge-exchange lemma (`T + σ - τ`), and the `k`-linear cycle isomorphism `Z_1(X; k) ≃ₗ[k] C_1(X; k) ⧸ C_1(T; k)` together with `H_1(X; k) ≃ₗ[k] C_1(X; k) ⧸ C_1(T; k)` for `1`-dimensional complexes.
3. **Order-Minimal Spanning Trees & Leading Simplices (Section 3.4)**: Total lexicographic order on finite subsets, existence and uniqueness of order-minimal spanning trees for finite complexes, characterization via edge-exchange pairs, and leading-simplex properties of fundamental cycles.
4. **Cofiltrations of Spanning Trees & Functoriality (Section 4, Theorem 1.2)**: Relative chain persistence modules for subfiltrations of spanning trees, the `3 × 3` grid counterexample showing that subfiltrations of spanning trees need not exist, existence of cofiltrations of order-minimal spanning trees for finite filtrations over finite posets, `n`-differences `X ⊟_n A`, edge-injective functoriality of `X ↦ X ⊟_1 T_X`, and the faithful non-full endofunctor `τ_1`.
5. **Free `k`-Spans & Upper-Set Decomposable Persistence Modules (Section 5)**: The adjunction `k_Q ⊣ U_Q`, upper-set modules `pt[U]`, upper-set decomposability, the injectivity-of-colimit-projections characterization for free persistence modules `k_Q B`, and the non-finitely-generated antidiagonal upper-set module on `ℤ × ℤ`.
6. **Upper-Set Generators of `1`-Dimensional Persistent Homology (Section 6, Theorem 1.3)**: Representative persistent sets `ℬ_σ`, upper-set decomposability of the associated precover `u_T(X) = ⨁_σ k_Q ℬ_σ`, and canonical epimorphisms `u_T(X) ↠ Z_1(X; k)` and `u_T(X) ↠ H_1(X; k)`.
7. **Higher-Dimensional Spanning Complexes (Section 7, Theorem 1.4)**: Higher-dimensional `n`-spanning complexes, the quotient isomorphism `Z_n(X; k) ≃ₗ[k] C_n(X; k) ⧸ C_n(A; k)` for `n ≥ 1`, Zorn's-lemma existence over fields, and a `19`-vertex counterexample over `ℤ` in dimension `n = 2`.

Six mathematical discrepancies identified in `arXiv:2312.00235v2` (Theorem 1.2, Example 3.12 / Figure 2, Theorem 4.10, Lemma 5.1, Proposition 7.3, and Theorem 7.4 over `ℤ`) are documented in `## Formalization Notes` with compiling Lean counterexamples and amended theorems.

## Module Structure

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Top-level export | [`Papers/arxiv_2312_00235/`](Papers/arxiv_2312_00235/) | Re-exports all eleven modules below |
| Section 2 | [`SimplicialHomology.lean`](Papers/arxiv_2312_00235/SimplicialHomology.lean) | `simplicialBoundary`, `cycleSubmodule`, `boundarySubmodule`, `SimplicialHomologyMod`, `simplicialHomologyMap`, `IsSimplicialWellOrder`, `SimplicialFiltration`, `chainPersistenceModule`, `cyclePersistenceModule`, `persistentHomologyModule`, `epi_cycleToPersistentHomology` |
| Section 3.1–3.3 & Theorem 1.1 | [`SpanningTrees.lean`](Papers/arxiv_2312_00235/SpanningTrees.lean) | `IsHomologicalSpanningTree`, `IsHomologicalSpanningTree.edgeExchange`, `spanningTreeCycleIso`, `spanningTreeHomologyIsoOfDimOne` |
| Section 3.4 | [`OrderMinimalTrees.lean`](Papers/arxiv_2312_00235/OrderMinimalTrees.lean) | `setLexLinearOrder`, `IsOrderMinimalSpanningTree`, `orderMinimalSpanningTree`, `triangleGradedLexOrder_orderMinimal`, `isOrderMinimalSpanningTree_iff_no_edgeExchange`, `leadingSimplex`, `leadingSimplex_notMem_of_isOrderMinimalSpanningTree` |
| Section 4.1–4.2 & Theorem 1.2 | [`Cofiltrations.lean`](Papers/arxiv_2312_00235/Cofiltrations.lean) | `IsFiltrationOfSpanningTrees`, `filtrationSpanningTreeIso`, `exists_filtrationOfSpanningTrees_of_linearOrder`, `not_exists_filtrationOfSpanningTrees_counterexample3x3`, `not_exists_filtration_and_cofiltration_counterexample3x3`, `IsCofiltrationOfSpanningTrees`, `exists_graded_colex_wellOrder`, `exists_cofiltrationOfSpanningTrees`, `exists_cofiltrationOfSpanningTrees_of_finite` |
| Section 1.5 / Theorem 1.2 (general complexes) | [`GreedyCofiltrations.lean`](Papers/arxiv_2312_00235/GreedyCofiltrations.lean) | `greedyOrderMinimalSpanningTree`, `isHomologicalSpanningTree_greedyOrderMinimalSpanningTree`, `greedyOrderMinimalSpanningTree_diff_subset`, `exists_cofiltrationOfSpanningTrees_general` |
| Section 4.3 | [`SpanningTreeFunctoriality.lean`](Papers/arxiv_2312_00235/SpanningTreeFunctoriality.lean) | `simplicialDiff`, `simplicialMap_simplicialDiff_one_subset`, `exists_nonEdgeInjective_simplicialMap_not_simplicialDiff_subset`, `wedgeTrianglesMap_dimPreserving_not_injective`, `OrderedSimplicialComplex`, `tauOneEndofunctor`, `faithful_tauOneEndofunctor`, `isEmpty_full_tauOneEndofunctor`, `tauOne_subcomplexIncl_diff_subset` |
| Section 5.1–5.2 | [`UpperSetDecomposable.lean`](Papers/arxiv_2312_00235/UpperSetDecomposable.lean) | `forgetPersistenceModuleFunctor`, `freePersistenceModuleFunctor`, `freePersistenceModuleAdjunction`, `isEmpty_forget_adj_free_persistenceModule`, `ptUpperSet`, `upperSetModule`, `upperSetModuleIsoIntervalModule`, `IsUpperSetDecomposable` |
| Section 5.3–5.5 | [`UpperSetCharacterization.lean`](Papers/arxiv_2312_00235/UpperSetCharacterization.lean) | `upperSetDecomposable_free_tfae`, `isUpperSetDecomposable_free_of_cocone_injective`, `isUpperSetDecomposable_free_iff_injective_map_of_isDirected`, `isUpperSetDecomposable_free_iff_mono_map_of_isDirected`, `not_isFinitelyGeneratedPersistenceModule_upperSetModule_antidiag` |
| Section 6 & Theorem 1.3 | [`UpperSetGenerators.lean`](Papers/arxiv_2312_00235/UpperSetGenerators.lean) | `fundamentalCycle`, `representativePersistentSet`, `isUpperSetDecomposable_free_representativePersistentSet`, `associatedUpperSetPrecover`, `associatedUpperSetPrecoverIsoFreeSigma`, `isUpperSetDecomposable_associatedUpperSetPrecover`, `epi_associatedUpperSetPrecoverToCycles`, `epi_associatedUpperSetPrecoverToHomology`, `exists_upperSetDecomposable_epi_cyclePersistenceModule_of_finite` |
| Section 7 & Theorem 1.4 | [`HigherSpanningComplexes.lean`](Papers/arxiv_2312_00235/HigherSpanningComplexes.lean) | `IsNSpanningComplex`, `nSpanningComplexCycleIso`, `not_nSpanningComplex_subcomplex_cycle_iso`, `exists_nSpanningComplex_of_field` |
| Section 7 (`\mathbb{Z}` counterexample) | [`HigherSpanningCounterexample.lean`](Papers/arxiv_2312_00235/HigherSpanningCounterexample.lean) | `rp2MooreComplex`, `not_exists_twoSpanningComplex_over_int` |
