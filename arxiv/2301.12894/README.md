# Formalization of *F-transforms determined by overlap and grouping maps over a complete lattice*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formal verification in Lean 4 (`v4.36.0`) of the complete-lattice fuzzy transform theory
developed by **Abha Tripathi, S. P. Tiwari, and Sutapa Mahato** in *F-transforms determined by
overlap and grouping maps over a complete lattice* (`arXiv:2301.12894v1`).

## Formalization Notes

This document records mathematical statement discrepancies observed while formalizing the compiled
LaTeX source `main.tex` (Tripathi, Tiwari, and Mahato,
*F-transforms determined by overlap and grouping maps over a complete lattice*, `arXiv:2301.12894`,
staged with publication date `2022-12-16` in `SOURCE_LICENSE.txt`,
compiled text lines 1–987 strictly before `\end{document}`). All line numbers refer to
`main.tex`. Every item below is backed by a compiling Lean 4
counterexample on genuine complete lattices and partitions satisfying all standing assumptions of
the paper, alongside a formal proof of the amended statement.

---

### 1. Section 2 — Example 2.2(i) (`main.tex`, line 108)

- **Printed statement**: "Every continuous $t$-conorm $\mathcal{S}$ with no nontrivial zero divisors
  is a grouping map."
- **Formalization note**: Grouping map axiom (iii) (`main.tex`, line 97) requires
  $\eta(u, v) = 1 \iff u = 1 \lor v = 1$, i.e. no nontrivial $1$-divisors, whereas absence of
  nontrivial $0$-divisors holds for every triangular conorm because $u \le \mathcal{S}(u, v)$.
- **Lean counterexample**: `Papers.arxiv_2301_12894.not_isGroupingMap_lukasiewicz` and
  `Papers.arxiv_2301_12894.exists_continuous_snorm_no_zero_divisors_not_isGroupingMap` in
  `Papers/arxiv_2301_12894/Preliminaries.lean` show that the continuous Łukasiewicz triangular
  conorm $\mathcal{S}_L(x, y) = \min(1, x + y)$ on $[0, 1]$ has no nontrivial $0$-divisors yet
  fails `IsGroupingMap` since $\mathcal{S}_L(1/2, 1/2) = 1$.
- **Formalized statement**: `SNorm.toGroupingMap` in `PaperLib/Logic/ManyValued/LatticeOverlap.lean`
  replaces $0$-divisor-freeness with `∀ x y : I, S x y = 1 → x = 1 ∨ y = 1`.

### 2. Section 2 — Example 2.2(ii) (`main.tex`, line 109)

- **Printed statement**: "$\eta_M(u, v) = u \vee v$, $\forall u, v \in L$ on a frame with the prime
  element $0$ is a grouping map."
- **Formalization note**: A frame with prime bottom $0$ satisfies join-over-meet distributivity and
  $u \wedge v = 0 \implies u = 0 \lor v = 0$, which neither prevents distinct non-top elements from
  joining to $1$ (violating grouping axiom (iii), line 97) nor guarantees meet-over-join
  distributivity (grouping axiom (v), line 99).
- **Lean counterexample**: `Papers.arxiv_2301_12894.FiveElemPrimeBot.not_isGroupingMap_sup` and
  `Papers.arxiv_2301_12894.exists_frame_primeBot_sup_not_isGroupingMap` in
  `Papers/arxiv_2301_12894/Preliminaries.lean` construct the five-element finite distributive
  lattice `{⊥ < e₀ < {a, b} < ⊤}`, which is a frame with prime bottom
  (`Papers.arxiv_2301_12894.FiveElemPrimeBot.prime_bot`), where `a ⊔ b = ⊤` with `a ≠ ⊤` and
  `b ≠ ⊤`.
- **Formalized statement**: `GroupingMap.ofCoframeCoprimeTop` in
  `PaperLib/Logic/ManyValued/LatticeOverlap.lean` establishes `u ⊔ v` as a grouping map on any
  coframe (`Order.Coframe L`) whose top element is co-prime (`u ⊔ v = ⊤ → u = ⊤ ∨ v = ⊤`).

### 3. Section 2 — Example 2.3(ii) (`main.tex`, lines 131–135)

- **Printed statement**: On $L = [0, 1]$ with $\eta = \eta_M$, $\mathcal{I}_{\eta_M}(u, v) = 0$ if
  $u \le v$ and $u$ otherwise.
- **Formalization note**: By Definition 2.5(ii),
  $\mathcal{I}_{\eta_M}(u, v) = \bigwedge \{w \in [0, 1] \mid u \vee w \ge v\}$, which vanishes iff
  $v \le u$ and equals $v$ when $u < v$.
- **Lean counterexample**: `Papers.arxiv_2301_12894.not_godelUnitInterval_coResid_eq_literal_ex23`
  in `Papers/arxiv_2301_12894/Preliminaries.lean` shows at $(u, v) = (1/3, 2/3)$ that $1/3 \le 2/3$
  yet $\mathcal{I}_{\eta_M}(1/3, 2/3) = 2/3 \ne 0$.
- **Formalized statement**: `Papers.arxiv_2301_12894.godelUnitInterval_coResid_eq` in
  `Papers/arxiv_2301_12894/Preliminaries.lean` (and `GroupingMap.coResid_ofCoframeCoprimeTop_linear`
  on any complete linear order) proves $\mathcal{I}_{\eta_M}(u, v) = 0$ if $v \le u$ and $v$
  otherwise.

### 4. Section 3 — Example 3.1 (`\label{exa31}`, `main.tex`, lines 228–235)

- **Printed statement**: On the eight-element complete distributive lattice
  `Papers.arxiv_2301_12894.EightElemLattice` of Figure 1, Example 3.1 prints
  $F^{\downarrow, \eta_M}_2[f] = r$ (line 233) and
  $F^{\uparrow, \mathcal{I}_{\eta_M}}[f] = (u, r, u)$ (line 234).
- **Formalization note**: Because `EightElemLattice` is not linearly ordered ($q$ and $r$ are
  incomparable with $q \wedge r = p$, and $t \vee q = u$), direct evaluation gives
  $F^{\downarrow, \eta_M}_2[f] = (\mathbf{N}(s) \vee p) \wedge (\mathbf{N}(1) \vee q) \wedge
  (\mathbf{N}(u) \vee u) = r \wedge q \wedge u = p$, and
  $\mathcal{I}_{\eta_M}(\mathbf{N}(p), u) = \mathcal{I}_{\eta_M}(t, u) = q$, yielding
  $F^{\uparrow, \mathcal{I}_{\eta_M}}_1[f] = q$ and $F^{\uparrow, \mathcal{I}_{\eta_M}}_2[f] = u$.
- **Lean witness**: `Papers.arxiv_2301_12894.EightElemLattice.example31_transforms` and
  `Papers.arxiv_2301_12894.EightElemLattice.not_example31_literal` in
  `Papers/arxiv_2301_12894/DirectTransform.lean` verify the exact values
  $F^{\uparrow, \theta_M}[f] = (q, u, u)$, $F^{\downarrow, \eta_M}[f] = (p, p, r)$,
  $F^{\uparrow, \mathcal{I}_{\eta_M}}[f] = (q, u, u)$, and
  $F^{\downarrow, \mathcal{I}_{\theta_M}}[f] = (p, p, p)$.

### 5. Section 3 — Proposition 3.4(ii)–(iii) (`main.tex`, lines 355–363)

- **Printed statement**: Parts (ii) and (iii) print $\mathcal{I}_\eta(\mathbf{N}(f), \mathbf{N}(\mathbf{u}))$
  inside $F^{\uparrow, \theta}_j$ and $F^{\downarrow, \mathcal{I}_\theta}_j$, and Proposition 3.4
  omits the `EP` and double-residuation assumptions $\bigwedge_{v \in L} \mathcal{I}_\theta(\mathcal{I}_\theta(u, v), v) = u$
  inherited from Proposition 3.3 (`main.tex`, lines 302–304).
- **Formalization note**: Substituting $f \mapsto \mathbf{N}(f)$ into Proposition 3.3 and applying
  De Morgan duality transforms the inner $\mathcal{I}_\eta(f, \mathbf{N}(\mathbf{u}))$ into
  $\mathbf{N}(\mathcal{I}_\theta(\mathbf{N}(f), \mathbf{u}))$, so the inner implicator inside
  $F^{\uparrow, \theta}_j$ and $F^{\downarrow, \mathcal{I}_\theta}_j$ must be $\mathcal{I}_\theta$,
  not $\mathcal{I}_\eta$.
- **Lean counterexamples**: `Papers.arxiv_2301_12894.not_prop34_ii_literal` and
  `Papers.arxiv_2301_12894.not_prop34_iii_literal` in
  `Papers/arxiv_2301_12894/DirectTransform.lean` show over the two-element Boolean lattice `Prop`
  (`X = Unit`, `P = trivialPartition Unit`, `f ≡ True`), explicitly verifying `N.IsInvolutive`,
  `IsDualOverlapGrouping θ η N`, `θ.IsEP`, `η.IsEP`, and double residuation, that the LHS evaluates
  to `True` while the printed RHS with inner $\mathcal{I}_\eta$ evaluates to `False`.
- **Amended statements**:
  `Papers.arxiv_2301_12894.directUpperCoResid_eq_iSup_coResid_neg_directUpperOverlap` and
  `Papers.arxiv_2301_12894.directLowerGrouping_eq_iSup_coResid_neg_directLowerResid` in
  `Papers/arxiv_2301_12894/DirectTransform.lean` prove the identities with inner $\mathcal{I}_\theta$
  under `θ.IsEP` and `∀ a : L, (⨅ u : L, θ.resid (θ.resid a u) u) = a`.

### 6. Section 4 — Example 4.1 (`\label{exa41}`, `main.tex`, lines 604–608)

- **Printed statement**: Continuing Example 3.1 on `Papers.arxiv_2301_12894.EightElemLattice`,
  Example 4.1 prints
  $\hat{f}^{\uparrow, \eta_M} = \frac{r}{x_1} + \frac{r}{x_2} + \frac{r}{x_3}$ and
  $\hat{f}^{\downarrow, \mathcal{I}_{\eta_M}} = \frac{0}{x_1} + \frac{u}{x_2} + \frac{t}{x_3}$.
- **Formalization note**: Propagating the corrected Example 3.1 direct transforms and the
  non-linear `EightElemLattice` co-residual table gives $\hat{f}^{\uparrow, \eta_M} = (q, u, u)$
  and $\hat{f}^{\downarrow, \mathcal{I}_{\eta_M}} = (p, p, r)$, restoring consistency with the
  approximation inequalities of Proposition 4.2 ($\hat{f}^{\uparrow, \eta_M} \ge f = (p, q, u) \ge
  \hat{f}^{\downarrow, \mathcal{I}_{\eta_M}}$, which fail at $x_2, x_3$ for $(r, r, r)$ and at
  $x_2$ for $(0, u, t)$).
- **Lean witness**: `Papers.arxiv_2301_12894.EightElemLattice.example41_inverse_transforms` and
  `Papers.arxiv_2301_12894.EightElemLattice.not_example41_literal` in
  `Papers/arxiv_2301_12894/InverseTransform.lean`.

### 7. Section 4 — Proposition 4.2(ii) (`\label{p42}`, `main.tex`, line 659)

- **Printed statement**: States $\hat{f}^{\downarrow, \mathcal{I}_\eta}(x) \le \mathcal{I}_\eta(0, f(x))$
  for any $L$-fuzzy partition $\mathcal{P}$, $x \in X$, and $f \in L^X$.
- **Formalization note**: The proof (`main.tex`, lines 670–673) establishes
  $\hat{f}^{\downarrow, \mathcal{I}_\eta}(x) \le f(x)$ (which is also what Proposition 4.4(ii),
  line 713, invokes). The printed RHS $\mathcal{I}_\eta(0, f(x))$ is bounded below by $f(x)$ when
  $\eta$ is an inflation grouping map ($\eta(0, u) \le u$), but can be strictly smaller than both
  $f(x)$ and $\hat{f}^{\downarrow, \mathcal{I}_\eta}(x)$ when $\eta$ fails inflation.
- **Lean counterexample**: `Papers.arxiv_2301_12894.not_prop42_ii_literal` in
  `Papers/arxiv_2301_12894/InverseTransform.lean` uses the grouping map
  $\eta(a, b) = 1 - ((1 - a)(1 - b))^2$ (`Papers.arxiv_2301_12894.quadSquareGrouping`, dual to
  `Papers.arxiv_2301_12894.quadSquareOverlap` under standard negation on `[0, 1]`), `X = Unit`,
  `P = trivialPartition Unit`, and `f ≡ 3/4`, yielding $\hat{f}^{\downarrow, \mathcal{I}_\eta}(()) = 3/4$
  while $\mathcal{I}_\eta(0, 3/4) = 1/2$.
- **Amended statements**: `Papers.arxiv_2301_12894.inverseLowerCoResid_le` (unconditional bound
  $\le f$) and `Papers.arxiv_2301_12894.inverseLowerCoResid_le_coResid_bot_of_isInflation` (bound
  $\le \mathcal{I}_\eta(0, f(x))$ under `η.IsInflation`) in
  `Papers/arxiv_2301_12894/InverseTransform.lean`.

### 8. Section 5 — Proposition 5.2 (`\label{p51}`, `main.tex`, line 811)

- **Printed statement**: States that for any overlap map $\theta$ on $L$, $\mathcal{U}_\theta = (X, Y, u, U_\theta)$
  is an $L$-fuzzy upper transformation system (with $Y \subseteq X$) iff there exists an $L$-fuzzy
  partition $\mathcal{P}$ indexed by $Y$ realizing $u$ and $U_\theta = F^{\uparrow, \theta}_\mathcal{P}$.
- **Formalization note**: Both directions require additional hypotheses on $\theta$:
  - `(i) → (ii)` uses the decomposition $f = \bigvee_x \theta(f(x), 1_{\{x\}})$ (Proposition 5.1(i)),
    which relies on $\theta$ having neutral element $1$ (`θ.HasNeutralOne`, explicitly assumed
    mid-proof on `main.tex` line 826).
  - `(ii) → (i)` uses Proposition 3.10(i) to verify transformation system axiom `3(ii)`, which
    requires `θ.IsEP`.
  (The assumption $Y \subseteq X$ is not used and the equivalence holds for any nonempty index type `Y`.)
- **Lean counterexamples**: In `Papers/arxiv_2301_12894/Counterexamples.lean`:
  - `Papers.arxiv_2301_12894.not_prop52_without_hasNeutralOne`: the four-element chain overlap map
    `Papers.arxiv_2301_12894.fourElemNonNeutralEP` on `Fin 4` satisfies `IsEP` while failing
    `HasNeutralOne`; `UpperTransformSystem.id Unit` cannot be represented by
    `directUpperOverlapMap P fourElemNonNeutralEP` for any partition `P`.
  - `Papers.arxiv_2301_12894.not_prop52_without_isEP`: the continuous unit-interval overlap map
    `Papers.arxiv_2301_12894.avgProdMinOverlap x y = (x * y + min x y) / 2` satisfies
    `HasNeutralOne` while failing `IsEP`; the genuine 2-part partition `P` of `Bool` with
    `P false = (1, 1/2)` and `P true = (0, 1)` (satisfying `Y ⊆ X` as `Bool`) produces
    `directUpperOverlapMap P avgProdMinOverlap`, which fails axiom `3(ii)` at `a = 1/4`,
    `f = (0, 1/2)`, `y = false` ($9/64 \ne 11/64$).
- **Formalized statement**:
  `Papers.arxiv_2301_12894.isUpperTransformSystem_overlap_iff_exists_partition` in
  `Papers/arxiv_2301_12894/TransformationSystems.lean` under `θ.HasNeutralOne` and `θ.IsEP`.

### 9. Section 5 — Proposition 5.6 (`\label{p55}`, `main.tex`, line 903)

- **Printed statement**: Given dual $\theta, \eta$ w.r.t. an involutive negator $\mathbf{N}$ and
  upper/lower transformation systems $\mathcal{U}_\theta, \mathcal{H}_\eta$, asserts existence of a
  common partition $\mathcal{P}$ representing both iff $U_\theta$ and $H_\eta$ are De Morgan dual.
- **Formalization note**: The converse direction invokes Proposition 5.2's partition representation
  for $\mathcal{U}_\theta$, which requires `θ.HasNeutralOne` (equivalently `η.HasNeutralZero`). Note
  that `θ.IsEP` is not needed here because $\mathcal{U}_\theta$ and $\mathcal{H}_\eta$ are already
  given as transformation systems, and adding `θ.IsEP` / `η.IsEP` still does not remove the need
  for `θ.HasNeutralOne`.
- **Lean counterexamples**: In `Papers/arxiv_2301_12894/Counterexamples.lean`:
  - `Papers.arxiv_2301_12894.not_prop56_without_hasNeutralOne` uses `θ = sqProdUnitInterval`
    (`(x * y)^2` on `[0, 1]`), its standard dual grouping map `η`, and identity transformation
    systems on `Unit`; all hypotheses and the De Morgan duality equations hold, yet `U = id` cannot
    equal `directUpperOverlapMap P θ` at `const (1/2)` ($1/2 \ne 1/4$).
  - `Papers.arxiv_2301_12894.not_prop56_without_hasNeutralOne_of_isEP` uses
    `fourElemNonNeutralEP` on `Fin 4` and its dual under `finFourRevNegator`, showing that the
    converse still fails without `θ.HasNeutralOne` even when both `θ.IsEP` and `η.IsEP` hold.
- **Formalized statement**:
  `Papers.arxiv_2301_12894.exists_common_partition_overlap_grouping_iff` in
  `Papers/arxiv_2301_12894/TransformationSystems.lean` adds `θ.HasNeutralOne` (without requiring
  `θ.IsEP`).

### 10. Section 5 — Proposition 5.7 (`\label{p46}`, `main.tex`, line 911)

- **Printed statement**: Given dual $\theta, \eta$ w.r.t. an involutive negator $\mathbf{N}$ and
  transformation systems $\mathcal{U}_{\mathcal{I}_\eta}, \mathcal{H}_{\mathcal{I}_\theta}$, asserts
  existence of a common partition $\mathcal{P}$ representing both iff $U_{\mathcal{I}_\eta}$ and
  $H_{\mathcal{I}_\theta}$ are De Morgan dual.
- **Formalization note**: The converse direction relies on Proposition 5.3's partition
  representation for $\mathcal{U}_{\mathcal{I}_\eta}$ (and alignment of $\mathbf{N}$ with
  $\mathbf{N}_{\mathcal{I}_\eta}$), which requires $\mathbf{N}_{\mathcal{I}_\eta}$ (equivalently
  $\mathbf{N}_{\mathcal{I}_\theta}$) to be involutive — a condition holding iff every element of $L$
  equals $0$ or $1$ (`GroupingMap.isInvolutive_inducedNegator_iff`), and explicitly assumed in
  Propositions 5.3, 5.5, 5.8, and 5.9.
- **Lean counterexample**:
  `Papers.arxiv_2301_12894.not_prop57_without_inducedNegator_involutive` in
  `Papers/arxiv_2301_12894/Counterexamples.lean` constructs on the three-element chain `Fin 3`
  (`0 < 1 < 2`) the dual `EP` connectives `finThreeMinOverlap` and `finThreeMaxGrouping` (both with
  neutral elements) w.r.t. the involutive negator `finThreeRevNegator` (`0 ↦ 2, 1 ↦ 1, 2 ↦ 0`),
  together with genuine transformation systems `U[f](()) = if f () = 2 then 2 else 0` and
  `H[f](()) = if f () = 0 then 0 else 2` on `Unit → Unit`; both De Morgan duality equations hold,
  yet no partition `P` realizes `U` (evaluating at `const 1` gives `0 ≠ 1`).
- **Formalized statement**:
  `Papers.arxiv_2301_12894.exists_common_partition_coResid_resid_iff` in
  `Papers/arxiv_2301_12894/TransformationSystems.lean` adds `η.inducedNegator.IsInvolutive`.

---

### Minor Typographical Notes (Handled Directly in the Formalization)

- **Definition 2.5 (`main.tex`, lines 119–120)**: omits `\bigvee` and `\bigwedge` before
  $\{w \in L : \dots\}$ (`OverlapMap.resid` and `GroupingMap.coResid`).
- **Example 3.1 (`main.tex`, lines 230–232)**: prints $\mathbf{N}(a) = u$ for $\mathbf{N}(p) = u$
  (`Papers.arxiv_2301_12894.EightElemLattice.ex31Negator`) and duplicates subscript $2$ in the
  third entry of $F^{\uparrow, \theta_M}[f]$.
- **Proposition 4.1(ii) proof (`main.tex`, line 654)**: concluding line writes
  $\hat{f}^{\downarrow, \theta}(x) \le \mathcal{I}_\theta(1, f(x))$ after line 652 already derives the
  stated bound $\le f(x)$ (`Papers.arxiv_2301_12894.inverseLowerOverlap_le`).
- **Proposition 5.1 (`main.tex`, line 779)**: reverses "neutral elements $0, 1$" for $\theta, \eta$
  (the proof on lines 789 and 795 uses $1$ neutral for $\theta$ and $0$ neutral for $\eta$) and
  prints $\mathbf{N}_{\mathcal{I}_\eta}, \mathbf{N}_{\mathcal{I}_\eta}$ instead of
  $\mathbf{N}_{\mathcal{I}_\eta}, \mathbf{N}_{\mathcal{I}_\theta}$.
- **Propositions 5.2–5.5 (`main.tex`, lines 813, 830, 848, 876)**: state $Y \subseteq X$ in `(i)`
  while `(ii)` only uses an arbitrary nonempty index type `Y`.
- **Propositions 5.7–5.8 (`main.tex`, lines 912, 920)**: print $H_{\mathcal{I}_\eta}$ inside the
  tuple for $\mathcal{H}_{\mathcal{I}_\theta}$, and Proposition 5.8 omits the explicit universal
  quantifier $\forall f \in L^X$.

## Source & Attribution

- **Title**: *F-transforms determined by overlap and grouping maps over a complete lattice*
- **Authors**: Abha Tripathi, S. P. Tiwari, and Sutapa Mahato (Department of Mathematics & Computing,
  Indian Institute of Technology (ISM), Dhanbad-826004, India)
- **Source**: [https://arxiv.org/abs/2301.12894](https://arxiv.org/abs/2301.12894)
  (`arXiv:2301.12894`; compiled source `main.tex` as staged with
  publication date `2022-12-16` in `SOURCE_LICENSE.txt`; no DOI
  supplied; local staged metadata does not carry a separate version suffix beyond
  `arXiv:2301.12894`)
- **Copyright**: Copyright © 2022 Abha Tripathi, S. P. Tiwari, and Sutapa Mahato (retained under the
  Creative Commons license below)
- **License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legalcode:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Warranty Disclaimer**: Provided without warranties, as set forth in Section 5 of CC BY 4.0.
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2301_12894/`
  and `Papers/arxiv_2301_12894/*.lean`), together with this `README.md` and
  [Formalization Notes](#formalization-notes), is an AI-generated adaptation derived from the source preprint, with
  explicit repaired hypotheses and compiling counterexamples documented in `## Formalization Notes`.
- **Non-Endorsement**: No endorsement by the original authors is implied.

## Scope

- **Compiled TeX coverage**: Covers every formalizable compiled definition, example, remark,
  lemma, proposition, and corollary of `main.tex` (Sections 2–5,
  lines 54–934, stopping strictly at `\end{document}` on line 987). Section 1 (Introduction) and
  Section 6 (Concluding remarks) consist solely of mathematical prose; `%`-commented blocks (such
  as the commented remark on lines 68–71 and Proposition `\label{p37}` on lines 482–490) and
  uncompiled post-`\end{document}` draft material (lines 988–1112) are excluded.
- **Formalization notes**: Ten compiled-source statement discrepancies are documented in
  [Formalization Notes](#formalization-notes), each backed by a compiling Lean counterexample on genuine complete
  lattices and partitions satisfying all standing assumptions of the paper together with a proof of
  the sharp amended statement.

## Module Overview & Source Correspondence

### Reusable Infrastructure (`PaperLib.Logic.ManyValued`)

- [`PaperLib/Logic/ManyValued/FuzzySet.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Logic/ManyValued/FuzzySet.lean):
  $L$-fuzzy sets (`FuzzySet.LFuzzySet`), pointwise complete lattice structure, cuts, and level sets.
- [`PaperLib/Logic/ManyValued/LatticeOverlap.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Logic/ManyValued/LatticeOverlap.lean):
  Section 2 definitions and general theory of lattice negators (`IsLatticeNegator`,
  `LatticeNegator`), $L$-fuzzy set connectives (`const`, `core`, `IsNormal`, `characteristic`,
  `compNeg`, `map₂`), overlap maps (`IsOverlapMap`, `OverlapMap`), grouping maps (`IsGroupingMap`,
  `GroupingMap`), De Morgan duality (`IsDualOverlapGrouping`), and concrete constructions
  (`TNorm.toOverlapMap`, `SNorm.toGroupingMap`, `OverlapMap.ofFramePrimeBot`,
  `GroupingMap.ofCoframeCoprimeTop`).
- [`Papers/arxiv_2301_12894/Prerequisites/Logic/ManyValued/LatticeResidual.lean`](Papers/arxiv_2301_12894/Prerequisites/Logic/ManyValued/LatticeResidual.lean):
  Section 2 residuation theory (`OverlapMap.resid`, `GroupingMap.coResid`), Galois connections,
  `OP`/`NP`/`IP`/`EP` characterizations, De Morgan duality of implicators, induced negators
  (`OverlapMap.inducedNegator`, `GroupingMap.inducedNegator`, and two-element involutivity
  theorems), and closed forms on complete linear orders.

### Paper Modules (`Papers.arxiv_2301_12894`)

| Paper Section / Labels | Formalized Results | Lean Module |
|:--- |:--- |:--- |
| Umbrella entrypoint | Re-exports all six paper modules (`Preliminaries`, `EightElemLattice`, `DirectTransform`, `InverseTransform`, `TransformationSystems`, `Counterexamples`) | [`Papers/arxiv_2301_12894/`](Papers/arxiv_2301_12894/) |
| Section 2 (Examples 2.1–2.3, Lemmas 2.1–2.3, dual properties) | 1-to-1 Section 2 recalls, unit-interval Gödel/t-norm/t-conorm connectives, `FiveElemPrimeBot`, Example 2.2–2.3 counterexamples | [`Preliminaries.lean`](Papers/arxiv_2301_12894/Preliminaries.lean) |
| Section 3 (Figure 1) | Eight-element complete distributive lattice `EightElemLattice`, `thetaM`, `etaM`, `ex31Negator`, computable implicators | [`EightElemLattice.lean`](Papers/arxiv_2301_12894/EightElemLattice.lean) |
| Section 3 (`\label{FP}`, `\label{p32a}`–`\label{3.4}`) | `LFuzzyPartition`, direct $F$-transforms, duality & cross-duality (including direct implicator-duality forms), monotonicity, core bounds, `EP` equivariance, join/meet preservation, extremal characterizations, Example 3.1, Remark 3.1, Prop 3.4(ii)–(iii) counterexamples | [`DirectTransform.lean`](Papers/arxiv_2301_12894/DirectTransform.lean) |
| Section 4 (`\label{IT}`, `\label{p41}`–`\label{44}`) | Inverse $F$-transforms, Example 4.1, Remark 4.1, approximation bounds, invariance under direct transforms & idempotence, Prop 4.2(ii) counterexample | [`InverseTransform.lean`](Papers/arxiv_2301_12894/InverseTransform.lean) |
| Section 5 (`\label{UTS}`, Prop 5.1, `\label{p51}`–`\label{p55}`, `\label{p46}`–`\label{p48}`) | `IsUpperTransformSystem` / `UpperTransformSystem`, `IsLowerTransformSystem` / `LowerTransformSystem`, identity systems, singleton decompositions, partition representations, common-partition dualities | [`TransformationSystems.lean`](Papers/arxiv_2301_12894/TransformationSystems.lean) |
| Section 5 | Sharpness counterexamples (`fourElemNonNeutralEP`, `avgProdMinOverlap`, `sqProdUnitInterval`, `finFourRevNegator`, `finThree*`), complete Remark 5.1 specializations, concrete realizations & joint non-vacuity witnesses | [`Counterexamples.lean`](Papers/arxiv_2301_12894/Counterexamples.lean) |
