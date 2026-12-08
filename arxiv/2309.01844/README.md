# Effectiveness of Walker's Cancellation Theorem (`arXiv:2309.01844`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Layth Al-Hellawi, Rachael Alvir, Barbara F. Csima, and Xinyue Xie, *"Effectiveness of Walker's Cancellation Theorem"* ([`arXiv:2309.01844`](https://arxiv.org/abs/2309.01844), compiled source `Draft2.tex`). All declarations reside in `namespace Papers.arxiv_2309_01844` and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.

## Source & Attribution

- **Title**: *Effectiveness of Walker's Cancellation Theorem*
- **Author(s)**: Layth Al-Hellawi, Rachael Alvir, Barbara F. Csima, Xinyue Xie
- **Copyright**: Copyright © 2023 Layth Al-Hellawi, Rachael Alvir, Barbara F. Csima, Xinyue Xie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01844 (`arXiv:2309.01844v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all theorems, lemmas, and claims from Sections 1–3 of `Draft2.tex` (`Theorem 1.1`, `Theorem 1.2` Parts 1–2, `Theorem 1.3`, `Theorem 2.1`, `Lemma 2.2`, `Lemma 2.3`, `Lemma 2.4`, `Lemma 2.5`, `Claim 2.5.1`, `Theorem 2.6`, `Theorem 3.1`, and `Theorem 3.2`), together with exact Turing equivalence of the upper-bound operator with $\mathbf{0}'$ (`TuringDegree.halting`) and joint non-vacuity witnesses on $\mathbb{Z}_2 \times \mathbb{Z}$. Section 4 (`Open Problems`, lines 585–610) poses three open research questions rather than proved claims.
- **Partial vs. total uniform operators**: Checking whether arbitrary code indices $(e, a, b, g, h, r)$ encode a valid abelian group decomposition $E = A \oplus G = B \oplus H$ with $A \cong B$ of rank $r$ is not $\mathbf{0}'$-decidable, so the constructive $\mathbf{0}'$-computable upper-bound operator [`mainCancelFun`](Papers/arxiv_2309_01844/MainTheorem.lean) is formalized as a partial $\mathbf{0}'$-recursive function `ℕ⁶ →. ℕ` converging to a valid isomorphism index on every valid instance (`RecursiveIn {(∅ : Set ℕ).jump.oracle} mainCancelFun`). The lower-bound theorem ([`main_theorem`](Papers/arxiv_2309_01844/MainTheorem.lean), [`RankLowerBound.lean`](Papers/arxiv_2309_01844/RankLowerBound.lean), [`GeneratorLowerBound.lean`](Papers/arxiv_2309_01844/GeneratorLowerBound.lean)) proves $\emptyset' \le_T F$ for both partial operators (`ℕ⁶ →. ℕ`) and total functions (`ℕ⁶ → ℕ`).
- **Source discrepancies**: Three statement/proof discrepancies in `Draft2.tex` (Lemma 2.2 finite-cyclic splitting, Lemma 2.3 Case 2 at $u = 0$, and Lemma 2.4 $\omega$-vs-$\mathbb{Z}$ search) are verified false as written via machine-checked counterexamples and repaired cleanly; see [Formalization Notes](#formalization-notes).

## Source-to-Lean Correspondence

| Compiled Source Item (`Draft2.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Standing computability conventions & $C_a$ (L70–142) | `evalCode`, `pfunOracle`, `funOracle`, `IsCompSetIndex`, `compSet` | [`Defs.lean`](Papers/arxiv_2309_01844/Defs.lean) |
| Computable groups $\mathcal{G}_e$, subgroups & isomorphisms (L90–142) | `IsCompAbelianGroupIndex`, `CompGroup`, `IsCompSubgroupIndex`, `compSubgroup`, `IsGroupIsoIndex`, `IsSubgroupGeneratorList` | [`NumberedGroups.lean`](Papers/arxiv_2309_01844/NumberedGroups.lean) |
| Theorem 1.1: Walker's Cancellation Theorem (L63–65) | `walker_cancellation_theorem` | [`WalkerAlgebra.lean`](Papers/arxiv_2309_01844/WalkerAlgebra.lean) |
| Theorem 1.2 Part 1: Deveau non-uniform cancellation (L108–110) | `deveau_nonuniform_cancellation` | [`MainTheorem.lean`](Papers/arxiv_2309_01844/MainTheorem.lean) |
| Theorem 1.2 Part 2: Deveau uniform finite cancellation (L116–117) | `deveauUniformCancelIndex`, `deveau_uniform_finite_cancellation` | [`DeveauUniform.lean`](Papers/arxiv_2309_01844/DeveauUniform.lean) |
| Theorem 1.3 (, L135–142, L571–578) | `main_theorem`, `mainCancelFun_turingDegree_eq_halting`, `mainCancelFun_turingEquivalent_zeroJump` | [`MainTheorem.lean`](Papers/arxiv_2309_01844/MainTheorem.lean) |
| Theorem 2.1 (, L185–187) | `cyclicCancelFun`, `cyclic_walker_cancellation`, `cyclicCancelFun₆`, `cyclic_walker_cancellation_6arg` | [`CyclicCancellation.lean`](Papers/arxiv_2309_01844/CyclicCancellation.lean) |
| Lemma 2.2 (, L202–211) | `lemma_2_2_finite_cyclic_counterexample`, `torsionFree_cyclic_inter_decomposition`, `addOrderOf_eq_of_cyclic_inter_split`, `exists_common_complement_of_prime_pow_cyclic` | [`WalkerAlgebra.lean`](Papers/arxiv_2309_01844/WalkerAlgebra.lean) |
| Lemma 2.3 (, L219–279) | `findSplitGenerator`, `findUV`, `findUV_spec_of_torsionFree` (`lemma_2_3_case2_zero_counterexample` in `ErrataChecks`) | [`CyclicSplitting.lean`](Papers/arxiv_2309_01844/CyclicSplitting.lean) |
| Lemma 2.4 (, L283–289) | `cyclicInterIsoIndex`, `isGroupIsoIndex_cyclicInterIsoIndex` (`lemma_2_4_nat_search_counterexample` in `ErrataChecks`) | [`CyclicSplitting.lean`](Papers/arxiv_2309_01844/CyclicSplitting.lean) |
| Claim 2.5.1 (, L324–397) | `claim_2_5_1_not_generates_iff_det_ne_unit`, `isInternal_of_generates_modulo_torsion` | [`WalkerAlgebra.lean`](Papers/arxiv_2309_01844/WalkerAlgebra.lean) |
| Lemma 2.5 (, L303–406) | `invariantFactorGenerators`, `cyclic_decomposition_of_compSubgroup`, `cyclic_decomposition_of_compGroup` | [`InvariantDecomposition.lean`](Papers/arxiv_2309_01844/InvariantDecomposition.lean), [`InvariantFactorSearch.lean`](Papers/arxiv_2309_01844/InvariantFactorSearch.lean) |
| Theorem 2.6 (, L411–426) | `mainCancelIter`, `mainCancelFun`, `main_theorem_part_1` | [`MainCancelLoop.lean`](Papers/arxiv_2309_01844/MainCancelLoop.lean), [`MainTheorem.lean`](Papers/arxiv_2309_01844/MainTheorem.lean) |
| Theorem 3.1 (, L433–464) | `uniform_walker_cancellation_lower_bound_pfun`, `uniform_walker_cancellation_lower_bound` | [`RankLowerBound.lean`](Papers/arxiv_2309_01844/RankLowerBound.lean) |
| Theorem 3.2 (, L476–567) | `uniform_walker_cancellation_lower_bound_with_generators_pfun`, `uniform_walker_cancellation_lower_bound_with_generators` | [`GeneratorLowerBound.lean`](Papers/arxiv_2309_01844/GeneratorLowerBound.lean) |

## Module Map

- [`Papers/arxiv_2309_01844/`](Papers/arxiv_2309_01844/): root module importing all 16 leaf modules.
- [`Defs.lean`](Papers/arxiv_2309_01844/Defs.lean): acceptable Gödel numbering `evalCode`, s-m-n combinators, `pfunOracle`/`funOracle`, $\mathbf{0}'$-decision and selectors, and computable sets `compSet`.
- [`NumberedGroups.lean`](Papers/arxiv_2309_01844/NumberedGroups.lean): numbered computable abelian groups `CompGroup`, computable subgroups `compSubgroup`, restriction, isomorphism indices `IsGroupIsoIndex`, and uniform numbering constructors.
- [`WalkerAlgebra.lean`](Papers/arxiv_2309_01844/WalkerAlgebra.lean): classical Walker Cancellation Theorem, Lemma 2.2 counterexample and torsion-free repair, Cohn's prime-power common-complement exchange, Claim 2.5.1 matrix criterion, and internal direct-sum assembly.
- [`FiniteCyclicCancellation.lean`](Papers/arxiv_2309_01844/FiniteCyclicCancellation.lean): internal list-tail decompositions `IsInternalListTail`, subgroup map/inversion indices, and head/tail cyclic peeling indices.
- [`FinitePrimePowerCancel.lean`](Papers/arxiv_2309_01844/FinitePrimePowerCancel.lean): computable prime-power cyclic cancellation implementing Cohn's three-candidate search (`cancelPrimePowIndex`, `cancelPrimePowListIndex`).
- [`FiniteCompositeCancel.lean`](Papers/arxiv_2309_01844/FiniteCompositeCancel.lean): Chinese Remainder primary decomposition and composite finite cyclic cancellation (`cancelCompositeCyclicIndex`).
- [`DeveauUniform.lean`](Papers/arxiv_2309_01844/DeveauUniform.lean): Deveau's uniform computable finite cancellation theorem (Theorem 1.2 Part 2).
- [`InvariantDecomposition.lean`](Papers/arxiv_2309_01844/InvariantDecomposition.lean): $\mathbf{0}'$-computable torsion subgroup enumeration (`findTorsionList`) and computable finite invariant-factor search (`decomposeFiniteTorsion`).
- [`InvariantFactorSearch.lean`](Papers/arxiv_2309_01844/InvariantFactorSearch.lean): $\mathbf{0}'$-computable free generator search (`findFreeGenerators`) and full invariant-factor decomposition (Lemma 2.5).
- [`CyclicSplitting.lean`](Papers/arxiv_2309_01844/CyclicSplitting.lean): $\mathbf{0}'$-computable splitting generator search (Lemma 2.3) and computable intersection isomorphism index (Lemma 2.4).
- [`CyclicCancellation.lean`](Papers/arxiv_2309_01844/CyclicCancellation.lean): $\mathbf{0}'$-computable cyclic cancellation operator `cyclicCancelFun` covering trivial, finite cyclic, and infinite cyclic summands (Theorem 2.1).
- [`MainCancelLoop.lean`](Papers/arxiv_2309_01844/MainCancelLoop.lean): bounded $(k + r)$-step inductive cyclic-peeling loop `mainCancelIter` for Theorem 2.6.
- [`RankLowerBound.lean`](Papers/arxiv_2309_01844/RankLowerBound.lean): stagewise $\mathbb{Q}^2$ coding proof of the $\emptyset'$ lower bound when rank is supplied (Theorem 3.1).
- [`GeneratorLowerBound.lean`](Papers/arxiv_2309_01844/GeneratorLowerBound.lean): stagewise $\mathbb{Q}^3$ coding proof of the $\emptyset'$ lower bound when both rank and equal-length generator tuples for $A$ and $B$ are supplied (Theorem 3.2).
- [`ErrataChecks.lean`](Papers/arxiv_2309_01844/ErrataChecks.lean): machine-checked counterexamples for Lemma 2.3 Case 2 and Lemma 2.4 together with a computable numbering `νMix` of $\mathbb{Z}_2 \times \mathbb{Z}$ and joint non-vacuity checks.
- [`MainTheorem.lean`](Papers/arxiv_2309_01844/MainTheorem.lean): main uniform $\mathbf{0}'$-computable operator `mainCancelFun`, Theorem 2.6, Theorem 1.2 Part 1, exact Turing degree $\mathbf{0}'$ equivalence, Theorem 1.3, and rank-0/rank-1 joint non-vacuity witnesses on $\mathbb{Z}_2 \times \mathbb{Z}$.

## Verification

Verified on the frozen repository state under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2309_01844'
lake exe axioms --module 'Papers.arxiv_2309_01844'
```

## Formalization Notes

Formalization of Layth Al-Hellawi, Rachael Alvir, Barbara F. Csima, and Xinyue Xie, *"Effectiveness of Walker's Cancellation Theorem"* (`arXiv:2309.01844`, compiled source `Draft2.tex`).

Below are the mathematical discrepancies encountered in the compiled preprint together with machine-checked counterexamples satisfying all standing assumptions and the repaired theorems formalized in Lean 4.

### 1. Lemma 2.2 (, `Draft2.tex`, lines 202–211)

- **Compiled statement**: Assumes $E = A \oplus G = B \oplus H$ with $A \cong B$ cyclic, and claims there exist $u \in G$ and $v \in H$ such that $G = \langle u \rangle \oplus D \cong \langle v \rangle \oplus D = H$ where $D = G \cap H$.
- **Discrepancy**: From $G/D \cong (G + H)/H \le E/H \cong B$, the quotient $G/D$ is indeed cyclic, so choosing $u \in G$ with $G/D = \langle u + D \rangle$ gives $G = \langle u \rangle + D$. However, $\langle u \rangle \cap D$ need not be trivial when $G/D$ is a nontrivial finite cyclic group: $D$ need not be a direct summand of $G$ or $H$. The argument holds when $A$ (or $G/D$) is torsion-free cyclic (in which case $\mathbb{Z}$ splits off from $G$ over $D$), whereas the finite cyclic case requires a different cancellation construction (such as Cohn's prime-power common-complement exchange across $\{A, B, \langle a_0 + b_0 \rangle\}$).
- **Machine-checked counterexample** ([`lemma_2_2_finite_cyclic_counterexample`](Papers/arxiv_2309_01844/WalkerAlgebra.lean)): On $E = \mathbb{Z}_2 \times \mathbb{Z}$, take
  $$A = B = \mathbb{Z}_2 \times \{0\}, \qquad G = \{0\} \times \mathbb{Z}, \qquad H = \langle (1, 1) \rangle.$$
  All hypotheses of Lemma 2.2 hold ($E = A \oplus G = B \oplus H$, $A \cong B \cong \mathbb{Z}_2$ cyclic), yet $G \cap H = \{0\} \times 2\mathbb{Z}$ has index $2$ in both $G$ and $H$ and admits no complement in either $G$ or $H$.
- **Verified repair**:
  - Torsion-free cyclic $A \cong B$: [`torsionFree_cyclic_inter_decomposition`](Papers/arxiv_2309_01844/WalkerAlgebra.lean) proves the existence of $u \in G, v \in H$ splitting $G = \langle u \rangle \oplus (G \cap H)$ and $H = \langle v \rangle \oplus (G \cap H)$.
  - Arbitrary cyclic $A \cong B$: [`exists_common_complement_of_prime_pow_cyclic`](Papers/arxiv_2309_01844/WalkerAlgebra.lean) and [`cancelCompositeCyclicIndex`](Papers/arxiv_2309_01844/FiniteCompositeCancel.lean) handle finite cyclic cancellation directly by primary decomposition and Cohn's three-candidate prime-power exchange, yielding the full cyclic $\mathbf{0}'$-cancellation result [`cyclic_walker_cancellation`](Papers/arxiv_2309_01844/CyclicCancellation.lean).

### 2. Proof of Lemma 2.3, Case 2 (, `Draft2.tex`, lines 265–272)

- **Compiled proof**: When $G/D$ is infinite cyclic or trivial, the proof asserts that for every $u \in (G - H) \cup \{0\}$,
  $$u + D \text{ is not a generator of } G/D \iff \exists \tilde{u} \in G - H,\, \exists n \in \omega\,[(u - n \cdot \tilde{u}) \in D \land n > 1].$$
- **Discrepancy**: At $u = 0 \in (G - H) \cup \{0\}$ in the case $G/D \cong \mathbb{Z}$, the coset $0 + D$ does not generate $G/D$. Yet $0 - n \cdot \tilde{u} \in D$ with $n > 1$ implies $n \cdot (\tilde{u} + D) = D$ in the torsion-free quotient $G/D \cong \mathbb{Z}$, forcing $\tilde{u} \in D = G \cap H \subseteq H$, which contradicts $\tilde{u} \in G - H$.
- **Machine-checked counterexample** ([`lemma_2_3_case2_zero_counterexample`](Papers/arxiv_2309_01844/ErrataChecks.lean)): On $E = \mathbb{Z} \times \mathbb{Z}$ with $A = B = \mathbb{Z} \times \{0\}$, $G = \{0\} \times \mathbb{Z}$, and $H = \langle (1, 1) \rangle$, we have $E = A \oplus G = B \oplus H$, $A \cong B \cong \mathbb{Z}$, $D = G \cap H = \{0\}$, and $G/D \cong \mathbb{Z}$ infinite cyclic. At $u = (0, 0) \in (G \setminus H) \cup \{0\}$, $u + D$ fails to generate $G/D$, while no $\tilde{u} \in G \setminus H$ and $n > 1$ satisfy $0 - n \cdot \tilde{u} \in D$.
- **Verified repair**: [`findSplitGenerator`](Papers/arxiv_2309_01844/CyclicSplitting.lean) first decides $G \subseteq H$ using $\mathbf{0}'$ (returning $u = 0$ when $G/D$ is trivial) and otherwise restricts candidate generators to $G \setminus H$, where the divisibility criterion holds cleanly.

### 3. Proof of Lemma 2.4 (, `Draft2.tex`, lines 283–289)

- **Compiled proof**: Given $g \in G$ and $G = U \oplus D$ with $U = \langle u \rangle$, the proof writes that there exists a unique $k \in \omega$ such that $g = ku + d$ for some $d \in D$, and defines a computable isomorphism $f : G \to H$ by searching for $k$ until $(g - ku) \in D$.
- **Discrepancy**: When $U$ is infinite cyclic, $U \cong \mathbb{Z}$ rather than $\omega$, so $k$ ranges over $\mathbb{Z}$ (positive and negative integers) rather than $\omega = \mathbb{N}$. For elements such as $g = -u \in G$, searching only over $k \in \omega$ never terminates.
- **Machine-checked counterexample** ([`lemma_2_4_nat_search_counterexample`](Papers/arxiv_2309_01844/ErrataChecks.lean)): On the same $E = \mathbb{Z} \times \mathbb{Z}$ configuration with $u_0 = (0, 1) \in G$ and $g_0 = (0, -1) \in G$, we have $G = \langle u_0 \rangle \oplus (G \cap H)$, yet no $k \in \mathbb{N}$ satisfies $g_0 - k \cdot u_0 \in G \cap H$, whereas $k = -1 \in \mathbb{Z}$ witnesses it.
- **Verified repair**: [`cyclicInterIsoIndex`](Papers/arxiv_2309_01844/CyclicSplitting.lean) searches over integers $k \in \mathbb{Z}$ (`interSearchK`), giving a computable isomorphism index for both finite and infinite cyclic $U$.

### 4. Minor Typographical Note (`Draft2.tex`, line 412)

- In the statement of Theorem 2.6 (, `Draft2.tex`, line 412), the conclusion writes `\varphi_{F(e,a,b,g,h,r,i)}` with a stray seventh argument `,i`, whereas the same sentence, Theorem 1.3 (`Draft2.tex`, lines 139 and 575), and the proof of Theorem 2.6 (`Draft2.tex`, line 416) consistently use the six-argument function $F(e,a,b,g,h,r)$. This is a typographical slip rather than a mathematical discrepancy; [`main_theorem_part_1`](Papers/arxiv_2309_01844/MainTheorem.lean) uses the six-argument operator `mainCancelFun (e, a, b, g, h, r)`.
