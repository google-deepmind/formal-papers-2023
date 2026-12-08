# Dual Schubert polynomials via a Cauchy identity (`arXiv:2311.18099`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zachary Hamaker, *Dual Schubert polynomials via a Cauchy identity* (`arXiv:2311.18099v1`), verified in `namespace Papers.arxiv_2311_18099` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). All compiled definitions, lemmas, propositions, theorems, corollaries, and mathematical remarks in `DualSchubNote.tex` are formalized; four minor discrepancies in the source preprint are documented with verified counterexamples and adjusted statements in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Dual Schubert polynomials via a Cauchy identity*
- **Author(s)**: Zachary Hamaker
- **Copyright**: Copyright © 2023 Zachary Hamaker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18099v1 (`arXiv:2311.18099v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conventions

- **0-based indexing**: Permutations $S_\infty$ (`Combinatorics.DoubleSchubert.SymmInf`) act on $\mathbb{N}_0 = \{0, 1, 2, \dots\}$ and polynomial variables are indexed by $x_0, x_1, \dots$ (`MvPolynomial ℕ A`), shifting the paper's 1-based convention $\mathbb{P} = \{1, 2, \dots\}$ by $-1$: $s_k = (k, k + 1)$, $\mathfrak{S}_{s_k} = \sum_{r=0}^k x_r$, $k$-Bruhat cover $a \le k < b$, and $X_i = x_i - x_{i+1}$.

## Module Overview

- [`Papers/arxiv_2311_18099/`](Papers/arxiv_2311_18099/): top-level umbrella module re-exporting all 12 formalization modules.
- [`SchubertBasics.lean`](Papers/arxiv_2311_18099/SchubertBasics.lean): constant terms, divided-difference uniqueness, homogeneity of $\mathfrak{S}_w$, Littlewood–Richardson coefficients `lrCoeff`, and finite dual support of monomials.
- [`BruhatMonk.lean`](Papers/arxiv_2311_18099/BruhatMonk.lean): Bruhat covers, Bruhat order, $k$-Bruhat covers, edge weights `muEdge`, Monk's formula (`monk_formula`), and iterated Monk expansions (`iterated_monk_formula`).
- [`CauchyKernel.lean`](Papers/arxiv_2311_18099/CauchyKernel.lean): bivariate embeddings `inX`/`inY`, formal Cauchy kernel $\exp(\sum x_i y_i)$, and locally finite bivariate power series sums `cauchyProdSeries`.
- [`CauchyIdentity.lean`](Papers/arxiv_2311_18099/CauchyIdentity.lean): differential inner product (`eq_inner_product`), Cauchy identity (`cauchy_identity_iff`, `cauchy_identity_of_fischer_dual`), and truncation-hypothesis counterexample (`not_linearIndependent_proj_schubertPoly`).
- [`NilCoxeter.lean`](Papers/arxiv_2311_18099/NilCoxeter.lean): reduced words `IsReducedWord` and Fomin–Stanley NilCoxeter Yang–Baxter expansion (`schubertPoly_eq_sum_ncList_sublists`).
- [`ReducedCompatible.lean`](Papers/arxiv_2311_18099/ReducedCompatible.lean): Billey–Jockusch–Stanley formula (`bjs_formula`), reversed-inequality counterexample (`bjs_lt_counterexample`), `MonkBijection`, `fiberMonkBijection`, and `BoundedBiword`.
- [`BruhatChains.lean`](Papers/arxiv_2311_18099/BruhatChains.lean): `BruhatChain`, `LabeledChain`, chain enumeration (`card_labeledChain_eq_labeledChainCount`), `skewDualSchubert`, and Hamaker's labeled-chain formula (`skewDualSchubert_eq_labeledChain_sum`).
- [`DualSchubert.lean`](Papers/arxiv_2311_18099/DualSchubert.lean): `IsDualSchubert`, `dualSchubert`, iterated Monk insertion (`iteratedMonkBijection`), and combinatorial proof of Postnikov–Stanley's theorem (`dualSchubert_eq_skewDualSchubert_one`).
- [`ChainSymmetries.lean`](Papers/arxiv_2311_18099/ChainSymmetries.lean): label-permutation invariance (`labeledChainCount_perm`, `card_labeledChain_perm`), skew adjointness (`fischerBilin_schubertPoly_skewDualSchubert`), skew LR expansion (`skewDualSchubert_eq_sum_lrCoeff`), labeled chain symmetry (`labeledChainCount_eq_sum_lrCoeff`), and unlabeled-chain counterexample & multiplicity-weighted adjustment (`unlabeled_chain_symmetry_counterexample`, `sum_labelMult_bruhatChain_eq_sum_lrCoeff`).
- [`IncreasingChains.lean`](Papers/arxiv_2311_18099/IncreasingChains.lean): label content `listContent`, $\prec$-increasing chains `IsOrdIncreasing`, multinomial orbit counting (`card_perm_mul_multiFactorial`), and exact $\prec$-increasing chain expansion (`skewDualSchubert_eq_sum_increasing`, `skewDualSchubert_eq_sum_increasing_lrCoeff`).
- [`OverlineErratum.lean`](Papers/arxiv_2311_18099/OverlineErratum.lean): overline transform `overlineX`, outer LR identity (`overlineX_skewDualSchubert_eq_sum_lrCoeff`), overline-transform counterexample (`overlineX_skewDualSchubert_counterexample`), $X$-basis isomorphism (`xDiffAlgEquiv`), and $X$-basis identity (`clearAlphaFactXDiff_skewDualSchubert_eq_sum_increasing`).
- [`KChains.lean`](Papers/arxiv_2311_18099/KChains.lean): Bergeron–Sottile constant $k$-chain symmetry (`labeledChainCount_replicate_eq_sum_lrCoeff`), Grassmannian property of $k$-chains from `1` (`kChain_from_one_eq_grassmannianPerm`), Grassmannian Schubert = Schur (`schubertPoly_grassmannianPerm_eq_diagramSchurPoly`), and $k$-chain Schur product identities.

## Source-to-Lean Correspondence

| Source Reference (`DualSchubNote.tex`) | Lean Declaration(s) | Status |
| :--- | :--- | :--- |
| §1: $S_\infty$, $\mathfrak{S}_w$ basis, LR coefficients $c_{uv}^w$ | `SymmInf`, `schubertPoly`, `schubertPolyBasis`, `lrCoeff`, `schubertPoly_mul_eq_sum` | Proved (`SchubertBasics.lean`) |
| §1, Equation (1.1) | `eq_inner_product` | Proved (`CauchyIdentity.lean`) |
| §1, Theorem 1.1 & Equation (1.2) | `cauchy_identity_iff`, `cauchy_identity_of_fischer_dual`, `not_linearIndependent_proj_schubertPoly` | Adjusted (Note 1, [Formalization Notes](#formalization-notes)) |
| §1, Equation (1.3) | `IsDualSchubert`, `dualSchubert`, `isDualSchubert_dualSchubert` | Proved (`DualSchubert.lean`) |
| §1, Equation (1.4) | `muEdge`, `skewDualSchubert` | Proved (`BruhatMonk.lean`, `BruhatChains.lean`) |
| §1 & §3, Theorem 1.2 | `isDualSchubert_skewDualSchubert_one`, `dualSchubert_eq_skewDualSchubert_one` | Proved (`DualSchubert.lean`) |
| §2.1: reduced words, Bruhat & $k$-Bruhat covers, chains | `IsReducedWord`, `BruhatCover`, `KBruhatCover`, `BruhatChain`, `LabeledChain` | Proved (`NilCoxeter.lean`, `BruhatMonk.lean`, `BruhatChains.lean`) |
| §2.2, Equation (2.1) | `RCSeq`, `bjsPoly`, `bjs_formula`, `bjs_lt_counterexample` | Adjusted (Note 2, [Formalization Notes](#formalization-notes)) |
| §2.2, Theorem 2.1 (Monk's formula) | `monk_formula` | Proved (`BruhatMonk.lean`) |
| §2.2: bijective Monk maps | `MonkBijection`, `fiberMonkBijection` | Proved (`ReducedCompatible.lean`) |
| §2.3: $X_i = x_i - x_{i+1}$, $\mu(u \to v) = \sum_{a \le d < b} X_d$ | `xDiff`, `muEdge_eq_sum_Ico` | Proved (`BruhatChains.lean`, `BruhatMonk.lean`) |
| §2.3, Proposition 2.2 | `skewDualSchubert_eq_labeledChain_sum` | Proved (`BruhatChains.lean`) |
| §2.3: skew adjointness of $\mathfrak{D}_{u,w}$ | `fischerBilin_mul_schubertPoly_skewDualSchubert`, `fischerBilin_schubertPoly_skewDualSchubert` | Proved (`ChainSymmetries.lean`) |
| §2.3, Equation (2.2) | `skewDualSchubert_eq_sum_lrCoeff` | Proved (`ChainSymmetries.lean`) |
| §2.3, Corollary 2.3 | `labeledChainCount_eq_sum_lrCoeff`, `card_labeledChain_eq_sum_lrCoeff`, `sum_labelMult_bruhatChain_eq_sum_lrCoeff`, `unlabeled_chain_symmetry_counterexample` | Labeled proved; unlabeled adjusted (Note 3, [Formalization Notes](#formalization-notes)) |
| §3: bounded biwords & $\exp(\sum x_i y_i)$ | `BoundedBiword`, `cauchyKernel_eq_cauchyProdSeries_of_monkBijection` | Proved (`ReducedCompatible.lean`, `DualSchubert.lean`) |
| §3, Remark 3.1 | `iteratedMonkBijection`, `fiberIteratedMonkBijection` | Proved (`DualSchubert.lean`) |
| §3, Equation (3.1) | `iterated_monk_formula` | Proved (`BruhatMonk.lean`) |
| §3, Corollary 3.2 | `labeledChainCount_perm`, `card_labeledChain_perm` | Proved (`ChainSymmetries.lean`) |
| §3, Corollary 3.3 | `IsOrdIncreasing`, `listContent`, `skewDualSchubert_eq_sum_increasing`, `overlineX_skewDualSchubert_eq_sum_lrCoeff`, `clearAlphaFactXDiff_skewDualSchubert_eq_sum_increasing`, `overlineX_skewDualSchubert_counterexample` | Adjusted (Note 4, [Formalization Notes](#formalization-notes)) |
| §3, Remark 3.4 ($k$-chains) | `labeledChainCount_replicate_eq_sum_lrCoeff`, `kChain_from_one_eq_grassmannianPerm`, `schubertPoly_grassmannianPerm_eq_diagramSchurPoly`, `kChain_from_one_schubertPoly_isSymmetric`, `pow_sum_X_mul_schubertPoly_eq_sum_kChain`, `schubertPoly_mul_diagramSchurPoly_eq_sum_lrCoeff` | Proved (`KChains.lean`) |

## Verification Scope

All modules in `Papers.arxiv_2311_18099` are `sorry`-free and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no custom axioms. Uncompiled draft sections commented out in `DualSchubNote.tex` (`L422–509`) are out of scope.

## Formalization Notes

All observations below concern compiled statements in `DualSchubNote.tex` (`arXiv:2311.18099v1`, Zachary Hamaker, *Dual Schubert polynomials via a Cauchy identity*). Each note documents a minor discrepancy under the paper's standing conventions together with a verified counterexample and an adjusted statement in `namespace Papers.arxiv_2311_18099`.

### 1. Finite-Variable Truncation Basis Hypothesis in the Cauchy Identity (Theorem 1.1)

- **Compiled statement**: Theorem 1.1 assumes that $\{f_w\}, \{g_w\} \subseteq \mathbb{C}[x_1, x_2, \dots]$ are homogeneous families such that $\{P_n(f_w)\} \setminus \{0\}$ and $\{P_n(g_w)\} \setminus \{0\}$ are bases of $\mathbb{C}[x_1, \dots, x_n]$ for every $n$, where $P_n : \mathbb{C}[x_1, x_2, \dots] \to \mathbb{C}[x_1, \dots, x_n]$ is the projection setting $x_i = 0$ for $i > n$, with a footnote remarking that the families considered in the paper restrict to bases of $\mathbb{C}[x_1, \dots, x_n]$ for every $n$.
- **Discrepancy**: Rather than invalidating the abstract implication of Theorem 1.1, the truncation-basis hypothesis does not apply to Schubert polynomials $f_w = \mathfrak{S}_w$ (contrary to the footnote's claim): already at $n = 2$ (0-indexed variables $x_0, x_1$), distinct permutations yield both collisions and linear dependencies in $\mathbb{Q}[x_0, x_1]$:
  1. $P_2(\mathfrak{S}_{s_1}) = x_0 + x_1 = P_2(\mathfrak{S}_{s_2})$, so distinct permutations have identical nonzero projections;
  2. $P_2(\mathfrak{S}_{s_1 s_0}) = x_0^2$, $P_2(\mathfrak{S}_{s_0 s_1}) = x_0 x_1$, and $P_2(\mathfrak{S}_{s_0 s_2}) = x_0^2 + x_0 x_1$ are three distinct nonzero elements whose linear combination with coefficients $(1, 1, -1)$ vanishes.
- **Counterexample**: [`Papers.arxiv_2311_18099.not_linearIndependent_proj_schubertPoly`](Papers/arxiv_2311_18099/CauchyIdentity.lean) establishes both `truncProj ℚ 2 (schubertPoly ℚ (simpleReflection 1)) = truncProj ℚ 2 (schubertPoly ℚ (simpleReflection 2))` and the existence of a 3-element set of distinct nonzero degree-2 projections $P_2(\mathfrak{S}_w)$ that fails `LinearIndependent ℚ`.
- **Formalized statement**: [`Papers.arxiv_2311_18099.cauchy_identity_iff`](Papers/arxiv_2311_18099/CauchyIdentity.lean) and [`Papers.arxiv_2311_18099.cauchy_identity_of_fischer_dual`](Papers/arxiv_2311_18099/CauchyIdentity.lean) replace the finite-truncation basis hypothesis with a `Module.Basis` for $\{f_w\}$ and finite coefficient support for $\{g_w\}$ (dropping the homogeneity hypothesis as well, since it is not needed for the proof, and deriving finite coefficient support automatically in the forward direction in `cauchy_identity_of_fischer_dual`). These hypotheses hold directly for $\{\mathfrak{S}_w\}$ (`schubertPolyBasis`) and $\{\mathfrak{D}_{1,w}\}$ (`finite_support_skewDualSchubert_one`).

### 2. Reversed Tie Inequality in the Billey–Jockusch–Stanley Compatibility Condition (Equation (2.1))

- **Compiled statement**: Following Equation (2.1), the compatibility condition for a biword $\binom{i_1 \dots i_p}{a_1 \dots a_p}$ is written as: "$i_j \le a_j$ for all $j$ and $i_k = i_{k+1}$ only if $a_k < a_{k+1}$."
- **Discrepancy**: In the standard Billey–Jockusch–Stanley formula $\mathfrak{S}_w = \sum_{(a, i) \in \mathrm{RC}(w)} x_i$, ties $i_k = i_{k+1}$ require $a_{k+1} < a_k$ (decreasing reduced-word letters on weak plateaus), not $a_k < a_{k+1}$. Reversing the inequality produces different polynomials already in length $2$: at $w_1 = s_1 s_0$, the reversed condition leaves `RCSeqLt` empty and evaluates to $0 \neq x_0^2 = \mathfrak{S}_{s_1 s_0}$; at $w_2 = s_0 s_1$, it evaluates to $x_0^2 + x_0 x_1 \neq x_0 x_1 = \mathfrak{S}_{s_0 s_1}$.
- **Counterexample**: [`Papers.arxiv_2311_18099.bjs_lt_counterexample`](Papers/arxiv_2311_18099/ReducedCompatible.lean) defines `RCSeqLt` and `bjsPolyLt` using the literal condition $a_k < a_{k+1}$ and proves `bjsPolyLt ℚ (simpleReflection 1 * simpleReflection 0) ≠ schubertPoly ℚ (simpleReflection 1 * simpleReflection 0)` and `bjsPolyLt ℚ (simpleReflection 0 * simpleReflection 1) ≠ schubertPoly ℚ (simpleReflection 0 * simpleReflection 1)`.
- **Formalized statement**: [`Papers.arxiv_2311_18099.RCSeq`](Papers/arxiv_2311_18099/ReducedCompatible.lean) uses `word[k + 1] < word[k]`, and [`Papers.arxiv_2311_18099.bjs_formula`](Papers/arxiv_2311_18099/ReducedCompatible.lean) proves $\mathfrak{S}_w = \sum_{r \in \mathrm{RC}(w)} x^{\mathrm{wt}(r)}$ for every $w \in S_\infty$.

### 3. Unlabeled Bruhat Chain Symmetry (Corollary 2.3)

- **Compiled statement**: Corollary 2.3 states: "$|\mathcal{C}_{\mathbf{d}}(u, w)| = \sum_v c_{uv}^w |\mathcal{C}_{\mathbf{d}}(1, v)|$, which refines $|\mathcal{C}(u, w)| = \sum_v c_{uv}^w |\mathcal{C}(1, v)|$."
- **Discrepancy**: Summing the labeled identity over all label tuples $\mathbf{d}$ counts each unlabeled Bruhat chain $C = (v_0 \to v_1 \to \dots \to v_p)$ with weight $\prod_{i=1}^p (b_i - a_i)$ where $v_i = v_{i-1}(a_i, b_i)$ ($a_i < b_i$), rather than weight $1$. Consequently the labeled identity holds verbatim, whereas the unweighted unlabeled identity does not hold in general. At $u = s_0$ and $w = s_1 s_0 = s_0(0, 2)$, there is only $1$ unlabeled Bruhat chain $s_0 \to s_1 s_0$ (with label multiplicity $2 - 0 = 2$), while $c_{s_0, s_0}^{s_1 s_0} = c_{s_0, s_1}^{s_1 s_0} = 1$ gives $\sum_v c_{s_0, v}^{s_1 s_0} |\mathcal{C}(1, v)| = 1 + 1 = 2$.
- **Counterexample**: [`Papers.arxiv_2311_18099.unlabeled_chain_symmetry_counterexample`](Papers/arxiv_2311_18099/ChainSymmetries.lean) proves `Fintype.card (BruhatChain u w) = 1` and `∑ v, lrCoeff ℤ u v w * Fintype.card (BruhatChain 1 v) = 2` for $u = s_0$, $w = s_1 s_0$.
- **Formalized statement**: [`Papers.arxiv_2311_18099.labeledChainCount_eq_sum_lrCoeff`](Papers/arxiv_2311_18099/ChainSymmetries.lean) and [`Papers.arxiv_2311_18099.card_labeledChain_eq_sum_lrCoeff`](Papers/arxiv_2311_18099/ChainSymmetries.lean) establish the labeled identity, while [`Papers.arxiv_2311_18099.sum_labelMult_bruhatChain_eq_sum_lrCoeff`](Papers/arxiv_2311_18099/ChainSymmetries.lean) proves the edge-multiplicity identity
  $\sum_{C \in \mathcal{C}(u, w)} \mathrm{labelMult}(C) = \sum_v c_{uv}^w \sum_{C \in \mathcal{C}(1, v)} \mathrm{labelMult}(C)$.

### 4. Overline Transform vs. $X$-Basis Scaling in $\prec$-Increasing Chains (Corollary 3.3)

- **Compiled statement**: Immediately before Corollary 3.3, the paper defines the linear map $\overline{x^\alpha} = \frac{p!}{\alpha!} x^\alpha$ (in the $x$-monomial basis) and states Corollary 3.3 as:
  $\overline{\mathfrak{D}_{u,w}} = \frac{1}{\alpha!} \sum_{C : u \xrightarrow{\mathbf{d}} w \in \mathcal{C}_\prec(u,w)} X_{d_1} \dots X_{d_p} = \sum_v c_{uv}^w \overline{\mathfrak{D}_v}$.
- **Discrepancy**: Two conventions conflict in the middle expression: (i) the factor $\alpha(\mathbf{d})!$ depends on the label content of each chain $C$ and cannot sit outside the sum as a constant $1/\alpha!$; and (ii) $\overline{\;\cdot\;}$ acts on $x$-monomials $x^\alpha$ rather than on the $X$-basis $X^\alpha = \prod_i (x_i - x_{i+1})^{\alpha_i}$. Already at $u = 1$, $w = s_0 s_1$, and $<$, $\overline{\mathfrak{D}_{1, s_0 s_1}}$ has $x_0 x_1$-coefficient $2$ and $x_1^2$-coefficient $-1/2$, differing from all three candidate literal readings of the middle term: (1) $\sum_{C \in \mathcal{C}_<(1,w)} \frac{1}{\alpha(C)!} \prod X_{d_i}$ (differs at $x_0 x_1$), (2) $\sum_{C \in \mathcal{C}_<(1,w)} \prod X_{d_i}$ (differs at $x_0 x_1$ and $x_1^2$), and (3) $\sum_{C \in \mathcal{C}_<(1,w)} \frac{p!}{\alpha(C)!} \prod X_{d_i}$ (differs at $x_1^2$).
- **Counterexample**: [`Papers.arxiv_2311_18099.overlineX_skewDualSchubert_counterexample`](Papers/arxiv_2311_18099/OverlineErratum.lean) proves that `overlineX ℚ (skewDualSchubert ℚ 1 (simpleReflection 0 * simpleReflection 1))` differs from all three candidate middle sums above.
- **Formalized statements**: Two complementary exact forms are proved:
  - Without $\overline{\;\cdot\;}$: [`Papers.arxiv_2311_18099.skewDualSchubert_eq_sum_increasing`](Papers/arxiv_2311_18099/IncreasingChains.lean) and [`Papers.arxiv_2311_18099.skewDualSchubert_eq_sum_increasing_lrCoeff`](Papers/arxiv_2311_18099/IncreasingChains.lean) prove $\mathfrak{D}_{u,w} = \sum_{C \in \mathcal{C}_\prec(u,w)} \frac{1}{\alpha(C)!} \prod X_{d_i} = \sum_v c_{uv}^w \mathfrak{D}_{1,v}$.
  - In the $X$-basis via `xDiffAlgEquiv`: [`Papers.arxiv_2311_18099.clearAlphaFactXDiff_skewDualSchubert_eq_sum_increasing`](Papers/arxiv_2311_18099/OverlineErratum.lean) clears each $X$-coordinate factorial $\alpha!$ (`clearAlphaFactXDiff`), proving `clearAlphaFactXDiff ℚ (skewDualSchubert ℚ u w) = ∑ C ∈ incLabeledChains, ∏ X_{d_i} = ∑ v, c_{uv}^w • clearAlphaFactXDiff ℚ (skewDualSchubert ℚ 1 v)` (matching the intended $\prod X_{d_i}$ sum directly up to the outer $p!$ normalization or equivalently scaling the $X$-basis rather than the $x$-basis). Meanwhile [`Papers.arxiv_2311_18099.overlineX_skewDualSchubert_eq_sum_lrCoeff`](Papers/arxiv_2311_18099/OverlineErratum.lean) verifies the outer identity $\overline{\mathfrak{D}_{u,w}} = \sum_v c_{uv}^w \overline{\mathfrak{D}_{1,v}}$ verbatim.
