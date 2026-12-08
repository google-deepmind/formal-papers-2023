# On the Lattice of Fuzzy Rough Sets (`arXiv:2309.04280v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three minor statement and diagram discrepancies identified in the compiled LaTeX source (`rough.tex`, `arXiv:2309.04280v1`) of Dávid Gégény and Sándor Radeleczki, *On the lattice of fuzzy rough sets*, together with their repaired Lean 4 formulations and compiling counterexamples.

### 1. Omitted Left-Continuity and Reflexivity Hypotheses in Condition `(ID)`

- **Source location**: `rough.tex:338–346` (Condition `(ID)`) and `rough.tex:544–548` (Section 4).
- **Note**:
  1. In the second disjunct of Condition `(ID)`—where $n$ is an involutive negator, $\oplus$ is the t-conorm $n$-dual to $\odot$, and $x \vartriangleright y = n(x) \oplus y$ is the corresponding $S$-implicator—the preprint does not state that $\odot$ is left-continuous (unlike Condition `(D)` at `rough.tex:330` and the $R$-implicator disjunct of `(ID)` at `rough.tex:338`). Without left-continuity of $\odot$ (equivalently, right-continuity of $\oplus$), the identity $T(a, b \vee c) = T(a, b) \vee T(a, c)$ and the dual identity $n(x) \oplus (y \wedge z) = (n(x) \oplus y) \wedge (n(x) \oplus z)$ can fail, so $\overline{\theta}(\overline{\theta}(f)) = \overline{\theta}(f)$, $\underline{\theta}(\underline{\theta}(g)) = \underline{\theta}(g)$, Proposition 3.2(iii), and Proposition 7.2 do not hold in general.
  2. Line 341 states *"If $\theta$ is $\odot$-transitive, then for any $f, g \in \mathcal{F}(U)$ we have $\overline{\theta}(\overline{\theta}(f)) = \overline{\theta}(f)$ and $\underline{\theta}(\underline{\theta}(g)) = \underline{\theta}(g)$"*, omitting the reflexivity hypothesis $\theta(x, x) = 1$ (so $\theta$ must be a $\odot$-quasiorder, not merely $\odot$-transitive). Without reflexivity, $f \le \overline{\theta}(f)$ and $\underline{\theta}(g) \le g$ can fail, breaking idempotence of both operators.
- **Lean 4 counterexamples and repair** (`Papers/arxiv_2309_04280/ErrataCounterexamples.lean` & `Defs.lean`):
  - `IsConditionID` in `Defs.lean` includes `T.IsLeftContinuous` in both disjuncts and requires `IsTQuasiorder T θ` (reflexive and $T$-transitive) for idempotence (`IsConditionID.fuzzyUpperApprox_idem`, `IsConditionID.fuzzyLowerApprox_idem`).
  - `isLiteralConditionID_drastic` and `not_isConditionID_drastic` show that the drastic t-norm $T_D$ with standard negation $n(x) = 1 - x$ and dual drastic t-conorm $S_D$ satisfies the literal un-strengthened Condition `(ID)` (`IsLiteralConditionID`) but fails `IsConditionID`.
  - `exists_literalConditionID_not_idem`, `exists_literalConditionID_prop1_iii_counterexample`, and `exists_literalConditionID_completesubl_counterexample` construct concrete similarity spaces over `(T_D, S_D)` violating idempotence of $\overline{\theta}$ and $\underline{\theta}$, Proposition 3.2(iii), and Proposition 7.2.
  - `exists_conditionID_nonreflexive_not_idem` constructs a symmetric, `TNorm.product`-transitive (`IsTTransitive TNorm.product θ`), non-reflexive relation on `Unit` over the product t-norm `TNorm.product` and its residuum `TNorm.product.resid` (which satisfy `IsConditionID`) for which both $\overline{\theta}_T(\overline{\theta}_T(f)) \ne \overline{\theta}_T(f)$ and $\underline{\theta}_J(\underline{\theta}_J(g)) \ne \underline{\theta}_J(g)$ fail.

### 2. Isolated Equivalence Class $\{d\}$ in Figure 2 of Example 4.9

- **Source location**: `rough.tex:956–958, 965–967, 1005, 1017` (Figure 2) and `rough.tex:1036` (Example 4.9).
- **Note**: In Example 4.9 over $U = \{a, b, c, d, e, f\}$, Table 1 gives $F(d) = G(d) = 0.5$, while Figure 1 gives $\theta(d, y) = 0.25$ and $1 - \theta(d, y) = 0.75$ for all $y \in \{a, b, c\}$. By Proposition 3.2(v) (`rough.tex:405–408`),
  $$(d, y) \in R(F) \iff F(d) \le \theta(d, y) \quad\text{and}\quad (d, y) \in \varrho(G) \iff 1 - \theta(d, y) \le G(d).$$
  Since $F(d) = 0.5 > 0.25 = \theta(d, y)$ and $G(d) = 0.5 < 0.75 = 1 - \theta(d, y)$ for $y \in \{a, b, c\}$, no directed edge leaves $d$ toward $\{a, b, c\}$ in either $\varrho(G)$ or $R(F)$. Consequently, in the factor posets $U / \varepsilon(G)$ and $U / E(F)$, the singleton classes $\mathcal{E}_3 = \{d\}$ and $E_3 = \{d\}$ are isolated (incomparable to $\mathcal{E}_2 = \{c\}$ and $E_2 = \{c\}$, rather than $\mathcal{E}_3 < \mathcal{E}_2$ and $E_3 < E_2$ as drawn in Figure 2), and the maximal classes are $\mathcal{E}_1 = \{a, b\}$, $\mathcal{E}_3 = \{d\}$, $\mathcal{E}_4 = \{e, f\}$ for $\varepsilon(G)$ and $E_1 = \{a, b\}$, $E_3 = \{d\}$, $E_5 = \{f\}$ for $E(F)$ (whereas `rough.tex:1036` omits $\mathcal{E}_3$ and $E_3$).
- **Lean 4 verification and repair** (`Papers/arxiv_2309_04280/Characterization.lean`):
  - `not_upperQuasiorder_exFactor_three`, `not_upperQuasiorder_exFactor_three_two`, `not_lowerQuasiorder_exFactor_three`, and `not_lowerQuasiorder_exFactor_three_two` prove $(3, y) \notin R(F)$, $(3, y) \notin \varrho(G)$ for $y \in \{0, 1, 2\}$, $E_3 \not\le_{R(F)} E_2$, and $\mathcal{E}_3 \not\le_{\varrho(G)} \mathcal{E}_2$ (with $0 = a, \dots, 5 = f$).
  - `upperFactorLE_exFactor_iff`, `lowerFactorLE_exFactor_iff`, `isMaxUpperClass_exFactor_iff`, and `isMaxLowerClass_exFactor_iff` establish the exact factor-poset orders and maximal classes including $\{3\} = \{d\}$.

### 3. Swapped Example Cross-References in the Conclusions

- **Source location**: `rough.tex:1989, 1997, 1998, 2008` (Conclusions and the non-distributivity example in the Conclusions).
- **Note**: In the Conclusions, the cross-references to Example 7.7 and Example 7.6 are transposed:
  1. Line 1989 cites Example 7.6 as yielding a distributive double Stone lattice, whereas Example 7.7 ($L = \{0, 0.5, 1\}$) is the 14-element distributive lattice.
  2. Lines 1997, 1998, and 2008 state that the non-distributivity example in the Conclusions uses $U, L, \theta$ and $\alpha_1, \alpha_2$ from Example 7.7, whereas the numerical values $0.1, 0.25, 0.75$ and the meet $\alpha_1 \wedge \alpha_2 = ((0.1, 0.1, 0.5), (0.25, 0.25, 0.5))$ in `rough.tex:2008–2058` belong to Example 7.6 ($L = \{0, 0.1, 0.25, 0.5, 0.75, 1\}$).
- **Lean 4 verification** (`Papers/arxiv_2309_04280/LatticeExamples.lean`):
  - `natCard_lFuzzyRoughSets_exDistLattice` and `exDistLattice_distrib` verify that $\mathcal{FR}(U, L)$ in Example 7.7 has 14 elements and is distributive.
  - `exNotDistr_c_mem`, `exNotDistr_meet_lt_c`, `exNotDistr_join₁_eq`, `exNotDistr_join₂_eq`, `exNotDistr_rhs_eq`, and `exNotDistr_not_distrib` verify the non-distributivity computation $(\alpha_1 \wedge \alpha_2) \vee c \ne (\alpha_1 \vee c) \wedge (\alpha_2 \vee c)$ in the approximation space of Example 7.6.

## Source & Attribution

- **Title**: *On the lattice of fuzzy rough sets*
- **Author(s)**: Dávid Gégény, Sándor Radeleczki
- **Copyright**: Copyright © 2023 Dávid Gégény, Sándor Radeleczki (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04280 (`arXiv:2309.04280v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of Dávid Gégény and Sándor Radeleczki's preprint *On the lattice of fuzzy rough sets* (`arXiv:2309.04280v1`, `rough.tex`). All declarations live in `namespace Papers.arxiv_2309_04280` and are proved unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatic pillars or open-conjecture assumptions.

Reusable background definitions and properties of Radzikowska–Kerre fuzzy lower and upper approximation operators ($\underline{\theta}_J(f)(x) = \bigwedge_{y \in U} J(\theta(x, y), f(y))$ and $\overline{\theta}_T(f)(x) = \bigvee_{y \in U} T(\theta(x, y), f(y))$) on `unitInterval` ($[0, 1]$) are formalized in `PaperLib.Logic.ManyValued.FuzzyRoughSet` and imported across the paper modules.

Three minor statement/diagram discrepancies in `arXiv:2309.04280v1`—the omitted left-continuity and reflexivity assumptions in Condition `(ID)`, an extra edge involving vertex $d$ in Figure 2 of Example 4.9, and swapped example cross-references in the Conclusions—are documented with compiling Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Map

| File | Paper Sections & Results (`rough.tex`) |
|:--- |:--- |
| `Papers/arxiv_2309_04280/` | Umbrella module re-exporting all formalization submodules. |
| `Papers/arxiv_2309_04280/Defs.lean` | §§2–4 definitions: Conditions `(D)`, `(ID)`, `(C)`; finite-range preservation (Lemma 2.2); induced crisp quasiorders $R(F)$ and $\varrho(G)$ (Definition 3.1, Proposition 3.2, Corollary 3.3, Proposition 3.4); factor-set equivalences and partial orders. |
| `Papers/arxiv_2309_04280/EquivalenceClasses.lean` | §4 factor-poset structure: equivalence classes, comparison of $R(F)$ and $\varrho(G)$, and maximal equivalence classes (Lemma 4.1, Corollary 4.2, Proposition 4.3, Corollary 4.4, Propositions 4.5–4.6, Corollaries 4.7–4.8). |
| `Papers/arxiv_2309_04280/ErrataCounterexamples.lean` | §2 & §4 formalization notes: compiling counterexamples showing that Condition `(ID)` as literally stated requires left-continuity of $\odot$ in the $S$-implicator disjunct and reflexivity of $\theta$ (Propositions 3.2 and 7.2). |
| `Papers/arxiv_2309_04280/MaximalClasses.lean` | §6 maximal equivalence classes: characterization of maximal $E(F)$ and $\varepsilon(G)$ classes under Condition `(C)`, outer quasiorder relations, and singleton maximal classes (Proposition 6.1, Lemma 6.2, Corollary 6.3, Proposition 6.4). |
| `Papers/arxiv_2309_04280/Characterization.lean` | §5 & §4.9: characterization of fuzzy rough sets `(G, F) ∈ FR(U, θ)` (Theorem 5.1), Kleene–Dienes Condition `(C)` verification, and full formalization of Example 4.9 (Figures 1–2, Table 1, including `Fix(θ_) ≠ Fix(θ¯)` and the isolated class `{d}`). |
| `Papers/arxiv_2309_04280/FuzzyRoughLattice.lean` | §7 lattice theory: self-duality of `FR(U, θ)`, $L$-valued approximation operators, complete sublattices of fixed points (Remark 7.1, Proposition 7.2, Corollary 7.3), complete-lattice and lattice theorems for `FR(U, L)` and `H` (Theorem 7.4), and componentwise meet/join criteria (Remark 7.5). |
| `Papers/arxiv_2309_04280/LatticeExamples.lean` | §7.6, §7.7 & Conclusions: non-membership of componentwise meet and exact meet calculation in Example 7.6 (Figures 3–4, Table 2), 14-element distributive lattice in Example 7.7 (Figures 5–6), and the non-distributivity witness in the Conclusions. |
