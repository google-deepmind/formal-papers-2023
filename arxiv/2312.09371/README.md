# Uniformly Resolvable Decompositions of $K_v - I$ into $5$-Stars

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Jehyun Lee and Melissa Keranen**, *"Uniformly resolvable decompositions
of $K_v-I$ into $5$-stars"*, `arXiv:2312.09371v1` (https://arxiv.org/abs/2312.09371).

## Scope

All definitions, intermediate constructions, lemmas, and theorems in `arXiv:2312.09371v1` are
formalized inside `namespace Papers.arxiv_2312_09371` and proved under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero external `megatheorem`
axioms, and zero unproved conjecture or preprint hypotheses.

Graph structures are stated on canonical `Mathlib` and `PaperLib` carriers:
- `SimpleGraph`, `completeGraph`, `completeBipartiteGraph` (`Mathlib.Combinatorics.SimpleGraph.Basic`)
- `SimpleGraph.Subgraph`, `Subgraph.IsPerfectMatching`
  (`Mathlib.Combinatorics.SimpleGraph.Subgraph`, `Mathlib.Combinatorics.SimpleGraph.Matching`)
- `SimpleGraph.Iso` (`≃g`, `Mathlib.Combinatorics.SimpleGraph.Maps`)
- `SimpleGraph.IsOneFactor` (`PaperLib.Combinatorics.EdgeColoring.Factorization`)

See `## Formalization Notes` for documentation of the degenerate `v = 2, s = 0` boundary
case (`K_2 - I = ⊥`, where `0` `5`-star factors suffice while `2 ≢ 12 (mod 30)`), the `m ≥ 0`
range in Lemma 5.7 (`v = 132`), and minor index adjustments in intermediate proofs.

## Module Map

| Module | Contents |
|---|---|
| `Papers/arxiv_2312_09371/` | Top-level umbrella re-exporting all modules |
| `Papers/arxiv_2312_09371/Defs.lean` | `IsSubgraphDecomposition`, `IsUniformFactor`, `IsUniformlyResolvableDecomp`, `IsK2StarURD`, `IsStarFactorDecomposition`, `HasKvMinusIDecomp`, `RawStar`, `antipodalSubgraph`, `IsAlmostStarFactor`, `PartIBaseFactor`, `BalancedStarArray` |
| `Papers/arxiv_2312_09371/StarBlocks.lean` | Contiguous `P₁` pure-star blocks (`p1PureStars`) and greedy `P₃` prime-star builders (`greedyPrimeStars`) |
| `Papers/arxiv_2312_09371/AlmostFactorBase.lean` | `AlmostFactorBlueprint`, greedy completion (`AlmostFactorBlueprint.ofGreedy`), and master Section 3 verification bridge (`AlmostFactorBlueprint.exists_almostStarFactor`) |
| `Papers/arxiv_2312_09371/NecessaryConditions.lean` | URD / perfect-matching / `1`-factor equivalences, perfect-matching conjugacy invariance, Lemma 2.1 (`ness_urd_mod_thirty`), and `v = 2, s = 0` counterexamples |
| `Papers/arxiv_2312_09371/AlmostFactorsOdd.lean` | Section 3.1 almost `5`-star factors with odd `t` (`t = 1, 3, 5`: Lemmas 3.1–3.3) |
| `Papers/arxiv_2312_09371/AlmostFactorsEven.lean` | Section 3.2 almost `5`-star factors with even `t` (`t = 0, 2, 4`: Lemmas 3.4–3.6) |
| `Papers/arxiv_2312_09371/PartIFactors.lean` | Section 4 Part I lifting from almost `5`-star factors on `g` vertices to `g` edge-disjoint `5`-star factors on `6g` vertices (Lemma 4.1) |
| `Papers/arxiv_2312_09371/BalancedStarArrays.lean` | Section 5 Part II `5`-star factor completion (Lemma 5.1) and balanced star arrays for all six congruence classes modulo `180` (Lemmas 5.2–5.7) |
| `Papers/arxiv_2312_09371/SmallCases.lean` | Section 6 small-case base factors and Figure 1–2 balanced star arrays (`v = 42, 102`) plus direct `6`-factor decomposition for `v = 12` (Lemmas 6.1–6.3) |
| `Papers/arxiv_2312_09371/Existence.lean` | Lemmas 6.1–6.2 (`decomp_v42`, `decomp_v102`), Main Theorem / Theorem 6.4 (`exists_kvMinusI_fiveStarDecomp_iff_mod_thirty`), universal `1`-factor and URD forms, unconditional `v : ℕ` classification, and concrete non-vacuity witnesses |

## Theorem Correspondence

| Paper Item (`arXiv:2312.09371v1`) | Lean 4 Declaration(s) (`Papers.arxiv_2312_09371`) | Module |
|---|---|---|
| Main Theorem (Sec. 1, l. 132) & Theorem 6.4 (l. 1438) | `exists_kvMinusI_fiveStarDecomp_iff_mod_thirty`, `isStarFactorDecomposition_kvMinusI_iff_mod_thirty`, `isStarFactorDecomposition_kvMinusOneFactor_iff_mod_thirty`, `exists_urd_pos_iff_mod_thirty`, `isK2StarURD_iff_mod_thirty`, `hasKvMinusIDecomp_iff_all` | `Existence.lean` |
| Lemma 2.1 (`\label{ness}`, l. 141) | `ness_urd_mod_thirty`, `ness_urd_factor_count`, `ness_kvMinusIDecomp_mod_thirty` | `NecessaryConditions.lean` |
| Lemma 3.1 (`\label{t1}`, l. 185) | `blueprint_t1`, `almost_factor_t1` | `AlmostFactorsOdd.lean` |
| Lemma 3.2 (`\label{t3}`, l. 274) | `blueprint_t3`, `almost_factor_t3` | `AlmostFactorsOdd.lean` |
| Lemma 3.3 (`\label{t5}`, l. 390) | `blueprint_t5`, `almost_factor_t5` | `AlmostFactorsOdd.lean` |
| Lemma 3.4 (`\label{t0}`, l. 496) | `blueprint_t0`, `almost_factor_t0` | `AlmostFactorsEven.lean` |
| Lemma 3.5 (`\label{t2}`, l. 568) | `blueprint_t2`, `almost_factor_t2` | `AlmostFactorsEven.lean` |
| Lemma 3.6 (`\label{t4}`, l. 647) | `blueprint_t4`, `almost_factor_t4` | `AlmostFactorsEven.lean` |
| Lemma 4.1 (`\label{Part I}`, l. 725) | `AlmostFactorBlueprint.toPartIBaseFactor`, `partI_factors_of_blueprint`, `partI_exists_fiveStarFactors` | `PartIFactors.lean` |
| Lemma 5.1 (`\label{Part II}`, l. 884) | `partII_starFactorDecomp`, `partII_decomp_of_balancedStarArrays` | `BalancedStarArrays.lean` |
| Lemma 5.2 (`\label{1}`, l. 897) | `balancedStarArrays_t1`, `exists_balancedStarArrays_t1` | `BalancedStarArrays.lean` |
| Lemma 5.3 (`\label{5}`, l. 930) | `balancedStarArrays_t5`, `exists_balancedStarArrays_t5` | `BalancedStarArrays.lean` |
| Lemma 5.4 (`\label{3}`, l. 958) | `balancedStarArrays_t3`, `exists_balancedStarArrays_t3` | `BalancedStarArrays.lean` |
| Lemma 5.5 (`\label{0}`, l. 986) | `balancedStarArrays_t0`, `exists_balancedStarArrays_t0` | `BalancedStarArrays.lean` |
| Lemma 5.6 (`\label{2}`, l. 1010) | `balancedStarArrays_t2`, `exists_balancedStarArrays_t2` | `BalancedStarArrays.lean` |
| Lemma 5.7 (`\label{4}`, l. 1034) | `balancedStarArrays_t4`, `exists_balancedStarArrays_t4` | `BalancedStarArrays.lean` |
| Lemma 6.1 (`\label{t1v42}`, l. 1063, Fig. 1) | `baseFactor_v42`, `balancedStarArrays_v42`, `decomp_v42` | `SmallCases.lean`, `Existence.lean` |
| Lemma 6.2 (`\label{t5v102}`, l. 1204, Fig. 2) | `baseFactor_v102`, `balancedStarArrays_v102`, `decomp_v102` | `SmallCases.lean`, `Existence.lean` |
| Lemma 6.3 (`\label{t2v12}`, l. 1406) | `starFactorDecomp_v12`, `decomp_v12` | `SmallCases.lean` |

## Formalization Notes

Source paper: Jehyun Lee and Melissa Keranen, *"Uniformly resolvable decompositions of $K_v-I$
into $5$-stars"*, `arXiv:2312.09371v1` (`https://arxiv.org/abs/2312.09371`, submitted December 14,
2023).

### 1. Degenerate $v = 2, s = 0$ Boundary in Lemma 2.1 and the Main Theorem

- **Compiled source locations**:
  - Section 1, Main Theorem (`main.tex`, line 132):
    *"There exists a decomposition of $K_v - I$ into $5$-star factors if and only if
    $v \equiv 12 \pmod{30}$."*
  - Section 2, Lemma 2.1 (`\label{ness}`, `main.tex`, lines
    141–144): *"If a $(K_2, K_{1,5})\text{-URD}(v; 1, s)$ exists, then
    $v \equiv 12 \pmod{30}$."*
  - Section 6, Theorem 6.4 (`main.tex`, lines 1438–1439): repeats
    the Main Theorem statement verbatim.
- **Mathematical analysis**:
  In Section 1 (`main.tex`, line 113), the paper notes that a $(K_2, K_{1,n})\text{-URD}(v; r, 0)$
  exists if and only if $v$ is even. Taking $v = 2, r = 1, s = 0$, the complete graph $K_2$
  admits a $(K_2, K_{1,5})\text{-URD}(2; 1, 0)$ consisting of one $1$-factor $I = K_2$ and zero
  $5$-star factors (equivalently, an empty family of $5$-star factors decomposing the edgeless
  complement $K_2 - I = \bot$), whereas $2 \not\equiv 12 \pmod{30}$. Inside the proof of
  Lemma 2.1 (`main.tex`, line 147), the authors explicitly write *"Also, if $s \geq 1$, $v$ must
  be divisible by $6$..."*, assuming $s \geq 1$ in the proof while omitting $s \geq 1$
  (equivalently $v > 2$) from the theorem statements. (Similarly, on $0$ vertices, $K_0 - I$ has
  an empty matching and $0$ star factors.)
- **Formalized counterexamples and adjusted formulations** (`namespace Papers.arxiv_2312_09371`):
  - Compiling counterexamples on `completeGraph (Fin 2)` in
    `Papers/arxiv_2312_09371/NecessaryConditions.lean`:
    `urd_counterexample_v2_s0` (`IsK2StarURD 2 5 1 0 ∧ ¬ (2 ≡ 12 [MOD 30])`) and
    `kvMinusIDecomp_counterexample_v2` (`HasKvMinusIDecomp 5 2 ∧ ¬ (2 ≡ 12 [MOD 30])`).
  - Adjusted formulations in `NecessaryConditions.lean` and `Existence.lean`:
    - `ness_urd_mod_thirty`: adds `0 < v` and `1 ≤ s`.
    - `exists_kvMinusI_fiveStarDecomp_iff_mod_thirty`: adds `2 < v` (`HasKvMinusIDecomp 5 v ↔
      v ≡ 12 [MOD 30]`).
    - `exists_urd_pos_iff_mod_thirty`: for `0 < v`, `(∃ s ≥ 1, IsK2StarURD v 5 1 s) ↔
      v ≡ 12 [MOD 30]`.
    - `hasKvMinusIDecomp_iff_all`: unconditional classification over all `v : ℕ`,
      `HasKvMinusIDecomp 5 v ↔ v = 0 ∨ v = 2 ∨ v ≡ 12 [MOD 30]`.

### 2. Parameter Bound $m \geq 0$ in Lemma 5.7

- **Source location**: Section 5, Lemma 5.7 (`\label{4}`,
  `main.tex`, lines 1035–1037): states *"when $v = 180m + 132$ with
  $m \geq 1$"*.
- **Mathematical analysis**:
  The companion almost-factor construction in Lemma 3.6 (`\label{t4}`, `main.tex`, line 649) and
  Part I Case $t = 4$ (`main.tex`, line 840) are proved for all $m \geq 0$, and the proof of
  Theorem 6.4 (`main.tex`, line 1442) explicitly invokes Lemma 5.7 for $v \equiv 132 \pmod{180}$
  with $m \geq 0$ (as no separate small-case lemma is given for $v = 132$). The proof of
  Lemma 5.7 (`main.tex`, lines 1040–1053) holds verbatim at $m = 0$ ($5$ sets of $15m + 11 = 11$
  differences in $D'$, $2m + 1 = 1$ per residue in $T^1$, leaving $13m + 10 = 10$ rows in $T^2$).
- **Formalization**: `balancedStarArrays_t4` and `exists_balancedStarArrays_t4` in
  `Papers/arxiv_2312_09371/BalancedStarArrays.lean` prove Lemma 5.7 for all `m : ℕ` (`m ≥ 0`).

### 3. Proof-Internal Construction Adjustments (Theorem Statements Unaffected)

1. **Lemma 3.2 (`\label{t3}`, even $m \geq 0$, `main.tex`, lines 352–354, 365) and Lemma 4.1
   Case $t = 3$ (`main.tex`, line 760)**:
   For even $m \geq 0$, the printed little prime $2$-star
   $L = \{15m + 13; 30m + 21, 30m + 26\}$ contains difference $(30m + 26) - (15m + 13) = 15m + 13$.
   When lifted in Case $t = 3$ of Lemma 4.1 (`main.tex`, line 760), edge $\{6x_1 + 1, 6x_3 + 4\}$
   of $s^*_2$ has difference $6(x_3 - x_1) + 3 = 90m + 81 = \frac{180m + 162}{2}$, which lies in
   the antipodal $1$-factor $I$. In `blueprint_t3` (`Papers/arxiv_2312_09371/AlmostFactorsOdd.lean`),
   setting $M = \{15m + 13; 30m + 26, 30m + 25, 30m + 19, (30m + 23)', (30m + 22)'\}$ and
   $L = \{15m + 12; (30m + 20)', (30m + 24)'\}$ preserves all conclusions of Lemma 3.2 while
   keeping every lifted Part I cyclic difference strictly less than $90m + 81$.
2. **Lemma 3.6 (`\label{t4}`, odd $m \geq 3$, `main.tex`, line 669)**:
   The printed $P_2$ center $(15m + 12) + i$ with $j = (30m + 26) - 29i$ produces differences
   $\equiv 5 \pmod{6}$ rather than $D_1^* = \{6k \mid 1 \leq k \leq \frac{5m - 5}{2}\}$; using
   center $(15m + 11) + i$ (matching $P_0$ on line 662 and even-$m$ $P_2$ on line 699) recovers
   $D_1^*$ in `blueprint_t4` (`Papers/arxiv_2312_09371/AlmostFactorsEven.lean`).
3. **Lemma 4.1 (`\label{Part I}`, `main.tex`, lines 736, 754, 781, 805, 822, 828, 842)**:
   In the prime-star lift $p_i$, the printed center $6c'$ omits $+ i$ (compare $6c + i$ in
   Section 5, `main.tex`, line 914), and in Case $t = 2$ (`main.tex`, line 828), $s^*_2$ lists
   leaf $6x_2 + 1$ (already used in $s^*_1$) instead of $6x_2$. Both are corrected in
   `AlmostFactorBlueprint.toPartIBaseFactor` (`Papers/arxiv_2312_09371/PartIFactors.lean`).
4. **Lemma 6.1 (`\label{t1v42}`, Figure 1 `\label{v42pic}`, `main.tex`, lines 1167–1172)**:
   In Figure 1, table $T_4$ duplicates $T_3$ ($T_4^1 = [13, 20, *, *, *]$), whereas on $V_4$ the
   base factor $F$ (`main.tex`, lines 1074, 1079) covers cyclic differences $14$ (from wrap-around
   edge $\{28, 0\}$ of $s_1$) and $13$ (from wrap-around edge $\{34, 5\}$ of $s_6$). In
   `balancedStarArrays_v42` (`Papers/arxiv_2312_09371/SmallCases.lean`), $T_4^1$ has $[13, 14, *,
   *, *]$ and row 3 of $T_4^2$ has $[19, 20, 15, 16, 17]$.

## Source & Attribution

- **Title**: *Uniformly resolvable decompositions of $K_v-I$ into $5$-stars*
- **Author(s)**: Jehyun Lee, Melissa Keranen
- **Copyright**: Copyright © 2023 Jehyun Lee, Melissa Keranen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09371 (`arXiv:2312.09371v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
