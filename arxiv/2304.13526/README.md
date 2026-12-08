# A More General Framework Than the $\delta$-Primary Hyperideals (`arXiv:2304.13526`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title:** *A more general framework than the $\delta$-primary hyperideals* (`A more general framework than the delta-primary hyperideals`)
- **Author:** M. Anbarloei
- **Source:** `arXiv:2304.13526` (`v1`, submitted 2023-04-26), <https://arxiv.org/abs/2304.13526>
- **Original Copyright & License:** Copyright (c) 2023 M. Anbarloei. Licensed under the Creative Commons Attribution 4.0 International License (`CC BY 4.0`, <https://creativecommons.org/licenses/by/4.0/>), provided without warranties of any kind (see <https://creativecommons.org/licenses/by/4.0/legalcode>, Section 5).
- **Adaptation & Non-Endorsement Notice:** This directory and root module constitute an adapted work (an AI-generated Lean 4 formalization translating and formalizing the definitions, examples, theorems, corollaries, and proofs of `arXiv:2304.13526v1`, together with sharp repaired theorems and compiled counterexamples where source statements omit edge-case hypotheses). No endorsement by the original author(s) is implied.

## Scope

This package formalizes 100% of the numbered definitions, examples, theorems, and corollaries (`2.1` through `2.39`) of `main.tex` over the general `PaperLib` commutative Krasner $(m, n)$-hyperring hierarchy (`Hyperstructure.CommKrasnerMNHyperring m n G` and `Hyperstructure.Hyperideal m n G` for arbitrary arities $m \ge 2, n \ge 2$):

- **Foundations & expansions (`Defs.lean`):** Hyperideal expansions (`HyperidealExpansion`), canonical expansions $\delta_0$ (`delta0`), $\delta_1 = \operatorname{rad}$ (`delta1`), $\delta_G$ (`deltaTop`), quotient expansions $\delta_q$ (`quotientExpansion`), binary and finite product expansions (`prodExpansion`, `piExpansion`), intersection preservation (`IsIntersectionPreserving`), property $(\mathfrak{P})$ (`HasPropertyP`), $\delta\delta'$-homomorphisms (`IsDeltaHom`), unital subhyperrings (`Subhyperring`), and all absorption and $\delta$-zero classes.
- **Hierarchy, concrete multivalued models & basic properties (`BasicProperties.lean`):** Implication chain $n$-ary prime $\Rightarrow$ $\delta$-primary $\Rightarrow$ $(t, n)$-absorbing $\delta$-primary $\Rightarrow$ $(t, n)$-absorbing $\delta$-semiprimary (Example 2.2), the multivalued unit-interval Krasner $(2, 2)$-hyperring $([0, 1], \boxplus, \cdot)$ with $Q = [0, 1/2]$ (Example 2.3), the quotient Krasner $(2, 2)$-hyperring $\mathbb{Z}_{12} / \{1, 5, 7, 11\}$ with $Q = \{\bar{0}, \bar{2}, \bar{4}, \bar{6}\}$ (Example 2.11), radical stability (Theorem 2.4, Corollary 2.5), principal-hyperideal characterization (Theorem 2.6), finite intersection stability (Theorem 2.7), upward arity monotonicity (Theorem 2.12), and $\delta$-fixed-point transfer properties (Theorems 2.13–2.15).
- **Strong setwise absorption, $\delta$-zeros & nilpotency (`StronglyAndZero.lean`):** Mixed element/hyperideal and pure-hyperideal absorption theorems at $(m, 2)$ (Theorems 2.18, 2.19, 2.21) and general $(t, n)$ (Theorems 2.23, 2.25), $\delta$-zero annihilation identities (Theorems 2.26, 2.29), vanishing $k(Q^{(tn - t + 1)}) = \{0\}$ and nilradical inclusion $Q \subseteq \operatorname{rad}(0)$ when $Q$ is weakly $(t, n)$-absorbing $\delta$-semiprimary but not $(t, n)$-absorbing $\delta$-semiprimary (Theorems 2.27, 2.30, Corollary 2.31), reduced upgrade (Corollary 2.32), and $\delta(Q) = \delta(0)$ characterization via $\delta$-$(t, n)$-zeros of $0$ (Theorem 2.33).
- **Morphisms, quotients, subhyperrings & Cartesian products (`MorphismsAndProducts.lean`):** Preimage and surjective image stability under $\delta\delta'$-homomorphisms (Theorem 2.34), quotient hyperrings $G/P$ (Theorem 2.35), subhyperring restrictions $Q \cap G'$ (Theorem 2.36), and binary/finite Cartesian product characterizations (Theorems 2.8, 2.9, 2.37, 2.38, 2.39).
- **Shared-carrier counterexamples (`Counterexamples.lean`, `CharTwoCounterexamples.lean`):** Compiled, `sorry`-free counterexamples on shared `CommKrasnerMNHyperring` carriers demonstrating the sharpness of every repaired hypothesis.

## Module Overview

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2304_13526/` | Root umbrella module re-exporting all six leaf submodules |
| `Papers/arxiv_2304_13526/Defs.lean` | Hyperideal expansions, absorption & $\delta$-zero predicates, product hyperrings, and `Subhyperring` |
| `Papers/arxiv_2304_13526/BasicProperties.lean` | Examples 2.2, 2.3, 2.11; Theorems 2.4, 2.6, 2.7, 2.12–2.15; Corollary 2.5 |
| `Papers/arxiv_2304_13526/StronglyAndZero.lean` | Strong absorption, $\delta$-zeros, annihilation & nilpotency (Theorems 2.18, 2.19, 2.21, 2.23, 2.25–2.27, 2.29, 2.30, 2.33; Corollaries 2.31, 2.32) |
| `Papers/arxiv_2304_13526/MorphismsAndProducts.lean` | $\delta\delta'$-morphisms, quotients, subhyperrings, and binary/finite product theorems (Theorems 2.8, 2.9, 2.34–2.39) |
| `Papers/arxiv_2304_13526/Counterexamples.lean` | Shared-carrier counterexamples for Theorems 2.8, 2.9, 2.12, 2.23 (missing free-subproduct exclusion), 2.36, 2.38, 2.39, and Corollary 2.32 |
| `Papers/arxiv_2304_13526/CharTwoCounterexamples.lean` | Characteristic-$2$ trivial-extension counterexamples on $\mathbb{F}_2[x_0, x_1, x_2] \ltimes \mathbb{F}_2[x_0, x_1, x_2]^2$ for Theorems 2.23 and 2.25 at $t = 3$ |

## Source-to-Lean Correspondence

| Source Item (`main.tex`) | Lines | Lean Declaration(s) (`Papers.arxiv_2304_13526.*`) |
| :--- | :--- | :--- |
| Section 1 Preliminaries (expansions, $\delta_0, \delta_1, \delta_R, \delta_q$, $\delta$-primary, $(t, n)$-absorbing, $(\mathfrak{P})$, $\delta\delta'$-hom, products, subhyperrings) | `98–111, 181, 188–194, 405–412, 433–444, 464` | `HyperidealExpansion`, `delta0`, `delta1`, `deltaTop`, `quotientExpansion`, `HyperidealExpansion.IsIntersectionPreserving`, `HyperidealExpansion.HasPropertyP`, `IsDeltaHom`, `IsTNAbsorbing`, `IsWeaklyTNAbsorbing`, `IsDeltaPrimary`, `IsTNAbsorbingDeltaPrimary`, `IsTNAbsorbingPrimary`, `prodHyperideal`, `prodExpansion`, `piExpansion`, `Subhyperring` |
| Definition 2.1 | `120–123` | `IsTNAbsorbingDeltaSemiprimary`, `isTNAbsorbingDeltaSemiprimary_iff_finsetProd` |
| Example 2.2 | `125–132` | `example_2_2_implications`, `isDeltaPrimary_of_isPrime`, `IsDeltaPrimary.isTNAbsorbingDeltaPrimary`, `IsTNAbsorbingDeltaPrimary.isTNAbsorbingDeltaSemiprimary` |
| Example 2.3 | `135–147` | `UnitIntervalHyper`, `unitIntervalHalfHyperideal`, `isTNAbsorbingDeltaSemiprimary_unitIntervalHalf`, `not_isPrime_unitIntervalHalf` |
| Theorem 2.4 | `148–158` | `theorem_2_4` |
| Corollary 2.5 | `160–162` | `corollary_2_5` |
| Theorem 2.6 | `166–173` | `theorem_2_6` |
| Theorem 2.7 | `182–187` | `theorem_2_7` |
| Theorem 2.8 | `195–201` | `theorem_2_8_repaired`, `Counterexamples.counterexample_theorem_2_8` |
| Theorem 2.9 | `202–207` | `theorem_2_9_repaired`, `theorem_2_9_repaired_two_factors`, `Counterexamples.counterexample_theorem_2_9` |
| Definition 2.10 | `209–211` | `IsWeaklyTNAbsorbingDeltaSemiprimary`, `isWeaklyTNAbsorbingDeltaSemiprimary_iff_finsetProd` |
| Example 2.11 | `212–229` | `ZMod12Quotient`, `zmod12EvenHyperideal`, `isTNAbsorbingDeltaSemiprimary_zmod12Even`, `isPrime_zmod12Even` |
| Theorem 2.12 | `230–235` | `theorem_2_12_repaired`, `theorem_2_12_weakly_repaired`, `Counterexamples.counterexample_theorem_2_12`, `Counterexamples.counterexample_theorem_2_12_weakly` |
| Theorem 2.13 | `236–241` | `theorem_2_13`, `theorem_2_13_weakly` |
| Theorem 2.14 | `242–249` | `theorem_2_14`, `theorem_2_14_weakly` |
| Theorem 2.15 | `250–256` | `theorem_2_15`, `theorem_2_15_weakly` |
| Definition 2.16 | `264–266` | `IsStronglyTNAbsorbingDeltaSemiprimary`, `IsStronglyWeaklyTNAbsorbingDeltaSemiprimary` |
| Definition 2.17 | `267–269` | `IsDelta22Zero`, `isDelta22Zero_iff_binMul` |
| Theorem 2.18 | `270–275` | `theorem_2_18` |
| Theorem 2.19 | `276–281` | `theorem_2_19` |
| Definition 2.20 | `282–284` | `IsFreeDelta22Zero` |
| Theorem 2.21 | `285–291` | `theorem_2_21`, `theorem_2_21_unconditional`, `isStronglyTNAbsorbingDeltaSemiprimary_iff_two_two` |
| Definition 2.22 | `292–294` | `IsDeltaTNZero`, `isDeltaTNZero_iff_finsetProd` |
| Theorem 2.23 | `295–309` | `theorem_2_23_repaired_t_one`, `theorem_2_23_repaired_principal`, `Counterexamples.counterexample_theorem_2_23_missing_free_subprod`, `Counterexamples.counterexample_theorem_2_23_char_two` |
| Definition 2.24 | `310–312` | `IsFreeDeltaTNZero` |
| Theorem 2.25 | `313–318` | `theorem_2_25_repaired_t_one`, `theorem_2_25_repaired_two_two`, `theorem_2_25_repaired_principal`, `Counterexamples.counterexample_theorem_2_25` |
| Theorem 2.26 | `319–346` | `theorem_2_26` |
| Theorem 2.27 | `347–362` | `theorem_2_27` |
| Definition 2.28 | `363–365` | `IsDeltaTNZero`, `isDeltaTNZero_iff_finsetProd` |
| Theorem 2.29 | `366–380` | `theorem_2_29` |
| Theorem 2.30 | `381–386` | `theorem_2_30` |
| Corollary 2.31 | `389–391` | `corollary_2_31` |
| Corollary 2.32 | `392–394` | `corollary_2_32_repaired`, `Counterexamples.counterexample_corollary_2_32` |
| Theorem 2.33 | `396–403` | `theorem_2_33` |
| Theorem 2.34 | `413–431` | `theorem_2_34`, `theorem_2_34_i`, `theorem_2_34_ii`, `theorem_2_34_iii`, `theorem_2_34_iii_weakly` |
| Theorem 2.35 | `445–450` | `theorem_2_35` |
| Theorem 2.36 | `451–456` | `theorem_2_36_repaired`, `theorem_2_36_delta0`, `Counterexamples.counterexample_theorem_2_36` |
| Theorem 2.37 | `457–463` | `theorem_2_37` |
| Theorem 2.38 | `465–470` | `theorem_2_38_repaired`, `Counterexamples.counterexample_theorem_2_38` |
| Theorem 2.39 | `471–476` | `theorem_2_39_repaired`, `theorem_2_39_repaired_two_factors`, `Counterexamples.counterexample_theorem_2_39` |

## Formalization Notes

### Binary and Finite Cartesian Product Decompositions (Theorems 2.8, 2.9, 2.38, and 2.39)

In `main.tex:195–201` (Theorem 2.8), Case 3 constructs a test tuple with $t(n - 1) + 1$ entries $(a_i, 1_{G_2})$ and one additional entry $(1_{G_1}, 0)$, giving $t(n - 1) + 2$ factors rather than $(t + 1)(n - 1) + 1 = tn - t + n$ factors whenever $n \ge 3$. In binary multiplicative arity $n = 2$ (for arbitrary $m \ge 2$ and $t \ge 1$), $t(2 - 1) + 2 = (t + 1)(2 - 1) + 1$ holds and the 3-way product classification is proved in `Papers.arxiv_2304_13526.theorem_2_8_repaired`; for $n \ge 3$, `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_8` exhibits $Q_1 \times Q_2 = \{0\} \times \{0\}$ in $\mathbb{Z}_4 \times \mathbb{Z}_2$ at $(m, n, t) = (2, 3, 1)$ where $Q_1 \times Q_2$ is $(2, 3)$-absorbing $\delta_0$-semiprimary while $\delta_0(Q_i) \neq \top$ and $Q_1 = \{0\} \subset \mathbb{Z}_4$ is not $(1, 3)$-absorbing ($2 \cdot 2 \cdot 3 \equiv 0 \pmod{4}$).

Similarly, in `main.tex:202–207` (Theorem 2.9), over three or more factors at $t \ge 2$, three factors can simultaneously have $\delta_i(Q_i) \neq \top$: `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_9` witnesses this on $(\mathbb{Z}_2)^3$ at $(m, n, t) = (2, 2, 2)$ with $Q = \{0\}^3$. At $(t + 1, n) = (2, 2)$ (`t = 1, n = 2`, arbitrary $m \ge 2$), at most two factors can have $\delta_i(Q_i) \neq \top$ across any nonempty finite family `G : ι → Type*`, proved in `Papers.arxiv_2304_13526.theorem_2_9_repaired` (and specialized to `Fin (1 * (2 - 1) + 1)` in `Papers.arxiv_2304_13526.theorem_2_9_repaired_two_factors`).

In `main.tex:465–476` (Theorems 2.38 and 2.39), the proof constructs $x_i = (1, \dots, a_i, \dots, 1)$ for $a_i \in Q_i$ and claims $0 \neq k(x_1^{tn - t + 1}) \in Q$, which fails when $Q = \bot$ or when the factor count $tn - t + 1$ does not match $(t + 1)(n - 1) + 1$:
- At $Q = \bot$ on $(\mathbb{Z}_2)^3$ (`t = 2, n = 2`), `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_38` shows $Q = \{0\}^3$ is vacuously weakly $(2, 2)$-absorbing $\delta_0$-semiprimary with property $(\mathfrak{P})$ on each coordinate, yet fails to be $(2, 2)$-absorbing ($(0, 1, 1) \cdot (1, 0, 1) \cdot (1, 1, 0) = (0, 0, 0)$). Moreover, on $tn - t + 1 = 2$ factors at $t = 1, n = 2$ even for $Q_1 \times Q_2 \neq \bot$, `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_39` on $\mathbb{Z}_3 \times (\mathbb{F}_2 \ltimes \mathbb{F}_2^2)$ with $Q_1 = \{0\}$ and $Q_2 = \{0\} \times (\mathbb{F}_2 \times \{0\})$ shows $Q_1 \times Q_2 \neq \bot$ is weakly $(2, 2)$-absorbing $\delta_0$-semiprimary while $Q_1 \neq \top$, $Q_2 \neq \top$, and $Q_2$ is not $(1, 2)$-absorbing.
- When each factor `G i` is `Nontrivial` and `piHyperideal Q ≠ ⊥` on `Fin (t * (n - 1) + 1)`, choosing $0 \neq a \in \prod_i Q_i$ and setting $x_i = \operatorname{update}(1, i, a_i)$ gives $\prod_i x_i = a \neq 0$, upgrading weak absorption to strong absorption (`Papers.arxiv_2304_13526.theorem_2_38_repaired`); at $t = 1, n = 2$ this yields the 3-factor weak decomposition on `Fin (2 * (2 - 1) + 1)` (`Papers.arxiv_2304_13526.theorem_2_39_repaired`) and the 2-factor decomposition under nonvanishing cube `gIterSet 2 (Q₁ × Q₂) ≠ {(0, 0)}` (`Papers.arxiv_2304_13526.theorem_2_39_repaired_two_factors`).

### Upward Arity Monotonicity Bound `v ≥ t` vs `v > n` (Theorem 2.12)

`main.tex:230–232` states upward absorption for "all $v > n$" (a typo for $v \ge t$, citing Theorem 4.4 of Hila–Naka–Davvaz). Whenever $t > n + 1$ and $n < v < t$, a $(t, n)$-absorbing $\delta$-semiprimary hyperideal need not even be weakly $(v, n)$-absorbing $\delta$-semiprimary: `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_12` and `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_12_weakly` construct $Q = \{x \in \mathbb{Z}_2^5 \mid x_0 = x_1 = x_2 = x_3 = 0\}$ at $(m, n, t, v) = (2, 2, 5, 3)$, where $Q$ is $(5, 2)$-absorbing $\delta_0$-semiprimary but not weakly $(3, 2)$-absorbing $\delta_0$-semiprimary. The sharp upward theorems for all $v \ge t$ are proved in `Papers.arxiv_2304_13526.theorem_2_12_repaired` and `Papers.arxiv_2304_13526.theorem_2_12_weakly_repaired`.

### Setwise $(t, n)$-Absorption and the Characteristic-$2$ Obstruction at $t \ge 3$ (Theorems 2.23 and 2.25)

Two distinct phenomena affect Theorems 2.23 (`main.tex:295–309`) and 2.25 (`main.tex:313–318`):

1. **Missing exclusion of $Q_i$-free subproducts in $\delta(Q)$ (Theorem 2.23):** In Theorem 2.18 (`main.tex:270–272`), the hypothesis $k(x, y) \notin \delta(Q)$ is stated explicitly, whereas Theorem 2.23 omits the corresponding condition that no $(t - 1)(n - 1) + 1$-subproduct formed purely from the fixed elements $a_j$ already lies in $\delta(Q)$. `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_23_missing_free_subprod` shows on $\mathbb{Z}$ with $Q = (6)$, $Q_1 = (5)$, $x = 2$, $y = 3$ that $Q_1 \cdot 2 \cdot 3 = (30) \subseteq (6)$ is nonzero and free of $\delta_0$-$(2, 2)$-zeros (since $2 \cdot 3 = 6 \in Q$), yet $Q_1 \cdot 2 = (10) \not\subseteq (6)$ and $Q_1 \cdot 3 = (15) \not\subseteq (6)$.
2. **Characteristic-$2$ vector-space covering obstruction at $t \ge 3$ (Theorems 2.23 and 2.25):** Over characteristic $2$, a $2$-dimensional $\mathbb{F}_2$-vector space $\mathbb{F}_2^2$ is the union of its three proper $1$-dimensional subspaces, an obstruction that first appears for $t \ge 3$ (in analogy with Badawi–Darani's $n$-absorbing conjecture for $n \ge 3$). On the square-zero trivial extension $\mathrm{Ext}_3 = \mathbb{F}_2[x_0, x_1, x_2] \ltimes \mathbb{F}_2[x_0, x_1, x_2]^2$, `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_25` constructs a $(3, 2)$-absorbing $\delta$-semiprimary hyperideal $Q_0$ and four hyperideals $Q_s = ((x_0), (x_1), (x_2), \{0\} \times \top)$ with $\{0\} \neq Q_{s,0} Q_{s,1} Q_{s,2} Q_{s,3} \subseteq Q_0$ and automatic freedom from $\delta$-$(3, 2)$-zeros, while no $3$-subproduct lies in $\delta(Q_0)$; `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_23_char_two` gives the corresponding mixed element/hyperideal counterexample at $s = 1$ even when $x_0 x_1 x_2 \notin \delta(Q_0)$.
3. **Sharp repaired theorems:** At $(m, 2)$ and $t = 2$, setwise absorption holds unconditionally for ALL characteristics (`Papers.arxiv_2304_13526.theorem_2_21`, `Papers.arxiv_2304_13526.theorem_2_25_repaired_two_two`, and `Papers.arxiv_2304_13526.isStronglyTNAbsorbingDeltaSemiprimary_iff_two_two`). For general $(m, n)$, we prove setwise absorption at $t = 1$ (`Papers.arxiv_2304_13526.theorem_2_23_repaired_t_one` and `Papers.arxiv_2304_13526.theorem_2_25_repaired_t_one`) and for arbitrary $t \ge 1$ over principal hyperideals (`Papers.arxiv_2304_13526.theorem_2_23_repaired_principal` and `Papers.arxiv_2304_13526.theorem_2_25_repaired_principal`). Note also the minor prose typo in `main.tex:292` and `main.tex:363` writing "weakly $(k, n)$-absorbing" for "weakly $(t, n)$-absorbing" (and `main.tex:311` writing $Q_1^n$ for $Q_1^{tn - t + 1}$).

### Reduced Hyperring Weak-to-Strong Upgrade at $Q = \bot$ (Corollary 2.32)

In `main.tex:392–394` (Corollary 2.32), if $Q$ is weakly $(t, n)$-absorbing $\delta$-semiprimary but not $(t, n)$-absorbing $\delta$-semiprimary, Corollary 2.31 gives $Q \subseteq \operatorname{rad}(0)$. In a reduced hyperring ($\operatorname{rad}(0) = \{0\}$), this forces $Q = \{0\}$, which does not contradict weak $(t, n)$-absorption unless $Q \neq \{0\}$: `Papers.arxiv_2304_13526.Counterexamples.counterexample_corollary_2_32` shows on the reduced hyperring $(\mathbb{Z}_2)^3$ that $Q = \{0\}$ is weakly $(2, 2)$-absorbing $\delta_0$-semiprimary without being $(2, 2)$-absorbing $\delta_0$-semiprimary. Adding $Q \neq \bot$ yields `Papers.arxiv_2304_13526.corollary_2_32_repaired`.

### Subhyperring Expansion Compatibility (Theorem 2.36)

`main.tex:451–455` (Theorem 2.36) deduces that $Q \cap G'$ is $(t, n)$-absorbing $\delta$-semiprimary in a subhyperring $G' \not\subseteq Q$ "by Theorem 2.34". Because an abstract hyperideal expansion $\delta$ on $G$ is defined on $\mathcal{HI}(G)$ rather than $\mathcal{HI}(G')$ (for instance, radical expansion $\delta_1$ on $G$ need not restrict to $\delta_0$ or even $\delta_1$ on $G'$), Theorem 2.34(i) applies to the inclusion $G' \hookrightarrow G$ precisely when the expansion $\delta'$ on $G'$ satisfies $(G'.\mathrm{restrict}\ (\delta Q)) \le \delta'(G'.\mathrm{restrict}\ Q)$. `Papers.arxiv_2304_13526.theorem_2_36_repaired` proves this general theorem (with `Papers.arxiv_2304_13526.theorem_2_36_delta0` specializing to $\delta_0$), and `Papers.arxiv_2304_13526.Counterexamples.counterexample_theorem_2_36` shows on the diagonal subhyperring $S = \{(z, z) \mid z \in \mathbb{Z}\} \subset \mathbb{Z} \times \mathbb{Z}$ with $Q = (4) \times \mathbb{Z}$ (`δ = delta1`, `δS = delta0`) that compatibility cannot be omitted.
