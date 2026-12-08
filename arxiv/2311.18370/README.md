# Coderivatives at Infinity of Set-Valued Mappings (`arXiv:2311.18370`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *"Coderivatives at infinity of set-valued mappings"* by Do Sang Kim, Tiến-Sơn Phạm, Nguyen Minh Tung, and Nguyen Van Tuyen.

## Source & Attribution

- **Title**: *Coderivatives at infinity of set-valued mappings*
- **Author(s)**: Do Sang Kim, Tiến-Sơn Phạm, Nguyen Minh Tung, Nguyen Van Tuyen
- **Copyright**: Copyright © 2023 Do Sang Kim, Tiến-Sơn Phạm, Nguyen Minh Tung, Nguyen Van Tuyen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18370 (`arXiv:2311.18370v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers **100%** of the compiled definitions, lemmas, propositions, theorems, remarks, and concrete examples in `main.tex` (`arXiv:2311.18370v1`, 2023-11-30), built on canonical `Mathlib`, `TauCeti`, and `PaperLib` variational analysis carriers strictly inside `namespace Papers.arxiv_2311_18370`.

All theorems, prerequisites, and counterexamples are proved unconditionally under **standard Lean axioms only** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.

Eight mathematical discrepancies in the source preprint are documented in [Formalization Notes](#formalization-notes), accompanied by compiling Lean 4 counterexamples and repaired formulations.

## Module Map

Package modules: [`Papers/arxiv_2311_18370/`](Papers/arxiv_2311_18370/)

| Module | Contents | Main Declarations |
| --- | --- | --- |
| [`Defs.lean`](Papers/arxiv_2311_18370/Defs.lean) | Core definitions at infinity | `IsLocallyClosedAtInf`, `normalConeAtInf`, `normalConeSetAtInf`, `jelonekSet`, `coderivativeAtInf`, `limitingSubdiffAtInf`, `singularSubdiffAtInf`, `IsLinearlyOpenAtInf`, `IsMetricallyRegularAtInf`, `IsLipschitzLikeAtInf`, `IsInverseLipschitzLikeAtInf`, `setDistFun`, `setDistEReal`, `IsWeakEfficientValue` |
| [`FiniteDimNormalAndSec2.lean`](Papers/arxiv_2311_18370/FiniteDimNormalAndSec2.lean) | Product normal cone bridges, Section 2 remarks and prerequisites, Gerstewitz scalarization (Remark 2.2(i)–(ii), Lemmas 2.3, 2.6–2.9, Theorem 2.10, Lemma 5.3) | `mem_prodFrechetNormalCone_iff_withLp`, `convex_prodFrechetNormalCone`, `isClosed_prodFrechetNormalCone`, `not_convex_innerLimitingNormalCone_axes`, `innerFrechetNormalCone_eq_orthogonal_submanifoldTangentSubspace`, `innerLimitingNormalCone_eq_orthogonal_submanifoldTangentSubspace`, `frechetNormalCone_eq_polar_tangentCone`, `mem_limitingNormalCone_iff_exists_nearestPts`, `ekeland_variational_principle`, `gerstewitzFun`, `gerstewitz_lipschitz`, `gerstewitz_subdiff_eq` |
| [`FiniteDimSubdiffGraph.lean`](Papers/arxiv_2311_18370/FiniteDimSubdiffGraph.lean) | Subdifferential–coderivative graph identity and subdifferential Lipschitz criterion | `finiteDim_subdiff_iff_coderivative_graph`, `finiteDim_subdiff_iff_coderivative_graph_smul`, `finiteDim_lipschitzOn_iff_subdiff_bound` |
| [`FiniteDimDistLipschitz.lean`](Papers/arxiv_2311_18370/FiniteDimDistLipschitz.lean) | Distance-function Lipschitz and coderivative equivalence | `finiteDim_setDistFun_lipschitz_of_coderivative_bound`, `finiteDim_coderivative_bound_of_setDistFun_lipschitz`, `innerLimitingSubdiff_setDistEReal_eq_setDistFun` |
| [`FiniteDimCoderivativeCalculus.lean`](Papers/arxiv_2311_18370/FiniteDimCoderivativeCalculus.lean) | Finite-dimensional normal cone intersection and coderivative calculus | `finiteDim_normalCone_inter_subset`, `finiteDim_coderivative_add_subset`, `finiteDim_coderivative_comp_subset` |
| [`CoderivativesAtInf.lean`](Papers/arxiv_2311_18370/CoderivativesAtInf.lean) | Normal cones and coderivatives at infinity (Propositions 3.3, 3.4, 3.7, Example 3.6(iv), Theorems 3.8, 3.9) | `mem_normalConeAtInf_iff_exists_limiting`, `normalConeAtInf_inter_subset`, `mem_coderivativeAtInf_iff_exists_limiting`, `coderivativeAtInf_setValuedAdd_subset`, `coderivativeAtInf_setValuedComp_subset`, `coderivativeAtInf_indicatorMap_eq_normalConeSetAtInf` |
| [`ExamplesSec3.lean`](Papers/arxiv_2311_18370/ExamplesSec3.lean) | Section 3 examples | `ex32iSet`, `ex32iiSet`, `ex36iMap`, `ex36iiMap`, `ex36iiiMap`, and exact normal cone / Jelonek / coderivative computations |
| [`ExamplesSec45.lean`](Papers/arxiv_2311_18370/ExamplesSec45.lean) | Section 4 examples (Examples 4.2, 4.4(i)–(ii), 4.6) | `ex42Map`, `ex42RepairedMap`, `ex44iMap`, `ex44iiMap`, `ex46Map`, `isClosed_graph_ex46Map`, `ex46Map_satisfies_mordukhovich_conditions` |
| [`Example54i.lean`](Papers/arxiv_2311_18370/Example54i.lean) | Example 5.4(i), closed-graph discrepancy, and repaired unconstrained Fermat witness | `ex54iMap`, `isWeakEfficientValue_ex54iMap_zero`, `coderivativeAtInf_ex54iMap_zero`, `not_isClosed_graph_ex54iMap`, `isLocallyClosedAtInf_graph_ex54iMap_zero`, `ex54iRepairedMap`, `isClosed_graph_ex54iRepairedMap`, `fermat_rule_atInf_ex54iRepairedMap` |
| [`SubdifferentialsAtInf.lean`](Papers/arxiv_2311_18370/SubdifferentialsAtInf.lean) | Section 3.3 subdifferentials at infinity (Propositions 3.11, 3.12, 3.14) | `limitingSubdiffAtInf_eq_coderivativeAtInf_epiMap`, `normalConeAtInf_epigraph_eq_of_continuous`, `mem_limitingSubdiffAtInf_iff_exists_limitingSubdiff`, `mem_singularSubdiffAtInf_iff_exists_smul_limitingSubdiff_of_continuous`, `limitingSubdiffAtInf_eq_coderivativeAtInf_funGraph`, `singularSubdiffAtInf_subset_coderivativeAtInf_funGraph_of_continuous` |
| [`WellPosednessAtInf.lean`](Papers/arxiv_2311_18370/WellPosednessAtInf.lean) | Coderivative nonsingularity and Aubin property at infinity (Theorem 4.1, Proposition 4.3) | `coderivative_nonsingular_tfae`, `isLipschitzLikeAtInf_iff_setDistFun_lipschitz` |
| [`MordukhovichCriterionAtInf.lean`](Papers/arxiv_2311_18370/MordukhovichCriterionAtInf.lean) | Mordukhovich's criterion at infinity (Theorem 4.5) | `distSubdiffLim`, `distHorizonSubdiffLim`, `norm_le_of_mem_distSubdiffLim`, `mordukhovich_criterion_atInf_tfae`, `mordukhovich_criterion_atInf` |
| [`FermatRuleAtInf.lean`](Papers/arxiv_2311_18370/FermatRuleAtInf.lean) | Necessary optimality conditions at infinity (Theorem 5.2) | `fermat_rule_atInf_univ`, `fermat_rule_atInf` |
| [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) | Example 3.13, Remark 3.15, and counterexamples for Formalization Notes 1, 3, 4, 6, 7 | `ex313iFun`, `ex313iiFun`, `rmk315Fun`, `erratumLocalClosedSet`, `erratum1Fun`, `constZeroMap`, `sinMap`, `phiBall`, and separation / refutation theorems |
| [`Example54ii.lean`](Papers/arxiv_2311_18370/Example54ii.lean) | Example 5.4(ii) and repaired variant | `ex54iiMap`, `ex54iiOmega`, `ex54iiCone`, `not_isClosed_graph_ex54iiMap`, `cq_fails_ex54iiMap`, `ex54iiRepairedMap`, `fermat_rule_atInf_ex54iiRepairedMap` |

## Formalization Notes

Source examined: `main.tex` (`arXiv:2311.18370v1`, *"Coderivatives at infinity of set-valued mappings"* by Do Sang Kim, Tiến-Sơn Phạm, Nguyen Minh Tung, and Nguyen Van Tuyen, publication date 2023-11-30).

All items below concern statements compiled in `main.tex` that fail under their stated standing assumptions, together with the corresponding compiling Lean 4 counterexamples and repaired formulations inside `namespace Papers.arxiv_2311_18370`.

---

### 1. Section 3.1 (`main.tex`, lines 319–321): Missing `Ω ∩` in Local Closedness at `(∞, ȳ)`

- **Compiled claim**: In defining local closedness of $\Omega \subseteq \mathbb{R}^n \times \mathbb{R}^m$ at $(\infty, \overline{y})$, the text writes that there exist $R > 0$ and a closed neighborhood $V$ of $\overline{y}$ such that $\{(x, y) \in \mathbb{R}^n \times \mathbb{R}^m \mid \|x\| \ge R \text{ and } y \in V\}$ is closed.
- **Issue**: Without intersecting with $\Omega$, the set $\{(x, y) \mid \|x\| \ge R \text{ and } y \in V\}$ is always closed whenever $V$ is closed, regardless of $\Omega$. The intended local-closedness condition is closedness of $\Omega \cap \{(x, y) \mid \|x\| \ge R \text{ and } y \in V\}$.
- **Counterexample & repair**: `erratumLocalClosed_literal_closed` in [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) verifies closedness of the literal un-intersected set, whereas `erratumLocalClosedSet` ($\mathbb{R} \times (0, +\infty)$) is not locally closed at $(\infty, 0)$ under the intended definition (`not_isLocallyClosedAtInf_erratumLocalClosedSet`). [`Defs.lean`](Papers/arxiv_2311_18370/Defs.lean) defines `IsLocallyClosedAtInf` using `IsClosed (Ω ∩ ({x | R ≤ ‖x‖} ×ˢ V))`.

---

### 2. Example 3.2(i) (`main.tex`, line 341): Outward Normal Sign Along the Boundary `x = y`

- **Compiled claim**: For $\Omega = \{(x, y) \in \mathbb{R}^2 \mid x \ge y\}$ and $(x, y)$ with $x = y$, the text writes $\widehat{N}_\Omega(x, y) = N_\Omega(x, y) = \{(t, -t) \mid t \ge 0\}$.
- **Issue**: Since $(1, 0) \in \Omega$, for $(x, y) = (0, 0)$ the vector $(1, -1)$ has $\langle (1, -1), (1, 0) - (0, 0) \rangle = 1 > 0$, so $(1, -1)$ points strictly into $\Omega$ rather than outward.
- **Counterexample & repair**: `ex32iSet_normalCone_erratum_counterexample` in [`ExamplesSec3.lean`](Papers/arxiv_2311_18370/ExamplesSec3.lean) proves $(1, -1) \notin N_{\text{ex32iSet}}(0, 0)$ and $(1, -1) \notin \widehat{N}_{\text{ex32iSet}}(0, 0)$. The exact boundary normal cones are $\{(-t, t) \mid t \ge 0\}$ (`prodFrechetNormalCone_ex32iSet_of_eq`, `prodLimitingNormalCone_ex32iSet_of_eq`); the resulting normal cone at infinity $N_\Omega(\infty, \bar{y}) = \{(0, 0)\}$ (`normalConeAtInf_ex32iSet_eq`) is unaffected.

---

### 3. Propositions 3.11, 3.12(ii), and 3.14(ii) (`main.tex`, lines 699–704, 724–731, 753–759): Unconditional Graph-Convergence Formulations

- **Compiled claims**: For a general lower semicontinuous function $f : H \to \overline{\mathbb{R}}$ with $\bar{y} \in J(f)$:
  1. Proposition 3.11 asserts $N_{\text{epi } f}(\infty, \bar{y}) = \operatorname{Limsup}_{(x, f(x)) \to (\infty, \bar{y})} \widehat{N}_{\text{epi } f}(x, f(x))$;
  2. Proposition 3.12(ii) asserts $\partial^\infty f(\infty, \bar{y}) = \operatorname{Limsup}_{x \to \infty, f(x) \to \bar{y}, t \downarrow 0} t\,\partial f(x)$;
  3. Proposition 3.14(ii) asserts $\partial^\infty f(\infty, \bar{y}) \subseteq D^* f(\infty, \bar{y})(0)$.
- **Issue**: Convergence $(x_k, r_k) \in \text{epi } f$ with $\|x_k\| \to \infty$ and $r_k \to \bar{y}$ allows $f(x_k) < r_k$ without forcing $f(x_k) \to \bar{y}$ (for instance when isolated values satisfy $f(k) = -1$ while $r_k = -1/(k+2) \to 0$).
- **Counterexample & repair**: [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) defines the lower semicontinuous function `erratum1Fun` ($f(x) = 0$ for $x \le 0$, $f(k) = -1$ for positive integers $k$, and $+\infty$ otherwise; `lowerSemicontinuous_erratum1Fun`, `zero_mem_funJelonekSet_erratum1Fun`). Then `1 ∈ singularSubdiffAtInf erratum1Fun 0` (`one_mem_singularSubdiffAtInf_erratum1Fun_zero`), whereas `1` fails all three graph-convergence characterizations (`not_exists_epigraph_graphLimit_erratum1Fun`, `not_exists_smul_limitingSubdiff_erratum1Fun`, `one_notMem_coderivativeAtInf_funGraphMap_erratum1Fun`). In [`SubdifferentialsAtInf.lean`](Papers/arxiv_2311_18370/SubdifferentialsAtInf.lean), the unconditional one-sided inclusions and Propositions 3.12(i) and 3.14(i) are proved for arbitrary lower semicontinuous `f : H → EReal`, and the full equalities/inclusion in Propositions 3.11, 3.12(ii), and 3.14(ii) are proved for continuous real-valued `f : H → ℝ` with `yBar ∈ funJelonekSet` (`normalConeAtInf_epigraph_eq_of_continuous`, `mem_singularSubdiffAtInf_iff_exists_smul_limitingSubdiff_of_continuous`, `singularSubdiffAtInf_subset_coderivativeAtInf_funGraph_of_continuous`).

---

### 4. Example 3.13(ii) (`main.tex`, line 739): Singular Subdifferential of `exp` at `(∞, 0)`

- **Compiled claim**: For $f(x) = e^x$, the text states $\partial^\infty f(\infty, 0) = [0, +\infty)$.
- **Issue**: Whenever $x_k \to -\infty$ and $t_k \searrow 0$, $\partial f(x_k) = \{e^{x_k}\}$ converges to $0$, so $t_k e^{x_k} \to 0$ (and horizontal epigraph normals $(u_k, 0)$ to $\text{epi}(\exp)$ vanish because $\exp$ is $C^1$). Hence $\partial^\infty f(\infty, 0) = \{0\}$.
- **Counterexample & repair**: `singularSubdiffAtInf_ex313iiFun_zero` in [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) proves `singularSubdiffAtInf (fun x ↦ (ex313iiFun x : EReal)) 0 = {0}`, while `one_notMem_singularSubdiffAtInf_ex313iiFun_zero` and `singularSubdiffAtInf_ex313iiFun_zero_ne_Ici` show $1 \notin \partial^\infty f(\infty, 0)$.

---

### 5. Example 4.2 (`main.tex`, lines 909–910): Jelonek Set of `F(x) = {0} ∪ [x, +∞)`

- **Compiled claim**: For $F : \mathbb{R} \rightrightarrows \mathbb{R}$ given by $F(x) = \{0\} \cup [x, +\infty)$, the text states $J(F) = \{0\}$.
- **Issue**: By definition, $y \in J(F)$ requires only sequences $(x_k, y_k) \in \text{gph } F$ with $\|x_k\| \to \infty$ and $y_k \to y$. Taking $x_k = -k - |y|$ gives $\|x_k\| \to \infty$ and $y \in [x_k, +\infty) \subseteq F(x_k)$ for all $k$, so $J(F) = \mathbb{R}$.
- **Counterexample & repair**: In [`ExamplesSec45.lean`](Papers/arxiv_2311_18370/ExamplesSec45.lean), `jelonekSet_ex42Map_eq_univ` and `jelonekSet_ex42Map_ne_singleton` prove `jelonekSet ex42Map = Set.univ`. Replacing $[x, +\infty)$ by $[|x|, +\infty)$ (`ex42RepairedMap`) yields `jelonekSet ex42RepairedMap = {0}` (`jelonekSet_ex42RepairedMap_eq_singleton`) while preserving `ker D*F(∞, 0) = ℝ` and failure of well-posedness (`kerCoderivativeAtInf_ex42RepairedMap_zero`, `not_wellPosed_atInf_ex42RepairedMap_zero`).

---

### 6. Proposition 4.3 & Theorem 4.5 (`main.tex`, lines 938–963, 1002–1028, 1117–1119, 1131): Reused Lipschitz Modulus `ℓ` Across Equivalence Statements

- **Compiled claims**:
  1. In the proof of Proposition 4.3 `(i) ⇒ (ii)` (`main.tex:938–963`), starting from the Lipschitz-like modulus $\ell > 0$ in `(i)`, the proof asserts $|d_F(x, y) - d_F(x', y')| \le \ell(\|x - x'\| + \|y - y'\|)$ in `(ii)` with the same constant $\ell$, citing `1`-Lipschitzness of $d_F(x, \cdot)$ in $y$.
  2. In Theorem 4.5 (`main.tex:1008–1021, 1117–1119, 1131`), the same symbol $\ell > 0$ is reused in `(ii)` and `(iii)` (`(ii) ⇒ (iii)` invokes Proposition 4.3 verbatim) and in the concluding bound $\|u\| \le \ell$ for $u \in \mathscr{F}$.
- **Issue**:
  1. Because $y \mapsto d_F(x, y)$ only has Lipschitz modulus $1$, $(i) \Rightarrow (ii)$ in Proposition 4.3 fails with the same $\ell$ whenever $\ell < 1$ (the sharp joint modulus is $\max(\ell, 1)$). Likewise, for $F(x) = \{0\}$ and $\ell = 1/2$, `(ii)` of Theorem 4.5 holds with $\ell = 1/2$, yet $(0, 1) \in \mathscr{F}$ has norm $1 > 1/2$.
  2. Even for $\ell \ge 1$, Proposition 4.3(ii)'s sum-norm bound $\ell(\|x - x'\| + \|y - y'\|)$ does not make $d_F$ locally $\ell$-Lipschitz in the Euclidean $L^2$ product norm $\|(x, y)\|_2 = \sqrt{\|x\|^2 + \|y\|^2}$ used in Theorem 4.5`(iii)` and $\partial d_F(x, y)$ (only $(\ell + 1)$-Lipschitz or $\sqrt{\ell^2 + 1}$-Lipschitz). For $F(x) = \{\sin x\}$, Proposition 4.3`(i)–(ii)` and Theorem 4.5`(ii)` hold with $\ell = 1$, yet along $x_k = 2\pi(k+1)$, $y_k = 0$ one has $(-1, 1) \in \mathscr{F}$ with Euclidean norm $\sqrt{2} > 1$, so Theorem 4.5`(iii)` fails with $\ell = 1$.
- **Counterexamples & repair**: [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) formalizes both witnesses:
  1. `constZeroMap` (`F(x) = {0}`): `constZeroMap_satisfies_thm45_ii_with_half` proves `(i)`/`(ii)` with $\ell = 1/2$, while `not_prop43_ii_constZeroMap_with_half` refutes Proposition 4.3`(ii)` with $\ell = 1/2$, and `e1_mem_distSubdiffLim_constZeroMap` + `norm_e1_gt_half` prove $(0, 1) \in \mathscr{F}$ has norm $1 > 1/2$.
  2. `sinMap` (`F(x) = {sin x}`): `sinMap_satisfies_prop43_and_thm45_ii_with_one` proves Proposition 4.3`(i)–(ii)` and Theorem 4.5`(ii)` with $\ell = 1$, while `neg_one_one_mem_distSubdiffLim_sinMap` + `norm_neg_one_one_gt_one` + `sinMap_not_thm45_iii_with_one` refute Theorem 4.5`(iii)` and `‖u‖ ≤ 1` on $\mathscr{F}$.
  [`WellPosednessAtInf.lean`](Papers/arxiv_2311_18370/WellPosednessAtInf.lean) uses `max ℓ 1` in `isLipschitzLikeAtInf_iff_setDistFun_lipschitz`, and [`MordukhovichCriterionAtInf.lean`](Papers/arxiv_2311_18370/MordukhovichCriterionAtInf.lean) proves `thm45_2_imp_3` with `ℓ + 1` and states the sharp bound `‖w‖ ≤ ℓ` in `norm_le_of_mem_distSubdiffLim` and `mordukhovich_criterion_atInf` using the Euclidean $L^2$ modulus `ℓ` from `(iii)`.

---

### 7. Lemma 5.3 (`main.tex`, line 1204): Domain Typo `λ ∈ B` in the Gerstewitz Functional

- **Compiled claim**: The scalarizing functional is written as $\varphi(y) = \inf\{\lambda \in \mathbb{B} \mid \lambda e - y \in K\}$.
- **Issue**: Restricting $\lambda$ to the unit ball $\mathbb{B}$ instead of $\mathbb{R}$ makes the feasible set empty when $y \notin \mathbb{B} e - K$, breaks global Lipschitz continuity, and violates the subdifferential formula in Lemma 5.3(ii).
- **Counterexample & repair**: [`ExamplesSubdiffAndErrata.lean`](Papers/arxiv_2311_18370/ExamplesSubdiffAndErrata.lean) formalizes the literal ball-restricted functional `phiBall` for $K = [0, +\infty)$ and $e = 1$: the feasible set is empty for all $y > 1$ (`phiBall_Ici_zero_one_empty_of_one_lt`), `phiBall (Set.Ici 0) 1` is discontinuous at $y = 1$ and hence not Lipschitz (`not_lipschitz_phiBall_Ici_zero_one`), and $0 \in \partial\varphi(-2)$ fails Lemma 5.3(ii) (`phiBall_subdiff_formula_fails_at_neg_two`). [`FiniteDimNormalAndSec2.lean`](Papers/arxiv_2311_18370/FiniteDimNormalAndSec2.lean) formalizes the intended real-domain functional `gerstewitzFun` and proves both parts of Lemma 5.3 (`gerstewitz_lipschitz`, `gerstewitz_subdiff_eq`).

---

### 8. Example 5.4(i)–(ii) (`main.tex`, lines 1340–1377): Closed Graph, Coderivative, and Constraint Qualification

- **Compiled claims**: Both examples are presented under *"Theorem 5.2 is illustrated in the following examples"* (`main.tex:1336`), where Theorem 5.2 assumes $\text{gph } F$ is closed:
  1. In Example 5.4(i) (`main.tex:1340–1356`), $F(x) = [e^x, +\infty)$ for $x \le 0$ and $\{x^2\}$ for $x > 0$, with $\Omega = \mathbb{R}$, $K = \mathbb{R}_+$, $\bar{y} = 0$.
  2. In Example 5.4(ii) (`main.tex:1357–1377`), $F(x_1, x_2) = \{(x_1, 0)\}$ if $x_1 \ge 0$ and $[1, +\infty)^2$ if $x_1 < 0$, $\Omega = \{(x_1, x_2) \mid x_1^2 x_2 \ge 1\}$, $K = \mathbb{R}^2_+$, $\bar{y} = (0, 0)$, claiming $D^*F(\infty, (0, 0))(0, 0) = \{(0, 0)\}$ and $D^*F(\infty, (0, 0))(1, 0) = \{(1, 0)\}$.
- **Issue**:
  1. In Example 5.4(i), the branch jump at $x = 0$ prevents $\text{gph } F$ from being globally closed (`(1/(k+1), (1/(k+1))^2) → (0, 0) ∉ [1, +∞) × {0}` at $x = 0$), even though $\text{gph } F$ is locally closed at $(\infty, 0)$ and the direct multiplier check $0 \in D^*F(\infty, 0)(1)$ holds.
  2. In Example 5.4(ii), the jump at $x_1 = 0$ prevents $\text{gph } F$ from being closed (`((-1/(k+1), 0), (1, 1)) → ((0, 0), (1, 1)) ∉ gph F`). Moreover, $x_k = (0, k+1)$ lies on the boundary $\{x_1 = 0\}$ of $\{x_1 \ge 0\}$, giving Fréchet normals $((u_1, 0), (-v_1, 0))$ whenever $u_1 \le v_1$. Thus $D^*F(\infty, (0, 0))(v_1, v_2) = (-\infty, v_1] \times \{0\}$, violating both $D^*F(\infty, 0)(1, 0) = \{(1, 0)\}$ and Theorem 5.2's constraint qualification against $-N_\Omega(\infty)$.
- **Counterexamples & repairs**:
  1. [`Example54i.lean`](Papers/arxiv_2311_18370/Example54i.lean) formalizes `ex54iMap`, verifies the weak-efficiency and multiplier claims directly (`isWeakEfficientValue_ex54iMap_zero`, `coderivativeAtInf_ex54iMap_zero`, `zero_mem_coderivativeAtInf_ex54iMap_zero_one`), proves `not_isClosed_graph_ex54iMap` alongside `isLocallyClosedAtInf_graph_ex54iMap_zero`, and defines the continuous-cutoff repair `ex54iRepairedMap` (`{x² + 1}` for $x > 0$), proving `isClosed_graph_ex54iRepairedMap` and invoking `fermat_rule_atInf_univ` (`fermat_rule_atInf_ex54iRepairedMap`).
  2. [`Example54ii.lean`](Papers/arxiv_2311_18370/Example54ii.lean) formalizes `ex54iiMap` and proves `not_isClosed_graph_ex54iiMap`, `coderivativeAtInf_ex54iiMap_zero`, `cq_fails_ex54iiMap`, and `coderivativeAtInf_ex54iiMap_zero_e0_ne`. Removing the $x_1 \ge 0$ cutoff (`ex54iiRepairedMap`, $F_{\text{rep}}(x_1, x_2) = \{(x_1, 0)\}$) satisfies closed graph (`isClosed_graph_ex54iiRepairedMap`), yields $D^*F_{\text{rep}}(\infty, (0, 0))(v) = \{(v_1, 0)\}$ (`coderivativeAtInf_ex54iiRepairedMap_zero`), satisfies the constraint qualification (`cq_holds_ex54iiRepairedMap`), and invokes `fermat_rule_atInf` directly (`fermat_rule_atInf_ex54iiRepairedMap`).
