# A Classification of Elements of Function Space $F(\mathbb{R}, \mathbb{R})$ (`arXiv:2308.06297v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mohsen Soltanifar's paper *"A Classification of Elements of Function Space $F(\mathbb{R},\mathbb{R})$"* (`arXiv:2308.06297v1`, *Mathematics* **11** (2023), 3715), proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies observed in the compiled LaTeX source (`main.tex`, `arXiv:2308.06297v1`, Mohsen Soltanifar, *"A Classification of Elements of Function Space $F(\mathbb{R},\mathbb{R})$"*, *Mathematics* **11** (2023), 3715) under the paper's standing definitions and assumptions, together with the Lean 4 counterexamples and amended formulations proved in `Papers/arxiv_2308_06297/`.

### 1. Index Upper Bound in Stage-$n$ Cantor Decomposition (Proposition 2.4)

- **Compiled statement**: Proposition 2.4 writes $C_n$ as the disjoint union of $2^n$ closed intervals $I_{n,k} := [a_{n,k}, b_{n,k}]\ (1 \le k \le n)$ of length $3^{-n}$.
- **Note**: The upper index limit is printed as $n$ instead of $2^n$ (whereas Definition 2.12 correctly sums over $k = 1, \dots, 2^n$).
- **Formalization**: `preCantorSet_eq_iUnion_Icc` in `Papers/arxiv_2308_06297/Preliminaries.lean` indexes the $2^n$ closed stage-$n$ intervals of length $3^{-n}$ by `k : Fin (2 ^ n)`.

### 2. Closed Stage-$n$ Cantor Intervals vs. Complement Components in $f_C$ and $g_C$ (Definition 2.12; Table 2, Rows 7–10)

- **Compiled statement**: Definition 2.12 defines
  $$f_C(x) = \Bigl(\sum_{n=1}^{\infty} \sum_{k=1}^{2^n} T^{(1)}_{a_{n,k}, b_{n,k}}(x)\Bigr) D(x), \qquad g_C(x) = \Bigl(\sum_{n=1}^{\infty} \sum_{k=1}^{2^n} T^{(2)}_{a_{n,k}, b_{n,k}}(x)\Bigr) D(x),$$
  summing over the closed stage-$n$ Cantor intervals $I_{n,k} = [a_{n,k}, b_{n,k}]$, and Table 2 (the second table in `main.tex`, internally labeled `Table3`) states $C_{f_C} = C$ (Row 7) and $C_{g_C} = D_{g_C} = C$ (Row 10).
- **Note**: Because $C = \bigcap_{n=1}^{\infty} C_n$ is contained inside the stage-$n$ intervals $I_{n,k}$ rather than their complement, any rational point in $C$ that lies in the interior of a stage-$n$ interval—such as $x = 1/4 = \sum_{m=1}^{\infty} 2 / 9^m \in C \cap \mathbb{Q}$—satisfies $T^{(1)}_{a_{1,1}, b_{1,1}}(1/4) > 0$ and $T^{(2)}_{a_{1,1}, b_{1,1}}(1/4) > 0$. Since $D(1/4) = 1$ while $D(1/4 + \sqrt{2}/(n+1)) = 0$ for all $n \in \mathbb{N}$, neither function is continuous at $1/4 \in C$. Moreover, because every $I_{n,k}$ lies in $[0, 1]$, both functions vanish identically outside $[0, 1]$, so $(-\infty, 0) \cup (1, \infty)$ is contained in their differentiability sets.
- **Counterexample and repair (`Papers/arxiv_2308_06297/CantorDirichlet.lean`)**:
  - `rawCantorTentDirichletFun` and `rawCantorCosDirichletFun` formalize the unamended sums over the closed intervals $I_{n,k}$. Theorems `not_continuousAt_rawCantorTentDirichletFun_quarter` and `not_continuousAt_rawCantorCosDirichletFun_quarter` prove that both functions fail to be continuous at $1/4 \in C$.
  - Summing instead over the connected components $(u, v)$ of the complement of the $1$-periodic ternary Cantor set $C_{\mathrm{per}} = \{x \in \mathbb{R} \mid x - \lfloor x \rfloor \in C\}$ (`periodicCantorSet`) produces `cantorTentDirichletFun` (`continuitySet_cantorTentDirichletFun : continuitySet cantorTentDirichletFun = periodicCantorSet`, `differentiabilitySet_cantorTentDirichletFun : differentiabilitySet cantorTentDirichletFun = ∅`) and `cantorCosDirichletFun` (`continuitySet_cantorCosDirichletFun : continuitySet cantorCosDirichletFun = periodicCantorSet`, `differentiabilitySet_cantorCosDirichletFun : differentiabilitySet cantorCosDirichletFun = periodicCantorSet`), which realize Blocks 7 and 10 (`i = 6, 9`) and generate Blocks 8 and 9 (`i = 7, 8`) in `Papers/arxiv_2308_06297/Examples.lean`.

### 3. Linear Prefactor $(b - a)$ in $T^{(2)}_{a,b}$ (Definition 2.12; Remark 2.13)

- **Compiled statement**: Definition 2.12 sets $T^{(2)}_{a,b}(x) = (b - a)\bigl(1 - \cos\bigl(2\pi \frac{x - a}{b - a}\bigr)\bigr)\mathbf{1}_{[a,b]}(x)$, and Remark 2.13 states that differentiability with zero derivative at interval endpoints is inherited by $g_C$.
- **Note**: On each middle-third gap $I_n = (3^{-(n+1)}, 2 \cdot 3^{-(n+1)})$ of $C_{\mathrm{per}}^c$ approaching $0 \in C_{\mathrm{per}}$, the peak height of $T^{(2)}_{a_n, b_n}$ is $2(b_n - a_n) = 2 \cdot 3^{-(n+1)}$ at the rational midpoint $q_n = \frac{3}{2} \cdot 3^{-(n+1)}$, giving difference quotient
  $$\frac{g_C(q_n) - g_C(0)}{q_n - 0} = \frac{2 \cdot 3^{-(n+1)}}{\frac{3}{2} \cdot 3^{-(n+1)}} = \frac{4}{3} \ne 0,$$
  whereas along irrationals $g_C(x)/x = 0$. Consequently, the linear-prefactor periodic-complement function is not differentiable at $0 \in C_{\mathrm{per}}$.
- **Counterexample and repair (`Papers/arxiv_2308_06297/SpecialFunctions.lean`, `Papers/arxiv_2308_06297/CantorDirichlet.lean`)**:
  - `linearCantorCosDirichletFun` formalizes the periodic-complement cosine–Dirichlet function with the linear prefactor $(b - a)$, and `not_differentiableAt_linearCantorCosDirichletFun_zero` proves `¬ DifferentiableAt ℝ linearCantorCosDirichletFun 0`.
  - Replacing $(b - a)$ by $(b - a)^2$ in `repairedTransformedCosFun` ($\widetilde{T}^{(2)}_{a,b}(x) = (b - a)^2\bigl(1 - \cos\bigl(2\pi \frac{x - a}{b - a}\bigr)\bigr)\mathbf{1}_{[a,b]}(x)$) bounds difference quotients from $x \in C_{\mathrm{per}}$ by $2\pi^2(b - a) \to 0$ and yields `differentiabilitySet_cantorCosDirichletFun`.

### 4. Multiplier Witness in Theorem 3.12(i)

- **Compiled statement**: To establish $W \overset{\mathrm{conn}}{\sim} T$, the proof of Theorem 3.12(i) specifies $g(x) = x + \sum_{n=1}^{\infty} \pi^n \mathbf{1}_{\{\pi^n\}}(x)$.
- **Note**: Because $\pi^n > 1$ for every $n \ge 1$, $g(x) = x$ on $(-1, 1)$, so $(W g)(x) = x W(x)$ for $|x| < 1$. Since $W$ is continuous at $0$, $(W g)'(0) = \lim_{x \to 0} \frac{x W(x)}{x} = W(0) = 3/2$ exists. Hence $0 \in D_{W g}$, so $D_{W g} \ne \emptyset = D_T$ and $W g \notin [T]$.
- **Counterexample and repair (`Papers/arxiv_2308_06297/BigFourConnection.lean`)**:
  - `paperThm312iWitness` formalizes $g(x) = x + \sum_{n=1}^{\infty} \pi^n \mathbf{1}_{\{\pi^n\}}(x)$, and `differentiableAt_weierstrass_mul_paperThm312iWitness_zero` proves `DifferentiableAt ℝ (fun x ↦ weierstrassFun x * paperThm312iWitness x) 0`.
  - Replacing the leading $x$ by $1$ (with jumps at the positive integers, e.g. $g(x) = 1 + \sum_{n=1}^{\infty} \mathbf{1}_{\{n\}}(x)$) preserves nowhere differentiability of $W g$ while creating jump discontinuities at $\mathbb{N}_+$ (since $W(n) = (-1)^n \frac{3}{2} \ne 0$), proving `connectedTo_weierstrassFun_thomaeFun : weierstrassFun ~ᶜᵒⁿⁿ thomaeFun`.

### 5. Non-Connectedness of the Cantor Function to the Dirichlet Function (Theorem 3.12(v))

- **Compiled statement**: Theorem 3.12(v) states that $C \overset{\mathrm{conn}}{\sim} D$, i.e., there exists $g \in F(\mathbb{R}, \mathbb{R})$ such that $C g \in [D]$.
- **Note**: By definition of the Cantor function $C$ on $\mathbb{R}$ (Remark 2.11, extending $C$ by $0$ on $(-\infty, 0]$ and $1$ on $[1, \infty)$), $C(x) = 0$ for all $x \le 0$. Thus, for every function $g : \mathbb{R} \to \mathbb{R}$, $(C g)(x) = 0$ for all $x \le 0$. In particular, $C g$ is continuous on the uncountable open ray $(-\infty, 0)$, so $\mathrm{Card}(C_{C g}) = \mathfrak{c} \ne 0 = \mathrm{Card}(C_D)$ and $C g \notin [D]$.
- **Counterexample (`Papers/arxiv_2308_06297/BigFourConnection.lean`)**:
  - `not_connectedTo_cantorFun_dirichletFun` proves `¬ (cantorFun ~ᶜᵒⁿⁿ dirichletFun)` directly from `TauCeti.cantorFunction_of_nonpos`.

## Source & Attribution

- **Title**: *A Classification of Elements of Function Space $F(\mathbb{R},\mathbb{R})$*
- **Author(s)**: Mohsen Soltanifar
- **Copyright**: Copyright © 2023 Mohsen Soltanifar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06297 (`arXiv:2308.06297v1`); DOI: https://doi.org/10.3390/math11173715; Mathematics MDPI-AG 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Summary

All definitions, propositions, theorems, corollaries, and remarks in `main.tex` (`arXiv:2308.06297v1`) are formalized under standard Lean axioms:

1. **Preliminaries (Section 2, `Preliminaries.lean` & `SpecialFunctions.lean`)**:
   - Four-class cardinality dichotomy for subsets of $\mathbb{R}$ (`empty`, `nonemptyFinite`, `denumerable`, `uncountable`) and uncountable union pigeonhole (`prop_card_dichotomy`, `prop_propcard_one`, `prop_propcard_two`).
   - Finite-stage interval decomposition of the ternary Cantor set (`preCantorSet_eq_iUnion_Icc`) and continuum-size Cantor subset count $\#\{A \subseteq C \mid \#A = \mathfrak{c}\} = 2^{\mathfrak{c}}$ (`card_uncountable_subsets_cantorSet`).
   - Strict inclusions $D(\mathbb{R}, \mathbb{R}) \subsetneq C(\mathbb{R}, \mathbb{R}) \subsetneq F(\mathbb{R}, \mathbb{R})$, function-space cardinalities $\#F(\mathbb{R},\mathbb{R}) = 2^{\mathfrak{c}}$ and $\#C(\mathbb{R},\mathbb{R}) = \#D(\mathbb{R},\mathbb{R}) = \mathfrak{c}$ (`card_realFuncSpace`, `card_contFuncSpace`, `card_diffFuncSpace`), and Hamel dimension $\dim_{\mathbb{R}} F(\mathbb{R}, \mathbb{R}) = 2^{\mathfrak{c}}$ (`rank_realFuncSpace`).
   - Exact continuity and differentiability loci $C_f$ and $D_f$ of the Big Four functions: Dirichlet $D$, Thomae $T$, Cantor $C$, and Weierstrass $W$ ($a = 1/3$, $b = 21$).
2. **28-Block Partition & Constructive Representatives (Section 3.1, `Partition.lean`, `CantorDirichlet.lean`, `Examples.lean`)**:
   - Pairwise disjointness and exhaustion of $F(\mathbb{R}, \mathbb{R})$ by the 28 blocks `[f₁], …, [f₂₈]` of Table 1 (internally labeled `Table2` in `main.tex`) (`funcBlock_pairwise_disjoint`, `iUnion_funcBlock_eq_univ`, `existsUnique_funcBlock`), block proportions $1/28$, $26/28$, $7/28$ (Corollary 3.2), and smooth functions in $[f_{28}]$ (Remark 3.4).
   - Constructive representatives `repFun i n ∈ funcBlock i` (`1 ≤ n`) for all 28 rows of Table 2 (internally labeled `Table3` in `main.tex`) (`repFun_mem_funcBlock`, `exists_constructive_block_example`), together with the Cantor-set (`5/28`) and Big Four (`18/28`) frequency counts (Remarks 3.5 and 3.6).
3. **Block Cardinalities (Section 3.1, `UncountableBlockCardinalities.lean` & `BlockCardinalities.lean`)**:
   - Union cardinalities $\#F_1(\mathbb{R}, \mathbb{R}) = 2^{\mathfrak{c}}$ (`card_largeBlocksUnion`) and $\#F_2(\mathbb{R}, \mathbb{R}) = \mathfrak{c}$ (`card_smallBlocksUnion`).
   - Exact block-by-block cardinalities `#(funcBlock i) = if i.val < 10 then (2 : Cardinal) ^ 𝔠 else 𝔠` (`card_funcBlock`).
4. **Connectedness Graph of the Big Four (Section 3.2, `BigFourConnection.lean`)**:
   - Equivalence relations obtained by restricting multipliers to $g = 1$ (`equivalence_funcBlockOf`) or everywhere-differentiable strictly positive $g$ (`equivalence_smoothPosConnectedTo`), and the universal sink property `f ~ᶜᵒⁿⁿ (fun x : ℝ ↦ x)` (`connectedTo_id`, Figure 1).
   - Directed connections $W \overset{\mathrm{conn}}{\sim} T$, $W \overset{\mathrm{conn}}{\sim} C$, $W \overset{\mathrm{conn}}{\sim} D$, and $T \overset{\mathrm{conn}}{\sim} D$ (Theorem 3.12(i)–(iv)), plus formal disproofs and repairs for the discrepancies in Definition 2.12 and Theorem 3.12(i),(v) documented in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2308_06297/`: Root export module re-exporting all submodules below.
- `Papers/arxiv_2308_06297/Defs.lean`: Core definitions (`SetCardClass`, `cardClass`, `realFuncSpace`, `contFuncSpace`, `diffFuncSpace`, `continuitySet`, `differentiabilitySet`, `funcBlock`, `ConnectedTo`).
- `Papers/arxiv_2308_06297/Preliminaries.lean`: Section 2 set-theoretic, Cantor-set, cardinality, and Hamel-dimension theorems.
- `Papers/arxiv_2308_06297/SpecialFunctions.lean`: The Big Four (`dirichletFun`, `thomaeFun`, `cantorFun`, `weierstrassFun`) and interval kernels (`triangularFun`, `transformedCosFun`, `repairedTransformedCosFun`).
- `Papers/arxiv_2308_06297/CantorDirichlet.lean`: Periodic-complement Cantor–Dirichlet functions (`cantorTentDirichletFun`, `cantorCosDirichletFun`) and counterexamples to the unamended Definition 2.12 formulas.
- `Papers/arxiv_2308_06297/Partition.lean`: Theorem 3.1 (28-block partition), Corollary 3.2 (block proportions and subspaces), and Remark 3.4.
- `Papers/arxiv_2308_06297/Examples.lean`: Theorem 3.3 (all 28 constructive Table 2 representatives) and Remarks 3.5–3.6.
- `Papers/arxiv_2308_06297/UncountableBlockCardinalities.lean`: Cardinality $2^{\mathfrak{c}}$ for each of the 10 uncountably discontinuous blocks (`i.val < 10`).
- `Papers/arxiv_2308_06297/BlockCardinalities.lean`: Lemma 3.7 (block-union cardinalities) and Theorem 3.8 (full 28-block cardinalities).
- `Papers/arxiv_2308_06297/BigFourConnection.lean`: Remark 3.11, Figure 1 universal sink, Theorem 3.12(i)–(iv), and counterexamples for Theorem 3.12(i) and (v).
- `## Formalization Notes`: Detailed statement discrepancies, counterexamples, and repairs.
- Supporting reusable modules: `PaperLib/Analysis/SpecialFunctions/ThomaeFunction.lean` and `PaperLib/Analysis/SpecialFunctions/WeierstrassFunction.lean`.
