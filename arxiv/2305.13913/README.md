# Constructions of Constant Dimension Subspace Codes (`arXiv:2305.13913v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yun Li, Hongwei Liu, and Sihem Mesnager, *New Constructions of Constant
Dimension Subspace Codes with Large Sizes* (`arXiv:2305.13913v1`), proved entirely under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies identified while formalizing Yun Li, Hongwei Liu,
and Sihem Mesnager, *New Constructions of Constant Dimension Subspace Codes with Large Sizes*
(`arXiv:2305.13913v1`, `main.tex`). Each item below is backed by
compiling finite-field counterexamples in
[`Papers/arxiv_2305_13913/ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean) and a sharp
repaired formalization.

### 1. Proposition 2.3 (`main.tex`, lines 159–163) and Conjecture 2.4 (`main.tex`, lines 166–170): Dimension Bound $k \ge 2$

- **Compiled source statements**:
  - Proposition 2.3 states that for $U \in \mathcal{G}_q(n, k)$, $\textup{orb}(U)$ has size
    $\frac{q^n - 1}{q - 1}$ and minimum distance $2k - 2$ if and only if $U$ is a Sidon space.
  - Conjecture 2.4 states that for prime power $q$ and positive integers $k$ and $n > 2k$, there
    exists a cyclic constant-dimension code in $\mathcal{G}_q(n, k)$ of size $\frac{q^n - 1}{q - 1}$
    and minimum distance $2k - 2$.
- **Note**: For $k = 1$ and $n \ge 2$, every $1$-dimensional subspace
  $U \in \mathcal{G}_q(n, 1)$ is trivially a Sidon space and has orbit cardinality
  $|\textup{orb}(U)| = \frac{q^n - 1}{q - 1}$, but any two distinct lines in $\textup{orb}(U)$
  intersect in $\{0\}$ and therefore have subspace distance $2k = 2 \neq 0 = 2k - 2$.
- **Compiling counterexamples**:
  `Papers.arxiv_2305_13913.prop2_3_counterexample_dim_one` ($F = \mathbb{F}_2$,
  $K = \mathbb{F}_{2^2}$, $U = F \cdot 1$, showing $\dim_F U = 1$, `IsSidonSpace F U`,
  $|\textup{orb}(U)| = 3$, and `HasMinSubspaceDist 2 (cyclicOrbit F K U)`) and
  `Papers.arxiv_2305_13913.conj2_4_counterexample_dim_one`
  (`¬ SingleOrbitSidonConjecture 2 1 3`) in
  [`ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean).
- **Amended statements**:
  `Papers.arxiv_2305_13913.card_cyclicOrbit_and_hasMinSubspaceDist_iff_isSidonSpace` in
  [`SidonSpace.lean`](Papers/arxiv_2305_13913/SidonSpace.lean) and `Papers.arxiv_2305_13913.singleOrbitSidonConjecture_of_dvd`
  in [`TwoParameterCode.lean`](Papers/arxiv_2305_13913/TwoParameterCode.lean) include the hypothesis $2 \le k$.

### 2. Lemma 3.3 (`main.tex`, lines 296–324): Union Index Range and $(q - 1)$-Power Subgroup

- **Compiled source statement & proof**: Defines $e(q - 1)$ subspaces
  $V_i = \{u + \eta_i u^q \gamma^{l_i} \mid u \in \mathbb{F}_{q^k}\}$ ($i = 1, \dots, e(q - 1)$,
  $\eta_i \in G$, $1 \le l_i \le e$), then writes the union
  $\mathcal{C} = \bigcup_{i=1}^{q-1} \{\alpha V_i \mid \alpha \in \mathbb{F}_{q^n}^*\}$ (omitting
  the factor $e$ in the upper index) and writes in Case 1 (line 316) that
  $(v'/u)^{q - 1} \in \mathbb{F}_q^*$ rather than $(v'/u)^{q - 1} \in \langle \xi^{q - 1} \rangle$.
- **Discrepancies**:
  1. When $e \ge 2$ (e.g. $q = 2, k = 2, r = 5, n = 10$, $e = \lceil 5/2 \rceil - 1 = 2$), a
     union over $q - 1$ orbits has cardinality at most
     $(q - 1)\frac{q^n - 1}{q - 1} = q^n - 1 < e(q^n - 1)$.
  2. For $w \in \mathbb{F}_{q^k}^\times$, $w^{q - 1}$ lies in the subgroup
     $(\mathbb{F}_{q^k}^\times)^{q - 1} = \langle \xi^{q - 1} \rangle$ (the kernel of the
     quotient $G = \mathbb{F}_{q^k}^\times / \langle \xi^{q - 1} \rangle$), not in $\mathbb{F}_q^*$
     in general.
- **Compiling counterexamples**:
  `Papers.arxiv_2305_13913.lem3_3_union_range_card_lt` (proving
  $(q - 1)\frac{q^{rk} - 1}{q - 1} < e(q^{rk} - 1)$ for all $q \ge 2, k \ge 1, r \ge 5$ and
  exhibiting $q = 2, k = 2, r = 5, n = 10$ where the $(q - 1)$-orbit union has size
  $2^{10} - 1 \neq 2(2^{10} - 1)$) and
  `Papers.arxiv_2305_13913.lem3_3_counterexample_pow_not_in_baseField` ($F = \mathbb{F}_3$,
  $E = \mathbb{F}_{3^2}$, primitive $\xi \in E^\times$ with $\xi^{3 - 1} \notin \mathbb{F}_3^\times$)
  in [`ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean).
- **Formalized statement**:
  `Papers.arxiv_2305_13913.oneParamCode` and `Papers.arxiv_2305_13913.oneParamCode_props` in
  [`TwoParameterCode.lean`](Papers/arxiv_2305_13913/TwoParameterCode.lean) take the union over all $e(q - 1)$ pairs
  $(\eta, l) \in T \times \{1, \dots, e\}$ and deduce $\eta_i = \eta_j$ from
  $(v' / u)^{q - 1} \in (E^\times)^{q - 1}$.

### 3. Theorem 3.7 (`main.tex`, lines 391–413): Parameter Coupling in $V_j$, $W_l$, and Set Notation for $U$

- **Compiled source statement**: Defines
  $V_j = \{u + u^q \tau'_j \gamma + (u^q + u)\delta'_j \gamma^2 \mid u \in \mathbb{F}_{q^k}\}$
  ($j = 1, \dots, q^k - 1$) and
  $W_l = \{v + (v^q + v)\tau''_l \gamma + v^q \delta''_l \gamma^2 \mid v \in \mathbb{F}_{q^k}\}$
  ($l = 1, \dots, q^k - 1$) with uncoupled parameters
  $\tau'_j, \tau''_l, \delta'_j, \delta''_l \in \mathbb{F}_{q^k}^*$, and writes
  $U = u + u^q \gamma + u^q \gamma^2$ without set-builder braces. (In addition, Example 3.5 on
  `main.tex` line 345 contains a typographical reference misprint citing Theorem 3.7 where
  Theorem 3.4 is intended.)
- **Note**: Without coupling $\delta'_j$ to $\tau'_j$ and $\delta''_l$ to $\tau''_l$, two
  distinct subspaces in $V_j$ or $W_l$ can fail $\dim(X \cap \alpha Y) \le 1$: for example, when
  $\delta''_1 = (\tau''_1)^2$ and $\delta''_2 = (\tau''_2)^2$ with $\tau''_1 \neq \tau''_2$, the
  $\gamma^3$ equation $\delta''_1 \tau''_2 u^q v + \tau''_1 \delta''_2 u v^q =
  \delta''_1 \tau''_2 u'^q v' + \tau''_1 \delta''_2 u' v'^q$ is a constant multiple
  $(\tau''_1 \tau''_2)$ of the $\gamma$ equation
  $\tau''_1 u^q v + \tau''_2 u v^q = \tau''_1 u'^q v' + \tau''_2 u' v'^q$ and provides no
  additional constraint.
- **Compiling counterexamples**:
  `Papers.arxiv_2305_13913.thm3_7_uncoupled_coeff_degenerate` (establishing
  $\tau_1^2 \tau_2 u^q v + \tau_1 \tau_2^2 u v^q =
  (\tau_1 \tau_2)(\tau_1 u^q v + \tau_2 u v^q)$) and
  `Papers.arxiv_2305_13913.thm3_7_uncoupled_cross_collision` (instantiating
  $F = \mathbb{F}_2$, $E = \mathbb{F}_{2^2}$, $r = 5$ with a degree-$5$ irreducible root $\gamma$,
  showing $W(1, 1) \neq W(\omega, \omega^2)$ yet
  $\dim_F(W(1, 1) \cap \alpha W(\omega, \omega^2)) \ge 2$) in
  [`ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean).
- **Formalized statement**:
  `Papers.arxiv_2305_13913.fourFamSubspace2` ($\delta'_j = \tau'_j$),
  `Papers.arxiv_2305_13913.fourFamSubspace3` ($\delta''_l = \tau''_l$),
  `Papers.arxiv_2305_13913.fourFamSubspace4` ($U = \{u + u^q \gamma + u^q \gamma^2 \mid u \in \mathbb{F}_{q^k}\}$),
  and `Papers.arxiv_2305_13913.theorem3_7` in [`FourFamilyCode.lean`](Papers/arxiv_2305_13913/FourFamilyCode.lean)
  obtain $q^{2k}$ pairwise distinct Sidon spaces with minimum subspace distance $2k - 2$.

### 4. Theorem 3.11, Table 1, and Example 3.12 (`main.tex`, lines 122, 490–512): Codeword Dimension, Cross-Subspace Exponent Range, and Parameter Non-Collision

- **Compiled source statement**: For $n = rk$ ($r > 4$) and $e = \lceil r/4 \rceil - 1$, defines
  $U_i = \{a + u\gamma + (u^q + \delta_i u)\gamma^{l_i} \mid a \in \mathbb{F}_q, u \in \mathbb{F}_{q^k}\}$
  ($i = 1, \dots, e q^k$, $\delta_i \in \mathbb{F}_{q^k}$, $2 \le l_i \le e$), states in
  Table 1 and Theorem 3.11 that $\mathcal{C} \subseteq \mathcal{G}_q(n, k)$ has cardinality
  $e q^k \frac{q^n - 1}{q - 1}$ and minimum distance $2k$, and instantiates at $r = 5$ in
  Example 3.12.
- **Discrepancies**:
  1. *Codeword dimension ($k + 1$ rather than $k$)*: Since $1, \gamma, \gamma^{l_i}$ are
     $\mathbb{F}_{q^k}$-linearly independent for $2 \le l_i < r$, each $U_i = \mathbb{F}_q \oplus U'_i$
     has $\mathbb{F}_q$-dimension $k + 1$ rather than $k$, yielding minimum subspace distance
     $2(k + 1) - 2 = 2k$.
  2. *Cross-subspace exponent bounds ($3 \le l_i$, $2l_i < r$, $l_1 + 1 \neq l_2$)*: While a single
     augmented subspace $U_{\delta, l} = \mathbb{F}_q + U'_{\delta, l}$ is a Sidon space for all
     $2 \le l$ with $2l < r$ (`lemma3_10`), Theorem 3.11 (`main.tex`, line 506) applies
     Lemma 3.9 (`main.tex`, line 430) to distinct pairs $U'_i, U'_j$, which requires the
     cross-subspace sum $\mathbb{F}_q + (U'_i + U'_j) + U'_i U'_j$ to be an internal direct sum and
     requires $\dim_{\mathbb{F}_q}(U_i \cap \alpha U_j) \le 1$ across shifts
     $\alpha \in \mathbb{F}_{q^n}^\times$. At $l_1 = l_2 = 2$ ($r = 9$,
     $\delta_1 = 1 \neq \omega = \delta_2$), $\omega \gamma^2 \in (U'_1 + U'_2) \cap U'_1 U'_2$
     is nonzero, violating the internal direct-sum condition; and at $l_1 = 2, l_2 = 3$ ($r = 13$,
     $\delta_1 = \omega \neq \omega^2 = \delta_2$, $\alpha = (1 + \omega^2\gamma)^{-1}$),
     $U_{\omega, 2} \cap \alpha U_{\omega^2, 3}$ contains both $1$ and $\gamma + \omega^2\gamma^2$,
     giving $\dim_{\mathbb{F}_2}(U_{\omega, 2} \cap \alpha U_{\omega^2, 3}) \ge 2$ and violating
     minimum subspace distance $2k = 4$. Avoiding exponent collisions among
     $\{1, \gamma, \gamma^2, \gamma^{l_1}, \gamma^{l_2}, \gamma^{l_1 + 1}, \gamma^{l_2 + 1},
     \gamma^{l_1 + l_2}\}$ below $r$ requires $3 \le l_i$, $2l_i < r$, and $l_1 + 1 \neq l_2$.
  3. *Empty index range at $r = 5$ (Example 3.12)*: At $r = 5$, $e = \lceil 5/4 \rceil - 1 = 1$, so
     $\{l \in \mathbb{N} \mid 2 \le l \le e\}$ is empty (`0` subspaces instead of $e q^k$); the
     first valid extension degree with $3 \le l$ and $2l < r$ is $r = 7$ ($L = \{3\}$), and the
     first multi-exponent odd set is $r = 11$ ($L = \{3, 5\}$).
  4. *Cross-exponent parameter collision*: `main.tex` line 502 asserts $U'_i \cap U'_j = \{0\}$
     whenever $l_i \neq l_j$, whereas if $l_1 \neq l_2$ and $\delta_1 = \delta_2 = -v^{q - 1}$ for
     some $v \in \mathbb{F}_{q^k}^\times$ (for instance $v = 1$, $\delta_1 = \delta_2 = -1$), then
     $v\gamma \in U'_{\delta_1, l_1} \cap U'_{\delta_2, l_2}$ is nonzero, so
     $U'_{\delta_1, l_1} \cap U'_{\delta_2, l_2} \neq \{0\}$,
     $\dim_{\mathbb{F}_q}(U_{\delta_1, l_1} \cap U_{\delta_2, l_2}) \ge 2$, and the subspace
     distance is at most $2k - 2 < 2k$. Conversely, whenever $l_1 \neq l_2$ and either
     $\delta_1 \neq \delta_2$ or $\delta_1 \notin \{-v^{q - 1} \mid v \in \mathbb{F}_{q^k}^\times\}$,
     $U'_{\delta_1, l_1} \cap U'_{\delta_2, l_2} = \{0\}$ holds, allowing all $q^k$ parameters
     $\delta \in \mathbb{F}_{q^k}$ at $l_0 = \min L$ together with all
     $q^k - \frac{q^k - 1}{q - 1}$ non-colliding parameters at each $l \in L \setminus \{l_0\}$.
- **Compiling counterexamples**:
  `Papers.arxiv_2305_13913.lem3_10_empty_range_at_r_five`,
  `Papers.arxiv_2305_13913.thm3_11_not_directSum_at_l_eq_two`,
  `Papers.arxiv_2305_13913.thm3_11_cross_collision_at_l_eq_two`,
  `Papers.arxiv_2305_13913.thm3_11_cross_collision_ne_exp`,
  `Papers.arxiv_2305_13913.thm3_11_subspace_dim_eq_succ`, and
  `Papers.arxiv_2305_13913.thm3_11_codeword_dim_eq_succ` in
  [`ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean).
- **Amended statements**:
  `Papers.arxiv_2305_13913.lemma3_10` in
  [`BaseFieldAugmentation.lean`](Papers/arxiv_2305_13913/BaseFieldAugmentation.lean) (proved for all $2 \le l$ with
  $2l < r$) and
  `Papers.arxiv_2305_13913.theorem3_11_of_subset`, `Papers.arxiv_2305_13913.theorem3_11`,
  `Papers.arxiv_2305_13913.exists_theorem3_11_code`, and
  `Papers.arxiv_2305_13913.example3_12` in [`AugmentedSidonCode.lean`](Papers/arxiv_2305_13913/AugmentedSidonCode.lean).

## Source & Attribution

- **Title**: *Constructions of Constant Dimension Subspace Codes* (compiled LaTeX title: *New
  Constructions of Constant Dimension Subspace Codes with Large Sizes*)
- **Author(s)**: Yun Li, Hongwei Liu, Sihem Mesnager
- **Copyright**: Copyright © 2023 Yun Li, Hongwei Liu, Sihem Mesnager (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.13913 (`arXiv:2305.13913v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, propositions, lemmas, theorems, and worked parameter
examples in Sections 1–3 of `arXiv:2305.13913v1` under standard Lean axioms:

- **Section 1 & Proposition 2.1**: cyclic shifts $\alpha U$, cyclic orbits
  $\textup{orb}(U)$, minimum subspace distance $d(\mathcal{C})$, stabilizer subfields, and the
  orbit-cardinality criterion $|\textup{orb}(U)| = (q^n - 1)/(q^d - 1)$.
- **Section 2 (Definition 2.2, Proposition 2.3, Conjecture 2.4, Proposition 2.5,
  Proposition 2.6)**: Sidon spaces, single-orbit equivalence for $k \ge 2$, the Trautmann et
  al. existence conjecture stated as the explicit `Prop` predicate `SingleOrbitSidonConjecture`
  (and proved in the multiple-degree case $k \mid n$, $k \ge 2$, $n > 2k$), cross-orbit
  intersection characterization $\dim_F(U \cap \alpha V) \le 1$, and sums of Sidon spaces under
  internal direct-sum decomposition $(U + V)^2 = U^2 \oplus UV \oplus V^2$.
- **Section 3 (Lemma 3.1, Lemma 3.3, Theorem 3.4, Example 3.5, Lemma 3.6, Theorem 3.7,
  Example 3.8, Lemma 3.9, Lemma 3.10, Theorem 3.11, Example 3.12)**:
  1. Two-parameter and one-parameter Sidon families combined with $\textup{orb}(\mathbb{F}_{q^k})$
     to obtain cyclic constant-dimension-$k$ codes of minimum distance $2k - 2$ and cardinality
     $e q^k (q^n - 1) + \frac{q^n - 1}{q^k - 1}$ for $n = rk$ ($r > 2$, $e = \lceil r/2 \rceil - 1$),
     together with lower bounds on $A_q(n, k, 2k - 2)$ and the $q = 4, k = 5, n = 15$ instance.
  2. Four-family Sidon construction of $q^{2k}$ orbits for $n = rk$ ($r > 4$) yielding cyclic
     constant-dimension-$k$ codes of minimum distance $2k - 2$ and cardinality
     $q^{2k} \frac{q^n - 1}{q - 1}$, together with lower bounds on $A_q(n, k, 2k - 2)$ and the
     $q = 16, k = 14, n = 70$ instance.
  3. Base-field augmentation $U_{\delta, l} = \mathbb{F}_q \oplus U'_{\delta, l}$ yielding cyclic
     constant-dimension-$(k + 1)$ codes of minimum distance $2k$ and cardinality
     $\bigl(q^k + (|L| - 1)\bigl(q^k - \frac{q^k - 1}{q - 1}\bigr)\bigr)\frac{q^n - 1}{q - 1}$
     for any nonempty valid exponent set $L$, together with lower bounds on $A_q(n, k + 1, 2k)$ and
     concrete parameter analysis at $q = 16, k = 14$ ($r = 5$ vs. $r = 7$ and $r = 11$).

Boundary and index discrepancies in the source statements are documented with compiling finite-field
counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Source Section / Statement | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1, Proposition 2.1 | [`CyclicOrbit.lean`](Papers/arxiv_2305_13913/CyclicOrbit.lean) | `cyclicShift`, `cyclicOrbit`, `IsCyclicSubspaceCode`, `HasMinSubspaceDist`, `stabilizerSubfield`, `card_cyclicOrbit_eq_iff_isLargestSubfieldLinear` |
| Definition 2.2, Proposition 2.3, Proposition 2.5 | [`SidonSpace.lean`](Papers/arxiv_2305_13913/SidonSpace.lean) | `IsSidonSpace`, `card_cyclicOrbit_and_hasMinSubspaceDist_iff_isSidonSpace`, `finrank_inf_cyclicShift_le_one_iff`, `multiOrbitCode_card_and_isMinDistCode` |
| Proposition 2.6 | [`SidonSpaceSum.lean`](Papers/arxiv_2305_13913/SidonSpaceSum.lean) | `IsInternalDirectSum3`, `disjoint_of_isInternalDirectSum3_mul`, `IsSidonSpace.sup_of_directSum` |
| Section 3 tower & coset setup | [`FieldTowerBasis.lean`](Papers/arxiv_2305_13913/FieldTowerBasis.lean) | `linearIndependent_powers_of_root_irreducible`, `IsPowTransversal`, `exists_isPowTransversal`, `exists_fieldTower_and_irreducible_root` |
| Conjecture 2.4, Lemma 3.1, Lemma 3.3, Theorem 3.4, Example 3.5 | [`TwoParameterCode.lean`](Papers/arxiv_2305_13913/TwoParameterCode.lean) | `SingleOrbitSidonConjecture`, `singleOrbitSidonConjecture_of_dvd`, `twoParamCode_props`, `oneParamCode_props`, `theorem3_4`, `theorem3_4_le_maxCodeCard`, `example3_5` |
| Lemma 3.6, Theorem 3.7, Example 3.8 | [`FourFamilyCode.lean`](Papers/arxiv_2305_13913/FourFamilyCode.lean) | `fourFamSubspace`, `fourFamSubspace_injective`, `lemma3_6`, `theorem3_7`, `exists_theorem3_7_code`, `theorem3_7_le_maxCodeCard`, `example3_8` |
| Lemma 3.9, Lemma 3.10 | [`BaseFieldAugmentation.lean`](Papers/arxiv_2305_13913/BaseFieldAugmentation.lean) | `baseFieldSubmodule`, `lemma3_9`, `augSidonCore`, `augSidonSubspace`, `augSidonCore_isSidonSpace`, `lemma3_10` |
| Theorem 3.11, Example 3.12 | [`AugmentedSidonCode.lean`](Papers/arxiv_2305_13913/AugmentedSidonCode.lean) | `oddAugExpSet`, `AugGoodParam`, `natCard_augGoodParam`, `theorem3_11_of_subset`, `theorem3_11`, `exists_theorem3_11_code`, `theorem3_11_le_maxCodeCard`, `example3_12` |
| Source discrepancy counterexamples | [`ErrataCounterexamples.lean`](Papers/arxiv_2305_13913/ErrataCounterexamples.lean) | `prop2_3_counterexample_dim_one`, `conj2_4_counterexample_dim_one`, `lem3_3_union_range_card_lt`, `lem3_3_counterexample_pow_not_in_baseField`, `thm3_7_uncoupled_coeff_degenerate`, `thm3_7_uncoupled_cross_collision`, `lem3_10_empty_range_at_r_five`, `thm3_11_not_directSum_at_l_eq_two`, `thm3_11_cross_collision_at_l_eq_two`, `thm3_11_cross_collision_ne_exp`, `thm3_11_subspace_dim_eq_succ`, `thm3_11_codeword_dim_eq_succ` |
| Umbrella import | [`Papers/arxiv_2305_13913/`](Papers/arxiv_2305_13913/) | Re-exports all modules in `Papers.arxiv_2305_13913` |
