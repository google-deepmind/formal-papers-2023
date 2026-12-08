# Contractibility of the Solution Sets for Set Optimization Problems (`arXiv:2311.15185v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Bin Chen and Yu Han,
"Contractibility of the solution sets for set optimization problems" (`arXiv:2311.15185v1`,
https://arxiv.org/abs/2311.15185) under standard Lean axioms. All main contractibility and
arcwise-connectedness theorems of `arXiv:2311.15185v1` (Theorem 3.1 , Theorem 4.1
, Theorem 5.1 , Theorem 5.2 , and Theorem 6.1
) hold without modification to their hypotheses or conclusions.

---

### 1. Sign of the Scalarizing Direction in Definition 3.1 (`arXiv:2311.15185v1`, Section 3, lines 311–316)

- **Source location**: `main.tex`, Section 3, Definition 3.1
  (lines 311–313) and the set-indexed definition immediately following (lines 315–316) in
  `arXiv:2311.15185v1`.
- **Note**: Definition 3.1 writes
  $$\phi_{e,a}(y) = \min \{ t \in \mathbb{R} : y \in t e + a + C \}$$
  and line 316 writes
  $$\phi_{e,A}(y) = \inf \{ t \in \mathbb{R} : y \in t e + A + C \}$$
  for $e \in \mathrm{int}\, C$, omitting the minus sign in front of $t e$ from the cited definitions
  of Göpfert, Riahi, Tammer, and Zălinescu (*Variational Methods in Partially Ordered Spaces*,
  Springer, 2003) and Hernández and Rodríguez-Marín (*J. Math. Anal. Appl.* 325 (2007), 1–18,
  Definitions 2.2 and 3.1), where the condition is $y \in -t e + a + C$ (equivalently
  $t e + y \in a + C$) and $y \in -t e + A + C$ (equivalently $t e + y \in A + C$). With $+t e$, if
  $y \in t_0 e + a + C$ and $s > 0$, then $y = (t_0 - s) e + a + (c + s e) \in (t_0 - s) e + a + C$
  because $s e \in C$, so the set $\{ t \in \mathbb{R} : y \in t e + a + C \}$ is unbounded below,
  admits no minimum in $\mathbb{R}$, and has extended-real infimum $-\infty$ for every nonempty
  $A \subseteq Y$; this contradicts strict monotonicity in Lemma 3.1(iv) and
  strict inequality in Lemma 3.2.
- **Compiling Lean counterexample on genuine carriers**
  (`Papers/arxiv_2311_15185/LowerContractibility.lean`):
  On the Banach space $Y = \mathbb{R}$ equipped with the regular closed pointed cone
  $C = [0, \infty)$ (`Papers.arxiv_2311_15185.lNonnegRayCone`, verified regular via
  `Papers.arxiv_2311_15185.isRegular_lNonnegRayCone`) and interior direction $e = 1 \in \mathrm{int}\, C$
  (`Papers.arxiv_2311_15185.one_mem_interior_lNonnegRayCone`):
  - `Papers.arxiv_2311_15185.not_exists_isLeast_literalLPointSet`: for every $a, y \in \mathbb{R}$, the literal
    set $\{ t \in \mathbb{R} \mid y \in t e + \{a\} + C \}$ admits no least element.
  - `Papers.arxiv_2311_15185.literalLSetScalarize_eq_bot` and
    `Papers.arxiv_2311_15185.not_strictMono_literalLSetScalarize`: for every nonempty $A \subseteq \mathbb{R}$
    and $y \in \mathbb{R}$, the extended-real infimum equals $\perp = -\infty$, so strict
    monotonicity between $A_1 = \{0\}$ and $A_2 = \{1\}$ ($1 - 0 \in \mathrm{int}\, C$) fails.
- **Formalized statement**: `Papers.arxiv_2311_15185.lPointScalarize` and `Papers.arxiv_2311_15185.lSetScalarize` use the
  standard $-t e$ sign ($y \in \{-t \cdot e\} + \{a\} + C$ and $y \in \{-r \cdot e\} + A + C$). Under
  this definition, minimum attainment (`Papers.arxiv_2311_15185.isLeast_lPointScalarize`), all four parts of
  Lemma 3.1, Lemma 3.2, Lemma 3.3, and
  Theorem 3.1 hold in full generality.

---

### 2. Nonzero Dual Functional and Existence Hypotheses in Lemma 5.3 (`arXiv:2311.15185v1`, Section 5, , lines 589–591)

- **Source location**: `main.tex`, Section 5, Lemma 5.3
  (, lines 589–591) in `arXiv:2311.15185v1`.
- **Note**: Lemma 5.3 states that for $f \in C^*$, if $F$ is strictly quasi $p$-$C$-convexlike
  on $K$, then the scalarized solution set
  $$Q(f) = \left\{ x \in K : \sup_{a \in F(x)} f(a) \le \inf_{\beta \in F(y)_C} f(\beta), \; \forall y \in K \right\}$$
  is a singleton. Two edge cases prevent $Q(f)$ from being a singleton under those hypotheses alone:
  1. The dual cone $C^*$ contains the zero functional $f = 0$, for which $Q(0) = K$ (not a singleton
     whenever $K$ has at least two elements; note line 572 defines $Q(f)$ on the dual base
     $B_e^* \subseteq C^* \setminus \{0\}$).
  2. Even for $f \in B_e^*$ (so $f \ne 0$) on a nonempty compact convex set $K$ with nonempty
     compact $-C$-convex values, strict quasi $p$-$C$-convexlikeness guarantees that $Q(f)$ has *at
     most* one element (as in Han and Zhang, *Optimization*, 2022, `[Han2022]`), whereas nonemptiness
     of $Q(f)$ additionally requires compactness of $K$ together with $-C$-lower semicontinuity and
     nonempty $-C$-bounded values of $F$ (hypotheses that are present in Theorem 5.1 
     and Theorem 5.2 ).
- **Compiling Lean counterexamples on genuine carriers**
  (`Papers/arxiv_2311_15185/ParametricScalarization.lean`):
  On $X = \mathbb{R}$, $Y = \mathbb{R}$, $C = [0, \infty)$ (`Papers.arxiv_2311_15185.pNonnegRayCone`,
  `Papers.arxiv_2311_15185.isRegular_pNonnegRayCone`), and $K = [0, 1]$:
  - `Papers.arxiv_2311_15185.pScalarSolSet_zero_eq_Icc_counterexample` and
    `Papers.arxiv_2311_15185.not_exists_eq_singleton_pScalarSolSet_zero`: for $F(x) = \{x\}$ (which is
    $-C$-lower semicontinuous and strictly $p$-$C$-convexlike on $K$ with nonempty compact
    $-C$-convex values) and $f = 0 \in C^*$, $Q(0) = [0, 1]$, which is not a singleton.
  - `Papers.arxiv_2311_15185.pScalarSolSet_discontinuous_eq_empty_counterexample` and
    `Papers.arxiv_2311_15185.not_exists_eq_singleton_pScalarSolSet_discontinuous`: for $e = 1 \in \mathrm{int}\, C$,
    $f = \mathrm{id}_{\mathbb{R}} \in B_1^*$, and $F(0) = \{1\}$, $F(x) = \{x\}$ ($x \ne 0$)
    (strictly $p$-$C$-convexlike and strictly quasi $p$-$C$-convexlike on $K = [0, 1]$ with nonempty
    compact $-C$-convex values), $Q(f) = \emptyset$, which is not a singleton.
- **Formalized statement**:
  - `Papers.arxiv_2311_15185.subsingleton_pScalarSolSet`: for every $f \in C^*$ with $f \ne 0$, strict quasi
    $p$-$C$-convexlikeness of $F$ on $K$ implies that $Q(f)$ is at most a singleton
    (`Set.Subsingleton`).
  - `Papers.arxiv_2311_15185.existsUnique_mem_pScalarSolSet_of_nonempty`: if in addition $Q(f)$ is nonempty,
    then $Q(f)$ contains a unique element.
  - `Papers.arxiv_2311_15185.exists_eq_singleton_pScalarSolSet`: when $K$ is nonempty and compact, $F$ is
    $-C$-lower semicontinuous and strictly quasi $p$-$C$-convexlike on $K$ with nonempty
    $-C$-bounded values, and $f \in C^* \setminus \{0\}$ (in particular for every $f \in B_e^*$),
    $Q(f)$ is a singleton. Theorem 5.1 and Theorem 5.2 assume all
    of these hypotheses and hold verbatim.

## Source & Attribution

- **Title**: Contractibility of the solution sets for set optimization problems
- **Authors**: Bin Chen, Yu Han
- **Copyright**: Copyright © 2023 Bin Chen and Yu Han (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2311.15185 (formalized version: `arXiv:2311.15185v1`, 2023-11-25)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical license deed: https://creativecommons.org/licenses/by/4.0/; full legal code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is licensed under `CC BY 4.0` without warranties of any kind, as set forth in Section 5 of https://creativecommons.org/licenses/by/4.0/legalcode.
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_15185/` and `Papers/arxiv_2311_15185/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2311.15185v1`, translating the paper's definitions, lemmas, propositions, and theorems into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original authors or copyright holders is implied.

---

## Scope & Verification Summary

This directory formalizes **Bin Chen and Yu Han, "Contractibility of the solution sets for set optimization problems"** (`arXiv:2311.15185v1`) in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

- **Axiomatic footprint**: Verified under standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`); zero custom axioms, zero `megatheorem` pillars, and zero unproved conjecture hypotheses are used.
- **Coverage**: Every formalizable definition, remark, proposition, lemma, and theorem across all mathematical sections of `arXiv:2311.15185v1` (Sections 2–6) is formalized on canonical infinite-dimensional topological, metric, and normed vector space carriers (`ProperCone`, `StrongDual`, `WeakDual`, `ContractibleSpace`, `unitInterval`, `EReal`).
- **Statement discrepancies**: Two local discrepancies in intermediate statements (a sign typo $+t e$ vs $-t e$ in Section 3's Definition 3.1, and omitted $f \ne 0$ and existence hypotheses in Section 5's Lemma 5.3 ) are documented in `## Formalization Notes` alongside compiling counterexamples on $[0, \infty) \subseteq \mathbb{R}$ and sharp amended lemmas. All five main theorems of the paper (Theorem 3.1 , Theorem 4.1 , Theorem 5.1 , Theorem 5.2 , and Theorem 6.1 ) hold without modification.

---

## Section-to-Module Mapping

| Paper Section (`arXiv:2311.15185v1`) | Lean Module | Mathematical Contents |
|:--- |:--- |:--- |
| Section 2: Preliminaries | `Papers/arxiv_2311_15185/Preliminaries.lean` | Opposite proper cones (`Papers.arxiv_2311_15185.negCone`), regular-cone interior calculus, $C$-proper/$C$-convex/$C$-closed/$C$-bounded/$C$-compact sets, Banach–Alaoglu weak-star compactness of $B_e^*$ (`isCompact_weakDualBase`), set relations ($\le^h, \le^l, \le^u, \le^p, \ll^l, \ll^u, \ll^p$), arcwise connectedness, contractibility, starshaped sets (`starKernel`, `IsStarshaped`), cone minimal/maximal points via Zorn's lemma, solution sets $E_s(F, K)$ and $W_s(F, K)$ ($s = l, u, p$), generalized cone-convexlikeness, cone-continuity, and Lemmas 2.1–2.5. |
| Section 3: Contractibility of $l$-minimal and $l$-weak minimal solution sets | `Papers/arxiv_2311_15185/LowerContractibility.lean` | Gerstewitz and Hernández–Rodríguez-Marín lower scalarizing functions (`lPointScalarize`, `lSetScalarize`, `lOrderScalarize`, `lObjScalarize`), sublinearity and strict monotonicity, strict quasi-convexlikeness, joint continuity, contractibility of $W_l(F, K)$ and $E_l(F, K)$, and counterexamples for the $+t e$ sign typo. |
| Section 4: Contractibility of $u$-minimal and $u$-weak minimal solution sets | `Papers/arxiv_2311_15185/UpperContractibility.lean` | Han's upper nonlinear scalarizing functions (`uPointScalarize`, `uSetScalarize`, `uOrderScalarize`, `uObjScalarize`), sublevel/closure/frontier characterizations, order monotonicity (–), self-evaluation, joint continuity, strict quasi-convexlikeness, and contractibility of $W_u(F, K)$ and $E_u(F, K)$. |
| Section 5 (Topological engine): Convex-fiber homotopy contraction | `Papers/arxiv_2311_15185/ConvexFiberHomotopy.lean` | Dugundji/Michael metric tent-function approximate-selection homotopy theorem (`exists_contraction_of_convex_fibers`, `contractibleSpace_of_convex_fibers`) establishing contractibility of any metric space admitting a continuous convex-fiber surjection from a nonempty compact convex subset of a real locally convex topological vector space. |
| Section 5: Contractibility of $p$-minimal and $p$-weak minimal solution sets | `Papers/arxiv_2311_15185/ParametricScalarization.lean` | Scalarized solution sets $Q(f)$ (`pScalarSolSet`, `pWeakScalarSolSet`), Hahn–Banach scalarization $W_p(F, K) = \bigcup_{f \in B_e^*} Q(f)$, weak-star upper semicontinuity, uniqueness and singleton attainment ( + counterexamples), $W_p(F, K) = E_p(F, K)$, arcwise connectedness, and contractibility. |
| Section 6: Application to vector optimization & 2D benchmarks | `Papers/arxiv_2311_15185/VectorOptimization.lean` | Efficient and weakly efficient solution sets $E(f, K)$ and $W(f, K)$, singleton reductions, strict quasi $C$-convexlikeness, contractibility of $W(f, K)$ and $E(f, K)$, and multi-criteria 2D benchmarks on `EuclideanSpace ℝ (Fin 2)` (both a box-valued problem whose Pareto set is $[0, 1] \times \{0\}$ across all solution concepts and a non-convex starshaped L-domain problem). |
| Paper umbrella | `Papers/arxiv_2311_15185/` | Public re-export of all six modules above. |

---

## Headline Formalized Theorems

- **Lower solution sets (Theorem 3.1, )**:
  `Papers.arxiv_2311_15185.isContractibleSet_lWeakMinimalSolSet` and `Papers.arxiv_2311_15185.isContractibleSet_lMinimalSolSet`
- **Upper solution sets (Theorem 4.1, )**:
  `Papers.arxiv_2311_15185.isContractibleSet_uWeakMinimalSolSet` and `Papers.arxiv_2311_15185.isContractibleSet_uMinimalSolSet`
- **Parametric $p$-solution sets (Theorems 5.1 & 5.2, , )**:
  `Papers.arxiv_2311_15185.isArcwiseConnectedSet_pWeakMinimalSolSet`, `Papers.arxiv_2311_15185.isArcwiseConnectedSet_pMinimalSolSet`,
  `Papers.arxiv_2311_15185.isContractibleSet_pWeakMinimalSolSet`, and `Papers.arxiv_2311_15185.isContractibleSet_pMinimalSolSet`
- **Vector optimization solution sets (Theorem 6.1, )**:
  `Papers.arxiv_2311_15185.isContractibleSet_vecWeakEfficientSolSet` and `Papers.arxiv_2311_15185.isContractibleSet_vecEfficientSolSet`
